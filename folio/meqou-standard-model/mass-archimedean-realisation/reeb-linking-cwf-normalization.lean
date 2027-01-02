import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Sqrt
import Mathlib.NumberTheory.Real.Irrational
/-!
# QOU.MassTheory.ReebLinkingCWF

The normalised amplitude
([reeb-linking-cwf-normalization.md](reeb-linking-cwf-normalization.md)):
a function `ℓ` with `ℓ(z)² · (1 + z²) = z²` for every `z`, that is,
the second component of the unit vector in the direction `(1, z)`,
written without a square root.

`linking_normalization` is the statement of the page: a solution over the reals, none over the
rationals, and the criticality equation as a consequence. That the physical pn-bond amplitude is
this `ℓ` is a reading (`rem:reeb-linking-amplitude-reading`) and not formalised.

**Primary conjecture** (§3b-tax): no other conjecture class appears as a
hypothesis, the class field carries the conjecture's *content* (a
parameter-quantified equation in the shape of the claim, not `True`), and
**no instance is provided** — the open state is honest. Per the
Anti-Laundering rule this class is not a proof and does not authorize
production wiring; the MeV unit anchor of the ²H linear law remains open.

The downstream theorem `amplitude_bond_criticality` is fully verified
modulo the class: the amplitude at the Markov bond factor `z = 1/[2]_v`
satisfies the deformed-criticality equation
`g² · (1 + [2]_v²) = 1` of
`QOU.MassTheory.ReebPnMagnitude.ss_det_zero_at_criticality`.

**Base ring (AGENTS.md §7c)**: generic `[CommRing K]`, not a field.  The
class field is the *polynomial* identity `ℓ(z)²·(1+z²) = z²` — square-root
free by construction, so it needs no division at all.  The only inverse in
the file is the bond factor `z = t⁻¹`, and `t = [2]_v` is carried as a
**unit** `t : Kˣ`; over a field that is exactly the old side condition
`t ≠ 0` (recover it with `Units.mk0`), so the conditional theorem is
strictly more general than before, not weaker.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU
namespace MassTheory

/-- **Normalised amplitude.**  A linking-amplitude
assignment on bond factors whose square is the unit-normalized transverse
component: `ℓ(z)²·(1+z²) = z²` for every bond factor `z`.  Whether one
exists depends on the base ring only. -/
class ReebLinkingCWF (K : Type*) [CommRing K] where
  /-- The linking amplitude as a function of the bond factor. -/
  amplitude : K → K
  /-- Unit-tangent (CWF) normalization, square-root free. -/
  amplitude_normalized : ∀ z : K, amplitude z ^ 2 * (1 + z ^ 2) = z ^ 2

/-- **Conditional on `ReebLinkingCWF`** — at the Markov bond factor
`z = t⁻¹` (with `t = [2]_v` a unit) the amplitude satisfies the
deformed-criticality equation `g²·(1 + t²) = 1`: the conjectural CWF
amplitude lands exactly on the marginal-stability point of
`ReebPnMagnitude.ss_det_zero_at_criticality`.

§7c: `t : Kˣ`, so `t⁻¹` is the ring element `↑t⁻¹` and the old hypothesis
`t ≠ 0` is carried by the unit itself. -/
theorem amplitude_bond_criticality {K : Type*} [CommRing K] [ReebLinkingCWF K]
    (t : Kˣ) :
    ReebLinkingCWF.amplitude (↑t⁻¹ : K) ^ 2 * (1 + (t : K) ^ 2) = 1 := by
  have h := ReebLinkingCWF.amplitude_normalized (K := K) (↑t⁻¹ : K)
  have hinv : (t : K) ^ 2 * (↑t⁻¹ : K) ^ 2 = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  linear_combination (t : K) ^ 2 * h
    - (ReebLinkingCWF.amplitude (↑t⁻¹ : K) ^ 2 - 1) * hinv

/-! ### Audit witnesses (conjecture audit M2, 2026-11-28)

The class field is a pure normalisation equation, so whether the class is
inhabited depends only on the base ring, not on any physics:

* over `ℝ` it is inhabited by `ℓ(z) = z / √(1 + z²)`
  (`reebLinkingCWF_real`), so the class alone carries no physical content;
* over `ℚ` it is empty, because at `z = 1` it would need `ℓ(1)² = 1/2`,
  that is a rational square root of 2 (`not_nonempty_reebLinkingCWF_rat`).

These are stated as `theorem`s, not instances, so nothing downstream picks
them up silently. -/

/-- Over the reals the CWF normalisation is met by `ℓ(z) = z / √(1+z²)`. -/
theorem reebLinkingCWF_real : Nonempty (ReebLinkingCWF ℝ) := by
  refine ⟨⟨fun z => z / Real.sqrt (1 + z ^ 2), fun z => ?_⟩⟩
  have hpos : 0 < 1 + z ^ 2 := by positivity
  have hs : Real.sqrt (1 + z ^ 2) ^ 2 = 1 + z ^ 2 := Real.sq_sqrt hpos.le
  rw [div_pow, hs]
  field_simp

/-- Over the rationals the CWF normalisation has no solution: at `z = 1`
it would force `(2ℓ(1))² = 2` with `2ℓ(1) ∈ ℚ`, contradicting the
irrationality of `√2`. -/
theorem not_nonempty_reebLinkingCWF_rat : ¬ Nonempty (ReebLinkingCWF ℚ) := by
  rintro ⟨inst⟩
  have h := inst.amplitude_normalized 1
  set a := inst.amplitude 1
  have hb : (2 * a) ^ 2 = 2 := by linear_combination 2 * h
  have hbR : ((2 * a : ℚ) : ℝ) ^ 2 = 2 := by exact_mod_cast hb
  have habs : Real.sqrt 2 = |((2 * a : ℚ) : ℝ)| := by
    rw [← hbR, Real.sqrt_sq_eq_abs]
  apply irrational_sqrt_two.ne_rat |2 * a|
  rw [habs]; push_cast; rfl

/-- **The normalisation is solvable over `ℝ`, not over `ℚ`, and forces criticality.** Over `ℝ` the
amplitude `z / √(1 + z²)` solves `ℓ(z)² (1 + z²) = z²`; over `ℚ` no function does; and over every
commutative ring a solution `ℓ` satisfies `ℓ(t⁻¹)² (1 + t²) = 1` for every unit `t`. -/
theorem linking_normalization :
    (∀ z : ℝ, (z / Real.sqrt (1 + z ^ 2)) ^ 2 * (1 + z ^ 2) = z ^ 2) ∧
    (¬ ∃ ℓ : ℚ → ℚ, ∀ z, ℓ z ^ 2 * (1 + z ^ 2) = z ^ 2) ∧
    ∀ (K : Type*) [CommRing K] (ℓ : K → K), (∀ z, ℓ z ^ 2 * (1 + z ^ 2) = z ^ 2) →
      ∀ t : Kˣ, ℓ (↑t⁻¹ : K) ^ 2 * (1 + (t : K) ^ 2) = 1 := by
  refine ⟨fun z => ?_, fun ⟨ℓ, h⟩ => not_nonempty_reebLinkingCWF_rat ⟨⟨ℓ, h⟩⟩,
    fun K _ ℓ h t => @amplitude_bond_criticality K _ ⟨ℓ, h⟩ t⟩
  have hpos : 0 < 1 + z ^ 2 := by positivity
  rw [div_pow, Real.sq_sqrt hpos.le]
  field_simp

end MassTheory
end QOU
