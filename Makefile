.PHONY: all www notty clean

all:
	python make.py

www:
	python make.py www

notty:
	python make.py notty

clean:
	rm -rf build
