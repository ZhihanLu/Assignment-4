class Diver{
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  int facing;
  
  Diver(float x,float y){
    position =new PVector(x, y);
    velocity =new PVector();
    acceleration =new PVector();
    facing =1;
  }
  void update() {
    //recording moving direction
    int horizontal=0;
    int vertical=0;
    
    //key to control the direction
    if(leftHeld){
      horizontal--;
    }
    if(rightHeld){
      horizontal++;
    }
    if(upHeld){
      vertical--;
    }
    if(downHeld){
      vertical++;
    }
    
    //make the acceleration smaller when not going horizontal or vertical
    float swimAcceleration =0.6;
    if (horizontal!= 0&&vertical!=0) {
      swimAcceleration =0.4;
    }
    acceleration.x =horizontal *swimAcceleration;
    acceleration.y =vertical *swimAcceleration;
    
    // make the diver rapidly accelerate
    velocity.add(acceleration);
    //when not pressing, diver will not stop
    velocity.x =velocity.x *0.82;
    velocity.y =velocity.y *0.82;
    
    position.add(velocity);
    
    //restrict updown and leftright boundary
    if (position.x<15) {
      position.x=15;
    }
    if (position.x>width-15) {
      position.x =width-15;
    }
    if(position.y<63) {
      position.y=63;
    }
    if (position.y>bottomY){
      position.y= bottomY;
    }
    
    //set the facing location
    if (horizontal!=0){
      facing=horizontal;
    }
  }
  
  void display() {
    pushMatrix();
    translate(position.x, position.y);
    scale(facing, 1);
    imageMode(CENTER);
    image(diverImage, 0.6, 0, 40, 40);
    imageMode(CORNER);
    popMatrix();
  }
}
