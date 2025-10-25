void setup() {
  size (240, 300);
}

void draw() {
  background(255);
  strokeWeight(1);
  for (int i = 0; i<=240; i=i+15){
    delay(50);
    for (int j = 0; j<=300; j=j+15){
     int a=int(random(6));
     int b=int(random(6));
     drawDownSector(i,j,a,b); 
     drawUpSector(i,j,a,b); 
    }
  }
}

void drawDownSector(int posx,int posy, int randup, int randdown){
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
    if (randdown == 5){
  line(0+posx, 0+posy, 0+posx,5+posy);
  line(0+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,10+posy);
  }
    if (randdown == 6){

  }
}

void drawUpSector(int posx,int posy, int randup, int randdown){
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
  line(5+posx, 5+posy, 5+posx,5+posy);
  line(5+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,0+posy);
  }
    if (randup == 4){
  line(0+posx, 10+posy, 5+posx,10+posy);
  line(5+posx, 10+posy, 5+posx,0+posy);
  line(5+posx, 0+posy, 10+posx,0+posy);
  }
    if (randup == 5){
  line(0+posx, 10+posy, 0+posx,5+posy);
  line(0+posx, 5+posy, 10+posx,5+posy);
  line(10+posx, 5+posy, 10+posx,0+posy);
  }
    if (randup == 6){
  }
}
