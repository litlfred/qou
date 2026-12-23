import MathlibExt.EulerCharExactSequence
import Mathlib.Algebra.Homology.Homotopy

/-!
# Finite homology along short exact sequences

A chain complex of modules has *finite homology* (`FinLen`) when every homology module has finite
length, and is *bounded by `N`* (`Bdd`) when its homology has length `0` above degree `N`. Then
its Euler characteristic no longer changes past `N` (`eulerChar_stable`). Both properties pass to
the third term of a short exact sequence of complexes (`ShortExact.finLen₃`,
`ShortExact.bdd₃`), along the long exact sequence
`Hₙ(X₂) → Hₙ(X₃) → Hₙ₋₁(X₁)`, and along homotopy equivalences.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.EulerCharFinite

open CategoryTheory MathlibExt.EulerCharExactSequence

universe u

variable {k : Type u} [Ring k]

/-- Every homology module has finite length. -/
def FinLen (K : ChainComplex (ModuleCat.{u} k) ℕ) : Prop :=
  ∀ n, IsNoetherian k (K.homology n) ∧ IsArtinian k (K.homology n)

/-- The homology has length `0` above degree `N`. -/
def Bdd (K : ChainComplex (ModuleCat.{u} k) ℕ) (N : ℕ) : Prop :=
  ∀ n, N < n → len (k := k) (K.homology n) = 0

theorem Bdd.mono {K : ChainComplex (ModuleCat.{u} k) ℕ} {N M : ℕ} (h : Bdd K N) (hNM : N ≤ M) :
    Bdd K M := fun n hn => h n (by omega)

/-- Past a bound the Euler characteristic is constant. -/
theorem eulerChar_stable {K : ChainComplex (ModuleCat.{u} k) ℕ} {N : ℕ} (h : Bdd K N) {M : ℕ}
    (hNM : N ≤ M) : eulerChar K M = eulerChar K N := by
  induction M, hNM using Nat.le_induction with
  | base => rfl
  | succ M hM ih =>
    rw [eulerChar, Finset.sum_range_succ, ← eulerChar, ih, h (M + 1) (by omega), mul_zero,
      add_zero]

/-- A module between two of length `0` in an exact sequence has length `0`. -/
theorem len_eq_zero_of_exact {A B C : Type*} [AddCommGroup A] [Module k A] [AddCommGroup B]
    [Module k B] [AddCommGroup C] [Module k C] [IsNoetherian k A] [IsArtinian k A]
    [IsNoetherian k B] [IsArtinian k B] [IsNoetherian k C] [IsArtinian k C]
    (f : A →ₗ[k] B) (g : B →ₗ[k] C) (h : LinearMap.range f = LinearMap.ker g)
    (hA : len (k := k) A = 0) (hC : len (k := k) C = 0) : len (k := k) B = 0 := by
  have h1 : len (k := k) (LinearMap.range f) ≤ len (k := k) A := len_range_le (k := k) f
  have h2 : len (k := k) (LinearMap.range g) ≤ len (k := k) C := by
    have := Module.length_le_of_injective (R := k) (LinearMap.range g).subtype
      (Submodule.injective_subtype _)
    simp only [len, Nat.cast_le]
    exact ENat.toNat_le_toNat this Module.length_ne_top
  have h3 := len_nonneg (k := k) (LinearMap.range f)
  have h4 := len_nonneg (k := k) (LinearMap.range g)
  rw [len_eq_of_exact f g h]
  omega

section homotopy

variable {K L : ChainComplex (ModuleCat.{u} k) ℕ} (e : HomotopyEquiv K L)
include e

theorem FinLen.of_homotopyEquiv (hK : FinLen K) : FinLen L := fun n =>
  haveI := (hK n).1
  haveI := (hK n).2
  ⟨isNoetherian_of_linearEquiv (e.toHomologyIso n).toLinearEquiv,
    isArtinian_of_linearEquiv (e.toHomologyIso n).toLinearEquiv⟩

theorem Bdd.of_homotopyEquiv {N : ℕ} (hK : Bdd K N) : Bdd L N := fun n hn => by
  rw [← hK n hn]
  simp only [len, (e.toHomologyIso n).toLinearEquiv.length_eq]

theorem eulerChar_eq (N : ℕ) : eulerChar K N = eulerChar L N := by
  simp only [eulerChar, len, (e.toHomologyIso _).toLinearEquiv.length_eq]

end homotopy

namespace ShortExact

variable {S : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ)} (hS : S.ShortExact)
include hS

theorem finLen₃ (h₁ : FinLen S.X₁) (h₂ : FinLen S.X₂) : FinLen S.X₃ := by
  intro n
  haveI := (h₂ n).1
  haveI := (h₂ n).2
  cases n with
  | zero =>
    haveI : Epi (S.g.f 0) :=
      (hS.map_of_exact (HomologicalComplex.eval (ModuleCat.{u} k) (ComplexShape.down ℕ) 0)).epi_g
    have hg := (ModuleCat.epi_iff_surjective _).1
      (HomologicalComplex.epi_homologyMap_of_epi_of_not_rel S.g 0 (fun j hj => by
        simp only [ComplexShape.down_Rel] at hj; omega))
    exact ⟨isNoetherian_of_surjective _ _ (LinearMap.range_eq_top.2 hg),
      isArtinian_of_surjective _ _ hg⟩
  | succ n =>
    haveI := (h₁ n).1
    haveI := (h₁ n).2
    have hex := (ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
      (hS.homology_exact₃ (n + 1) n rfl)
    exact ⟨isNoetherian_of_range_eq_ker _ _ hex, isArtinian_of_range_eq_ker _ _ hex⟩

theorem bdd₃ (h₁ : FinLen S.X₁) (h₂ : FinLen S.X₂) {N : ℕ} (b₁ : Bdd S.X₁ N)
    (b₂ : Bdd S.X₂ N) : Bdd S.X₃ (N + 1) := by
  intro n hn
  obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  haveI := (h₁ n).1
  haveI := (h₁ n).2
  haveI := (h₂ (n + 1)).1
  haveI := (h₂ (n + 1)).2
  haveI := (finLen₃ hS h₁ h₂ (n + 1)).1
  haveI := (finLen₃ hS h₁ h₂ (n + 1)).2
  exact len_eq_zero_of_exact _ _ ((ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
    (hS.homology_exact₃ (n + 1) n rfl)) (b₂ _ (by omega)) (b₁ _ (by omega))

end ShortExact

end MathlibExt.EulerCharFinite

end
