Public Class SpaceAge
    Private Const EarthYearSeconds As Double = 31557600.0

    Private Const MercuryPeriod As Double = 0.2408467
    Private Const VenusPeriod As Double = 0.61519726
    Private Const EarthPeriod As Double = 1.0
    Private Const MarsPeriod As Double = 1.8808158
    Private Const JupiterPeriod As Double = 11.862615
    Private Const SaturnPeriod As Double = 29.447498
    Private Const UranusPeriod As Double = 84.016846
    Private Const NeptunePeriod As Double = 164.79132

    Private ReadOnly _seconds As Double

    Public Sub New(ByVal seconds As Integer)
        _seconds = CDbl(seconds)
    End Sub

    Private Function OnPlanet(ByVal orbitalPeriod As Double) As Double
        Return (_seconds / EarthYearSeconds) / orbitalPeriod
    End Function

    Public Function OnEarth() As Double
        Return OnPlanet(EarthPeriod)
    End Function

    Public Function OnMercury() As Double
        Return OnPlanet(MercuryPeriod)
    End Function

    Public Function OnVenus() As Double
        Return OnPlanet(VenusPeriod)
    End Function

    Public Function OnMars() As Double
        Return OnPlanet(MarsPeriod)
    End Function

    Public Function OnJupiter() As Double
        Return OnPlanet(JupiterPeriod)
    End Function

    Public Function OnSaturn() As Double
        Return OnPlanet(SaturnPeriod)
    End Function

    Public Function OnUranus() As Double
        Return OnPlanet(UranusPeriod)
    End Function

    Public Function OnNeptune() As Double
        Return OnPlanet(NeptunePeriod)
    End Function
End Class
