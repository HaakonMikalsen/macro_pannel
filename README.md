# Hurtigtast panel
Hurtigtast panelet ble laget i 2023 som en bursdagsgave. Den er ment for videoredigering og andre programmer som krever lengre knappekombinasjoner. Boksen er programmerbar ved å kjøre et opplastingsprogram som lagrer tastene i EEPROM minnet.
![alt text](IMG_20230629_151404.jpg)

## Hardware
Boksen består av en Arduino Pro Micro loddet til et perfboard. Knappene er loddet til et til perfboard. Brettene er skrudd fast i topp og bunn lokket til den 3D-printede boksen.
![alt text](IMG_20230626_183308.jpg)
![alt text](IMG_20230628_195709.jpg)

## Software
### Arduino
Koden på Arduinoen leser av knappene på panelet og sjekker om den har mottatt en streng over seriell kommunikasjon. Hvis en knapp blir trykket, leser den av minnet og trykker på knappene som er lagret. 

Hvis den mottar en streng "isConnected?" så svarer den og opplastningsprogrammet starter opplastning. Den oppdaterer kun de tastene som har endret seg i EEPROM minnet. Dette bevarer EEPROM minnet sin livstid.  

Koden ligger i hotkeys/hotkeys.ino

### Opplastningsprogramm
Opplastningsprogrammet er skrevet i Processing.js. Den leser av seks tekstfiler og oversette knappene til numeriske verdier, kobler til Arduinoen og laster opp tastene. Programmet lager en skjerm og viser det den gjør til brukeren. Programmet er eksportert som en exe.
![alt text](image-2.png)
![alt text](image.png)
![alt text](image-1.png)

Koden ligger i hotkeyiploader.pde
## Manual
En bruker manual er inkludert i "manual.pdf".