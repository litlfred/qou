import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Algebra.Order.Field.Basic

/-!
# QOU.Core.LagrangeSpectralWeight — spectral weights of a split element, over a field

Algebraic part of the q-CLT spectral-law files
`QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` and
`QOU.Transcendental.Observations.QCltMarkovJonesLawS` (per-theorem transcendental strangler,
owner 2026-12-04: "take 'algebraic looking' proofs"). There these facts were stated over `ℝ`;
none uses analysis, so they hold over any field `K` (Lagrange interpolation divides by node
differences, so a field, not a commutative ring, is the natural base). The positivity lemma
needs an ordered field.

Setting: `A` a `K`-algebra, `φ : A → K` linear, `s ∈ A`, `Λ ⊂ K` finite with
`Π_{λ∈Λ}(s − λ) = 0` (`s` splits with simple roots inside `Λ`). Write
`P_λ = Π_{λ'≠λ}(s − λ')/(λ − λ')` (Lagrange idempotent) and `w_λ = φ(P_λ)`.

* `aeval_eq_sum`: `f(s) = Σ_λ f(λ) P_λ`; `phi_aeval`: `φ(f(s)) = Σ_λ w_λ f(λ)`.
* `phi_sq_nonneg`: nonnegative weights give `φ(f(s)²) ≥ 0` (ordered field).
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

variable {K : Type*} [Field K] [DecidableEq K] {A : Type*} [Ring A] [Algebra K A]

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
  set p := Lagrange.nodal Λ id with hp
  have hmon : p.Monic := Lagrange.nodal_monic
  have h1 : aeval s f = aeval s (f %ₘ p) := by
    conv_lhs => rw [← modByMonic_add_div f hmon]
    rw [map_add, map_mul, hann, zero_mul, add_zero]
  have hdeg : (f %ₘ p).degree < (Λ.card : WithBot ℕ) := by
    rw [← Lagrange.degree_nodal (s := Λ) (v := id)]
    exact degree_modByMonic_lt f hmon
  have h2 := Lagrange.eq_interpolate (s := Λ) (v := id) (Set.injOn_id _) hdeg
  have hev : ∀ l ∈ Λ, (f %ₘ p).eval l = f.eval l := by
    intro l hl
    have h0 : p.eval l = 0 := Lagrange.eval_nodal_at_node (v := id) hl
    conv_rhs => rw [← modByMonic_add_div f hmon]
    rw [eval_add, eval_mul, h0, zero_mul, add_zero]
  rw [h1, h2, Lagrange.interpolate_apply, map_sum]
  refine sum_congr rfl fun l hl => ?_
  rw [map_mul, aeval_C, Algebra.smul_def, id, hev l hl]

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
  rw [← map_mul, phi_aeval φ hann]
  exact sum_nonneg fun l hl => by rw [eval_mul]; exact mul_nonneg (hpos l hl) (mul_self_nonneg _)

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
  have h := aeval_eq_sum h₁ (Lagrange.basis Λ₁ id l * Lagrange.nodal Λ₂ id)
  rw [map_mul, h₂, mul_zero, sum_eq_single l] at h
  · rw [eval_mul, basis_self hl, one_mul] at h
    have hne : (Lagrange.nodal Λ₂ id).eval l ≠ 0 := by
      rw [Lagrange.eval_nodal]
      exact prod_ne_zero_iff.2 fun m hm => sub_ne_zero.2 fun h => hl2 (by simpa [h] using hm)
    exact (smul_eq_zero.1 h.symm).resolve_left hne
  · intro b hb hbl
    rw [eval_mul, basis_ne hb hbl, zero_mul, zero_smul]
  · intro h'; exact absurd hl h'

/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ ∩ Λ₂` is the same for
both. -/
theorem aeval_basis_eq (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : K} (hl1 : l ∈ Λ₁) (hl2 : l ∈ Λ₂) :
    aeval s (Lagrange.basis Λ₁ id l) = aeval s (Lagrange.basis Λ₂ id l) := by
  rw [aeval_eq_sum h₂ (Lagrange.basis Λ₁ id l), sum_eq_single l]
  · rw [basis_self hl1, one_smul]
  · intro m hm hml
    by_cases hm1 : m ∈ Λ₁
    · rw [basis_ne hm1 hml, zero_smul]
    · rw [aeval_basis_eq_zero h₂ h₁ hm hm1, smul_zero]
  · intro h; exact absurd hl2 h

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
