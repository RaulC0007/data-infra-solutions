Imports System.Collections.Generic

Public Module ScrabbleScore
    Private ReadOnly letterValues As New Dictionary(Of Char, Integer) From {
        {"A"c, 1}, {"E"c, 1}, {"I"c, 1}, {"O"c, 1}, {"U"c, 1}, 
        {"L"c, 1}, {"N"c, 1}, {"R"c, 1}, {"S"c, 1}, {"T"c, 1},
        {"D"c, 2}, {"G"c, 2},
        {"B"c, 3}, {"C"c, 3}, {"M"c, 3}, {"P"c, 3},
        {"F"c, 4}, {"H"c, 4}, {"V"c, 4}, {"W"c, 4}, {"Y"c, 4},
        {"K"c, 5},
        {"J"c, 8}, {"X"c, 8},
        {"Q"c, 10}, {"Z"c, 10}
    }
    
    Public Function Score(ByVal input As String) As Integer
        If String.IsNullOrEmpty(input) Then
            Return 0
        End If
        
        Dim totalScore As Integer = 0
        
        For Each c As Char In input.ToUpper()
            If letterValues.ContainsKey(c) Then
                totalScore += letterValues(c)
            End If
        Next
        
        Return totalScore
    End Function
End Module