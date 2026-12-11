# Is a two-dimensional cross term missing in the Coulomb channel? (2026-12-05)

Issue litlfred/qou#12125. Preregistration (pushed first, 3 primary trials): `computations/probes/coulomb_two_dim_cross_term/PREREGISTRATION.md`.
Probe `.../two_dim_cross_term_probe.py`, witness `two-dim-cross-term.witness.json` (mpmath, proton pin, no float64 arithmetic). Nothing wired. AME2020 is the comparison boundary only.

## What production assumes

One-dimensional charge channel: each nucleon is a scalar charge, `E_C = f·Z(Z−1)·α·ħc/r_rms` (`coulomb_energy_mev`, `c = q₀²`), or on the FCC site sum
`2Z·S/(A(A−1))` with a scalar Yukawa smear (PR 11819). The rank 0,1,2 structure in isospin is already exact (`a + b·T_z + c·T_z²`,
`2026-11-27-coulomb-isospin-channel.md`).

## Where the two-dimensional representations are

1. **Strand block.** Charge vector `(2/3, 2/3, −1/3) = (1/3)(1,1,1) + v`, `v = (1/3, 1/3, −2/3)` in the standard 2-dim irrep (the (2,1) block of S₃). Production keeps only the trivial piece. The pair energy splits into trivial·trivial + trivial·v + v·v.
   Exact fact (no probe needed): over the odd-strand choice `E[v] = 0` and `E[v_a v_b] = (1/3)δ_ab − 1/9` is a projector onto the 2-dim block, so with independent orientations the cross terms vanish and the pair energy is the scalar three-point smear. A cross term needs **locked** orientation on both nucleons.
2. **Spin-isospin 4-dim nucleon rep (Fock exchange).** Direct minus exchange. For orthogonal site-localised orbitals the exchange integral is zero except the self term, and `Z(Z−1)` already removes the self term. Exchange is a new contribution only if orbitals overlap.
3. **Isospin tensor ranks off-diagonal in T** (second-order isospin mixing). Not computed (needs dynamics). This is the one place a genuinely off-diagonal cross term lives; it enters as a 2nd-order energy, not a first-order one.

## Results (mirror displacement error against AME2020, d = 3/2 λ̄_π, point charges)

| pair | point sites | strand triangle s=λ̄/2, S₃-averaged (arm I) | locked odd strand (arm L) | sensitivity s=λ̄, L | production (c=q₀²) | Dirac exchange alone / split |
|---|---|---|---|---|---|---|
| ³H/³He | −11.1 % | −11.6 % | −9.04 % | −4.56 % | +0.76 % | −52.3 % |
| ⁷Li/⁷Be | +8.73 % | +9.01 % | +8.23 % | +7.26 % | +3.7 % | −24.4 % |
| ¹¹B/¹¹C | −1.97 % | −1.78 % | −1.98 % | −1.99 % | −11.8 % | −14.5 % |
| ¹⁵N/¹⁵O | +1.70 % | +1.71 % | +1.48 % | +0.88 % | −13.0 % | −11.3 % |
| ³⁹K/³⁹Ca | +1.79 % | +1.80 % | +1.84 % | +1.96 % | −23.9 % | −5.5 % |

Preregistered expectations E1, E2, E3 all hold (witness `checks`).

## Reading

1. **The strand 2-dim cross term is real but small.** At the preregistered strand side `λ̄_π/2` the locked cross term moves ³H/³He by +2.1 points (−11.1 → −9.0 %) and every other pair by under 0.6 points. It has the right sign for ³H but is a `(s/d)²` quadrupole effect and cannot close the ³H outlier. Scope (a) negative for this geometry. The `s = λ̄_π` row is a sensitivity diagnostic only (6.5 points at A=3); the strand side is not derived, so reading it as a fit would be selection.
2. **Exchange is the wrong object to add.** The Dirac exchange of the production ball is 0.76–2.0 times the self term that `Z(Z−1)` already removes, and shifts the displacement by −5 to −52 %, away from the data for every pair where production is already low. On localised sites it is zero. The Fock "cross term" is therefore already inside the site-sum model's `Z(Z−1)`; adding Slater exchange on top double counts. The truth for overlapping shell orbitals lies between, and that needs the orbital overlap, which the model does not have.
3. **Where the missing physics probably is.** Not in a first-order scalar-versus-doublet difference. Candidates left: second-order isospin mixing (item 3 above), the strand side `s`, and the ³H geometry (zero-point spread was already negative, `2026-12-05-a3-zero-point-spread-cannot-raise-coulomb.md`).

## Deviations from the preregistration

The Lean statement (S₃ average kills trivial·v) was not written: no Lean toolchain in this container, and unverified Lean is worse than none. It is one `decide`-level fact over ℤ with charges scaled by 3.

## Where else the same term would enter

* Isospin split scale `g` and ΔB(³H): the strand piece scales as `(s/d)²`, same size, same sign class; no new magnitude.
* Q_β: the nucleon-level Coulomb enters only through `E_C(Z)−E_C(Z+1)`; the 2-dim piece shifts it by the same fraction as ΔE_C (≤ 2 % at A=3, ≤ 0.6 % otherwise).
