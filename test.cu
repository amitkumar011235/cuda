#include <cstdio>
#include <cuda_runtime.h>

__global__ void writeValue(int *out) {
    if (blockIdx.x == 0 && threadIdx.x == 0) out[0] = 2026;
}

int main() {
    int *d_out = nullptr;
    int h_out = 0;

    cudaError_t err;

    err = cudaMalloc(&d_out, sizeof(int));
    if (err != cudaSuccess) {
        printf("cudaMalloc failed: %s\n", cudaGetErrorString(err));
        return 1;
    }

    writeValue<<<1, 32>>>(d_out);

    err = cudaDeviceSynchronize();
    if (err != cudaSuccess) {
        printf("Kernel failed: %s\n", cudaGetErrorString(err));
        return 2;
    }

    err = cudaMemcpy(&h_out, d_out, sizeof(int), cudaMemcpyDeviceToHost);
    if (err != cudaSuccess) {
        printf("cudaMemcpy failed: %s\n", cudaGetErrorString(err));
        return 3;
    }

    cudaFree(d_out);

    printf("SUCCESS ✅ GPU kernel ran. Value from GPU = %d\n", h_out);

    return (h_out == 2026) ? 0 : 4;
}

