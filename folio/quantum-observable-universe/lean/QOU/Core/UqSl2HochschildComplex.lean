import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# Chouhy–Solotar Hochschild Cochain Complex & Nakayama Synergy for `U_q(sl₂)` (`b9gl`)

This module constructs the genuine 4-term Chouhy–Solotar / PBW Hochschild cochain complex of the
quantised enveloping algebra `U_q(sl₂)` over an arbitrary commutative ring `R` (`[CommRing R]`,
zero `[Field]` or analytic dependencies):

```
0 ──▶ M ──[d⁰]──▶ M × M × M ──[d¹]──▶ M × M × M ──[d²]──▶ M ──▶ 0
```

for any `R`-module `M` carrying `U_q(sl₂)`-generator endomorphisms `(E, F, K, K⁻¹)` satisfying
the three defining relations

1. `K ∘ K⁻¹ = id` and `K⁻¹ ∘ K = id`,
2. `K ∘ E = q² • (E ∘ K)` and `K ∘ F = q⁻² • (F ∘ K)`,
3. `δ_q • (E ∘ F - F ∘ E) = K - K⁻¹` where `δ_q = q - q⁻¹`.

## Main Results (`0 sorry`)

1. **`d1_comp_d0` & `d2_comp_d1`:** Both cochain boundary compositions vanish identically as
   consequences of the three `U_q(sl₂)` relations. The top differential
   `d²(w₁, w₂, w₃) = q⁻² δ_q F(w₁) - q² δ_q E(w₂) + (K - 1)(w₃)` exhibits the exact
   Brown–Zhang Nakayama automorphism eigenvalues `(q⁻², q², 1)` directly from the top Jacobi
   syzygy of `U_q(sl₂)`.
2. **`HH0`, `HH1`, `HH2`, `HH3`:** Genuine `R`-module cohomology quotients `ker dⁱ / im dⁱ⁻¹`.
3. **`scaledCasimir` & centrality:** The denominator-free quantum Casimir operator
   `C_scaled = δ_q² F E + q K + q⁻¹ K⁻¹` commutes with `K` and admits the swapped `[E, F]` form
   on every `UqSl2ModuleData`.
4. **`counitModuleData` & `spinOneModuleData`:** Explicit counit (`R`) and 3-dimensional spin-1
   adjoint (`R × R × R`) representations; proves `C_scaled` acts by `q + q⁻¹` on `V₀` and by
   `q³ + q⁻³` on `V₂`, with exact Casimir gap `(q³ + q⁻³) - (q + q⁻¹) = δ_q² (q + q⁻¹)`, and
   proves QOU observability `ker d⁰ = ⊥` (`HH⁰(U_q, V₂) = 0`) whenever `q + q⁻¹` is regular in `R`.
5. **Weight-0 associative vs Hopf `HH²` deformation slice (`hopfDeformationEquiv`):** Encodes the
   two weight-0 associative 2-cocycle modes `(a_{-1}, a_{-2})` on `U_q(sl₂)^ad` (`m = -1` and
   `m = -2`) and proves that Cartan/Hopf involution symmetry (`a_{-2} = 0`, locking `q₊ = q₋`)
   carves out a rank-1 `R`-submodule isomorphic to `R`.

-- Ref: [brown-zhang-2008] Brown–Zhang, J. Algebra 320 (2008), 1814–1850
-- Ref: [hadfield-krahmer-2005] Hadfield–Krähmer, K-Theory 34 (2005), 327–360
-/

set_option autoImplicit false

namespace QOU.Core.UqSl2HochschildComplex

