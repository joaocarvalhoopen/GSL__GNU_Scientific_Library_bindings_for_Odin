all:
	gcc -o integrate_sin.exe integrate_sin.c -lgsl -lgslcblas -lm

odin:
	odin build . -out:odin_integrate_sin.exe --debug -extra-linker-flags:'-lgsl -lgslcblas -lm'

clean:
	rm -f integrate_sin.exe

clean_odin:
	rm -f odin_integrate_sin.exe

run:
	./integrate_sin.exe

run_odin:
	./odin_integrate_sin.exe
