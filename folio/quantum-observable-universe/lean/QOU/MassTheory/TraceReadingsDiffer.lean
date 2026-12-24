/-
# The two candidate readings of `ρ(proton)` are distinct — a refutation

`prop:hoefsmit-scattering-pipeline` Stage 4 gives the mass as
`𝔪(K) = m_e · Geom(K) · ‖J_K(q)‖` — the trace **of** `K` against the volume **of**
`K`, one `K` throughout. Production instead pairs `Vol(𝓑₃)` with a trace loaded
from `chi-proton-h3-at-q0-50dps.witness.json`. Two readings of that:

* **(A)** the atom `H₃` element **is** `𝓑₃`'s algebraic side, so there is one `K`
  after all and `‖J_{𝓑₃}(q)‖` is what production loads;
* **(B)** the algebraic side deliberately carries the full quark-structured
  element while `Geom` carries the geometry of its carrier link — two objects,
  on opposite sides of the fibre functor.

(B) is a statement of design intent and is not a proposition. **(A) is a
mathematical claim, and this file refutes it**, which settles the pair by
elimination.

## What is proved here, and what is not

**Proved (sorry-free):** the two rational functions are distinct — indeed already
at `q = 1`, where `tr_M(𝓑₃) = 1` while the proton-atom reading is `1/2`, both
denominators being nonzero there. Over any characteristic-zero field, so the
separation is not an artefact of ℚ. Also the general fact that an invariant
separates: if `τ` is constant on `R`-related pairs then `τ a ≠ τ b` forbids
`R a b`.

**NOT proved here, and not claimed.** These coefficients are *not* re-derived
from the Hecke algebra inside Lean — they come from the corpus's own producers
(`markov_peel.tr_M_atomic`, `markov_trace_canonical.tr_M_element`, both
convention D) via `atom_vs_atlas_markov_trace_probe.py`. What Lean adds is an
**independent, kernel-checked exact evaluation** of the separating inequality —
a cross-check on that sympy computation, not a replacement for it — together
with the logical step from "traces differ" to "not related by any
trace-invariant relation".

That the Markov trace **is** such an invariant is standard (Jones) and is
carried here as an explicit hypothesis, never asserted as proved.

`-- Ref: [jones1987] https://doi.org/10.2307/1971403`

## Consequence for reading (A)

Under (A) the atom element and `β_Bor` would name the same `K`, hence be Markov
equivalent, hence share every Markov invariant — including `tr_M`. They do not.
So (A) is false and (B) is what the pipeline is doing. That is a **derivation of
a negative**, not a licence to call (B) proved: (B)'s content is that the
pairing is *intended*, which no theorem can supply.
-/
import Mathlib.Algebra.Group.Invertible.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace QOU.MassTheory

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- Markov trace of the Borromean braid `(σ₁σ₂⁻¹)³` in `H₃(q)`, convention D
(`z = q³/(q²+1)`), over `[CommRing K]`, given `q : Kˣ` and `u : Kˣ` witnessing `q² + 1`
(since `q⁸ + 2q⁶ + q⁴ = q⁴ (q² + 1)²`). -/
def trMBorromean (q u : Kˣ) : K :=
  (-(q : K) ^ 12 + 3 * (q : K) ^ 10 - 2 * (q : K) ^ 8 + 4 * (q : K) ^ 6
    - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((↑q⁻¹ : K) ^ 4 * (↑u⁻¹ : K) ^ 2)

/-- Markov trace of the canonical proton **atom element** over `[CommRing K]`, given `q : Kˣ`
and `u : Kˣ` witnessing `q² + 1` (since `4q¹³ + 8q¹¹ + 4q⁹ = 4 q⁹ (q² + 1)²`). -/
def trMProtonAtom (q u : Kˣ) : K :=
  ((q : K) ^ 22 + (q : K) ^ 20 + 2 * (q : K) ^ 18 + 2 * (q : K) ^ 16 + 3 * (q : K) ^ 14
    + 2 * (q : K) ^ 12 + (q : K) ^ 10 - (q : K) ^ 8 - (q : K) ^ 4 - (q : K) ^ 2 - 1)
    * (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) ^ 9 * (↑u⁻¹ : K) ^ 2)

