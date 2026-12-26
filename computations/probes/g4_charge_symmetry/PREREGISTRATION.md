# Preregistration: strong charge symmetry from the Jimbo weight-space mirror (G4, 2026-12-13)

Thread "Close mass-tower and nuclear named choices", group G4 of
`docs/audits/2026-12-13-derived-vs-conditional-audit.md` §6. Written before any Lean is written.

## Target

Two Conditional premises on the production binding rows:

- `QOU.Nuclear.MirrorPlacement.StrongChargeSymmetric T` (`T z n = T n z`), used by the mirror rule.
- `StrongChargeSymmetryK3 χnn χpp` (`χpp = χnn`), used by the tritium endpoint.

## Literature (checked first)

- Jimbo, *A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation*,
  Lett. Math. Phys. 11 (1986) 247–252: on `(ℂ²)^{⊗n}` the image of `H_n(q)` commutes with
  `U_q(sl₂)` (quantum Schur–Weyl duality).
- Classical isospin: charge symmetry `pp = nn` and charge independence are the statement that the
  strong interaction commutes with isospin (Henley–Miller, Miller–Nefkens–Šlaus, Phys. Rep. 194
  (1990) 1). The measured breaking (Okamoto–Nolen–Schiffer, about 10 % of the ³He–³H binding
  difference) is a comparison, not a proof input.
- Corpus: `QOU/Nuclear/EdgeIsospinChannelSymmetry.lean` already proves the weight-space mirror
  `weightSpaceTrace_mirror` and `mirror_ratio_eq` for an equivariant operator.

## Claims to test

- C1. For every family of isotypic block traces `t A`, `s A` depending only on the mass number,
  the readout `T z n := weightSpaceTrace (t (z+n)) (s (z+n)) (z − n)` satisfies
  `StrongChargeSymmetric`. Expected: proved, sorry-free.
- C2. For a pair-isospin readout `χ(m₂) := weightSpaceTrace t s m₂`, `χ(2) = χ(−2)`, so
  `StrongChargeSymmetryK3 (χ (−2)) (χ 2)` has an instance. Expected: proved.
- C3. What remains is NOT a proof obligation: the identification that the strong part of the
  production binding is such a readout (a term definition of the model's strong part), and the
  block form `1 ⊗ M` (cited, Jimbo 1986). If the production evaluator is not a readout (it places
  protons on a preferred sublattice, so `S z n ≠ S n z`), the derivation says the evaluator, not
  the premise, is the defect; the mirror rule is then forced on the side where the evaluator is
  taken as correct, and which side that is stays a named choice.

Negative outcome recorded if C1 or C2 fails to compile.
No measured value enters any proof.
