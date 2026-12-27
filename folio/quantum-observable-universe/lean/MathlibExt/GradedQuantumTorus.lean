/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.RingTheory.GradedAlgebra.Basic

/-!
# A quantum torus pair on a graded algebra, and the descent compression

Let `B = ⨁ₖ 𝒜 k` be an `ℕ`-graded algebra over a commutative ring `R`, for example the level
`A_{n+1} = Sym_{A_n} Ω¹` of the jet tower, graded by the degree in the one-forms, with `𝒜 0 = A_n`.

* `qScale 𝒜 q` multiplies the degree-`k` part by `q ^ k`.
* `qScale_mul`: for `ω` of degree one, `q^deg (ω b) = q • ω · q^deg b`. So `U = q^deg` and the
  multiplication `V` by `ω` satisfy `U V = q V U` exactly (`qScale_comp_mulLeft`).
* The descent compression `T ↦ P T P`, with `P` the projection to degree `0`, kills both `U V` and
  `V U` (`compress_qScale_comp_mulLeft`, `compress_mulLeft_comp_qScale`): the pair is transient.
* `scalar_lift`: by contrast, scalars lifted through the descent, `λ • P` and `μ • 1`, commute, and
  `(λ • P) (μ • 1) = q • (μ • 1) (λ • P)` holds exactly when `((1 - q) * (λ * μ)) • P = 0`. Their
  products are descended, so their transient parts are both zero.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.GradedQuantumTorus

open DirectSum

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B] (𝒜 : ℕ → Submodule R B)
  [GradedAlgebra 𝒜]

/-- The operator `q ^ deg`: it multiplies the part of degree `k` by `q ^ k`. -/
def qScale (q : R) : B →ₗ[R] B :=
  toModule R ℕ B (fun k => q ^ k • (𝒜 k).subtype) ∘ₗ (decomposeLinearEquiv 𝒜).toLinearMap

theorem qScale_of_mem (q : R) {k : ℕ} {b : B} (hb : b ∈ 𝒜 k) : qScale 𝒜 q b = q ^ k • b := by
  have h : decompose 𝒜 b = lof R ℕ (fun i => 𝒜 i) k ⟨b, hb⟩ := decompose_of_mem 𝒜 hb
  simp only [qScale, LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe,
    decomposeLinearEquiv_apply, h, toModule_lof, LinearMap.smul_apply, Submodule.subtype_apply]

/-- **The quantum torus relation**: for `ω` of degree one, `q^deg (ω b) = q • ω · q^deg b`. -/
theorem qScale_mul (q : R) {ω : B} (hω : ω ∈ 𝒜 1) (b : B) :
    qScale 𝒜 q (ω * b) = q • (ω * qScale 𝒜 q b) := by
  induction b using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | homogeneous m =>
    obtain ⟨m, hm⟩ := m
    have h1 : ω * m ∈ 𝒜 (1 + _) := SetLike.mul_mem_graded hω hm
    rw [qScale_of_mem 𝒜 q h1, qScale_of_mem 𝒜 q hm, mul_smul_comm, smul_smul, pow_add,
      pow_one]
  | add m m' h h' => rw [mul_add, map_add, h, map_add, mul_add, h', smul_add]

/-- Multiplication by `ω` on the left. -/
def mulLeft (ω : B) : B →ₗ[R] B := LinearMap.mulLeft R ω

/-- `U V = q V U` for `U = q ^ deg` and `V` the multiplication by an element of degree one. -/
theorem qScale_comp_mulLeft (q : R) {ω : B} (hω : ω ∈ 𝒜 1) :
    qScale 𝒜 q ∘ₗ mulLeft ω = q • (mulLeft ω ∘ₗ qScale 𝒜 q) := by
  refine LinearMap.ext fun b => ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply, mulLeft,
    LinearMap.mulLeft_apply]
  exact qScale_mul 𝒜 q hω b

/-- The projection to degree `0`: ascent after descent, `ℓ ∘ r`. -/
def P : B →ₗ[R] B := GradedAlgebra.proj 𝒜 0

/-- The descent compression `T ↦ P T P` of an operator. -/
def compress (T : B →ₗ[R] B) : B →ₗ[R] B := P 𝒜 ∘ₗ T ∘ₗ P 𝒜

theorem P_mem (b : B) : P 𝒜 b ∈ 𝒜 0 := by
  simp only [P, GradedAlgebra.proj_apply]
  exact (decompose 𝒜 b 0).2

theorem P_of_mem_one {b : B} (hb : b ∈ 𝒜 1) : P 𝒜 b = 0 := by
  simp only [P, GradedAlgebra.proj_apply]
  rw [decompose_of_mem_ne 𝒜 hb (by norm_num)]

theorem compress_qScale_comp_mulLeft (q : R) {ω : B} (hω : ω ∈ 𝒜 1) :
    compress 𝒜 (qScale 𝒜 q ∘ₗ mulLeft ω) = 0 := by
  refine LinearMap.ext fun b => ?_
  have h0 := P_mem 𝒜 b
  have h1 : ω * P 𝒜 b ∈ 𝒜 1 := by simpa using SetLike.mul_mem_graded hω h0
  simp only [compress, LinearMap.coe_comp, Function.comp_apply, mulLeft, LinearMap.mulLeft_apply,
    LinearMap.zero_apply]
  rw [qScale_of_mem 𝒜 q h1, map_smul, P_of_mem_one 𝒜 h1, smul_zero]

