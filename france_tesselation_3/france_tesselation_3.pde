void setup() {
  size (240, 300);
}

void draw() {
  background(255);
  strokeWeight(1);
  for (int i = 0; i<=240; i=i+10){
    int xloopshift=-15*i/10;
    int yloopshift=10*i/10;
    int iloopshift=15*i/10;
    int jloopshift=-10*i/10;
    delay(50);
    for (int j = 0; j<=300; j=j+15){
     int xshift=10*j/15;
     int yshift=15*j/15;
     int a=int(random(7));
     int b=int(random(7));
     drawDownSector(xshift,yshift,xloopshift,yloopshift,a,b); 
     drawUpSector(xshift,yshift,xloopshift,yloopshift,a,b); 
     drawDownSector(xshift,yshift,iloopshift,jloopshift,a,b); 
     drawUpSector(xshift,yshift,iloopshift,jloopshift,a,b); 
    }
  }
}

void drawDownSector(int xsh,int ysh, int xlsh, int ylsh, int randup, int randdown){
  int posx=xsh+xlsh;
  int posy=ysh+ylsh;
  stroke(250);
  line(0+posx,0+posy,0+posx,-5+posy);
  line(10+posx,0+posy,15+posx,0+posy);
  line(0+posx,10+posy,-5+posx,10+posy);
  line(10+posx,10+posy,10+posx,15+posy);
  stroke(150);
  line(0+posx, 0+posy, 10+posx, 0+posy);
  line(10+posx,0+posy,10+posx,10+posy);
  line(0+posx, 0+posy, 0+posx,10+posy);
  line(0+posx, 10+posy, 10+posx,10+posy); 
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
