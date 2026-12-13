
Player player;
ArrayList<Car> cars;//Declare a variable called cars to hold a list of cars.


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
for(int i=0; i<cars.size(); i++){
Car car= cars.get(i);//Retrieve the current car from the cars list, then give it a temporary name car
car.update();//Update the location of this vehicle.
car.display();//Draw this car.
}
// Update and display all cars
player.update();//Update the location of this player.
player.display();//Draw this player.

for(int i=0;i<cars.size();i++){ //for
Car car=cars.get(i);//Retrieve the car with the number i from the list of cars; let’s call it ‘car’ for now.
car.update();
car.display();

}//for
}//draw
