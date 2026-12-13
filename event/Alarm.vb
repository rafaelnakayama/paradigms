' QUESTAO (criar, gerar e tratar eventos)
' Um sistema de seguranca residencial tem um sensor na porta:
' 1. crie a classe Sensor, com os eventos Aberta e Fechada;
' 2. escreva os metodos Abrir e Fechar, que geram os eventos;
' 3. trate os dois eventos com WithEvents e Handles;
' 4. ligue e desligue uma sirene com AddHandler e RemoveHandler;
' 5. sem executar, diga o que aparece na tela;
' 6. escreva como seria o clique de um botao em uma janela (Windows Forms).
' Explique a diferenca entre gerar e tratar um evento.

Imports System

Public Class Sensor

    ' Event declara o evento e os dados que ele envia

    Public Event Aberta(local As String)
    Public Event Fechada()

    ' RaiseEvent gera o evento. O sensor nao sabe quem vai reagir

    Public Sub Abrir()
        RaiseEvent Aberta("sala")
    End Sub

    Public Sub Fechar()
        RaiseEvent Fechada()
    End Sub

End Class

Module Alarm

    ' WithEvents: permite usar Handles com esta variavel

    Private WithEvents Porta As New Sensor()
    Private Aberturas As Integer = 0

    ' Handles liga o metodo ao evento. O nome do metodo eh livre

    Private Sub Porta_Aberta(local As String) Handles Porta.Aberta
        Aberturas = Aberturas + 1
        Console.WriteLine("Porta aberta: " & local & ", vezes: " & Aberturas)
    End Sub

    Private Sub Porta_Fechada() Handles Porta.Fechada
        Console.WriteLine("Porta fechada")
    End Sub

    ' Sem Handles: so reage depois do AddHandler

    Private Sub TocarSirene(local As String)
        Console.WriteLine("SIRENE na " & local)
    End Sub

    Sub Main()
        Porta.Abrir()
        Porta.Fechar()

        AddHandler Porta.Aberta, AddressOf TocarSirene ' Liga a sirene
        Porta.Abrir()

        RemoveHandler Porta.Aberta, AddressOf TocarSirene ' Desliga a sirene
        Porta.Abrir()
    End Sub

End Module

' RESPOSTA DO ITEM 5
'
' Porta aberta: sala, vezes: 1
' Porta fechada
' Porta aberta: sala, vezes: 2
' SIRENE na sala
' Porta aberta: sala, vezes: 3
'
' RESPOSTA DO ITEM 6 (so funciona no Windows)
'
' Private Sub Botao_Click(sender As Object, e As EventArgs) Handles Botao.Click
'     Texto.Text = "Ola, " & Campo.Text
' End Sub
'
' sender eh o componente que gerou o evento, e traz os dados do evento.
'
' Gerar x tratar: o sensor gera o evento com RaiseEvent, sem saber quem vai
' reagir. Quem trata eh o metodo ligado por Handles ou AddHandler. Um evento pode
' ter varios tratadores, ou nenhum.
' Aqui o Main simula o usuario. Em uma janela, quem gera o evento eh o usuario.
