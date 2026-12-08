% GrayScottFFT.m: Main MATLAB script for solving Gray-Scott equations.
%
% Copyright (C) 2026  Jacob Rains
%
% This program is free software: you can redistribute it and/or modify
% it under the terms of the BSD 3-Clause License.
clear
animate = true; % Animate results?
sav = true; % Save the animation?

% Problem domain
L = 2; % Box dimension
T = 6000; % Maximum time
N = 256; % Number of spatial divisions 
Nt = 600; % Number of timesteps
dx = L / N; % Spatial grid distance

% Create computational domain
x = -L / 2 : dx : L / 2 - dx;
y = x;
[xx,yy] = meshgrid(x,y);
xx = xx(:); yy = yy(:);
% Compute wavenumbers
kx = fftshift((2 * pi / L) * [-N / 2 : N / 2 - 1]);
ky = kx;
[kx, ky] = meshgrid(kx, ky);
t = linspace(0, T, Nt);

e1 = 2e-5; % U-equation diffusion coefficient
e2 = 1e-5; % V-equation diffusion coefficient
F = 0.04; % U species feed rate
k = 0.06; % V species kill rate
%F = 0.055;
%k = 0.062;
%F = 0.028;
%k = 0.062;
  
% Initial disturbance
g = 80; % Sharpness of disturbance
u0 = 1 - exp(-g * ((xx + .05) .^ 2 + (yy + .02) .^ 2));
v0 = exp(-g * ((xx - .05) .^ 2 + (yy - .02) .^ 2));
% Store u & v as a single complex number, with u = Re(w) and v = Im(w)
w0 = complex(u0, v0);

% Define ODE solver options
reltol = 1e-6;
abstol = 1e-8;
options = odeset('RelTol', reltol, 'AbsTol', abstol);

% Solve timestepping
[~, w] = ode45(@(t, w) dfft(t, w, kx, ky, e1, e2, k, F), t, w0, options);

% Get U and V values from solution
ut = real(w); vt = imag(w);
% Choose timestep to plot
ind = Nt;
% Reshape solutions to 2-D grid
u = ravel(ut(ind, :)); 
v = ravel(vt(ind, :));
xx = ravel(xx);
yy = ravel(yy);

% Plot U
figure(1)
colormap jet
clf
surf(xx, yy, u, 'LineStyle', 'none')
% Top-down view
view(0, 90)

%% Animation
im = cell(Nt, 1);
fig = figure(1);
colormap jet
if animate
    for i = 1:Nt
        clf
        surf(xx, yy, ravel(ut(i, :)), 'LineStyle', 'none')
        lighting gouraud
        shading interp
        material dull
        view(0, 90)
        xlim([-L / 2, L / 2])
        ylim([-L / 2, L / 2])
        zlim([0, 1])
        axis off
%         light("Position", [0, 0, 2])
        light
        fig.Position = [1, 1, 1920, 1080];
        drawnow
        frame = getframe(fig);
        im{i} = frame2im(frame);
    end
end
% Save to file after animation
if animate && sav
    filename = "GrayScott";
    ext = "Uncompressed AVI";
    v = VideoWriter(filename, ext);
%     v.LosslessCompression = true;
    v.FrameRate = 60;
    open(v);
    for i = 1:Nt
        writeVideo(v, im{i});
    end
    close(v);
end

% Compute spatial derivatives with FFT
function dwdt = dfft(t, w, kx, ky, e1, e2, k, F)
    arguments
        t (:, 1) % Time (unused)
        w (:, 1) % Current solution (u = Re(w), v = Im(w))
        kx (:, :) % X-direction wavenumbers
        ky (:, :) % Y-direction wavenumbers
        e1 % U-equation diffusion coefficient
        e2 % V-equation diffusion coefficient
        k % Kill rate
        F % Feed rate
    end
    % Get u & v from w
    u = ravel(real(w));
    v = ravel(imag(w));
    % Compute Laplacians
    d2u = real(ifft(-kx .^ 2 .* fft(u, [], 2), [], 2) + ifft(-ky .^ 2 .* fft(u, [], 1), [], 1));
    d2v = real(ifft(-kx .^ 2 .* fft(v, [], 2), [], 2) + ifft(-ky .^ 2 .* fft(v, [], 1), [], 1));
    % Compute right-hand sides of ODE
    dudt = e1 * d2u - u .* v .^ 2 + F * (1 - u);
    dvdt = e2 * d2v + u .* v .^ 2 - (k + F) * v;
    % Package data back into complex number
    dwdt = complex(dudt(:), dvdt(:));
end
