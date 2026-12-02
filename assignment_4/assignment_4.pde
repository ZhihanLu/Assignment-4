//here is my assignment;

int PLAYING;
int surfaceY;
int bottomY;

int gameState;

PImage seaImage;
PImage diverImage;
PImage fishImage;
PImage closedChestImage;
PImage openChestImage;
PImage keyImage;

Diver diver;
Chest[] chests;
Fish[] fish;

void setup(){
  size(400,400);
  frameRate(60);
  
  //restrict bottom and surface area
  surfaeY=79;
  bottomY=354;
  
  //upload images
  seaImage =loadImage("background.png");
  diverImage=loadImage("Diver.png");
  fishImage=loadImage("fish.png");
  closedChestImage=loadImage("chest.png");
  openChestImage=loadImage("chestOpen.png");
  keyImage=loadImage("key.png");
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
    
  }
  
  void draw(){
    //if game is in playing state, use updateGmae()
    if (gameState==PlAYING){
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
    }
      
      //draw diver and keys
      diver.display();
      
  }
  
      //update diver location and create new fish
      void updateGame(){
        diver.update();
        
