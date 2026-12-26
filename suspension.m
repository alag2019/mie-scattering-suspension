function s = suspension(lambda,radius,np,nm,phi)
%SUSPENSION  Optical coefficients of equal spheres suspended in a liquid.
%   lambda vacuum wavelength (um, vector), radius (um), np and nm refractive indices of
%   particle and medium (scalar or one value per wavelength), phi volume fraction
%   s.mus, s.musp, s.mua  scattering, reduced scattering, absorption (1/mm), s.g
%   Independent scattering is assumed: use it for phi below a few per cent.
np = np.*ones(size(lambda)); nm = nm.*ones(size(lambda)); rho = phi/(4/3*pi*radius^3);     % particles per um^3
s = struct('mus',0*lambda,'musp',0*lambda,'mua',0*lambda,'g',0*lambda);
for i = 1:numel(lambda)
    q = mie_sphere(2*pi*radius*nm(i)/lambda(i),np(i)/nm(i)); c = rho*pi*radius^2*1e3;
    s.mus(i) = c*q.sca; s.mua(i) = c*q.abs; s.g(i) = q.g; s.musp(i) = c*q.sca*(1-q.g);
end
end
