<p align="center">
  <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/logos/logo2.png" height="400">
</p>

# What is GPUVMEM?

Radio interferometers are an array of antennas capable of sampling the sky collecting radio signals from specific sources. Each antenna's signal is correlated with every other signal to collect a large number of samples of the sky but on the <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/ee5f11272c9cd93256bbf7ba019c3953.svg" align=middle width=17.96817pt height=14.15535pt/>-plane in order to cover the Fourier plane as much as possible. As it can be seen these noisy, irregular and sparse samples are a set of complex numbers in the uv plane called _visibilities_. Additionally, the process of solving the problem of reconstruct an image from these data is called Image Synthesis.

<p align="center">
  <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/alma.jpg" height="200">
  <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/array_of_arrays.jpg" height="200">
</p>

Supposing that the uv-plane is completely sampled a simple relationship between image and data (van Cittert-Zernike theorem) can be expressed mathematically:

<p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/50f8c26ee01a2b3a446efc6148c42e57.svg" align=middle width=320.6247pt height=37.35204pt/></p>
where <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/110c0bd451a899691e6e9df8cbe73e01.svg" align=middle width=50.464425pt height=24.6576pt/> is called primary beam and is the solid angle reception pattern of the individual antennas, <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/b1ebca46f408b806aa6eeba9d4e18c88.svg" align=middle width=51.30147pt height=24.6576pt/> are the visibilities in a certain <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/2c4a788685c5c98364a6d234f540b9eb.svg" align=middle width=38.05956pt height=24.6576pt/> position and <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/f2777ca1da2df7338157e0e1609cfe0b.svg" align=middle width=46.651605pt height=24.6576pt/> is the image in the pixel <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/7392a8cd69b275fa1798ef94c839d2e0.svg" align=middle width=38.135625pt height=24.6576pt/>. In this case, a Fourier inversion can be applied to <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/b1ebca46f408b806aa6eeba9d4e18c88.svg" align=middle width=51.30147pt height=24.6576pt/> to recover <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/f2777ca1da2df7338157e0e1609cfe0b.svg" align=middle width=46.651605pt height=24.6576pt/>.

Since in a real scenario, radio-interferometers collect noisy and irregular samples of data, the problem is then not well defined. A naive approach to solve this problem would be to sample the Fourier domain at discrete points on a regular grid (see next image on the right) using the sampling function

<p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/6d857dc34c0e88727d83bd57a6a7ca51.svg" align=middle width=171.66435pt height=37.032105pt/></p>
a weighting function <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/963fa274e5fb693f0952883cd9ea0047.svg" align=middle width=55.86768pt height=24.6576pt/> and a convolution kernel <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/adf2803853c2160b564a3b2741801dff.svg" align=middle width=50.984175pt height=24.6576pt/>.

<p align="center">
<img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/uv2.png" height="350" width="350">
<img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/uv2-gridding.png" height="350" width="350">
</p>

If a an inverse Fourier transform of the gridded data is done then we would obtain a poor quality image due to the incomplete spatial sampling of the interferometric array. This image is called _dirty image_ and an example of the protoplanetary disk HL-Tauri is shown below.

<p align="center">
<img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/dirtyimage.png" height="250">
</p>

It is clear that this image is not useful to study the rings of the disk and to make conclusions about the planet formation in it.

Many algorithms have been proposed for solving the image synthesis problem. A colloquially known procedure in radio astronomy is the CLEAN heuristic. Image reconstruction in CLEAN is performed in image plane using a convolution relationship, and it is quite efficiently implemented using Fast Fourier Transforms. However, this traditional approach incorporates a number of approximations and compromises. For example, the algorithm is supervised. This means that the user most of the times indicates iteratively in which region of the image the algorithm should focus. Also, statistical interpretation of resulting images and remaining artifacts are far to be described by a well founded theory.

In this context, **GPUVMEM** is a framework that allows scientists and radio astronomers to do image synthesis using a Bayesian approach to solve the inverse problem. This process takes Fourier space data taken by a radio-interferometer like ALMA, ATCA, VLA, or a set of radio-interferometers as EHT, and returns an image from a certain a radio source.

Finally, the optimized objective function can have the form of:

<p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/8b85e9ef429c96a397827ef5d1059f1e.svg" align=middle width=286.34925pt height=36.904395pt/></p>

or

<p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/0ae5ed7741cd2470ba138a21738ce40a.svg" align=middle width=576.6354pt height=41.013885pt/></p>

where <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/1ecffc6ba98fb2ba5f87ecb887ab4755.svg" align=middle width=19.410435pt height=22.46574pt/> is the continuum image at the frequency of reference of the dataset and <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/c745b9b57c145ec5577b82542b2df546.svg" align=middle width=10.5765pt height=14.15535pt/> is the spectral index image.
