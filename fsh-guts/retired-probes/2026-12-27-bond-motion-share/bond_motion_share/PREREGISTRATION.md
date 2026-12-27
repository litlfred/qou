# How like and unlike bonds share the motion energy: preregistration (2026-12-24)

Bean `qou-o16c`; issue #18350. Diagnostic only: nothing wired, no parameter chosen, no measured nuclear energy used. Premise: the owner's ruling
of 2026-12-24 that the bond energies are net. Follows `docs/audits/2026-12-24-net-bonds-symmetry-term.md`.

## Bookkeeping

A bond of net energy `w` holds an attraction `w + m`, with `m` its motion energy. If `m` grows like `w^s` around the average, the coefficient of
`(N − Z)²/A` in uniform matter is

    C(s) = a_kin + c + s · (c/w̄) · (3/5) ε_F = 17.84 + 8.42 s  MeV,

with `a_kin = ε_F/3`, `c` = 6.163 (bonds), `w̄` = 15.379 (all bonds of the bulk), `ε_F` = 35.023 MeV. `s = 0` is an equal share and `s = 1` a share in
proportion to strength. Production's 23.35 MeV corresponds to `s` = 0.654.

## The model's bond

The model gives both bonds one length `d` and one radial law, `V(r) = −V₀ e^{−2r/λ̄_π}` (premise B1 of
`2026-12-05-bond-stiffness-at-d.md`). They differ only in strength. For an isolated pair in its lowest state in this law, the Schrödinger equation is
solved by Bessel functions: with `ν² = m_N w λ̄_π²/ħ²`, the strength is fixed by the first zero `j_ν`, and

    motion/binding = (j_ν/(ν j_ν′) − 1),   j_ν′ = dj_ν/dν,   s = d ln(motion) / d ln(w).

`s` depends on `ν` alone. On paper `s → 1/2` for a weak bond and `s → 2/3` for a strong one.

## Run

`s` at the model's own net pair energies: like, average unlike, and the unlike pair of isospin 0, `(4 w_pn − w_like)/3`. Then `C(s)`. As a check of
the premise, the motion of six such pairs per nucleon against `3ε_F/5` = 21.0 MeV. Also `s` for `ν` from 0.05 to 20, for the trend.

## Predictions

- **G1** `1/2 < s < 2/3` at the model's values, so `22.0 < C < 23.5` MeV.
- **G2** `C` at the model's values is below production's 23.35 MeV.
- **G3** The absolute size does not match: six isolated pairs move more than 21.0 MeV per nucleon. If so, `s` is only borrowed from the isolated pair,
  and `C(s)` is not a derivation.

Not blind: the target `s` = 0.654 and the two limits were known when this was written. The values of `s` at the model's `ν` were not computed.
