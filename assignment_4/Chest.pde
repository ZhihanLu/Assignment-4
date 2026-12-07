class Chest{
  PVector position;
  boolean opened;
  
   Chest(float x, float y) {
    position = new PVector(x, y);
    opened = false;
}
  
  void update(PVector diverPosition){
    //calculate the distance between the diver and the chest
    float dx=diverPosition.x-position.x;
    float dy=diverPosition.y-position.y;
    if(opened==false){
      if(dx>-27&&dx<27){
        if (dy>-27&&dy<27){
          opened=true;
        }
      }
    }
  }
  void display(){
    imageMode(CENTER);
    if (opened){
      //make sure the two images of chesed are aligned
      image(openChestImage, position.x+0.1,position.y-4,61,61);
    }else{
      image(closedChestImage,position.x,position.y,61,61);
    }
    imageMode(CORNER);
    }
  }
