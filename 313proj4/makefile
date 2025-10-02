main: cFunctions.c main.asm caesar.o
	nasm -f elf64 main.asm
	gcc -c cFunctions.c
	gcc -m64 -o main main.o cFunctions.o caesar.o -lm
caesar.o: caesar.asm
	nasm -f elf64 caesar.asm
run:
	./main
clean:
	rm main *.o