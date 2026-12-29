import MathlibExt.CrossSquareUniqueness
import Mathlib.Algebra.Quaternion

/-!
# Automorphisms of the cross product come from quaternions

Let `R` be an ordered commutative ring and `ρ` an injective linear map of `R³` with
`ρ x × ρ y = ρ (x × y)`. Then `ρ` preserves the scalar product (`dot_map`), and there is a
quaternion `u ≠ 0` with `u x = ρ(x) u` for each `x` in `R³`, seen as an imaginary quaternion
(`exists_quaternion`). Over `ℝ` the quaternion can have norm `1`: this is the surjection
`SU(2) → SO(3)`.

The proof takes the average `q − Σ ρ(eᵢ) q eᵢ` over the group of the eight quaternions. The
average of some `q` in the basis `1, i, j, k` is not `0`, because the trace of `q ↦ ρ(eᵢ) q eᵢ` is
`0`.
-/

namespace MathlibExt.CrossSquare

open DotCross Quaternion

variable {R : Type*} [CommRing R]

/-- The average over the eight quaternions intertwines the two triples. -/
theorem average_mul {H : Type*} [Ring H] {a b c i j k : H} (h1 : a * b = c)
    (ha : a * a = -1) (g3 : k * i = j) (gi : i * i = -1) (q : H) :
    a * (q - (a * q * i + b * q * j + c * q * k)) =
      (q - (a * q * i + b * q * j + c * q * k)) * i := by
  have h4 : a * c = -b := by rw [← h1, ← mul_assoc, ha, neg_one_mul]
  have g4 : j * i = -k := by rw [← g3, mul_assoc, gi, mul_neg_one]
  have e1 : a * (a * q * i) = -(q * i) := by rw [← mul_assoc, ← mul_assoc, ha]; noncomm_ring
  have e2 : a * (b * q * j) = c * q * j := by rw [← mul_assoc, ← mul_assoc, h1]
  have e3 : a * (c * q * k) = -(b * q * k) := by
    rw [← mul_assoc, ← mul_assoc, h4]; noncomm_ring
  have e4 : a * q * i * i = -(a * q) := by rw [mul_assoc, gi]; noncomm_ring
  have e5 : b * q * j * i = -(b * q * k) := by rw [mul_assoc, g4]; noncomm_ring
  have e6 : c * q * k * i = c * q * j := by rw [mul_assoc, g3]
  rw [mul_sub, mul_add, mul_add, e1, e2, e3, sub_mul, add_mul, add_mul, e4, e5, e6]
  abel

/-- A triple as an imaginary quaternion. -/
def imq (x : V R) : ℍ[R] := ⟨0, x 0, x 1, x 2⟩

theorem imq_mul (x y : V R) (h : dotProduct x y = 0) : imq x * imq y = imq (crossProduct x y) := by
  rw [dot_apply] at h
  ext <;> simp [imq, cross_apply]
  · linear_combination -h
  all_goals ring

theorem imq_sq (x : V R) (h : dotProduct x x = 1) : imq x * imq x = -1 := by
  rw [dot_apply] at h
  ext <;> simp [imq]
  · linear_combination -h
  all_goals ring

variable [LinearOrder R] [IsStrictOrderedRing R] {ρ : V R →ₗ[R] V R}
  (hρ : ∀ x y, crossProduct (ρ x) (ρ y) = ρ (crossProduct x y)) (h0 : ∀ x, ρ x = 0 → x = 0)

include hρ h0

theorem dot_map (x y : V R) : dotProduct (ρ x) (ρ y) = dotProduct x y := by
  have tr : ∀ a b c : V R, crossProduct a (crossProduct b c) =
      dotProduct a c • b - dotProduct a b • c := fun a b c => by
    ext i; fin_cases i <;> simp [cross_apply, dot_apply] <;> ring
  by_cases hy : y = 0
  · rw [hy, map_zero, dotProduct_zero, dotProduct_zero]
  have key : ∀ b, (dotProduct x y - dotProduct (ρ x) (ρ y)) • crossProduct b y = 0 := fun b => by
    have h1 := tr (ρ x) (ρ b) (ρ y)
    rw [hρ, hρ, tr, map_sub, map_smul, map_smul] at h1
    refine h0 _ ?_
    have h2 := congrArg (fun z => crossProduct z (ρ y)) h1
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, cross_self, smul_zero,
      sub_zero] at h2
    rw [map_smul, sub_smul, ← hρ, h2, sub_self]
  by_contra hne
  have h3 : ∀ b, crossProduct b y = 0 := fun b =>
    (smul_eq_zero.1 (key b)).resolve_left fun h => hne (sub_eq_zero.1 h).symm
  have a1 := congrFun (h3 ![1, 0, 0]) 1
  have a2 := congrFun (h3 ![1, 0, 0]) 2
  have a3 := congrFun (h3 ![0, 1, 0]) 2
  simp [cross_apply] at a1 a2 a3
  exact hy (by ext i; fin_cases i <;> simp [a1, a2, a3])

