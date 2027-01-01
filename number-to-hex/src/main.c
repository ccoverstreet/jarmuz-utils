#include <stdio.h>
#include <stdlib.h>

void print_help();


int main(int argc, char *argv[]) {
	if (argc <= 2) {
		print_help();
		return 0;
	}

	if (argv[1][0] == 'd') {
		int x;
		if (sscanf(argv[2], "%d", &x) == 1) {
			printf("0x%x\n", x);
		}
	} else if (argv[1][0] == 'u') {
		unsigned int x;
		if (sscanf(argv[2], "%u", &x) == 1) {
			printf("0x%x\n", x);
		}
	} else if (argv[1][0] == 'f') {
		float x;
		if (sscanf(argv[2], "%f", &x) == 1) {
			printf("0x%x\n", *(unsigned int*)&x);
		}
	}

	
	return 0;
}


void print_help() {
	printf("number-to-hex CLI Utility\n");
	printf("Provide a format (ex. d) and a number (ex. number-to-hex d 3)\n");
	printf("Formats are the same as standard printf format codes\n");
}
