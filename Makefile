CC=gcc
RELEASE_FLAGS = -O2
DEV_FLAGS = -O0 -g3
TEST_FLAGS = -O0 -g3
CFLAGS = -std=c99 -Wall -Wextra -I ./src/headers -I ./src

run: build-dev

build-release: src/*
	mkdir -p out
	$(CC) ${CFLAGS} ${RELEASE_FLAGS} -o out/release src/main.c

build-dev: src/*
	mkdir -p out
	$(CC) ${CFLAGS} ${DEV_FLAGS} -o out/dev src/main.c
