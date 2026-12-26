import MathlibExt.OrderedConeCocycle
import Mathlib.LinearAlgebra.Determinant

/-!
# The degree is invariant under orientation-preserving projective maps

Over any linearly ordered commutative ring, an injective linear map `A` that multiplies the volume
form by a positive factor, followed by positive rescalings of the vectors and of the point, does
not change the degree `deg ω X y` (`deg_smul_map`). For an endomorphism of a free module of rank `n
+ 1` the factor is the determinant (`compLinearMap_eq_det_smul`).
-/

set_option autoImplicit false

namespace MathlibExt.OrderedConeCocycle

open Module

variable {n : ℕ} {K : Type*} [CommRing K]
  {V V' : Type*} [AddCommGroup V] [Module K V] [AddCommGroup V'] [Module K V']

/-- An endomorphism multiplies a volume form by its determinant. -/
theorem compLinearMap_eq_det_smul (b : Basis (Fin (n + 1)) K V) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K)
    (A : V →ₗ[K] V) : ω.compLinearMap A = LinearMap.det A • ω := by
  ext X
  rw [ω.eq_smul_basis_det b]
  simp only [AlternatingMap.compLinearMap_apply, AlternatingMap.smul_apply, smul_eq_mul]
  rw [show (fun i => A (X i)) = A ∘ X from rfl, b.det_comp]
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- Positive rescalings do not change the cone. -/
theorem cone_smul_iff {ι : Type*} [Fintype ι] [DecidableEq ι] (X : ι → V)
    {r : ι → K} (hr : ∀ i, 0 < r i) {s : K} (hs : 0 < s) {y : V} :
    s • y ∈ cone (K := K) (fun i => r i • X i) ↔ y ∈ cone (K := K) X := by
  constructor
  · rintro ⟨t, ht, c, hc, h⟩
    refine ⟨t * s, mul_pos ht hs, fun i => c i * r i, fun i => mul_nonneg (hc i) (hr i).le, ?_⟩
    simp only [MulAction.mul_smul]
    exact h
  · rintro ⟨t, ht, c, hc, h⟩
    refine ⟨t * ∏ j, r j, mul_pos ht (Finset.prod_pos fun j _ => hr j),
      fun i => s * (c i * ∏ j ∈ Finset.univ.erase i, r j), fun i => mul_nonneg hs.le
        (mul_nonneg (hc i) (Finset.prod_nonneg fun j _ => (hr j).le)), ?_⟩
    have e : ∀ i, (s * (c i * ∏ j ∈ Finset.univ.erase i, r j)) • r i • X i =
        (s * ∏ j, r j) • c i • X i := fun i => by
      rw [smul_smul, smul_smul, ← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
      congr 1; ring
    rw [Finset.sum_congr rfl fun i _ => e i, ← Finset.smul_sum, ← h, smul_smul, smul_smul]
    congr 1; ring

omit [IsStrictOrderedRing K] in
/-- An injective linear map preserves and reflects cones. -/
theorem map_mem_cone_iff {ι : Type*} [Fintype ι] {A : V →ₗ[K] V'} (hA : Function.Injective A)
    (X : ι → V) {y : V} : A y ∈ cone (K := K) (fun i => A (X i)) ↔ y ∈ cone (K := K) X := by
  refine exists_congr fun r => and_congr_right fun _ => exists_congr fun c =>
    and_congr_right fun _ => ?_
  simp only [← map_smul, ← map_sum]
  exact hA.eq_iff

/-- **Orientation-preserving projective maps preserve the degree.** -/
theorem deg_smul_map {ω : V [⋀^Fin (n + 1)]→ₗ[K] K} {ω' : V' [⋀^Fin (n + 1)]→ₗ[K] K}
    {A : V →ₗ[K] V'} (hA : Function.Injective A) {a : K} (ha : 0 < a)
    (hω : ω'.compLinearMap A = a • ω)
    (X : Fin (n + 1) → V) (y : V) {r : Fin (n + 1) → K} (hr : ∀ i, 0 < r i) {s : K} (hs : 0 < s) :
    deg ω' (fun i => r i • A (X i)) (s • A y) = deg ω X y := by
  have hc : s • A y ∈ cone (K := K) (fun i => r i • A (X i)) ↔ y ∈ cone (K := K) X := by
    rw [cone_smul_iff _ hr hs, map_mem_cone_iff hA]
  have hd : ω' (fun i => r i • A (X i)) = (∏ i, r i) * (a * ω X) := by
    have h1 : ω' (fun i => A (X i)) = a * ω X := congrArg (fun g => g X) hω
    rw [← h1]
    exact ω'.toMultilinearMap.map_smul_univ r fun i => A (X i)
  by_cases h : y ∈ cone (K := K) X
  · rw [deg_of_mem h, deg_of_mem (hc.2 h), hd, sign_mul, sign_mul, sign_pos ha,
      sign_pos (Finset.prod_pos fun i _ => hr i), one_mul, one_mul]
  · rw [deg_of_notMem h, deg_of_notMem (hc.not.2 h)]

end MathlibExt.OrderedConeCocycle
