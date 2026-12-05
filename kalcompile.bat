echo "Se compilara Kal."
g++ -s -O2 -std=c++20 -pipe -static -pedantic -Wall -Wextra -Werror kal.cpp -o .\bin\kal.exe
g++ -s -O2 -std=c++20 -pipe -static -pedantic -Wall -Wextra -Werror .\embed\libkal.cpp -o .\bin\libkal.o
pause