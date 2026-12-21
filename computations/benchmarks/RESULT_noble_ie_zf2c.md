# Result: noble-gas ionization peaks, ordinal test (bean qou-zf2c)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/noble_ie_zf2c.py`,
witness `computations/benchmarks/noble-ie-zf2c.witness.json`. Route Selected (rem:noble-gas-ionization-affinity).
**O1 passes 6/6; O2 passes 6/6.**

| Noble gas | IE (eV) | left neighbour | right neighbour | Local max (O1) | Period max (O2) |
|---|---|---|---|---|---|
| He | 24.587 | H 13.598 | Li 5.392 | yes | yes |
| Ne | 21.565 | F 17.423 | Na 5.139 | yes | yes |
| Ar | 15.760 | Cl 12.968 | K 4.341 | yes | yes |
| Kr | 14.000 | Br 11.814 | Rb 4.177 | yes | yes |
| Xe | 12.130 | I 10.451 | Cs 3.894 | yes | yes |
| Rn | 10.749 | At 9.318 | Fr 4.073 | yes | yes |

O3 (control, unscored): Zn, Cd and Hg (closed d shells) are local maxima but not period maxima. In periods 2-5 the
runner-up is the halogen; in period 6 it is Hg (10.4375 eV), 0.31 eV below Rn.

Target: NIST Atomic Spectra Database (SRD 78), neutral first ionization energies,
https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Fr&units=1 , accessed 2026-12-19. Comparison only.

## Reading

The ordinal claim holds without exception. It is the qualitative claim of a remark; the bean asks for a proved
statement, so it stays open.

## Deviations from the preregistration

None.
