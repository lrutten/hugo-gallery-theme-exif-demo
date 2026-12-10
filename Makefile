all: help

help:
	echo help

version:
	hugo version

build:
	hugo build

run:
	hugo serve

install:
	rsync -rv public/* /rutten/hugo-galerij/

clean:
	rm -Rvf public
	rm -Rvf resources/_gen

