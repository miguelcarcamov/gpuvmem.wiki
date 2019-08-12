# What are GPUVMEM's current features?
1. **Object oriented Framework**: Object orientation makes easier the creation and the building and the plugging of a feature that you are interested in.
2. **Multi-GPU**: Radio datasets (frequency channels) in GPU memory are distributed between different GPU using the P2P approach.
3. **Multi-Field/Mosaic support**: Mosaic images in interferometry allow the study of large scale objects in the sky. In this Bayesian approach we fit model images to the ensemble of all pointings.
4. **Parameterized reconstruction**: Although GPUVMEM requires a few parameters, it does not require user assistance during algorithm iteration as CLEAN. In this sense, we say GPUVMEM is an unsupervised image synthesis algorithm.
5. **Regular grid-to-irregular grid approach**: An interpolation step is done to compute model visibilities from the 2D Fast Fourier transform of the image estimate to compare them directly with observed visibilities.
6. **Gridding to speed up reconstructions**: Gridding is the process of resampling visibility data into a regular grid. Usually this is done convolving the data with a kernel to avoid aliasing. Although convolutional gridding kernels are not yet implemented in GPUVMEM, the gridding process reduce the amount of data and speeds up the algorithm reducing computation time.
7. **Briggs weighting scheme for gridding**: When gridding is used, users can add the robust parameter to vary the visibility weighting between uniform weighting (`R=-2.0`) and natural weighting (`R=2.0`).
8. **Degridding to study residual visibilities with CASA**: After convergence, if gridding is being used the algorithm will use a degridding by bilinear interpolation such that residual visibilities can be studied using NRAO CASA just like in CLEAN.   
9. **Multi-frequency support**: Spectral dependency can introduce strong effects into image synthesis. In this implementation we use the following image representation for multi-frequency synthesis:

<p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/aa13a14ad15b922b4b8edcc2f6673e04.svg" align=middle width=112.39041pt height=50.206035pt/></p>

where <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/1ecffc6ba98fb2ba5f87ecb887ab4755.svg" align=middle width=19.410435pt height=22.46574pt/> is the image at reference frequency and alpha is the spectral index image.

10. **Use of multiple priors/regularization terms**: Since this problem does not have a unique solution. Image/s can be regularized with different terms as:
  * Entropy
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/270b5c08c7a186f10128a8b131579580.svg" align=middle width=236.247pt height=49.31553pt/></p>
  Where <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/5201385589993766eea584cd3aa6fa13.svg" align=middle width=12.92478pt height=22.46574pt/> is the minimum value for your pixels and the term <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/1d0496971a2775f4887d1df25cea4f7e.svg" align=middle width=8.752095pt height=14.15535pt/> enables the image to have non-positive values such that pixels could be bounded by:
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/486ca91607734d97c7cd12be9de5c4db.svg" align=middle width=80.950485pt height=14.429217pt/></p>
  By default, the eta value is: <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/ba066a01ad4d69efaadb69287f1bf345.svg" align=middle width=33.790185pt height=21.18732pt/>

  * Laplacian term
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/2fe0873a8e91ca8f75eaf9ae73437e48.svg" align=middle width=339.70035pt height=26.30166pt/></p>

  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/d9f04e7e1de0bf9bd191a9f72c7e4013.svg" align=middle width=230.89275pt height=38.973825pt/></p>
  where <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/3919bbc84b8079e27194efe99a1f6a80.svg" align=middle width=23.09373pt height=22.46574pt/> and <img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/6cdbd8b3d0f19eed7f05bab4480194ae.svg" align=middle width=22.34793pt height=22.46574pt/> are the image pixel sizes.

  * Total Variation
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/5c7a9fb003177994476ccf4c2a449fd3.svg" align=middle width=306.44625pt height=29.589285pt/></p>

  * Quadratic Penalization
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/726a27394e3039583d2ffd55042a9a14.svg" align=middle width=538.69035pt height=26.30166pt/></p>

  * Total Squared Variation
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/969cdf4699af9b446fe3417641886f74.svg" align=middle width=298.31835pt height=26.30166pt/></p>

  * L1 Norm
  <p align="center"><img src="https://github.com/miguelcarcamov/gpuvmem/wiki/svgs/099ffe7224317683b90750986eae4ef5.svg" align=middle width=98.73468pt height=26.30166pt/></p>

11. Different gradient-based optimization algorithms to solve the inverse problem:
  * Conjugate Gradient (Polak-Ribiere).
  * Limited Memory Broyden–Fletcher–Goldfarb–Shanno (LBFGS).
