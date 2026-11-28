CC      := gcc
CFLAGS  := -Wall -Wextra -Werror -Wshadow -Wstrict-prototypes -Wundef -std=c11 -MMD -MP -Ilibs/raylib/include
LDFLAGS := -Llibs/raylib/lib
LDLIBS  := -lraylib -lGL -lm -lpthread -ldl -lrt -lX11

ifeq ($(DEBUG),1)
	CFLAGS  += -g -O0 -fsanitize=address,undefined
	LDFLAGS += -fsanitize=address,undefined
else
	CFLAGS  += -O2
endif

SRC_DIR   := src
BUILD_DIR := build
TARGET    := tetris

SRC := $(wildcard $(SRC_DIR)/*.c)
OBJ := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRC))
DEP := $(OBJ:.o=.d)

.PHONY: all clean compdb
.DELETE_ON_ERROR:

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $^ -o $@ $(LDFLAGS) $(LDLIBS)

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR):
	mkdir -p $@

compdb:
	bear -- $(MAKE) -B

clean:
	rm -rf $(BUILD_DIR) $(TARGET) compile_commands.json

-include $(DEP)
