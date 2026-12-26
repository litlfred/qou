# Why should the undressed muon weigh m_e·Vol(4₁)? Candidates (2026-12-26)

Owner card, 2026-12-26: "Open it, then attack the volume". Follows `2026-12-26-muon-premise-from-resolution.md`, which derives the factor
1/ħ² and leaves the undressed mass m(R) = m_e·Vol(4₁) open. Notation: p = q⁻¹, ħ = 1 − p, V = Vol(4₁).

## Candidates, written before any proof

- **V1. Additivity.** Mass is additive when tetrahedra are glued. Question: does that fix the coefficient of V?
- **V2. Residue.** The logarithm of the quantum dilogarithm of 4₁ has a simple pole at q = 1. The undressed mass is its residue. Question:
  is the residue V with coefficient exactly 1, and does it depend on the choice of ħ?
- **V3. Mass difference.** The connector of the muon and the electron carries the *difference* m_μ − m_e, since it is trivial when the two
  agree. Question: is that compatible with the law as stated?

To decide by proof only. No candidate is chosen by comparing it with a measured value.

## Answer

**The coefficient 1 now has a reason, but the volume itself is still a premise.** Read as a residue at q = 1, the undressed mass is
exactly 1·V, with no constant left to choose. Why the undressed mass should be that residue is not derived.

### V1: additivity cannot fix the coefficient

If μ solves the law for a volume readout ι, then c·μ solves it for c·ι, for every c. All the assumptions used so far (additive, compatible
with the letter shift, zero on five-term relations) hold for both. So no argument from gluing alone will give the 1. Lean:
`relation_scales`.

### V2: the residue gives coefficient 1

Each tetrahedron of 4₁ carries one quantum dilogarithm, and −log(x; p)_∞ = Σ xⁿ/(n(1 − pⁿ)) (corpus, 2026-11-29). Multiply by ħ = 1 − p to
remove the pole, and set p = 1. The n-th coefficient becomes 1/n², that of the classical dilogarithm. Lean: `pole_removed`, `residue_coeff`.
Three consequences:

1. **The constant is fixed.** With base pᵏ in place of p, the residue is V/k. It is V exactly when one vacuum letter and one step of the
   dilogarithm carry the same weight p. The law has one parameter q for both, so k = 1.
2. **The chart does not matter.** 1 − q⁻¹, q − 1 and log q give the same residue (`residue_chart_free`).
3. **The higher terms drop out by definition.** A residue is one number. The 4₁ expansion beyond the leading term does not enter it.

Lean proves this coefficient by coefficient. That the sum at x = ζ₆ tends to the classical value is analysis, and is cited.

The law then reads: *take the residue at q = 1 of the connector's quantum dilogarithm, and dress it freely by the two-letter vacuum ring at
the physical q.* This explains why the volume is taken at q = 1 and the pole at q₀, which was called "mixing" on 2026-12-15: they belong to
two different steps. It also agrees with the rigidity result, since a scalar readout that respects five-term relations is constant in q.

### V3: the difference reading contradicts the law

If the connector carried m_μ − m_e with the same pole and volume, both readings together would force ħ²·m_e = 0 (`difference_ne_ratio`).
So at most one of them can hold. This matters, because the difference is the more natural reading: the connector of the electron with itself
has volume 0, and an additive mass gives it 0. The law as stated instead gives the electron mass 0 when applied to the electron. The ratio
reading has to treat the electron as the unit, not as a value of the law.

## What is still assumed

| Part | Status |
|---|---|
| factor 1/ħ² | derived (PR 19809) for a freely dressed state |
| coefficient of V equal to 1 | derived, if the undressed mass is the residue and one q weighs both |
| undressed mass = residue of the connector's quantum dilogarithm | **open** |
| ratio reading, with the electron as unit | **open**; the difference reading is excluded once the law is accepted |
| the muon is the freely dressed state | **open** |

**On the gap.** Nothing here gives a correction. The coefficient is exactly 1, so a rescaling of the volume is not available as a way out. This agrees with the proton-side thread: at the fine-structure pin (conditional on Form C) the proton law needs the
bare Vol(4₁), and no function of q in its place closes the muon gap (PR 19813).

## Literature

- Faddeev and Kashaev, *Quantum dilogarithm* (1994): the classical dilogarithm as the leading term.
- Calegari, Garoufalidis and Zagier, arXiv:1712.04887: Bloch groups and Nahm sums, where the leading term is the class.
- Volume conjecture for 4₁: the growth rate of the Kashaev invariant is Vol(4₁)/2π. It concerns roots of unity, not real q.
- Not found: a source that takes such a residue as a mass.
