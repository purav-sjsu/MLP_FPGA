#include "mlp.h"
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <cstdio>

#define TEST_INP_FILENAME "../../../../../mlp/input_int.csv"
#define TEST_OUT_FILENAME "../../../../../mlp/truth.csv"
#define TEST_SAMPLES 500
#define MIN_ACCURACY 80

int main(int argc, char **argv){
	std::ifstream test_inp_file; // Contains 5000 flattened test images 
	std::ifstream test_out_file; // Contains 5000 true digits for each test image

	// ap_ufixed<5,0> t1, t2, t3;
	// t1 = (ap_ufixed<5,0>) 0.999;
	// t2 = ~(ap_ufixed<5,0>) 0;
	// t3 = (ap_ufixed<5,0>)"0b0.0001";
	// printf("%.3f %.3f %.3f\n", (float)t1, (float)t2, (float)t3);
	// return 0;

	unsigned int n = TEST_SAMPLES;
	if (argc > 1) {
		n = atoi(argv[1]);
		if (n == 0 || n > TEST_SAMPLES){
			n = TEST_SAMPLES;
		}
	}
	unsigned int input_dim = IN_DIM;

	FILE* fin = fopen(TEST_INP_FILENAME, "r");
	if (!fin){
		std::cout << "failure opening file: " << TEST_INP_FILENAME << std::endl;
		exit(1);
	} else {
		std::cout << "opening file: " << TEST_INP_FILENAME << std::endl;
	}

	test_out_file.open(TEST_OUT_FILENAME);
	if (test_out_file.is_open()==0){
		std::cout << "failure opening file: " << TEST_OUT_FILENAME << std::endl;
		exit(1);
	} else {
		std::cout << "opening file: " << TEST_OUT_FILENAME << std::endl;
	}

	// read test samples
	inp_arg X[n][IN_DIM];
	int Y[n], pixel;
	float temp;

	for (size_t i = 0; i < n; i++){
		for (size_t j = 0; j < input_dim; j++){
			fscanf(fin, "%d", &pixel);
			//X[i][j] = (float)pixel/256;
			X[i][j] = (inp_arg)(pixel >> 7);
		}

		test_out_file >> temp;
		Y[i] = temp;
	}

	printf("starting test\n");
	// test mlp ------------------------------------

	int correct = 0;
	float accuracy;

	for (size_t i = 0; i < n; i++){
		int y;
		MLP(X[i], &y);
		//printf("%d\t%d\n", y, Y[i]);
		if (y == Y[i]){
			correct += 1;
		}
	}

	accuracy = (float) correct / n;

	printf("asdf\n");
	printf("Accuracy %d/%d (%.4f)\n", correct, n, (float)correct/n);
	printf("asdf\n");
	
	// cleaning up

	printf("cleaning up\n");

	fclose(fin);
	test_out_file.close();

	return (accuracy * 100) >= MIN_ACCURACY ? 0 : 1;
}