/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.KZHolonomy.AlgebraicCurvatureAndBraidPerm
import HeckeTemperleyLieb.BraidGroup
import QOU.Core.LawvereCut
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Constructive `Ψ`-Cocycle Braid Representations, `h`-Adic Jet Cuts, and the Archimedean Comparison

Constructive replacement layer outside `QOU/Transcendental/` for Knizhnik–Zamolodchikov
braid representations and trace observables (owner ruling 2026-11-27, bean `qou-dk7p`):

1. **Constructive `BraidGroup m →* Mˣ` homomorphism (`PsiBraidSystem`,
   `PsiBraidSystem.toBraidRep`):** Packages any monoid-valued generator family `g : Fin m → Mˣ`
   and configuration-indexed witness `ψ : Equiv.Perm (Fin (m + 1)) → M` obeying the
   order-guarded key identity `σ⁻¹ j < σ⁻¹ (j+1) → g j * ψ σ = ψ (s_j σ)` into an Artin braid
   representation `BraidGroup m →* Mˣ` with zero ODEs, zero norms, and zero `ℂ`.
2. **`h`-Adic formal power-series truncation cut (`powerSeriesAdicCut`):** Associates to any
   formal power series `f ∈ R⟦X⟧` over an arbitrary `[CommRing R]` (such as an `h`-adic KZ
   transport or Dyson series) its canonical `AdicCut (PowerSeries R)` with stage polynomials
   `jetStage f n = ∑_{k < n} coeff_k(f) X^k` modulo `Ideal.span {X^n}`. Ultrametric
   locatedness `jetStage f m - jetStage f n ∈ (X^n)` (`n ≤ m`) holds constructively with
   **no non-constructive axiom**.
3. **Archimedean comparison with no axiom (`braidObservable_interval_sound`,
   `braidObservable_withinResolution_of_located`, `braidObservable_unique_of_located`,
   `braidObservable_abs_sub_le`):** ring-valued braid observables `τ : BraidGroup m → R`
   under `E : CutEvaluation R K` are compared by `ev`, by the locatedness of the one
   observable in question, or at a finite resolution. No theorem takes `[Coev E]` (owner
   ruling 2026-11-30, "push coev").
-/

set_option autoImplicit false

namespace KZHolonomy.Constructive

open Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Core.LawvereCut

/-! ## 1. Constructive `Ψ`-cocycle representation of `BraidGroup m` in any monoid -/

/-- Algebraic data producing an Artin braid-group representation in `Mˣ` from the
order-guarded `ψ`-cocycle identity on `Equiv.Perm (Fin (m + 1))`. -/
structure PsiBraidSystem (m : ℕ) (M : Type*) [Monoid M] where
  /-- Unit images of the `m` Artin generators `σ_0, …, σ_{m-1}`. -/
  gen : Fin m → Mˣ
  /-- Reference cocycle values indexed by strand permutations. -/
  psi : Equiv.Perm (Fin (m + 1)) → M
  /-- Invertibility of the identity-permutation anchor `psi 1`. -/
  isUnit_psi_one : IsUnit (psi 1)
  /-- Order-guarded key identity: applying `gen j` when strands `j, j+1` are uncrossed
  advances `psi σ` to `psi (s_j σ)`. -/
  key : ∀ (j : Fin m) (σ : Equiv.Perm (Fin (m + 1))),
    σ⁻¹ j.castSucc < σ⁻¹ j.succ → (gen j : M) * psi σ = psi (adjSwapPerm j * σ)

namespace PsiBraidSystem

variable {m : ℕ} {M : Type*} [Monoid M] (S : PsiBraidSystem m M)

theorem gen_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    S.gen i * S.gen k * S.gen i = S.gen k * S.gen i * S.gen k :=
  Units.ext <| by
    simpa only [Units.val_mul] using
      psi_key_braid (fun j => (S.gen j : M)) S.psi S.isUnit_psi_one S.key i k hk

theorem gen_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    S.gen i * S.gen j = S.gen j * S.gen i :=
  Units.ext <| by
    simpa only [Units.val_mul] using
      psi_key_comm (fun k => (S.gen k : M)) S.psi S.isUnit_psi_one S.key i j h

theorem lift_relators :
    ∀ r ∈ braidRelators m, FreeGroup.lift S.gen r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [S.gen_comm i j hij, mul_inv_cancel_right, mul_inv_cancel]
  · set k : Fin m := ⟨(i : ℕ) + 1, h⟩
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [S.gen_braid i k rfl, mul_inv_cancel]

/-- **Constructive Artin braid representation** `BraidGroup m →* Mˣ` induced by `S`. -/
def toBraidRep : BraidGroup m →* Mˣ :=
  PresentedGroup.toGroup S.lift_relators

@[simp] theorem toBraidRep_σ (j : Fin m) :
    S.toBraidRep (σ j) = S.gen j :=
  PresentedGroup.toGroup.of S.lift_relators

@[simp] theorem toBraidRep_σ_val (j : Fin m) :
    (S.toBraidRep (σ j) : M) = S.gen j :=
  congrArg Units.val (S.toBraidRep_σ j)

end PsiBraidSystem

/-! ## 2. Canonical `h`-adic truncation `AdicCut` on `PowerSeries R` over `[CommRing R]` -/

