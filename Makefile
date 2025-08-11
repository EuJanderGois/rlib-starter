# Caminho da Raylib
RAYLIB_PATH = C:/raylib
INCLUDE_DIRS = include $(RAYLIB_PATH)/include
LIB_DIR = $(RAYLIB_PATH)/lib

# Compilador e flags
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra $(foreach dir,$(INCLUDE_DIRS),-I$(dir))
LDFLAGS = -L$(LIB_DIR) -lraylib -lopengl32 -lgdi32 -lwinmm

# Arquivos
SRC_DIR = src
BIN_DIR = bin
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
TARGET = $(BIN_DIR)/meu_jogo.exe

# Regras
all: $(TARGET)

$(TARGET): $(SOURCES) | $(BIN_DIR)
	$(CXX) $(SOURCES) -o $(TARGET) $(CXXFLAGS) $(LDFLAGS)

$(BIN_DIR):
	mkdir $(BIN_DIR)

run: all
	./$(TARGET)

clean:
	del /Q $(BIN_DIR)\*.exe 2>nul || true
