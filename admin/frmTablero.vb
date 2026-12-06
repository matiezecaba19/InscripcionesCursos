Imports MySqlConnector
Imports ScottPlot

'tablero con graficos para el admin, lo abre el boton Tablero
Public Class frmTablero

    'grafico de barras: cuantas inscripciones tiene cada curso
    Sub GraficoBarras()
        Try
            Using cn As New MySqlConnection(CADENA)
                cn.Open()

                'cuento las inscripciones de cada curso
                'LEFT JOIN para que aparezcan tambien los cursos sin inscriptos, con 0
                'los ordeno de menor a mayor asi el que mas tiene queda arriba de todo
                Dim sql As String = "SELECT c.titulo, COUNT(i.id) AS cantidad " &
                    "FROM cursos c " &
                    "LEFT JOIN inscripciones i ON i.curso_id = c.id " &
                    "GROUP BY c.id, c.titulo " &
                    "ORDER BY cantidad, c.titulo DESC;"

                Using cmd As New MySqlCommand(sql, cn)
                    'dos listas, una para los numeros y otra para los nombres
                    Dim cantidades As New List(Of Double)
                    Dim nombres As New List(Of String)

                    Using rd = cmd.ExecuteReader()
                        While rd.Read()
                            nombres.Add(rd("titulo").ToString())
                            cantidades.Add(CDbl(rd("cantidad")))
                        End While
                    End Using

                    'limpio el grafico
                    FormsPlot1.Plot.Clear()

                    'armo una barra por curso, acostada, con el numero al final
                    Dim azul As ScottPlot.Color = ScottPlot.Color.FromHex("#2563EB")
                    Dim lista As New List(Of ScottPlot.Bar)
                    Dim posiciones(cantidades.Count - 1) As Double

                    For i As Integer = 0 To cantidades.Count - 1
                        Dim barra As New ScottPlot.Bar
                        barra.Position = i
                        barra.Value = cantidades(i)
                        barra.FillColor = azul
                        barra.LineWidth = 0
                        barra.Label = cantidades(i).ToString()
                        lista.Add(barra)
                        posiciones(i) = i
                    Next

                    Dim barras = FormsPlot1.Plot.Add.Bars(lista)
                    barras.Horizontal = True
                    barras.ValueLabelStyle.Bold = True
                    barras.ValueLabelStyle.FontSize = 13

                    'en el eje de la izquierda pongo el nombre de cada curso en vez del numero
                    FormsPlot1.Plot.Axes.Left.SetTicks(posiciones, nombres.ToArray())
                    FormsPlot1.Plot.Axes.Left.TickLabelStyle.FontSize = 12
                    FormsPlot1.Plot.Axes.Left.MajorTickStyle.Length = 0

                    FormsPlot1.Plot.Title("Inscripciones por curso")
                    FormsPlot1.Plot.HideGrid()

                    'que las barras arranquen en 0 y quede lugar a la derecha para el numero
                    FormsPlot1.Plot.Axes.Margins(left:=0, right:=0.15)

                    FormsPlot1.Refresh()
                End Using
            End Using

        Catch ex As Exception
            MessageBox.Show(traducirError(ex), "Error", MessageBoxButtons.OK, MessageBoxIcon.Error)
        End Try
    End Sub


    'grafico de torta: cuantas inscripciones hay de cada estado
    Sub GraficoTorta()
        Try
            Using cn As New MySqlConnection(CADENA)
                cn.Open()

                'FIELD los ordena como yo quiero: aceptadas, pendientes y rechazadas
                Dim sql As String = "SELECT estado, COUNT(*) AS cantidad " &
                    "FROM inscripciones " &
                    "GROUP BY estado " &
                    "ORDER BY FIELD(estado, 'aceptada', 'pendiente_pago', 'rechazada');"

                Using cmd As New MySqlCommand(sql, cn)
                    'lista de porciones de la torta
                    Dim porciones As New List(Of ScottPlot.PieSlice)
                    Dim total As Double = 0

                    FormsPlot2.Plot.Clear()

                    Using rd = cmd.ExecuteReader()
                        While rd.Read()
                            Dim estado As String = rd("estado").ToString()
                            Dim cantidad As Double = CDbl(rd("cantidad"))
                            total += cantidad

                            'creo la porcion con su numero y el color
                            Dim porcion As New ScottPlot.PieSlice
                            porcion.Value = cantidad
                            porcion.Label = cantidad.ToString()
                            porcion.LabelBold = True
                            porcion.LabelFontSize = 14
                            porcion.LabelFontColor = ScottPlot.Colors.White

                            'cada estado con su color y un nombre lindo para la leyenda
                            If estado = "aceptada" Then
                                porcion.FillColor = ScottPlot.Color.FromHex("#16A34A")
                                porcion.LegendText = "Aceptadas (" & cantidad & ")"
                            ElseIf estado = "pendiente_pago" Then
                                porcion.FillColor = ScottPlot.Color.FromHex("#F59E0B")
                                porcion.LegendText = "Pendientes de pago (" & cantidad & ")"
                            Else
                                porcion.FillColor = ScottPlot.Color.FromHex("#DC2626")
                                porcion.LegendText = "Rechazadas (" & cantidad & ")"
                            End If

                            porciones.Add(porcion)
                        End While
                    End Using

                    'creo la torta con las porciones, con un agujero en el medio
                    Dim torta = FormsPlot2.Plot.Add.Pie(porciones)
                    torta.DonutFraction = 0.55
                    torta.LineColor = ScottPlot.Colors.White
                    torta.LineWidth = 2
                    'el numero va en el medio del anillo
                    torta.SliceLabelDistance = 0.78

                    'en el agujero muestro el total
                    Dim txtTotal = FormsPlot2.Plot.Add.Text(total.ToString(), 0, 0.08)
                    txtTotal.LabelFontSize = 30
                    txtTotal.LabelBold = True
                    txtTotal.LabelAlignment = ScottPlot.Alignment.MiddleCenter
                    Dim txtInscripciones = FormsPlot2.Plot.Add.Text("inscripciones", 0, -0.14)
                    txtInscripciones.LabelFontSize = 13
                    txtInscripciones.LabelFontColor = ScottPlot.Colors.Gray
                    txtInscripciones.LabelAlignment = ScottPlot.Alignment.MiddleCenter

                    FormsPlot2.Plot.ShowLegend(ScottPlot.Edge.Bottom)
                    FormsPlot2.Plot.Legend.Orientation = ScottPlot.Orientation.Horizontal

                    'en la torta no van ejes ni grilla
                    FormsPlot2.Plot.HideAxesAndGrid()
                    'el titulo despues, porque HideAxesAndGrid tambien lo esconde
                    FormsPlot2.Plot.Title("Inscripciones por estado")
                    FormsPlot2.Plot.Axes.Title.IsVisible = True

                    FormsPlot2.Refresh()
                End Using
            End Using

        Catch ex As Exception
            MessageBox.Show(traducirError(ex), "Error", MessageBoxButtons.OK, MessageBoxIcon.Error)
        End Try
    End Sub


    'al abrir cargo los 2 graficos
    Private Sub frmTablero_Load(sender As Object, e As EventArgs) Handles MyBase.Load
        GraficoBarras()
        GraficoTorta()
    End Sub

    'boton cerrar
    Private Sub btnCerrar_Click(sender As Object, e As EventArgs) Handles btnCerrar.Click
        Me.Close()
    End Sub

End Class
