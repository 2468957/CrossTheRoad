
Player player;
ArrayList<Car> cars;//Declare a variable called cars to hold a list of cars.
int redTime=0;//How long the red effect lasts

void setup(){//setup
  size (400,400);
  player = new Player();
  cars=new ArrayList<Car>();//Actually create an empty list of cars
  cars.add(new Car(60,112,2));//Lane 1-Car 1, then add it to the list
                              //new Car(60, 112, 2)-- creates a new car based on the Car class.
                              //cars.add(...)-- adds this new car to the list.
cars.add(new Car(310,112,2));//Lane 1-Car 2
cars.add(new Car(185,112,2));//Lane 1-Car 3
cars.add(new Car(260,200,-2));//Lane 2-Car 1
cars.add(new Car(370,200,-2));//Lane 2-Car 3
cars.add(new Car(50,200,-2));//Lane 2-Car 2
cars.add(new Car(120,287,3));//Lane 3-Car 1
cars.add(new Car(340,287,3));//Lane 3-Car 2


}//setup
void draw(){//draw
  background(186,216,176);

 noStroke();
fill(82,97,107);
rect(0,70,400,260);

fill(245);
for(int x=10;x<400;x+=55)//Starting from X=10Carry on painting right up to the edge of the canvas.
                          //Move 55 pixels to the right each time.
  rect(x,155,32,4);//Draw a small rectangle.
for(int x=10;x<400;x+=55) //Starting from X=10Carry on painting right up to the edge of the canvas.
                          //Move 55 pixels to the right each time. 
  rect(x,245,32,4);
// Update and display all cars
for(int i=0; i<cars.size(); i++){//Move and draw every car once per frame.
Car car= cars.get(i);//Retrieve the current car from the cars list, then give it a temporary name car
car.update();//Update the location of this vehicle.
car.display();//Draw this car.
}

player.update();//Update and display the player.
player.display();//Draw this player.
// Update and display all cars
for(int i=0;i<cars.size();i++){ //for
                                //Use a separate loop to check collisions without moving the cars again.
                                //The same collision check works for every car in the list. 
                                
Car car=cars.get(i);//Retrieve the car with the number i from the list of cars; let’s call it ‘car’ for now.

//First, check if the player is within the car's horizontal range.
if(player.position.x>car.position.x-31&&player.position.x<car.position.x+31){//if2
//If the player's x is > the car's center x - 31, 
//and the player's x is < the car's center x + 31, then execute the code inside.
//then execute the code inside.

//Only check the vertical range if the horizontal condition is true.
//Both conditions must be true for a collision.
if(player.position.y>car.position.y-24&&player.position.y<car.position.y+28){//if3
//If the player's y is > the car's center y-24, 
//and the player's y is < the car's center y + 28,

//Only start a new red effect when the previous effect has finished.
if(redTime==0){//if1
  redTime=60;//Keep the red effect for 60 frames

//Return the player to the starting position after a collision.
player.position.x=200;//Return to starting x
player.position.y=365;//Return to starting y
}//if1
}//if3
}//if2
}//for
//Draw the red effect after checking all cars.
//Keep the effect visible even after the player returns to the start.
if(redTime>0){//if4
  noStroke();
fill(255,0,0,100);//Semi transparent red
    noStroke();
    rect(0,0,400,400);//Red screen when collision happens
//Reduce the timer once per frame so the effect can disappear.
redTime=redTime-1;//Reduce the timer by 1 each frame
}//if4


}//draw
