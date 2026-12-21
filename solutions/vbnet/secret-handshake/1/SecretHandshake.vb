Imports System.Collections.Generic

Public Module SecretHandshake
    Public Function Commands(ByVal commandValue As Integer) As String()
        Dim actions As New List(Of String)
        
        ' Check each bit and add corresponding action
        If (commandValue And 1) <> 0 Then
            actions.Add("wink")
        End If
        
        If (commandValue And 2) <> 0 Then
            actions.Add("double blink")
        End If
        
        If (commandValue And 4) <> 0 Then
            actions.Add("close your eyes")
        End If
        
        If (commandValue And 8) <> 0 Then
            actions.Add("jump")
        End If
        
        ' If bit 4 is set, reverse the order
        If (commandValue And 16) <> 0 Then
            actions.Reverse()
        End If
        
        Return actions.ToArray()
    End Function
End Module