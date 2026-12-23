import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Euler characteristics are additive in short exact sequences of chain complexes

Let `0 → K₁ → K₂ → K₃ → 0` be a short exact sequence of `ℕ`-graded chain complexes of vector
spaces over a field `k` whose homology is finite-dimensional and zero above degree `N`. Then

  `χ(K₂) = χ(K₁) + χ(K₃)`,   `χ(K) = Σ_{n ≤ N} (-1)ⁿ dim Hₙ(K)`

(`eulerChar_add`). The combinatorial core is `alternating_sum_eq_zero`: along the long exact
sequence `⋯ → Aₙ → Bₙ → Cₙ → Aₙ₋₁ → ⋯ → C₀ → 0`, the alternating sum of dimensions vanishes.

**Why.** By rank–nullity and exactness, `dim Bₙ = rk fₙ + rk gₙ`, `dim Cₙ = rk gₙ + rk δₙ₋₁` and
`dim Aₙ = rk δₙ + rk fₙ`, so `dim Aₙ - dim Bₙ + dim Cₙ = rk δₙ + rk δₙ₋₁`, whose alternating
sum telescopes to `± rk δ_N = 0`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.EulerCharExactSequence

open CategoryTheory Module

universe u

section linear

variable {k : Type u} [Field k]

/-- Rank–nullity at an exact spot: `dim B = rk f + rk g` when `range f = ker g`. -/
theorem finrank_eq_of_exact {A B C : Type*} [AddCommGroup A] [Module k A] [AddCommGroup B]
    [Module k B] [AddCommGroup C] [Module k C] [FiniteDimensional k B]
    (f : A →ₗ[k] B) (g : B →ₗ[k] C) (h : LinearMap.range f = LinearMap.ker g) :
    finrank k B = finrank k (LinearMap.range f) + finrank k (LinearMap.range g) := by
  rw [h, add_comm, LinearMap.finrank_range_add_finrank_ker]

/-- The alternating sum of dimensions along a long exact sequence that ends in `C₀ → 0` and
vanishes above degree `N` is zero. -/
theorem alternating_sum_eq_zero (A B C : ℕ → Type u) [∀ n, AddCommGroup (A n)]
    [∀ n, Module k (A n)] [∀ n, AddCommGroup (B n)] [∀ n, Module k (B n)]
    [∀ n, AddCommGroup (C n)] [∀ n, Module k (C n)] [∀ n, FiniteDimensional k (A n)]
    [∀ n, FiniteDimensional k (B n)] [∀ n, FiniteDimensional k (C n)]
    (f : ∀ n, A n →ₗ[k] B n) (g : ∀ n, B n →ₗ[k] C n) (δ : ∀ n, C (n + 1) →ₗ[k] A n)
    (hB : ∀ n, LinearMap.range (f n) = LinearMap.ker (g n))
    (hC : ∀ n, LinearMap.range (g (n + 1)) = LinearMap.ker (δ n))
    (hC0 : Function.Surjective (g 0))
    (hA : ∀ n, LinearMap.range (δ n) = LinearMap.ker (f n))
    (N : ℕ) (hN : ∀ n, N < n → finrank k (C n) = 0) :
    ∑ n ∈ Finset.range (N + 1), (-1 : ℤ) ^ n *
      ((finrank k (A n) : ℤ) - finrank k (B n) + finrank k (C n)) = 0 := by
  set rf := fun n => (finrank k (LinearMap.range (f n)) : ℤ)
  set rg := fun n => (finrank k (LinearMap.range (g n)) : ℤ)
  set rδ := fun n => (finrank k (LinearMap.range (δ n)) : ℤ)
  have eB : ∀ n, (finrank k (B n) : ℤ) = rf n + rg n := fun n => by
    simp only [rf, rg]; exact_mod_cast finrank_eq_of_exact (f n) (g n) (hB n)
  have eA : ∀ n, (finrank k (A n) : ℤ) = rδ n + rf n := fun n => by
    simp only [rf, rδ]; exact_mod_cast finrank_eq_of_exact (δ n) (f n) (hA n)
  have eC : ∀ n, (finrank k (C (n + 1)) : ℤ) = rg (n + 1) + rδ n := fun n => by
    simp only [rg, rδ]; exact_mod_cast finrank_eq_of_exact (g (n + 1)) (δ n) (hC n)
  have eC0 : (finrank k (C 0) : ℤ) = rg 0 := by
    simp only [rg]; rw [LinearMap.range_eq_top.2 hC0, finrank_top]
  -- the summand is `rδ n + rδ (n - 1)`, with `rδ (-1) = 0`
  set e : ℕ → ℤ := fun n => if n = 0 then 0 else rδ (n - 1) with he
  have e0 : e 0 = 0 := by simp [e]
  have es : ∀ m, e (m + 1) = rδ m := fun m => by simp [e]
  have hterm : ∀ n, (finrank k (A n) : ℤ) - finrank k (B n) + finrank k (C n) = rδ n + e n := by
    intro n
    rcases n with _ | n
    · rw [eA, eB, eC0, e0]; ring
    · rw [eA, eB, eC, es]; ring
  simp only [hterm]
  have hδN : rδ N = 0 := by
    simp only [rδ]
    have := LinearMap.finrank_range_le (δ N)
    rw [hN (N + 1) (Nat.lt_succ_self N)] at this
    exact_mod_cast Nat.le_zero.1 this
  have tele : ∀ M, ∑ n ∈ Finset.range (M + 1), (-1 : ℤ) ^ n * (rδ n + e n) = (-1) ^ M * rδ M := by
    intro M
    induction M with
    | zero => simp [e0]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, es, pow_succ]
      ring
  rw [tele, hδN, mul_zero]