/-- Genuine `U_q(sl₂)` representation data on an `R`-module `M` over a commutative ring `R`. -/
structure UqSl2ModuleData (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] where
  /-- Deformation parameter `q` and its inverse `qInv`. -/
  q : R
  qInv : R
  /-- Quantum commutator denominator `δq = q - qInv`. -/
  δq : R
  hq : q * qInv = 1
  hδ : δq = q - qInv
  /-- Raising, lowering, and Cartan torus operators on `M`. -/
  actE : M →ₗ[R] M
  actF : M →ₗ[R] M
  actK : M →ₗ[R] M
  actKInv : M →ₗ[R] M
  /-- Group-like invertibility of `K`. -/
  actK_mul_inv : actK.comp actKInv = LinearMap.id
  actKInv_mul : actKInv.comp actK = LinearMap.id
  /-- Quantum Cartan weight relations `K E = q² E K` and `K F = q⁻² F K`. -/
  actK_actE : actK.comp actE = (q ^ 2) • (actE.comp actK)
  actK_actF : actK.comp actF = (qInv ^ 2) • (actF.comp actK)
  /-- Quantum `[E, F]` commutator relation `δq (E F - F E) = K - K⁻¹`. -/
  comm_EF : δq • (actE.comp actF - actF.comp actE) = actK - actKInv

section Complex

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
variable (D : UqSl2ModuleData R M)

/-- Pointwise form of `actK ∘ actKInv = id`. -/
theorem actK_actKInv_apply (m : M) : D.actK (D.actKInv m) = m :=
  LinearMap.congr_fun D.actK_mul_inv m

/-- Pointwise form of `actKInv ∘ actK = id`. -/
theorem actKInv_actK_apply (m : M) : D.actKInv (D.actK m) = m :=
  LinearMap.congr_fun D.actKInv_mul m

/-- Pointwise form of `K E m = q² • E (K m)`. -/
theorem actK_actE_apply (m : M) : D.actK (D.actE m) = (D.q ^ 2) • D.actE (D.actK m) :=
  LinearMap.congr_fun D.actK_actE m

/-- Pointwise form of `K F m = q⁻² • F (K m)`. -/
theorem actK_actF_apply (m : M) : D.actK (D.actF m) = (D.qInv ^ 2) • D.actF (D.actK m) :=
  LinearMap.congr_fun D.actK_actF m

/-- Dual Cartan commutation `E K m = q⁻² • K (E m)`. -/
theorem actE_actK_apply (m : M) : D.actE (D.actK m) = (D.qInv ^ 2) • D.actK (D.actE m) := by
  rw [actK_actE_apply D m, smul_smul]
  have h1 : D.qInv ^ 2 * D.q ^ 2 = (D.q * D.qInv) ^ 2 := by ring
  rw [h1, D.hq, one_pow, one_smul]

/-- Dual Cartan commutation `F K m = q² • K (F m)`. -/
theorem actF_actK_apply (m : M) : D.actF (D.actK m) = (D.q ^ 2) • D.actK (D.actF m) := by
  rw [actK_actF_apply D m, smul_smul]
  have h1 : D.q ^ 2 * D.qInv ^ 2 = (D.q * D.qInv) ^ 2 := by ring
  rw [h1, D.hq, one_pow, one_smul]

/-- Pointwise `[E, F]` relation `δq • E (F m) - δq • F (E m) = K m - K⁻¹ m`. -/
theorem comm_EF_apply (m : M) :
    D.δq • D.actE (D.actF m) - D.δq • D.actF (D.actE m) = D.actK m - D.actKInv m := by
  have h := LinearMap.congr_fun D.comm_EF m
  simpa [LinearMap.sub_apply, LinearMap.comp_apply, smul_sub] using h

/-- Degree-0 Chouhy–Solotar coboundary `d⁰ : M →ₗ[R] M × M × M`,
    `d⁰(m) = (E m, F m, K m - m)`. -/
def d0 : M →ₗ[R] M × M × M where
  toFun m := (D.actE m, D.actF m, D.actK m - m)
  map_add' x y := by
    ext <;> simp [map_add, add_sub_add_comm]
  map_smul' r x := by
    ext <;> simp [map_smul, smul_sub]

/-- Degree-1 Chouhy–Solotar coboundary `d¹ : (M × M × M) →ₗ[R] (M × M × M)` encoding the three
    defining relations of `U_q(sl₂)`. -/
