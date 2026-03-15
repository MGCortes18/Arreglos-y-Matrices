// ============================================
// VARIABLES GLOBALES - CAMBIAR AQUI EL TAMAÑO
// ============================================
int N = 3;
float CONSTANTE = 2.5;

// Matrices y arreglos originales
float[][] matRandom, matConteo;
float[] arrRandom, arrConteo;

// Resultados de las 7 operaciones
float[] res1_matXarr;
float[][] res2_matXconst;
float[][] res3_suma;
float[][] res4_inversa;
float[][] res5_transpuesta;
float[] res6_prodPunto;
float[] res7_arrXarr;

int scrollY = 0;
int alturaTotal = 0;

void setup() {
  size(900, 900);
  
  // Crear y llenar datos
  crearDatos();
  
  // Hacer las 7 operaciones
  hacerOperaciones();
}

void draw() {
  background(180);
  
  pushMatrix();
  translate(0, scrollY);
  
  // Dibujar todo en pantalla
  alturaTotal = (int) dibujarTodo();
  
  popMatrix();
  
  // Barra de ayuda abajo
  fill(50);
  noStroke();
  rect(0, height - 25, width, 25);
  fill(255);
  textSize(12);
  textAlign(CENTER);
  text("Usa RUEDA DEL MOUSE o flechas ARRIBA/ABAJO para mover", width/2, height - 8);
}

void crearDatos() {
  matRandom = new float[N][N];
  matConteo = new float[N][N];
  arrRandom = new float[N];
  arrConteo = new float[N];
  
  // Llenar matriz aleatoria
  for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++)
      matRandom[i][j] = round(random(-10, 10) * 100) / 100.0;
  
  // Llenar matriz conteo: 1, 2, 3...
  int c = 1;
  for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++) {
      matConteo[i][j] = c;
      c++;
    }
  
  // Llenar arreglo aleatorio
  for (int i = 0; i < N; i++)
    arrRandom[i] = round(random(-10, 10) * 100) / 100.0;
  
  // Llenar arreglo conteo: 1, 2, 3...
  for (int i = 0; i < N; i++)
    arrConteo[i] = i + 1;
}

void hacerOperaciones() {
  res1_matXarr = matrizPorArreglo(matRandom, arrRandom);
  res2_matXconst = matrizPorConstante(matRandom, CONSTANTE);
  res3_suma = sumarMatrices(matRandom, matConteo);
  res4_inversa = inversa(matRandom);
  res5_transpuesta = transponer(matRandom);
  res6_prodPunto = arregloPorMatriz(arrRandom, matRandom);
  res7_arrXarr = arregloPorArreglo(arrRandom, arrConteo);
}

// Controles del scroll
void mouseWheel(MouseEvent event) {
  scrollY -= event.getCount() * 30;
  scrollY = constrain(scrollY, -(alturaTotal - height + 50), 0);
}

void keyPressed() {
  if (keyCode == UP) scrollY += 40;
  if (keyCode == DOWN) scrollY -= 40;
  scrollY = constrain(scrollY, -(alturaTotal - height + 50), 0);
}
