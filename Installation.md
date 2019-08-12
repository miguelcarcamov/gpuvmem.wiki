# How do I install it?

Currently **GPUVMEM** only works in systems with Linux-based operating systems and with at least one NVIDIA GPU.

## Requirements
* git
* cmake >= 3.8
* cfitsio
* build-essential
* casacore <= 5.4.0 (Use command `git clone --single-branch --branch casa-5.4.0` to download the casacore version, please make sure you have installed the github version, Ubuntu package doesn't work well. Additionally, if you are using version 5.4.0 of casacore, please compile using the flag `-DNEWCASA=1` in cmake.
* CUDA 9.0, 9.1, 9.2 or 10.0
* OpenMP

## Installation

### In your own system
```
sudo apt install git git-flow -y
git clone --single-branch --branch v3.1.2 https://github.com/casacore/casacore.git
sudo apt-get install -y build-essential cmake gfortran g++ libncurses5-dev libreadline-dev flex bison libblas-dev liblapacke-dev libcfitsio-dev wcslib-dev libhdf5-serial-dev libfftw3-dev python-numpy libboost-python-dev libpython2.7-dev
mkdir build
cd build
cmake ..
make 
sudo make install
git clone https://github.com/miguelcarcamov/gpuvmem.git
cd gpuvmem
mkdir build
cd build
cmake ..
make -j
```

### Using a Singularity container

We have created a recipe to use Singularity without worrying about installing CUDA and installing libraries. The container has gpuvmem compiled and all you need to work. Additionally, you can edit the recipe and add applications that you are interested in. To use the Singularity container, follow the next steps:

Install Singularity, in this case we will follow the Linux instructions, but to install it on MAC see: [Singularity on MAC](https://singularity.lbl.gov/install-mac)
```
sudo apt install squashfs-tools
VERSION=2.5.2
wget https://github.com/singularityware/singularity/releases/download/<img src="https://rawgit.com/miguelcarcamov/gpuvmem.wiki/svgs/svgs/bcb08e4e805b18aaca1980121da1bd97.svg?invert_in_darkmode" align=middle width=189.221505pt height=24.6576pt/>VERSION.tar.gz
tar xvf singularity-<img src="https://rawgit.com/miguelcarcamov/gpuvmem.wiki/svgs/svgs/132a6afc4c7f87393b221150559a85e2.svg?invert_in_darkmode" align=middle width=244.643355pt height=22.83138pt/>VERSION
./configure --prefix=/usr/local
make
sudo make install
```

Now we can use Singularity to shell into the container
```
mkdir container # Make a directory in your workspace
singularity shell --nv shub://miguelcarcamov/container_docker:casacore.gpuvmem.9.2 #Use this command for CUDA 9.2
# singularity shell --nv shub://miguelcarcamov/container_docker:casacore.gpuvmem.10.0 #Use this command for CUDA 10.0
```
The **GPUVMEM** binary should be in `/gpuvmem/bin`.