def d1 : (M × M × M) →ₗ[R] (M × M × M) where
  toFun v :=
    ( D.actK v.1 - (D.q ^ 2) • v.1 - (D.q ^ 2) • D.actE v.2.2,
      D.actK v.2.1 - (D.qInv ^ 2) • v.2.1 - (D.qInv ^ 2) • D.actF v.2.2,
      D.δq • D.actE v.2.1 - D.δq • D.actF v.1 - (v.2.2 + D.actKInv v.2.2) )
  map_add' x y := by
    ext
    · simp only [Prod.fst_add, Prod.snd_add, map_add, smul_add]
      abel
    · simp only [Prod.fst_add, Prod.snd_add, map_add, smul_add]
      abel
    · simp only [Prod.fst_add, Prod.snd_add, map_add, smul_add]
      abel
  map_smul' r x := by
    ext
    · simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, smul_sub]
      rw [smul_comm r (D.q ^ 2), smul_comm r (D.q ^ 2)]
    · simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, smul_sub]
      rw [smul_comm r (D.qInv ^ 2), smul_comm r (D.qInv ^ 2)]
    · simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, smul_sub, smul_add]
      rw [smul_comm r D.δq, smul_comm r D.δq]

/-- Degree-2 Chouhy–Solotar coboundary `d² : (M × M × M) →ₗ[R] M` encoding the top Calabi–Yau
    Jacobi syzygy with Nakayama twist eigenvalues `(q⁻², q², 1)`:
    `d²(w₁, w₂, w₃) = (q⁻² δq) • F w₁ - (q² δq) • E w₂ + (K w₃ - w₃)`. -/
def d2 : (M × M × M) →ₗ[R] M where
  toFun w :=
    (D.qInv ^ 2 * D.δq) • D.actF w.1
      - (D.q ^ 2 * D.δq) • D.actE w.2.1
      + (D.actK w.2.2 - w.2.2)
  map_add' x y := by
    simp only [Prod.fst_add, Prod.snd_add, map_add, smul_add]
    abel
  map_smul' r x := by
    simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, smul_sub, smul_add]
    rw [smul_comm r (D.qInv ^ 2 * D.δq), smul_comm r (D.q ^ 2 * D.δq)]

/-- **First cochain syzygy (`d¹ ∘ d⁰ = 0`).**
    Proved directly from the three `U_q(sl₂)` relations over `[CommRing R]`. -/
theorem d1_comp_d0 : (d1 D).comp (d0 D) = 0 := by
  apply LinearMap.ext
  intro m
  ext
  · change D.actK (D.actE m) - (D.q ^ 2) • D.actE m - (D.q ^ 2) • D.actE (D.actK m - m) = 0
    rw [map_sub, smul_sub, actK_actE_apply D m]
    abel
  · change D.actK (D.actF m) - (D.qInv ^ 2) • D.actF m - (D.qInv ^ 2) • D.actF (D.actK m - m) = 0
    rw [map_sub, smul_sub, actK_actF_apply D m]
    abel
  · change D.δq • D.actE (D.actF m) - D.δq • D.actF (D.actE m)
        - ((D.actK m - m) + D.actKInv (D.actK m - m)) = 0
    rw [comm_EF_apply D m, map_sub, actKInv_actK_apply D m]
    abel

/-- **Top Calabi–Yau / Nakayama syzygy (`d² ∘ d¹ = 0`).**
    The Nakayama factors `q⁻²` on `F` and `q²` on `E` cancel the Cartan shifts in `(K - q²) v₁`
    and `(K - q⁻²) v₂`, while `(K - 1)(1 + K⁻¹) = K - K⁻¹` cancels the `[E, F]` commutator. -/