/-- At the classical limit `q = 1` (`u = 2`, invertible via `[Invertible (2 : K)]`) the Borromean
reading is `1`. -/
theorem trMBorromean_one :
    trMBorromean (1 : Kˣ) (unitOfInvertible (2 : K)) = 1 := by
  unfold trMBorromean
  have h1 : (↑((1 : Kˣ)⁻¹) : K) = 1 := rfl
  have h2 : (↑((unitOfInvertible (2 : K))⁻¹) : K) = ⅟(2 : K) := rfl
  rw [Units.val_one, h1, h2]
  linear_combination (2 * ⅟(2 : K) + 1) * mul_invOf_self (2 : K)

/-- At the classical limit `q = 1` the atom-element reading is `1/2` (`⅟(2 : K)`). -/
theorem trMProtonAtom_one :
    trMProtonAtom (1 : Kˣ) (unitOfInvertible (2 : K)) = ⅟(2 : K) := by
  unfold trMProtonAtom
  have h1 : (↑((1 : Kˣ)⁻¹) : K) = 1 := rfl
  have h2 : (↑((unitOfInvertible (2 : K))⁻¹) : K) = ⅟(2 : K) := rfl
  rw [Units.val_one, h1, h2]
  linear_combination
    (4 * ⅟(2 : K) ^ 3 + 2 * ⅟(2 : K) ^ 2 + ⅟(2 : K)) * mul_invOf_self (2 : K)

/-- **The refutation.** Over any nontrivial commutative ring with `2` invertible, the two readings
already differ at `q = 1` (`1 ≠ ⅟2`). -/
theorem trM_readings_differ_at_one [Nontrivial K] :
    trMBorromean (1 : Kˣ) (unitOfInvertible (2 : K)) ≠
      trMProtonAtom (1 : Kˣ) (unitOfInvertible (2 : K)) := by
  rw [trMBorromean_one, trMProtonAtom_one]
  intro h
  have h1 : (1 : K) = 0 := by
    linear_combination 2 * h + mul_invOf_self (2 : K)
  exact one_ne_zero h1

/-- Hence the two readings are distinct as functions of `(q, u)`. -/
theorem trM_readings_differ [Nontrivial K] :
    (trMBorromean : Kˣ → Kˣ → K) ≠ (trMProtonAtom : Kˣ → Kˣ → K) := by
  intro h
  exact trM_readings_differ_at_one
    (congrFun (congrFun h (1 : Kˣ)) (unitOfInvertible (2 : K)))

/-- **An invariant separates.** -/
theorem not_rel_of_invariant_ne {α β : Type*} {τ : α → β} {R : α → α → Prop}
    (hinv : ∀ x y, R x y → τ x = τ y) {a b : α} (h : τ a ≠ τ b) : ¬ R a b :=
  fun hr => h (hinv a b hr)

/-- **Reading (A) is refuted, conditional on the invariance hypothesis.** -/
theorem readings_not_related_of_invariance [Nontrivial K]
    {α : Type*} {τ : α → K} {R : α → α → Prop}
    (hinv : ∀ x y, R x y → τ x = τ y)
    {atom borromean : α}
    (hatom : τ atom = trMProtonAtom (1 : Kˣ) (unitOfInvertible (2 : K)))
    (hbor : τ borromean = trMBorromean (1 : Kˣ) (unitOfInvertible (2 : K))) :
    ¬ R atom borromean := by
  refine not_rel_of_invariant_ne hinv ?_
  rw [hatom, hbor]
  exact fun h => trM_readings_differ_at_one h.symm

end QOU.MassTheory
