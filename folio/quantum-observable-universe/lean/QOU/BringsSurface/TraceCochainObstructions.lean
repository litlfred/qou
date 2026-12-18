import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Obstructions to the essay's "trace observables are triangulation cochains"

Review of an external essay, owner request 2026-11-25
(`docs/coordination/owner-rulings.md`; audit
`docs/audits/2026-11-25-holography-qns-essay-review.md`). Each result below
settles the premise of one verdict there. All are stated over a generic ring
or ordered field (§7c). The archimedean statement that a real `q > 1` is not a
root of unity lives in `QOU.BringsSurface.RealQNotRootOfUnity`.

1. `hecke_inverse_eq` / `trace_inverse_eq`: from `σ² = hσ + 1` and
   `σ·s = 1`, the inverse is `σ − h`, so any linear trace has
   `tr σ⁻¹ = tr σ − h·tr 1`. Derived, not assumed.
2. `trace_add_inverse_conventionD_pos`: with `tr 1 = 1`, `tr σ = z_D =
   q³/(q²+1)` (convention D) and `h = q − q⁻¹`, `tr σ + tr σ⁻¹ =
   (q⁴+1)/(q(q²+1)) > 0` for every `q > 0`. A 1-cochain must change sign when
   its edge is reversed; a trace of the edge word does not. So
   `e ↦ tr(ψ·w_e)` with `w_ē = w_e⁻¹` is not a cochain.
3. `sum_coboundary_eq_zero` / `const_eq_zero_of_coboundary`: on a closed
   oriented surface (each column of the face–edge incidence sums to zero),
   the total of `dα` over faces vanishes, so a constant face value `c` is a
   coboundary only if `card F • c = 0`. Over a field of characteristic 0 and
   a nonempty face set, `c = 0`.
4. `perm3_not_commutative`: `S₃` is nonabelian, so `Vec_{S₃}` has
   `δ_g ⊗ δ_h ≇ δ_h ⊗ δ_g` for some `g, h` and carries no braiding, while
   Turaev–Viro is defined for it. Flip (Pachner 2–2) invariance therefore
   does not use, and is not, a braid relation.
-/

namespace QOU.BringsSurface.TraceCochainObstructions

open scoped BigOperators

section Hecke

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- In an algebra where `σ` satisfies the Hecke quadratic `σ² = h σ + 1` and
has a right inverse `s`, that inverse is `σ − h`. -/
theorem hecke_inverse_eq (σ s : A) (h : R)
    (hquad : σ * σ = h • σ + 1) (hinv : σ * s = 1) :
    s = σ - algebraMap R A h := by
  have h1 : (σ * σ - h • σ) * s = σ - algebraMap R A h := by
    rw [sub_mul, mul_assoc, hinv, mul_one, smul_mul_assoc, hinv, Algebra.smul_def, mul_one]
  have h2 : σ * σ - h • σ = 1 := by rw [hquad, add_sub_cancel_left]
  rw [h2, one_mul] at h1
  exact h1

/-- Consequently any `R`-linear trace satisfies `tr s = tr σ − h · tr 1`. -/
theorem trace_inverse_eq (tr : A →ₗ[R] R) (σ s : A) (h : R)
    (hquad : σ * σ = h • σ + 1) (hinv : σ * s = 1) :
    tr s = tr σ - h * tr 1 := by
  rw [hecke_inverse_eq σ s h hquad hinv, map_sub, Algebra.algebraMap_eq_smul_one,
    map_smul, smul_eq_mul]

end Hecke