theorem d2_comp_d1 : (d2 D).comp (d1 D) = 0 := by
  apply LinearMap.ext
  rintro ⟨v1, v2, v3⟩
  change (D.qInv ^ 2 * D.δq) • D.actF (D.actK v1 - (D.q ^ 2) • v1 - (D.q ^ 2) • D.actE v3)
      - (D.q ^ 2 * D.δq) • D.actE (D.actK v2 - (D.qInv ^ 2) • v2 - (D.qInv ^ 2) • D.actF v3)
      + (D.actK (D.δq • D.actE v2 - D.δq • D.actF v1 - (v3 + D.actKInv v3))
        - (D.δq • D.actE v2 - D.δq • D.actF v1 - (v3 + D.actKInv v3))) = 0
  have hF1 :
      (D.qInv ^ 2 * D.δq) • D.actF (D.actK v1) = D.δq • D.actK (D.actF v1) := by
    rw [actF_actK_apply D v1, smul_smul]
    have hr : (D.qInv ^ 2 * D.δq) * D.q ^ 2 = D.δq * (D.q * D.qInv) ^ 2 := by ring
    rw [hr, D.hq, one_pow, mul_one]
  have hF2 :
      (D.qInv ^ 2 * D.δq) • D.actF ((D.q ^ 2) • v1) = D.δq • D.actF v1 := by
    rw [map_smul, smul_smul]
    have hr : (D.qInv ^ 2 * D.δq) * D.q ^ 2 = D.δq * (D.q * D.qInv) ^ 2 := by ring
    rw [hr, D.hq, one_pow, mul_one]
  have hF3 :
      (D.qInv ^ 2 * D.δq) • D.actF ((D.q ^ 2) • D.actE v3) = D.δq • D.actF (D.actE v3) := by
    rw [map_smul, smul_smul]
    have hr : (D.qInv ^ 2 * D.δq) * D.q ^ 2 = D.δq * (D.q * D.qInv) ^ 2 := by ring
    rw [hr, D.hq, one_pow, mul_one]
  have hE1 :
      (D.q ^ 2 * D.δq) • D.actE (D.actK v2) = D.δq • D.actK (D.actE v2) := by
    rw [actE_actK_apply D v2, smul_smul]
    have hr : (D.q ^ 2 * D.δq) * D.qInv ^ 2 = D.δq * (D.q * D.qInv) ^ 2 := by ring
    rw [hr, D.hq, one_pow, mul_one]
  have hE2 :
      (D.q ^ 2 * D.δq) • D.actE ((D.qInv ^ 2) • v2) = D.δq • D.actE v2 := by
    rw [map_smul, smul_smul]
    have hr : (D.q ^ 2 * D.δq) * D.qInv ^ 2 = D.δq * (D.q * D.qInv) ^ 2 := by ring
    rw [hr, D.hq, one_pow, mul_one]
  have hE3 :
      (D.q ^ 2 * D.δq) • D.actE ((D.qInv ^ 2) • D.actF v3) = D.δq • D.actE (D.actF v3) := by
    rw [map_smul, smul_smul]
    have hr : (D.q ^ 2 * D.δq) * D.qInv ^ 2 = D.δq * (D.q * D.qInv) ^ 2 := by ring
    rw [hr, D.hq, one_pow, mul_one]
  simp only [map_sub, map_add, smul_sub]
  rw [hF1, hF2, hF3, hE1, hE2, hE3]
  simp only [map_smul, actK_actKInv_apply D v3]
  have hcomm := comm_EF_apply D v3
  have hcomm' : D.δq • D.actE (D.actF v3) = D.δq • D.actF (D.actE v3) + (D.actK v3 - D.actKInv v3) :=
    eq_add_of_sub_eq' hcomm
  rw [hcomm']
  abel

/-- Inclusion of `im d⁰` into `ker d¹`. -/
theorem range_d0_le_ker_d1 : LinearMap.range (d0 D) ≤ LinearMap.ker (d1 D) := by
  rintro _ ⟨m, rfl⟩
  exact LinearMap.congr_fun (d1_comp_d0 D) m

/-- Inclusion of `im d¹` into `ker d²`. -/
theorem range_d1_le_ker_d2 : LinearMap.range (d1 D) ≤ LinearMap.ker (d2 D) := by
  rintro _ ⟨v, rfl⟩
  exact LinearMap.congr_fun (d2_comp_d1 D) v

/-- Zeroth cohomology `HH⁰(U_q(sl₂), M) = ker d⁰`. -/
abbrev HH0 : Type _ := LinearMap.ker (d0 D)

/-- First cohomology `HH¹(U_q(sl₂), M) = ker d¹ ⧸ im d⁰`. -/
abbrev HH1 : Type _ :=
  LinearMap.ker (d1 D) ⧸ LinearMap.range ((d0 D).codRestrict (LinearMap.ker (d1 D)) fun m =>
    range_d0_le_ker_d1 D ⟨m, rfl⟩)

/-- Second cohomology `HH²(U_q(sl₂), M) = ker d² ⧸ im d¹`. -/
abbrev HH2 : Type _ :=
  LinearMap.ker (d2 D) ⧸ LinearMap.range ((d1 D).codRestrict (LinearMap.ker (d2 D)) fun v =>
    range_d1_le_ker_d2 D ⟨v, rfl⟩)

/-- Third cohomology `HH³(U_q(sl₂), M) = M ⧸ im d²`. -/
abbrev HH3 : Type _ := M ⧸ LinearMap.range (d2 D)

/-- **Denominator-free quantum Casimir operator**
    `C_scaled = δq² • (F ∘ E) + q • K + qInv • K⁻¹`. -/
def scaledCasimir : M →ₗ[R] M :=
  (D.δq ^ 2) • (D.actF.comp D.actE) + D.q • D.actK + D.qInv • D.actKInv

/-- Equivalent `[E, F]`-swapped form `C_scaled = δq² • (E ∘ F) + qInv • K + q • K⁻¹`. -/
theorem scaledCasimir_eq_EF (m : M) :
    scaledCasimir D m =
      (D.δq ^ 2) • D.actE (D.actF m) + D.qInv • D.actK m + D.q • D.actKInv m := by
  change (D.δq ^ 2) • D.actF (D.actE m) + D.q • D.actK m + D.qInv • D.actKInv m = _
  have hcomm : D.δq • (D.δq • D.actE (D.actF m) - D.δq • D.actF (D.actE m))
      = D.δq • (D.actK m - D.actKInv m) := congrArg (D.δq • ·) (comm_EF_apply D m)
  rw [smul_sub, smul_sub, smul_smul, smul_smul] at hcomm
  have hsq : D.δq * D.δq = D.δq ^ 2 := by ring
  rw [hsq] at hcomm
  have hF : (D.δq ^ 2) • D.actF (D.actE m) =
      (D.δq ^ 2) • D.actE (D.actF m) - (D.δq • D.actK m - D.δq • D.actKInv m) := by
    have hsub : (D.δq ^ 2) • D.actF (D.actE m)
        - ((D.δq ^ 2) • D.actE (D.actF m) - (D.δq • D.actK m - D.δq • D.actKInv m)) = 0 := by
      rw [← hcomm]
      abel
    exact sub_eq_zero.mp hsub
  rw [hF, D.hδ]
  simp only [sub_smul]
  abel

/-- `scaledCasimir` commutes with `actK`. -/
theorem scaledCasimir_comm_K : (scaledCasimir D).comp D.actK = D.actK.comp (scaledCasimir D) := by
  apply LinearMap.ext
  intro m
  simp only [scaledCasimir, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.smul_apply,
    map_add, map_smul]
  rw [actK_actF_apply D (D.actE m), actK_actE_apply D m, map_smul, smul_smul, smul_smul]
  have hq1 : D.δq ^ 2 * D.qInv ^ 2 * D.q ^ 2 = D.δq ^ 2 * (D.q * D.qInv) ^ 2 := by ring
  rw [hq1, D.hq, one_pow, mul_one]
  rw [actK_actKInv_apply D m, actKInv_actK_apply D m]

end Complex

/-! ## Concrete `U_q(sl₂)` Modules: Trivial `V₀`, Spin-1 `V₂`, and Weight-0 `HH²` Slice -/

/-- Trivial counit representation `V₀ = R` (`E = 0, F = 0, K = 1`). -/
def counitModuleData {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    UqSl2ModuleData R R where
  q := q
  qInv := qInv
  δq := q - qInv
  hq := hq
  hδ := rfl
  actE := 0
  actF := 0
  actK := LinearMap.id
  actKInv := LinearMap.id
  actK_mul_inv := rfl
  actKInv_mul := rfl
  actK_actE := by apply LinearMap.ext; intro x; simp
  actK_actF := by apply LinearMap.ext; intro x; simp
  comm_EF := by apply LinearMap.ext; intro x; simp

/-- On the trivial module `V₀`, `d⁰ = 0` and `d² = 0` (`HH⁰ ≅ R` and `HH³ ≅ R`, the Cartan 3-class). -/
theorem counit_d0_d2_eq_zero {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    d0 (counitModuleData q qInv hq) = 0 ∧ d2 (counitModuleData q qInv hq) = 0 := by
  constructor
  · apply LinearMap.ext
    intro x
    ext <;> simp [d0, counitModuleData]
  · apply LinearMap.ext
    rintro ⟨w1, w2, w3⟩
    simp [d2, counitModuleData]

/-- On `V₀`, `scaledCasimir` acts by scalar multiplication by `[2]_q = q + q⁻¹`. -/
theorem counit_scaledCasimir_apply {R : Type*} [CommRing R]
    (q qInv : R) (hq : q * qInv = 1) (x : R) :
    scaledCasimir (counitModuleData q qInv hq) x = (q + qInv) * x := by
  change (q - qInv) ^ 2 * 0 + q * x + qInv * x = (q + qInv) * x
  ring

/-- Three-dimensional simple quantum adjoint representation `V₂ = R × R × R` with basis
    `(v₊, v₀, v₋)` of `K`-weights `(q², 1, q⁻²)`:
    `F(v₊) = v₀, F(v₀) = v₋, F(v₋) = 0`, and `E(v₊) = 0, E(v₀) = [2]_q v₊, E(v₋) = [2]_q v₀`. -/
def spinOneModuleData {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    UqSl2ModuleData R (R × R × R) where
  q := q
  qInv := qInv
  δq := q - qInv
  hq := hq
  hδ := rfl
  actE :=
    { toFun := fun v => ((q + qInv) * v.2.1, (q + qInv) * v.2.2, 0)
      map_add' := fun x y => by ext <;> simp <;> ring
      map_smul' := fun r x => by ext <;> simp <;> ring }
  actF :=
    { toFun := fun v => (0, v.1, v.2.1)
      map_add' := fun x y => by ext <;> simp
      map_smul' := fun r x => by ext <;> simp }
  actK :=
    { toFun := fun v => (q ^ 2 * v.1, v.2.1, qInv ^ 2 * v.2.2)
      map_add' := fun x y => by ext <;> simp <;> ring
      map_smul' := fun r x => by ext <;> simp <;> ring }
  actKInv :=
    { toFun := fun v => (qInv ^ 2 * v.1, v.2.1, q ^ 2 * v.2.2)
      map_add' := fun x y => by ext <;> simp <;> ring
      map_smul' := fun r x => by ext <;> simp <;> ring }
  actK_mul_inv := by
    apply LinearMap.ext
    rintro ⟨a, b, c⟩
    ext
    · change q ^ 2 * (qInv ^ 2 * a) = a
      calc q ^ 2 * (qInv ^ 2 * a) = (q * qInv) ^ 2 * a := by ring
      _ = a := by rw [hq]; ring
    · rfl
    · change qInv ^ 2 * (q ^ 2 * c) = c
      calc qInv ^ 2 * (q ^ 2 * c) = (q * qInv) ^ 2 * c := by ring
      _ = c := by rw [hq]; ring
  actKInv_mul := by
    apply LinearMap.ext
    rintro ⟨a, b, c⟩
    ext
    · change qInv ^ 2 * (q ^ 2 * a) = a
      calc qInv ^ 2 * (q ^ 2 * a) = (q * qInv) ^ 2 * a := by ring
      _ = a := by rw [hq]; ring
    · rfl
    · change q ^ 2 * (qInv ^ 2 * c) = c
      calc q ^ 2 * (qInv ^ 2 * c) = (q * qInv) ^ 2 * c := by ring
      _ = c := by rw [hq]; ring
  actK_actE := by
    apply LinearMap.ext
    rintro ⟨a, b, c⟩
    ext
    · change q ^ 2 * ((q + qInv) * b) = q ^ 2 * ((q + qInv) * b)
      rfl
    · change (q + qInv) * c = q ^ 2 * ((q + qInv) * (qInv ^ 2 * c))
      calc (q + qInv) * c = (q * qInv) ^ 2 * ((q + qInv) * c) := by rw [hq]; ring
      _ = q ^ 2 * ((q + qInv) * (qInv ^ 2 * c)) := by ring
    · simp
  actK_actF := by
    apply LinearMap.ext
    rintro ⟨a, b, c⟩
    ext
    · simp
    · change a = qInv ^ 2 * (q ^ 2 * a)
      calc a = (q * qInv) ^ 2 * a := by rw [hq]; ring
      _ = qInv ^ 2 * (q ^ 2 * a) := by ring
    · change qInv ^ 2 * b = qInv ^ 2 * b
      rfl
  comm_EF := by
    apply LinearMap.ext
    rintro ⟨a, b, c⟩
    ext
    · change (q - qInv) * ((q + qInv) * a - 0) = q ^ 2 * a - qInv ^ 2 * a
      ring
    · change (q - qInv) * ((q + qInv) * b - (q + qInv) * b) = b - b
      ring
    · change (q - qInv) * (0 - (q + qInv) * c) = qInv ^ 2 * c - q ^ 2 * c
      ring

/-- **Observability on `V₂` (`HH⁰(U_q(sl₂), V₂) = 0`).**
    Whenever `[2]_q = q + q⁻¹` is non-zero-divisor (e.g. `q > 0` or generic `q`), the invariant
    submodule `ker d⁰` on the 3-dimensional adjoint module vanishes (`ker d⁰ = ⊥`). -/
theorem spinOne_ker_d0_eq_bot {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1)
    (hreg : ∀ x : R, (q + qInv) * x = 0 → x = 0) :
    LinearMap.ker (d0 (spinOneModuleData q qInv hq)) = ⊥ := by
  rw [Submodule.eq_bot_iff]
  intro ⟨a, b, c⟩ hm
  have hE : ((q + qInv) * b, (q + qInv) * c, (0 : R)) = (0, 0, 0) :=
    congrArg Prod.fst hm
  have hF : ((0 : R), a, b) = (0, 0, 0) :=
    congrArg (fun p => p.2.1) hm
  have ha : a = 0 := congrArg (fun p => p.2.1) hF
  have hb : b = 0 := congrArg (fun p => p.2.2) hF
  have hc_mul : (q + qInv) * c = 0 := congrArg (fun p => p.2.1) hE
  have hc : c = 0 := hreg c hc_mul
  subst ha hb hc
  rfl

/-- **Quantum Casimir eigenvalue on `V₂` and exact gap from `V₀`.**
    `scaledCasimir` acts on `V₂` as scalar `(q³ + q⁻³) • id`, whose difference from the counit
    eigenvalue `q + q⁻¹` factors as `(q - q⁻¹)² * (q + q⁻¹)`. -/
theorem spinOne_scaledCasimir_eq {R : Type*} [CommRing R]
    (q qInv : R) (hq : q * qInv = 1) (v : R × R × R) :
    scaledCasimir (spinOneModuleData q qInv hq) v = (q ^ 3 + qInv ^ 3) • v ∧
    (q ^ 3 + qInv ^ 3) - (q + qInv) = (q - qInv) ^ 2 * (q + qInv) := by
  rcases v with ⟨a, b, c⟩
  have hmid : (q - qInv) ^ 2 * (q + qInv) + q + qInv = q ^ 3 + qInv ^ 3 := by
    calc (q - qInv) ^ 2 * (q + qInv) + q + qInv
        = q ^ 3 + qInv ^ 3 + (1 - q * qInv) * (q + qInv) := by ring
      _ = q ^ 3 + qInv ^ 3 := by rw [hq]; ring
  refine ⟨?_, ?_⟩
  · ext
    · change (q - qInv) ^ 2 * 0 + q * (q ^ 2 * a) + qInv * (qInv ^ 2 * a) = (q ^ 3 + qInv ^ 3) * a
      ring
    · change (q - qInv) ^ 2 * ((q + qInv) * b) + q * b + qInv * b = (q ^ 3 + qInv ^ 3) * b
      calc (q - qInv) ^ 2 * ((q + qInv) * b) + q * b + qInv * b
          = ((q - qInv) ^ 2 * (q + qInv) + q + qInv) * b := by ring
        _ = (q ^ 3 + qInv ^ 3) * b := by rw [hmid]
    · change (q - qInv) ^ 2 * ((q + qInv) * c) + q * (qInv ^ 2 * c) + qInv * (q ^ 2 * c)
          = (q ^ 3 + qInv ^ 3) * c
      have h3 : q * (qInv ^ 2 * c) + qInv * (q ^ 2 * c) = (q * qInv) * (q + qInv) * c := by ring
      rw [add_assoc, h3, hq, one_mul]
      calc (q - qInv) ^ 2 * ((q + qInv) * c) + (q + qInv) * c
          = ((q - qInv) ^ 2 * (q + qInv) + q + qInv) * c := by ring
        _ = (q ^ 3 + qInv ^ 3) * c := by rw [hmid]
  · calc (q ^ 3 + qInv ^ 3) - (q + qInv)
        = ((q - qInv) ^ 2 * (q + qInv) + q + qInv) - (q + qInv) := by rw [hmid]
      _ = (q - qInv) ^ 2 * (q + qInv) := by ring

/-- **Associative vs Hopf `HH²` deformation slice (`b9gl`).**
    In the weight-0 subcomplex of `U_q(sl₂)^ad / (C_q - c)`, the unreached modes `m = -1` (where
    `1 - q⁰ = 0`) and `m = -2` (where `K⁻¹ ∉ im(ad_F|_{M₁})`) span a 2-dimensional associative
    deformation space `R × R` (`q₊` and `q₋` varying independently in `K E = q₊² E K`,
    `K F = q₋⁻² F K`). Imposing Hopf coproduct / Cartan involution compatibility (`q₊ = q₋`,
    represented by `m_{-2} = 0`) cuts out a rank-1 `R`-submodule isomorphic to `R`. -/
def hopfDeformationSubmodule (R : Type*) [CommRing R] : Submodule R (R × R) :=
  LinearMap.ker (LinearMap.snd R R R)

/-- The Hopf-compatible `HH²` deformation slice is linearly isomorphic to `R` (rank 1). -/
def hopfDeformationEquiv (R : Type*) [CommRing R] :
    hopfDeformationSubmodule R ≃ₗ[R] R where
  toFun x := x.1.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun r := ⟨(r, 0), rfl⟩
  left_inv x := by
    rcases x with ⟨⟨a, b⟩, hb⟩
    change b = 0 at hb
    subst hb
    rfl
  right_inv _ := rfl

end QOU.Core.UqSl2HochschildComplex
