# Pre-registration J: does each channel's own gauge vertex give the crossing rule?

Written 2026-12-03 **before** `crossing_rule_probe.py` was written or run. Owner chose "Merge,
then prove the crossing rule" after #11004. The rule to establish: the vector (magnetic)
current is dressed by one crossing, and the axial current is not (FINDINGS §16).

## Idea, from objects already in the corpus

Dress each channel's operator by the vertex of the boson that couples to it.

- **Axial (W).** The one-sided weak vertex audit (`docs/audits/2026-11-15-one-sided-weak-vertex.md`,
  Lean `QOU/QuarkState/OneSidedWeakVertex.lean`, sorry-free) shows the only non-letter flavour
  flip is the chirality grading `J = (s + s⁻¹)/[2]_q`, up to a scalar `q^{±1}`. Dressing by
  `J` is edge change C2 of test G, which moved `⟨M_V⟩` by **exactly 0** at q = 1 and at
  q^{1/2} = 21/20. So the axial channel gets no shift from its own vertex: the second half of
  the rule is a consequence of an existing result, provided the weak vertex is `J`.
- **Vector (photon).** The photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`. Its magnetic (two-crossing)
  term is the chiral vertex `V = σ₀σ₁⁻¹`. On the nucleon's three strands this is
  `V = Ř₁Ř₂⁻¹`.

Premise (labelled): "a channel's operator is dressed by its gauge boson's vertex". This is the
standard minimal-coupling picture; QOU has no theorem for it.

## Computation (exact surd at the proton pin; 60 digits; and q = 1)

Shifts `Δ = ⟨p|V M_V V⁻¹|p⟩ − ⟨p|M_V|p⟩` for the photon vertex placed:
1. on the isospin factor only (the photon couples to charge, i.e. isospin): `1 ⊗ Ř₁Ř₂⁻¹`;
2. on spin and isospin together (chiral): `Ř₁Ř₂⁻¹ ⊗ Ř₁Ř₂⁻¹`;
3. on the spin factor only: `Ř₁Ř₂⁻¹ ⊗ 1`.
4. Axial check: the shift from `J ⊗ J` per crossing is 0 (re-confirm test G's C2 at q₀).

Targets, used only to report the miss: the exact close needs `ΔG_M = 0.08805` (FINDINGS §15);
one full chiral crossing per generator gave 0.11739 (§16).

Predictions, made now:

1. Item 4 is exactly 0 at q₀.
2. All three photon placements give 0 at q = 1.
3. None of the three is within 1 % of 0.08805. (Expected negative; if one is, it is a match from
   three placements, reported as weak evidence.)
4. The photon-vertex shift is not equal to the full-crossing shift 0.11739.

No measured value enters a proof.
