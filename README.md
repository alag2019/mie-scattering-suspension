# Mie scattering of particle suspensions

Compute how strongly small spheres in a liquid scatter light, for making or understanding tissue-like test samples.

![Output of the example](example.png)

## Background

A sphere scatters light in a way that Maxwell's equations solve exactly (Mie, 1908). The result depends only on the size compared with the wavelength and on the ratio of refractive indices. Multiplying the cross section of one sphere by the number of spheres per volume gives the scattering coefficient mus. The mean cosine g of the scattering angle gives the reduced coefficient mus' = mus(1-g), the number needed for optical phantoms.

## Requirements

Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

## Files

| File | Content |
|---|---|
| `mie_sphere.m` | Exact (Mie) scattering of a plane wave by a homogeneous sphere. |
| `suspension.m` | Optical coefficients of equal spheres suspended in a liquid. |
| `run_example.m` | Example that draws the figure above |
| `test_tool.m` | Checks; prints PASS |

## Functions: inputs and outputs

```text
q = mie_sphere(x,m)
   Exact (Mie) scattering of a plane wave by a homogeneous sphere.
      x  size parameter 2*pi*radius*n_medium/wavelength (scalar)
      m  relative index n_particle/n_medium; a positive imaginary part means absorption
      q.ext, q.sca, q.abs  efficiencies (cross-section / pi*radius^2)
      q.back backscattering efficiency, q.g mean cosine of the scattering angle
      q.a, q.b  Mie coefficients

s = suspension(lambda,radius,np,nm,phi)
   Optical coefficients of equal spheres suspended in a liquid.
      lambda vacuum wavelength (um, vector), radius (um), np and nm refractive indices of
      particle and medium (scalar or one value per wavelength), phi volume fraction
      s.mus, s.musp, s.mua  scattering, reduced scattering, absorption (1/mm), s.g
      Independent scattering is assumed: use it for phi below a few per cent.
```

## Checks

`test_tool.m` checks: Bohren and Huffman's published example (size 5.213, index 1.55): efficiencies and g to four digits; Wiscombe's published values for sizes 10 and 100 (with absorption); the Rayleigh limit; linear growth with concentration.

## Limits

Equal, smooth, homogeneous spheres that scatter independently: use it below a few per cent by volume. TiO2 powders have a size distribution and form clusters.

## Origin

- Author: G. Alagappan
- Original codes: 2025-08-11
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2025-08-11; rewritten or packaged in December 2026.

## Please cite

No publication of the author on this topic was found. If you use this code, please cite this repository: G. Alagappan, "Mie scattering of particle suspensions", with the year and the web address of the repository.

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
