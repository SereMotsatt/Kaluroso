#pragma once
#include <iostream>

namespace debug {
	// PRINT ONE CHARS
    void pocs(const char *a, std::string_view b) {
		std::cout << a << ": " << b;
		std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
	}
}