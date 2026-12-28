import MathlibExt.ThreeSymmetricEinstein

/-!
# The Jacobi identity for the standard `𝔰𝔲(2)` isotropy

An `𝔰𝔲(2)`-equivariant map from `𝔪 = ℂ² ⊕ ℂ` to `𝔰𝔲(3)` has six real parameters `a, b, c, d, p, q`.
Together with the nearly Kähler tensor `P` it gives a bracket on `𝔪`. This file proves that the
Jacobi identity for this bracket implies `μ ^ 2 * (p ^ 2 + q ^ 2 + μ ^ 2) = 0`
(`IsAdapted.su2_jacobi`).
`ThreeSymmetricSu2` uses this to show that `𝔰𝔲(2)` is not an isotropy algebra.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The polynomial identity behind `no_standard_su2`. -/
theorem su2_certificate (a b c d p q m : R)
    (E0 : a ^ 2 + a * m + b ^ 2 - d ^ 2 - d * q - 2 * m ^ 2 = 0)
    (E1 : a ^ 2 - a * m + b ^ 2 - c ^ 2 + c * p - 2 * m ^ 2 = 0)
    (E2 : p ^ 2 + p * c - a ^ 2 - b ^ 2 - d * q + q ^ 2 + 4 * m ^ 2 = 0)
    (E3 : 2 * p * a + b * d - c * m = 0)
    (E4 : -(p * b) + 2 * a * d + a * q - b * c + d * m - q * m = 0)
    (E5 : -(2 * p * b) + a * d + d * m = 0)
    (E6 : -(p * a) + p * m - a * c - 2 * b * d - b * q + c * m = 0) :
    4 * (m ^ 2 * (p ^ 2 + q ^ 2 + m ^ 2)) = 0 := by
  linear_combination (-a ^ 2 + 3 * a * m - b ^ 2 - m ^ 2) * E0 +
    (2 * a ^ 2 + 3 * a * m + 2 * b ^ 2 - m ^ 2) * E1 + (a ^ 2 + 3 * a * m + b ^ 2) * E2 +
    (-10 * a * c - 8 * a * p - b * d + 2 * b * q + 6 * c * m + 8 * p * m) * E3 +
    (-8 * a * d - a * q - 2 * b * c + b * p - 3 * d * m - 4 * q * m) * E4 +
    (15 * a * d + 10 * a * q + 2 * b * c + 2 * d * m) * E5 +
    (-2 * a * c - 15 * a * p + b * q + 5 * c * m + 4 * p * m) * E6

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b' : Basis (Fin 3 ⊕ Fin 3) R M}

