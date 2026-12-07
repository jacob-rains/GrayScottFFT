# GrayScottFFT
A small MATLAB script that solves the time-dependent Gray-Scott equations using the Fast Fourier Transform (FFT)

## Gray-Scott Equations
The Gray-Scott equations are a pair of time-dependent, nonlinear, partial differential equations:
```math
\frac{\partial U}{\partial t}=\epsilon_1 \Delta U - UV^2 + F(1-U)
\frac{\partial V}{\partial t}=\epsilon_2 \Delta V + UV^2 - (k+F)V
```
These equations describe a simple chemical reaction
```math
U+2V\rightarrow 3V
V\rightarrow P
```
where $`\epsilon_1`$ and $`\epsilon_2`$ are the diffusion rates for U & V, respectively, $F$ is the feed rate for $U$ and contributes to $V$'s conversion to $P$, and $k$ is the rate of conversion from $V$ to $P$.
The Gray-Scott equations are known to have a large variety of solutions that generate many interesting patterns.
By default, the parameters
```math
\epsilon_1 = 2\times 10^{-5}
\epsilon_2 = 1\times 10^{-5}
F = 0.055
k = 0.062
```
are chosen, but interesting values of $k$ and $F$ could also be
```math
F=0.04\text{ and }k=0.06
F=0.028\text{ and }k=0.062
```
and many more can be explored [here](https://groups.csail.mit.edu/mac/projects/amorphous/GrayScott/).

## License
GrayScottFFT is free software and is licensed under the [BSD 3-Clause License](LICENSE.txt)

## References
- [Gray Scott Model of Reaction Diffusion](https://groups.csail.mit.edu/mac/projects/amorphous/GrayScott/)
