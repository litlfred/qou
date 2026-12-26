import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.RingTheory.Length

/-!
# Euler characteristics are additive in short exact sequences of chain complexes

Let `R` be any ring and `0 → K₁ → K₂ → K₃ → 0` a short exact sequence of `ℕ`-graded chain
complexes of `R`-modules whose homology has finite length (Noetherian and Artinian) and whose
third term has zero homology above degree `N`. Then

  `χ(K₂) = χ(K₁) + χ(K₃)`,   `χ(K) = Σ_{n ≤ N} (-1)ⁿ ℓ(Hₙ(K))`

(`eulerChar_add`), with `ℓ` the length of a module (`Module.length`). Over a field the length
is the dimension (`Module.length_eq_finrank`), so this is the usual Euler characteristic; over
`ℤ` it counts the prime-power factors of finite homology groups. The combinatorial core is
`alternating_sum_eq_zero`: along the long exact sequence
`⋯ → Aₙ → Bₙ → Cₙ → Aₙ₋₁ → ⋯ → C₀ → 0`, the alternating sum of lengths vanishes.

**Why.** Length is additive (`Module.length_eq_add_of_exact`), so at each exact spot
`ℓ(Bₙ) = ℓ(im fₙ) + ℓ(im gₙ)`, `ℓ(Cₙ) = ℓ(im gₙ) + ℓ(im δₙ₋₁)` and `ℓ(Aₙ) = ℓ(im δₙ) + ℓ(im fₙ)`.
So `ℓ(Aₙ) - ℓ(Bₙ) + ℓ(Cₙ) = ℓ(im δₙ) + ℓ(im δₙ₋₁)`, whose alternating sum telescopes to
`± ℓ(im δ_N) = 0`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.EulerCharExactSequence

open CategoryTheory

universe u

section linear

variable {k : Type u} [Ring k]

/-- The length of a module, as an integer (`0` when the length is infinite). -/
def len (M : Type*) [AddCommGroup M] [Module k M] : ℤ := (Module.length k M).toNat

theorem len_ofEq {M : Type*} [AddCommGroup M] [Module k M] {P Q : Submodule k M} (h : P = Q) :
    len (k := k) P = len (k := k) Q := by
  subst h; rfl

