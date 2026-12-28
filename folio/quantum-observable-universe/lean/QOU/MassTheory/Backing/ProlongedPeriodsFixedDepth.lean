import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.Algebra.Polynomial.Monic
import QOU.MassTheory.Backing.BindingRecurrenceNotConstant

/-!
# Backing for `prop:prolonged-periods-fixed-depth`

`V` is a finitely generated free module of rank `d` over a commutative ring `R`, `M` an
endomorphism of `V` (the jet-prolongation operator), `v₀ ∈ V` and `φ : V → R` linear,
and `a_D⁽ⁿ⁾ = φ(Mⁿ v₀)`.

* `exists_fixed_depth` — **Cayley–Hamilton.** The characteristic polynomial of `M`
  is monic of degree `d = rank V` and annihilates `M` (`LinearMap.aeval_self_charpoly`),
  so `M^d = Σ_{j<d} c_j M^j` with `c_j = −(coefficient j of χ_M)`. The relation is
  derived from finite rank, not assumed.
* `operator_recurrence` — multiplying by `Mⁿ`: `M^{n+d} = Σ_{j<d} c_j M^{n+j}` for every
  `n`, with the same `c`.
* `prolonged_periods_fixed_depth` — applying `φ(· v₀)`: the periods satisfy
  `a_D^{(n+d)} = Σ_{j<d} c_j a_D^{(n+j)}`, an `n`-independent depth-`d` recurrence.
* `binding_terms_not_periods` — **`prop:binding-terms-not-prolonged-periods`.** The binding terms,
  normalised or not, are not periods `φ(Mⁿ v₀)` of an endomorphism of a finitely generated module,
  not even from some index on. Here the ground ring is an Archimedean ordered ring.
* `every_sequence_is_period` — without finite generation every sequence has this form.

Base ring: generic `[CommRing R]` with `[Nontrivial R]` (so that the rank is defined);
no ordering, no division.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/prolonged-periods-fixed-depth.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth

open Polynomial Module

variable {R : Type*} [CommRing R] {V : Type*} [AddCommGroup V] [Module R V]

/-- The depth-`d` kernel read off the characteristic polynomial: `c_j = −coeff_j χ_M`. -/
noncomputable def kernel [Module.Free R V] [Module.Finite R V] (M : Module.End R V) :
    Fin (finrank R V) → R :=
  fun j => -(M.charpoly.coeff j)

/-- **Cayley–Hamilton in recurrence form.** On a finite free module of rank `d`,
`M^d = Σ_{j<d} c_j M^j` with `c = kernel M`. -/
theorem exists_fixed_depth [Nontrivial R] [Module.Free R V] [Module.Finite R V]
    (M : Module.End R V) :
    M ^ finrank R V = ∑ j : Fin (finrank R V), kernel M j • M ^ (j : ℕ) := by
  have hCH := LinearMap.aeval_self_charpoly M
  have hdeg : M.charpoly.natDegree = finrank R V := LinearMap.charpoly_natDegree M
  rw [(LinearMap.charpoly_monic M).as_sum, hdeg] at hCH
  simp only [map_add, map_sum, map_mul, map_pow, aeval_X, aeval_C,
    Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul] at hCH
  rw [← Fin.sum_univ_eq_sum_range (fun i => M.charpoly.coeff i • M ^ i)] at hCH
  simp only [kernel, neg_smul, Finset.sum_neg_distrib]
  exact eq_neg_of_add_eq_zero_left hCH

/-- **Operator recurrence**: from `M^d = Σ c_j M^j`, `M^{n+d} = Σ c_j M^{n+j}` for every `n`. -/
theorem operator_recurrence (M : Module.End R V) (d : ℕ) (c : Fin d → R)
    (hCH : M ^ d = ∑ j : Fin d, c j • M ^ (j : ℕ)) (n : ℕ) :
    M ^ (n + d) = ∑ j : Fin d, c j • M ^ (n + (j : ℕ)) := by
  rw [pow_add, hCH, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [mul_smul_comm, ← pow_add]

/-- **`prop:prolonged-periods-fixed-depth`.** On a finite free module of rank `d`, the
prolonged periods `a_D⁽ⁿ⁾ = φ(Mⁿ v₀)` satisfy the depth-`d` linear recurrence
`a_D^{(n+d)} = Σ_{j<d} c_j a_D^{(n+j)}` with an `n`-independent kernel `c`, the negated
lower coefficients of the characteristic polynomial of `M`. -/
theorem prolonged_periods_fixed_depth [Nontrivial R] [Module.Free R V] [Module.Finite R V]
    (M : Module.End R V) (φ : V →ₗ[R] R) (v₀ : V) (n : ℕ) :
    φ ((M ^ (n + finrank R V)) v₀)
      = ∑ j : Fin (finrank R V), kernel M j * φ ((M ^ (n + (j : ℕ))) v₀) := by
  rw [operator_recurrence M _ (kernel M) (exists_fixed_depth M) n]
  simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
    smul_eq_mul]

