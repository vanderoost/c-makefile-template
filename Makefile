CFLAGS = -Wall -Wextra
LDFLAGS =
LDLIBS =

RUN = main
SRC = src
OBJ = obj
BIN = bin
TEST = test

CFLAGS += -I$(SRC)

BIN_SRCS = $(wildcard $(SRC)/*.c)
LIB_SRCS = $(wildcard $(SRC)/*/*.c)
ALL_SRCS = $(BIN_SRCS) $(LIB_SRCS)

LIB_OBJS = $(LIB_SRCS:$(SRC)/%.c=$(OBJ)/%.o)
BIN_OBJS = $(BIN_SRCS:$(SRC)/%.c=$(OBJ)/%.o)
BINS     = $(BIN_SRCS:$(SRC)/%.c=$(BIN)/%)
DEPS     = $(ALL_SRCS:$(SRC)/%.c=$(OBJ)/%.d)

TEST_SRCS = $(wildcard $(TEST)/*.c)
TEST_BINS = $(TEST_SRCS:$(TEST)/%.c=$(BIN)/$(TEST)/%)
TEST_DEPS = $(TEST_SRCS:$(TEST)/%.c=$(BIN)/$(TEST)/%.d)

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

test: $(TEST_BINS)
	@$(TEST)/run_tests.sh $^

$(BIN)/$(TEST)/%: $(TEST)/%.c $(LIB_OBJS) Makefile
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) $(LDFLAGS) $< $(LIB_OBJS) $(LDLIBS) -MMD -MP -o $@

hot:
	@while :; do \
		find $(SRC) Makefile -type f | \
		entr -cd $(MAKE) run; [ $$? -eq 2 ] || break; \
		done

tdd:
	@while :; do \
		find $(SRC) $(TEST) Makefile -type f | \
		entr -cd $(MAKE) test; [ $$? -eq 2 ] || break; \
		done

clean:
	@rm -rf $(BIN) $(OBJ)

-include $(DEPS) $(TEST_DEPS)

.PHONY: all run test hot tdd clean
.SECONDARY: $(LIB_OBJS) $(BIN_OBJS)
