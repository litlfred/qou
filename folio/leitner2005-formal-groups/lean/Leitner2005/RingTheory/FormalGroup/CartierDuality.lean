import Mathlib.CategoryTheory.Equivalence
import Mathlib.CategoryTheory.Opposites
import Mathlib.Data.Finsupp.Antidiagonal
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Proposition 4.2.7: Cartier Duality Over an Arbitrary Commutative Ring

Ring-first formalisation of **Proposition 4.2.7 (Cartier Duality)** (`prop:cartier-duality`;
Dieudonné 1973 Ch. I, §2, no. 13 (`I.2.13`), with settled **Erratum E4.12**, 2026-11-29;
bean `qou-7645`).

Over **any commutative ring `k`** (`[CommRing k]`, lifting the thesis's `ℚ`-algebra / `𝔽_p`-algebra
restriction), we establish the categorical equivalence

    `cartierDualityEquivalence k : DVPSHopfCat.{u} k ≌ (InfinitesimalCoGroupCat.{u} k)ᵒᵖ`

between:
1. **`DVPSHopfCat k` (Group objects in co-commutative coalgebras with a divided power sequence):**
   Hopf `k`-algebras free as `k`-modules on a multi-index divided-power basis
   `(φ_I)_{I ∈ ι →₀ ℕ}` (`DistMod k ι := (ι →₀ ℕ) →₀ k`) with unit `φ_0`, counit `ε(φ_I) = δ_{I,0}`,
   co-commutative divided-power coproduct `Δ(φ_I) = ∑_{A+B=I} φ_A ⊗ φ_B` (Def. 4.2.6), associative
   multiplication compatible with `(Δ, ε)`, and Hopf antipode `S`, together with `k`-Hopf algebra
   morphisms.
2. **`InfinitesimalCoGroupCat k` (Co-group objects in reduced infinitesimal profinite / linearly
   compact `k`-algebras, Def. 4.1.7):**
   Profinite formal power-series `k`-algebras `ProfSeries k ι := (ι →₀ ℕ) → k` equipped with
   Cauchy multiplication `seriesMul`, unit `seriesOne`, augmentation `aug`, and continuous
   `k`-algebra homomorphisms `comul : R → R ⊗̂_k R` and `coinv : R → R` satisfying co-unitality,
   co-associativity, and the co-group inverse laws, together with continuous co-group `k`-algebra
   homomorphisms `R' → R` (so `(InfinitesimalCoGroupCat k)ᵒᵖ` is the category of formal groups).

We also formalise **Erratum E4.12** (`dvpsCoprod_cocomm` and `isCoComm_iff_isCommMul`): the
divided-power coproduct on `DistMod k ι` is unconditionally co-commutative, whereas a profinite
co-group object `R` is co-commutative if and only if the dual DVPS Hopf multiplication on `R^{*c}`
is commutative.

-- Ref: [dieudonne1973] J. Dieudonné, Introduction to the Theory of Formal Groups, M. Dekker 1973, I.2.13.
-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 4.2.7 & Erratum E4.12.
-/

namespace FormalGroup.CartierDuality

open CategoryTheory Opposite

universe u v

/-- Multi-indices with finite support on a coordinate set `ι`. -/
abbrev Idx (ι : Type u) : Type u := ι →₀ ℕ

/-- Discrete free `k`-module on the divided-power basis `(φ_I)_{I ∈ ι →₀ ℕ}`. -/
abbrev DistMod (k : Type v) [CommRing k] (ι : Type u) : Type (max u v) := Idx ι →₀ k

/-- Tensor square `U ⊗_k U` of the discrete divided-power module. -/
abbrev DistMod2 (k : Type v) [CommRing k] (ι : Type u) : Type (max u v) := (Idx ι × Idx ι) →₀ k

/-- Reduced infinitesimal profinite (linearly compact) formal power-series `k`-algebra `k[[x_i]]`. -/
abbrev ProfSeries (k : Type v) (ι : Type u) : Type (max u v) := Idx ι → k

/-- Completed tensor square `R ⊗̂_k R ≅ k[[x_i, y_i]]`. -/
abbrev ProfSeries2 (k : Type v) (ι : Type u) : Type (max u v) := (Idx ι × Idx ι) → k

/-- Completed tensor cube `R ⊗̂_k R ⊗̂_k R`. -/
abbrev ProfSeries3 (k : Type v) (ι : Type u) : Type (max u v) := (Idx ι × Idx ι × Idx ι) → k

section BasicOperations

variable {k : Type v} [CommRing k] {ι : Type u} [DecidableEq ι]

/-- Basis element `φ_I` of `DistMod k ι`. -/
noncomputable def dpBasis (I : Idx ι) : DistMod k ι := Finsupp.single I 1

/-- Counit `ε(∑ c_I φ_I) = c_0`. -/
def counitDist (μ : DistMod k ι) : k := μ 0

/-- Divided-power coproduct `Δ(φ_I) = ∑_{(A,B) ∈ antidiagonal I} φ_A ⊗ φ_B` (Def. 4.2.6.2). -/
noncomputable def dvpsCoprod (μ : DistMod k ι) : DistMod2 k ι :=
  μ.sum fun I c => ∑ p ∈ Finset.antidiagonal I, Finsupp.single p c

/-- Monomial indicator series `X^J` in `ProfSeries k ι`. -/
noncomputable def indicator (J : Idx ι) : ProfSeries k ι :=
  by classical exact fun I => if I = J then 1 else 0

/-- Unit formal power series `1`. -/
noncomputable def seriesOne : ProfSeries k ι := indicator 0

/-- Augmentation `η(f) = f(0)`. -/
def aug (f : ProfSeries k ι) : k := f 0

/-- Scalar multiple of a formal power series. -/
def seriesScale (r : k) (f : ProfSeries k ι) : ProfSeries k ι := fun I => r * f I

/-- Cauchy multiplication `(f · g)_I = ∑_{A+B=I} f_A g_B` on `ProfSeries k ι`. -/
noncomputable def seriesMul (f g : ProfSeries k ι) : ProfSeries k ι :=
  fun I => ∑ p ∈ Finset.antidiagonal I, f p.1 * g p.2

/-- Unit formal power series `1` in `R ⊗̂_k R`. -/
noncomputable def series2One : ProfSeries2 k ι :=
  by classical exact fun p => if p.1 = 0 ∧ p.2 = 0 then 1 else 0

/-- Cauchy multiplication on `R ⊗̂_k R`. -/
noncomputable def series2Mul (F G : ProfSeries2 k ι) : ProfSeries2 k ι :=
  fun p => ∑ a ∈ Finset.antidiagonal p.1, ∑ b ∈ Finset.antidiagonal p.2,
    F (a.1, b.1) * G (a.2, b.2)

/-- Completed multiplication map `m_R : R ⊗̂_k R → R`, `(m_R F)_I = ∑_{A+B=I} F_{(A,B)}`. -/
noncomputable def seriesFoldMul (F : ProfSeries2 k ι) : ProfSeries k ι :=
  fun I => ∑ p ∈ Finset.antidiagonal I, F p

/-- Exterior tensor product `f ⊗̂ g` in `ProfSeries2 k ι`. -/
def seriesTensor (f g : ProfSeries k ι) : ProfSeries2 k ι :=
  fun p => f p.1 * g p.2

/-- Continuous duality pairing `⟨μ, f⟩ = ∑_I μ_I f_I`. -/
def pair {ι₀ : Type u} (μ : DistMod k ι₀) (f : ProfSeries k ι₀) : k :=
  μ.sum fun I c => c * f I

/-- Continuous duality pairing on tensor squares. -/
def pair2 {ι₀ : Type u} (Θ : DistMod2 k ι₀) (F : ProfSeries2 k ι₀) : k :=
  Θ.sum fun p c => c * F p

@[simp]
lemma pair_zero {ι₀ : Type u} (f : ProfSeries k ι₀) : pair (0 : DistMod k ι₀) f = 0 := by
  simp [pair]

@[simp]
lemma pair_single {ι₀ : Type u} (I : Idx ι₀) (c : k) (f : ProfSeries k ι₀) :
    pair (Finsupp.single I c) f = c * f I := by
  simp [pair]

@[simp]
lemma pair_dpBasis (I : Idx ι) (f : ProfSeries k ι) :
    pair (dpBasis (k := k) I) f = f I := by
  simp [dpBasis]

lemma pair_add {ι₀ : Type u} (μ ν : DistMod k ι₀) (f : ProfSeries k ι₀) :
    pair (μ + ν) f = pair μ f + pair ν f :=
  Finsupp.sum_add_index' (fun _ => zero_mul _) (fun _ _ _ => add_mul _ _ _)

lemma pair_smul {ι₀ : Type u} (r : k) (μ : DistMod k ι₀) (f : ProfSeries k ι₀) :
    pair (r • μ) f = r * pair μ f := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp
  | add μ₁ μ₂ ih₁ ih₂ => rw [smul_add, pair_add, ih₁, ih₂, pair_add, mul_add]
  | single I c => simp [mul_assoc]

lemma pair_sum {α : Type*} {ι₀ : Type u} (s : Finset α) (g : α → DistMod k ι₀)
    (f : ProfSeries k ι₀) :
    pair (∑ a ∈ s, g a) f = ∑ a ∈ s, pair (g a) f := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => rw [Finset.sum_insert ha, pair_add, ih, Finset.sum_insert ha]

@[simp]
lemma pair2_zero {ι₀ : Type u} (F : ProfSeries2 k ι₀) : pair2 (0 : DistMod2 k ι₀) F = 0 := by
  simp [pair2]

@[simp]
lemma pair2_single {ι₀ : Type u} (p : Idx ι₀ × Idx ι₀) (c : k) (F : ProfSeries2 k ι₀) :
    pair2 (Finsupp.single p c) F = c * F p := by
  simp [pair2]

lemma pair2_add {ι₀ : Type u} (Θ₁ Θ₂ : DistMod2 k ι₀) (F : ProfSeries2 k ι₀) :
    pair2 (Θ₁ + Θ₂) F = pair2 Θ₁ F + pair2 Θ₂ F :=
  Finsupp.sum_add_index' (fun _ => zero_mul _) (fun _ _ _ => add_mul _ _ _)

lemma pair2_smul {ι₀ : Type u} (r : k) (Θ : DistMod2 k ι₀) (F : ProfSeries2 k ι₀) :
    pair2 (r • Θ) F = r * pair2 Θ F := by
  classical
  induction Θ using Finsupp.induction_linear with
  | zero => simp
  | add Θ₁ Θ₂ ih₁ ih₂ => rw [smul_add, pair2_add, ih₁, ih₂, pair2_add, mul_add]
  | single p c => simp [mul_assoc]

lemma pair2_sum {α : Type*} {ι₀ : Type u} (s : Finset α) (g : α → DistMod2 k ι₀)
    (F : ProfSeries2 k ι₀) :
    pair2 (∑ a ∈ s, g a) F = ∑ a ∈ s, pair2 (g a) F := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => rw [Finset.sum_insert ha, pair2_add, ih, Finset.sum_insert ha]

