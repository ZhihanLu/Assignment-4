//here is my assignment;

int PLAYING;
int surfaceY;
int bottomY;
int won;
int lost;

int gameState;
int keyCount;

PImage seaImage;
PImage diverImage;
PImage fishImage;
PImage closedChestImage;
PImage openChestImage;
PImage keyImage;

Diver diver;
Chest[] chests;
Fish[] fish;

boolean leftHeld;
boolean rightHeld;
boolean upHeld;
boolean downHeld;

void setup(){
  size(400,400);
  frameRate(60);
  
  //restrict bottom and surface area
  surfaceY=79;
  bottomY=354;
  
  //game state
  PLAYING=0;
  won=1;
  lost=2;
  
  //upload images
  seaImage =loadImage("background.png");
  diverImage=loadImage("Diver.png");
  fishImage=loadImage("fish.png");
  closedChestImage=loadImage("chest.png");
  openChestImage=loadImage("chestOpen.png");
  keyImage=loadImage("key.png");
  resetGame();
}

  //to reset the game
  void resetGame(){
    //new diver in the middle
    diver=new Diver (width/2, surfaceY-8);
    
    //create 3 chests
    chests = new Chest[3];
    chests[0]=new Chest(72,286);
    chests[1]=new Chest(206,332);
    chests[2]=new Chest(331,246);
    
    //create 5 fish
    fish = new Fish[5];
     for (int i = 0; i < fish.length; i++) {
      fish[i]=new Fish();
    }
    
    gameState=PLAYING;
  }
  
  void draw(){
    //if game is in playing state, use updateGmae()
    if (gameState==PLAYING){
      updateGame();
    }
    
    //ensure the game is still playing
    if (gameState==PLAYING){
      imageMode(CORNER);
      image(seaImage,0,0,width,height);
      
      //draw 3 chests
      for(int i=0; i<chests.length;i++){
        chest[i].display();
      }
      
      //draw 5 fishes
      for (int i=0; i<fish.length;i++){
      fish[i].display();
      }
    
      
      //draw diver and keys
      diver.display();
      drawKeys();
  } else {
    drawResult();
  }
  }

  
      //update diver location and create new fish
      void updateGame(){
        diver.update();
        
        if(gameState==PLAYING){
          //reset key count to 0
          //every chest only count for 1, will not repear counting
          keyCount = 0;
          
          for(int i=0;i<chests.length;i++){
            //if diver approach the chest,chest will open, in chest tab
            chests[i].update(diver.position);
            //if the chest is opened, add 1 key
            if (chests[i].opened){
              keyCount++;
            }
          }
          //the win condition have 2 parts: collect 3 keys && return to the surface
          if (keyCount == chests.length&& diver.position.y< surfaceY){
            gameState = won;
          }
        }
      }
      
      void drawKeys(){
        //rotate the image
        imageMode(CENTER);
        for(int i=0;i<keyCount; i++){
          pushMatrix();
          //gap between each keys is 20
          translate(width-65+i*20,22);
          rotate(2.356);
          image(keyImage,0,0,23,23);
          popMatrix();
        }
        imageMode(CORNER);
      }
      
      //check game win or lose
      void drawResult(){
        background(80,110,140);
        fill(225);
        textSize(44);
        if (gameState==won){
          text("YOU WIN !!", width / 2, 158);
        } else {
           text("GAME OVER", width / 2, 158);
        }
        textSize(21);
        text("press R to restart", width / 2, 220);
      }
      
      void keyPressed(){
        //press r to reset the game
        if(key=='r'){
          resetGame();
          //press w/a/s/d to control the diver
        }
        
        //press w to move up.
        if(key=='w'){
          upHeld = true;
        }
        
        //press a to move left.
        if (key=='a'){
          leftHeld =true;
        }
        
        //press s to move down.
        if (key=='s'){
          downHeld=true;
        }
        
        //press d to move right.
        if(key=='d'){
          rightHeld=true;
        }
      }
      
      void keyReleased(){
        if(key=='a'){
          leftHeld=false;
        }
        
        if(key=='d'){
          rightHeld=false;
        }
        
        if(key=='w'){
          upHeld=false;
        }
        if (key=='s'){
          downHeld=false;
        }
      }
        
