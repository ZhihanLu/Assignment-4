//here is my assignment.
PImage seaImage;
PImage diverImage;
PImage fishImage;
PImage closedChestImage;
PImage openChestImage;
PImage keyImage;

void setup(){
  size(400,400);
  frameRate(60);
  
  //upload images
  seaImage =loadImage("background.png");
  diverImage=loadImage("Diver.png");
  fishImage=loadImage("fish.png");
  closedChestImage=loadImage("chest.png");
  openChestImage=loadImage("chestOpen.png");
  keyImage=loadImage("key.png");
