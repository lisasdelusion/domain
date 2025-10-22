/*
 
 Interactive nijntje charlie chaplin optional accessorisation
 -
 Sketch was inspired by the Nijntje collection at the Hema
 animation/game mechanics was inspired by wanted from mario party and cookie clicker
 multiple animated "Nijntje" (bunny) creatures float upwards
 player can click on the bunnies where they will explode into red particles
 score goes up based on the amount of successful clicks
 a timer of 30 seconds count down for the duration of the game
 fun little accessorizing hat and moustache can be toggled with the space key
 when time is up the player can press "r" to restart
 
 Controls:
 Mouse click: explode bunny + increase score
 Space key: toggle accessory on all bunnies
 R key: restart after it ends
 
 Classes:
 Game: manages general game state, drawing, timing, input events and collections of bunnies+explosions
 Nijntje: represents bunny with position, movement speed, appearance (hat, eyes, mouth) and handles clicks
 explosion: manages group of particles that animate when bunny is exploded
 particle: represents individual particles with position, velocity and lifespan used in explosion animation.
 */

// game object declaration to manage game
Game game;

void setup() {
  size(800, 800);
  game = new Game();    // create the game
  game.setup();         // set up game state
}

void draw() {
  game.draw();          // run game loop
}

void mousePressed() {
  game.handleMouse(mouseX, mouseY);  // delegate mouse input to game
}

void keyPressed() {
  game.handleKey(key);  // delegate key input to game
}
