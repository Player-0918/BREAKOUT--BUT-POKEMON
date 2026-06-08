void pauseScreen() {
  background(25, 25, 40);

  textAlign(CENTER, CENTER);
  fill(255);
  textSize(65);
  text("Paused", width / 2, height / 2 - 30);

  textSize(20);
  fill(200);
  text("<click to resume>", width / 2, height / 2 + 40);
}
