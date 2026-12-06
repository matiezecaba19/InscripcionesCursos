Imports MySqlConnector
Imports ScottPlot

'tablero de cobranza con la plata que entro, lo abre el boton Tablero de cobranza
Public Class frmTableroCobranza

    'nombres de los meses para el eje, el 0 no se usa
    Dim meses() As String = {"", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
                             "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"}

    'grafico de barras: cuanto se cobro cada mes, solo las inscripciones aceptadas
    Sub GraficoMeses()
        Try
            Using cn As New MySqlConnection(CADENA)
                cn.Open()

                'YEAR y MONTH separan la fecha, asi junto las del mismo mes y sumo los montos
                Dim sql As String = "SELECT YEAR(fecha_solicitud) AS anio, MONTH(fecha_solicitud) AS mes, SUM(monto) AS total " &
                    "FROM inscripciones " &
                    "WHERE estado = 'aceptada' " &
                    "GROUP BY anio, mes " &
                    "ORDER BY anio, mes;"

                Using cmd As New MySqlCommand(sql, cn)
                    Dim lista As New List(Of ScottPlot.Bar)
                    Dim posiciones As New List(Of Double)
                    Dim nombres As New List(Of String)
                    Dim azul As ScottPlot.Color = ScottPlot.Color.FromHex("#2563EB")

                    FormsPlot1.Plot.Clear()

                    Using rd = cmd.ExecuteReader()
                        Dim i As Integer = 0
                        While rd.Read()
                            Dim total As Double = CDbl(rd("total"))

                            'una barra por mes con la plata arriba
                            Dim barra As New ScottPlot.Bar
                            barra.Position = i
                            barra.Value = total
                            barra.FillColor = azul
                            barra.LineWidth = 0
                            barra.Label = "$" & total.ToString("N0")
                            lista.Add(barra)

                            posiciones.Add(i)
                            nombres.Add(meses(CInt(rd("mes"))))
                            i += 1
                        End While
                    End Using

                    Dim barras = FormsPlot1.Plot.Add.Bars(lista)
                    barras.ValueLabelStyle.Bold = True
                    barras.ValueLabelStyle.FontSize = 12

                    'abajo el nombre del mes en vez del numero
                    FormsPlot1.Plot.Axes.Bottom.SetTicks(posiciones.ToArray(), nombres.ToArray())
                    FormsPlot1.Plot.Axes.Bottom.TickLabelStyle.FontSize = 12
                    FormsPlot1.Plot.Axes.Bottom.MajorTickStyle.Length = 0

                    'a la izquierda los montos con signo pesos
                    Dim numeros As New ScottPlot.TickGenerators.NumericAutomatic()
                    numeros.LabelFormatter = Function(valor As Double) "$" & valor.ToString("N0")
                    FormsPlot1.Plot.Axes.Left.TickGenerator = numeros

                    FormsPlot1.Plot.Title("Recaudado por mes")
                    FormsPlot1.Plot.HideGrid()

                    'que las barras arranquen en 0 y quede lugar arriba para el monto
                    FormsPlot1.Plot.Axes.Margins(bottom:=0, top:=0.15)

                    FormsPlot1.Refresh()
                End Using
            End Using

        Catch ex As Exception
            MessageBox.Show(traducirError(ex), "Error", MessageBoxButtons.OK, MessageBoxIcon.Error)
        End Try
    End Sub


    'grafico de anillo: cuanto dejo cada categoria de cursos
    Sub GraficoCategorias()
        Try
            Using cn As New MySqlConnection(CADENA)
                cn.Open()

                'junto inscripciones con cursos y categorias para saber de que categoria es cada pago
                Dim sql As String = "SELECT cat.nombre, SUM(i.monto) AS total " &
                    "FROM inscripciones i " &
                    "INNER JOIN cursos c ON c.id = i.curso_id " &
                    "INNER JOIN categorias cat ON cat.id = c.categoria_id " &
                    "WHERE i.estado = 'aceptada' " &
                    "GROUP BY cat.id, cat.nombre " &
                    "ORDER BY total DESC;"

                Using cmd As New MySqlCommand(sql, cn)
                    Dim porciones As New List(Of ScottPlot.PieSlice)
                    Dim total As Double = 0

                    'colores de cada categoria, los mismos de las portadas
                    Dim colores() As ScottPlot.Color = {
                        ScottPlot.Color.FromHex("#2563EB"),
                        ScottPlot.Color.FromHex("#7C3AED"),
                        ScottPlot.Color.FromHex("#059669"),
                        ScottPlot.Color.FromHex("#EA580C")
                    }

                    FormsPlot2.Plot.Clear()

                    Using rd = cmd.ExecuteReader()
                        While rd.Read()
                            Dim nombre As String = rd("nombre").ToString()
                            Dim monto As Double = CDbl(rd("total"))
                            total += monto

                            Dim porcion As New ScottPlot.PieSlice
                            porcion.Value = monto
                            porcion.LegendText = nombre & " ($" & monto.ToString("N0") & ")"
                            porcion.LabelBold = True
                            porcion.LabelFontSize = 13
                            porcion.LabelFontColor = ScottPlot.Colors.White

                            'el color segun la categoria, si hay una nueva uso gris
                            Select Case nombre
                                Case "Programación"
                                    porcion.FillColor = colores(0)
                                Case "Diseño"
                                    porcion.FillColor = colores(1)
                                Case "Idiomas"
                                    porcion.FillColor = colores(2)
                                Case "Marketing"
                                    porcion.FillColor = colores(3)
                                Case Else
                                    porcion.FillColor = ScottPlot.Colors.Gray
                            End Select

                            porciones.Add(porcion)
                        End While
                    End Using

                    'en cada porcion pongo el porcentaje, lo calculo cuando ya tengo el total
                    For Each porcion As ScottPlot.PieSlice In porciones
                        porcion.Label = Math.Round(porcion.Value * 100 / total).ToString() & "%"
                    Next

                    Dim anillo = FormsPlot2.Plot.Add.Pie(porciones)
                    anillo.DonutFraction = 0.55
                    anillo.LineColor = ScottPlot.Colors.White
                    anillo.LineWidth = 2
                    anillo.SliceLabelDistance = 0.78

                    'en el agujero el total recaudado
                    Dim txtTotal = FormsPlot2.Plot.Add.Text("$" & total.ToString("N0"), 0, 0.08)
                    txtTotal.LabelFontSize = 18
                    txtTotal.LabelBold = True
                    txtTotal.LabelAlignment = ScottPlot.Alignment.MiddleCenter
                    Dim txtRecaudado = FormsPlot2.Plot.Add.Text("recaudado", 0, -0.14)
                    txtRecaudado.LabelFontSize = 13
                    txtRecaudado.LabelFontColor = ScottPlot.Colors.Gray
                    txtRecaudado.LabelAlignment = ScottPlot.Alignment.MiddleCenter

                    FormsPlot2.Plot.ShowLegend(ScottPlot.Edge.Bottom)
                    FormsPlot2.Plot.Legend.Orientation = ScottPlot.Orientation.Horizontal

                    'en el anillo no van ejes ni grilla
                    FormsPlot2.Plot.HideAxesAndGrid()
                    'el titulo despues, porque HideAxesAndGrid tambien lo esconde
                    FormsPlot2.Plot.Title("Recaudado por categoría")
                    FormsPlot2.Plot.Axes.Title.IsVisible = True

                    FormsPlot2.Refresh()
                End Using
            End Using

        Catch ex As Exception
            MessageBox.Show(traducirError(ex), "Error", MessageBoxButtons.OK, MessageBoxIcon.Error)
        End Try
    End Sub


    'al abrir cargo los 2 graficos
    Private Sub frmTableroCobranza_Load(sender As Object, e As EventArgs) Handles MyBase.Load
        GraficoMeses()
        GraficoCategorias()
    End Sub

    'boton cerrar
    Private Sub btnCerrar_Click(sender As Object, e As EventArgs) Handles btnCerrar.Click
        Me.Close()
    End Sub

End Class
