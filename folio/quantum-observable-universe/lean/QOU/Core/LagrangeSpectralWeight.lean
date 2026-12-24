import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Algebra.Order.Field.Basic

/-!
# QOU.Core.LagrangeSpectralWeight — spectral weights of a split element

Algebraic part of the q-CLT spectral-law files
`QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` and
`QOU.Transcendental.Observations.QCltMarkovJonesLawS` (per-theorem transcendental strangler,
owner 2026-12-04: "take 'algebraic looking' proofs"). There these facts were stated over `ℝ`;
none uses analysis. They hold over any commutative ring `R` in which the differences of the nodes
are units (`Split Λ`): then the linear factors `X - λ` are pairwise coprime, so a polynomial that
vanishes on the nodes is a multiple of their nodal polynomial. Over a field `Split Λ` always holds,
and the idempotents are Mathlib's Lagrange basis (`idem_eq_basis`); the second half of the file
states the results in that form. The positivity lemma needs an ordered ring.

Setting: `A` an `R`-algebra, `φ : A → R` linear, `s ∈ A`, `Λ ⊂ R` finite with
`Π_{λ∈Λ}(s − λ) = 0` (`s` splits with simple roots inside `Λ`). Write
`P_λ = Π_{λ'≠λ}(s − λ')/(λ − λ')` (Lagrange idempotent) and `w_λ = φ(P_λ)`.

* `aeval_eq_sum`: `f(s) = Σ_λ f(λ) P_λ`; `phi_aeval`: `φ(f(s)) = Σ_λ w_λ f(λ)`.
* `phi_sq_nonneg`: nonnegative weights give `φ(f(s)²) ≥ 0` (ordered ring).
* `specWeight_algHom`: weights transport along an algebra map intertwining the functionals.
* `aeval_basis_eq_zero`, `aeval_basis_eq`: for two annihilating sets, `P_λ = 0` off the
  intersection and `P_λ` agrees on it; so `specWeight_eq_zero_of_not_mem`,
  `specWeight_indep`: the weights do not depend on the annihilating set.

The measure built from these weights (`specMeasure`, a sum of Dirac masses) and its
moments/cumulants stay in `QOU/Transcendental/`: they are the one archimedean step there.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LagrangeSpectralWeight

open Polynomial Finset

section Ring

variable {R : Type*} [CommRing R] [DecidableEq R] {A : Type*} [Ring A] [Algebra R A]

/-- The nodes of `Λ` are pairwise distinct modulo every maximal ideal. -/
def Split (Λ : Finset R) : Prop := ∀ l ∈ Λ, ∀ m ∈ Λ, l ≠ m → IsUnit (l - m)

/-- The Lagrange idempotent `P_λ = Π_{λ'≠λ} (X − λ')/(λ − λ')`. -/
noncomputable def idem (Λ : Finset R) (l : R) : R[X] :=
  ∏ m ∈ Λ.erase l, C (Ring.inverse (l - m)) * (X - C m)

theorem eval_idem_self {Λ : Finset R} (hΛ : Split Λ) {l : R} (hl : l ∈ Λ) :
    (idem Λ l).eval l = 1 := by
  rw [idem, eval_prod]
  refine prod_eq_one fun m hm => ?_
  rw [eval_mul, eval_C, eval_sub, eval_X, eval_C]
  exact Ring.inverse_mul_cancel _ (hΛ l hl m (mem_of_mem_erase hm) (ne_of_mem_erase hm).symm)

theorem eval_idem_ne {Λ : Finset R} {l m : R} (hm : m ∈ Λ) (hml : m ≠ l) :
    (idem Λ l).eval m = 0 := by
  rw [idem, eval_prod]
  exact prod_eq_zero (mem_erase.2 ⟨hml, hm⟩) (by simp)

/-- A polynomial that vanishes on split nodes is a multiple of their nodal polynomial. -/
theorem nodal_dvd {Λ : Finset R} (hΛ : Split Λ) {f : R[X]} (hf : ∀ l ∈ Λ, f.eval l = 0) :
    Lagrange.nodal Λ id ∣ f :=
  prod_dvd_of_coprime (fun l hl m hm h => isCoprime_X_sub_C_of_isUnit_sub (hΛ l hl m hm h))
    fun l hl => dvd_iff_isRoot.2 (hf l hl)

/-- If `Π_{λ∈Λ}(s − λ) = 0`, every polynomial in `s` is a combination of the Lagrange
idempotents: `f(s) = Σ_λ f(λ) P_λ(s)`. The difference of the two sides vanishes at every node. -/
theorem aeval_eq_sum_idem {s : A} {Λ : Finset R} (hΛ : Split Λ)
    (hann : aeval s (Lagrange.nodal Λ id) = 0) (f : R[X]) :
    aeval s f = ∑ l ∈ Λ, f.eval l • aeval s (idem Λ l) := by
  have hd : Lagrange.nodal Λ id ∣ f - ∑ l ∈ Λ, C (f.eval l) * idem Λ l := by
    refine nodal_dvd hΛ fun m hm => ?_
    rw [eval_sub, eval_finset_sum, sum_eq_single m, eval_mul, eval_C, eval_idem_self hΛ hm,
      mul_one, sub_self]
    · intro l _ hlm
      rw [eval_mul, eval_idem_ne hm hlm.symm, mul_zero]
    · exact fun h => absurd hm h
  obtain ⟨g, hg⟩ := hd
  have h := congrArg (aeval s) hg
  rw [map_mul, hann, zero_mul, map_sub, sub_eq_zero, map_sum] at h
  rw [h]
  exact sum_congr rfl fun l _ => by rw [map_mul, aeval_C, Algebra.smul_def]

