
Player player;


void setup(){//setup
  size (400,400);
  player = new Player();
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
player.update();
player.display();
}//draw
