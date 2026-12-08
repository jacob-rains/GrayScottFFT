# GrayScottFFT
A small MATLAB script that solves the time-dependent Gray-Scott equations using the Fast Fourier Transform (FFT)
<p align="center"><img src="https://raw.githubusercontent.com/jacob-rains/GrayScottFFT/main/GrayScott-Animation.webp" alt="Gray-Scott Simulation"></p>

## Gray-Scott Equations
The Gray-Scott equations are a pair of time-dependent, nonlinear, partial differential equations:
```math
\begin{aligned}
\frac{\partial U}{\partial t}&=\epsilon_1 \Delta U - UV^2 + F(1-U) \\
\frac{\partial V}{\partial t}&=\epsilon_2 \Delta V + UV^2 - (k+F)V
\end{aligned}
```
These equations describe a simple chemical reaction
```math
\begin{aligned}
U+2V&\rightarrow 3V \\
V&\rightarrow P
\end{aligned}
```
where $`\epsilon_1`$ and $`\epsilon_2`$ are the diffusion rates for U & V, respectively, $F$ is the feed rate for $U$ and contributes to $V$'s conversion to $P$, and $k$ is the rate of conversion from $V$ to $P$.
The Gray-Scott equations are known to have a large variety of solutions that generate many interesting patterns.
By default, the parameters
```math
\begin{aligned}
\epsilon_1 &= 2\times 10^{-5} \\
\epsilon_2 &= 1\times 10^{-5} \\
F &= 0.055 \\
k &= 0.062
\end{aligned}
```
are chosen, but interesting values of $k$ and $F$ could also be
```math
\begin{aligned}
F&=0.04\text{ and }k=0.06 \\
F&=0.028\text{ and }k=0.062
\end{aligned}
```
and many more can be explored [here](https://groups.csail.mit.edu/mac/projects/amorphous/GrayScott/).

## Using with Octave
With slight modifications it is possible to run this code with GNU Octave instead of MATLAB.  To make these modifications, run
```
git switch octave
```
to change branches to the octave branch.

## License
GrayScottFFT is free software and is licensed under the [BSD 3-Clause License](LICENSE.txt)

## References
- [Gray Scott Model of Reaction Diffusion](https://groups.csail.mit.edu/mac/projects/amorphous/GrayScott/)
