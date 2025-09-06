CXX       := gcc
CXX_FLAGS := -Wall -std=c23 -ggdb

BIN     := bin
CUSTOM	:= src/custom
SRC     := src
INCLUDE := include

LIBRARIES   :=
EXECUTABLE  := program


all: $(BIN)/$(EXECUTABLE)

run: clean all
	clear
	./$(BIN)/$(EXECUTABLE)

$(BIN)/$(EXECUTABLE): $(CUSTOM)/*.c $(SRC)/*.c
	$(CXX) $(CXX_FLAGS) -I $(INCLUDE) $^ -o $@ $(LIBRARIES)

clean:
	-rm $(BIN)/*