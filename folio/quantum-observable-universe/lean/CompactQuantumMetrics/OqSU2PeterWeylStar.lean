import CompactQuantumMetrics.OqSU2PeterWeyl
import CompactQuantumMetrics.OqSU2Star

/-!
# Quantum Peter–Weyl for the `∗`-structure of `O_q(SU(2))`

The involution is `x* = S(T x)`, where `S` is the antipode and `T` the transpose `β ↔ γ`
(`compactStar_eq`). The transpose exchanges the two indices, `T (F'^i F^j α^n) = F'^j F^i α^n`, so
`D_ij* = (m_j / m_i) S(D_ji)` with `m_i = norm q n i` (`compactStar_spinCoeff`). Twisted orthogonality
becomes

`h((D^n_lb)* D^m_ak) = 0` unless `m = n`, `a = l`, `k = b`, and then it is
`(m_b / m_l) q^{2(n−l)} / (1 + q² + ⋯ + q^{2n})` (`haarState_star_spinCoeff`).

The factor `m_b / m_l` comes from the choice of basis: the basis vectors of `V_n` used here are
orthogonal of squared length `m_i⁻¹`, up to a common factor. After division by the lengths, the weight is
`q^{n−2l} / [n+1]_q`, which depends on the row index `l` alone.

Over an ordered ring this makes `h(x* x) > 0` for every `x ≠ 0` (`haarState_star_mul_self_pos`), so
the Haar state is faithful on `O_q(SU(2))` and the matrix coefficients are an orthogonal basis.

The star here is linear over the base ring. For real `q`, the conjugate-linear star of
`O_q(SU(2)) ⊗ ℂ` agrees with it on the `D^n_ij`, whose coefficients are real.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] §4.2–4.3
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

section Star

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "A" => OqSU2 K q
local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-- `x* = S(T x)`. -/
theorem compactStar_eq (x : A) : compactStar q x = antipode q (transpose q x) := by
  induction x using induction q with
  | h_alg r =>
    rw [compactStar_algebraMap, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul,
      antipode_one]
  | h_gen i =>
    fin_cases i
    · show compactStar q (α q) = antipode q (transpose q (α q))
      simp
    · show compactStar q (β q) = antipode q (transpose q (β q))
      simp
    · show compactStar q (γ q) = antipode q (transpose q (γ q))
      simp
    · show compactStar q (δ q) = antipode q (transpose q (δ q))
      simp
  | h_add x y hx hy => simp only [map_add, hx, hy]
  | h_mul x y hx hy => rw [compactStar_mul, hx, hy, map_mul, antipode_mul]

/-- `T (F'^i F^j α^n) = F'^j F^i α^n`. -/
theorem transpose_raw (n i j : ℕ) : transpose q (raw q n i j) = raw q n j i := by
  induction j with
  | zero => rw [raw_zero_right, transpose_transpose]; rfl
  | succ j ih => rw [← fieldMinus_raw, ← fieldMinus'_transpose, ih, raw_succ_left]

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

/-- `D_ij* = (m_j / m_i) S(D_ji)`. -/
theorem compactStar_spinCoeff {n i j : ℕ} (hj : j ≤ n) :
    compactStar q (spinCoeff q n i j) =
      (norm q n j * Ring.inverse (norm q n i)) • antipode q (spinCoeff q n j i) := by
  rw [compactStar_eq, spinCoeff, map_smul, transpose_raw, map_smul, spinCoeff, map_smul, smul_smul,
    mul_right_comm, Ring.mul_inverse_cancel _ (isUnit_norm q hq hj), one_mul]

/-- **Twisted orthogonality for the `∗`-structure**: `h((D^n_lb)* D^m_ak)` is `0` unless `m = n`,
`a = l` and `k = b`, and then it is `(m_b / m_l) q^{2(n−l)} / (1 + q² + ⋯ + q^{2n})`. -/
theorem haarState_star_spinCoeff {m n : ℕ} (a k : Fin (m + 1)) (l b : Fin (n + 1)) :
    haarState q (compactStar q (spinCoeff q n l b) * spinCoeff q m a k) =
      if m = n ∧ (a : ℕ) = l ∧ (k : ℕ) = b then
        norm q n b * Ring.inverse (norm q n l) *
          ((q : K) ^ (2 * (n - (l : ℕ))) * Ring.inverse (qSqNum q n)) else 0 := by
  rw [compactStar_spinCoeff q hq (Nat.lt_succ_iff.1 b.2), smul_mul_assoc, map_smul, smul_eq_mul,
    haarState_antipode_spinCoeff q hq]
  split_ifs with h
  · rw [h.2.1]
  · rw [mul_zero]

/-- The squared length `h((D^n_ij)* D^n_ij)`. -/
noncomputable def sqLength (x : SpinIdx) : K :=
  norm q x.1 x.2.2 * Ring.inverse (norm q x.1 x.2.1) *
    ((q : K) ^ (2 * (x.1 - (x.2.1 : ℕ))) * Ring.inverse (qSqNum q x.1))

/-- The matrix coefficients are orthogonal for `(x, y) ↦ h(x* y)`. -/
theorem haarState_star_spinBasis (x y : SpinIdx) :
    haarState q (compactStar q (spinBasis q hq x) * spinBasis q hq y) =
      if x = y then sqLength q x else 0 := by
  obtain ⟨n, l, b⟩ := x
  obtain ⟨m, a, k⟩ := y
  rw [spinBasis_apply, spinBasis_apply, haarState_star_spinCoeff q hq]
  refine if_congr ⟨?_, ?_⟩ rfl rfl
  · rintro ⟨h1, h2, h3⟩
    simp only at h1
    subst h1
    obtain rfl : a = l := Fin.ext h2
    obtain rfl : k = b := Fin.ext h3
    rfl
  · rintro h
    cases h
    exact ⟨rfl, rfl, rfl⟩

/-- `h(x* y) = ∑ x_I y_I ℓ_I` in the Peter–Weyl basis. -/
theorem haarState_star_mul (x y : A) :
    haarState q (compactStar q x * y) =
      ((spinBasis q hq).repr y).sum fun I c => (spinBasis q hq).repr x I * c * sqLength q I := by
  set B := spinBasis q hq with hB
  have hy : ∀ I, haarState q (compactStar q x * B I) = B.repr x I * sqLength q I := by
    intro I
    conv_lhs => rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
    rw [map_sum, Finset.sum_mul, map_sum, Finset.sum_eq_single I]
    · rw [map_smul, smul_mul_assoc, map_smul, hB, haarState_star_spinBasis, if_pos rfl, smul_eq_mul]
    · intro J _ hJ
      rw [map_smul, smul_mul_assoc, map_smul, hB, haarState_star_spinBasis, if_neg hJ, smul_zero]
    · intro h
      rw [Finsupp.notMem_support_iff.1 h, zero_smul, map_zero, zero_mul, map_zero]
  conv_lhs => rw [← B.linearCombination_repr y, Finsupp.linearCombination_apply, Finsupp.sum]
  rw [Finset.mul_sum, map_sum, Finsupp.sum]
  refine Finset.sum_congr rfl fun I _ => ?_
  rw [mul_smul_comm, map_smul, hy, smul_eq_mul]
  ring

/-- The Haar form is symmetric: `h(x* y) = h(y* x)`. -/
theorem haarState_star_mul_comm (x y : A) :
    haarState q (compactStar q x * y) = haarState q (compactStar q y * x) := by
  let L : A →ₗ[K] A →ₗ[K] K := ((LinearMap.mul K A).compr₂ (haarState q)) ∘ₗ compactStar q
  have : L = L.flip := by
    refine (spinBasis q hq).ext fun I => (spinBasis q hq).ext fun J => ?_
    show haarState q (compactStar q (spinBasis q hq I) * spinBasis q hq J) =
      haarState q (compactStar q (spinBasis q hq J) * spinBasis q hq I)
    rw [haarState_star_spinBasis, haarState_star_spinBasis]
    by_cases h : I = J
    · subst h; rfl
    · rw [if_neg h, if_neg fun e => h e.symm]
  exact LinearMap.congr_fun (LinearMap.congr_fun this x) y

end Star

/-! ## Positivity -/

section Positive

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)

