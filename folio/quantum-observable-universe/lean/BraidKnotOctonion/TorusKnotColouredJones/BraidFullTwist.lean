import HeckeTemperleyLieb.BraidHeckeFactor
import HeckeTemperleyLieb.MarkovMoveInvariance

/-!
# The full twist is a power of the Coxeter braid

Let `s i = σ_i ∈ B_{n+1}`, the braid group on `n + 1` strands. The braid `cox n = σ_0 σ_1 ⋯ σ_{n-1}` is the rotation of the
strands by one place, and `jp n = X_1 X_2 ⋯ X_n`, `X_{k+1} = σ_k X_k σ_k`, `X_0 = 1`, lets each strand in turn go once round
the strands before it.

* **`cox_pow`**: `(σ_0 σ_1 ⋯ σ_{n-1})^{n+1} = X_1 X_2 ⋯ X_n`.
* `incl_cox`, `incl_jp`: the words on fewer strands.

*Proof.* `σ_{j+1} · cox (k+1) = cox (k+1) · σ_j` for `j < k`. So the last letters of the `n + 1` factors can be collected on the
right, where they form `σ_{n-1} ⋯ σ_0`, and induction on `n` applies. ∎

-- Ref: [kassel-turaev2008] Kassel, Turaev, "Braid Groups", §1.3.
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

/-- `σ_i`, and `1` when there is no such generator. -/
def sg (n i : ℕ) : BraidGroup n := if h : i < n then σ ⟨i, h⟩ else 1

variable {n : ℕ}

theorem sg_far {i j : ℕ} (h : i + 2 ≤ j) : sg n i * sg n j = sg n j * sg n i := by
  unfold sg
  split_ifs with h1 h2 h2
  · exact QOU.Mass.BraidHeckeFactor.σ_comm_rel ⟨i, h1⟩ ⟨j, h2⟩ h
  all_goals simp

theorem sg_braid {i : ℕ} (h : i + 1 < n) : sg n i * sg n (i + 1) * sg n i = sg n (i + 1) * sg n i * sg n (i + 1) := by
  unfold sg
  rw [dif_pos (show i < n by omega), dif_pos h]
  exact QOU.Mass.BraidHeckeFactor.σ_braid_rel ⟨i, by omega⟩ h

/-- `σ_0 σ_1 ⋯ σ_{k-1}`. -/
def cox (n : ℕ) : ℕ → BraidGroup n
  | 0 => 1
  | k + 1 => cox n k * sg n k

/-- `X_0 = 1`, `X_{k+1} = σ_k X_k σ_k`. -/
def jm (n : ℕ) : ℕ → BraidGroup n
  | 0 => 1
  | k + 1 => sg n k * jm n k * sg n k

/-- `X_0 X_1 ⋯ X_k`. -/
def jp (n : ℕ) : ℕ → BraidGroup n
  | 0 => 1
  | k + 1 => jp n k * jm n (k + 1)

/-- `σ_{k-1} ⋯ σ_0`. -/
def rcox (n : ℕ) : ℕ → BraidGroup n
  | 0 => 1
  | k + 1 => sg n k * rcox n k

/-- `σ_m σ_{m-1} ⋯ σ_{m+1-r}`. -/
def desc (n m : ℕ) : ℕ → BraidGroup n
  | 0 => 1
  | r + 1 => desc n m r * sg n (m - r)

theorem rcox_mul_cox (k : ℕ) : rcox n k * cox n k = jm n k := by
  induction k with
  | zero => exact one_mul 1
  | succ k ih => rw [rcox, cox, jm, ← ih]; simp only [mul_assoc]

theorem cox_far (r t : ℕ) (h : r < t) : cox n r * sg n t = sg n t * cox n r := by
  induction r with
  | zero => rw [cox, one_mul, mul_one]
  | succ k ih => rw [cox, mul_assoc, sg_far (by omega), ← mul_assoc, ih (by omega), mul_assoc]

