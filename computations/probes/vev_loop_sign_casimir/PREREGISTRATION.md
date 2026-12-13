# Preregistration: vev loop sign from the full-twist Casimir (bean qou-wk5c)

Written 2026-12-13, before the probe was run.

## Question

The EM fixed point carries a loop term `+alpha*H`. The electroweak vev fixed point
carries `-alpha_v*H`. Is that sign the sign of the h-linear coefficient of the
full-twist scalar on some channel fixed by the corpus, with no reference to data?

The full twist acts on a channel by `q^(2k)`, where `k` is the Casimir exponent
(content sum for Hecke channels, `e1*e2` for a U(1) pair). Its departure from
classical is `q^(2k) - 1 = 2k*h + O(h^2)` (with `h = q - 1/q`, leading order
`q^(2k)-1 ~ k*h`). So the sign of the departure is the sign of `k`.
Lean already proves the scalar on the symmetric and antisymmetric channels
(`QOU.StandardModel.FullTwistScalar.full_twist_sym` / `full_twist_antisym`).

## Candidate rules, fixed before computing

- **C1 (vertex pair channel).** Loop sign = sign of `k` on the channel of the
  two lines that close the loop.
  - Vev: the SU(2) singlet of two doublets lies in `Lambda^2 V` (axiom 5),
    content sum -1, so `k < 0`, predicting `-`.
  - EM: the corpus one-loop term is a fermion loop (`em-coupling-form-b-additive`),
    a particle and an antiparticle, charges `e` and `-e`, so `k = -e^2 < 0`,
    predicting `-`.
- **C2 (adjoint Casimir).** Loop sign = `-sign(C_A)`, with `C_A` the adjoint
  Casimir, i.e. the self-interaction part only. SU(2): `C_A = 2`, predicting `-`.
  U(1): `C_A = 0`, predicting no sign.
- **C3 (beta coefficient).** Loop sign = sign of `-b0` with Standard Model matter.
  This imports the matter content (`n_f`, `n_H`), so it is recorded but does not
  count as a Casimir derivation.

## Pass criterion

A rule counts as a derivation only if it predicts BOTH observed signs (EM `+`,
vev `-`) using only corpus-fixed channels. C3 is excluded from passing because it
uses matter content. If none passes, the result is a scope (a) negative: the
Casimir route alone does not fix the sign.
