int s = 3;
void setup() {
  size (3000, 1800);
  rectMode(CORNER);
  colorMode(RGB);
}

void draw() {
  background(148,210,189);
  strokeWeight(1*s);
  for (int i = 0; i<=470*s; i=i+10*s){
    int xloopshift=(-20*s)*i/(10*s);
    int yloopshift=(15*s)*i/(10*s);
    int iloopshift=(20*s)+(20*s*i/(10*s));
    int jloopshift=(-15*s)+(-15*s*i/(10*s));
   delay(5);
    for (int j = 0; j<=965*s; j=j+15*s){
     int xshift=15*s*j/(15*s);
     int yshift=20*s*j/(15*s);
     int a=6;//this section is to get rid of blank background squares with no glyph
     int b=6;
     int c=2;
     while((a==6)&&(b==6)&&(c==2)){
     a=int(random(7));
     b=int(random(7));
     c=int(random(8));
     }
     noStroke(); // this section does bottom-left half of image
     colorSelector(c,xshift,yshift,xloopshift,yloopshift,a,b);
     drawDownSector(xshift,yshift,xloopshift,yloopshift,a,b); 
     drawUpSector(xshift,yshift,xloopshift,yloopshift,a,b); 
     
     
     a=6; //this section is to get rid of blank background squares with no glyph
     b=6;
     c=2;
     while((a==6)&&(b==6)&&(c==2)){
     a=int(random(7));
     b=int(random(7));
     c=int(random(8));
     }
     noStroke();//this section does top right half of image
     colorSelector(c,xshift,yshift,iloopshift,jloopshift,a,b);
     drawDownSector(xshift,yshift,iloopshift,jloopshift,a,b); 
     drawUpSector(xshift,yshift,iloopshift,jloopshift,a,b); 
     
     
    }
  }
  saveFrame();
}

void colorSelector(int randColor,int xsh,int ysh, int xlsh, int ylsh, int randup, int randdown){
  int posx=xsh+xlsh;
  int posy=ysh+ylsh;
  if(randColor==0){
    fill(0,95,115);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==1){
    fill(10,147,150);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==2){
    fill(148,210,189);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==3){
    fill(233,216,166);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==4){
    fill(238,155,0);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==5){
    fill(202,103,2);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==6){
    fill(187,62,3);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==7){
    fill(174,32,18);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
  }
  if(randColor==8){
    fill(155,34,38);
    rect(posx-2*s,posy-3*s,11*s,11*s,3*s);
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
  line(0+posx, 0+posy, 10*s+posx, 0+posy);
  line(10*s+posx,0+posy,10*s+posx,10*s+posy);
  }
  if (randdown == 1){
  line(0+posx, 0+posy, 0+posx,10*s+posy);
  line(0+posx, 10*s+posy, 10*s+posx,10*s+posy); 
  }
  if (randdown == 2){
  line(0+posx, 0+posy, 0+posx,5*s+posy);
  line(0+posx, 5*s+posy, 5*s+posx,5*s+posy);
  line(5*s+posx, 5*s+posy, 5*s+posx,10*s+posy);
  line(5*s+posx, 10*s+posy, 10*s+posx,10*s+posy);
  }
  if (randdown == 3){
  line(0+posx, 0+posy, 5*s+posx,0+posy);
  line(5*s+posx, 0+posy, 5*s+posx,5*s+posy);
  line(5*s+posx, 5*s+posy, 10*s+posx,5*s+posy);
  line(10*s+posx, 5*s+posy, 10*s+posx,10*s+posy);
  }
    if (randdown == 4){
  line(0+posx, 0+posy, 5*s+posx,0+posy);
  line(5*s+posx, 0+posy, 5*s+posx,10*s+posy);
  line(5*s+posx, 10*s+posy, 10*s+posx,10*s+posy);
  }
    if ((randdown == 5)&&(randup==4)){//this section ensures there are no swastikas
    }
    if ((randdown == 5)&&(randup!=4)){
  line(0+posx, 0+posy, 0+posx,5*s+posy);
  line(0+posx, 5*s+posy, 10*s+posx,5*s+posy);
  line(10*s+posx, 5*s+posy, 10*s+posx,10*s+posy);
  }
    if (randdown == 6){
 // line(0+posx, 0+posy, 10+posx,10+posy);
  }
}

void drawUpSector(int xsh,int ysh, int xlsh, int ylsh, int randup, int randdown){
  int posx=xsh+xlsh;
  int posy=ysh+ylsh;
  if (randup == 0){
  line(0+posx, 10*s+posy, 0+posx, 0+posy);
  line(0+posx,0+posy,10*s+posx,0+posy);
  }
  if (randup == 1){
  line(0+posx, 10*s+posy, 10*s+posx,10*s+posy);
  line(10*s+posx, 10*s+posy, 10*s+posx,0+posy); 
  }
  if (randup == 2){
  line(0+posx, 10*s+posy, 0+posx,5*s+posy);
  line(0+posx, 5*s+posy, 5*s+posx,5*s+posy);
  line(5*s+posx, 5*s+posy, 5*s+posx,0+posy);
  line(5*s+posx, 0+posy, 10*s+posx,0+posy);
  }
  if (randup == 3){
  line(0+posx, 10*s+posy, 5*s+posx,10*s+posy);
  line(5*s+posx, 10*s+posy, 5*s+posx,5*s+posy);
  line(5*s+posx, 5*s+posy, 10*s+posx,5*s+posy);
  line(10*s+posx, 5*s+posy, 10*s+posx,0+posy);
  }
    if (randup == 4){
  line(0+posx, 10*s+posy, 5*s+posx,10*s+posy);
  line(5*s+posx, 10*s+posy, 5*s+posx,0+posy);
  line(5*s+posx, 0+posy, 10*s+posx,0+posy);
  }
    if ((randup == 5)&&(randdown==4)){//this section ensures there are no swastikas
    }
    if ((randup == 5)&&(randdown!=4)){
  line(0+posx, 10*s+posy, 0+posx,5*s+posy);
  line(0+posx, 5*s+posy, 10*s+posx,5*s+posy);
  line(10*s+posx, 5*s+posy, 10*s+posx,0+posy);
  }
    if (randup == 6){
    //  line(0+posx, 10+posy, 10+posx,0+posy);
  }
}
