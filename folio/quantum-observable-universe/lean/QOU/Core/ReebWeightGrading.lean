import Mathlib.RingTheory.GradedAlgebra.Basic
import Mathlib.Tactic.NoncommRing

/-!
# QOU.Core.ReebWeightGrading

The grading form of `def:categorical-reeb-derivation` (owner choice 2026-12-03, "Hybrid: B built
on the grading"). A `ℤ`-grading `A = ⨁ Aₙ`, from the maximal torus of the aether, gives

* the **weight derivation** `ξ`, `n • a` on `Aₙ`: a genuine derivation (untwisted Leibniz,
  `weightDeriv_mul`), so the contraction `ι_ξ` in the Dirac operator is defined;
* for a unit `u` of `R`, the **Reeb step** `φ_u`, `uⁿ • a` on `Aₙ`: an algebra map
  (`step`) with `φ_u^Ω = id` whenever `u ^ Ω = 1` (`step_iterate_eq_id`).

The two are tied by `step_sub_id_of_mem`: on weight `n`, `φ_u - id` is `uⁿ - 1`.
`step_sub_id_mul` is the twisted Leibniz rule of option B. Nothing here divides, and `A` need not
be commutative. The choice of `u` (an element of order `Ω` in `R`) is the one input the grading
does not supply. Ref: [leitner2026] `def:categorical-reeb-derivation`, issue #10991.
-/

set_option autoImplicit false

open DirectSum

namespace QOU.Core.ReebWeightGrading

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- Scale the weight-`n` part by `w n`. -/
def weightMap (w : ℤ → R) : A →ₗ[R] A :=
  (toModule R ℤ A (fun n => w n • (𝒜 n).subtype)).comp
    (decomposeLinearEquiv 𝒜).toLinearMap

theorem weightMap_of_mem (w : ℤ → R) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    weightMap 𝒜 w a = w n • a := by
  have h : decompose 𝒜 a = of (fun i => ↥(𝒜 i)) n ⟨a, ha⟩ := decompose_coe 𝒜 ⟨a, ha⟩
  simp only [weightMap, LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe,
    decomposeLinearEquiv_apply, h]
  rw [← lof_eq_of R, toModule_lof]
  rfl

/-- A two-variable property that holds on homogeneous pairs and is additive in each slot holds
everywhere. Both product rules below are proved this way. -/
theorem mul_induction_homogeneous (P : A → A → Prop)
    (h0a : ∀ b, P 0 b) (h0b : ∀ a, P a 0)
    (haddl : ∀ a a' b, P a b → P a' b → P (a + a') b)
    (haddr : ∀ a b b', P a b → P a b' → P a (b + b'))
    (hhom : ∀ {m n : ℤ} {a b : A}, a ∈ 𝒜 m → b ∈ 𝒜 n → P a b) (a b : A) : P a b := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => exact h0a b
  | add a a' iha iha' => exact haddl a a' b iha iha'
  | homogeneous x =>
    induction b using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => exact h0b _
    | add b b' ihb ihb' => exact haddr _ b b' ihb ihb'
    | homogeneous y => exact hhom x.2 y.2

/-- The **weight derivation** `ξ`: multiply the weight-`n` part by `n`. -/
def weightDeriv : A →ₗ[R] A := weightMap 𝒜 (fun n => (n : R))

theorem weightDeriv_of_mem {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) : weightDeriv 𝒜 a = (n : R) • a :=
  weightMap_of_mem 𝒜 _ ha

/-- `ξ` satisfies the (untwisted) Leibniz rule; no division, and `A` need not be commutative. -/
theorem weightDeriv_mul (a b : A) :
    weightDeriv 𝒜 (a * b) = weightDeriv 𝒜 a * b + a * weightDeriv 𝒜 b := by
  refine mul_induction_homogeneous 𝒜
    (fun a b => weightDeriv 𝒜 (a * b) = weightDeriv 𝒜 a * b + a * weightDeriv 𝒜 b)
    (fun b => by simp) (fun a => by simp) ?_ ?_ ?_ a b
  · intro a a' b h h'; simp only [add_mul, map_add, h, h']; abel
  · intro a b b' h h'; simp only [mul_add, map_add, h, h']; abel
  · intro m n a b ha hb
    rw [weightDeriv_of_mem 𝒜 (SetLike.GradedMul.mul_mem ha hb), weightDeriv_of_mem 𝒜 ha,
      weightDeriv_of_mem 𝒜 hb, smul_mul_assoc, mul_smul_comm, ← add_smul]
    push_cast; ring_nf

/-- `ξ` kills the unit. -/
theorem weightDeriv_one : weightDeriv 𝒜 (1 : A) = 0 := by
  rw [weightDeriv_of_mem 𝒜 SetLike.GradedOne.one_mem]; simp

/-- `ξ` kills the weight-zero part. -/
theorem weightDeriv_eq_zero_of_mem_zero {a : A} (ha : a ∈ 𝒜 0) : weightDeriv 𝒜 a = 0 := by
  rw [weightDeriv_of_mem 𝒜 ha]; simp

/-- The **Reeb step** for a unit `u`: multiply the weight-`n` part by `u ^ n`. -/
def stepMap (u : Rˣ) : A →ₗ[R] A := weightMap 𝒜 (fun n => ((u ^ n : Rˣ) : R))

theorem stepMap_of_mem (u : Rˣ) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    stepMap 𝒜 u a = ((u ^ n : Rˣ) : R) • a :=
  weightMap_of_mem 𝒜 _ ha

theorem stepMap_one (u : Rˣ) : stepMap 𝒜 u (1 : A) = 1 := by
  rw [stepMap_of_mem 𝒜 u SetLike.GradedOne.one_mem]; simp

theorem stepMap_mul (u : Rˣ) (a b : A) :
    stepMap 𝒜 u (a * b) = stepMap 𝒜 u a * stepMap 𝒜 u b := by
  refine mul_induction_homogeneous 𝒜
    (fun a b => stepMap 𝒜 u (a * b) = stepMap 𝒜 u a * stepMap 𝒜 u b)
    (fun b => by simp) (fun a => by simp) ?_ ?_ ?_ a b
  · intro a a' b h h'; simp only [add_mul, map_add, h, h']
  · intro a b b' h h'; simp only [mul_add, map_add, h, h']
  · intro m n a b ha hb
    rw [stepMap_of_mem 𝒜 u (SetLike.GradedMul.mul_mem ha hb), stepMap_of_mem 𝒜 u ha,
      stepMap_of_mem 𝒜 u hb, smul_mul_assoc, mul_smul_comm, smul_smul, zpow_add, Units.val_mul,
      mul_comm]

/-- The Reeb step as an `R`-algebra endomorphism. -/
def step (u : Rˣ) : A →ₐ[R] A := AlgHom.ofLinearMap (stepMap 𝒜 u) (stepMap_one 𝒜 u) (stepMap_mul 𝒜 u)

theorem step_apply (u : Rˣ) (a : A) : step 𝒜 u a = stepMap 𝒜 u a := rfl

/-- Composing steps multiplies the units. -/
theorem step_comp (u v : Rˣ) (a : A) : step 𝒜 u (step 𝒜 v a) = step 𝒜 (u * v) a := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | add a a' h h' => simp only [map_add, h, h']
  | homogeneous x =>
    simp only [step_apply, stepMap_of_mem 𝒜 _ x.2, map_smul, mul_zpow, Units.val_mul, smul_smul,
      mul_comm]

theorem step_one_unit (a : A) : step 𝒜 1 a = a := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | add a a' h h' => simp only [map_add, h, h']
  | homogeneous x => simp [step_apply, stepMap_of_mem 𝒜 _ x.2]

/-- **Periodicity.** If `u ^ Ω = 1` then the `Ω`-th iterate of the step is the identity. -/
theorem step_iterate_eq_id (u : Rˣ) {Ω : ℕ} (hu : u ^ Ω = 1) (a : A) :
    (⇑(step 𝒜 u))^[Ω] a = a := by
  have key : ∀ k : ℕ, (⇑(step 𝒜 u))^[k] a = step 𝒜 (u ^ k) a := by
    intro k
    induction k with
    | zero => simp [step_one_unit]
    | succ k ih => rw [Function.iterate_succ_apply', ih, step_comp, ← pow_succ']
  rw [key, hu, step_one_unit]

/-- **The hybrid.** On weight `n`, the difference `φ - id` is `(u ^ n - 1)` times the
weight-`n` part, while `ξ` is `n` times it. -/
theorem step_sub_id_of_mem (u : Rˣ) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    step 𝒜 u a - a = (((u ^ n : Rˣ) : R) - 1) • a := by
  rw [step_apply, stepMap_of_mem 𝒜 u ha, sub_smul, one_smul]

/-- Twisted Leibniz for the step difference, over a noncommutative `A`. -/
theorem step_sub_id_mul (u : Rˣ) (a b : A) :
    step 𝒜 u (a * b) - a * b = (step 𝒜 u a - a) * step 𝒜 u b + a * (step 𝒜 u b - b) := by
  rw [map_mul]; noncomm_ring

end QOU.Core.ReebWeightGrading
