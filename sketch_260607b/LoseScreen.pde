void loseScreen() {
  background(25, 25, 40);

  textAlign(CENTER, CENTER);
  textSize(65);
  fill(231, 76, 60);
  text("You Lost!", width / 2, height / 2 - 40);

  fill(255);
  textSize(22);
  text("Final Score: " + score, width / 2, height / 2 + 30);

  textSize(18);
  fill(200);
  text("<click to restart>", width / 2, height / 2 + 70);
}