/-- `φ(f(s)) = Σ_λ φ(P_λ(s)) f(λ)`. -/
theorem phi_aeval_idem (φ : A →ₗ[R] R) {s : A} {Λ : Finset R} (hΛ : Split Λ)
    (hann : aeval s (Lagrange.nodal Λ id) = 0) (f : R[X]) :
    φ (aeval s f) = ∑ l ∈ Λ, φ (aeval s (idem Λ l)) * f.eval l := by
  rw [aeval_eq_sum_idem hΛ hann, map_sum]
  exact sum_congr rfl fun l _ => by rw [map_smul, smul_eq_mul, mul_comm]

/-- Nonnegative spectral weights give a positive moment functional (ordered ring). -/
theorem phi_sq_nonneg_idem [LinearOrder R] [IsStrictOrderedRing R] (φ : A →ₗ[R] R) {s : A}
    {Λ : Finset R} (hΛ : Split Λ) (hann : aeval s (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ φ (aeval s (idem Λ l))) (f : R[X]) :
    0 ≤ φ (aeval s f * aeval s f) := by
  rw [← map_mul, phi_aeval_idem φ hΛ hann]
  exact sum_nonneg fun l hl => by rw [eval_mul]; exact mul_nonneg (hpos l hl) (mul_self_nonneg _)

variable {s : A} {Λ₁ Λ₂ : Finset R}

/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ \ Λ₂` vanishes:
`0 = P_λ · nodal_{Λ₂}(s) = nodal_{Λ₂}(λ) P_λ` with `nodal_{Λ₂}(λ)` a unit. -/
theorem aeval_idem_eq_zero (hΛ : Split (Λ₁ ∪ Λ₂)) (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : R} (hl : l ∈ Λ₁) (hl2 : l ∉ Λ₂) :
    aeval s (idem Λ₁ l) = 0 := by
  have hΛ₁ : Split Λ₁ := fun a ha b hb => hΛ a (mem_union_left _ ha) b (mem_union_left _ hb)
  have h := aeval_eq_sum_idem hΛ₁ h₁ (idem Λ₁ l * Lagrange.nodal Λ₂ id)
  rw [map_mul, h₂, mul_zero, sum_eq_single l] at h
  · rw [eval_mul, eval_idem_self hΛ₁ hl, one_mul] at h
    have hu : IsUnit ((Lagrange.nodal Λ₂ id).eval l) := by
      rw [Lagrange.eval_nodal]
      exact (IsUnit.prod_iff).2 fun m hm => hΛ l (mem_union_left _ hl) m (mem_union_right _ hm)
        fun e => hl2 (e ▸ hm)
    exact (hu.smul_eq_zero).1 h.symm
  · intro b hb hbl
    rw [eval_mul, eval_idem_ne hb hbl, zero_mul, zero_smul]
  · intro h'; exact absurd hl h'

/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ ∩ Λ₂` is the same for
both. -/
theorem aeval_idem_eq (hΛ : Split (Λ₁ ∪ Λ₂)) (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : R} (hl1 : l ∈ Λ₁) (hl2 : l ∈ Λ₂) :
    aeval s (idem Λ₁ l) = aeval s (idem Λ₂ l) := by
  have hΛ₁ : Split Λ₁ := fun a ha b hb => hΛ a (mem_union_left _ ha) b (mem_union_left _ hb)
  have hΛ₂ : Split Λ₂ := fun a ha b hb => hΛ a (mem_union_right _ ha) b (mem_union_right _ hb)
  rw [aeval_eq_sum_idem hΛ₂ h₂ (idem Λ₁ l), sum_eq_single l]
  · rw [eval_idem_self hΛ₁ hl1, one_smul]
  · intro m hm hml
    by_cases hm1 : m ∈ Λ₁
    · rw [eval_idem_ne hm1 hml, zero_smul]
    · rw [aeval_idem_eq_zero (union_comm Λ₁ Λ₂ ▸ hΛ) h₂ h₁ hm hm1, smul_zero]
  · intro h; exact absurd hl2 h

end Ring

variable {K : Type*} [Field K] [DecidableEq K] {A : Type*} [Ring A] [Algebra K A]

/-- Over a field every finite set of nodes is split. -/
theorem split_of_field (Λ : Finset K) : Split Λ := fun _ _ _ _ h => (sub_ne_zero.2 h).isUnit

/-- Over a field the idempotents are Mathlib's Lagrange basis. -/
theorem idem_eq_basis (Λ : Finset K) (l : K) : idem Λ l = Lagrange.basis Λ id l := by
  simp only [idem, Lagrange.basis, Lagrange.basisDivisor, Ring.inverse_eq_inv', id]

section Weight

variable (φ : A →ₗ[K] K) (s : A) (Λ : Finset K)

/-- The spectral weight `φ(P_λ)`, with `P_λ = Π_{λ'≠λ} (s − λ')/(λ − λ')` the Lagrange
idempotent of `λ` evaluated at `s`. -/
noncomputable def specWeight (l : K) : K := φ (aeval s (Lagrange.basis Λ id l))

variable {s Λ}

/-- If `Π_{λ∈Λ}(s − λ) = 0`, every polynomial in `s` is a combination of the Lagrange
idempotents: `f(s) = Σ_λ f(λ) P_λ`. -/
theorem aeval_eq_sum (hann : aeval s (Lagrange.nodal Λ id) = 0) (f : K[X]) :
    aeval s f = ∑ l ∈ Λ, f.eval l • aeval s (Lagrange.basis Λ id l) := by
  simpa only [idem_eq_basis] using aeval_eq_sum_idem (split_of_field Λ) hann f

/-- `φ(f(s)) = Σ_λ w_λ f(λ)`. -/
theorem phi_aeval (hann : aeval s (Lagrange.nodal Λ id) = 0) (f : K[X]) :
    φ (aeval s f) = ∑ l ∈ Λ, specWeight φ s Λ l * f.eval l := by
  rw [aeval_eq_sum hann, map_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [map_smul, smul_eq_mul, specWeight, mul_comm]

/-- Under the annihilation hypothesis, `φ(f(s)²) = Σ_λ φ(P_λ) f(λ)²`; so nonnegative
spectral weights give a positive moment functional (ordered field). -/
theorem phi_sq_nonneg [LinearOrder K] [IsStrictOrderedRing K]
    (hann : aeval s (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) (f : K[X]) :
    0 ≤ φ (aeval s f * aeval s f) := by
  refine phi_sq_nonneg_idem φ (split_of_field Λ) hann (fun l hl => ?_) f
  rw [idem_eq_basis]
  exact hpos l hl

/-- Spectral weights transport along an algebra map intertwining the functionals. -/
theorem specWeight_algHom {B : Type*} [Ring B] [Algebra K B] (ρ : A →ₐ[K] B)
    (ψ : B →ₗ[K] K) (hφ : ∀ x, φ x = ψ (ρ x)) (s : A) (Λ : Finset K) (l : K) :
    specWeight φ s Λ l = specWeight ψ (ρ s) Λ l := by
  rw [specWeight, specWeight, hφ, aeval_algHom_apply]

end Weight

section Indep

variable {s : A} {Λ₁ Λ₂ : Finset K}

theorem basis_self {Λ : Finset K} {l : K} (hl : l ∈ Λ) : (Lagrange.basis Λ id l).eval l = 1 :=
  Lagrange.eval_basis_self (v := id) (Set.injOn_id _) hl

theorem basis_ne {Λ : Finset K} {l m : K} (hm : m ∈ Λ) (hml : m ≠ l) :
    (Lagrange.basis Λ id l).eval m = 0 :=
  Lagrange.eval_basis_of_ne (v := id) (Ne.symm hml) hm

/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ \ Λ₂` vanishes:
`0 = P_λ · nodal_{Λ₂}(s) = nodal_{Λ₂}(λ) P_λ` with `nodal_{Λ₂}(λ) ≠ 0`. -/
theorem aeval_basis_eq_zero (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : K} (hl : l ∈ Λ₁) (hl2 : l ∉ Λ₂) :
    aeval s (Lagrange.basis Λ₁ id l) = 0 := by
  simpa only [idem_eq_basis] using aeval_idem_eq_zero (split_of_field _) h₁ h₂ hl hl2

/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ ∩ Λ₂` is the same for
both. -/
theorem aeval_basis_eq (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : K} (hl1 : l ∈ Λ₁) (hl2 : l ∈ Λ₂) :
    aeval s (Lagrange.basis Λ₁ id l) = aeval s (Lagrange.basis Λ₂ id l) := by
  simpa only [idem_eq_basis] using aeval_idem_eq (split_of_field _) h₁ h₂ hl1 hl2

variable (φ : A →ₗ[K] K)

/-- The weight of a point outside a second annihilating set is `0`. -/
theorem specWeight_eq_zero_of_not_mem (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : K} (hl : l ∈ Λ₁) (hl2 : l ∉ Λ₂) :
    specWeight φ s Λ₁ l = 0 := by
  rw [specWeight, aeval_basis_eq_zero h₁ h₂ hl hl2, map_zero]

/-- **The spectral weights do not depend on the annihilating set** on its intersection. -/
theorem specWeight_indep (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : K} (hl1 : l ∈ Λ₁) (hl2 : l ∈ Λ₂) :
    specWeight φ s Λ₁ l = specWeight φ s Λ₂ l := by
  rw [specWeight, specWeight, aeval_basis_eq h₁ h₂ hl1 hl2]

end Indep

end QOU.Core.LagrangeSpectralWeight
