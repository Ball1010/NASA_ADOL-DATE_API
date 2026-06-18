#NASA Astrological Photo Of the Day [APOD]
# A) Saves the Daily Photo of day '$suf' into folder $date 
# B) Change $suf , but keep in same date format to pick a daily picture.






######################################################################
#C)
#To get '$NasaAPIKeys' go to https://api.nasa.gov/
#Erase 'YOUR NASA ACCESS here after'='' and replace with code given in email.
#+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
$NasaAPIKeys = "?api_key=#YOUR NASA ACCESS here after'=' "

#Variables
##################################
$APOD_URL = "https://api.nasa.gov/planetary/apod"
$suf ="&date=2025-05-25"
$date ="May252025"


##Logic For Program
$responseJson = Invoke-WebRequest -Uri "$($APOD_URL)/$NasaAPIKeys$($suf)" -UseBasicParsing

$response = $responseJson | ConvertFrom-Json
$response
$apodDate = $response.date
$apodExplain = $response.explanation
$apodTitle = $response.title
$apodHDUrl = $response.hdurl

#*****************************************************************************************
#2nd set of variables
$descriptPath = "C:\Users\NASA\$($date)\final.txt"
$imagePath = "C:\Users\NASA\$($date)final.jpg"

New-Item -Path $descriptPath -ItemType "File" -Value "Date: $($apodDate)`r`n`r`nTitle: $($apodTitle)`r`n`r`nDescription: $($apodExplain)`r`n`r`n" -Force
Invoke-WebRequest -Uri $apodHDUrl -OutFile $imagePath 
