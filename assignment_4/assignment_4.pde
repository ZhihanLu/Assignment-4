//here is my assignment;

int PLAYING;
int surfaceY;
int bottomY;
int won;
int lost;

int gameState;
int keyCount;
int fishCountdown;

PImage seaImage;
PImage diverImage;
PImage fishImage;
PImage closedChestImage;
PImage openChestImage;
PImage keyImage;

boolean leftHeld;
boolean rightHeld;
boolean upHeld;
boolean downHeld;

Diver diver;
Chest[] chests;
Fish[] fish;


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
    
    //create 5 fish, appeara randomly
    fish = new Fish[5];
     for (int i = 0; i < fish.length; i++) {
      fish[i]=new Fish();
    }

    //cout down control when fish appear
    fishCountdown=42;
    
    //how many keys player collected
    keyCount=0;
    
    //reset the game playing state.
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
        chests[i].display();
      }
      
      //draw 5 fishes
      for (int i=0; i<fish.length;i++){
        //check if the fish is active(true/false)
        if (fish[i].active){
      fish[i].display();
      }
      }
    
      
      //draw diver and keys
      diver.display();
      drawKeys();
  } else {                      //if the game is not palying draw result.
    drawResult();
  }
  }

  
      //update diver location and create new fish
      void updateGame(){
        diver.update();
        
        //frame Count decrease by 1 per framne.
        fishCountdown--;
        //check if countdown finished
        if(fishCountdown<0){
          //no fish is created now
          boolean added =false;
          
          for (int i = 0; i < fish.length; i++) {
      //check if the fish is not active
  if (fish[i].active == false) {
    //check if the fish is not added
    if (added == false) {
      //if both statement are true, spawn a new fish
      fish[i].spawn();
      //set added to true, no fishes will be created
      added = true;
    }
  }
}
//spawn a new fish in around every 1 second
    fishCountdown = int(random(35, 70));
  }

      for (int i = 0; i < fish.length; i++) {
        
         //check if fish is active
        if (fish[i].active == true) {
      
      //check if game is playing state
        if(gameState==PLAYING){
          //update the fish position
          fish[i].update();
          //check if the fish is still active
          if(fish[i].active){
            //check if fish hits the diver
            fish[i].checkCollision(diver);
          }
        }
        }
      }
      if (gameState == PLAYING) {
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
          textAlign(CENTER, CENTER);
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
        