@[simp]
lemma pair_indicator (μ : DistMod k ι) (J : Idx ι) :
    pair μ (indicator J) = μ J := by
  classical
  unfold pair indicator
  simp only [mul_ite, mul_one, mul_zero]
  rw [Finsupp.sum_ite_eq']
  split_ifs with h
  · rfl
  · exact (Finsupp.notMem_support_iff.mp h).symm

/-- Continuous linear functionals on `ProfSeries k ι` are uniquely determined by pairing. -/
theorem ext_pair {μ ν : DistMod k ι} (h : ∀ f : ProfSeries k ι, pair μ f = pair ν f) :
    μ = ν :=
  Finsupp.ext fun J => by simpa only [pair_indicator] using h (indicator J)

/-- Formal power series are uniquely determined by pairing against divided-power basis elements. -/
theorem ext_series {f g : ProfSeries k ι} (h : ∀ μ : DistMod k ι, pair μ f = pair μ g) :
    f = g :=
  funext fun I => by simpa only [pair_dpBasis] using h (dpBasis I)

@[simp]
lemma pair_seriesOne (μ : DistMod k ι) : pair μ seriesOne = counitDist μ :=
  pair_indicator μ 0

lemma seriesMul_indicator (M₁ M₂ : Idx ι) :
    seriesMul (indicator (k := k) M₁) (indicator M₂) = indicator (M₁ + M₂) := by
  classical
  funext M
  unfold seriesMul indicator
  by_cases hM : M = M₁ + M₂
  · rw [if_pos hM, Finset.sum_eq_single (M₁, M₂)]
    · simp
    · intro p _ hp
      by_cases h1 : p.1 = M₁
      · have h2 : p.2 ≠ M₂ := fun h2 => hp (Prod.ext h1 h2)
        simp [h1, h2]
      · simp [h1]
    · intro hnot
      exact absurd (Finset.mem_antidiagonal.mpr hM.symm) hnot
  · rw [if_neg hM]
    refine Finset.sum_eq_zero fun p hp => ?_
    have hsum : p.1 + p.2 = M := Finset.mem_antidiagonal.mp hp
    by_cases h1 : p.1 = M₁
    · have h2 : p.2 ≠ M₂ := fun h2 => hM (by rw [← hsum, h1, h2])
      simp [h1, h2]
    · simp [h1]

/-- Cauchy multiplication on `ProfSeries k ι` is commutative. -/
theorem seriesMul_comm (f g : ProfSeries k ι) : seriesMul f g = seriesMul g f := by
  funext I
  unfold seriesMul
  refine Finset.sum_bij' (fun p _ => (p.2, p.1)) (fun p _ => (p.2, p.1)) ?_ ?_ ?_ ?_ ?_
  · intro p hp
    exact Finset.mem_antidiagonal.mpr ((add_comm p.2 p.1).trans (Finset.mem_antidiagonal.mp hp))
  · intro p hp
    exact Finset.mem_antidiagonal.mpr ((add_comm p.2 p.1).trans (Finset.mem_antidiagonal.mp hp))
  · intro p _; rfl
  · intro p _; rfl
  · intro p _; exact mul_comm (f p.1) (g p.2)

/-- Cauchy multiplication on `ProfSeries k ι` has `seriesOne` as left identity. -/
theorem seriesOne_mul (f : ProfSeries k ι) : seriesMul seriesOne f = f := by
  classical
  funext I
  unfold seriesMul seriesOne indicator
  rw [Finset.sum_eq_single (0, I)]
  · dsimp; rw [one_mul]
  · intro p hp hne
    have hsum : p.1 + p.2 = I := Finset.mem_antidiagonal.mp hp
    by_cases h0 : p.1 = 0
    · exfalso; apply hne; apply Prod.ext h0; rw [h0, zero_add] at hsum; exact hsum
    · simp [h0]
  · intro hnot
    exact absurd (Finset.mem_antidiagonal.mpr (zero_add I)) hnot

/-- Cauchy multiplication on `ProfSeries k ι` has `seriesOne` as right identity. -/
theorem mul_seriesOne (f : ProfSeries k ι) : seriesMul f seriesOne = f := by
  rw [seriesMul_comm, seriesOne_mul]

/-- Cauchy multiplication on `ProfSeries k ι` is associative. -/
theorem seriesMul_assoc (f g h : ProfSeries k ι) :
    seriesMul (seriesMul f g) h = seriesMul f (seriesMul g h) := by
  funext I
  dsimp only [seriesMul]
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [← Finset.sum_sigma (Finset.antidiagonal I) (fun p => Finset.antidiagonal p.1)
        (fun x => f x.2.1 * g x.2.2 * h x.1.2),
      ← Finset.sum_sigma (Finset.antidiagonal I) (fun p => Finset.antidiagonal p.2)
        (fun y => f y.1.1 * (g y.2.1 * h y.2.2))]
  refine Finset.sum_bij'
    (fun x _ => ⟨(x.2.1, x.2.2 + x.1.2), (x.2.2, x.1.2)⟩)
    (fun y _ => ⟨(y.1.1 + y.2.1, y.2.2), (y.1.1, y.2.1)⟩)
    ?_ ?_ ?_ ?_ ?_
  · intro x hx
    rcases Finset.mem_sigma.mp hx with ⟨hx1, hx2⟩
    have h1 : x.1.1 + x.1.2 = I := Finset.mem_antidiagonal.mp hx1
    have h2 : x.2.1 + x.2.2 = x.1.1 := Finset.mem_antidiagonal.mp hx2
    refine Finset.mem_sigma.mpr ⟨Finset.mem_antidiagonal.mpr ?_, Finset.mem_antidiagonal.mpr rfl⟩
    rw [← add_assoc, h2, h1]
  · intro y hy
    rcases Finset.mem_sigma.mp hy with ⟨hy1, hy2⟩
    have h1 : y.1.1 + y.1.2 = I := Finset.mem_antidiagonal.mp hy1
    have h2 : y.2.1 + y.2.2 = y.1.2 := Finset.mem_antidiagonal.mp hy2
    refine Finset.mem_sigma.mpr ⟨Finset.mem_antidiagonal.mpr ?_, Finset.mem_antidiagonal.mpr rfl⟩
    rw [add_assoc, h2, h1]
  · intro x hx
    rcases x with ⟨⟨ab, c⟩, ⟨a, b⟩⟩
    have hab : a + b = ab := Finset.mem_antidiagonal.mp (Finset.mem_sigma.mp hx).2
    simp [hab]
  · intro y hy
    rcases y with ⟨⟨a, bc⟩, ⟨b, c⟩⟩
    have hbc : b + c = bc := Finset.mem_antidiagonal.mp (Finset.mem_sigma.mp hy).2
    simp [hbc]
  · intro x _
    exact mul_assoc (f x.2.1) (g x.2.2) (h x.1.2)

@[simp]
lemma dvpsCoprod_apply (μ : DistMod k ι) (p : Idx ι × Idx ι) :
    dvpsCoprod μ p = μ (p.1 + p.2) := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp [dvpsCoprod]
  | add μ₁ μ₂ ih₁ ih₂ =>
    unfold dvpsCoprod at ih₁ ih₂ ⊢
    rw [Finsupp.sum_add_index' (fun _ => by simp)
      (fun I c₁ c₂ => by simp_rw [Finsupp.single_add, Finset.sum_add_distrib]),
      Finsupp.add_apply, ih₁, ih₂, Finsupp.add_apply]
  | single I c =>
    unfold dvpsCoprod
    rw [Finsupp.sum_single_index (by simp), Finsupp.finset_sum_apply]
    simp_rw [Finsupp.single_apply]
    by_cases hp : p.1 + p.2 = I
    · rw [Finset.sum_eq_single p]
      · simp [hp]
      · intro q _ hqp; exact if_neg hqp
      · intro hnot; exact absurd (Finset.mem_antidiagonal.mpr hp) hnot
    · rw [if_neg (Ne.symm hp)]
      refine Finset.sum_eq_zero fun q hq => ?_
      have hqp : q ≠ p := fun h => hp (h ▸ Finset.mem_antidiagonal.mp hq)
      exact if_neg hqp

/-- **Erratum E4.12 (DVPS side):** The divided-power coproduct on `DistMod k ι` is unconditionally
co-commutative (`τ(Δ(μ)) = Δ(μ)`). -/
theorem dvpsCoprod_cocomm (μ : DistMod k ι) (A B : Idx ι) :
    dvpsCoprod μ (B, A) = dvpsCoprod μ (A, B) := by
  rw [dvpsCoprod_apply, dvpsCoprod_apply, add_comm]

/-- Fundamental duality between divided-power coproduct and Cauchy power-series multiplication:
`⟨Δ(μ), f ⊗̂ g⟩ = ⟨μ, f · g⟩`. -/
theorem pair2_dvpsCoprod (μ : DistMod k ι) (f g : ProfSeries k ι) :
    pair2 (dvpsCoprod μ) (seriesTensor f g) = pair μ (seriesMul f g) := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp [dvpsCoprod]
  | add μ₁ μ₂ ih₁ ih₂ =>
    have hadd : dvpsCoprod (μ₁ + μ₂) = dvpsCoprod μ₁ + dvpsCoprod μ₂ := by
      ext p; simp [dvpsCoprod_apply]
    rw [hadd, pair2_add, ih₁, ih₂, pair_add]
  | single I c =>
    have hsingle : dvpsCoprod (Finsupp.single I c) =
        ∑ p ∈ Finset.antidiagonal I, Finsupp.single p c := by
      unfold dvpsCoprod
      exact Finsupp.sum_single_index (by simp)
    rw [hsingle, pair2_sum, pair_single]
    unfold seriesMul seriesTensor
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [pair2_single]

end BasicOperations

/-! ### Bilinear & Linear-Compact Kernel Operations -/

section KernelOperations

variable {k : Type v} [CommRing k]

/-- Exterior tensor product `μ ⊠ ν` of discrete distributions. -/
noncomputable def tensorDist {ι₁ ι₂ : Type u} (μ : DistMod k ι₁) (ν : DistMod k ι₂) :
    (Idx ι₁ × Idx ι₂) →₀ k :=
  μ.sum fun A a => ν.sum fun B b => Finsupp.single (A, B) (a * b)

@[simp]
lemma tensorDist_zero_left {ι₁ ι₂ : Type u} (ν : DistMod k ι₂) :
    tensorDist (0 : DistMod k ι₁) ν = 0 := by simp [tensorDist]

@[simp]
lemma tensorDist_zero_right {ι₁ ι₂ : Type u} (μ : DistMod k ι₁) :
    tensorDist μ (0 : DistMod k ι₂) = 0 := by simp [tensorDist]

@[simp]
lemma tensorDist_single_single {ι₁ ι₂ : Type u} (A : Idx ι₁) (a : k) (B : Idx ι₂) (b : k) :
    tensorDist (Finsupp.single A a) (Finsupp.single B b) = Finsupp.single (A, B) (a * b) := by
  simp [tensorDist]

lemma tensorDist_apply {ι₁ ι₂ : Type u} [DecidableEq ι₁] [DecidableEq ι₂]
    (μ : DistMod k ι₁) (ν : DistMod k ι₂) (p : Idx ι₁ × Idx ι₂) :
    tensorDist μ ν p = μ p.1 * ν p.2 := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp
  | add μ₁ μ₂ ih₁ ih₂ =>
    have h : tensorDist (μ₁ + μ₂) ν = tensorDist μ₁ ν + tensorDist μ₂ ν :=
      Finsupp.sum_add_index' (fun _ => by simp)
        (fun A a₁ a₂ => by
          rw [← Finsupp.sum_add]
          refine Finsupp.sum_congr fun B b => ?_
          rw [add_mul, Finsupp.single_add])
    rw [h, Finsupp.add_apply, ih₁, ih₂, Finsupp.add_apply, add_mul]
  | single A a =>
    induction ν using Finsupp.induction_linear with
    | zero => simp
    | add ν₁ ν₂ ihv₁ ihv₂ =>
      have h : tensorDist (Finsupp.single A a) (ν₁ + ν₂) =
          tensorDist (Finsupp.single A a) ν₁ + tensorDist (Finsupp.single A a) ν₂ := by
        unfold tensorDist
        rw [Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
          Finsupp.sum_single_index (by simp)]
        exact Finsupp.sum_add_index' (fun _ => by simp)
          (fun B b₁ b₂ => by rw [mul_add, Finsupp.single_add])
      rw [h, Finsupp.add_apply, ihv₁, ihv₂, Finsupp.add_apply, mul_add]
    | single B b =>
      rw [tensorDist_single_single]
      simp only [Finsupp.single_apply, Prod.ext_iff]
      by_cases hA : A = p.1
      · by_cases hB : B = p.2 <;> simp [hA, hB]
      · simp [hA]

lemma pair2_tensorDist {ι : Type u} [DecidableEq ι]
    (μ ν : DistMod k ι) (f g : ProfSeries k ι) :
    pair2 (tensorDist μ ν) (seriesTensor f g) = pair μ f * pair ν g := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp
  | add μ₁ μ₂ ih₁ ih₂ =>
    have h : tensorDist (μ₁ + μ₂) ν = tensorDist μ₁ ν + tensorDist μ₂ ν := by
      ext p; simp [tensorDist_apply, add_mul]
    rw [h, pair2_add, ih₁, ih₂, pair_add, add_mul]
  | single A a =>
    induction ν using Finsupp.induction_linear with
    | zero => simp
    | add ν₁ ν₂ ihv₁ ihv₂ =>
      have h : tensorDist (Finsupp.single A a) (ν₁ + ν₂) =
          tensorDist (Finsupp.single A a) ν₁ + tensorDist (Finsupp.single A a) ν₂ := by
        ext p; simp [tensorDist_apply, mul_add]
      rw [h, pair2_add, ihv₁, ihv₂, pair_add, mul_add]
    | single B b =>
      rw [tensorDist_single_single, pair2_single, pair_single, pair_single]
      unfold seriesTensor
      ring

/-- Discrete pushforward `Φ_K : DistMod k ι → DistMod k ι'` transpose to `f' ↦ (I ↦ ⟨K I, f'⟩)`. -/
noncomputable def pushDist {ι ι' : Type u} (K : Idx ι → DistMod k ι') (μ : DistMod k ι) :
    DistMod k ι' :=
  μ.sum fun I a => a • K I

@[simp]
lemma pushDist_zero {ι ι' : Type u} (K : Idx ι → DistMod k ι') :
    pushDist K (0 : DistMod k ι) = 0 := by simp [pushDist]

@[simp]
lemma pushDist_dpBasis {ι ι' : Type u} [DecidableEq ι] (K : Idx ι → DistMod k ι') (I : Idx ι) :
    pushDist K (dpBasis I) = K I := by
  simp [pushDist, dpBasis]

lemma pushDist_add {ι ι' : Type u} (K : Idx ι → DistMod k ι') (μ ν : DistMod k ι) :
    pushDist K (μ + ν) = pushDist K μ + pushDist K ν :=
  Finsupp.sum_add_index' (fun _ => zero_smul _ _) (fun _ _ _ => add_smul _ _ _)

lemma pushDist_smul {ι ι' : Type u} (K : Idx ι → DistMod k ι') (r : k) (μ : DistMod k ι) :
    pushDist K (r • μ) = r • pushDist K μ := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp
  | add μ₁ μ₂ ih₁ ih₂ => rw [smul_add, pushDist_add, ih₁, ih₂, pushDist_add, smul_add]
  | single I a =>
    unfold pushDist
    rw [Finsupp.smul_single, smul_eq_mul, Finsupp.sum_single_index (by simp),
      Finsupp.sum_single_index (by simp), mul_smul]

lemma pushDist_sum {α : Type*} {ι ι' : Type u} (K : Idx ι → DistMod k ι')
    (s : Finset α) (g : α → DistMod k ι) :
    pushDist K (∑ a ∈ s, g a) = ∑ a ∈ s, pushDist K (g a) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => rw [Finset.sum_insert ha, pushDist_add, ih, Finset.sum_insert ha]

/-- Adjointness of `pushDist K` and continuous pullback `f' ↦ (I ↦ ⟨K I, f'⟩)`. -/
theorem pair_pushDist {ι ι' : Type u} (K : Idx ι → DistMod k ι')
    (μ : DistMod k ι) (f' : ProfSeries k ι') :
    pair (pushDist K μ) f' = pair μ (fun I => pair (K I) f') := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp
  | add μ₁ μ₂ ih₁ ih₂ => rw [pushDist_add, pair_add, ih₁, ih₂, pair_add]
  | single I a =>
    unfold pushDist
    rw [Finsupp.sum_single_index (by simp), pair_smul, pair_single]