section ConventionD

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Closed form of `2 z_D − h` with `z_D = q³ · u⁻¹` (`u = q² + 1`) and `h = q − q⁻¹`. -/
theorem twice_zD_sub_h (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    2 * ((q : K) ^ 3 * (↑u⁻¹ : K)) - ((q : K) - (↑q⁻¹ : K)) =
      ((q : K) ^ 4 + 1) * (↑q⁻¹ : K) * (↑u⁻¹ : K) := by
  calc 2 * ((q : K) ^ 3 * (↑u⁻¹ : K)) - ((q : K) - (↑q⁻¹ : K))
      = 2 * ((q : K) ^ 3 * ((q : K) * (↑q⁻¹ : K)) * (↑u⁻¹ : K)) -
          ((q : K) * ((q : K) * (↑q⁻¹ : K)) - (↑q⁻¹ : K)) * ((u : K) * (↑u⁻¹ : K)) := by
        rw [q.mul_inv, u.mul_inv]
        ring
    _ = ((q : K) ^ 4 + 1) * (↑q⁻¹ : K) * (↑u⁻¹ : K) := by
        rw [hu]
        ring

/-- **Edge reversal is not a sign flip for the trace.** For a linear trace with
`tr 1 = 1`, `tr σ = z_D` and the Hecke relation at `h = q − q⁻¹`, the sum
`tr σ + tr σ⁻¹` is strictly positive for every `q > 0`, so it is never `0`. -/
theorem trace_add_inverse_conventionD_pos {A : Type*} [Ring A] [Algebra K A]
    (tr : A →ₗ[K] K) (σ s : A) (q u : Kˣ)
    (hq : (0 : K) < (q : K)) (hu : (u : K) = (q : K) ^ 2 + 1)
    (hquad : σ * σ = ((q : K) - (↑q⁻¹ : K)) • σ + 1) (hinv : σ * s = 1)
    (hone : tr 1 = 1) (hz : tr σ = (q : K) ^ 3 * (↑u⁻¹ : K)) :
    0 < tr σ + tr s := by
  rw [trace_inverse_eq tr σ s ((q : K) - (↑q⁻¹ : K)) hquad hinv, hone, mul_one, hz]
  have hsum :
      (q : K) ^ 3 * (↑u⁻¹ : K) + ((q : K) ^ 3 * (↑u⁻¹ : K) - ((q : K) - (↑q⁻¹ : K))) =
        ((q : K) ^ 4 + 1) * (↑q⁻¹ : K) * (↑u⁻¹ : K) := by
    rw [← twice_zD_sub_h q u hu]
    ring
  rw [hsum]
  have hqinv_pos : (0 : K) < (↑q⁻¹ : K) := by
    by_contra hle
    push_neg at hle
    have hnp : (q : K) * (↑q⁻¹ : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hle
    rw [q.mul_inv] at hnp
    exact not_lt_of_ge hnp zero_lt_one
  have hu_pos : (0 : K) < (u : K) := by rw [hu]; positivity
  have huinv_pos : (0 : K) < (↑u⁻¹ : K) := by
    by_contra hle
    push_neg at hle
    have hnp : (u : K) * (↑u⁻¹ : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu_pos.le hle
    rw [u.mul_inv] at hnp
    exact not_lt_of_ge hnp zero_lt_one
  exact mul_pos (mul_pos (by positivity) hqinv_pos) huinv_pos

end ConventionD

section Stokes

variable {R : Type*} [CommRing R] {F E : Type*} [Fintype F] [Fintype E]

/-- **Discrete Stokes on a closed oriented surface.** If every edge appears in
the face boundaries with total signed multiplicity zero, the face-sum of any
coboundary `dα` vanishes. -/
theorem sum_coboundary_eq_zero (d : F → E → R) (hclosed : ∀ e, ∑ f, d f e = 0)
    (α : E → R) : ∑ f, ∑ e, d f e * α e = 0 := by
  rw [Finset.sum_comm]
  simp [← Finset.sum_mul, hclosed]

/-- A constant face value `c` that is a coboundary satisfies `card F • c = 0`. -/
theorem card_smul_eq_zero_of_coboundary (d : F → E → R) (hclosed : ∀ e, ∑ f, d f e = 0)
    (α : E → R) (c : R) (hconst : ∀ f, ∑ e, d f e * α e = c) :
    (Fintype.card F : R) * c = 0 := by
  have := sum_coboundary_eq_zero d hclosed α
  simp only [hconst, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at this
  exact this

/-- Over an integral domain of characteristic zero with at least one face, the only
constant coboundary is `0`. -/
theorem const_eq_zero_of_coboundary {K : Type*} [CommRing K] [NoZeroDivisors K] [CharZero K]
    [Nonempty F] (d : F → E → K) (hclosed : ∀ e, ∑ f, d f e = 0)
    (α : E → K) (c : K) (hconst : ∀ f, ∑ e, d f e * α e = c) : c = 0 := by
  have h := card_smul_eq_zero_of_coboundary d hclosed α c hconst
  have hF : (Fintype.card F : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  exact (mul_eq_zero.mp h).resolve_left hF

end Stokes

/-- `S₃` is not commutative, so `Vec_{S₃}` admits no braiding. -/
theorem perm3_not_commutative : ∃ g h : Equiv.Perm (Fin 3), g * h ≠ h * g :=
  ⟨Equiv.swap 0 1, Equiv.swap 1 2, by decide⟩

end QOU.BringsSurface.TraceCochainObstructions