/-- The Coxeter braid shifts the generators. -/
theorem sg_cox (k j : ℕ) (hk : k < n) (hj : j < k) : sg n (j + 1) * cox n (k + 1) = cox n (k + 1) * sg n j := by
  induction k with
  | zero => omega
  | succ m ih =>
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hj) with rfl | hlt
    · rw [cox, cox, ← mul_assoc, ← mul_assoc, ← cox_far j (j + 1) (by omega), mul_assoc, mul_assoc, ← mul_assoc (sg n (j + 1)),
        ← sg_braid hk]
      simp only [mul_assoc]
    · rw [cox, ← mul_assoc, ih (by omega) hlt, mul_assoc, sg_far (show j + 2 ≤ m + 1 by omega), mul_assoc]

theorem desc_cox (m : ℕ) (hm : m < n) (r : ℕ) (hr : r ≤ m) : desc n m r * cox n (m + 1) = cox n m * desc n m (r + 1) := by
  induction r with
  | zero => rw [desc, one_mul, desc, desc, one_mul]; rfl
  | succ t ih =>
    have h := sg_cox m (m - (t + 1)) hm (by omega)
    rw [show m - (t + 1) + 1 = m - t by omega] at h
    rw [desc, mul_assoc, h, ← mul_assoc, ih (by omega), mul_assoc]; rfl

theorem cox_pow_split (m : ℕ) (hm : m < n) (r : ℕ) (hr : r ≤ m + 1) : cox n (m + 1) ^ r = cox n m ^ r * desc n m r := by
  induction r with
  | zero => simp [desc]
  | succ t ih => rw [pow_succ, ih (by omega), mul_assoc, desc_cox m hm t (by omega), ← mul_assoc, ← pow_succ]

theorem desc_shift (m r : ℕ) : desc n (m + 1) (r + 1) = sg n (m + 1) * desc n m r := by
  induction r with
  | zero => simp [desc]
  | succ t ih =>
    rw [desc, ih, desc, mul_assoc, show m + 1 - (t + 1) = m - t by omega]

theorem desc_full (m : ℕ) : desc n m (m + 1) = rcox n (m + 1) := by
  induction m with
  | zero => simp [desc, rcox]
  | succ m ih => rw [desc_shift, ih]; rfl

/-- **The full twist** on the first `k + 1` strands. -/
theorem cox_pow (k : ℕ) (hk : k ≤ n) : cox n k ^ (k + 1) = jp n k := by
  induction k with
  | zero => simp [cox, jp]
  | succ m ih =>
    rw [pow_succ, cox_pow_split m hk (m + 1) le_rfl, desc_full, mul_assoc, rcox_mul_cox, ih (by omega)]; rfl

theorem incl_sg {i : ℕ} (h : i < n) : incl n (sg n i) = sg (n + 1) i := by
  rw [sg, dif_pos h, incl_σ, sg, dif_pos (by omega)]; rfl

theorem incl_jm (k : ℕ) (hk : k ≤ n) : incl n (jm n k) = jm (n + 1) k := by
  induction k with
  | zero => exact map_one _
  | succ k ih => rw [jm, map_mul, map_mul, incl_sg hk, ih (by omega)]; rfl

theorem incl_jp (k : ℕ) (hk : k ≤ n) : incl n (jp n k) = jp (n + 1) k := by
  induction k with
  | zero => exact map_one _
  | succ k ih => rw [jp, map_mul, incl_jm _ hk, ih (by omega)]; rfl

theorem writhe_cox (k : ℕ) (hk : k ≤ n) : writhe n (cox n k) = k := by
  induction k with
  | zero => simp [cox, writhe]
  | succ k ih => rw [cox, writhe_mul, ih (by omega), sg, dif_pos (show k < n from hk), writhe_σ]; push_cast; rfl

/-- **The torus braid** `(σ_0 σ_1 ⋯ σ_{n-1})^t` on `n + 1` strands. -/
def torusBraid (n t : ℕ) : BraidGroup n := cox n n ^ t

theorem writhe_torusBraid (n t : ℕ) : writhe n (torusBraid n t) = t * n := by
  induction t with
  | zero => simp [torusBraid, writhe]
  | succ t ih => rw [torusBraid, pow_succ, writhe_mul, writhe_cox n le_rfl, ← torusBraid, ih]; push_cast; ring

/-- `n + 1` torus braids make `t` full twists. -/
theorem torusBraid_pow (n t : ℕ) : torusBraid n t ^ (n + 1) = jp n n ^ t := by
  rw [torusBraid, ← pow_mul, mul_comm, pow_mul, cox_pow n le_rfl]

end QOU.Mass.QuantumSl2.Alg