set_option linter.unusedSimpArgs false in
set_option maxHeartbeats 1600000 in
-- The bracket has fifteen components, and each Jacobi component multiplies two of them.
/-- The Jacobi identity for the bracket with the parameters `a, b, c, d, p, q`. -/
theorem IsAdapted.su2_jacobi (h : IsAdapted g J P μ b') (hJ : ∀ x, J (J x) = -x)
    (hP : ∀ x y, P x y = -P y x) (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPself : ∀ x, P x x = 0)
    {e : Fin 3 → M} (he : ∀ i, e i = b' (Sum.inl i))
    {S B : M →ₗ[R] M →ₗ[R] M} (hSJ : ∀ x y, S x (J y) = J (S x y))
    (hB : ∀ x y, B x y = (2 : R) • J (P x y) + S x y - S y x) {a b c d p q : R}
    (s00 : S (e 0) (e 0) = -d • e 2 - c • J (e 2)) (s01 : S (e 0) (e 1) = -b • e 2 - a • J (e 2))
    (s02 : S (e 0) (e 2) = d • e 0 - c • J (e 0) + b • e 1 - a • J (e 1))
    (s10 : S (e 1) (e 0) = b • e 2 + a • J (e 2)) (s11 : S (e 1) (e 1) = -d • e 2 - c • J (e 2))
    (s12 : S (e 1) (e 2) = -b • e 0 + a • J (e 0) + d • e 1 - c • J (e 1))
    (s20 : S (e 2) (e 0) = p • J (e 0)) (s21 : S (e 2) (e 1) = p • J (e 1))
    (s22 : S (e 2) (e 2) = (-2 * p) • J (e 2))
    (s30 : S (J (e 0)) (e 0) = -c • e 2 + d • J (e 2))
    (s31 : S (J (e 0)) (e 1) = a • e 2 - b • J (e 2))
    (s32 : S (J (e 0)) (e 2) = c • e 0 + d • J (e 0) - a • e 1 - b • J (e 1))
    (s40 : S (J (e 1)) (e 0) = -a • e 2 + b • J (e 2))
    (s41 : S (J (e 1)) (e 1) = -c • e 2 + d • J (e 2))
    (s42 : S (J (e 1)) (e 2) = a • e 0 + b • J (e 0) + c • e 1 + d • J (e 1))
    (s50 : S (J (e 2)) (e 0) = q • J (e 0)) (s51 : S (J (e 2)) (e 1) = q • J (e 1))
    (s52 : S (J (e 2)) (e 2) = (-2 * q) • J (e 2))
    (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (j1 : g (B (B (e 0) (e 1)) (e 2) + B (B (e 1) (e 2)) (e 0) + B (B (e 2) (e 0)) (e 1))
      (e 2) = 0)
    (j2 : g (B (B (e 0) (e 1)) (e 2) + B (B (e 1) (e 2)) (e 0) + B (B (e 2) (e 0)) (e 1))
      (J (e 2)) = 0)
    (j3 : g (B (B (e 0) (e 2)) (J (e 0)) + B (B (e 2) (J (e 0))) (e 0) +
      B (B (J (e 0)) (e 0)) (e 2)) (J (e 2)) = 0)
    (j4 : g (B (B (e 0) (J (e 0))) (J (e 2)) + B (B (J (e 0)) (J (e 2))) (e 0) +
      B (B (J (e 2)) (e 0)) (J (e 0))) (e 2) = 0)
    (j5 : g (B (B (e 0) (e 2)) (J (e 2)) + B (B (e 2) (J (e 2))) (e 0) +
      B (B (J (e 2)) (e 0)) (e 2)) (J (e 0)) = 0)
    (j6 : g (B (B (e 0) (e 2)) (J (e 1)) + B (B (e 2) (J (e 1))) (e 0) +
      B (B (J (e 1)) (e 0)) (e 2)) (e 2) = 0)
    (j7 : g (B (B (e 0) (e 2)) (J (e 1)) + B (B (e 2) (J (e 1))) (e 0) +
      B (B (J (e 1)) (e 0)) (e 2)) (J (e 2)) = 0) :
    μ ^ 2 * (p ^ 2 + q ^ 2 + μ ^ 2) = 0 := by
  have hPJ' := apply_J_left hP hPJ
  have p01 : P (e 0) (e 1) = μ • e 2 := by rw [he, he, he, h.p01]
  have p12 : P (e 1) (e 2) = μ • e 0 := by rw [he, he, he, h.p12]
  have p20 : P (e 2) (e 0) = μ • e 1 := by rw [he, he, he, h.p20]
  have p10 : P (e 1) (e 0) = -(μ • e 2) := by rw [hP, p01]
  have p21 : P (e 2) (e 1) = -(μ • e 0) := by rw [hP, p12]
  have p02 : P (e 0) (e 2) = -(μ • e 1) := by rw [hP, p20]
  have b01 : B (e 0) (e 1) =
      (-2 * b) • e 2 + (-2 * a + 2 * μ) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b02 : B (e 0) (e 2) =
      d • e 0 + b • e 1 + (-c - p) • J (e 0) + (-a - 2 * μ) • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b03 : B (e 0) (J (e 0)) =
      (2 * c) • e 2 + (-2 * d) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b04 : B (e 0) (J (e 1)) =
      (2 * a + 2 * μ) • e 2 + (-2 * b) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b05 : B (e 0) (J (e 2)) =
      c • e 0 + (a - 2 * μ) • e 1 + (d - q) • J (e 0) + b • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b12 : B (e 1) (e 2) =
      (-b) • e 0 + d • e 1 + (a + 2 * μ) • J (e 0) + (-c - p) • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b13 : B (e 1) (J (e 0)) =
      (-2 * a - 2 * μ) • e 2 + (2 * b) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b14 : B (e 1) (J (e 1)) =
      (2 * c) • e 2 + (-2 * d) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b15 : B (e 1) (J (e 2)) =
      (-a + 2 * μ) • e 0 + c • e 1 + (-b) • J (e 0) + (d - q) • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b23 : B (e 2) (J (e 0)) =
      (-c - p) • e 0 + (a + 2 * μ) • e 1 + (-d) • J (e 0) + b • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b24 : B (e 2) (J (e 1)) =
      (-a - 2 * μ) • e 0 + (-c - p) • e 1 + (-b) • J (e 0) + (-d) • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b25 : B (e 2) (J (e 2)) =
      (2 * p) • e 2 + (2 * q) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b34 : B (J (e 0)) (J (e 1)) =
      (2 * b) • e 2 + (2 * a - 2 * μ) • J (e 2) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b35 : B (J (e 0)) (J (e 2)) =
      (-d + q) • e 0 + b • e 1 + c • J (e 0) + (-a + 2 * μ) • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have b45 : B (J (e 1)) (J (e 2)) =
      (-b) • e 0 + (-d + q) • e 1 + (a - 2 * μ) • J (e 0) + c • J (e 1) := by
    rw [hB]
    simp only [hSJ, hPJ, hPJ', hPself, p01, p12, p20, p10, p21, p02, s00, s01, s02, s10, s11,
      s12, s20, s21, s22, s30, s31, s32, s40, s41, s42, s50, s51, s52, map_add, map_sub, map_neg,
      map_smul, map_zero, hJ]
    module
  have hs : ∀ x y, B y x = -B x y := fun x y => by rw [hB, hB, hP y x, map_neg]; module
  have hz : ∀ x, B x x = 0 := fun x => by rw [hB, hPself, map_zero]; module
  have o1 : ∀ i j, g (e i) (e j) = if i = j then 1 else 0 := fun i j => by
    rw [he, he, h.orthonormal]; simp
  have o2 : ∀ i j, g (e i) (J (e j)) = 0 := fun i j => by
    rw [he, he, ← h.inr, h.orthonormal]; simp
  have o3 : ∀ i j, g (J (e i)) (e j) = 0 := fun i j => by
    rw [he, he, ← h.inr, h.orthonormal]; simp
  have o4 : ∀ i j, g (J (e i)) (J (e j)) = if i = j then 1 else 0 := fun i j => by
    rw [he, he, ← h.inr, ← h.inr, h.orthonormal]; simp
  have n10 := hs (e 0) (e 1)
  rw [b01] at n10
  have n20 := hs (e 0) (e 2)
  rw [b02] at n20
  have n30 := hs (e 0) (J (e 0))
  rw [b03] at n30
  have n40 := hs (e 0) (J (e 1))
  rw [b04] at n40
  have n50 := hs (e 0) (J (e 2))
  rw [b05] at n50
  have n21 := hs (e 1) (e 2)
  rw [b12] at n21
  have n31 := hs (e 1) (J (e 0))
  rw [b13] at n31
  have n41 := hs (e 1) (J (e 1))
  rw [b14] at n41
  have n51 := hs (e 1) (J (e 2))
  rw [b15] at n51
  have n32 := hs (e 2) (J (e 0))
  rw [b23] at n32
  have n42 := hs (e 2) (J (e 1))
  rw [b24] at n42
  have n52 := hs (e 2) (J (e 2))
  rw [b25] at n52
  have n43 := hs (J (e 0)) (J (e 1))
  rw [b34] at n43
  have n53 := hs (J (e 0)) (J (e 2))
  rw [b35] at n53
  have n54 := hs (J (e 1)) (J (e 2))
  rw [b45] at n54
  simp only [b01, b02, b03, b04, b05, b12, b13, b14, b15, b23, b24, b25, b34, b35, b45, n10,
    n20, n30, n40, n50, n21, n31, n41, n51, n32, n42, n52, n43, n53, n54, hz, map_add,
    map_neg, map_smul, map_zero, LinearMap.add_apply, LinearMap.neg_apply,
    LinearMap.smul_apply, LinearMap.zero_apply, o1, o2, o3, o4, Fin.isValue, Fin.reduceEq,
    if_true, if_false, smul_eq_mul, mul_zero, mul_one, add_zero, zero_add, neg_zero]
    at j1 j2 j3 j4 j5 j6 j7
  have h4 : ∀ r : R, 4 * r = 0 → r = 0 := fun r hr => h2 _ (h2 _ (by linear_combination hr))
  refine h4 _ (su2_certificate a b c d p q μ (h4 _ ?_) (h4 _ ?_) (h2 _ ?_) (h4 _ ?_) (h4 _ ?_)
    (h4 _ ?_) (h4 _ ?_))
  · linear_combination j3
  · linear_combination j4
  · linear_combination j5
  · linear_combination j1
  · linear_combination j2
  · linear_combination j6
  · linear_combination j7

end MathlibExt.ThreeSymmetric
