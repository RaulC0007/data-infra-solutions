class Character {
    [int]$Strength
    [int]$Dexterity
    [int]$Constitution
    [int]$Intelligence
    [int]$Wisdom
    [int]$Charisma
    [int]$HitPoints

    Character() {
        $this.Strength = $this.RollAbility()
        $this.Dexterity = $this.RollAbility()
        $this.Constitution = $this.RollAbility()
        $this.Intelligence = $this.RollAbility()
        $this.Wisdom = $this.RollAbility()
        $this.Charisma = $this.RollAbility()
        $this.HitPoints = 10 + [Character]::GetModifier($this.Constitution)
    }

    [int] RollAbility() {
        $rolls = 1..4 | ForEach-Object { Get-Random -Minimum 1 -Maximum 7 }
        $sorted = $rolls | Sort-Object
        $sum = 0
        for ($i = 1; $i -lt $sorted.Length; $i++) {
            $sum += $sorted[$i]
        }
        return $sum
    }

    static [int] GetModifier([int]$Score) {
        return [int][Math]::Floor(($Score - 10) / 2.0)
    }
}
