void setup() {
  size (800, 1000);
}

void draw() {
  background(255);
  strokeWeight(4);
  for (int i = 0; i<=800; i=i+100){
    delay(50);
    for (int j = 0; j<=1000; j=j+100){
     int a=int(random(10));
     int b=int(random(10));
     drawDownSector(i,j,a); 
     drawUpSector(i,j,b); 
    }
  }
}

void drawDownSector(int posx,int posy, int randdown){
  if (randdown == 0){
  line(0+posx, 0+posy, 100+posx, 0+posy);
  line(100+posx,0+posy,100+posx,100+posy);
  }
  if (randdown == 1){
  line(0+posx, 0+posy, 0+posx,100+posy);
  line(0+posx, 100+posy, 100+posx,100+posy); 
  }
  if (randdown == 2){
  line(0+posx, 0+posy, 0+posx,50+posy);
  line(0+posx, 50+posy, 50+posx,50+posy);
  line(50+posx, 50+posy, 50+posx,100+posy);
  line(50+posx, 100+posy, 100+posx,100+posy);
  }
  if (randdown == 3){
  line(0+posx, 0+posy, 50+posx,0+posy);
  line(50+posx, 0+posy, 50+posx,50+posy);
  line(50+posx, 50+posy, 100+posx,50+posy);
  line(100+posx, 50+posy, 100+posx,100+posy);
  }
    if (randdown == 4){
  line(0+posx, 0+posy, 50+posx,0+posy);
  line(50+posx, 0+posy, 50+posx,100+posy);
  line(50+posx, 100+posy, 100+posx,100+posy);
  }
    if (randdown == 5){
  line(0+posx, 0+posy, 0+posx,50+posy);
  line(0+posx, 50+posy, 100+posx,50+posy);
  line(100+posx, 50+posy, 100+posx,100+posy);
  }
    if (randdown == 6){

  }
}

void drawUpSector(int posx,int posy, int randup){
  if (randup == 0){
  line(0+posx, 100+posy, 0+posx, 0+posy);
  line(0+posx,0+posy,100+posx,0+posy);
  }
  if (randup == 1){
  line(0+posx, 100+posy, 100+posx,100+posy);
  line(100+posx, 100+posy, 100+posx,0+posy); 
  }
  if (randup == 2){
  line(0+posx, 100+posy, 0+posx,50+posy);
  line(0+posx, 50+posy, 50+posx,50+posy);
  line(50+posx, 50+posy, 50+posx,0+posy);
  line(50+posx, 0+posy, 100+posx,0+posy);
  }
  if (randup == 3){
  line(0+posx, 100+posy, 50+posx,100+posy);
  line(50+posx, 50+posy, 50+posx,50+posy);
  line(50+posx, 50+posy, 100+posx,50+posy);
  line(100+posx, 50+posy, 100+posx,0+posy);
  }
    if (randup == 4){
  line(0+posx, 100+posy, 50+posx,100+posy);
  line(50+posx, 100+posy, 50+posx,0+posy);
  line(50+posx, 0+posy, 100+posx,0+posy);
  }
    if (randup == 5){
  line(0+posx, 100+posy, 0+posx,50+posy);
  line(0+posx, 50+posy, 100+posx,50+posy);
  line(100+posx, 50+posy, 100+posx,0+posy);
  }
    if (randup == 6){
  }
}
