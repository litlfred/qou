# Findings: exact five-strand photon stopping depth over Q(q)

Preregistration: `PREREGISTRATION.md`, committed first (d1ca24d49c). Producer:
`photon_stopping_depth_exact.py` (run with `python3 -I photon_stopping_depth_exact.py 5`, about
2 s). Witnesses: `photon-stopping-depth-exact-n5.witness.json`, and `-n4` as a control.

## Result: L(5) = 6 over Q(q). P1, P2 and P3 all pass.

| k | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| dim F_k over Q(q), lower bound (exact integer rank) | 1 | 8 | 29 | 64 | 98 | 116 | 120 |

- **P1 (F_6 = H_5).** 120 words of length ≤ 6 have a nonzero exact integer determinant at an
  integer q. A maximal minor is therefore a nonzero Laurent polynomial, so the words are
  independent over Q(q).
- **P2 (dim F_5 = 116).** Four functionals annihilate F_5. They are found with a degree-0 ansatz
  and checked exactly against **all 19,608** words of length ≤ 5 in Z[q], with 0 failures. Their
  rank over Q(q) is 4, so dim F_5 ≤ 116, which meets the lower bound.
- **P3.** The generic dimensions agree with the modular runs at every k.

## The obstruction is a coordinate one

The annihilators do not depend on q. They are the T_w-coefficients of four permutations, in
one-line notation:

| w | ℓ(w) |
|---|---|
| 53412 | 8 |
| 53421 | 9 |
| 54312 | 9 |
| 54321 (= w₀) | 10 |

Every element of F_5 has zero T_w-coefficient on these four, identically in q. For n = 4, the
control gives the same pattern with two permutations, 4231 (ℓ = 5) and 4321 = w₀ (ℓ = 6), and
L(4) = 4.

This is the kind of sharper lower bound that the conjecture `conj:photon-stopping-depth` asks
for: a set of basis directions that photons cannot reach in fewer than ⌊n²/4⌋ steps. It is
recorded here as an observation for n = 4 and 5 only. A general pattern is not claimed.

## Upper bound for every n (Lean)

`QOU.PhotonStoppingDepth.photonSpace_pow_eq_top` proves F_1^{⌊n²/4⌋} = H_n(q) for every n, over
any commutative ring, on presentation C (`QOU.SchurWeyl.Hecke`). So L(5) ≤ 6 also follows from
Lean. The exact computation above supplies the matching L(5) ≥ 6.
