class Car{//class
  PVector position;
  PVector velocity;
  PVector acceleration;
  
Car(float x, float y, float speed){
  position=new PVector(x,y);
  velocity=new PVector(speed,0);
  acceleration= new PVector(0,0);
}//class

void update(){//update
 position.add(velocity);

if(position.x>400+25) {//if
                  //The car has moved 25 pixels beyond the righthand edge of the canvas
   position.x=-25;//Move the car back to the left hand side of the canvas
}//if

if (position.x<-25){//if
                    //If the car drives completely off the lefand kerb, let it reenter from the right.
    position.x=425;
}//if
}//update

void display(){//display
fill (234,162,103);
rect(position.x-25,position.y-12,50,24);//position refers to the centre position of the car
                                        //The width is 50, so half of that is 25.
                                        //The height is 24, so half of that is 12.
}//display
}//
