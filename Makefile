NAME = main
SRC = src
OBJ = obj
BIN = bin

CFLAGS = -Wall -Wextra -I$(SRC) -O2
LDFLAGS =
LDLIBS =

EXE = $(BIN)/$(NAME)

BIN_SRCS = $(wildcard $(SRC)/*.c)
LIB_SRCS = $(wildcard $(SRC)/*/*.c)
ALL_SRCS = $(BIN_SRCS) $(LIB_SRCS)

LIB_OBJS = $(patsubst $(SRC)/%.c,$(OBJ)/%.o,$(LIB_SRCS))
BIN_OBJS = $(patsubst $(SRC)/%.c,$(OBJ)/%.o,$(BIN_SRCS))
BINS = $(patsubst $(SRC)/%.c,$(BIN)/%,$(BIN_SRCS))
DEPS = $(patsubst $(SRC)/%.c,$(OBJ)/%.d,$(ALL_SRCS))

all: $(BINS)

$(BIN)/%: $(OBJ)/%.o $(LIB_OBJS)
	@mkdir -p $(@D)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(OBJ)/%.o: $(SRC)/%.c Makefile
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) $< -c -MMD -o $@

compile_flags.txt: Makefile
	@printf "%s\n" $(CFLAGS) > $@

run: $(EXE)
	@$(EXE)

hot:
	@find $(SRC) Makefile -type f | entr -c make run

clean:
	@rm -rf $(BIN) $(OBJ)

-include $(DEPS)

.PHONY: all run hot clean
.SECONDARY: $(LIB_OBJS) $(BIN_OBJS)
