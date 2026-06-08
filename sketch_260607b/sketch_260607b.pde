// Breakout Game
// by Matt

PImage pokeball;
PImage[] brickImages;
int[][] brickImg;

int mode = 0;  // 0 = intro, 1 = game, 2 = pause, 3 = win/lose

// ball stuff
float ballX, ballY;
float ballSpeedX, ballSpeedY;
int ballSize = 36;

// paddle stuff
float paddleX;
int paddleW = 120;
int paddleH = 18;
int paddleY;

// brick stuff
int rows = 5;
int cols = 8;
int brickD = 45;
int brickGap = 12;
boolean[][] brickAlive;

int score = 0;
int lives = 3;
boolean won = false;

void setup() {
  size(800, 600);

  pokeball = loadImage("pokeball.jpg");
  loadBrickImages();
  imageMode(CENTER);

  paddleY = height - 50;

  resetGame();
}

void resetGame() {
  score = 0;
  lives = 3;
  won = false;

  ballX = width / 2;
  ballY = height / 2;
  ballSpeedX = 3;
  ballSpeedY = -3;

  paddleX = width / 2;

  brickAlive = new boolean[rows][cols];
  brickImg = new int[rows][cols];
  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      brickAlive[r][c] = true;
      brickImg[r][c] = int(random(brickImages.length));
    }
  }
}

void draw() {
  if (mode == 0) {
    introScreen();
  } else if (mode == 1) {
    gameScreen();
  } else if (mode == 2) {
    pauseScreen();
  } else if (mode == 3) {
    if (won) {
      winScreen();
    } else {
      loseScreen();
    }
  }
}
