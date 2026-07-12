SDK = $(shell xcrun -sdk macosx --show-sdk-path)

ifdef DEBUG
ASFLAGS += -g
endif

calc: main.o
	ld -o calc main.o -lSystem -syslibroot $(SDK) -e _main -arch arm64

main.o: src/main.s
	as $(ASFLAGS) -o main.o src/main.s

run: calc
	./calc

clean:
	rm -f calc main.o
