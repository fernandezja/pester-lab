BeforeAll {
    . "$PSScriptRoot/Get-StarwarsForceGreeting.ps1"
}

Describe "Get-StarwarsForceGreeting" {

    It "Should greet a Padawan by default" {
        Get-StarwarsForceGreeting |
            Should -Be "The Force is strong with you, Padawan!"
    }

    It "Should greet a specific Jedi (Luke)" {
        Get-StarwarsForceGreeting -Name "Luke" |
            Should -Be "The Force is strong with you, Luke!"
    }

    It "Should greet a specific Jedi (Yoda)" {
        Get-StarwarsForceGreeting -Name "Yoda" |
            Should -Be "The Force is strong with you, Yoda!"
    }

    It "Should return a string" {
        Get-StarwarsForceGreeting |
            Should -BeOfType [string]
    }
}