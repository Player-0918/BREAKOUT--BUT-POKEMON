void introScreen() {
  background(25, 25, 40);

  textAlign(CENTER, CENTER);
  fill(255);
  textSize(70);
  text("Breakout!", width / 2, height / 2 - 40);

  textSize(22);
  fill(200);
  text("<click to play>", width / 2, height / 2 + 40);
}