/-! ## The binding terms are not prolonged periods -/

section Binding

open BindingRecurrenceNotConstant

/-- Periods of an endomorphism of a finitely generated module satisfy a relation with constant
coefficients. -/
theorem periods_const_rel {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {W : Type*} [AddCommGroup W] [Module K W] [Module.Finite K W] (M : Module.End K W)
    (φ : W →ₗ[K] K) (v₀ : W) {x : ℕ → K} {N : ℕ} (hx : ∀ n ≥ N, x n = φ ((M ^ n) v₀)) :
    HasConstRel x := by
  obtain ⟨p, hp, h0⟩ := LinearMap.exists_monic_and_aeval_eq_zero K M
  refine ⟨p.natDegree, p.coeff, ⟨p.natDegree, le_rfl, by
    rw [hp.coeff_natDegree]; exact one_ne_zero⟩, N, fun n hn => ?_⟩
  have h1 : φ ((M ^ n) (aeval M p v₀)) = 0 := by rw [h0]; simp
  rw [aeval_eq_sum_range, LinearMap.sum_apply, map_sum, map_sum] at h1
  rw [← h1]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [hx (n + j) (by omega), pow_add, LinearMap.smul_apply, map_smul, map_smul, smul_eq_mul,
    Module.End.mul_apply]

/-- **`prop:binding-terms-not-prolonged-periods`.** Let `w` be the `q`-integers for `q ≥ 1`, in
either convention. Let `b` be positive with `w (m+2) b (m+2) = b (m+1) + b m`, let `f` be positive
with `f (m+2) = f (m+1) + w (m+1) f m`, and let `B` be the body terms at `q = 1`. None of the three
sequences agrees from some index on with the periods `φ(Mⁿ v₀)` of an endomorphism `M` of a finitely
generated module. -/
theorem binding_terms_not_periods {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {W : Type*} [AddCommGroup W] [Module K W] [Module.Finite K W]
    (M : Module.End K W) (φ : W →ₗ[K] K) (v₀ : W) (N : ℕ) {q p : K} (hq : 1 ≤ q) (hp0 : 0 ≤ p)
    (hp1 : p ≤ 1) (hqp : 2 ≤ q + p) {w : ℕ → K} (h0 : w 0 = 0)
    (hw : ∀ m, w (m + 1) = q * w m + p ^ m) :
    (∀ b : ℕ → K, (∀ m, 0 < b m) → (∀ m, w (m + 2) * b (m + 2) = b (m + 1) + b m) →
      ¬ ∀ n ≥ N, b n = φ ((M ^ n) v₀)) ∧
    (∀ f : ℕ → K, (∀ m, 0 < f m) → (∀ m, f (m + 2) = f (m + 1) + w (m + 1) * f m) →
      ¬ ∀ n ≥ N, f n = φ ((M ^ n) v₀)) ∧
    (∀ f B : ℕ → K, (∀ m, 0 < f m) →
      (∀ m : ℕ, f (m + 2) = f (m + 1) + ((m + 1 : ℕ) : K) * f m) → 0 < B 0 →
      (∀ n : ℕ, 1 ≤ n → (n : K) * B n = f n) → ¬ ∀ n ≥ N, B n = φ ((M ^ n) v₀)) :=
  ⟨fun _ hb h hx => normalised_no_const_rel h0.ge (qInteger_step hq hp0 hp1 hqp h0 hw) hb h
      (periods_const_rel M φ v₀ hx),
    fun _ hf h hx => raw_no_const_rel h0.ge (qInteger_step hq hp0 hp1 hqp h0 hw) hf h
      (periods_const_rel M φ v₀ hx),
    fun _ _ hf h hB0 hB hx => body_no_const_rel hf h hB0 hB (periods_const_rel M φ v₀ hx)⟩

/-- **Without finite generation there is no condition.** Every sequence consists of the periods of
one endomorphism, the shift of sequences, with evaluation at `0`. -/
theorem every_sequence_is_period (x : ℕ → R) :
    x = fun n => LinearMap.proj (R := R) (φ := fun _ : ℕ => R) 0
      (((LinearMap.funLeft R R Nat.succ) ^ n) x) := by
  have : ∀ n (y : ℕ → R) k, ((LinearMap.funLeft R R Nat.succ) ^ n) y k = y (k + n) := by
    intro n
    induction n with
    | zero => intro y k; rfl
    | succ n ih =>
      intro y k
      rw [pow_succ, Module.End.mul_apply, ih]
      exact congrArg y (by omega)
  funext n
  rw [LinearMap.proj_apply, this, Nat.zero_add]

end Binding

end QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth

