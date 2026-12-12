pipeline {
    agent any
    stages {
        stage('Kurs NBP i wycena') {
            steps {
                powershell '''
                    $ErrorActionPreference = 'Stop'

                    $waluta = 'USD'
                    $kwota = 250
                    $url = "https://api.nbp.pl/api/exchangerates/rates/a/$waluta/?format=json"

                    $dane = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 30
                    $notowanie = $dane.rates[0]

                    $kurs = [decimal]$notowanie.mid
                    $wartosc = $kwota * $kurs

                    Write-Output ('Waluta: {0}' -f $dane.code)
                    Write-Output ('Data publikacji: {0}' -f $notowanie.effectiveDate)
                    Write-Output ('Tabela NBP: {0}' -f $notowanie.no)
                    Write-Output ('Kurs sredni: 1 {0} = {1:F4} PLN' -f $dane.code, $kurs)
                    Write-Output ('Wycena: {0:F2} {1} = {2:F2} PLN' -f $kwota, $dane.code, $wartosc)
                '''
            }
        }
    }
}
