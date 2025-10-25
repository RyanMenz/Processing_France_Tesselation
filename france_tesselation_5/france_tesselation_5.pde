void setup() {
  size (360, 450);
  rectMode(CORNER);
  colorMode(RGB);
}

void draw() {
  background(148,210,189);
  strokeWeight(1);
  for (int i = 0; i<=360; i=i+10){
    int xloopshift=-20*i/10;
    int yloopshift=15*i/10;
    int iloopshift=(20*i/10);
    int jloopshift=(-15*i/10);
   delay(30);
    for (int j = 0; j<=450; j=j+15){
     int xshift=15*j/15;
     int yshift=20*j/15;
     int a=int(random(7));
     int b=int(random(7));
     int c=int(random(8));
     noStroke();
     colorSelector(c,xshift,yshift,xloopshift,yloopshift,a,b);
     colorSelector(c,xshift,yshift,iloopshift,jloopshift,a,b);
     drawDownSector(xshift,yshift,xloopshift,yloopshift,a,b); 
     drawUpSector(xshift,yshift,xloopshift,yloopshift,a,b); 
     drawDownSector(xshift,yshift,iloopshift,jloopshift,a,b); 
     drawUpSector(xshift,yshift,iloopshift,jloopshift,a,b); 
    }
  }
}

void colorSelector(int randColor,int xsh,int ysh, int xlsh, int ylsh, int randup, int randdown){
  int posx=xsh+xlsh;
  int posy=ysh+ylsh;
  if(randColor==0){
    fill(0,95,115);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==1){
    fill(10,147,150);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==2){
    fill(148,210,189);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==3){
    fill(233,216,166);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==4){
    fill(238,155,0);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==5){
    fill(202,103,2);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==6){
    fill(187,62,3);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==7){
    fill(174,32,18);
    rect(posx-2,posy-3,11,11,3);
  }
  if(randColor==8){
    fill(155,34,38);
    rect(posx-2,posy-3,11,11,3);
  }
}

void drawDownSector(int xsh,int ysh, int xlsh, int ylsh, int randup, int randdown){
  int posx=xsh+xlsh;
  int posy=ysh+ylsh;
 // stroke(255);
 // line(0+posx,0+posy,0+posx,-5+posy);
 // line(10+posx,0+posy,15+posx,0+posy);
 // line(0+posx,10+posy,-5+posx,10+posy);
 // line(10+posx,10+posy,10+posx,15+posy);
 // stroke(200);
//  line(0+posx, 0+posy, 10+posx, 0+posy);
 // line(10+posx,0+posy,10+posx,10+posy);
 // line(0+posx, 0+posy, 0+posx,10+posy);
 // line(0+posx, 10+posy, 10+posx,10+posy); 
  stroke(0);
  if (randdown == 0){
  line(0+posx, 0+posy, 10+posx, 0+posy);
  line(10+posx,0+posy,10+posx,10+posy);
  }
  if (randdown == 1){
  line(0+posx, 0+posy, 0+posx,10+posy);
  line(0+posx, 10+posy, 10+posx,10+posy); 
  }
  if (randdown == 2){
  line(0+posx, 0+posy, 0+posx,5+posy);
  line(0+posx, 5+posy, 5+posx,5+posy);
  line(5+posx, 5+posy, 5+posx,10+posy);
  line(5+posx, 10+posy, 10+posx,10+posy);
  }
  if (randdown == 3){
  line(0+posx, 0+posy, 5+posx,0+posy);
  line(5+posx, 0+posy, 5+posx,5+posy);
  line(5+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,10+posy);
  }
    if (randdown == 4){
  line(0+posx, 0+posy, 5+posx,0+posy);
  line(5+posx, 0+posy, 5+posx,10+posy);
  line(5+posx, 10+posy, 10+posx,10+posy);
  }
    if ((randdown == 5)&&(randup==4)){
    }
    if ((randdown == 5)&&(randup!=4)){
  line(0+posx, 0+posy, 0+posx,5+posy);
  line(0+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,10+posy);
  }
    if (randdown == 6){
 // line(0+posx, 0+posy, 10+posx,10+posy);
  }
}

void drawUpSector(int xsh,int ysh, int xlsh, int ylsh, int randup, int randdown){
  int posx=xsh+xlsh;
  int posy=ysh+ylsh;
  if (randup == 0){
  line(0+posx, 10+posy, 0+posx, 0+posy);
  line(0+posx,0+posy,10+posx,0+posy);
  }
  if (randup == 1){
  line(0+posx, 10+posy, 10+posx,10+posy);
  line(10+posx, 10+posy, 10+posx,0+posy); 
  }
  if (randup == 2){
  line(0+posx, 10+posy, 0+posx,5+posy);
  line(0+posx, 5+posy, 5+posx,5+posy);
  line(5+posx, 5+posy, 5+posx,0+posy);
  line(5+posx, 0+posy, 10+posx,0+posy);
  }
  if (randup == 3){
  line(0+posx, 10+posy, 5+posx,10+posy);
  line(5+posx, 10+posy, 5+posx,5+posy);
  line(5+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,0+posy);
  }
    if (randup == 4){
  line(0+posx, 10+posy, 5+posx,10+posy);
  line(5+posx, 10+posy, 5+posx,0+posy);
  line(5+posx, 0+posy, 10+posx,0+posy);
  }
    if ((randup == 5)&&(randdown==4)){
    }
    if ((randup == 5)&&(randdown!=4)){
  line(0+posx, 10+posy, 0+posx,5+posy);
  line(0+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,0+posy);
  }
    if (randup == 6){
    //  line(0+posx, 10+posy, 10+posx,0+posy);
  }
}
