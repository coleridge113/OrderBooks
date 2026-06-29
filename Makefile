CXX = clang++
FMT_PREFIX := $(shell brew --prefix fmt)
CXXFLAGS = -std=c++23 -O2 -Wall -Wextra -I$(FMT_PREFIX)/include
LDFLAGS = -L$(FMT_PREFIX)/lib -lfmt

SOURCES = main.cpp

main: $(SOURCES)
	$(CXX) $(CXXFLAGS) $(SOURCES) $(LDFLAGS) -o main 

run:
	./main

clean:
	rm -f main
