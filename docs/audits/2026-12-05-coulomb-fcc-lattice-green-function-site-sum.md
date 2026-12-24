# The FCC lattice Green function as the Coulomb site-sum kernel: the kernel shape is not the heavy drift

**Date:** 2026-12-05 · **Issue:** #12194 (library re-review) · **Follows:** [`2026-12-05-coulomb-site-sum-heavy-drift.md`](2026-12-05-coulomb-site-sum-heavy-drift.md) (PR 11819)
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/coulomb_fcc_lgf_site_sum/PREREGISTRATION.md), pushed (`94e15d228`) before any code, plus an addendum before the run.
**Probe:** [`lgf_site_sum_probe.py`](../../computations/probes/coulomb_fcc_lgf_site_sum/lgf_site_sum_probe.py), [`lgf.py`](../../computations/probes/coulomb_fcc_lgf_site_sum/lgf.py), [`precompute_G.py`](../../computations/probes/coulomb_fcc_lgf_site_sum/precompute_G.py); output `probe.out.txt`, witness `lgf-site-sum.witness.json`. mpmath only (dps 18), proton pin. Nothing is wired; AME2020 is the comparison boundary only.

**Coulomb column used.** The reference is the corpus column `coulomb_energy_mev` through `mirror_displacement_mev` (c = 1), compared with the AME2020 mirror split. The belt-table lattice column `coul_beta_MeV` is not used here.

## Question

The site sum of PR 11819 puts charge on the first A sites of the FCC ball and sums a continuum kernel 1/r (or its Yukawa-smeared form). On a graph of contacts the natural kernel is the lattice Green function of the 12-neighbour Laplacian. Does using it change the heavy-pair drift or the spacing d the pairs need?

## Literature

Lattice Green functions of the FCC lattice: Joyce, J. Phys. A 31 (1998) 5105 and related work (elliptic-integral closed forms). Here G is computed from its Fourier integral. It is the discrete Poisson kernel, not a derived Coulomb law, so this is a kernel-sensitivity test only. Library re-review found no document that derives a Coulomb kernel on the packed cluster.

## Method

`G(x) = (2π)⁻³ ∫ e^{ik·x}/(1−λ(k)) d³k`, `λ = (cos kx cos ky + cos ky cos kz + cos kz cos kx)/3`. The kx integral is exact, `ρ^|x|/√(A²−B²)`, and the remaining 2D integral is mpmath quadrature with a cancellation-free form of A∓B. Kernel in physical units `K = (√2/d)(2π/3)·G` (so K → 1/r), point charges, spacings D1 = λ̄_π, D2 = (3/2)λ̄_π, D3 = q₀²λ̄_π. Fourteen orbit classes of site-difference vectors cover A ≤ 39.

## Result

| pair | LGF, D2 | point 1/r, D2 | d needed (LGF) /λ̄_π | d needed (1/r) /λ̄_π |
|---|---|---|---|---|
| ³H/³He | −9.2 % | −11.1 % | 1.361 | 1.334 |
| ⁷Li/⁷Be | +10.0 % | +8.7 % | 1.650 | 1.631 |
| ¹¹B/¹¹C | −1.1 % | −2.0 % | 1.484 | 1.470 |
| ¹³C/¹³N | +7.6 % | +6.7 % | 1.614 | 1.600 |
| ¹⁵N/¹⁵O | +2.5 % | +1.7 % | 1.537 | 1.525 |
| ²³Na/²³Mg | +3.1 % | +2.5 % | 1.547 | 1.538 |
| ²⁷Al/²⁷Si | +1.5 % | +0.9 % | 1.523 | 1.514 |
| ³⁹K/³⁹Ca | +2.2 % | +1.8 % | 1.533 | 1.527 |
| median abs | 2.8 % | 2.2 % | | |

Preregistered checks:

* **L1 holds.** `G(0) − G(1,1,0) = 1` to the printed digits; the Poisson equation holds at the origin (0) and at (1,1,0) (7·10⁻¹⁴, from dps 18).
* **L2 holds.** `K·r` is 1.021 at nearest neighbour and 1.0012 at (2,2,4): the LGF is the 1/r kernel to 2 % at the contact shell and to 0.1 % far out.
* **L3 holds.** Heavy pairs +1.5 to +3.1 % (limit 10 %); median moves 0.56 percentage points from the point 1/r arm (limit 2).
* **L4 holds narrowly.** Spread of d needed over A = 13..39 is 5.98 % against the 6 % limit (point 1/r: 5.70 %). The pass is within rounding of the limit and is reported as marginal.

## Reading

1. **The kernel shape is not the source of the heavy drift.** Replacing 1/r by the lattice kernel moves each pair by 1 to 2 points and keeps the sign pattern. The −21..−24 % production drift is the missing self-term, as PR 11819 found; the lattice kernel does not undo that or restore it.
2. **The LGF slightly raises every pair** (it is 2 % above 1/r at the contact shell, where most pairs sit). The needed d moves by under 2 %, so the bracket 1.37–1.45 (smeared) to 1.51–1.63 (point) around (3/2)λ̄_π is unchanged in kind.
3. **d is still not derived.** This test leaves the open item of PR 11819 unchanged: the nearest-neighbour distance in units of λ̄_π needs its own derivation.
4. ³H/³He sits at −9 % with the LGF against −11 % with 1/r: the A = 3 outlier is not a kernel effect either.

Scope (a): within this kernel family, the lattice Green function and 1/r give the same heavy-pair sums to about 2 points; it does not show that either is the right kernel.

## Next

1. Derive d (bean `qou-mbfv`).
2. A = 3 zero-point spread (preregister first).
