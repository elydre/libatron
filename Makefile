.PHONY: all notty clean

all:
	python build_all.py

notty:
	python build_all.py notty

clean:
	rm -Rf build
