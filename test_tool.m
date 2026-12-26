q = mie_sphere(2*pi*0.525/0.6328,1.55);                             % Bohren and Huffman (1983), appendix A
assert(abs(q.sca-3.10543) < 1e-4 && abs(q.ext-3.10543) < 1e-4 && abs(q.g-0.63314) < 1e-4 && abs(q.back-2.92534) < 1e-4,'Bohren-Huffman sample');
q = mie_sphere(10,1.5); assert(abs(q.sca-2.8820) < 1e-3 && abs(q.g-0.742913) < 1e-4,'Wiscombe x = 10');
q = mie_sphere(100,1.33+1e-5i); assert(abs(q.ext-2.101321) < 1e-4 && abs(q.sca-2.096594) < 1e-4,'Wiscombe x = 100');
x = 0.01; m = 1.5; q = mie_sphere(x,m); K = (m^2-1)/(m^2+2); assert(abs(q.sca/(8/3*x^4*K^2)-1) < 1e-3 && abs(q.g) < 1e-3,'Rayleigh limit');
q = mie_sphere(5,1.4); assert(abs(q.abs) < 1e-10,'no absorption for a real index');
a = suspension(0.6,0.2,1.59,1.33,0.01); b = suspension(0.6,0.2,1.59,1.33,0.02); assert(abs(b.mus/a.mus-2) < 1e-12,'linear in concentration');
disp('PASS mie-scattering-suspension');