end linear

section complexes

variable {k : Type u} [Field k]

/-- `χ(K) = Σ_{n ≤ N} (-1)ⁿ dim Hₙ(K)`. -/
def eulerChar (K : ChainComplex (ModuleCat.{u} k) ℕ) (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range (N + 1), (-1 : ℤ) ^ n * finrank k (K.homology n)

/-- The Euler characteristic is additive in short exact sequences. -/
theorem eulerChar_add (S : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ)) (hS : S.ShortExact)
    [∀ n, FiniteDimensional k (S.X₁.homology n)] [∀ n, FiniteDimensional k (S.X₂.homology n)]
    [∀ n, FiniteDimensional k (S.X₃.homology n)] [Epi (S.g.f 0)] (N : ℕ)
    (hN : ∀ n, N < n → finrank k (S.X₃.homology n) = 0) :
    eulerChar S.X₂ N = eulerChar S.X₁ N + eulerChar S.X₃ N := by
  have key := alternating_sum_eq_zero (k := k) (fun n => S.X₁.homology n)
    (fun n => S.X₂.homology n) (fun n => S.X₃.homology n)
    (fun n => (HomologicalComplex.homologyMap S.f n).hom)
    (fun n => (HomologicalComplex.homologyMap S.g n).hom)
    (fun n => (hS.δ (n + 1) n rfl).hom)
    (fun n => (ShortComplex.moduleCat_exact_iff_range_eq_ker _).1 (hS.homology_exact₂ n))
    (fun n => (ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
      (hS.homology_exact₃ (n + 1) n rfl))
    ((ModuleCat.epi_iff_surjective _).1
      (HomologicalComplex.epi_homologyMap_of_epi_of_not_rel S.g 0 (fun j hj => by
        simp only [ComplexShape.down_Rel] at hj; omega)))
    (fun n => (ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
      (hS.homology_exact₁ (n + 1) n rfl))
    N hN
  simp only [mul_add, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib] at key
  simp only [eulerChar]
  linarith

end complexes

end MathlibExt.EulerCharExactSequence

end
