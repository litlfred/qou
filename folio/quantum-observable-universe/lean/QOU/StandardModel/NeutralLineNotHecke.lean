/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.RingTheory.GradedAlgebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-!
# The neutral line of `V` is not a statement about `H₃(q)`

Preregistration: `docs/audits/2026-12-14-neutral-line-in-h3q-terms.md` (claims T2 to T4).

* `degree_eq_zero_of_quadratic` (T2): in any graded ring, a homogeneous `σ` with
  `σ² = h σ + 1` and `h σ ≠ 0` has degree `0`. So the exponent sum of braid words, which N1
  uses to call a word neutral, is not a grading of the Hecke algebra.
* `label_charge_constant`, `no_label_charge_gives_exponent_sum` (T3): an additive charge on
  strand labels is constant along a permutation action on the strands, so it never equals a
  function taking the values `0` and `1`.
* `neutral_line_iff_signed_idempotent` (T4): with line charges `(a, b)` on `V` and
  `(a − b)² = 1`, a line is neutral iff the charge on `V` squares to `±` itself, i.e. is a
  signed rank-one idempotent.

Over a commutative ring (a domain for T4). No measured value enters.
-/

namespace QOU.StandardModel.NeutralLineNotHecke

/-- **T2.** In a graded ring, a homogeneous `σ` with `σ² = u + 1`, where `u` is a nonzero
element of the same degree as `σ` (in the Hecke case `u = h σ`), has degree `0`. -/
theorem degree_eq_zero_of_quadratic {ι A : Type*} [DecidableEq ι] [AddCancelCommMonoid ι]
    [Ring A] (𝒜 : ι → AddSubgroup A) [GradedRing 𝒜]
    {d : ι} {σ u : A} (hσ : σ ∈ 𝒜 d) (hu : u ∈ 𝒜 d) (hrel : σ * σ = u + 1)
    (hne : u ≠ 0) : d = 0 := by
  by_contra hd
  have hdd : d + d ≠ d := by
    intro e
    apply hd
    have : d + d = d + 0 := by rw [e, add_zero]
    exact add_left_cancel this
  have hmul : σ * σ ∈ 𝒜 (d + d) := SetLike.GradedMul.mul_mem hσ hσ
  have hone : (1 : A) ∈ 𝒜 0 := SetLike.GradedOne.one_mem
  have lhs : (DirectSum.decompose 𝒜 (σ * σ) d : A) = 0 :=
    DirectSum.decompose_of_mem_ne 𝒜 hmul hdd
  have rhs : (DirectSum.decompose 𝒜 (u + 1) d : A) = u := by
    rw [DirectSum.decompose_add, DirectSum.add_apply, AddSubgroup.coe_add,
      DirectSum.decompose_of_mem_same 𝒜 hu,
      DirectSum.decompose_of_mem_ne 𝒜 hone (Ne.symm hd), add_zero]
  rw [hrel, rhs] at lhs
  exact hne lhs

/-- **T3.** A label charge summed over the strands is unchanged by permuting the strands. -/
theorem label_charge_constant {n : ℕ} {L M : Type*} [AddCommMonoid M]
    (c : L → M) (ℓ : Fin n → L) (π : Equiv.Perm (Fin n)) :
    ∑ i, c (ℓ (π i)) = ∑ i, c (ℓ i) :=
  Equiv.sum_comp π (fun i => c (ℓ i))

/-- **T3.** No label charge equals a function on a group acting on the strands that takes the
values `0` at the identity and `1` somewhere (the exponent sum of `B₃` at `1` and `σ₀`). -/
theorem no_label_charge_gives_exponent_sum {n : ℕ} {L G : Type*} [Group G]
    (ρ : G →* Equiv.Perm (Fin n)) (E : G → ℤ) (hE1 : E 1 = 0) (s : G) (hEs : E s = 1)
    (c : L → ℤ) (ℓ : Fin n → L) :
    ¬ ∀ g, E g = ∑ i, c (ℓ (ρ g i)) := by
  intro h
  have h1 := h 1
  have hs := h s
  rw [label_charge_constant] at hs
  rw [map_one, Equiv.Perm.coe_one] at h1
  simp only [id] at h1
  omega

/-- **T4.** With `(a − b)² = 1`, a line of `V` is neutral iff the charge on `V` is a signed
idempotent: `a² = s a` and `b² = s b` for some `s` with `s² = 1`. -/
theorem neutral_line_iff_signed_idempotent {K : Type*} [CommRing K] [IsDomain K] {a b : K}
    (hab : (a - b) ^ 2 = 1) :
    a * b = 0 ↔ ∃ s : K, s * s = 1 ∧ a * a = s * a ∧ b * b = s * b := by
  constructor
  · intro h0
    rcases mul_eq_zero.mp h0 with ha | hb
    · subst ha
      exact ⟨b, by linear_combination hab, by ring, rfl⟩
    · subst hb
      exact ⟨a, by linear_combination hab, rfl, by ring⟩
  · rintro ⟨s, _, has, hbs⟩
    have ha' : a * (a - s) = 0 := by linear_combination has
    have hb' : b * (b - s) = 0 := by linear_combination hbs
    rcases mul_eq_zero.mp ha' with ha | ha
    · rw [ha, zero_mul]
    · rcases mul_eq_zero.mp hb' with hb | hb
      · rw [hb, mul_zero]
      · exfalso
        have : a - b = 0 := by linear_combination ha - hb
        rw [this] at hab
        norm_num at hab

end QOU.StandardModel.NeutralLineNotHecke