theorem len_eq_add {M N P : Type*} [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
    [AddCommGroup P] [Module k P] [IsNoetherian k N] [IsArtinian k N] [IsNoetherian k P]
    [IsArtinian k P] {f : N →ₗ[k] M} {g : M →ₗ[k] P} (hf : Function.Injective f)
    (hg : Function.Surjective g) (H : Function.Exact f g) :
    len (k := k) M = len (k := k) N + len (k := k) P := by
  simp only [len, Module.length_eq_add_of_exact f g hf hg H]
  rw [ENat.toNat_add Module.length_ne_top Module.length_ne_top]; push_cast; rfl

/-- Additivity at an exact spot: `ℓ(B) = ℓ(im f) + ℓ(im g)` when `im f = ker g`. -/
theorem len_eq_of_exact {A B C : Type*} [AddCommGroup A] [Module k A] [AddCommGroup B]
    [Module k B] [AddCommGroup C] [Module k C] [IsNoetherian k B] [IsArtinian k B]
    [IsNoetherian k C] [IsArtinian k C]
    (f : A →ₗ[k] B) (g : B →ₗ[k] C) (h : LinearMap.range f = LinearMap.ker g) :
    len (k := k) B = len (k := k) (LinearMap.range f) + len (k := k) (LinearMap.range g) := by
  rw [len_ofEq h]
  refine len_eq_add (f := (LinearMap.ker g).subtype) (g := g.rangeRestrict)
    (Submodule.injective_subtype _) g.surjective_rangeRestrict fun x => ?_
  simp [Subtype.ext_iff, LinearMap.mem_ker]

theorem len_range_le {A C : Type*} [AddCommGroup A] [Module k A] [AddCommGroup C] [Module k C]
    [IsNoetherian k C] [IsArtinian k C] (δ : C →ₗ[k] A) :
    len (k := k) (LinearMap.range δ) ≤ len (k := k) C := by
  have := Module.length_le_of_surjective (R := k) δ.rangeRestrict δ.surjective_rangeRestrict
  simp only [len, Nat.cast_le]
  exact ENat.toNat_le_toNat this Module.length_ne_top

theorem len_nonneg (M : Type*) [AddCommGroup M] [Module k M] : 0 ≤ len (k := k) M := by
  simp [len]

/-- The alternating sum of lengths along a long exact sequence that ends in `C₀ → 0` and
vanishes above degree `N` is zero. -/
theorem alternating_sum_eq_zero (A B C : ℕ → Type u) [∀ n, AddCommGroup (A n)]
    [∀ n, Module k (A n)] [∀ n, AddCommGroup (B n)] [∀ n, Module k (B n)]
    [∀ n, AddCommGroup (C n)] [∀ n, Module k (C n)] [∀ n, IsNoetherian k (A n)]
    [∀ n, IsArtinian k (A n)] [∀ n, IsNoetherian k (B n)] [∀ n, IsArtinian k (B n)]
    [∀ n, IsNoetherian k (C n)] [∀ n, IsArtinian k (C n)]
    (f : ∀ n, A n →ₗ[k] B n) (g : ∀ n, B n →ₗ[k] C n) (δ : ∀ n, C (n + 1) →ₗ[k] A n)
    (hB : ∀ n, LinearMap.range (f n) = LinearMap.ker (g n))
    (hC : ∀ n, LinearMap.range (g (n + 1)) = LinearMap.ker (δ n))
    (hC0 : Function.Surjective (g 0))
    (hA : ∀ n, LinearMap.range (δ n) = LinearMap.ker (f n))
    (N : ℕ) (hN : ∀ n, N < n → len (k := k) (C n) = 0) :
    ∑ n ∈ Finset.range (N + 1), (-1 : ℤ) ^ n *
      (len (k := k) (A n) - len (k := k) (B n) + len (k := k) (C n)) = 0 := by
  set rf := fun n => len (k := k) (LinearMap.range (f n))
  set rg := fun n => len (k := k) (LinearMap.range (g n))
  set rδ := fun n => len (k := k) (LinearMap.range (δ n))
  have eB : ∀ n, len (k := k) (B n) = rf n + rg n := fun n => len_eq_of_exact (f n) (g n) (hB n)
  have eA : ∀ n, len (k := k) (A n) = rδ n + rf n := fun n => len_eq_of_exact (δ n) (f n) (hA n)
  have eC : ∀ n, len (k := k) (C (n + 1)) = rg (n + 1) + rδ n := fun n =>
    len_eq_of_exact (g (n + 1)) (δ n) (hC n)
  have eC0 : len (k := k) (C 0) = rg 0 := by
    simp only [rg]
    rw [len_ofEq (LinearMap.range_eq_top.2 hC0)]
    simp only [len, (LinearEquiv.ofTop (⊤ : Submodule k (C 0)) rfl).length_eq]
  -- the summand is `rδ n + rδ (n - 1)`, with `rδ (-1) = 0`
  set e : ℕ → ℤ := fun n => if n = 0 then 0 else rδ (n - 1) with he
  have e0 : e 0 = 0 := by simp [e]
  have es : ∀ m, e (m + 1) = rδ m := fun m => by simp [e]
  have hterm : ∀ n, len (k := k) (A n) - len (k := k) (B n) + len (k := k) (C n) =
      rδ n + e n := by
    intro n
    rcases n with _ | n
    · rw [eA, eB, eC0, e0]; ring
    · rw [eA, eB, eC, es]; ring
  simp only [hterm]
  have hδN : rδ N = 0 := by
    have h1 := len_range_le (k := k) (δ N)
    rw [hN (N + 1) (Nat.lt_succ_self N)] at h1
    exact le_antisymm h1 (len_nonneg _)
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

variable {k : Type u} [Ring k]

/-- `χ(K) = Σ_{n ≤ N} (-1)ⁿ ℓ(Hₙ(K))`. -/
def eulerChar (K : ChainComplex (ModuleCat.{u} k) ℕ) (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range (N + 1), (-1 : ℤ) ^ n * len (k := k) (K.homology n)

/-- The Euler characteristic is additive in short exact sequences. -/
theorem eulerChar_add (S : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ)) (hS : S.ShortExact)
    [∀ n, IsNoetherian k (S.X₁.homology n)] [∀ n, IsArtinian k (S.X₁.homology n)]
    [∀ n, IsNoetherian k (S.X₂.homology n)] [∀ n, IsArtinian k (S.X₂.homology n)]
    [∀ n, IsNoetherian k (S.X₃.homology n)] [∀ n, IsArtinian k (S.X₃.homology n)]
    [Epi (S.g.f 0)] (N : ℕ) (hN : ∀ n, N < n → len (k := k) (S.X₃.homology n) = 0) :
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
