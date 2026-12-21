Imports System.Collections.Generic

Public Module Sieve
    Public Function Primes(ByVal limit As Integer) As Integer()
        If limit < 0 Then
            Throw New ArgumentOutOfRangeException(NameOf(limit), "Limit must be non-negative.")
        End If

        If limit < 2 Then
            Return Array.Empty(Of Integer)()
        End If

        Dim isComposite(limit) As Boolean
        Dim maxCheck As Integer = CInt(Math.Floor(Math.Sqrt(limit)))

        For p As Integer = 2 To maxCheck
            If Not isComposite(p) Then
                For multiple As Integer = p * p To limit Step p
                    isComposite(multiple) = True
                Next
            End If
        Next

        Dim results As New List(Of Integer)()
        For candidate As Integer = 2 To limit
            If Not isComposite(candidate) Then
                results.Add(candidate)
            End If
        Next

        Return results.ToArray()
    End Function
End Module
