Imports System.Runtime.CompilerServices

Public Module Strain
    <Extension()>
    Public Iterator Function Keep(Of T)(
        ByVal collection As IEnumerable(Of T),
        ByVal predicate As Func(Of T, Boolean)) As IEnumerable(Of T)

        If collection Is Nothing Then
            Throw New ArgumentNullException(NameOf(collection))
        End If
        If predicate Is Nothing Then
            Throw New ArgumentNullException(NameOf(predicate))
        End If

        For Each item As T In collection
            If predicate(item) Then
                Yield item
            End If
        Next
    End Function

    <Extension()>
    Public Function Discard(Of T)(
        ByVal collection As IEnumerable(Of T),
        ByVal predicate As Func(Of T, Boolean)) As IEnumerable(Of T)

        If predicate Is Nothing Then
            Throw New ArgumentNullException(NameOf(predicate))
        End If

        Return collection.Keep(Function(item) Not predicate(item))
    End Function
End Module
