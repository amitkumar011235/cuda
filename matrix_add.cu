#include <iostream> 
#include <cuda_runtime.h> 
 
#define N 512 
 
__global__ void add(int *a, int *b, int *c) { 
   int index = threadIdx.x; 
   c[index] = a[index] + b[index]; 
} 
 
int main(void) { 
   int a[N], b[N], c[N]; 
   int *d_a, *d_b, *d_c; 
 
   cudaMalloc((void **) &d_a, N * sizeof(int)); 
   cudaMalloc((void **) &d_b, N * sizeof(int)); 
   cudaMalloc((void **) &d_c, N * sizeof(int)); 
 
   for (int i = 0; i < N; i++) { 
      a[i] = i; 
      b[i] = i * i; 
   } 
 
   cudaMemcpy(d_a, a, N * sizeof(int), cudaMemcpyHostToDevice); 
   cudaMemcpy(d_b, b, N * sizeof(int), cudaMemcpyHostToDevice); 
 
   add<<<1, N>>>(d_a, d_b, d_c); 
 
   cudaMemcpy(c, d_c, N * sizeof(int), cudaMemcpyDeviceToHost); 
 
   for (int i = 0; i < N; i++) { 
      printf("%d + %d = %d\n", a[i], b[i], c[i]); 
   } 
 
   cudaFree(d_a); cudaFree(d_b); cudaFree(d_c); 
 
   return 0; 
}
