.PHONY: all
all: format build

.PHONY: format
format:
	clang-format src/*.cpp src/*.h -i

.PHONY: tidy
tidy:
	clang-tidy src/*.cpp -- -std=c++17 $(shell pkg-config --cflags opencv4)

.PHONY: tidy-fix
tidy-fix:
	clang-tidy src/*.cpp -fix -- -std=c++17 $(shell pkg-config --cflags opencv4)

.PHONY: build
build:
	mkdir -p build
	cd build && cmake .. && make

.PHONY: debug
debug:
	mkdir -p build
	cd build && cmake -DCMAKE_BUILD_TYPE=debug .. && make

.PHONY: clean
clean:
	rm -rf build
