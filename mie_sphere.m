function q = mie_sphere(x,m)
%MIE_SPHERE  Exact (Mie) scattering of a plane wave by a homogeneous sphere.
%   x  size parameter 2*pi*radius*n_medium/wavelength (scalar)
%   m  relative index n_particle/n_medium; a positive imaginary part means absorption
%   q.ext, q.sca, q.abs  efficiencies (cross-section / pi*radius^2)
%   q.back backscattering efficiency, q.g mean cosine of the scattering angle
%   q.a, q.b  Mie coefficients
nmax = ceil(x+4*x^(1/3)+2); n = 1:nmax; y = m*x; N = ceil(max(nmax,abs(y)))+16;
D = zeros(1,N);
for k = N:-1:2, D(k-1) = k/y-1/(D(k)+k/y); end           % logarithmic derivative, stable downward
D = D(n); s = sqrt(pi*x/2);
psi = s*besselj(n+0.5,x); psi1 = s*besselj(n-0.5,x);
xi = psi+1i*s*bessely(n+0.5,x); xi1 = psi1+1i*s*bessely(n-0.5,x);
u = D/m+n/x; a = (u.*psi-psi1)./(u.*xi-xi1);
u = D*m+n/x; b = (u.*psi-psi1)./(u.*xi-xi1);
w = 2*n+1; q.ext = 2/x^2*sum(w.*real(a+b)); q.sca = 2/x^2*sum(w.*(abs(a).^2+abs(b).^2)); q.abs = q.ext-q.sca;
q.back = abs(sum(w.*(-1).^n.*(a-b)))^2/x^2;
k = 1:nmax-1; q.g = 4/(x^2*q.sca)*(sum(k.*(k+2)./(k+1).*real(a(k).*conj(a(k+1))+b(k).*conj(b(k+1)))) ...
    +sum(w./(n.*(n+1)).*real(a.*conj(b)))); q.a = a; q.b = b;
end
