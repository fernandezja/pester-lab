function Get-StarwarsForceGreeting {
    param(
        [string]$Name = "Padawan"
    )

    return "The Force is strong with you, $Name!"
}