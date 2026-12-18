import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic

/-!
# QOU.MassTheory.MTower.PolarisationFromVermaWeights

**The polarisation of slot levels is forced, uniform, and is the orientation bit** (2026-12-13).

Reading (a hypothesis, stated here as data): a slot level `m` is one strand of the rank-two space
`V` in a weight state `s m ∈ Fin 2` (weight `q` for state `0`, `q⁻¹` for state `1`), at framing step
`m`, so its slot weight is `stateWeight q (s m) · q^(−2m)`.

The level weights are already derived in the corpus (`prop:mtower-verma-origin`): `K_m = q^(−(2m+1))`,
the `K`-weights of `M(−ρ)`. This file proves, in any commutative group (the units of the base ring) with `q² ≠ 1`:

* `polarisation_forced`: the slot weights equal `q^(−(2m+1))` at every level **iff** every level is in
  state `1` (the lower state `q⁻¹`). So the polarisation is not chosen level by level: it is forced,
  and it is the same at every level.
* `mirror_polarisation_forced`: for the mirror tower (`q ↦ q⁻¹`: framing step `q^(2m)`, weights
  `q^(2m+1)`), every level is forced into state `0`.
* `polarisation_eq_orientation`: the two towers force opposite states, so the polarisation bit is the
  orientation bit (which tower), not an independent bit.

