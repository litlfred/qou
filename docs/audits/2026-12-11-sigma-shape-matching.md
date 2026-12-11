# σ by shape matching: the Helm family cannot reach the wired q-Hankel shapes

**Date:** 2026-12-11 · **Beans:** qou-usft, qou-fcct ·
**Preregistration:** `computations/probes/sigma_shape_matching/PREREGISTRATION.md` (commit d627aec0a7a, before any run).
Nothing is wired; no measured value is used.

## Result

The dimensionless Coulomb shape factor is f = E_C·r_rms/Q². For the Helm density, a
sharp sphere R₀ folded with a Gaussian σ, f depends only on t = σ/R₀. An exploratory scan
(mpmath Fourier integral, t from 0 to 20; script in the project files under
`handover-2026-12-11/sigma-shape-matching/`) shows f rising monotonically between its
two closed-form end points:

| t = σ/R₀ | 0 | 0.25 | 0.5 | 1 | 2 | ∞ |
|---|---|---|---|---|---|---|
| f_Helm | 0.46476 = (3/5)^{3/2} | 0.47213 | 0.48280 | 0.48783 | 0.48854 | 0.48860 = √3/(2√π) |

The wired derived shapes sit above that whole range: q-Hankel 0s f = 0.520011 (A ≤ 4), and the
p-shell f(Z) is about 0.509 at Z = 8.

**M1 held.** No Helm σ reproduces any wired q-Hankel shape, so σ cannot be derived
by shape matching (M2 not run).

## Reading

The derived q-Hankel densities have heavier tails than any sphere folded with a
Gaussian. A Gaussian surface caps f at 0.4886, and an exponential tail reaches about 0.54.
So law H's Gaussian surface and the production q-Hankel shapes are different
families. Production currently uses the q-Hankel f with the q₀² cell for A ≤ 16, while
law H reads the same nuclei with a Helm profile. A derivation of σ should start from
a surface profile in the q-Hankel family (lattice step 1/q₀), not from a Gaussian. This
also explains why fitting σ through c(3) gives a value that only fixes one moment.
