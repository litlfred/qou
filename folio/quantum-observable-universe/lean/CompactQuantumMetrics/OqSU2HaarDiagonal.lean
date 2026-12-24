import CompactQuantumMetrics.OqSU2PBW
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity

/-!
# Haar values on `α^k δ^k`: the first-order recursion from modularity

For any linear functional `h` on `O_q(SU(2))` with `h(x y) = h(y σ(x))`
(`σ = modularAut`), and `e_k = h(α^k δ^k)`:

`(1 - q^(2k+4)) e_{k+1} = (1 - q^(2k+2)) e_k`.

Pure algebra: `α^(k+1) δ^(k+1) = α^k δ^k + q^(2k+1) β α^k δ^k γ`, and modularity applied to
`x = δ`, `y = α^(k+1) δ^k` gives `q² e_{k+1} = e_k + q⁻¹ h(β α^k δ^k γ)`.  Eliminating
`h(β α^k δ^k γ)` gives the recursion; with `S_k = 1 + q² + … + q^(2k)` and `1 - q² `
cancellable this is `S_{k+1} e_{k+1} = S_k e_k`, i.e. `e_k = 1 / S_k` (`= q^-k/[k+1]`) when
`e_0 = h(1) = 1`.  No measured value enters.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qi" => (((q⁻¹ : Rˣ) : R))

/-- `P_k = α^k δ^k`. -/
noncomputable def diagP (k : ℕ) : OqSU2 R q := α q ^ k * δ q ^ k