lemma pushDist_comp {ι₁ ι₂ ι₃ : Type u} [DecidableEq ι₃]
    (K₂ : Idx ι₂ → DistMod k ι₃) (K₁ : Idx ι₁ → DistMod k ι₂) (μ : DistMod k ι₁) :
    pushDist K₂ (pushDist K₁ μ) = pushDist (fun I => pushDist K₂ (K₁ I)) μ := by
  refine ext_pair fun f₃ => ?_
  rw [pair_pushDist, pair_pushDist, pair_pushDist]
  congr 1; funext I
  exact (pair_pushDist K₂ (K₁ I) f₃).symm

/-- Tensor pushforward `Φ_K ⊗ Φ_K : DistMod2 k ι → DistMod2 k ι'`. -/
noncomputable def pushDist2 {ι ι' : Type u} (K : Idx ι → DistMod k ι') (Θ : DistMod2 k ι) :
    DistMod2 k ι' :=
  Θ.sum fun p a => a • tensorDist (K p.1) (K p.2)

/-- Bilinear multiplication on `DistMod k ι` defined by structure-constant kernel `c`. -/
noncomputable def mulDist {ι : Type u} (c : Idx ι → Idx ι → DistMod k ι)
    (μ ν : DistMod k ι) : DistMod k ι :=
  μ.sum fun A a => ν.sum fun B b => (a * b) • c A B

@[simp]
lemma mulDist_dpBasis {ι : Type u} [DecidableEq ι] (c : Idx ι → Idx ι → DistMod k ι)
    (A B : Idx ι) :
    mulDist c (dpBasis A) (dpBasis B) = c A B := by
  simp [mulDist, dpBasis]

lemma mulDist_eq_pushDist_left {ι : Type u} [DecidableEq ι] (c : Idx ι → Idx ι → DistMod k ι)
    (μ : DistMod k ι) (B : Idx ι) :
    mulDist c μ (dpBasis B) = pushDist (fun A => c A B) μ := by
  simp [mulDist, pushDist, dpBasis]

lemma mulDist_eq_pushDist_right {ι : Type u} [DecidableEq ι] (c : Idx ι → Idx ι → DistMod k ι)
    (A : Idx ι) (ν : DistMod k ι) :
    mulDist c (dpBasis A) ν = pushDist (fun B => c A B) ν := by
  simp [mulDist, pushDist, dpBasis]

lemma pair_mulDist {ι : Type u} (c : Idx ι → Idx ι → DistMod k ι)
    (μ ν : DistMod k ι) (f : ProfSeries k ι) :
    pair (mulDist c μ ν) f = pair2 (tensorDist μ ν) (fun p => pair (c p.1 p.2) f) := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => simp [mulDist]
  | add μ₁ μ₂ ih₁ ih₂ =>
    have hL : mulDist c (μ₁ + μ₂) ν = mulDist c μ₁ ν + mulDist c μ₂ ν :=
      Finsupp.sum_add_index' (fun _ => by simp)
        (fun A a₁ a₂ => by
          rw [← Finsupp.sum_add]
          exact Finsupp.sum_congr fun B b => by rw [add_mul, add_smul])
    have hR : tensorDist (μ₁ + μ₂) ν = tensorDist μ₁ ν + tensorDist μ₂ ν :=
      Finsupp.sum_add_index' (fun _ => by simp)
        (fun A a₁ a₂ => by
          rw [← Finsupp.sum_add]
          exact Finsupp.sum_congr fun B b => by rw [add_mul, Finsupp.single_add])
    rw [hL, pair_add, ih₁, ih₂, hR, pair2_add]
  | single A a =>
    induction ν using Finsupp.induction_linear with
    | zero => simp [mulDist]
    | add ν₁ ν₂ ihv₁ ihv₂ =>
      have hL : mulDist c (Finsupp.single A a) (ν₁ + ν₂) =
          mulDist c (Finsupp.single A a) ν₁ + mulDist c (Finsupp.single A a) ν₂ := by
        unfold mulDist
        rw [Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
          Finsupp.sum_single_index (by simp)]
        exact Finsupp.sum_add_index' (fun _ => by simp)
          (fun B b₁ b₂ => by rw [mul_add, add_smul])
      have hR : tensorDist (Finsupp.single A a) (ν₁ + ν₂) =
          tensorDist (Finsupp.single A a) ν₁ + tensorDist (Finsupp.single A a) ν₂ := by
        unfold tensorDist
        rw [Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
          Finsupp.sum_single_index (by simp)]
        exact Finsupp.sum_add_index' (fun _ => by simp)
          (fun B b₁ b₂ => by rw [mul_add, Finsupp.single_add])
      rw [hL, pair_add, ihv₁, ihv₂, hR, pair2_add]
    | single B b =>
      unfold mulDist
      rw [Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
        pair_smul, tensorDist_single_single, pair2_single]

/-- Tensor-square algebra multiplication on `DistMod2 k ι`. -/
noncomputable def mulDist2 {ι : Type u} (c : Idx ι → Idx ι → DistMod k ι)
    (Θ₁ Θ₂ : DistMod2 k ι) : DistMod2 k ι :=
  Θ₁.sum fun p a => Θ₂.sum fun q b => (a * b) • tensorDist (c p.1 q.1) (c p.2 q.2)

