.PHONY: all www notty clean pullprofan

all:
	python make.py

www:
	python make.py www

notty:
	python make.py notty

clean:
	rm -rf build

pullprofan:
	rm -f build/www/profanOS-*.tar.gz
