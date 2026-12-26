% Titanium dioxide spheres in a liquid at 532 nm, and polystyrene spheres versus wavelength.
clear; close all; phi = linspace(0.001,0.03,20); mp = 0*phi;
for i = 1:numel(phi), s = suspension(0.532,0.1,2.5,1.3,phi(i)); mp(i) = s.musp; end
fprintf('TiO2, radius 100 nm, 1 %% by volume at 532 nm: '); s = suspension(0.532,0.1,2.5,1.3,0.01); fprintf('mus = %.1f /mm, g = %.3f, mus'' = %.1f /mm\n',s.mus,s.g,s.musp);
lam = linspace(0.4,1,121); R = [0.05 0.25 0.5]; figure('Color','w','Position',[100 100 1000 320]);
subplot(1,3,1); plot(100*phi,mp,'LineWidth',1.4); grid on; xlabel('volume fraction (%)'); ylabel('\mu_s'' (1/mm)'); title('TiO_2, 100 nm radius');
for r = R
    s = suspension(lam,r,1.59,1.33,0.01); subplot(1,3,2); semilogy(1e3*lam,s.musp,'LineWidth',1.4); hold on; subplot(1,3,3); plot(1e3*lam,s.g,'LineWidth',1.4); hold on;
end
subplot(1,3,2); grid on; xlabel('wavelength (nm)'); ylabel('\mu_s'' (1/mm)'); title('polystyrene in water, 1 %');
subplot(1,3,3); grid on; ylim([0 1]); xlabel('wavelength (nm)'); ylabel('anisotropy g'); legend('radius 50 nm','250 nm','500 nm','Location','southwest'); saveas(gcf,'example.png');
