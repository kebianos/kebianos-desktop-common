.PHONY: build clean build-clean

build:
	mkdir -p build
	cp -r debian usr build/ 
	cd build && debuild -us -uc -b
	apt install -s ./kebianos*.deb

clean:
	rm -rf build *.build* *.changes *.deb

build-clean:
	rm -rf build *.build* *.changes *.deb
	mkdir -p build
	cp -r debian usr build/
	cd build && debuild -us -uc -b