theorem exists_quaternion : ∃ u : ℍ[R], u ≠ 0 ∧ ∀ x : V R, u * imq x = imq (ρ x) * u := by
  set A := ρ ![1, 0, 0] with hA
  set B := ρ ![0, 1, 0] with hB
  set C := ρ ![0, 0, 1] with hC
  have d := dot_map hρ h0
  have ab : imq A * imq B = imq C := by
    rw [imq_mul _ _ (by rw [d]; simp), hρ, hC]; congr 2; simp [cross_apply]
  have bc : imq B * imq C = imq A := by
    rw [imq_mul _ _ (by rw [d]; simp), hρ, hA]; congr 2; simp [cross_apply]
  have ca : imq C * imq A = imq B := by
    rw [imq_mul _ _ (by rw [d]; simp), hρ, hB]; congr 2; simp [cross_apply]
  have aa : imq A * imq A = -1 := imq_sq _ (by rw [d]; simp)
  have bb : imq B * imq B = -1 := imq_sq _ (by rw [d]; simp)
  have cc : imq C * imq C = -1 := imq_sq _ (by rw [d]; simp)
  let i : ℍ[R] := ⟨0, 1, 0, 0⟩
  let j : ℍ[R] := ⟨0, 0, 1, 0⟩
  let k : ℍ[R] := ⟨0, 0, 0, 1⟩
  have ij : i * j = k := by ext <;> simp [i, j, k]
  have jk : j * k = i := by ext <;> simp [i, j, k]
  have ki : k * i = j := by ext <;> simp [i, j, k]
  have ii : i * i = -1 := by ext <;> simp [i]
  have jj : j * j = -1 := by ext <;> simp [j]
  have kk : k * k = -1 := by ext <;> simp [k]
  let F : ℍ[R] → ℍ[R] := fun q => q - (imq A * q * i + imq B * q * j + imq C * q * k)
  have hF : ∀ q x, F q * imq x = imq (ρ x) * F q := fun q x => by
    have e1 : imq A * F q = F q * i := average_mul ab aa ki ii q
    have e2 : imq B * F q = F q * j := by
      have := average_mul bc bb ij jj q
      have hF' : F q = q - (imq B * q * j + imq C * q * k + imq A * q * i) := by
        simp only [F]; abel
      rw [hF']; exact this
    have e3 : imq C * F q = F q * k := by
      have := average_mul ca cc jk kk q
      have hF' : F q = q - (imq C * q * k + imq A * q * i + imq B * q * j) := by
        simp only [F]; abel
      rw [hF']; exact this
    have x1 : imq x = x 0 • i + x 1 • j + x 2 • k := by ext <;> simp [imq, i, j, k]
    have x2 : imq (ρ x) = x 0 • imq A + x 1 • imq B + x 2 • imq C := by
      conv_lhs => rw [exp3 x, map_add, map_add, map_smul, map_smul, map_smul]
      ext <;> simp [imq, A, B, C]
    rw [x1, x2, mul_add, mul_add, add_mul, add_mul, mul_smul_comm, mul_smul_comm, mul_smul_comm,
      smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, e1, e2, e3]
  by_contra hne
  push_neg at hne
  have z : ∀ q, F q = 0 := fun q => by
    by_contra h
    obtain ⟨x, hx⟩ := hne _ h
    exact hx (hF q x)
  have t0 := congrArg QuaternionAlgebra.re (z 1)
  have t1 := congrArg QuaternionAlgebra.imI (z i)
  have t2 := congrArg QuaternionAlgebra.imJ (z j)
  have t3 := congrArg QuaternionAlgebra.imK (z k)
  simp [F, imq, i, j, k] at t0 t1 t2 t3
  linarith

end MathlibExt.CrossSquare