theorem compress_mulLeft_comp_qScale (q : R) {ω : B} (hω : ω ∈ 𝒜 1) :
    compress 𝒜 (mulLeft ω ∘ₗ qScale 𝒜 q) = 0 := by
  refine LinearMap.ext fun b => ?_
  have h0 := P_mem 𝒜 b
  have h1 : ω * (q ^ 0 • P 𝒜 b) ∈ 𝒜 1 := by
    rw [pow_zero, one_smul]; simpa using SetLike.mul_mem_graded hω h0
  simp only [compress, LinearMap.coe_comp, Function.comp_apply, mulLeft, LinearMap.mulLeft_apply,
    LinearMap.zero_apply]
  rw [qScale_of_mem 𝒜 q h0, P_of_mem_one 𝒜 h1]

theorem P_P (b : B) : P 𝒜 (P 𝒜 b) = P 𝒜 b := by
  simp only [P, GradedAlgebra.proj_apply]
  rw [decompose_coe, of_eq_same]

/-- **Scalars lifted through the descent do not `q`-commute.** For `λ, μ ∈ R`, the lift `λ • P` of
`λ` from level `n` and `μ • 1` at level `n + 1` satisfy `U V = q • V U` exactly when
`((1 - q) * (λ * μ)) • P = 0`; and both products are their own compressions, so their transient
parts `X - P X P` vanish. -/
theorem scalar_lift (q l m : R) :
    ((l • P 𝒜) * (m • 1) = q • ((m • (1 : Module.End R B)) * (l • P 𝒜)) ↔
      ((1 - q) * (l * m)) • P 𝒜 = 0) ∧
    compress 𝒜 ((l • P 𝒜) * (m • 1)) = (l • P 𝒜) * (m • 1) ∧
    compress 𝒜 ((m • (1 : Module.End R B)) * (l • P 𝒜)) = (m • 1) * (l • P 𝒜) := by
  have e1 : (l • P 𝒜) * (m • (1 : Module.End R B)) = (l * m) • P 𝒜 := by
    rw [mul_smul_comm, mul_one, smul_smul, mul_comm m l]
  have e2 : (m • (1 : Module.End R B)) * (l • P 𝒜) = (l * m) • P 𝒜 := by
    rw [smul_mul_assoc, one_mul, smul_smul, mul_comm m l]
  have hc : compress 𝒜 ((l * m) • P 𝒜) = (l * m) • P 𝒜 := by
    refine LinearMap.ext fun b => ?_
    simp only [compress, LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply,
      map_smul, P_P]
  refine ⟨?_, by rw [e1, hc], by rw [e2, hc]⟩
  rw [e1, e2, smul_smul, ← sub_eq_zero, show (1 - q) * (l * m) = l * m - q * (l * m) by ring]
  have hs : (l * m) • P 𝒜 - (q * (l * m)) • P 𝒜 = (l * m - q * (l * m)) • P 𝒜 :=
    LinearMap.ext fun x => by simp only [LinearMap.sub_apply, LinearMap.smul_apply, sub_smul]
  rw [hs]

/-- **The traced volumes, lifted by the jet grading.** For scalars `λ, μ` (the traced volumes at
levels `n` and `n + 1`) and `ω` of degree one, `U = λ • q^deg` and `V = μ • ω` satisfy `U V = q V U`
exactly, and both products are transient: their descent compressions vanish. -/
theorem volume_lifts (q l m : R) {ω : B} (hω : ω ∈ 𝒜 1) :
    (l • qScale 𝒜 q) ∘ₗ (m • mulLeft ω) = q • ((m • mulLeft ω) ∘ₗ (l • qScale 𝒜 q)) ∧
    compress 𝒜 ((l • qScale 𝒜 q) ∘ₗ (m • mulLeft ω)) = 0 ∧
    compress 𝒜 ((m • mulLeft ω) ∘ₗ (l • qScale 𝒜 q)) = 0 := by
  have e : ∀ (S T : B →ₗ[R] B), (l • S) ∘ₗ (m • T) = (l * m) • (S ∘ₗ T) := fun S T =>
    LinearMap.ext fun x => by
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply, map_smul,
        smul_smul]
      ring_nf
  have e' : ∀ (S T : B →ₗ[R] B), (m • S) ∘ₗ (l • T) = (l * m) • (S ∘ₗ T) := fun S T =>
    LinearMap.ext fun x => by
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply, map_smul,
        smul_smul]
  have hc : ∀ (c : R) (T : B →ₗ[R] B), compress 𝒜 (c • T) = c • compress 𝒜 T := fun c T =>
    LinearMap.ext fun x => by
      simp only [compress, LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply,
        map_smul]
  refine ⟨?_, ?_, ?_⟩
  · rw [e, e', qScale_comp_mulLeft 𝒜 q hω, smul_comm]
  · rw [e, hc, compress_qScale_comp_mulLeft 𝒜 q hω, smul_zero]
  · rw [e', hc, compress_mulLeft_comp_qScale 𝒜 q hω, smul_zero]

theorem P_one : P 𝒜 (1 : B) = 1 := by
  simp only [P, GradedAlgebra.proj_apply]
  exact decompose_of_mem_same 𝒜 SetLike.GradedOne.one_mem

/-- **The descent alone gives no `q`.** If the lifted scalars `λ • P` and `μ • 1` satisfy
`U V = q V U`, then `(1 - q) λ μ` vanishes in `B`. -/
theorem scalar_lift_forces (q l m : R)
    (h : (l • P 𝒜) * (m • 1) = q • ((m • (1 : Module.End R B)) * (l • P 𝒜))) :
    algebraMap R B ((1 - q) * (l * m)) = 0 := by
  have h1 := LinearMap.congr_fun (((scalar_lift 𝒜 q l m).1).1 h) (1 : B)
  rw [LinearMap.smul_apply, P_one, LinearMap.zero_apply] at h1
  rw [Algebra.algebraMap_eq_smul_one]
  exact h1

end MathlibExt.GradedQuantumTorus