With `FramingLevelNotExclusive.polarised_sign_eq_zero` and the cited exclusion principle this gives
one quantum per level, the exclusion slot. What stays assumed: the reading above (slot level = strand
state times framing step). No `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.PolarisationFromVermaWeights

variable {K : Type*} [CommGroup K]

/-- Weight of a state of the rank-two strand space: `q` for state `0`, `q⁻¹` for state `1`. -/
def stateWeight (q : K) (s : Fin 2) : K := if s = 0 then q else q⁻¹

@[simp] theorem stateWeight_zero (q : K) : stateWeight q 0 = q := rfl

@[simp] theorem stateWeight_one (q : K) : stateWeight q 1 = q⁻¹ := rfl

/-- At one level, matching the derived weight forces the lower state. -/
theorem level_forced {q : K} (h2 : q ^ 2 ≠ 1) (m : ℕ) (s : Fin 2) :
    stateWeight q s * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹ ↔ s = 1 := by
  fin_cases s
  · refine ⟨fun h => ?_, fun h => absurd h (by decide)⟩
    have h0 : q * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹ := h
    have h' : q * (q ^ (2 * m))⁻¹ = q⁻¹ * (q ^ (2 * m))⁻¹ := by
      rw [h0, pow_succ, mul_inv, mul_comm]
    have hqq : q = q⁻¹ := mul_right_cancel h'
    exact absurd (by rw [sq]; nth_rewrite 2 [hqq]; exact mul_inv_cancel q) h2
  · refine ⟨fun _ => rfl, fun _ => ?_⟩
    show q⁻¹ * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹
    rw [pow_succ, mul_inv, mul_comm]

/-- **Forced and uniform**: the slot weights are the `M(−ρ)` weights at every level iff every level
is in the lower state. -/
theorem polarisation_forced {q : K} (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2) :
    (∀ m, stateWeight q (s m) * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹) ↔ ∀ m, s m = 1 :=
  forall_congr' fun m => level_forced h2 m (s m)

/-- The mirror tower (`q ↦ q⁻¹`) forces the upper state at every level. -/
theorem mirror_level_forced {q : K} (h2 : q ^ 2 ≠ 1) (m : ℕ) (s : Fin 2) :
    stateWeight q s * q ^ (2 * m) = q ^ (2 * m + 1) ↔ s = 0 := by
  fin_cases s
  · refine ⟨fun _ => rfl, fun _ => ?_⟩
    show q * q ^ (2 * m) = q ^ (2 * m + 1)
    rw [pow_succ, mul_comm]
  · refine ⟨fun h => ?_, fun h => absurd h (by decide)⟩
    have h1 : q⁻¹ * q ^ (2 * m) = q ^ (2 * m + 1) := h
    have h' : q⁻¹ * q ^ (2 * m) = q * q ^ (2 * m) := by rw [h1, pow_succ, mul_comm]
    have hqq : q⁻¹ = q := mul_right_cancel h'
    exact absurd (by rw [sq]; nth_rewrite 2 [← hqq]; exact mul_inv_cancel q) h2

/-- The mirror tower forces the upper state at every level. -/
theorem mirror_polarisation_forced {q : K} (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2) :
    (∀ m, stateWeight q (s m) * q ^ (2 * m) = q ^ (2 * m + 1)) ↔ ∀ m, s m = 0 :=
  forall_congr' fun m => mirror_level_forced h2 m (s m)

/-- **The polarisation bit is the orientation bit**: the tower and its mirror force opposite
states, at every level, and no polarisation fits both. -/
theorem polarisation_eq_orientation {q : K} (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2)
    (h : ∀ m, stateWeight q (s m) * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹) :
    ¬ ∀ m, stateWeight q (s m) * q ^ (2 * m) = q ^ (2 * m + 1) := by
  intro h'
  have a := (polarisation_forced h2 s).1 h 0
  have b := (mirror_polarisation_forced h2 s).1 h' 0
  rw [a] at b
  exact absurd b (by decide)

/-! ### The strong form: one bit, mirror-equivariant

An orientation `o : Fin 2` selects the tower (`0`: weights `q^(−(2m+1))`, `1`: the mirror,
`q^(2m+1)`). The mirror `q ↦ q⁻¹` acts on states as the swap `Fin.rev`. -/

/-- The slot weight of level `m` in state `s`, framing step oriented by `o`. -/
def slotWeight (o : Fin 2) (q : K) (s : Fin 2) (m : ℕ) : K :=
  if o = 0 then stateWeight q s * (q ^ (2 * m))⁻¹ else stateWeight q s * q ^ (2 * m)

/-- The derived level weight in orientation `o`. -/
def levelWeight (o : Fin 2) (q : K) (m : ℕ) : K :=
  if o = 0 then (q ^ (2 * m + 1))⁻¹ else q ^ (2 * m + 1)

/-- A polarisation `s` fits the tower of orientation `o`. -/
def Fits (o : Fin 2) (q : K) (s : ℕ → Fin 2) : Prop := ∀ m, slotWeight o q (s m) m = levelWeight o q m

/-- **The polarisation is a function of the orientation**: in orientation `o` the only fitting
polarisation is the constant `Fin.rev o`. -/
theorem fits_iff (o : Fin 2) {q : K} (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2) :
    Fits o q s ↔ ∀ m, s m = Fin.rev o := by
  fin_cases o
  · exact polarisation_forced h2 s
  · exact mirror_polarisation_forced h2 s

/-- Every orientation has a fitting polarisation. -/
theorem fits_rev (o : Fin 2) {q : K} (h2 : q ^ 2 ≠ 1) : Fits o q (fun _ => Fin.rev o) :=
  (fits_iff o h2 _).2 fun _ => rfl

/-- **One bit, not two**: a polarisation fits at most one orientation, and the map from the
orientation to its forced polarisation (`Fin.rev`) is a bijection of `Fin 2`. -/
theorem fits_unique_orientation {q : K} (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2) {o o' : Fin 2}
    (h : Fits o q s) (h' : Fits o' q s) : o = o' := by
  have a := (fits_iff o h2 s).1 h 0
  have b := (fits_iff o' h2 s).1 h' 0
  exact Fin.rev_injective (a.symm.trans b)

/-- The mirror acts on states as the swap. -/
theorem stateWeight_inv (q : K) (s : Fin 2) : stateWeight q⁻¹ s = stateWeight q (Fin.rev s) := by
  fin_cases s <;> simp [stateWeight]

/-- **Mirror equivariance**: the tower at `q⁻¹` in orientation `o` is the tower at `q` in the
opposite orientation, with every state swapped. -/
theorem fits_mirror (o : Fin 2) (q : K) (s : ℕ → Fin 2) :
    Fits o q⁻¹ s ↔ Fits (Fin.rev o) q (Fin.rev ∘ s) := by
  refine forall_congr' fun m => ?_
  fin_cases o <;>
    simp [slotWeight, levelWeight, stateWeight_inv, inv_pow]

end QOU.MTower.PolarisationFromVermaWeights
