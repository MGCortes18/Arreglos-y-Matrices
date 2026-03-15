// ============================================
// FUNCIONES PARA DIBUJAR EN PANTALLA
// ============================================

float dibujarTodo() {
  float y = 30;
  int m = 30; // margen
  
  // Titulo
  textSize(20);
  fill(0);
  textAlign(CENTER);
  text("OPERACIONES MATRICES Y ARREGLOS (N=" + N + ")", width/2, y);
  y += 10;
  linea(m, y);
  y += 20;
  
  // --- DATOS ORIGINALES ---
  y = titulo("DATOS ORIGINALES", m, y);
  
  y = label("Matriz Aleatoria:", m, y);
  y = dibujarMatriz(matRandom, m + 20, y, color(255, 255, 200));
  
  y = label("Matriz Conteo:", m, y);
  y = dibujarMatriz(matConteo, m + 20, y, color(200, 255, 200));
  
  y = label("Arreglo Aleatorio:", m, y);
  y = dibujarArreglo(arrRandom, m + 20, y, color(255, 200, 200));
  
  y = label("Arreglo Conteo:", m, y);
  y = dibujarArreglo(arrConteo, m + 20, y, color(200, 200, 255));
  
  linea(m, y);
  y += 20;
  
  // --- 1. Matriz x Arreglo ---
  y = titulo("1. MATRIZ x ARREGLO", m, y);
  y = mostrarArreglo(res1_matXarr, m, y);
  linea(m, y); y += 20;
  
  // --- 2. Matriz x Constante ---
  y = titulo("2. MATRIZ x CONSTANTE (" + CONSTANTE + ")", m, y);
  y = mostrarMatriz(res2_matXconst, m, y);
  linea(m, y); y += 20;
  
  // --- 3. Suma de matrices ---
  y = titulo("3. SUMA DE MATRICES", m, y);
  y = mostrarMatriz(res3_suma, m, y);
  linea(m, y); y += 20;
  
  // --- 4. Inversa ---
  y = titulo("4. INVERSA DE MATRIZ ALEATORIA", m, y);
  if (res4_inversa != null) {
    y = mostrarMatriz(res4_inversa, m, y);
  } else {
    fill(255, 0, 0);
    textSize(14);
    textAlign(LEFT);
    text("No se puede invertir (determinante = 0)", m, y);
    y += 25;
  }
  linea(m, y); y += 20;
  
  // --- 5. Transpuesta ---
  y = titulo("5. TRANSPUESTA", m, y);
  y = mostrarMatriz(res5_transpuesta, m, y);
  linea(m, y); y += 20;
  
  // --- 6. Producto punto ---
  y = titulo("6. ARREGLO x MATRIZ (producto punto)", m, y);
  y = mostrarArreglo(res6_prodPunto, m, y);
  linea(m, y); y += 20;
  
  // --- 7. Arreglo x Arreglo ---
  y = titulo("7. ARREGLO x ARREGLO", m, y);
  y = mostrarArreglo(res7_arrXarr, m, y);
  
  return y + 50;
}

// Dibuja una matriz como tabla
float dibujarMatriz(float[][] mat, float x, float y, color c) {
  float ancho = 75;
  float alto = 25;
  textSize(12);
  textAlign(CENTER, CENTER);
  
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) {
      float px = x + j * ancho;
      float py = y + i * alto;
      fill(c);
      stroke(100);
      rect(px, py, ancho, alto);
      fill(0);
      text(nf(mat[i][j], 1, 2), px + ancho/2, py + alto/2);
    }
  }
  return y + N * alto + 10;
}

// Dibuja un arreglo como fila
float dibujarArreglo(float[] arr, float x, float y, color c) {
  float ancho = 75;
  float alto = 25;
  textSize(12);
  textAlign(CENTER, CENTER);
  
  for (int i = 0; i < N; i++) {
    float px = x + i * ancho;
    fill(c);
    stroke(100);
    rect(px, y, ancho, alto);
    fill(0);
    text(nf(arr[i], 1, 2), px + ancho/2, y + alto/2);
  }
  return y + alto + 10;
}

// --- Funciones auxiliares para no repetir codigo ---

float titulo(String txt, int m, float y) {
  fill(0, 0, 150);
  textSize(16);
  textAlign(LEFT);
  text(txt, m, y);
  return y + 25;
}

float label(String txt, int m, float y) {
  fill(0);
  textSize(14);
  textAlign(LEFT);
  text(txt, m, y);
  return y + 5;
}

void linea(int m, float y) {
  stroke(100);
  strokeWeight(1);
  line(m, y, width - m, y);
}

float mostrarMatriz(float[][] mat, int m, float y) {
  fill(0);
  textSize(14);
  textAlign(LEFT);
  text("Resultado:", m, y);
  y += 5;
  y = dibujarMatriz(mat, m + 20, y, color(200, 255, 200));
  y += 5;
  return y;
}

float mostrarArreglo(float[] arr, int m, float y) {
  fill(0);
  textSize(14);
  textAlign(LEFT);
  text("Resultado:", m, y);
  y += 5;
  y = dibujarArreglo(arr, m + 20, y, color(200, 255, 200));
  y += 5;
  return y;
}
