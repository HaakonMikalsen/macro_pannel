/*
  hei
  heiheiheiheiheiheiheiheiheiheiheiheihei

  heiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheiheihei
 */




/*
     32
     33!
     34Æ
     35#
     36¤
     37%
     38/
     39æ
     40)
     41=
     42(
     43
     4`4,
     45+
     46.
     47-
     480
     491
     502
     513
     524
     535
     546
     557
     568
     579
     58Ø
     59ø
     60;
     61\
     62:
     63_
     64"
     65A
     66B
     67C
     68D
     69E
     70F
     71G
     72H
     73I
     74J
     75K
     76L
     77M
     78N
     79O
     80P
     81Q
     82R
     83S
     84T
     85U
     86V
     87W
     88X
     89Y
     90Z
     91å
     92'
     93
     ¨94&
     95?
     96|
     97a
     98b
     99c
     100d
     101e
     102f
     103g
     104h
     105i
     106j
     107k
     108l
     109m
     110n
     111o
     112p
     113q
     114r
     115s
     116t
     117u
     118v
     119w
     120x
     121y
     122z
     123Å
     124
     125
     ^126§
     håkonu
     håkonu
     håkonuhåkonu
     håkonuhåkonu
*/

//https://www.arduino.cc/reference/en/language/functions/usb/keyboard/keyboardmodifiers/

#define bokstavAE 0x27
#define bokstavOO 0x3B
#define bokstavAA 0x5B
#define bokstavSlash 38

#include <EEPROM.h>
#include <Keyboard.h>




const int buttons[] = {2, 3, 4, 5, 6, 7};
const int buttonArrayLenght = sizeof(buttons) / sizeof(int);
const int hotKeySize = 8;
uint8_t emty[] = {0, 0, 0, 0, 0, 0, 0, 0};

uint8_t hotkeys[buttonArrayLenght][hotKeySize];

void setup() {
  Serial.begin(9600);
  Keyboard.begin();
  for (int i = 0; i < buttonArrayLenght; i++) {
    pinMode(buttons[i], INPUT_PULLUP);
  }
  fillArray();
}

void loop() {
  for (int i = 0; i < buttonArrayLenght; i++) {
    //Serial.print(i);
    //Serial.print(":");
    //Serial.print(digitalRead(buttons[i]));
    //Serial.println("");
    if (digitalRead(buttons[i]) == 0) {
      writeHotKey(i + 1);

    }
  }

  if (Serial.available() > 0) {
    String value = Serial.readStringUntil('\n');
    if (value.equals("isConnected?")) {
      Serial.println("yes");
      startReciving();
    }
  }
}



void writeHotKey(int hotKeyNumber) {
  int adress = 0;
  adress = adress + (8 * (hotKeyNumber - 1));

  uint8_t returnArray[8];
  for (int i = 0; i < 8; i++) {
    returnArray[i] = EEPROM.read(adress + i);
    delay(10);
  }
  for (int i = 0; i < 8; i++) {
    //Serial.print(returnArray[i]);
    //Serial.print(",");
    Keyboard.press(returnArray[i]);
    delay(10);
    //delay(30);

  }
  delay(70);
  Keyboard.releaseAll();
  delay(70);
  //Serial.println("");
  int count=0;
  for(int i=0;i<hotKeySize;i++){
      if(returnArray[i]==0){
        count++;
        }
    }
  if(count==hotKeySize){
      Keyboard.print("denne er tom");
    }
}

void writeHotkeyVals(uint8_t values[8] , int hotKeyNumber) {
  int adress = 0;
  adress = adress + (8 * (hotKeyNumber - 1));

  //Serial.println(adress);
  for (int i = 0; i < 8; i++) {
    EEPROM.update(adress + i, values[i]);
  }
  ////Serial.println("done");
}


void fillArray() {
  for (int i = 0; i > buttonArrayLenght; i++) {
    for (int j = 0; j > hotKeySize; j++) {
      hotkeys[i][j] = 0;
    }
  }
}



void startReciving() {
  for (int i = 0; i < buttonArrayLenght; i++) {
    while (Serial.available() == 0);
    for (int j = 0; j < hotKeySize; j++) {
      String value = Serial.readStringUntil(',');
      uint8_t valueInt = value.toInt();
      hotkeys[i][j] = valueInt;
    }
    Serial.print("done");
  }
  updateHotkeys();
}

void updateHotkeys() {
  for (int i = 0; i < buttonArrayLenght; i++) {
    writeHotkeyVals(hotkeys[i], i + 1);
  }
}
