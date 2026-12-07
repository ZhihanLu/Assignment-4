class Fish {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  int facing;
int turnCountdown;
  int minY;
  boolean active;

  Fish() {
    minY =110;
    position =new PVector();
    velocity =new PVector();
    acceleration=new PVector();
    active =false;
  }

  void spawn() {
    //reset the fish turning time to 0
    turnCountdown= 0;
    active =true;

    //fish will enter outside the screen
    float startX =-24;
    //facing 1 swim right, facing -1 swim left
    facing =1;
    //50% chance of which side fish enters
    if (random(1)<0.5){
      startX =width + 24;
      facing =-1;
    }
    //set the location fish appears
    position.set(startX,random(minY, bottomY));
    //fish velocity of swiming left-right, and up-down
    velocity.set(random(1.25, 2.45) * facing,random(-0.65, 0.65));
    acceleration.set(0,0);
  }

  void update() {
    //countdown reduce by 1
    turnCountdown--;
    if (turnCountdown<0) {
      //make the fish acceleration random
      acceleration.x =random(-0.035,0.035);
      acceleration.y =random(-0.08,0.08);
      //change the accleration around every 0.5 second
      turnCountdown =int(random(18,52));
    }

    velocity.add(acceleration);
  
    float speed =velocity.x*facing;
    //restrict the fish speed, so that it will not swim faster and faster
    //calculate and restrict horizontal speed
    if (speed <1.15) {
      speed =1.15;
    }
    if (speed >2.65) {
      speed =2.65;
    }
    
    //calculate and restrict vertical speed
    velocity.x =speed * facing;
    if (velocity.y <-1.05) {
      velocity.y =-1.05;
    }
    if (velocity.y >1.05) {
      velocity.y =1.05;
    }
    position.add(velocity);

    //check if fish swim outside the screen
    if (position.y <minY||position.y >bottomY) {
      if (position.y <minY) {
        //if beyond top screen, put it back to top
        position.y =minY;
      } else {
       //if beyond bottom screen, put it back to bottom
        position.y =bottomY;
      }
      //swim to the opposite side when touch the boundary
      velocity.y =-velocity.y;
      acceleration.y =-acceleration.y;
    }
    if (position.x <-24||position.x >width + 24) {
      //if swim outside the left, right screen ,stop the fish
      active=false;
    }
  }

//check if the fish hits the diver
  void checkCollision(Diver target) {
    //calculate the distance of fish and diver
    float dx =position.x -target.position.x;
    float dy =position.y -target.position.y;
    if (dx > -25&& dx<25 &&dy >-20&& dy< 20) {
      gameState = lost;
    }
  }

  void display() {
    pushMatrix();
    translate(position.x,position.y);
    scale(facing,1);
    imageMode(CENTER);
    image(fishImage,0,0,44,44);
    imageMode(CORNER);
    popMatrix();
  }
}