section PowerSeriesAdicCut

variable {R : Type*} [CommRing R]

/-- The `n`-th finite-jet stage `∑_{k < n} coeff_k(f) X^k` of a formal power series `f ∈ R⟦X⟧`. -/
noncomputable def jetStage (f : PowerSeries R) (n : ℕ) : PowerSeries R :=
  ∑ k ∈ Finset.range n, PowerSeries.C (PowerSeries.coeff k f) * PowerSeries.X ^ k

@[simp] theorem jetStage_zero (f : PowerSeries R) : jetStage f 0 = 0 := by
  simp [jetStage]

theorem jetStage_succ (f : PowerSeries R) (n : ℕ) :
    jetStage f (n + 1) =
      jetStage f n + PowerSeries.C (PowerSeries.coeff n f) * PowerSeries.X ^ n :=
  Finset.sum_range_succ _ n

theorem jetStage_succ_sub_mem (f : PowerSeries R) (n : ℕ) :
    jetStage f (n + 1) - jetStage f n ∈ Ideal.span ({PowerSeries.X ^ n} : Set (PowerSeries R)) := by
  rw [jetStage_succ, add_sub_cancel_left, mul_comm]
  exact Ideal.mul_mem_right _ _ (Ideal.subset_span rfl)

theorem powerSeries_span_X_pow_anti :
    Antitone (fun n : ℕ => Ideal.span ({PowerSeries.X ^ n} : Set (PowerSeries R))) := by
  intro m n hmn
  rw [Ideal.span_singleton_le_span_singleton]
  refine ⟨PowerSeries.X ^ (n - m), ?_⟩
  rw [← pow_add, Nat.add_sub_of_le hmn]

/-- **Canonical `h`-adic cut of a formal power series `f ∈ R⟦X⟧`**, with stage jets
`jetStage f n` modulo `(X^n)`. Locatedness holds constructively without `[Coev E]`. -/
noncomputable def powerSeriesAdicCut (f : PowerSeries R) : AdicCut (PowerSeries R) where
  ideal n := Ideal.span ({PowerSeries.X ^ n} : Set (PowerSeries R))
  ideal_anti := powerSeries_span_X_pow_anti
  stage := jetStage f
  compat := jetStage_succ_sub_mem f

/-- Constructive ultrametric locatedness for `h`-adic series jets: for `n ≤ m`,
`jetStage f m - jetStage f n ∈ (X^n)` with no non-constructive axiom. -/
theorem jetStage_sub_mem_span_X_pow (f : PowerSeries R) {n m : ℕ} (h : n ≤ m) :
    jetStage f m - jetStage f n ∈ Ideal.span ({PowerSeries.X ^ n} : Set (PowerSeries R)) :=
  (powerSeriesAdicCut f).stage_sub_mem h

end PowerSeriesAdicCut

/-! ## 3. Archimedean comparison bridge with no axiom -/

section CoevComparisonBridge

/-- Constructive interval soundness (`ev`) for any ring-valued braid observable `τ : BraidGroup m → R`
under a cut evaluation `E : CutEvaluation R K`: no `[Coev E]` hypothesis is required. -/
theorem braidObservable_interval_sound {m : ℕ} {R K : Type*} [LE K]
    (E : CutEvaluation R K) (τ : BraidGroup m → R)
    (b : BraidGroup m) {lo hi : K}
    (hlo : (E.cut (τ b)).lower lo) (hhi : (E.cut (τ b)).upper hi) :
    lo ≤ hi :=
  (E.cut (τ b)).ev lo hi hlo hhi

/-- A braid observable `τ b` whose cut is located (from an explicit modulus, no axiom) is known
to every positive resolution. Replaces the former `[Coev E]` version (owner ruling
2026-11-30, "push coev"). -/
theorem braidObservable_withinResolution_of_located {m : ℕ} {R K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (E : CutEvaluation R K)
    (τ : BraidGroup m → R) (b : BraidGroup m) (hloc : (E.cut (τ b)).Located) {ε : K}
    (hε : 0 < ε) : (E.cut (τ b)).WithinResolution ε :=
  hloc ε hε

/-- Two `K`-values contained in a located braid-observable cut coincide (no axiom). -/
theorem braidObservable_unique_of_located {m : ℕ} {R K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [DenselyOrdered K] (E : CutEvaluation R K)
    (τ : BraidGroup m → R) (b : BraidGroup m) (hloc : (E.cut (τ b)).Located) {x y : K}
    (hx : (E.cut (τ b)).Contains x) (hy : (E.cut (τ b)).Contains y) :
    x = y :=
  hloc.eq_of_contains hx hy

/-- **Finite-resolution comparison (no axiom):** at resolution `ε`, two values in the cut of a
braid observable differ by at most `ε`. -/
theorem braidObservable_abs_sub_le {m : ℕ} {R K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (E : CutEvaluation R K)
    (τ : BraidGroup m → R) (b : BraidGroup m) {ε : K}
    (hres : (E.cut (τ b)).WithinResolution ε) {x y : K}
    (hx : (E.cut (τ b)).Contains x) (hy : (E.cut (τ b)).Contains y) :
    |x - y| ≤ ε :=
  hres.abs_sub_le hx hy

end CoevComparisonBridge

end KZHolonomy.Constructive
