void loadBrickImages() {
  brickImages = new PImage[5];
  brickImages[0] = loadImage("980.png");
  brickImages[1] = loadImage("bulbasaur.jpg");
  brickImages[2] = loadImage("Charmander.png");
  brickImages[3] = loadImage("lotad-256x256.png");
  brickImages[4] = loadImage("squirtle.jpg");
}

int drawBricks() {
  float totalWidth = cols * brickD + (cols - 1) * brickGap;
  float startX = (width - totalWidth) / 2 + brickD / 2;
  float startY = 60 + brickD / 2;

  int bricksLeft = 0;

  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      if (brickAlive[r][c]) {
        bricksLeft += 1;

        float bx = startX + c * (brickD + brickGap);
        float by = startY + r * (brickD + brickGap);

        image(brickImages[brickImg[r][c]], bx, by, brickD, brickD);

        float d = dist(ballX, ballY, bx, by);
        if (d < ballSize / 2 + brickD / 2) {
          brickAlive[r][c] = false;
          ballSpeedY *= -1;
          score += 1;
        }
      }
    }
  }

  return bricksLeft;
}
