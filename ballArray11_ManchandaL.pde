ArrayList<Particle> particles;
int objectSize = 40;

void setup() {
  size(640, 360);
  noStroke();

  particles = new ArrayList<Particle>();
  for (int i = 0; i < 5; i++) {
    particles.add(new Particle(random(width), 0, objectSize));
  }
}

void draw() {
  background(255);

  for (int i = particles.size() - 1; i >= 0; i--) {
    Particle p = particles.get(i);
    p.move();
    p.display();

    if (p.finished()) {
      particles.remove(i);
    }
  }
}

void mousePressed() {
  for (int i = 0; i < 5; i++) {
    particles.add(new Particle(mouseX, mouseY, objectSize));
  }
}

class Particle {

  float x, y;
  float vx, vy;
  float gravity;
  float size;
  float life;

  int shapeType; // 0 = circle, 1 = rectangle, 2 = triangle

  Particle(float x_, float y_, float s_) {
    x = x_;
    y = y_;
    size = s_;
    life = 255;

    vx = random(-2, 2);     
    vy = random(-2, 0);    
    gravity = 0.15;

    shapeType = int(random(3)); // randomly choose shape
  }

  void move() {
    vy += gravity;
    x += vx;
    y += vy;

    if (x < 0 || x > width) {
      vx *= -1;
    }

    if (y > height) {
      y = height;
      vy *= -0.7;
    }

    life -= 1;
  }

  boolean finished() {
    return life <= 0;
  }

  void display() {
    fill(50, 100, 255, life);

    if (shapeType == 0) {
      ellipse(x, y, size, size);         
    } 
    else if (shapeType == 1) {
      rectMode(CENTER);
      rect(x, y, size, size);         
    } 
    else {
      triangle(                             
        x, y - size / 2,
        x - size / 2, y + size / 2,
        x + size / 2, y + size / 2
      );
    }
  }
}
