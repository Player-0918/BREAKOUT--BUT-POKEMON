void updateBall() {
  ballX += ballSpeedX;
  ballY += ballSpeedY;

  // wall bounces
  if (ballX - ballSize / 2 < 0) {
    ballX = ballSize / 2;
    ballSpeedX *= -1;
  }
  if (ballX + ballSize / 2 > width) {
    ballX = width - ballSize / 2;
    ballSpeedX *= -1;
  }
  if (ballY - ballSize / 2 < 0) {
    ballY = ballSize / 2;
    ballSpeedY *= -1;
  }

  // ball falls off bottom = lose a life
  if (ballY > height + ballSize) {
    lives -= 1;
    if (lives <= 0) {
      won = false;
      mode = 3;
    } else {
      ballX = width / 2;
      ballY = height / 2;
      ballSpeedX = 3;
      ballSpeedY = -3;
    }
  }

  // paddle bounce
  if (ballY + ballSize / 2 >= paddleY - paddleH / 2 &&
      ballY + ballSize / 2 <= paddleY + paddleH / 2 &&
      ballX > paddleX - paddleW / 2 &&
      ballX < paddleX + paddleW / 2 &&
      ballSpeedY > 0) {
    ballSpeedY *= -1;
    float hitSpot = (ballX - paddleX) / (paddleW / 2);
    ballSpeedX = hitSpot * 5;
  }
}

void drawBall() {
  image(pokeball, ballX, ballY, ballSize, ballSize);
}
