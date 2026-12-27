# Shared client images and lab lifecycle.
#   make                              build all client images
#   make ubuntu | make debian         build one
#   make deploy LAB=service-provider  also: destroy, inspect

.PHONY: all ubuntu debian deploy destroy inspect check-lab

all: ubuntu debian

ubuntu:
	docker build -t lab/ubuntu:26.04 --build-arg BASE=ubuntu:26.04 images/clients

debian:
	docker build -t lab/debian:13 --build-arg BASE=debian:13 images/clients

deploy destroy inspect: check-lab
	cd $(LAB) && containerlab $@ -t topology.clab.yml

check-lab:
	@test -f "$(LAB)/topology.clab.yml" || { echo "usage: make <deploy|destroy|inspect> LAB=<folder>"; exit 1; }
