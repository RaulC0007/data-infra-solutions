Public Module SquareRoot
    Public Function SquareRoot(ByVal radicand As Integer) As Integer
        If radicand <= 0 Then
            Throw New ArgumentOutOfRangeException(NameOf(radicand), "Radicand must be a positive integer.")
        End If

        Dim low As Long = 1
        Dim high As Long = radicand
        Dim target As Long = radicand

        While low <= high
            Dim mid As Long = low + (high - low) \ 2
            Dim square As Long = mid * mid

            If square = target Then
                Return CInt(mid)
            ElseIf square < target Then
                low = mid + 1
            Else
                high = mid - 1
            End If
        End While

        Return CInt(high)
    End Function
End Module
