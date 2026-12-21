Imports System.Collections.Generic

Public Module Series
    Public Function Slices(ByVal numbers As String, ByVal sliceLength As Integer) As String()
        ' Validate inputs
        If sliceLength <= 0 Then
            Throw New ArgumentException("slice length must be positive")
        End If
        
        If sliceLength > numbers.Length Then
            Throw New ArgumentException("slice length cannot exceed string length")
        End If
        
        Dim result As New List(Of String)
        
        ' Extract all contiguous substrings of the given length
        For i As Integer = 0 To numbers.Length - sliceLength
            result.Add(numbers.Substring(i, sliceLength))
        Next
        
        Return result.ToArray()
    End Function
End Module