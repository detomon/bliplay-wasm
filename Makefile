CC = emcc
COMPOSE = docker-compose

NAME = bliplay
SRC = src
DIR = assets
MODULE_NAME = Bliplay
TARGET_MAIN = $(DIR)/wasm/$(NAME).js
TARGETS_ALL = $(TARGET_MAIN) $(TARGET_MAIN:%.js=%.wasm)

BKSRC = bliplay/BlipKit/src
BPSRC = bliplay/parser
BUSRC = bliplay/utility

SOURCES = $(SRC)/$(NAME).c
SOURCES += $(wildcard $(BKSRC)/*.c)
SOURCES += $(wildcard $(BPSRC)/*.c)
SOURCES += $(wildcard $(BUSRC)/*.c)

EXPORTS = ["_main", "_malloc", "_free"]
RUNTIME_EXPORTS = ["ccall", "cwrap", "UTF8ArrayToString", "HEAP8", "HEAPF32"]

CFLAGS = -O2 -Wall -I./$(BKSRC) -I./$(BPSRC) -I./$(BUSRC) -DBK_USE_64_BIT=0

# Debug
#CFLAGS = -O0 -g -Wall -I./$(BKSRC) -I./$(BPSRC) -I./$(BUSRC) -DBK_USE_64_BIT=0

OTHER_FLAGS = \
	-s WASM=1 \
	-s NO_EXIT_RUNTIME=1 \
	-s EXPORTED_FUNCTIONS='$(EXPORTS)' \
	-s EXPORTED_RUNTIME_METHODS='$(RUNTIME_EXPORTS)' \
	-s EXPORT_NAME="'$(MODULE_NAME)'"

# Debug
#	-s ASSERTIONS=2 \
#	-s ALIASING_FUNCTION_POINTERS=0 \
#	-s SAFE_HEAP=1 \
#	-s DETERMINISTIC=1

# Optional
#	-s TOTAL_MEMORY=100663296 \
#	-s ALLOW_MEMORY_GROWTH=1

DOCKER_SERVER_PORT = 8184

ALL_FLAGS = $(CFLAGS) $(OTHER_FLAGS)

all: $(TARGETS_ALL)

$(TARGETS_ALL): $(SOURCES)
	$(CC) $(ALL_FLAGS) -o $(TARGET_MAIN) $(SOURCES)

.PHONY: clean
clean:
	rm -f $(TARGETS_ALL)

.PHONY: server-start
server-start:
	SERVER_PORT=$(DOCKER_SERVER_PORT) \
		$(COMPOSE) -f docker-compose.yml --project-directory . up -d
	@echo ""
	@echo "Server started at: http://localhost:$(DOCKER_SERVER_PORT)"

.PHONY: server-stop
server-stop:
	$(COMPOSE) -f docker-compose.yml --project-directory . down
