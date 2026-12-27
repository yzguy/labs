# labs

Containerlab labs, one folder per lab.

- `images/`: client images built by the Makefile
- `shared/`: config used by more than one lab
- `<lab>/`: `topology.clab.yml` and per-node `configs/`

    make                              # build client images
    make deploy LAB=service-provider  # also: destroy, inspect

Lab names (`name:` in each topology) must be unique.