lemma mulDist2_dvpsCoprod_dpBasis {ι : Type u} [DecidableEq ι]
    (c : Idx ι → Idx ι → DistMod k ι) (A B : Idx ι) :
    mulDist2 c (dvpsCoprod (dpBasis A)) (dvpsCoprod (dpBasis B)) =
      ∑ p ∈ Finset.antidiagonal A, ∑ q ∈ Finset.antidiagonal B,
        tensorDist (c p.1 q.1) (c p.2 q.2) := by
  classical
  have hdvps : ∀ I : Idx ι,
      dvpsCoprod (dpBasis (k := k) I) = ∑ p ∈ Finset.antidiagonal I, Finsupp.single p (1 : k) := by
    intro I; unfold dvpsCoprod dpBasis
    exact Finsupp.sum_single_index (by simp)
  rw [hdvps A, hdvps B]
  have hbilinL : ∀ (s : Finset (Idx ι × Idx ι)) (Θ₂ : DistMod2 k ι),
      (∀ x ∈ s, ∀ y ∈ s, x ≠ y → Disjoint (Finsupp.single x (1 : k)).support
        (Finsupp.single y (1 : k)).support) → True := fun _ _ _ => trivial
  clear hbilinL
  have haddL : ∀ Θ₁ Θ₁' Θ₂ : DistMod2 k ι,
      mulDist2 c (Θ₁ + Θ₁') Θ₂ = mulDist2 c Θ₁ Θ₂ + mulDist2 c Θ₁' Θ₂ :=
    fun Θ₁ Θ₁' Θ₂ => Finsupp.sum_add_index' (fun _ => by simp)
      (fun p a₁ a₂ => by
        rw [← Finsupp.sum_add]
        exact Finsupp.sum_congr fun q b => by rw [add_mul, add_smul])
  have haddR : ∀ (p : Idx ι × Idx ι) (Θ₂ Θ₂' : DistMod2 k ι),
      mulDist2 c (Finsupp.single p 1) (Θ₂ + Θ₂') =
        mulDist2 c (Finsupp.single p 1) Θ₂ + mulDist2 c (Finsupp.single p 1) Θ₂' := by
    intro p Θ₂ Θ₂'
    unfold mulDist2
    rw [Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
      Finsupp.sum_single_index (by simp)]
    exact Finsupp.sum_add_index' (fun _ => by simp)
      (fun q b₁ b₂ => by rw [mul_add, add_smul])
  have hsumL : ∀ (s : Finset (Idx ι × Idx ι)) (Θ₂ : DistMod2 k ι),
      mulDist2 c (∑ p ∈ s, Finsupp.single p (1 : k)) Θ₂ =
        ∑ p ∈ s, mulDist2 c (Finsupp.single p (1 : k)) Θ₂ := by
    intro s Θ₂
    induction s using Finset.induction_on with
    | empty => simp [mulDist2]
    | @insert p s hp ih => rw [Finset.sum_insert hp, haddL, ih, Finset.sum_insert hp]
  have hsumR : ∀ (p : Idx ι × Idx ι) (t : Finset (Idx ι × Idx ι)),
      mulDist2 c (Finsupp.single p (1 : k)) (∑ q ∈ t, Finsupp.single q (1 : k)) =
        ∑ q ∈ t, tensorDist (c p.1 q.1) (c p.2 q.2) := by
    intro p t
    induction t using Finset.induction_on with
    | empty => simp [mulDist2]
    | @insert q t hq ih =>
      rw [Finset.sum_insert hq, haddR, ih, Finset.sum_insert hq]
      congr 1
      unfold mulDist2
      rw [Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
        mul_one, one_smul]
  rw [hsumL]
  exact Finset.sum_congr rfl fun p _ => hsumR p (Finset.antidiagonal B)

/-- Continuous action `(comul ⊗̂ id) : R ⊗̂ R → R ⊗̂ R ⊗̂ R` determined by kernel `C`. -/
def comulLeft3 {ι : Type u} (C : Idx ι → Idx ι → DistMod k ι)
    (F : ProfSeries2 k ι) : ProfSeries3 k ι :=
  fun t => pair (C t.1 t.2.1) (fun M => F (M, t.2.2))

/-- Continuous action `(id ⊗̂ comul) : R ⊗̂ R → R ⊗̂ R ⊗̂ R` determined by kernel `C`. -/
def comulRight3 {ι : Type u} (C : Idx ι → Idx ι → DistMod k ι)
    (F : ProfSeries2 k ι) : ProfSeries3 k ι :=
  fun t => pair (C t.2.1 t.2.2) (fun N => F (t.1, N))

/-- Continuous action `(ψ ⊗̂ id) : R ⊗̂ R → R ⊗̂ R` determined by kernel `K`. -/
def mapFirst2 {ι : Type u} (K : Idx ι → DistMod k ι) (F : ProfSeries2 k ι) : ProfSeries2 k ι :=
  fun p => pair (K p.1) (fun M => F (M, p.2))

/-- Continuous action `(id ⊗̂ ψ) : R ⊗̂ R → R ⊗̂ R` determined by kernel `K`. -/
def mapSecond2 {ι : Type u} (K : Idx ι → DistMod k ι) (F : ProfSeries2 k ι) : ProfSeries2 k ι :=
  fun p => pair (K p.2) (fun N => F (p.1, N))

/-- Continuous diagonal tensor action `(ψ ⊗̂ ψ) : R' ⊗̂ R' → R ⊗̂ R` determined by kernel `K`. -/
noncomputable def mapBoth2 {ι ι' : Type u} (K : Idx ι → DistMod k ι')
    (F' : ProfSeries2 k ι') : ProfSeries2 k ι :=
  fun p => pair2 (tensorDist (K p.1) (K p.2)) F'

end KernelOperations

/-! ### Category 1: DVPS Hopf `k`-Algebras (`DVPSHopfCat k`) -/

/-- A group object in co-commutative coalgebras with a divided power sequence (`Def. 4.2.6` &
`Prop. 4.2.7` / Erratum E4.12): a Hopf `k`-algebra free on `(φ_I)_{I ∈ ι →₀ ℕ}` with unit `φ_0`,
counit `ε(φ_I) = δ_{I,0}`, divided-power coproduct `Δ(φ_I) = ∑_{A+B=I} φ_A ⊗ φ_B`, structure-constant
multiplication `φ_A · φ_B = c(A, B)`, and Hopf antipode `S(φ_I) = s(I)`. -/
structure DVPSHopfCat (k : Type v) [CommRing k] : Type (max (u + 1) v) where
  /-- Indexing set of formal coordinates. -/
  IdxType : Type u
  /-- Coordinate decidable equality for multi-index antidiagonals. -/
  [decIdx : DecidableEq IdxType]
  /-- Multiplication structure constants `φ_A · φ_B = mulCoeff A B`. -/
  mulCoeff : Idx IdxType → Idx IdxType → DistMod k IdxType
  /-- Hopf antipode coefficients `S(φ_I) = antipodeCoeff I`. -/
  antipodeCoeff : Idx IdxType → DistMod k IdxType
  /-- Left unit law `φ_0 · φ_B = φ_B`. -/
  one_mul_basis : ∀ B : Idx IdxType, mulCoeff 0 B = dpBasis B
  /-- Right unit law `φ_A · φ_0 = φ_A`. -/
  mul_one_basis : ∀ A : Idx IdxType, mulCoeff A 0 = dpBasis A
  /-- Associativity `(φ_A · φ_B) · φ_D = φ_A · (φ_B · φ_D)`. -/
  mul_assoc_basis : ∀ A B D : Idx IdxType,
    mulDist mulCoeff (mulCoeff A B) (dpBasis D) = mulDist mulCoeff (dpBasis A) (mulCoeff B D)
  /-- Counit is an algebra homomorphism `ε(φ_A · φ_B) = ε(φ_A) ε(φ_B)`. -/
  counit_mul_basis : ∀ A B : Idx IdxType,
    counitDist (mulCoeff A B) = counitDist (dpBasis A) * counitDist (dpBasis B)
  /-- Divided-power coproduct is an algebra homomorphism `Δ(φ_A · φ_B) = Δ(φ_A) · Δ(φ_B)`. -/
  coprod_mul_basis : ∀ A B : Idx IdxType,
    dvpsCoprod (mulCoeff A B) =
      mulDist2 mulCoeff (dvpsCoprod (dpBasis A)) (dvpsCoprod (dpBasis B))
  /-- Antipode preserves counit `ε(S(φ_I)) = ε(φ_I)`. -/
  counit_antipode_basis : ∀ I : Idx IdxType,
    counitDist (antipodeCoeff I) = counitDist (dpBasis I)
  /-- Antipode is a coalgebra homomorphism `Δ(S(φ_I)) = (S ⊗ S)(Δ(φ_I))`. -/
  coprod_antipode_basis : ∀ I : Idx IdxType,
    dvpsCoprod (antipodeCoeff I) = pushDist2 antipodeCoeff (dvpsCoprod (dpBasis I))
  /-- Left Hopf antipode identity `∑_{A+B=I} S(φ_A) · φ_B = ε(φ_I) φ_0`. -/
  antipode_left_basis : ∀ I : Idx IdxType,
    ∑ p ∈ Finset.antidiagonal I, mulDist mulCoeff (antipodeCoeff p.1) (dpBasis p.2) =
      (counitDist (dpBasis (k := k) I)) • dpBasis 0
  /-- Right Hopf antipode identity `∑_{A+B=I} φ_A · S(φ_B) = ε(φ_I) φ_0`. -/
  antipode_right_basis : ∀ I : Idx IdxType,
    ∑ p ∈ Finset.antidiagonal I, mulDist mulCoeff (dpBasis p.1) (antipodeCoeff p.2) =
      (counitDist (dpBasis (k := k) I)) • dpBasis 0

attribute [instance] DVPSHopfCat.decIdx

/-- Morphism of DVPS Hopf `k`-algebras `U → U'`, specified by its `k`-linear action
`φ_I ↦ onBasis I` preserving unit, counit, divided-power coproduct, multiplication, and antipode. -/
@[ext]
structure DVPSHopfHom {k : Type v} [CommRing k] (U U' : DVPSHopfCat.{u} k) :
    Type (max u v) where
  /-- Action on divided-power basis elements `Φ(φ_I)`. -/
  onBasis : Idx U.IdxType → DistMod k U'.IdxType
  /-- Unit preservation `Φ(φ_0) = φ'_0`. -/
  map_one_basis : onBasis 0 = dpBasis 0
  /-- Counit preservation `ε'(Φ(φ_I)) = ε(φ_I)`. -/
  map_counit_basis : ∀ I : Idx U.IdxType, counitDist (onBasis I) = counitDist (dpBasis I)
  /-- Coalgebra homomorphism `Δ'(Φ(φ_I)) = (Φ ⊗ Φ)(Δ(φ_I))`. -/
  map_coprod_basis : ∀ I : Idx U.IdxType,
    dvpsCoprod (onBasis I) = pushDist2 onBasis (dvpsCoprod (dpBasis I))
  /-- Algebra homomorphism `Φ(φ_A · φ_B) = Φ(φ_A) ·' Φ(φ_B)`. -/
  map_mul_basis : ∀ A B : Idx U.IdxType,
    pushDist onBasis (U.mulCoeff A B) = mulDist U'.mulCoeff (onBasis A) (onBasis B)
  /-- Antipode preservation `Φ(S(φ_I)) = S'(Φ(φ_I))`. -/
  map_antipode_basis : ∀ I : Idx U.IdxType,
    pushDist onBasis (U.antipodeCoeff I) = pushDist U'.antipodeCoeff (onBasis I)

/-! ### Category 2: Co-Group Objects in Reduced Infinitesimal Profinite `k`-Algebras -/

/-- A co-group object `(R, comul, coinv, aug)` in the category of reduced infinitesimal profinite
(linearly compact) `k`-algebras `ProfSeries k ι = k[[x_i]]` (`Def. 4.1.7`): `comul` and `coinv`
are continuous `k`-algebra homomorphisms satisfying co-unitality, co-associativity, and the
co-group left/right inverse laws. -/
structure InfinitesimalCoGroupCat (k : Type v) [CommRing k] : Type (max (u + 1) v) where
  /-- Indexing set of formal coordinates. -/
  IdxType : Type u
  /-- Coordinate decidable equality for multi-index antidiagonals. -/
  [decIdx : DecidableEq IdxType]
  /-- Continuous co-multiplication `Δ_R : R → R ⊗̂_k R`. -/
  comul : ProfSeries k IdxType → ProfSeries2 k IdxType
  /-- Continuous co-inverse `inv_R : R → R`. -/
  coinv : ProfSeries k IdxType → ProfSeries k IdxType
  /-- Unique linearly-compact coordinate kernel representing `comul`. -/
  comulKernel : Idx IdxType → Idx IdxType → DistMod k IdxType
  /-- Linearly-compact representation `(comul f)_{(A,B)} = ⟨comulKernel A B, f⟩`. -/
  comul_eq : ∀ (f : ProfSeries k IdxType) (A B : Idx IdxType),
    comul f (A, B) = pair (comulKernel A B) f
  /-- Unique linearly-compact coordinate kernel representing `coinv`. -/
  coinvKernel : Idx IdxType → DistMod k IdxType
  /-- Linearly-compact representation `(coinv f)_I = ⟨coinvKernel I, f⟩`. -/
  coinv_eq : ∀ (f : ProfSeries k IdxType) (I : Idx IdxType),
    coinv f I = pair (coinvKernel I) f
  /-- `comul` preserves the unit power series `1`. -/
  comul_one : comul seriesOne = series2One
  /-- `comul` is a `k`-algebra homomorphism with respect to Cauchy multiplication. -/
  comul_mul : ∀ f g : ProfSeries k IdxType,
    comul (seriesMul f g) = series2Mul (comul f) (comul g)
  /-- Left co-unitality `(aug ⊗̂ id) ∘ comul = id`. -/
  counit_left : ∀ (f : ProfSeries k IdxType) (B : Idx IdxType), comul f (0, B) = f B
  /-- Right co-unitality `(id ⊗̂ aug) ∘ comul = id`. -/
  counit_right : ∀ (f : ProfSeries k IdxType) (A : Idx IdxType), comul f (A, 0) = f A
  /-- Co-associativity `(comul ⊗̂ id) ∘ comul = (id ⊗̂ comul) ∘ comul`. -/
  coassoc : ∀ f : ProfSeries k IdxType,
    comulLeft3 comulKernel (comul f) = comulRight3 comulKernel (comul f)
  /-- `coinv` preserves the unit power series `1`. -/
  coinv_one : coinv seriesOne = seriesOne
  /-- `coinv` is a `k`-algebra homomorphism with respect to Cauchy multiplication. -/
  coinv_mul : ∀ f g : ProfSeries k IdxType,
    coinv (seriesMul f g) = seriesMul (coinv f) (coinv g)
  /-- Left co-group inverse law `m_R ∘ (coinv ⊗̂ id) ∘ comul = 1_R ∘ aug`. -/
  coinv_left : ∀ f : ProfSeries k IdxType,
    seriesFoldMul (mapFirst2 coinvKernel (comul f)) = seriesScale (aug f) seriesOne
  /-- Right co-group inverse law `m_R ∘ (id ⊗̂ coinv) ∘ comul = 1_R ∘ aug`. -/
  coinv_right : ∀ f : ProfSeries k IdxType,
    seriesFoldMul (mapSecond2 coinvKernel (comul f)) = seriesScale (aug f) seriesOne

attribute [instance] InfinitesimalCoGroupCat.decIdx

/-- Continuous co-group `k`-algebra homomorphism `ψ : R' → R` in `InfinitesimalCoGroupCat k`. -/
structure InfinitesimalCoGroupHom {k : Type v} [CommRing k]
    (R' R : InfinitesimalCoGroupCat.{u} k) : Type (max u v) where
  /-- Continuous formal power-series homomorphism `R' → R`. -/
  toFun : ProfSeries k R'.IdxType → ProfSeries k R.IdxType
  /-- Unique linearly-compact coordinate kernel representing `toFun`. -/
  kernel : Idx R.IdxType → DistMod k R'.IdxType
  /-- Linearly-compact representation `(toFun f')_I = ⟨kernel I, f'⟩`. -/
  toFun_eq : ∀ (f' : ProfSeries k R'.IdxType) (I : Idx R.IdxType),
    toFun f' I = pair (kernel I) f'
  /-- Unit preservation `ψ(1) = 1`. -/
  map_one : toFun seriesOne = seriesOne
  /-- Algebra homomorphism `ψ(f' · g') = ψ(f') · ψ(g')`. -/
  map_mul : ∀ f' g' : ProfSeries k R'.IdxType,
    toFun (seriesMul f' g') = seriesMul (toFun f') (toFun g')
  /-- Augmentation preservation `aug(ψ(f')) = aug(f')`. -/
  map_aug : ∀ f' : ProfSeries k R'.IdxType, aug (toFun f') = aug f'
  /-- Co-multiplication preservation `comul_R ∘ ψ = (ψ ⊗̂ ψ) ∘ comul_{R'}`. -/
  map_comul : ∀ f' : ProfSeries k R'.IdxType,
    R.comul (toFun f') = mapBoth2 kernel (R'.comul f')
  /-- Co-inverse preservation `coinv_R ∘ ψ = ψ ∘ coinv_{R'}`. -/
  map_coinv : ∀ f' : ProfSeries k R'.IdxType,
    R.coinv (toFun f') = toFun (R'.coinv f')

@[ext]
lemma InfinitesimalCoGroupHom.ext {k : Type v} [CommRing k]
    {R' R : InfinitesimalCoGroupCat.{u} k} {ψ₁ ψ₂ : InfinitesimalCoGroupHom R' R}
    (h : ψ₁.toFun = ψ₂.toFun) : ψ₁ = ψ₂ := by
  have hk : ψ₁.kernel = ψ₂.kernel := by
    funext I
    refine ext_pair (ι := R'.IdxType) fun f' => ?_
    rw [← ψ₁.toFun_eq f' I, ← ψ₂.toFun_eq f' I, h]
  cases ψ₁; cases ψ₂
  simp only [InfinitesimalCoGroupHom.mk.injEq]
  exact ⟨h, hk⟩

/-! ### Equivalence of the Five Duality Laws (`pair` / `indicator` Bridge Theorems) -/

section BridgeLemmas

variable {k : Type v} [CommRing k]

lemma pushDist2_dvpsCoprod_dpBasis {ι ι' : Type u} [DecidableEq ι]
    (K : Idx ι → DistMod k ι') (I : Idx ι) :
    pushDist2 K (dvpsCoprod (dpBasis (k := k) I)) =
      ∑ p ∈ Finset.antidiagonal I, tensorDist (K p.1) (K p.2) := by
  classical
  have hdvps : dvpsCoprod (dpBasis (k := k) I) =
      ∑ p ∈ Finset.antidiagonal I, Finsupp.single p (1 : k) := by
    unfold dvpsCoprod dpBasis
    exact Finsupp.sum_single_index (by simp)
  rw [hdvps]
  have hadd : ∀ Θ₁ Θ₂ : DistMod2 k ι,
      pushDist2 K (Θ₁ + Θ₂) = pushDist2 K Θ₁ + pushDist2 K Θ₂ :=
    fun Θ₁ Θ₂ => Finsupp.sum_add_index' (fun _ => zero_smul _ _) (fun _ _ _ => add_smul _ _ _)
  induction (Finset.antidiagonal I) using Finset.induction_on with
  | empty => simp [pushDist2]
  | @insert p s hp ih =>
    rw [Finset.sum_insert hp, hadd, ih, Finset.sum_insert hp]
    congr 1
    unfold pushDist2
    rw [Finsupp.sum_single_index (by simp), one_smul]

/-- A kernel `K : Idx ι → DistMod k ι'` induces a Cauchy-product homomorphism
`ψ(f' · g') = ψ(f') · ψ(g')` if and only if `Δ'(K I) = (K ⊗ K)(Δ(φ_I))` for all `I`. -/
theorem map_seriesMul_iff_coprod {ι ι' : Type u} [DecidableEq ι] [DecidableEq ι']
    (K : Idx ι → DistMod k ι') :
    (∀ f' g' : ProfSeries k ι',
      (fun I => pair (K I) (seriesMul f' g')) =
        seriesMul (fun I => pair (K I) f') (fun I => pair (K I) g')) ↔
    (∀ I : Idx ι, dvpsCoprod (K I) = pushDist2 K (dvpsCoprod (dpBasis I))) := by
  constructor
  · intro hmul I
    ext ⟨M₁, M₂⟩
    rw [dvpsCoprod_apply, pushDist2_dvpsCoprod_dpBasis]
    have heval := congr_fun (hmul (indicator M₁) (indicator M₂)) I
    rw [seriesMul_indicator, pair_indicator] at heval
    rw [heval]
    unfold seriesMul
    rw [Finsupp.finset_sum_apply]
    refine Finset.sum_congr rfl fun p _ => ?_
    dsimp
    rw [tensorDist_apply, pair_indicator, pair_indicator]
  · intro hcop f' g'
    funext I
    rw [← pair2_dvpsCoprod (K I) f' g', hcop I, pushDist2_dvpsCoprod_dpBasis, pair2_sum]
    unfold seriesMul
    refine Finset.sum_congr rfl fun p _ => ?_
    exact pair2_tensorDist (K p.1) (K p.2) f' g'

/-- `comul` is a Cauchy-product homomorphism on `ProfSeries k ι` if and only if `Δ_U` is a
multiplication homomorphism on `DistMod k ι`. -/
theorem comul_seriesMul_iff_coprod_mul {ι : Type u} [DecidableEq ι]
    (C : Idx ι → Idx ι → DistMod k ι) :
    (∀ f g : ProfSeries k ι,
      (fun p : Idx ι × Idx ι => pair (C p.1 p.2) (seriesMul f g)) =
        series2Mul (fun p => pair (C p.1 p.2) f) (fun p => pair (C p.1 p.2) g)) ↔
    (∀ A B : Idx ι,
      dvpsCoprod (C A B) = mulDist2 C (dvpsCoprod (dpBasis A)) (dvpsCoprod (dpBasis B))) := by
  constructor
  · intro hmul A B
    ext ⟨M₁, M₂⟩
    rw [dvpsCoprod_apply, mulDist2_dvpsCoprod_dpBasis]
    have heval := congr_fun (hmul (indicator M₁) (indicator M₂)) (A, B)
    rw [seriesMul_indicator, pair_indicator] at heval
    rw [heval]
    unfold series2Mul
    simp_rw [Finsupp.finset_sum_apply]
    refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
    rw [tensorDist_apply, pair_indicator, pair_indicator]
  · intro hcop f g
    funext ⟨A, B⟩
    rw [← pair2_dvpsCoprod (C A B) f g, hcop A B, mulDist2_dvpsCoprod_dpBasis, pair2_sum]
    unfold series2Mul
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [pair2_sum]
    refine Finset.sum_congr rfl fun q _ => ?_
    exact pair2_tensorDist (C p.1 q.1) (C p.2 q.2) f g

/-- `comul` is co-associative on `ProfSeries k ι` if and only if `mulDist C` is associative on
the divided-power basis of `DistMod k ι`. -/
theorem coassoc_iff_mul_assoc_basis {ι : Type u} [DecidableEq ι]
    (C : Idx ι → Idx ι → DistMod k ι) :
    (∀ f : ProfSeries k ι,
      comulLeft3 C (fun p => pair (C p.1 p.2) f) =
        comulRight3 C (fun p => pair (C p.1 p.2) f)) ↔
    (∀ A B D : Idx ι,
      mulDist C (C A B) (dpBasis D) = mulDist C (dpBasis A) (C B D)) := by
  have hL : ∀ f A B D,
      comulLeft3 C (fun p => pair (C p.1 p.2) f) (A, B, D) =
        pair (mulDist C (C A B) (dpBasis D)) f := by
    intro f A B D
    rw [mulDist_eq_pushDist_left, pair_pushDist]
    rfl
  have hR : ∀ f A B D,
      comulRight3 C (fun p => pair (C p.1 p.2) f) (A, B, D) =
        pair (mulDist C (dpBasis A) (C B D)) f := by
    intro f A B D
    rw [mulDist_eq_pushDist_right, pair_pushDist]
    rfl
  constructor
  · intro hco A B D
    refine ext_pair fun f => ?_
    rw [← hL f A B D, ← hR f A B D, hco f]
  · intro hassoc f
    funext ⟨A, B, D⟩
    rw [hL, hR, hassoc A B D]

end BridgeLemmas

/-! ### Category Instances & Functor Construction -/

section CategoryInstances

variable {k : Type v} [CommRing k]

noncomputable instance : Category (DVPSHopfCat.{u} k) where
  Hom U U' := DVPSHopfHom U U'
  id U :=
    { onBasis := dpBasis
      map_one_basis := rfl
      map_counit_basis := fun _ => rfl
      map_coprod_basis :=
        (map_seriesMul_iff_coprod (dpBasis (ι := U.IdxType))).mp fun _ _ => by
          simp only [pair_dpBasis]
      map_mul_basis := fun A B => by
        rw [mulDist_dpBasis]
        refine ext_pair fun f => ?_
        rw [pair_pushDist]
        congr 1; funext M; simp
      map_antipode_basis := fun I => by
        rw [pushDist_dpBasis]
        refine ext_pair fun f => ?_
        rw [pair_pushDist]
        congr 1; funext M; simp }
  comp {U₁ U₂ U₃} Φ₁ Φ₂ :=
    { onBasis := fun I => pushDist Φ₂.onBasis (Φ₁.onBasis I)
      map_one_basis := by rw [Φ₁.map_one_basis, pushDist_dpBasis, Φ₂.map_one_basis]
      map_counit_basis := fun I => by
        rw [← pair_seriesOne, pair_pushDist]
        have h1 : (fun J => pair (Φ₂.onBasis J) seriesOne) = seriesOne := by
          funext J
          rw [pair_seriesOne, Φ₂.map_counit_basis J, ← pair_seriesOne, pair_dpBasis]
        rw [h1, pair_seriesOne, Φ₁.map_counit_basis I]
      map_coprod_basis := fun I => by
        have hcomp : ∀ f' g' : ProfSeries k U₃.IdxType,
            (fun J => pair (pushDist Φ₂.onBasis (Φ₁.onBasis J)) (seriesMul f' g')) =
              seriesMul (fun J => pair (pushDist Φ₂.onBasis (Φ₁.onBasis J)) f')
                (fun J => pair (pushDist Φ₂.onBasis (Φ₁.onBasis J)) g') := by
          intro f' g'
          have h2 := (map_seriesMul_iff_coprod Φ₂.onBasis).mpr Φ₂.map_coprod_basis f' g'
          have h1 := (map_seriesMul_iff_coprod Φ₁.onBasis).mpr Φ₁.map_coprod_basis
            (fun M => pair (Φ₂.onBasis M) f') (fun M => pair (Φ₂.onBasis M) g')
          funext J
          rw [pair_pushDist, h2, congr_fun h1 J]
          simp only [seriesMul, pair_pushDist]
        exact (map_seriesMul_iff_coprod (fun J => pushDist Φ₂.onBasis (Φ₁.onBasis J))).mp hcomp I
      map_mul_basis := fun A B => by
        rw [← pushDist_comp, Φ₁.map_mul_basis A B]
        refine ext_pair fun f₃ => ?_
        rw [pair_pushDist, pair_mulDist, pair_mulDist]
        have hpair : ∀ (Θ : DistMod2 k U₂.IdxType),
            pair2 Θ (fun p => pair (pushDist Φ₂.onBasis (U₂.mulCoeff p.1 p.2)) f₃) =
              pair2 Θ (fun p => pair (mulDist U₃.mulCoeff (Φ₂.onBasis p.1) (Φ₂.onBasis p.2)) f₃) := by
          intro Θ; congr 1; funext p; rw [Φ₂.map_mul_basis p.1 p.2]
        have h2 : pair2 (tensorDist (Φ₁.onBasis A) (Φ₁.onBasis B))
            (fun p => pair (U₂.mulCoeff p.1 p.2) (fun M => pair (Φ₂.onBasis M) f₃)) =
            pair2 (tensorDist (Φ₁.onBasis A) (Φ₁.onBasis B))
              (fun p => pair (pushDist Φ₂.onBasis (U₂.mulCoeff p.1 p.2)) f₃) := by
          congr 1; funext p; exact (pair_pushDist Φ₂.onBasis (U₂.mulCoeff p.1 p.2) f₃).symm
        rw [h2, hpair]
        -- compare `pair2 (tensorDist (Φ₁ A) (Φ₁ B)) (p ↦ ⟨Φ₂ p.1 *₃ Φ₂ p.2, f₃⟩)` with
        -- `pair2 (tensorDist (pushDist Φ₂ (Φ₁ A)) (pushDist Φ₂ (Φ₁ B))) (q ↦ ⟨U₃.mulCoeff q.1 q.2, f₃⟩)`
        have hbilin : ∀ (μ ν : DistMod k U₂.IdxType),
            pair2 (tensorDist μ ν)
              (fun p => pair (mulDist U₃.mulCoeff (Φ₂.onBasis p.1) (Φ₂.onBasis p.2)) f₃) =
            pair (mulDist U₃.mulCoeff (pushDist Φ₂.onBasis μ) (pushDist Φ₂.onBasis ν)) f₃ := by
          intro μ ν
          classical
          induction μ using Finsupp.induction_linear with
          | zero => simp [mulDist]
          | add μ₁ μ₂ ih₁ ih₂ =>
            have ht : tensorDist (μ₁ + μ₂) ν = tensorDist μ₁ ν + tensorDist μ₂ ν := by
              ext p; simp [tensorDist_apply, add_mul]
            have hm : mulDist U₃.mulCoeff (pushDist Φ₂.onBasis (μ₁ + μ₂)) (pushDist Φ₂.onBasis ν) =
                mulDist U₃.mulCoeff (pushDist Φ₂.onBasis μ₁) (pushDist Φ₂.onBasis ν) +
                  mulDist U₃.mulCoeff (pushDist Φ₂.onBasis μ₂) (pushDist Φ₂.onBasis ν) := by
              rw [pushDist_add]
              exact Finsupp.sum_add_index' (fun _ => by simp)
                (fun X a₁ a₂ => by
                  rw [← Finsupp.sum_add]
                  exact Finsupp.sum_congr fun Y b => by rw [add_mul, add_smul])
            rw [ht, pair2_add, ih₁, ih₂, hm, pair_add]
          | single M a =>
            induction ν using Finsupp.induction_linear with
            | zero => simp [mulDist]
            | add ν₁ ν₂ ihv₁ ihv₂ =>
              have ht : tensorDist (Finsupp.single M a) (ν₁ + ν₂) =
                  tensorDist (Finsupp.single M a) ν₁ + tensorDist (Finsupp.single M a) ν₂ := by
                ext p; simp [tensorDist_apply, mul_add]
              have hm : mulDist U₃.mulCoeff (pushDist Φ₂.onBasis (Finsupp.single M a))
                  (pushDist Φ₂.onBasis (ν₁ + ν₂)) =
                mulDist U₃.mulCoeff (pushDist Φ₂.onBasis (Finsupp.single M a))
                  (pushDist Φ₂.onBasis ν₁) +
                mulDist U₃.mulCoeff (pushDist Φ₂.onBasis (Finsupp.single M a))
                  (pushDist Φ₂.onBasis ν₂) := by
                rw [pushDist_add]
                refine ext_pair fun g => ?_
                rw [pair_mulDist, pair_add, pair_mulDist, pair_mulDist, ← pair2_add]
                congr 1; ext p; simp [tensorDist_apply, mul_add]
              rw [ht, pair2_add, ihv₁, ihv₂, hm, pair_add]
            | single N b =>
              rw [tensorDist_single_single, pair2_single]
              have hpM : pushDist Φ₂.onBasis (Finsupp.single M a) = a • Φ₂.onBasis M := by
                unfold pushDist; exact Finsupp.sum_single_index (by simp)
              have hpN : pushDist Φ₂.onBasis (Finsupp.single N b) = b • Φ₂.onBasis N := by
                unfold pushDist; exact Finsupp.sum_single_index (by simp)
              rw [hpM, hpN, pair_mulDist, pair_mulDist, ← pair2_smul]
              congr 1; ext q
              simp [tensorDist_apply]
              ring
        rw [hbilin, pair_mulDist]
      map_antipode_basis := fun I => by
        rw [← pushDist_comp, Φ₁.map_antipode_basis I, pushDist_comp, pushDist_comp]
        congr 1; funext J; exact Φ₂.map_antipode_basis J }
  id_comp {U U'} Φ := by
    ext I : 2
    exact pushDist_dpBasis Φ.onBasis I
  comp_id {U U'} Φ := by
    ext I : 2
    refine ext_pair fun f => ?_
    rw [pair_pushDist]
    congr 1; funext J; simp
  assoc {U₁ U₂ U₃ U₄} Φ₁ Φ₂ Φ₃ := by
    ext I : 2
    exact pushDist_comp Φ₃.onBasis Φ₂.onBasis (Φ₁.onBasis I)

noncomputable instance : Category (InfinitesimalCoGroupCat.{u} k) where
  Hom R' R := InfinitesimalCoGroupHom R' R
  id R :=
    { toFun := id
      kernel := dpBasis
      toFun_eq := fun f I => (pair_dpBasis I f).symm
      map_one := rfl
      map_mul := fun _ _ => rfl
      map_aug := fun _ => rfl
      map_comul := fun f => by
        funext ⟨A, B⟩
        unfold mapBoth2
        dsimp
        unfold dpBasis
        rw [tensorDist_single_single, mul_one, pair2_single, one_mul]
      map_coinv := fun _ => rfl }
  comp {R₁ R₂ R₃} ψ₁ ψ₂ :=
    { toFun := ψ₂.toFun ∘ ψ₁.toFun
      kernel := fun I => pushDist ψ₁.kernel (ψ₂.kernel I)
      toFun_eq := fun f₁ I => by
        dsimp
        rw [ψ₂.toFun_eq, pair_pushDist]
        congr 1; funext J; exact ψ₁.toFun_eq f₁ J
      map_one := by dsimp; rw [ψ₁.map_one, ψ₂.map_one]
      map_mul := fun f g => by dsimp; rw [ψ₁.map_mul, ψ₂.map_mul]
      map_aug := fun f => by dsimp; rw [ψ₂.map_aug, ψ₁.map_aug]
      map_comul := fun f₁ => by
        dsimp
        rw [ψ₂.map_comul, ψ₁.map_comul]
        funext ⟨A, B⟩
        unfold mapBoth2
        have hstep : ∀ (μ ν : DistMod k R₂.IdxType),
            pair2 (tensorDist μ ν) (mapBoth2 ψ₁.kernel (R₁.comul f₁)) =
              pair2 (tensorDist (pushDist ψ₁.kernel μ) (pushDist ψ₁.kernel ν)) (R₁.comul f₁) := by
          intro μ ν
          classical
          induction μ using Finsupp.induction_linear with
          | zero => simp
          | add μ₁ μ₂ ih₁ ih₂ =>
            have h1 : tensorDist (μ₁ + μ₂) ν = tensorDist μ₁ ν + tensorDist μ₂ ν := by
              ext p; simp [tensorDist_apply, add_mul]
            have h2 : tensorDist (pushDist ψ₁.kernel (μ₁ + μ₂)) (pushDist ψ₁.kernel ν) =
                tensorDist (pushDist ψ₁.kernel μ₁) (pushDist ψ₁.kernel ν) +
                  tensorDist (pushDist ψ₁.kernel μ₂) (pushDist ψ₁.kernel ν) := by
              rw [pushDist_add]; ext p; simp [tensorDist_apply, add_mul]
            rw [h1, pair2_add, ih₁, ih₂, h2, pair2_add]
          | single M a =>
            induction ν using Finsupp.induction_linear with
            | zero => simp
            | add ν₁ ν₂ ihv₁ ihv₂ =>
              have h1 : tensorDist (Finsupp.single M a) (ν₁ + ν₂) =
                  tensorDist (Finsupp.single M a) ν₁ + tensorDist (Finsupp.single M a) ν₂ := by
                ext p; simp [tensorDist_apply, mul_add]
              have h2 : tensorDist (pushDist ψ₁.kernel (Finsupp.single M a))
                  (pushDist ψ₁.kernel (ν₁ + ν₂)) =
                tensorDist (pushDist ψ₁.kernel (Finsupp.single M a)) (pushDist ψ₁.kernel ν₁) +
                  tensorDist (pushDist ψ₁.kernel (Finsupp.single M a)) (pushDist ψ₁.kernel ν₂) := by
                rw [pushDist_add]; ext p; simp [tensorDist_apply, mul_add]
              rw [h1, pair2_add, ihv₁, ihv₂, h2, pair2_add]
            | single N b =>
              rw [tensorDist_single_single, pair2_single]
              unfold mapBoth2
              have hpM : pushDist ψ₁.kernel (Finsupp.single M a) = a • ψ₁.kernel M := by
                unfold pushDist; exact Finsupp.sum_single_index (by simp)
              have hpN : pushDist ψ₁.kernel (Finsupp.single N b) = b • ψ₁.kernel N := by
                unfold pushDist; exact Finsupp.sum_single_index (by simp)
              rw [hpM, hpN, ← pair2_smul]
              congr 1; ext q; simp [tensorDist_apply]; ring
        exact hstep (ψ₂.kernel A) (ψ₂.kernel B)
      map_coinv := fun f₁ => by dsimp; rw [ψ₂.map_coinv, ψ₁.map_coinv] }
  id_comp _ := InfinitesimalCoGroupHom.ext rfl
  comp_id _ := InfinitesimalCoGroupHom.ext rfl
  assoc _ _ _ := InfinitesimalCoGroupHom.ext rfl

/-! ### Forward Functor `U ↦ U^*` (`DVPSHopfCat k ⥤ (InfinitesimalCoGroupCat k)ᵒᵖ`) -/

/-- Dual reduced infinitesimal profinite co-group object `U^*` associated to a DVPS Hopf
`k`-algebra `U`. -/
noncomputable def dvpsToCoGroupObj (U : DVPSHopfCat.{u} k) : InfinitesimalCoGroupCat.{u} k where
  IdxType := U.IdxType
  comul := fun f p => pair (U.mulCoeff p.1 p.2) f
  coinv := fun f I => pair (U.antipodeCoeff I) f
  comulKernel := U.mulCoeff
  comul_eq := fun _ _ _ => rfl
  coinvKernel := U.antipodeCoeff
  coinv_eq := fun _ _ => rfl
  comul_one := by
    funext ⟨A, B⟩
    rw [pair_seriesOne, U.counit_mul_basis A B]
    unfold counitDist dpBasis series2One
    by_cases hA : A = 0 <;> by_cases hB : B = 0 <;>
      simp [hA, hB]
  comul_mul := (comul_seriesMul_iff_coprod_mul U.mulCoeff).mpr U.coprod_mul_basis
  counit_left := fun f B => by rw [U.one_mul_basis B, pair_dpBasis]
  counit_right := fun f A => by rw [U.mul_one_basis A, pair_dpBasis]
  coassoc := (coassoc_iff_mul_assoc_basis U.mulCoeff).mpr U.mul_assoc_basis
  coinv_one := by
    funext I
    rw [pair_seriesOne, U.counit_antipode_basis I]
    unfold counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI]
  coinv_mul := (map_seriesMul_iff_coprod U.antipodeCoeff).mpr U.coprod_antipode_basis
  coinv_left := fun f => by
    funext I
    unfold seriesFoldMul mapFirst2 seriesScale aug
    have hstep : ∑ p ∈ Finset.antidiagonal I,
        pair (U.antipodeCoeff p.1) (fun M => pair (U.mulCoeff M p.2) f) =
        pair (∑ p ∈ Finset.antidiagonal I,
          mulDist U.mulCoeff (U.antipodeCoeff p.1) (dpBasis p.2)) f := by
      rw [pair_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [mulDist_eq_pushDist_left, pair_pushDist]
    rw [hstep, U.antipode_left_basis I, pair_smul, pair_dpBasis]
    unfold counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI, mul_comm]
  coinv_right := fun f => by
    funext I
    unfold seriesFoldMul mapSecond2 seriesScale aug
    have hstep : ∑ p ∈ Finset.antidiagonal I,
        pair (U.antipodeCoeff p.2) (fun N => pair (U.mulCoeff p.1 N) f) =
        pair (∑ p ∈ Finset.antidiagonal I,
          mulDist U.mulCoeff (dpBasis p.1) (U.antipodeCoeff p.2)) f := by
      rw [pair_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [mulDist_eq_pushDist_right, pair_pushDist]
    rw [hstep, U.antipode_right_basis I, pair_smul, pair_dpBasis]
    unfold counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI, mul_comm]

/-- Contravariant pullback co-group morphism `Φ^* : (U')^* → U^*` of a DVPS Hopf morphism
`Φ : U → U'`. -/
noncomputable def dvpsToCoGroupHom {U U' : DVPSHopfCat.{u} k} (Φ : U ⟶ U') :
    dvpsToCoGroupObj U' ⟶ dvpsToCoGroupObj U where
  toFun := fun f' I => pair (Φ.onBasis I) f'
  kernel := Φ.onBasis
  toFun_eq := fun _ _ => rfl
  map_one := by
    funext I
    rw [pair_seriesOne, Φ.map_counit_basis I]
    unfold counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI]
  map_mul := (map_seriesMul_iff_coprod Φ.onBasis).mpr Φ.map_coprod_basis
  map_aug := fun f' => by
    dsimp [aug]
    rw [Φ.map_one_basis, pair_dpBasis]
  map_comul := fun f' => by
    funext ⟨A, B⟩
    show pair (U.mulCoeff A B) (fun I => pair (Φ.onBasis I) f') =
      pair2 (tensorDist (Φ.onBasis A) (Φ.onBasis B)) (fun p => pair (U'.mulCoeff p.1 p.2) f')
    rw [← pair_pushDist, Φ.map_mul_basis A B, pair_mulDist]
  map_coinv := fun f' => by
    funext I
    show pair (U.antipodeCoeff I) (fun J => pair (Φ.onBasis J) f') =
      pair (Φ.onBasis I) (fun M => pair (U'.antipodeCoeff M) f')
    rw [← pair_pushDist, Φ.map_antipode_basis I, pair_pushDist]

/-- Functor `U ↦ op (U^*)` from `DVPSHopfCat k` to `(InfinitesimalCoGroupCat k)ᵒᵖ`. -/
noncomputable def cartierToCoGroupOp :
    DVPSHopfCat.{u} k ⥤ (InfinitesimalCoGroupCat.{u} k)ᵒᵖ where
  obj U := op (dvpsToCoGroupObj U)
  map Φ := (dvpsToCoGroupHom Φ).op
  map_id U := by
    apply Quiver.Hom.unop_inj
    apply InfinitesimalCoGroupHom.ext
    funext f I
    exact pair_dpBasis I f
  map_comp {U₁ U₂ U₃} Φ₁ Φ₂ := by
    apply Quiver.Hom.unop_inj
    apply InfinitesimalCoGroupHom.ext
    funext f₃ I
    exact pair_pushDist Φ₂.onBasis (Φ₁.onBasis I) f₃

/-! ### Inverse Functor `R ↦ R^{*c}` (`(InfinitesimalCoGroupCat k)ᵒᵖ ⥤ DVPSHopfCat k`) -/

/-- Continuous linear dual DVPS Hopf `k`-algebra `R^{*c}` of a reduced infinitesimal profinite
co-group object `R`. -/
noncomputable def coGroupToDvpsObj (R : InfinitesimalCoGroupCat.{u} k) : DVPSHopfCat.{u} k where
  IdxType := R.IdxType
  mulCoeff := R.comulKernel
  antipodeCoeff := R.coinvKernel
  one_mul_basis := fun B =>
    ext_pair fun f => by rw [← R.comul_eq f 0 B, R.counit_left f B, pair_dpBasis]
  mul_one_basis := fun A =>
    ext_pair fun f => by rw [← R.comul_eq f A 0, R.counit_right f A, pair_dpBasis]
  mul_assoc_basis := (coassoc_iff_mul_assoc_basis R.comulKernel).mp fun f => by
    have hfun : (fun p : Idx R.IdxType × Idx R.IdxType => pair (R.comulKernel p.1 p.2) f) =
        R.comul f := funext fun ⟨A, B⟩ => (R.comul_eq f A B).symm
    rw [hfun, R.coassoc f]
  counit_mul_basis := fun A B => by
    rw [← pair_seriesOne, ← R.comul_eq seriesOne A B, R.comul_one]
    unfold counitDist dpBasis series2One
    by_cases hA : A = 0 <;> by_cases hB : B = 0 <;>
      simp [hA, hB]
  coprod_mul_basis := (comul_seriesMul_iff_coprod_mul R.comulKernel).mp fun f g => by
    have hfg : (fun p : Idx R.IdxType × Idx R.IdxType =>
        pair (R.comulKernel p.1 p.2) (seriesMul f g)) = R.comul (seriesMul f g) :=
      funext fun ⟨A, B⟩ => (R.comul_eq (seriesMul f g) A B).symm
    have hf : (fun p : Idx R.IdxType × Idx R.IdxType => pair (R.comulKernel p.1 p.2) f) =
        R.comul f := funext fun ⟨A, B⟩ => (R.comul_eq f A B).symm
    have hg : (fun p : Idx R.IdxType × Idx R.IdxType => pair (R.comulKernel p.1 p.2) g) =
        R.comul g := funext fun ⟨A, B⟩ => (R.comul_eq g A B).symm
    rw [hfg, hf, hg, R.comul_mul f g]
  counit_antipode_basis := fun I => by
    rw [← pair_seriesOne, ← R.coinv_eq seriesOne I, R.coinv_one]
    unfold counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI]
  coprod_antipode_basis := (map_seriesMul_iff_coprod R.coinvKernel).mp fun f g => by
    have hfg : (fun I => pair (R.coinvKernel I) (seriesMul f g)) = R.coinv (seriesMul f g) :=
      funext fun I => (R.coinv_eq (seriesMul f g) I).symm
    have hf : (fun I => pair (R.coinvKernel I) f) = R.coinv f :=
      funext fun I => (R.coinv_eq f I).symm
    have hg : (fun I => pair (R.coinvKernel I) g) = R.coinv g :=
      funext fun I => (R.coinv_eq g I).symm
    rw [hfg, hf, hg, R.coinv_mul f g]
  antipode_left_basis := fun I => by
    refine ext_pair fun f => ?_
    rw [pair_sum]
    have hL : ∑ p ∈ Finset.antidiagonal I,
        pair (mulDist R.comulKernel (R.coinvKernel p.1) (dpBasis p.2)) f =
        seriesFoldMul (mapFirst2 R.coinvKernel (R.comul f)) I := by
      unfold seriesFoldMul mapFirst2
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [mulDist_eq_pushDist_left, pair_pushDist]
      congr 1; funext M; exact (R.comul_eq f M p.2).symm
    rw [hL, R.coinv_left f, pair_smul, pair_dpBasis]
    unfold seriesScale aug counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI, mul_comm]
  antipode_right_basis := fun I => by
    refine ext_pair fun f => ?_
    rw [pair_sum]
    have hL : ∑ p ∈ Finset.antidiagonal I,
        pair (mulDist R.comulKernel (dpBasis p.1) (R.coinvKernel p.2)) f =
        seriesFoldMul (mapSecond2 R.coinvKernel (R.comul f)) I := by
      unfold seriesFoldMul mapSecond2
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [mulDist_eq_pushDist_right, pair_pushDist]
      congr 1; funext N; exact (R.comul_eq f p.1 N).symm
    rw [hL, R.coinv_right f, pair_smul, pair_dpBasis]
    unfold seriesScale aug counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI, mul_comm]

/-- Continuous linear dual `ψ^{*c} : R^{*c} → (R')^{*c}` of a continuous co-group morphism
`ψ : R' → R`. -/
noncomputable def coGroupToDvpsHom {R' R : InfinitesimalCoGroupCat.{u} k}
    (ψ : InfinitesimalCoGroupHom R' R) :
    coGroupToDvpsObj R ⟶ coGroupToDvpsObj R' where
  onBasis := ψ.kernel
  map_one_basis := by
    refine ext_pair fun f' => ?_
    rw [← ψ.toFun_eq f' 0, pair_dpBasis]
    exact ψ.map_aug f'
  map_counit_basis := fun I => by
    rw [← pair_seriesOne, ← ψ.toFun_eq seriesOne I, ψ.map_one]
    unfold counitDist dpBasis seriesOne indicator
    by_cases hI : I = 0 <;> simp [hI]
  map_coprod_basis := (map_seriesMul_iff_coprod ψ.kernel).mp fun f' g' => by
    have hfg : (fun I => pair (ψ.kernel I) (seriesMul f' g')) = ψ.toFun (seriesMul f' g') :=
      funext fun I => (ψ.toFun_eq (seriesMul f' g') I).symm
    have hf : (fun I => pair (ψ.kernel I) f') = ψ.toFun f' :=
      funext fun I => (ψ.toFun_eq f' I).symm
    have hg : (fun I => pair (ψ.kernel I) g') = ψ.toFun g' :=
      funext fun I => (ψ.toFun_eq g' I).symm
    rw [hfg, hf, hg, ψ.map_mul f' g']
  map_mul_basis := fun A B => by
    refine ext_pair fun f' => ?_
    show pair (pushDist ψ.kernel (R.comulKernel A B)) f' =
      pair (mulDist R'.comulKernel (ψ.kernel A) (ψ.kernel B)) f'
    rw [pair_pushDist]
    have h1 : (fun I => pair (ψ.kernel I) f') = ψ.toFun f' :=
      funext fun I => (ψ.toFun_eq f' I).symm
    rw [h1, ← R.comul_eq (ψ.toFun f') A B, ψ.map_comul f', pair_mulDist]
    unfold mapBoth2
    congr 1; funext ⟨M', N'⟩
    exact R'.comul_eq f' M' N'
  map_antipode_basis := fun I => by
    refine ext_pair fun f' => ?_
    show pair (pushDist ψ.kernel (R.coinvKernel I)) f' =
      pair (pushDist R'.coinvKernel (ψ.kernel I)) f'
    rw [pair_pushDist, pair_pushDist]
    have h1 : (fun J => pair (ψ.kernel J) f') = ψ.toFun f' :=
      funext fun J => (ψ.toFun_eq f' J).symm
    have h2 : (fun M' => pair (R'.coinvKernel M') f') = R'.coinv f' :=
      funext fun M' => (R'.coinv_eq f' M').symm
    rw [h1, h2, ← R.coinv_eq (ψ.toFun f') I, ← ψ.toFun_eq (R'.coinv f') I, ψ.map_coinv f']

/-- Inverse functor `op R ↦ R^{*c}` from `(InfinitesimalCoGroupCat k)ᵒᵖ` to `DVPSHopfCat k`. -/
noncomputable def coGroupOpToCartier :
    (InfinitesimalCoGroupCat.{u} k)ᵒᵖ ⥤ DVPSHopfCat.{u} k where
  obj R := coGroupToDvpsObj R.unop
  map f := coGroupToDvpsHom f.unop
  map_id _ := rfl
  map_comp _ _ := rfl

end CategoryInstances

/-! ### Main Theorem: Proposition 4.2.7 (Cartier Duality Equivalence) & Erratum E4.12 -/

/-- **Proposition 4.2.7 (Cartier Duality, `prop:cartier-duality`, Dieudonné I.2.13 & Erratum E4.12).**
Over any commutative ring `k`, continuous linear duality `U ↦ U^*` and `R ↦ R^{*c}` defines an
equivalence of categories between group objects in co-commutative coalgebras with a divided power
sequence (`DVPSHopfCat k`) and the opposite of the category of co-group objects in reduced
infinitesimal profinite `k`-algebras (`(InfinitesimalCoGroupCat k)ᵒᵖ`, the category of formal
groups over `k`). -/
noncomputable def cartierDualityEquivalence (k : Type v) [CommRing k] :
    DVPSHopfCat.{u} k ≌ (InfinitesimalCoGroupCat.{u} k)ᵒᵖ where
  functor := cartierToCoGroupOp
  inverse := coGroupOpToCartier
  unitIso := NatIso.ofComponents (fun U => Iso.refl U) (fun _ => by
    dsimp
    rw [Category.comp_id, Category.id_comp]
    rfl)
  counitIso := NatIso.ofComponents
    (fun R =>
      ( { hom :=
            { toFun := id
              kernel := dpBasis
              toFun_eq := fun f I => (pair_dpBasis I f).symm
              map_one := rfl
              map_mul := fun _ _ => rfl
              map_aug := fun _ => rfl
              map_comul := fun f => by
                funext ⟨A, B⟩
                show pair (R.unop.comulKernel A B) f = mapBoth2 dpBasis (R.unop.comul f) (A, B)
                unfold mapBoth2
                dsimp
                rw [dpBasis, dpBasis, tensorDist_single_single, mul_one, pair2_single, one_mul,
                  R.unop.comul_eq f A B]
              map_coinv := fun f => by
                funext I
                show pair (R.unop.coinvKernel I) f = R.unop.coinv f I
                exact (R.unop.coinv_eq f I).symm }
          inv :=
            { toFun := id
              kernel := dpBasis
              toFun_eq := fun f I => (pair_dpBasis I f).symm
              map_one := rfl
              map_mul := fun _ _ => rfl
              map_aug := fun _ => rfl
              map_comul := fun f => by
                funext ⟨A, B⟩
                show R.unop.comul f (A, B) =
                  mapBoth2 dpBasis (fun p => pair (R.unop.comulKernel p.1 p.2) f) (A, B)
                unfold mapBoth2
                dsimp
                rw [dpBasis, dpBasis, tensorDist_single_single, mul_one, pair2_single, one_mul,
                  ← R.unop.comul_eq f A B]
              map_coinv := fun f => by
                funext I
                show R.unop.coinv f I = pair (R.unop.coinvKernel I) f
                exact R.unop.coinv_eq f I }
          hom_inv_id := InfinitesimalCoGroupHom.ext rfl
          inv_hom_id := InfinitesimalCoGroupHom.ext rfl } :
        R.unop ≅ dvpsToCoGroupObj (coGroupToDvpsObj R.unop)).op)
    (fun {R₁ R₂} f => by
      apply Quiver.Hom.unop_inj
      apply InfinitesimalCoGroupHom.ext
      funext g I
      dsimp [coGroupOpToCartier, cartierToCoGroupOp, dvpsToCoGroupHom, coGroupToDvpsHom]
      exact (f.unop.toFun_eq g I).symm)
  functor_unitIso_comp U := by
    apply Quiver.Hom.unop_inj
    apply InfinitesimalCoGroupHom.ext
    funext f I
    dsimp [cartierToCoGroupOp, dvpsToCoGroupHom]
    exact pair_dpBasis I f

/-- **Erratum E4.12 (Co-commutativity criterion):** A profinite co-group object `R` is
co-commutative (`comul f (B, A) = comul f (A, B)`) if and only if the dual DVPS Hopf multiplication
on `R^{*c}` is commutative (`φ_A · φ_B = φ_B · φ_A`). -/
theorem isCoComm_iff_isCommMul {k : Type v} [CommRing k] (R : InfinitesimalCoGroupCat.{u} k) :
    (∀ (f : ProfSeries k R.IdxType) (A B : Idx R.IdxType),
      R.comul f (B, A) = R.comul f (A, B)) ↔
    (∀ A B : Idx R.IdxType,
      (coGroupToDvpsObj R).mulCoeff A B = (coGroupToDvpsObj R).mulCoeff B A) := by
  constructor
  · intro hcoc A B
    refine ext_pair (ι := R.IdxType) fun f => ?_
    show pair (R.comulKernel A B) f = pair (R.comulKernel B A) f
    rw [← R.comul_eq f A B, ← R.comul_eq f B A, hcoc f B A]
  · intro hcomm f A B
    rw [R.comul_eq f B A, R.comul_eq f A B]
    show pair ((coGroupToDvpsObj R).mulCoeff B A) f = pair ((coGroupToDvpsObj R).mulCoeff A B) f
    rw [hcomm B A]

/-- **Proposition 4.2.7 (Cartier Duality), as a statement.** Over any commutative ring `k`, the
continuous-duality functor `U ↦ U^*` from `DVPSHopfCat k` to `(InfinitesimalCoGroupCat k)ᵒᵖ` is an
equivalence of categories. The equivalence itself is `cartierDualityEquivalence`. -/
theorem cartierDuality_isEquivalence (k : Type v) [CommRing k] :
    (cartierToCoGroupOp : DVPSHopfCat.{u} k ⥤ (InfinitesimalCoGroupCat.{u} k)ᵒᵖ).IsEquivalence :=
  (cartierDualityEquivalence.{u} k).isEquivalence_functor

end FormalGroup.CartierDuality
