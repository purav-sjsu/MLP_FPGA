#include "mlp.h"
#include <cstdlib>
#include <iostream>
#include <fstream>

#define TEST_INP_FILENAME "input.csv"
#define TEST_OUT_FILENAME "truth.csv"
#define TEST_SAMPLES 5000
#define MIN_ACCURACY 80

int main(int argc, char **argv){
	std::ifstream test_inp_file; // Contains 5000 flattened test images 
	std::ifstream test_out_file; // Contains 5000 true digits for each test image

	unsigned int n = TEST_SAMPLES;
	if (argc > 1) {
		n = atoi(argv[1]);
		if (n == 0 || n > TEST_SAMPLES){
			n = TEST_SAMPLES;
		}
	}
	unsigned int input_dim = IN_DIM;

	test_inp_file.open(TEST_INP_FILENAME);
	if (test_inp_file.is_open()==0){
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
	int Y[n];
	float temp;
	char comma;

	for (size_t i = 0; i < n; i++){
		for (size_t j = 0; j < input_dim; j++){
			test_inp_file >> temp;
			X[i][j] = temp;
			if (j < IN_DIM - 1){
				test_inp_file >> comma;
			}
		}

		test_out_file >> temp;
		Y[i] = temp;
	}

	// test mlp ------------------------------------

	int correct = 0;
	float accuracy;

	for (size_t i = 0; i < n; i++){
		int y;
#ifdef USE_AXI_TOP
		mlp_axi(X[i], &y);
#else
		MLP(X[i], &y);
#endif
		
		if (y == Y[i]){
			correct += 1;
		}
	}

	accuracy = (float) correct / n;

	std::cout << std::endl;
	std::cout << "Test Samples: " << n << std::endl;
	std::cout << "Accuracy: " << accuracy * 100 << std::endl;
	std::cout << "Accuracy Threshold: " << MIN_ACCURACY<< std::endl;
	
	// cleaning up

	std::cout << std::endl;
	std::cout << "cleaning-up" << std::endl;

	test_inp_file.close();
	test_out_file.close();

	return (accuracy * 100) >= MIN_ACCURACY ? 0 : 1;
}