RUN = main
SRC = src
OBJ = obj
BIN = bin

CFLAGS = -Wall -Wextra -I$(SRC)
LDFLAGS =
LDLIBS =

BIN_SRCS = $(wildcard $(SRC)/*.c)
LIB_SRCS = $(wildcard $(SRC)/*/*.c)
ALL_SRCS = $(BIN_SRCS) $(LIB_SRCS)

LIB_OBJS = $(LIB_SRCS:$(SRC)/%.c=$(OBJ)/%.o)
BIN_OBJS = $(BIN_SRCS:$(SRC)/%.c=$(OBJ)/%.o)
BINS     = $(BIN_SRCS:$(SRC)/%.c=$(BIN)/%)
DEPS     = $(ALL_SRCS:$(SRC)/%.c=$(OBJ)/%.d)

all: $(BINS)

$(BIN)/%: $(OBJ)/%.o $(LIB_OBJS)
	@mkdir -p $(@D)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(OBJ)/%.o: $(SRC)/%.c Makefile
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) $< -c -MMD -MP -o $@

compile_flags.txt: Makefile
	@printf "%s\n" $(CFLAGS) > $@

run: $(BIN)/$(RUN)
	@$<

hot:
	@while :; do \
		find $(SRC) Makefile -type f | entr -cd $(MAKE) run && break; \
		done

clean:
	@rm -rf $(BIN) $(OBJ)

-include $(DEPS)

.PHONY: all run hot clean
.SECONDARY: $(LIB_OBJS) $(BIN_OBJS)