theorem diagP_succ (k : ℕ) :
    diagP q (k + 1) = diagP q k + ((q : R) ^ (2 * k + 1)) • (β q * diagP q k * γ q) := by
  have h1 : diagP q (k + 1) = α q ^ k * (α q * δ q) * δ q ^ k := by
    unfold diagP; rw [pow_succ, pow_succ']; simp only [mul_assoc]
  have hb : α q ^ k * β q = (q : R) ^ k • (β q * α q ^ k) :=
    skew_pow_left (rel_ab q) k
  have hg : γ q * δ q ^ k = (q : R) ^ k • (δ q ^ k * γ q) :=
    skew_pow_right (rel_gd q) k
  have h2 : α q ^ k * (β q * γ q) * δ q ^ k = ((q : R) ^ (2 * k)) • (β q * diagP q k * γ q) := by
    calc α q ^ k * (β q * γ q) * δ q ^ k = (α q ^ k * β q) * (γ q * δ q ^ k) := by
          simp only [mul_assoc]
      _ = ((q : R) ^ k • (β q * α q ^ k)) * ((q : R) ^ k • (δ q ^ k * γ q)) := by rw [hb, hg]
      _ = ((q : R) ^ (2 * k)) • (β q * diagP q k * γ q) := by
          rw [smul_mul_smul_comm, ← pow_add, ← two_mul]; unfold diagP; simp only [mul_assoc]
  rw [h1, det_left', mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, h2, smul_smul,
    ← pow_succ']
  rfl

theorem delta_alpha_diag (k : ℕ) :
    δ q * (α q ^ (k + 1) * δ q ^ k) = diagP q k + qi • (β q * diagP q k * γ q) := by
  have hda : δ q * α q = 1 + qi • (β q * γ q) := by
    rw [← rel_det_right q]; abel
  have hb : β q * α q ^ k = qi ^ k • (α q ^ k * β q) := by
    have := skew_pow_right (beta_alpha_skew (R := R) q) k
    simpa using this
  have hg : γ q * α q ^ k = qi ^ k • (α q ^ k * γ q) := by
    have := skew_pow_right (gamma_alpha_skew (R := R) q) k
    simpa using this
  have hbg : β q * γ q * α q ^ k = (qi ^ (2 * k)) • (α q ^ k * (β q * γ q)) := by
    calc β q * γ q * α q ^ k = β q * (γ q * α q ^ k) := by simp only [mul_assoc]
      _ = β q * (qi ^ k • (α q ^ k * γ q)) := by rw [hg]
      _ = qi ^ k • (β q * α q ^ k * γ q) := by rw [mul_smul_comm, mul_assoc]
      _ = qi ^ k • (qi ^ k • (α q ^ k * β q) * γ q) := by rw [hb]
      _ = (qi ^ (2 * k)) • (α q ^ k * (β q * γ q)) := by
          rw [smul_mul_assoc, smul_smul, ← pow_add, ← two_mul]; simp only [mul_assoc]
  have hg2 : α q ^ k * (β q * γ q) * δ q ^ k = ((q : R) ^ (2 * k)) • (β q * diagP q k * γ q) := by
    have hb' : α q ^ k * β q = (q : R) ^ k • (β q * α q ^ k) := skew_pow_left (rel_ab q) k
    have hg' : γ q * δ q ^ k = (q : R) ^ k • (δ q ^ k * γ q) := skew_pow_right (rel_gd q) k
    calc α q ^ k * (β q * γ q) * δ q ^ k = (α q ^ k * β q) * (γ q * δ q ^ k) := by
          simp only [mul_assoc]
      _ = ((q : R) ^ k • (β q * α q ^ k)) * ((q : R) ^ k • (δ q ^ k * γ q)) := by rw [hb', hg']
      _ = ((q : R) ^ (2 * k)) • (β q * diagP q k * γ q) := by
          rw [smul_mul_smul_comm, ← pow_add, ← two_mul]; unfold diagP; simp only [mul_assoc]
  have hqq : qi ^ (2 * k) * (qi * ((q : R) ^ (2 * k))) = qi := by
    have hq : qi * (q : R) = 1 := q.inv_mul
    calc qi ^ (2 * k) * (qi * ((q : R) ^ (2 * k))) = qi * (qi * (q : R)) ^ (2 * k) := by ring
      _ = qi := by rw [hq]; simp
  calc δ q * (α q ^ (k + 1) * δ q ^ k) = (δ q * α q) * α q ^ k * δ q ^ k := by
        rw [pow_succ']; simp only [mul_assoc]
    _ = diagP q k + qi • (β q * γ q * α q ^ k * δ q ^ k) := by
        rw [hda, add_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc]; unfold diagP; rfl
    _ = diagP q k + qi • ((qi ^ (2 * k)) • (α q ^ k * (β q * γ q)) * δ q ^ k) := by rw [hbg]
    _ = diagP q k + qi • (β q * diagP q k * γ q) := by
        have hc : qi * qi ^ (2 * k) * (q : R) ^ (2 * k) = qi := by
          exact (by ring : qi * qi ^ (2 * k) * (q : R) ^ (2 * k) = qi ^ (2 * k) * (qi * (q : R) ^ (2 * k))).trans hqq
        rw [smul_mul_assoc, hg2, smul_smul, smul_smul, hc]

/-- First-order recursion for `e_k = h(α^k δ^k)` from modularity. -/
theorem haar_diag_step (h : OqSU2 R q →ₗ[R] R)
    (hmod : ∀ x y, h (x * y) = h (y * modularAut q x)) (k : ℕ) :
    (1 - (q : R) ^ (2 * k + 4)) * h (diagP q (k + 1)) = (1 - (q : R) ^ (2 * k + 2)) * h (diagP q k) := by
  set G := h (β q * diagP q k * γ q) with hG
  have h1 : h (diagP q (k + 1)) = h (diagP q k) + (q : R) ^ (2 * k + 1) * G := by
    rw [diagP_succ, map_add, map_smul, smul_eq_mul]
  have h2 : (q : R) ^ 2 * h (diagP q (k + 1)) = h (diagP q k) + qi * G := by
    have := hmod (δ q) (α q ^ (k + 1) * δ q ^ k)
    rw [delta_alpha_diag, modularAut_delta, mul_smul_comm, map_add, map_smul, smul_eq_mul,
      map_smul, smul_eq_mul] at this
    have e : α q ^ (k + 1) * δ q ^ k * δ q = diagP q (k + 1) := by
      unfold diagP; rw [mul_assoc, ← pow_succ]
    rw [e] at this
    exact this.symm ▸ rfl
  have hq : (q : R) * qi = 1 := q.mul_inv
  linear_combination h1 - (q : R) ^ (2 * k + 2) * h2 - (q : R) ^ (2 * k + 1) * G * hq

theorem one_sub_sq_mul_qSqNum (k : ℕ) :
    (1 - (q : R) ^ 2) * qSqNum q k = 1 - (q : R) ^ (2 * k + 2) := by
  induction k with
  | zero => simp [qSqNum]
  | succ k ih =>
    rw [qSqNum_succ, mul_add, ih]; ring

/-- `S_k e_k` is constant in `k` (`S_k = 1 + q² + … + q^(2k)`), when `1 - q²` cancels. -/
theorem haar_diag_const (h : OqSU2 R q →ₗ[R] R)
    (hmod : ∀ x y, h (x * y) = h (y * modularAut q x))
    (hcancel : ∀ x : R, (1 - (q : R) ^ 2) * x = 0 → x = 0) (k : ℕ) :
    qSqNum q (k + 1) * h (diagP q (k + 1)) = qSqNum q k * h (diagP q k) := by
  have hs := haar_diag_step q h hmod k
  have a := one_sub_sq_mul_qSqNum q (k + 1)
  have b := one_sub_sq_mul_qSqNum q k
  have := hcancel (qSqNum q (k + 1) * h (diagP q (k + 1)) - qSqNum q k * h (diagP q k)) (by
    linear_combination (h (diagP q (k + 1))) * a - (h (diagP q k)) * b + hs)
  linear_combination this

/-- **Haar values on `α^k δ^k`**: `S_k · h(α^k δ^k) = h(1)`. -/
theorem haar_diag_closed (h : OqSU2 R q →ₗ[R] R)
    (hmod : ∀ x y, h (x * y) = h (y * modularAut q x))
    (hcancel : ∀ x : R, (1 - (q : R) ^ 2) * x = 0 → x = 0) (k : ℕ) :
    qSqNum q k * h (diagP q k) = h 1 := by
  induction k with
  | zero => simp [qSqNum, diagP]
  | succ k ih => rw [haar_diag_const q h hmod hcancel k, ih]

/-- The corpus Haar state `haarStateUnits`: `h(α^k δ^k) = S_k⁻¹`
(`= q^-k/[k+1]`), unconditionally on `1 - q²` being cancellable. -/
theorem haarStateUnits_diag (uSq : ℕ → Rˣ) (huSq : ∀ k, (uSq k : R) = qSqNum q k)
    (hcancel : ∀ x : R, (1 - (q : R) ^ 2) * x = 0 → x = 0) (k : ℕ) :
    haarStateUnits q uSq (diagP q k) = (((uSq k)⁻¹ : Rˣ) : R) := by
  have hm := haar_diag_closed q (haarStateUnits q uSq) (haarStateUnits_modular q uSq huSq) hcancel k
  rw [haarStateUnits_one q uSq (huSq 0)] at hm
  rw [← huSq k] at hm
  calc haarStateUnits q uSq (diagP q k) = ((uSq k)⁻¹ : Rˣ) * ((uSq k : Rˣ) : R) * _ := by
        rw [Units.inv_mul, one_mul]
    _ = _ := by rw [mul_assoc, hm, mul_one]


/-! ## Concrete instance: `R = ℚ`, `q = 2` -/

section Rat

/-- `q = 2` as a unit of `ℚ`. -/
def qTwo : ℚˣ := Units.mk0 2 (by norm_num)

theorem qSqNum_pos (k : ℕ) : 0 < qSqNum qTwo k := by
  unfold qSqNum
  exact Finset.sum_pos (fun j _ => by simp [qTwo]) ⟨0, by simp⟩

/-- Unit witnesses for `S_k` over `ℚ` at `q = 2`. -/
def uSqTwo (k : ℕ) : ℚˣ := Units.mk0 (qSqNum qTwo k) (qSqNum_pos k).ne'

theorem uSqTwo_val (k : ℕ) : ((uSqTwo k : ℚˣ) : ℚ) = qSqNum qTwo k := rfl

/-- **Instance.** On `O_2(SU(2))` over `ℚ` the Haar state satisfies
`h(α^k δ^k) = 1 / (1 + 4 + … + 4^k)`. -/
theorem haarStateUnits_diag_two (k : ℕ) :
    haarStateUnits qTwo uSqTwo (diagP qTwo k) = 1 / qSqNum qTwo k := by
  have hc : ∀ x : ℚ, (1 - ((qTwo : ℚˣ) : ℚ) ^ 2) * x = 0 → x = 0 := by
    intro x hx
    have : (1 - ((qTwo : ℚˣ) : ℚ) ^ 2) ≠ 0 := by simp [qTwo]; norm_num
    exact (mul_eq_zero.mp hx).resolve_left this
  rw [haarStateUnits_diag qTwo uSqTwo uSqTwo_val hc k]
  simp [uSqTwo]

example : haarStateUnits qTwo uSqTwo (diagP qTwo 1) = 1 / 5 := by
  rw [haarStateUnits_diag_two]; norm_num [qSqNum, Finset.sum_range_succ, qTwo]

end Rat

end QOU.AlgebraicSubstrate.OqSU2
#print axioms QOU.AlgebraicSubstrate.OqSU2.haarStateUnits_diag_two
