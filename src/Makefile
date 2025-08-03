all:
	odin build . -out:gsl_odin_bindings.exe --debug -extra-linker-flags:'-lgsl -lgslcblas -lm'

fast:
	./echo "This will be a example of optimized compilation flags..."

clean:
	rm -f gsl_odin_bindings.exe

run:
	./gsl_odin_bindings.exe
