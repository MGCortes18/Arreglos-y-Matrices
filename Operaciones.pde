// ============================================
// TODAS LAS FUNCIONES MATEMATICAS
// ============================================

// 1. Matriz por arreglo
float[] matrizPorArreglo(float[][] mat, float[] arr) {
  float[] res = new float[N];
  for (int i = 0; i < N; i++) {
    res[i] = 0;
    for (int j = 0; j < N; j++) {
      res[i] += mat[i][j] * arr[j];
    }
  }
  return res;
}

// 2. Matriz por constante
float[][] matrizPorConstante(float[][] mat, float k) {
  float[][] res = new float[N][N];
  for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++)
      res[i][j] = mat[i][j] * k;
  return res;
}

// 3. Suma de matrices
float[][] sumarMatrices(float[][] a, float[][] b) {
  float[][] res = new float[N][N];
  for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++)
      res[i][j] = a[i][j] + b[i][j];
  return res;
}

// 4. Inversa con Gauss-Jordan
float[][] inversa(float[][] mat) {
  // Crear matriz aumentada [mat | identidad]
  float[][] aug = new float[N][2 * N];
  
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++)
      aug[i][j] = mat[i][j];
    aug[i][i + N] = 1; // identidad
  }
  
  for (int col = 0; col < N; col++) {
    // Buscar el mayor valor en la columna
    int mejor = col;
    for (int f = col + 1; f < N; f++)
      if (abs(aug[f][col]) > abs(aug[mejor][col]))
        mejor = f;
    
    // Intercambiar filas
    float[] temp = aug[col];
    aug[col] = aug[mejor];
    aug[mejor] = temp;
    
    // Si el pivote es casi 0, no se puede invertir
    if (abs(aug[col][col]) < 0.0001)
      return null;
    
    // Dividir toda la fila entre el pivote
    float pivote = aug[col][col];
    for (int j = 0; j < 2 * N; j++)
      aug[col][j] /= pivote;
    
    // Hacer ceros en la columna
    for (int f = 0; f < N; f++) {
      if (f != col) {
        float factor = aug[f][col];
        for (int j = 0; j < 2 * N; j++)
          aug[f][j] -= factor * aug[col][j];
      }
    }
  }
  
  // Sacar la parte derecha (la inversa)
  float[][] res = new float[N][N];
  for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++)
      res[i][j] = aug[i][j + N];
  
  return res;
}

// 5. Transponer matriz
float[][] transponer(float[][] mat) {
  float[][] res = new float[N][N];
  for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++)
      res[j][i] = mat[i][j];
  return res;
}

// 6. Arreglo por matriz (producto punto)
float[] arregloPorMatriz(float[] arr, float[][] mat) {
  float[] res = new float[N];
  for (int j = 0; j < N; j++) {
    res[j] = 0;
    for (int i = 0; i < N; i++)
      res[j] += arr[i] * mat[i][j];
  }
  return res;
}

// 7. Arreglo por arreglo (elemento por elemento)
float[] arregloPorArreglo(float[] a, float[] b) {
  float[] res = new float[N];
  for (int i = 0; i < N; i++)
    res[i] = a[i] * b[i];
  return res;
}
