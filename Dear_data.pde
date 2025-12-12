//initiliasing variables and importing sound
import processing.sound.*;
SoundFile catsound, dogsound;
float interval = 0;
PImage cat, dog;
int column=7, rows=4;
int size = 140;
int[][][] Pets = new int[column][rows][2];

//drawing the animals in my data
void drawPets(int x, int y, int c, int d) {
  //limiting number of pets to 6 as it's the maximum number recorded to save fps
  int col = 3;

  //loading the sound files
  catsound  = new SoundFile(this, "meow.mp3");
  dogsound = new SoundFile(this, "bark.mp3");
  interval = random(1500);

  //drawing cats
  for (int i = 0; i < c; i++) {
    int xpos = x + 10 + (i % col) * 35;
    int ypos = y + 25 + (i / col) * 25;
    image(cat, xpos, ypos, 25, 35);
  }

  //drawing dogs based on number in data
  for (int i = 0; i < d; i++) {
    int xpos = x + 10 + ((i + c) % col) * 35;
    int ypos = y + 25 + ((i + c) / col) * 25;
    image(dog, xpos, ypos, 25, 35);
  }
}

void setup() {
  size(1050, 600);

  //loading my images
  cat = loadImage("cat.jpg");
  dog = loadImage("pup.png");

  //loading my data
  Table data = loadTable("Dear data 100.csv", "header");

  for (int i = 0; i < data.getRowCount(); i++) {
    TableRow row = data.getRow(i);
    int days = row.getInt("Day");
    int catCount = row.getInt("Cat");
    int dogCount = row.getInt("Dog");

    //calculate position from days
    int x = (days - 1) % column;
    int y = (days - 1) / column;

    if (x < column && y < rows) {
      Pets[x][y][0] = catCount;
      Pets[x][y][1] = dogCount;
    }
  }
}


void draw() {
  background(255);

  //draws everything
  for (int x=0; x < column; x++) {
    for (int y=0; y < rows; y++) {
      int xposition = 25 + x * size;
      int yposition = 25 + y * size;
      int Nday = y * column + x + 1;

      //drawing boxes
      fill(255);
      stroke(0);
      rect(xposition, yposition, size, size);
      ;

      //adding the day
      fill(0);
      text("Day " + Nday, xposition + 10, yposition + 15);

      //drawing the animals
      drawPets(xposition, yposition, Pets[x][y][0], Pets[x][y][1]);
    }
  }

  // infinte loop for sound but causes all the cats and dogs to play sounds at the same time (very annoying) will fix it later
  if (millis() > interval) {
    if (random(1) > .5) {
      catsound.play();
    } 
    else {
      dogsound.play();
    }
    interval = millis() + random(3000, 6000);
  }
}
