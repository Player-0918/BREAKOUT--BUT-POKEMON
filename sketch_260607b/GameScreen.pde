void gameScreen() {
  background(25, 25, 40);

  // move paddle with mouse
  paddleX = mouseX;
  if (paddleX < paddleW / 2) paddleX = paddleW / 2;
  if (paddleX > width - paddleW / 2) paddleX = width - paddleW / 2;

  // draw paddle
  fill(220);
  noStroke();
  ellipse(paddleX, paddleY, paddleW, paddleH);

  updateBall();

  int bricksLeft = drawBricks();
  if (bricksLeft == 0) {
    won = true;
    mode = 3;
  }

  drawBall();

  // HUD
  fill(255);
  textSize(20);
  textAlign(LEFT, BOTTOM);
  text("Score: " + score, 20, height - 10);
  textAlign(RIGHT, BOTTOM);
  text("Lives: " + lives, width - 20, height - 10);
}
