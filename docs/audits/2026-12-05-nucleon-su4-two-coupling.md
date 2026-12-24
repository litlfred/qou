# Two-coupling SU(4) class and what of kappa is derivable (2026-12-05)

Preregistration: `computations/probes/nucleon_su4_two_coupling/PREREGISTRATION.md`.
Lean: `QOU/Nuclear/NucleonSU4TwoCoupling.lean` (sorry-free, core axioms only). Probe: same directory.
Follows `2026-12-05-nucleon-su4-characters-proved.md`.

## Literature first
Wigner 1937 (supermultiplet: spin-isospin-independent forces give a Casimir energy);
Franzini and Radicati 1963 (mass formula with a Casimir term plus a spin-isospin term);
Hecht and Pang 1969 (p-shell SU(4) classification); Talmi (Simple Models of Complex Nuclei:
the symmetric-space-state pair force is `a + b sigma.sigma + c tau.tau + d (sigma.sigma)(tau.tau)`).
The standard result is that a general central pair force gives `C4 + S(S+1)` and `T(T+1)`
terms, so a single Casimir coupling is the exact-SU(4) limit only. The result below is that
known structure written out, not a new discovery.

## Proved
Mean-field reading, uniform pair scale g. With the pair operator
`V = w10 Pi(S=1,T=0) + w01 Pi(S=0,T=1)` (`pair_irreps`):
`32 sum V = (w10+w01)(3n^2+12n - 4C) + 2 (w10-w01)(ss - tt)` (`pairSum32`).
So `kappa = gW/32` on the Casimir and `mu = -gD/16` on `S(S+1)-T(T+1)`, with `W = w10+w01`,
`D = w10-w01`. The ratio `mu/kappa = -(w1-w0)/wbar = -0.786` is scale free. At `S = 0` the
energy is `(kappa-mu)t^2 + (8kappa-2mu)t` (`spinZero_form`); a charge-diagonal pair-class energy
needs `mu = 4 kappa` (`pairClass_forces_mu`), which `-0.786` excludes. Class `SU4PlusSpinIsospinSplit`
is stated with no instance.

## Why w10/w01 = 2.30 breaks the single-kappa reading
Single kappa is the `w10 = w01` limit. The corpus weights differ by 2.30, so the energy carries
the determined `(ss - tt)` term, and the `S = 0` linear-to-quadratic ratio is 5.36, not 8.
The fixed-shape splitting `g(w10-w01)` equals the N-14 audit gap at `g = E0`: 0.018985 MeV.

## Not derived (blockers)
- Absolute scale g: the N-14 gap is 122x short, the h^3 scale of the bare letter. Unchanged.
- Sign of D: which channel binds more is the open spin-reading question (#11199).
- The corpus contact `P^r` Wigner-ordering term is not the mean-field uniform operator; the
  structural match to `kappa = w beta/8` is not claimed as a numerical identity.
- No exchange operator exists in the production edge-class assembly.

## Compute
Not wired. No Conditional row: the class is compiled but the scale does not close.
