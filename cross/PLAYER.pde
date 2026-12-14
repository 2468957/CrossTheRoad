class Player{//class
//Declare three Pvector variables to store the characters’ positions.  
  PVector position;
  PVector velocity;
  PVector acceleration;


Player(){//Pvector
//Creating a vector object and assigning a value to it
//Setting the character’s initial state
  position=new PVector (200,365);
  velocity = new PVector(0,0);
  acceleration = new PVector(0,0);
}//Pvector
 
void movement() {// void movement
  velocity.set(0, 0);
// Place the checks for the four directions here  
  if(keyPressed&&keyCode==RIGHT){
  velocity.x=2;
  }
  if (keyPressed&&keyCode ==DOWN) {
  velocity.y= 2;
  }
  if (keyPressed&&keyCode==LEFT){
  velocity.x=-2;
  }
  if (keyPressed&&keyCode==UP){
  velocity.y=-2;
  }
} //void movement


void update(){//update
movement();
//Add the acceleration to the velocity
position.add(velocity);//Apply velocity to the position so that the character actually moves.

position.x=constrain(position.x,6,394);//Restrict coordinates to prevent characters from running off the canvas
position.y=constrain(position.y,16,388);//Restrict coordinates to prevent characters from running off the canvas
}//update

void display() {//display
// Head
fill(245,203,165);  
ellipse(position.x,position.y-10,12,12);
//body
fill(83,168,138);
rect(position.x-5,position.y-4,10,16);

//Legs
stroke(52,114,90);
strokeWeight(2);
line(position.x-2,position.y+12,position.x-4,position.y+18);//Left leg
line(position.x+2,position.y+12,position.x+4,position.y+18);//Right leg
noStroke();

}//display
 }//class
