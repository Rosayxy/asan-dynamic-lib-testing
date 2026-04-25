# Makefile for ASAN testing scenarios

CC = gcc
CFLAGS = -Wall -g
ASAN_FLAGS = -fsanitize=address -fno-omit-frame-pointer
LDFLAGS = -L. -ltest

# Targets for different ASAN scenarios

.PHONY: all clean test1 test2 test3

all: test1 test2 test3

# Scenario 1: Both program and library compiled with ASAN
test1: libtest_asan.so main_asan_1
	@echo "Built test1: Both program and library with ASAN"

libtest_asan.so: libtest.c
	$(CC) $(CFLAGS) $(ASAN_FLAGS) -fPIC -shared -o libtest_asan.so libtest.c

main_asan_1: main.c libtest_asan.so
	$(CC) $(CFLAGS) $(ASAN_FLAGS) -o main_asan_1 main.c -L. -Wl,-rpath,. -ltest_asan

# Scenario 2: Program with ASAN, library without ASAN
test2: libtest_noasan.so main_asan_2
	@echo "Built test2: Program with ASAN, library without ASAN"

libtest_noasan.so: libtest.c
	$(CC) $(CFLAGS) -fPIC -shared -o libtest_noasan.so libtest.c

main_asan_2: main.c libtest_noasan.so
	$(CC) $(CFLAGS) $(ASAN_FLAGS) -o main_asan_2 main.c -L. -Wl,-rpath,. -ltest_noasan

# Scenario 3: Program without ASAN, library with ASAN
test3: libtest_asan.so main_noasan_3
	@echo "Built test3: Program without ASAN, library with ASAN"

main_noasan_3: main.c libtest_asan.so
	$(CC) $(CFLAGS) -o main_noasan_3 main.c -L. -Wl,-rpath,. -ltest_asan

# Run tests
run_test1:
	@echo "\n=== Running Test 1: Both with ASAN ==="
	./main_asan_1

run_test2:
	@echo "\n=== Running Test 2: Program with ASAN, library without ==="
	./main_asan_2

run_test3:
	@echo "\n=== Running Test 3: Program without ASAN, library with ==="
	./main_noasan_3

run_all: all
	@$(MAKE) run_test1 || true
	@$(MAKE) run_test2 || true
	@$(MAKE) run_test3 || true

clean:
	rm -f *.so main_asan_1 main_asan_2 main_noasan_3 *.o
