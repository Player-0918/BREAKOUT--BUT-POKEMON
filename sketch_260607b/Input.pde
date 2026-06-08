void mousePressed() {
  if (mode == 0) {
    mode = 1;
  } else if (mode == 1) {
    mode = 2;
  } else if (mode == 2) {
    mode = 1;
  } else if (mode == 3) {
    resetGame();
    mode = 0;
  }
}

void keyPressed() {
  if (mode == 1) {
    mode = 2;
  }
}
