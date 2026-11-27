import processing.serial.*;

  

String[][] hotKeys = new String[8][8];
int[][] convertedHotKeys = new int[8][8];
int antallHotKeys =6;
int lengdeHotKeys =8;
int count =0;
Serial port;


void setup() {
  size(800, 800);
  background(255);
  //fillHotKeysWithEmty();
  //loadHotKeys();
  //convertToNumb();
  //connectSerial();
  //uploadHotKey();
  //exit();
}

void draw() {
  background(255);
  if (count==1) {
    fillHotKeysWithEmty();
  } else if (count==2) {
    loadHotKeys();
  } else if (count==3) {
    convertToNumb();
  } else if (count==4) {
    makeText("Kobler til... Ikke lukk programmet");
  } else if (count==5) {
    connectSerial();
  } else if (count==6) {
    makeText("Tilkoblet! laster opp... Ikke lukk programmet");
  } else if (count==7) {
    uploadHotKey();
  } else{
    makeText("Lastet opp! Du kan nå lukke programmet :)");
  }

  if (count>=2) {
    showHotkeys();
  }

  count++;
}





void fillHotKeysWithEmty() {//lager tom array
  for (int i =0; i<antallHotKeys; i++) {
    for (int j =0; j<lengdeHotKeys; j++) {
      hotKeys[i][j] ="0";
    }
    print(i+": ");
    println(hotKeys[i]);
  }

  println("filled \n ----------------------------------");
}


void loadHotKeys() { //legegr inn verdier
  String path = "./hotKey";
  String[] verdier;
  for (int i =0; i<antallHotKeys; i++) {
    verdier = loadStrings(path+(i+1)+".txt");
    for (int j =0; j<verdier.length; j++) {
      hotKeys[i][j]=verdier[j];
    }
    print(i+": ");
    println(hotKeys[i]);
  }
  println("loaded \n ----------------------------------");
}

void convertToNumb() { //gjør om til nummer
  for (int i =0; i<antallHotKeys; i++) {
    for (int j =0; j<lengdeHotKeys; j++) {
      int convertedNumber;
      char stringToChar;
      //println("i:"+i+" , j:"+j);
      if (hotKeys[i][j].equals("CTRL")) { //testet
        convertedNumber =128;
      } else if (hotKeys[i][j].equals("å")) {//testet
        convertedNumber =91;
      } else if (hotKeys[i][j].equals("ø")) {//testet
        convertedNumber =59;
      } else if (hotKeys[i][j].equals("æ")) {//testet
        convertedNumber =39;
      } else if (hotKeys[i][j].equals("WINDOWS")) { //testet
        convertedNumber =131;
      } else if (hotKeys[i][j].equals("SHIFT")) { //testet
        convertedNumber =129;
      } else if (hotKeys[i][j].equals("ALT")) { //testet
        convertedNumber =130;
      } else if (hotKeys[i][j].equals("0")) { //testet
        convertedNumber =0;
      } else if (hotKeys[i][j].equals("NULL")) { //testet
        convertedNumber =48;
      }else if (hotKeys[i][j].equals("TAB")) { //testet
        convertedNumber =179;
      }else if (hotKeys[i][j].equals("ENTER")) { //testet
        convertedNumber =176;
      }else if (hotKeys[i][j].equals("DELETE")) { //testet
        convertedNumber =212;
      }else if (hotKeys[i][j].equals("ARROWUP")) { //testet
        convertedNumber =218;
      }else if (hotKeys[i][j].equals("ARROWDOWN")) { //testet
        convertedNumber = 217;
      }else if (hotKeys[i][j].equals("ARROWRIGHT")) { //testet
        convertedNumber =215;
      }else if (hotKeys[i][j].equals("ARROWLEFT")) { //testet
        convertedNumber =216;
      }else if (hotKeys[i][j].equals("+")) { //testet
        convertedNumber =45;
      }else if (hotKeys[i][j].equals("=")) { //testet
        convertedNumber =41;
      }else if (hotKeys[i][j].equals("-")) { //testet
        convertedNumber =47;
      }else {
        stringToChar = hotKeys[i][j].charAt(0);
        convertedNumber = int(stringToChar);
      }
      convertedHotKeys[i][j]=convertedNumber;
    }
  }
  
  //bare for feilsjekking
  for (int i =0; i<antallHotKeys; i++) {
    print(i+": ");
    for (int j =0; j<lengdeHotKeys; j++) {
      print(convertedHotKeys[i][j]+" ");
    }
    println("");
  }




  println("converted \n ----------------------------------");
}



void connectSerial() {
  printArray(Serial.list());
  try {
    port = new Serial(this, Serial.list()[0], 9600);
  } 
  catch (ArrayIndexOutOfBoundsException e) {
    //e.printStackTrace();
    port = null;
  }
  if (port == null) {
    drawErr();
    noLoop();
    println("not connected \n ----------------------------------");
  } else {
    port.write("isConnected?");
    while (true) {
      //println("pinginh"+"  ,  "+port.available());
      //port.write("isConnected?");
      if (port.available() > 0) {
        String value = port.readString();
        println("value: "+value);
        break;
      }
      delay(1000);
    }
    println("connected \n ----------------------------------");
  }
}


void uploadHotKey() {
  for (int i =0; i<antallHotKeys; i++) {
    while (true) {
      if (port.available() > 0||i==0) {
        String value;
        if (i!=0) {
          value = port.readString();
        } else {
          value = "";
        }
        println("value: "+value);
        if (value.equals("done")==true||i==0) {
          break;
        } else {
          println("dette var ikke det jeg ville ha :( : "+value);
        }
      }
      println("waiting");
      delay(1000);
    }
    String hotKeyForSending ="";
    for (int j=0; j<lengdeHotKeys; j++) {
      hotKeyForSending +=convertedHotKeys[i][j]+",";
    }
    port.write(hotKeyForSending);
    println("sendig hotkey: "+hotKeyForSending);
  }
  println("uploaded \n ----------------------------------");
}


void drawErr() {
  fill(150);
  //rect(20, 20,width-40, height/2);
  fill(255);
  fill(0);
  textSize(64);
  text("Ikke tilkoblet. Plugg inn og start ptogrammet på nytt", 20, 20, width-40, height/2);
}

void makeText(String textString) {
  fill(150);
  //rect(20, 20,width-40, height/2);
  fill(255);
  fill(0);
  textSize(64);
  text(textString, 20, 20, width-40, height/2);
}
void showHotkeys() {
  fill(150);
  rect(20, (height/4)*2, width-40, height/2-20);
  fill(255);
  fill(0);
  textSize(32);

  String textString ="laster opp disse:\n";
  for (int i =0; i<antallHotKeys; i++) {
    textString+=(i+1)+": ";
    for (int j =0; j<lengdeHotKeys; j++) {
      if (hotKeys[i][j]=="0") {
        //textString+=hotKeys[i][j];
      }else{
      textString+=hotKeys[i][j]+" ";
      }
    }
    textString+="\n";
  }
  
  text(textString, 20, (height/4)*2, width-40, height/2-20);
}

//void drawLoading(int staus) {
//  fill(0, 255, 0);
//  float  seventhWidth = width/7;
//  float startPosX =seventhWidth/2;
//  float startPosY =200;
//  float barHeight =50;
//  for (int i =0; i<staus; i++) {
//    rect(startPosX+(seventhWidth*i), startPosY, seventhWidth, barHeight);
//    redraw();
//  }
//}