local notation "A" => OqSU2 K q

theorem inverse_pos_of_pos {a : K} (hu : IsUnit a) (ha : 0 < a) : 0 < Ring.inverse a :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos) ha.le

theorem sq_unit_pos (u : Kˣ) : 0 < (u : K) * u := mul_self_pos.2 u.ne_zero

theorem jk_pos {p : K} (hp : 0 < p) {k : ℕ} (hk : 0 < k) :
    0 < jk p k :=
  Finset.sum_pos (fun _ _ => pow_pos hp _) ⟨0, mem_range.2 hk⟩

theorem norm_pos {n i : ℕ} (hi : i ≤ n) : 0 < norm q n i := by
  refine Finset.prod_pos fun l hl => ?_
  have := mem_range.1 hl
  rw [step, ← mul_pow]
  exact mul_pos (pow_pos (sq_unit_pos q) _)
    (mul_pos (jk_pos (sq_unit_pos q⁻¹) (by omega)) (jk_pos (sq_unit_pos q⁻¹) (Nat.succ_pos l)))

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

theorem sqLength_pos (x : SpinIdx) : 0 < sqLength q x := by
  obtain ⟨n, i, j⟩ := x
  have hi := Nat.lt_succ_iff.1 i.2
  refine mul_pos (mul_pos (norm_pos q (Nat.lt_succ_iff.1 j.2))
    (inverse_pos_of_pos (isUnit_norm q hq hi) (norm_pos q hi))) (mul_pos ?_ ?_)
  · rw [pow_mul, sq]; exact pow_pos (sq_unit_pos q) _
  · refine inverse_pos_of_pos (qSqNum_isUnit_of_not_root q hq n) ?_
    refine Finset.sum_pos (fun k _ => ?_) ⟨0, mem_range.2 (Nat.succ_pos n)⟩
    rw [pow_mul, sq]; exact pow_pos (sq_unit_pos q) _

/-- **The Haar state is faithful** on `O_q(SU(2))`: `h(x* x) > 0` for `x ≠ 0`, over any ordered
commutative ring in which every `q^k − 1`, `k > 0`, is a unit. -/
theorem haarState_star_mul_self_pos {x : A} (hx : x ≠ 0) :
    0 < haarState q (compactStar q x * x) := by
  rw [haarState_star_mul q hq, Finsupp.sum]
  refine Finset.sum_pos (fun I hI => ?_) ?_
  · exact mul_pos (mul_self_pos.2 (Finsupp.mem_support_iff.1 hI)) (sqLength_pos q hq I)
  · rw [Finsupp.support_nonempty_iff]
    exact fun h => hx ((spinBasis q hq).repr.map_eq_zero_iff.1 h)

end Positive

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
