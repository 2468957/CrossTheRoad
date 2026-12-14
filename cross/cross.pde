

/////////////////////////////////////////////////////
// How to Play:                                    //
// 1. Use the arrow keys to move the player.       //
// 2. Avoid the cars while crossing the road.      //
// 3. Reach the top of the screen to win.          //
// 4. Hitting a car will cause the player to lose. //
// 5. Press R to restart the game.                 //
/////////////////////////////////////////////////////

Player player;
ArrayList<Car> cars;//Declare a variable called cars to hold a list of cars.
int redTime=0;//How long the red effect lasts
boolean gameOver=false;//Check if the game has ended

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

if(gameOver==false){
  player.update();
}
player.display();//Draw this player.

//Check if the player has reached the finish area.



//Show the win message when the player reaches the finish area.
if(player.position.y<=55){
  fill(0);
  textSize(28);
  text("YOU WIN!",125,40);
}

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
if(redTime==0&&gameOver==false){
  redTime=60;//Keep the red effect for 60 frames
gameOver=true;//Stop the player after collision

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
    fill(255);//White text
textSize(28);
text("YOU LOSE!",125,200);//Show lose message
//Reduce the timer once per frame so the effect can disappear.
redTime=redTime-1;//Reduce the timer by 1 each frame
}//if4


}//draw

void keyPressed(){//Restart
  if(key=='r'||key=='R'){
    player.position.x=200;
    player.position.y=365;
    redTime=0;
gameOver=false;//Allow the player to move again
  }
}
