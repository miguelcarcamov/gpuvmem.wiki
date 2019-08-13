<p align="center">
  <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/logos/logo2.png" height="400">
</p>

# What is GPUVMEM?

Radio interferometers are an array of antennas capable of sampling the sky collecting radio signals from specific sources. Each antenna's signal is correlated with every other signal to collect a large number of samples of the sky but on the $uv$-plane in order to cover the Fourier plane as much as possible. As it can be seen these noisy, irregular and sparse samples are a set of complex numbers in the uv plane called _visibilities_. Additionally, the process of solving the problem of reconstruct an image from these data is called Image Synthesis.

<p align="center">
  <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/alma.jpg" height="200">
  <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/images/array_of_arrays.jpg" height="200">
</p>

Supposing that the uv-plane is completely sampled a simple relationship between image and data (van Cittert-Zernike theorem) can be expressed mathematically:

$$
V(u,v) = \int_{\mathbb{R}^2} A(x,y)I(x,y)e^{-2\pi i(ux+vy)}dxdy
$$
where $A(x,y)$ is called primary beam and is the solid angle reception pattern of the individual antennas, $V(u,v)$ are the visibilities in a certain $(u,v)$ position and $I(x,y)$ is the image in the pixel $(x,y)$. In this case, a Fourier inversion can be applied to $V(u,v)$ to recover $I(x,y)$.

Since in a real scenario, radio-interferometers collect noisy and irregular samples of data, the problem is then not well defined. A naive approach to solve this problem would be to sample the Fourier domain at discrete points on a regular grid (see next image on the right) using the sampling function

$$
B(u,v) = \sum_k \Delta(u_k,v_k),
$$
a weighting function $W(u,v)$ and a convolution kernel $C(u,v)$.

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

$$
\Phi(I) = \sum_{\text{Data terms}} \chi^2_D(I) + \sum_{\text{Priors}} \lambda_P S_P(I)
$$

or

$$
\Phi(I_{\nu_0}, \alpha) = \sum_{\text{Data terms}} \chi^2_D(I_{\nu_0},\alpha) + \sum_{\text{Priors } I_{\nu_0}}\lambda_P_{I_{\nu_0}} S_P_{I_{\nu_0}}(I_{\nu_0}) + \sum_{\text{Priors } \alpha}\lambda_P_\alpha S_P_\alpha(\alpha)
$$

where $I_{\nu_0}$ is the continuum image at the frequency of reference of the dataset and $\alpha$ is the spectral index image.
