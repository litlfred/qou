# Findings: H to He+ (adding a proton), Z-scaling

Preregistration: `2026-12-13-helium-ion-preregistration.md` (23bae6eb6, committed before the data arrived). Probe: `computations/probes/hydrogen_spectral_algebra/helium_ion_z_scaling_probe.py`; output beside it. Data: `computations/data/nist-asd-he-ii-levels.json` (owner upload, 133 of 149 levels parsed; the 16 not parsed are l >= 8 at n >= 9, outside every test). Scope (a).

**Caveat, load-bearing.** Every NIST He II value is QED theory (Yerokhin & Shabaev 2015 for n = 2; Erickson 1977, rescaled, for the rest). None is a measurement. So every item below compares our model with another model. No item counts as evidence against experiment.

| item | prediction | result | verdict |
|---|---|---|---|
| Z1 Dirac + recoil, Z = 2 (62 levels, n = 2..8) | max dev < 4e-6 | 2.64e-6 | held |
| Z2 + leading Lamb + nuclear size | max dev < 1e-8 | 3.38e-9 | held |
| Z3 2S-2P splitting, He+/H | within 3% of 16 mu^3 B_He/B_H; pure 16 mu^3 misses by > 10% | measured 13.274, predicted 13.157 (+0.89%); pure 16.020 (-17.1%) | held |
| Z4 n^3 L_n, nS n = 2..6 | spread < 1%, slope in [-3.00, -2.98] | spread 0.63%, slope -2.9915 | held |

## Reading
- The Z^4 scaling of the Lamb prefactor and the -ln 4 shift of the bracket (Z-independence of ln k0 in Z^2 Ry units) are both resolved: the log term moves the ratio from 16.0 to 13.2.
- Slope -2.9915 matches hydrogen's -2.9911: the Bethe-log drift is the same function of n at Z = 2, as Z-independence requires.
- Observation, not preregistered: adding the finite-size term with the CODATA alpha radius makes Z2 worse (1.67e-9 without, 3.38e-9 with). The residual is then dominated by higher-order QED that this model omits (A60 and two-loop), which at Z = 2 is 2^6 = 64 times larger than in H, so the size term is not resolved here.
