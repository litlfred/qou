import BraidKnotOctonion.QuantumSl2Irreps

/-!
# `U_q(sl₂)` Clebsch–Gordan for every `j`: `V_j ⊗ V₁ ≅ V_{j+1} ⊕ V_{j−1}`

Stage S4 of `computations/probes/mtower/mx0b/uqsl2_cg_preregistration.md`, symbolic in `j`.

Basis vectors are indexed by integers and vanish out of range (`ev N a`), so the generators act
by uniform formulas with no boundary cases (`irrepE_ev`, `irrepF_ev`, `irrepKp_ev`,
`irrepKm_ev`); `q`-integers are taken on `ℤ` (`qz`, equal to `qIntBal` on `ℕ`). Product vectors
`tv x y` turn `Δ` into the two factor actions (`kron_mulVec_tv`).

Results, for `j = n + 1 ≥ 1`, any field and `q ≠ 0`, `q − q⁻¹ ≠ 0`:

* columns `colL J m = x_m + q^{m−1−J} y_{m−1}` (highest weight `colL J 0 = x₀`) and
  `colR J m = [m+1] x_{m+1} − q^{m+1}[J−m] y_m` (highest weight `colR J 0`), with
  `x_a = v_a ⊗ u₀`, `y_a = v_a ⊗ u₁`, carry `V_{J+1}` and `V_{J−1}` (`col_E_L … col_Km_R`);
* `cgG_E`, `cgG_F`, `cgG_Kp`, `cgG_Km`: the CG matrix `cgG` intertwines `Δ(X)` on `V_j ⊗ V₁`
  with `X` on `V_{j+1} ⊕ V_{j−1}`;
* `cgG_mul_inv`, `cgG_inv_mul`: if `[j+1] ≠ 0`, the explicit `cgGinv` (denominator `[j+1]`, via
  `qz_split`: `[x+y] = q^y[x] + q^{−x}[y]`) is a two-sided inverse.

No `sorry`, no axiom.
-/

namespace QOU.Mass.QuantumSl2

open Matrix MathlibExt.Electrical.Ladder
open scoped Kronecker

variable {𝕜 : Type*} [Field 𝕜]

/-! ### Integer-indexed basis vectors and `q`-integers on `ℤ` -/

/-- `v_a` in `V_N`, zero when `a ∉ [0, N]`. -/
def ev (N : ℕ) (a : ℤ) : Fin (N + 1) → 𝕜 := fun r => if (r : ℤ) = a then 1 else 0

/-- `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` for `n ∈ ℤ`. -/
noncomputable def qz (q : 𝕜) (n : ℤ) : 𝕜 := (q ^ n - q ^ (-n)) / (q - q⁻¹)

theorem qz_natCast (q : 𝕜) (k : ℕ) : qz q k = qIntBal q k := by
  simp [qz, qIntBal, zpow_neg, inv_pow]

theorem qz_zero (q : 𝕜) : qz q 0 = 0 := by simp [qz]

theorem ev_out {N : ℕ} {a : ℤ} (h : a < 0 ∨ (N : ℤ) < a) : (ev N a : Fin (N + 1) → 𝕜) = 0 := by
  funext r; simp only [ev, Pi.zero_apply]
  rw [if_neg]; have := r.isLt; omega

/-- A sum over `Fin (N+1)` supported on one index value. -/
theorem sum_supp (N k : ℕ) (f : Fin (N + 1) → 𝕜) (hf : ∀ c : Fin (N + 1), (c : ℕ) ≠ k → f c = 0) :
    ∑ c, f c = if h : k < N + 1 then f ⟨k, h⟩ else 0 := by
  split_ifs with h
  · exact Finset.sum_eq_single ⟨k, h⟩ (fun c _ hc => hf c (fun e => hc (Fin.ext e)))
      (fun h' => absurd (Finset.mem_univ _) h')
  · exact Finset.sum_eq_zero (fun c _ => hf c (by have := c.isLt; omega))

/-! ### Product vectors -/

/-- `x ⊗ y`. -/
def tv {ι κ : Type*} (x : ι → 𝕜) (y : κ → 𝕜) : ι × κ → 𝕜 := fun p => x p.1 * y p.2

theorem kron_mulVec_tv {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι ι 𝕜)
    (B : Matrix κ κ 𝕜) (x : ι → 𝕜) (y : κ → 𝕜) :
    (A ⊗ₖ B) *ᵥ tv x y = tv (A *ᵥ x) (B *ᵥ y) := by
  funext p
  simp only [tv, mulVec, dotProduct, kroneckerMap_apply, Fintype.sum_prod_type, Finset.sum_mul,
    Finset.mul_sum]
  conv_rhs => rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => by ring))

theorem tv_add_left {ι κ : Type*} (x x' : ι → 𝕜) (y : κ → 𝕜) :
    tv (x + x') y = tv x y + tv x' y := by funext p; simp [tv, add_mul]

theorem tv_smul_left {ι κ : Type*} (c : 𝕜) (x : ι → 𝕜) (y : κ → 𝕜) :
    tv (c • x) y = c • tv x y := by funext p; simp [tv, mul_assoc]

theorem tv_smul_right {ι κ : Type*} (c : 𝕜) (x : ι → 𝕜) (y : κ → 𝕜) :
    tv x (c • y) = c • tv x y := by funext p; simp [tv, mul_left_comm]

theorem tv_zero_left {ι κ : Type*} (y : κ → 𝕜) : tv (0 : ι → 𝕜) y = 0 := by
  funext p; simp [tv]

theorem tv_zero_right {ι κ : Type*} (x : ι → 𝕜) : tv x (0 : κ → 𝕜) = 0 := by
  funext p; simp [tv]

theorem one_mulVec' {ι : Type*} [Fintype ι] [DecidableEq ι] (x : ι → 𝕜) :
    (1 : Matrix ι ι 𝕜) *ᵥ x = x := one_mulVec x

/-! ### The generators on `ev` -/

variable (q : 𝕜)

theorem irrepE_ev (N : ℕ) (a : ℤ) :
    irrepE q N *ᵥ ev N a = qz q (N + 1 - a) • ev N (a - 1) := by
  funext r
  simp only [mulVec, dotProduct, Pi.smul_apply, smul_eq_mul]
  rw [sum_supp N ((r : ℕ) + 1) _ (fun c hc => by simp [irrepE, hc])]
  split_ifs with h
  · simp only [irrepE, ev, if_true, mul_ite, mul_one, mul_zero]
    by_cases ha : ((r : ℕ) + 1 : ℤ) = a
    · rw [if_pos (by push_cast at ha ⊢; exact ha), if_pos (by omega)]
      rw [show (N : ℤ) + 1 - a = ((N - r : ℕ) : ℤ) by have := r.isLt; omega, qz_natCast]
    · rw [if_neg (by push_cast at ha ⊢; exact ha), if_neg (by omega)]
  · simp only [ev, mul_ite, mul_one, mul_zero]
    split_ifs with e
    · rw [show (N : ℤ) + 1 - a = 0 by have := r.isLt; omega, qz_zero]
    · rfl

theorem irrepF_ev (N : ℕ) (a : ℤ) :
    irrepF q N *ᵥ ev N a = qz q (a + 1) • ev N (a + 1) := by
  funext r
  simp only [mulVec, dotProduct, Pi.smul_apply, smul_eq_mul]
  rcases Nat.eq_zero_or_pos (r : ℕ) with h0 | hpos
  · rw [Finset.sum_eq_zero (fun c _ => by simp [irrepF, h0])]
    simp only [ev]
    split_ifs with e
    · rw [show a + 1 = 0 by omega, qz_zero, zero_mul]
    · simp
  · rw [sum_supp N ((r : ℕ) - 1) _ (fun c hc => by simp [irrepF]; intro h; omega)]
    rw [dif_pos (by omega)]
    have hr1 : (((r : ℕ) - 1 : ℕ) : ℤ) = ((r : ℕ) : ℤ) - 1 := by
      rw [Nat.cast_sub hpos]; simp
    simp only [irrepF, ev, mul_ite, mul_one, mul_zero, hr1]
    by_cases ha : ((r : ℕ) : ℤ) = a + 1
    · rw [if_pos (by omega), if_pos (by omega), if_pos ha,
        show a + 1 = (((r : ℕ) - 1 + 1 : ℕ) : ℤ) by omega, qz_natCast]
    · rw [if_neg (by omega), if_neg ha]

variable {q}

theorem zpow_split (hq : q ≠ 0) (N r : ℕ) (hr : r ≤ N) :
    q ^ ((N : ℤ) - 2 * r) = q ^ (N - r) * q⁻¹ ^ r := by
  rw [show (N : ℤ) - 2 * r = ((N - r : ℕ) : ℤ) + (-(r : ℤ)) by omega, zpow_add₀ hq, zpow_neg,
    zpow_natCast, zpow_natCast, inv_pow]

theorem irrepKp_ev (hq : q ≠ 0) (N : ℕ) (a : ℤ) :
    irrepKp q N *ᵥ ev N a = q ^ ((N : ℤ) - 2 * a) • ev N a := by
  funext r
  simp only [irrepKp, mulVec_diagonal, ev, Pi.smul_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  split_ifs with e
  · rw [← e, zpow_split hq N r (by have := r.isLt; omega)]
  · rfl

theorem irrepKm_ev (hq : q ≠ 0) (N : ℕ) (a : ℤ) :
    irrepKm q N *ᵥ ev N a = q ^ (2 * a - (N : ℤ)) • ev N a := by
  funext r
  simp only [irrepKm, mulVec_diagonal, ev, Pi.smul_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  split_ifs with e
  · rw [← e, show 2 * ((r : ℕ) : ℤ) - (N : ℤ) = -((N : ℤ) - 2 * r) by ring, zpow_neg,
      zpow_split hq N r (by have := r.isLt; omega), mul_inv, inv_pow, inv_pow, inv_inv]
  · rfl

/-! ### Scalar `q`-identities -/

/-- Normalise integer powers of `q` to `qᵐ`, `qᴶ`, `q`. -/
theorem zp (hq : q ≠ 0) (a b c : ℤ) (m J : ℤ) :
    q ^ (a * m + b * J + c) = (q ^ m) ^ a * (q ^ J) ^ b * q ^ c := by
  rw [zpow_add₀ hq, zpow_add₀ hq, ← zpow_mul, ← zpow_mul, mul_comm m a, mul_comm J b]

/-- Tactic-free normal form: push integer powers of `q` through sums and differences. -/
theorem id_EL1 (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (m J : ℤ) :
    q * qz q (J + 1 - m) + q ^ (m - 1 - J) = qz q (J + 2 - m) := by
  have hX : q ^ m ≠ 0 := zpow_ne_zero _ hq
  have hY : q ^ J ≠ 0 := zpow_ne_zero _ hq
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  unfold qz
  simp only [neg_sub, zpow_sub₀ hq, zpow_add₀ hq, zpow_one, zpow_ofNat]
  field_simp
  ring

/-! ### `V₁` and the tensor actions on `x_a = v_a ⊗ u₀`, `y_a = v_a ⊗ u₁` -/

theorem qz_one (hq1 : q - q⁻¹ ≠ 0) : qz q 1 = 1 := by
  unfold qz; rw [zpow_one, zpow_neg_one]; exact div_self hq1

theorem ev1_neg : (ev 1 (-1) : Fin 2 → 𝕜) = 0 := ev_out (Or.inl (by norm_num))
theorem ev1_two : (ev 1 2 : Fin 2 → 𝕜) = 0 := ev_out (Or.inr (by norm_num))

theorem u0E : irrepE q 1 *ᵥ ev 1 0 = 0 := by
  rw [irrepE_ev]; norm_num [ev1_neg]
theorem u1E (hq1 : q - q⁻¹ ≠ 0) : irrepE q 1 *ᵥ ev 1 1 = ev 1 0 := by
  rw [irrepE_ev]; norm_num [qz_one hq1]
theorem u0F (hq1 : q - q⁻¹ ≠ 0) : irrepF q 1 *ᵥ ev 1 0 = ev 1 1 := by
  rw [irrepF_ev]; norm_num [qz_one hq1]
theorem u1F : irrepF q 1 *ᵥ ev 1 1 = 0 := by
  rw [irrepF_ev]; norm_num [ev1_two]
theorem u0Kp (hq : q ≠ 0) : irrepKp q 1 *ᵥ ev 1 0 = q • ev 1 0 := by
  rw [irrepKp_ev hq]; norm_num
theorem u1Kp (hq : q ≠ 0) : irrepKp q 1 *ᵥ ev 1 1 = q⁻¹ • ev 1 1 := by
  rw [irrepKp_ev hq]; norm_num
theorem u0Km (hq : q ≠ 0) : irrepKm q 1 *ᵥ ev 1 0 = q⁻¹ • ev 1 0 := by
  rw [irrepKm_ev hq]; norm_num
theorem u1Km (hq : q ≠ 0) : irrepKm q 1 *ᵥ ev 1 1 = q • ev 1 1 := by
  rw [irrepKm_ev hq]; norm_num

variable (q)

/-- `x_a = v_a ⊗ u₀` and `y_a = v_a ⊗ u₁` in `V_J ⊗ V₁`. -/
def xv (J : ℕ) (a : ℤ) : Fin (J + 1) × Fin 2 → 𝕜 := tv (ev J a) (ev 1 0)
def yv (J : ℕ) (a : ℤ) : Fin (J + 1) × Fin 2 → 𝕜 := tv (ev J a) (ev 1 1)

variable {q}
variable (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0)

/-- `V_J ⊗ V₁`. -/
noncomputable abbrev TJ (J : ℕ) := Rep.tensor hq (irrep q hq hq1 J) (irrep q hq hq1 1)

theorem TE_x (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).E *ᵥ xv J a = (q * qz q (J + 1 - a)) • xv J (a - 1) := by
  show (irrepE q J ⊗ₖ irrepKp q 1 + 1 ⊗ₖ irrepE q 1) *ᵥ tv _ _ = _
  rw [add_mulVec, kron_mulVec_tv, kron_mulVec_tv, irrepE_ev, u0Kp hq, u0E, tv_zero_right,
    add_zero, tv_smul_left, tv_smul_right, smul_smul, xv, mul_comm]

theorem TE_y (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).E *ᵥ yv J a = (q⁻¹ * qz q (J + 1 - a)) • yv J (a - 1) + xv J a := by
  show (irrepE q J ⊗ₖ irrepKp q 1 + 1 ⊗ₖ irrepE q 1) *ᵥ tv _ _ = _
  rw [add_mulVec, kron_mulVec_tv, kron_mulVec_tv, irrepE_ev, u1Kp hq, u1E hq1, one_mulVec,
    tv_smul_left, tv_smul_right, smul_smul, yv, xv, mul_comm]

theorem TF_x (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).F *ᵥ xv J a = qz q (a + 1) • xv J (a + 1) + q ^ (2 * a - J) • yv J a := by
  show (irrepF q J ⊗ₖ 1 + irrepKm q J ⊗ₖ irrepF q 1) *ᵥ tv _ _ = _
  rw [add_mulVec, kron_mulVec_tv, kron_mulVec_tv, irrepF_ev, irrepKm_ev hq, u0F hq1, one_mulVec,
    tv_smul_left, tv_smul_left, xv, yv]

theorem TF_y (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).F *ᵥ yv J a = qz q (a + 1) • yv J (a + 1) := by
  show (irrepF q J ⊗ₖ 1 + irrepKm q J ⊗ₖ irrepF q 1) *ᵥ tv _ _ = _
  rw [add_mulVec, kron_mulVec_tv, kron_mulVec_tv, irrepF_ev, u1F, one_mulVec, tv_zero_right,
    add_zero, tv_smul_left, yv]

theorem TKp_x (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).Kp *ᵥ xv J a = (q ^ ((J : ℤ) - 2 * a) * q) • xv J a := by
  show (irrepKp q J ⊗ₖ irrepKp q 1) *ᵥ tv _ _ = _
  rw [kron_mulVec_tv, irrepKp_ev hq, u0Kp hq, tv_smul_left, tv_smul_right, smul_smul, xv]

theorem TKp_y (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).Kp *ᵥ yv J a = (q ^ ((J : ℤ) - 2 * a) * q⁻¹) • yv J a := by
  show (irrepKp q J ⊗ₖ irrepKp q 1) *ᵥ tv _ _ = _
  rw [kron_mulVec_tv, irrepKp_ev hq, u1Kp hq, tv_smul_left, tv_smul_right, smul_smul, yv]

theorem TKm_x (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).Km *ᵥ xv J a = (q ^ (2 * a - (J : ℤ)) * q⁻¹) • xv J a := by
  show (irrepKm q J ⊗ₖ irrepKm q 1) *ᵥ tv _ _ = _
  rw [kron_mulVec_tv, irrepKm_ev hq, u0Km hq, tv_smul_left, tv_smul_right, smul_smul, xv]

theorem TKm_y (J : ℕ) (a : ℤ) :
    (TJ hq hq1 J).Km *ᵥ yv J a = (q ^ (2 * a - (J : ℤ)) * q) • yv J a := by
  show (irrepKm q J ⊗ₖ irrepKm q 1) *ᵥ tv _ _ = _
  rw [kron_mulVec_tv, irrepKm_ev hq, u1Km hq, tv_smul_left, tv_smul_right, smul_smul, yv]

/-! ### More scalar identities -/

theorem zmul_q (hq : q ≠ 0) {e f : ℤ} (h : f = e + 1) : q ^ e * q = q ^ f := by
  rw [h, zpow_add_one₀ hq]

theorem zmul_qinv (hq : q ≠ 0) {e f : ℤ} (h : f = e - 1) : q ^ e * q⁻¹ = q ^ f := by
  rw [h, zpow_sub_one₀ hq]

theorem id_FL (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (m J : ℤ) :
    q ^ (2 * m - J) + q ^ (m - 1 - J) * qz q m = qz q (m + 1) * q ^ (m - J) := by
  have hX : q ^ m ≠ 0 := zpow_ne_zero _ hq
  have hY : q ^ J ≠ 0 := zpow_ne_zero _ hq
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  unfold qz
  simp only [two_mul, neg_sub, neg_add, zpow_neg, zpow_sub₀ hq, zpow_add₀ hq, zpow_one]
  field_simp
  ring

theorem id_ER (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (m : ℤ) :
    q * qz q (m + 1) - q ^ (m + 1) = qz q m := by
  have hX : q ^ m ≠ 0 := zpow_ne_zero _ hq
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  unfold qz
  simp only [neg_add, zpow_neg, zpow_add₀ hq, zpow_one]
  field_simp
  ring

theorem id_FR (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (m J : ℤ) :
    q ^ (2 * (m + 1) - J) - q ^ (m + 1) * qz q (J - m) = -(q ^ (m + 1 + 1) * qz q (J - (m + 1))) := by
  have hX : q ^ m ≠ 0 := zpow_ne_zero _ hq
  have hY : q ^ J ≠ 0 := zpow_ne_zero _ hq
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  unfold qz
  simp only [two_mul, neg_sub, neg_add, zpow_neg, zpow_sub₀ hq, zpow_add₀ hq, zpow_one]
  field_simp
  ring

/-! ### The CG columns -/

/-- Image of `v_m ∈ V_{J+1}`: `x_m + q^{m−1−J} y_{m−1}`. -/
noncomputable def colL (J : ℕ) (m : ℤ) : Fin (J + 1) × Fin 2 → 𝕜 :=
  xv J m + q ^ (m - 1 - J) • yv J (m - 1)

/-- Image of `v'_m ∈ V_{J−1}`: `[m+1] x_{m+1} − q^{m+1}[J−m] y_m`. -/
noncomputable def colR (J : ℕ) (m : ℤ) : Fin (J + 1) × Fin 2 → 𝕜 :=
  qz q (m + 1) • xv J (m + 1) - (q ^ (m + 1) * qz q (J - m)) • yv J m

theorem col_E_L (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).E *ᵥ colL (q := q) J m = qz q (J + 2 - m) • colL (q := q) J (m - 1) := by
  simp only [colL, mulVec_add, mulVec_smul, TE_x hq hq1, TE_y hq hq1]
  have h1 := id_EL1 hq hq1 m J
  have hz : q ^ (m - 1 - 1 - (J : ℤ)) = q ^ (m - 1 - J) * q⁻¹ := by
    rw [show m - 1 - 1 - (J : ℤ) = (m - 1 - J) + (-1) by ring, zpow_add₀ hq, zpow_neg_one]
  rw [show (J : ℤ) + 1 - (m - 1) = J + 2 - m by ring, hz]
  linear_combination (norm := module) h1 • xv J (m - 1)

theorem col_F_L (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).F *ᵥ colL (q := q) J m = qz q (m + 1) • colL (q := q) J (m + 1) := by
  simp only [colL, mulVec_add, mulVec_smul, TF_x hq hq1, TF_y hq hq1]
  rw [show m - 1 + 1 = m by ring, show m + 1 - 1 = m by ring]
  linear_combination (norm := module) id_FL hq hq1 m J • yv J m

theorem col_Kp_L (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).Kp *ᵥ colL (q := q) J m = q ^ ((J : ℤ) + 1 - 2 * m) • colL (q := q) J m := by
  simp only [colL, mulVec_add, mulVec_smul, TKp_x hq hq1, TKp_y hq hq1]
  have a := zmul_q hq (e := (J : ℤ) - 2 * m) (f := (J : ℤ) + 1 - 2 * m) (by ring)
  have b := zmul_qinv hq (e := (J : ℤ) - 2 * (m - 1)) (f := (J : ℤ) + 1 - 2 * m) (by ring)
  linear_combination (norm := module) a • xv J m + (q ^ (m - 1 - (J : ℤ)) * b) • yv J (m - 1)

theorem col_Km_L (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).Km *ᵥ colL (q := q) J m = q ^ (2 * m - J - 1) • colL (q := q) J m := by
  simp only [colL, mulVec_add, mulVec_smul, TKm_x hq hq1, TKm_y hq hq1]
  have a := zmul_qinv hq (e := 2 * m - (J : ℤ)) (f := 2 * m - J - 1) (by ring)
  have b := zmul_q hq (e := 2 * (m - 1) - (J : ℤ)) (f := 2 * m - J - 1) (by ring)
  linear_combination (norm := module) a • xv J m + (q ^ (m - 1 - (J : ℤ)) * b) • yv J (m - 1)

theorem col_E_R (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).E *ᵥ colR (q := q) J m = qz q (J - m) • colR (q := q) J (m - 1) := by
  simp only [colR, mulVec_sub, mulVec_smul, TE_x hq hq1, TE_y hq hq1]
  rw [show m + 1 - 1 = m by ring, show m - 1 + 1 = m by ring,
    show (J : ℤ) + 1 - (m + 1) = J - m by ring, show (J : ℤ) - (m - 1) = J + 1 - m by ring]
  have hz : q ^ (m + 1) * q⁻¹ = q ^ m := zmul_qinv hq (by ring)
  linear_combination (norm := module) (qz q (J - m) * id_ER hq hq1 m) • xv J m -
    (qz q (J - m) * qz q (J + 1 - m) * hz) • yv J (m - 1)

theorem col_F_R (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).F *ᵥ colR (q := q) J m = qz q (m + 1) • colR (q := q) J (m + 1) := by
  simp only [colR, mulVec_sub, mulVec_smul, TF_x hq hq1, TF_y hq hq1]
  linear_combination (norm := module) (qz q (m + 1) * id_FR hq hq1 m J) • yv J (m + 1)

theorem col_Kp_R (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).Kp *ᵥ colR (q := q) J m = q ^ ((J : ℤ) - 1 - 2 * m) • colR (q := q) J m := by
  simp only [colR, mulVec_sub, mulVec_smul, TKp_x hq hq1, TKp_y hq hq1]
  have a := zmul_q hq (e := (J : ℤ) - 2 * (m + 1)) (f := (J : ℤ) - 1 - 2 * m) (by ring)
  have b := zmul_qinv hq (e := (J : ℤ) - 2 * m) (f := (J : ℤ) - 1 - 2 * m) (by ring)
  linear_combination (norm := module) (qz q (m + 1) * a) • xv J (m + 1) -
    (q ^ (m + 1) * qz q (J - m) * b) • yv J m

theorem col_Km_R (J : ℕ) (m : ℤ) :
    (TJ hq hq1 J).Km *ᵥ colR (q := q) J m = q ^ (2 * m + 1 - J) • colR (q := q) J m := by
  simp only [colR, mulVec_sub, mulVec_smul, TKm_x hq hq1, TKm_y hq hq1]
  have a := zmul_qinv hq (e := 2 * (m + 1) - (J : ℤ)) (f := 2 * m + 1 - J) (by ring)
  have b := zmul_q hq (e := 2 * m - (J : ℤ)) (f := 2 * m + 1 - J) (by ring)
  linear_combination (norm := module) (qz q (m + 1) * a) • xv J (m + 1) -
    (q ^ (m + 1) * qz q (J - m) * b) • yv J m

/-! ### Out of range, the columns vanish -/

theorem colL_out (J : ℕ) {a : ℤ} (h : a < 0 ∨ (J : ℤ) + 1 < a) : colL (q := q) J a = 0 := by
  simp only [colL, xv, yv]
  rw [ev_out (by omega), ev_out (N := J) (a := a - 1) (by omega), tv_zero_left, tv_zero_left,
    smul_zero, add_zero]

theorem colR_out (J : ℕ) {a : ℤ} (h : a < 0 ∨ (J : ℤ) - 1 < a) : colR (q := q) J a = 0 := by
  simp only [colR, xv, yv]
  rcases h with h | h
  · rw [ev_out (N := J) (a := a) (by omega), tv_zero_left, smul_zero, sub_zero]
    rcases (show a = -1 ∨ a < -1 by omega) with e | e
    · subst e; simp [qz_zero]
    · rw [ev_out (by omega), tv_zero_left, smul_zero]
  · rw [ev_out (N := J) (a := a + 1) (by omega), tv_zero_left, smul_zero, zero_sub, neg_eq_zero]
    rcases (show a = J ∨ (J : ℤ) < a by omega) with e | e
    · subst e; simp [qz_zero]
    · rw [ev_out (by omega), tv_zero_left, smul_zero]

/-! ### The CG matrix for `j = n + 1` -/

/-- Sum against an integer-indexed basis vector. -/
theorem sum_ev (N : ℕ) (g : ℤ → 𝕜) (a : ℤ) :
    ∑ m : Fin (N + 1), g m * ev N a m = if 0 ≤ a ∧ a ≤ N then g a else 0 := by
  split_ifs with h
  · rw [sum_supp N a.toNat _ (fun c hc => by simp [ev]; omega), dif_pos (by omega)]
    simp [ev, Int.toNat_of_nonneg h.1]
  · exact Finset.sum_eq_zero (fun c _ => by simp [ev]; omega)

variable (q)

/-- The CG matrix `V_{n+2} ⊕ V_n → V_{n+1} ⊗ V₁`, columns `colL`, `colR`. -/
noncomputable def cgG (n : ℕ) : Matrix (Fin (n + 2) × Fin 2) (Fin (n + 3) ⊕ Fin (n + 1)) 𝕜 :=
  fun p c => Sum.elim (fun m : Fin (n + 3) => colL (q := q) (n + 1) m p)
    (fun m : Fin (n + 1) => colR (q := q) (n + 1) m p) c

variable {q}

theorem cgG_inl (n : ℕ) (a : ℤ) :
    cgG q n *ᵥ Sum.elim (ev (n + 2) a) (0 : Fin (n + 1) → 𝕜) = colL (q := q) (n + 1) a := by
  funext p
  simp only [mulVec, dotProduct, Fintype.sum_sum_type, cgG, Sum.elim_inl, Sum.elim_inr,
    Pi.zero_apply, mul_zero, Finset.sum_const_zero, add_zero]
  rw [sum_ev (n + 2) (fun m => colL (q := q) (n + 1) m p) a]
  split_ifs with h
  · rfl
  · rw [colL_out (n + 1) (by push_cast; omega)]; rfl

theorem cgG_inr (n : ℕ) (a : ℤ) :
    cgG q n *ᵥ Sum.elim (0 : Fin (n + 3) → 𝕜) (ev n a) = colR (q := q) (n + 1) a := by
  funext p
  simp only [mulVec, dotProduct, Fintype.sum_sum_type, cgG, Sum.elim_inl, Sum.elim_inr,
    Pi.zero_apply, mul_zero, Finset.sum_const_zero, zero_add]
  rw [sum_ev n (fun m => colR (q := q) (n + 1) m p) a]
  split_ifs with h
  · rfl
  · rw [colR_out (n + 1) (by push_cast; omega)]; rfl

theorem single_inl (n : ℕ) (m : Fin (n + 3)) :
    (Pi.single (Sum.inl m) (1 : 𝕜) : Fin (n + 3) ⊕ Fin (n + 1) → 𝕜) =
      Sum.elim (ev (n + 2) m) (0 : Fin (n + 1) → 𝕜) := by
  funext c; rcases c with c | c <;> simp [Pi.single_apply, ev, Fin.ext_iff, eq_comm]

theorem single_inr (n : ℕ) (m : Fin (n + 1)) :
    (Pi.single (Sum.inr m) (1 : 𝕜) : Fin (n + 3) ⊕ Fin (n + 1) → 𝕜) =
      Sum.elim (0 : Fin (n + 3) → 𝕜) (ev n m) := by
  funext c; rcases c with c | c <;> simp [Pi.single_apply, ev, Fin.ext_iff, eq_comm]

theorem fromBlocks_elim_l {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι ι 𝕜)
    (D : Matrix κ κ 𝕜) (v : ι → 𝕜) :
    fromBlocks A 0 0 D *ᵥ Sum.elim v (0 : κ → 𝕜) = Sum.elim (A *ᵥ v) (0 : κ → 𝕜) := by
  rw [fromBlocks_mulVec]; funext c; rcases c with c | c <;> simp

theorem fromBlocks_elim_r {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι ι 𝕜)
    (D : Matrix κ κ 𝕜) (v : κ → 𝕜) :
    fromBlocks A 0 0 D *ᵥ Sum.elim (0 : ι → 𝕜) v = Sum.elim (0 : ι → 𝕜) (D *ᵥ v) := by
  rw [fromBlocks_mulVec]; funext c; rcases c with c | c <;> simp

theorem elim_smul_l {ι κ : Type*} (c : 𝕜) (v : ι → 𝕜) :
    Sum.elim (c • v) (0 : κ → 𝕜) = c • Sum.elim v (0 : κ → 𝕜) := by
  funext x; rcases x with x | x <;> simp

theorem elim_smul_r {ι κ : Type*} (c : 𝕜) (v : κ → 𝕜) :
    Sum.elim (0 : ι → 𝕜) (c • v) = c • Sum.elim (0 : ι → 𝕜) v := by
  funext x; rcases x with x | x <;> simp

/-- `V_{n+2} ⊕ V_n`. -/
noncomputable abbrev SG (n : ℕ) := Rep.dsum (irrep q hq hq1 (n + 2)) (irrep q hq hq1 n)

/-- **S4, every `j ≥ 1`.** The CG matrix intertwines `Δ(E)`. -/
theorem cgG_E (n : ℕ) : (TJ hq hq1 (n + 1)).E * cgG q n = cgG q n * (SG hq hq1 n).E := by
  apply ext_of_mulVec_single
  intro c
  rw [← mulVec_mulVec, ← mulVec_mulVec]
  rcases c with m | m
  · rw [single_inl, cgG_inl, col_E_L hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepE q (n + 2)) 0 0 (irrepE q n) *ᵥ _)
    rw [fromBlocks_elim_l, irrepE_ev, elim_smul_l, mulVec_smul, cgG_inl]
    push_cast; ring_nf
  · rw [single_inr, cgG_inr, col_E_R hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepE q (n + 2)) 0 0 (irrepE q n) *ᵥ _)
    rw [fromBlocks_elim_r, irrepE_ev, elim_smul_r, mulVec_smul, cgG_inr]
    push_cast; ring_nf

/-- **S4, every `j ≥ 1`.** The CG matrix intertwines `Δ(F)`. -/
theorem cgG_F (n : ℕ) : (TJ hq hq1 (n + 1)).F * cgG q n = cgG q n * (SG hq hq1 n).F := by
  apply ext_of_mulVec_single
  intro c
  rw [← mulVec_mulVec, ← mulVec_mulVec]
  rcases c with m | m
  · rw [single_inl, cgG_inl, col_F_L hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepF q (n + 2)) 0 0 (irrepF q n) *ᵥ _)
    rw [fromBlocks_elim_l, irrepF_ev, elim_smul_l, mulVec_smul, cgG_inl]
  · rw [single_inr, cgG_inr, col_F_R hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepF q (n + 2)) 0 0 (irrepF q n) *ᵥ _)
    rw [fromBlocks_elim_r, irrepF_ev, elim_smul_r, mulVec_smul, cgG_inr]

/-- **S4, every `j ≥ 1`.** The CG matrix intertwines `Δ(Kp)`. -/
theorem cgG_Kp (n : ℕ) : (TJ hq hq1 (n + 1)).Kp * cgG q n = cgG q n * (SG hq hq1 n).Kp := by
  apply ext_of_mulVec_single
  intro c
  rw [← mulVec_mulVec, ← mulVec_mulVec]
  rcases c with m | m
  · rw [single_inl, cgG_inl, col_Kp_L hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepKp q (n + 2)) 0 0 (irrepKp q n) *ᵥ _)
    rw [fromBlocks_elim_l, irrepKp_ev hq, elim_smul_l, mulVec_smul, cgG_inl]
    push_cast; ring_nf
  · rw [single_inr, cgG_inr, col_Kp_R hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepKp q (n + 2)) 0 0 (irrepKp q n) *ᵥ _)
    rw [fromBlocks_elim_r, irrepKp_ev hq, elim_smul_r, mulVec_smul, cgG_inr]
    push_cast; ring_nf

/-- **S4, every `j ≥ 1`.** The CG matrix intertwines `Δ(Km)`. -/
theorem cgG_Km (n : ℕ) : (TJ hq hq1 (n + 1)).Km * cgG q n = cgG q n * (SG hq hq1 n).Km := by
  apply ext_of_mulVec_single
  intro c
  rw [← mulVec_mulVec, ← mulVec_mulVec]
  rcases c with m | m
  · rw [single_inl, cgG_inl, col_Km_L hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepKm q (n + 2)) 0 0 (irrepKm q n) *ᵥ _)
    rw [fromBlocks_elim_l, irrepKm_ev hq, elim_smul_l, mulVec_smul, cgG_inl]
    push_cast; ring_nf
  · rw [single_inr, cgG_inr, col_Km_R hq hq1]
    show _ = cgG q n *ᵥ (fromBlocks (irrepKm q (n + 2)) 0 0 (irrepKm q n) *ᵥ _)
    rw [fromBlocks_elim_r, irrepKm_ev hq, elim_smul_r, mulVec_smul, cgG_inr]
    push_cast; ring_nf

/-! ### Invertibility: the explicit inverse, denominator `[J+1]` -/

include hq hq1 in
/-- `[x+y] = q^y [x] + q^{-x} [y]`. -/
theorem qz_split (x y : ℤ) : q ^ y * qz q x + q ^ (-x) * qz q y = qz q (x + y) := by
  have hx : q ^ x ≠ 0 := zpow_ne_zero _ hq
  have hy : q ^ y ≠ 0 := zpow_ne_zero _ hq
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  unfold qz
  rw [show -(x + y) = -x + -y by ring]
  simp only [zpow_add₀ hq, zpow_neg]
  field_simp
  ring

include hq hq1 in
theorem x_from_cols (J : ℕ) (a : ℤ) (hD : qz q ((J : ℤ) + 1) ≠ 0) :
    (qz q ((J : ℤ) + 1))⁻¹ • ((q ^ a * qz q (J + 1 - a)) • colL (q := q) J a +
      q ^ (a - 1 - J) • colR (q := q) J (a - 1)) = xv J a := by
  have s := qz_split hq hq1 ((J : ℤ) + 1 - a) a
  rw [show -((J : ℤ) + 1 - a) = a - 1 - J by ring, show (J : ℤ) + 1 - a + a = J + 1 by ring] at s
  have hc : (qz q ((J : ℤ) + 1))⁻¹ * (q ^ a * qz q (J + 1 - a) + q ^ (a - 1 - J) * qz q a) = 1 := by
    rw [s]; exact inv_mul_cancel₀ hD
  simp only [colL, colR]
  rw [show a - 1 + 1 = a by ring, show (J : ℤ) - (a - 1) = J + 1 - a by ring]
  linear_combination (norm := module) hc • xv J a

include hq hq1 in
theorem y_from_cols (J : ℕ) (a : ℤ) (hD : qz q ((J : ℤ) + 1) ≠ 0) :
    (qz q ((J : ℤ) + 1))⁻¹ • (qz q (a + 1) • colL (q := q) J (a + 1) - colR (q := q) J a) =
      yv J a := by
  have s := qz_split hq hq1 ((J : ℤ) - a) (a + 1)
  rw [show -((J : ℤ) - a) = a + 1 - 1 - J by ring, show (J : ℤ) - a + (a + 1) = J + 1 by ring] at s
  have hc : (qz q ((J : ℤ) + 1))⁻¹ *
      (q ^ (a + 1) * qz q (J - a) + q ^ (a + 1 - 1 - J) * qz q (a + 1)) = 1 := by
    rw [s]; exact inv_mul_cancel₀ hD
  simp only [colL, colR]
  rw [show a + 1 - 1 = a by ring]
  rw [show a + 1 - 1 = a by ring] at hc
  linear_combination (norm := module) hc • yv J a

variable (q)

/-- Column of the inverse at `x_a`. -/
noncomputable def kx (n : ℕ) (a : ℤ) : Fin (n + 3) ⊕ Fin (n + 1) → 𝕜 :=
  (qz q (((n + 1 : ℕ) : ℤ) + 1))⁻¹ •
    ((q ^ a * qz q (((n + 1 : ℕ) : ℤ) + 1 - a)) • Sum.elim (ev (n + 2) a) (0 : Fin (n + 1) → 𝕜) +
      q ^ (a - 1 - ((n + 1 : ℕ) : ℤ)) • Sum.elim (0 : Fin (n + 3) → 𝕜) (ev n (a - 1)))

/-- Column of the inverse at `y_a`. -/
noncomputable def ky (n : ℕ) (a : ℤ) : Fin (n + 3) ⊕ Fin (n + 1) → 𝕜 :=
  (qz q (((n + 1 : ℕ) : ℤ) + 1))⁻¹ •
    (qz q (a + 1) • Sum.elim (ev (n + 2) (a + 1)) (0 : Fin (n + 1) → 𝕜) -
      Sum.elim (0 : Fin (n + 3) → 𝕜) (ev n a))

/-- The inverse CG matrix `V_{n+1} ⊗ V₁ → V_{n+2} ⊕ V_n`. -/
noncomputable def cgGinv (n : ℕ) : Matrix (Fin (n + 3) ⊕ Fin (n + 1)) (Fin (n + 2) × Fin 2) 𝕜 :=
  fun c p => if p.2 = 0 then kx q n p.1 c else ky q n p.1 c

variable {q}

theorem single_x (n : ℕ) (a : Fin (n + 2)) :
    (Pi.single (a, (0 : Fin 2)) (1 : 𝕜) : Fin (n + 2) × Fin 2 → 𝕜) = xv (n + 1) a := by
  funext p; rcases p with ⟨r, b⟩
  fin_cases b <;> simp [Pi.single_apply, xv, tv, ev, Prod.ext_iff, Fin.ext_iff, eq_comm]

theorem single_y (n : ℕ) (a : Fin (n + 2)) :
    (Pi.single (a, (1 : Fin 2)) (1 : 𝕜) : Fin (n + 2) × Fin 2 → 𝕜) = yv (n + 1) a := by
  funext p; rcases p with ⟨r, b⟩
  fin_cases b <;> simp [Pi.single_apply, yv, tv, ev, Prod.ext_iff, Fin.ext_iff, eq_comm]

include hq hq1 in
/-- **S4, invertibility.** `cgG · cgGinv = 1` whenever `[j+1] ≠ 0` (`j = n + 1`). -/
theorem cgG_mul_inv (n : ℕ) (hD : qz q (((n + 1 : ℕ) : ℤ) + 1) ≠ 0) :
    cgG q n * cgGinv q n = 1 := by
  apply ext_of_mulVec_single
  rintro ⟨a, b⟩
  rw [← mulVec_mulVec, one_mulVec, mulVec_single_one]
  fin_cases b
  · have e : (cgGinv q n).col (a, 0) = kx q n a := by funext c; simp [cgGinv, Matrix.col_apply]
    simp only [Fin.zero_eta] at e ⊢
    rw [e, kx, mulVec_smul, mulVec_add, mulVec_smul, mulVec_smul, cgG_inl, cgG_inr, single_x]
    exact x_from_cols hq hq1 (n + 1) a hD
  · have e : (cgGinv q n).col (a, 1) = ky q n a := by funext c; simp [cgGinv, Matrix.col_apply]
    simp only [Fin.mk_one] at e ⊢
    rw [e, ky, mulVec_smul, mulVec_sub, mulVec_smul, cgG_inl, cgG_inr, single_y]
    exact y_from_cols hq hq1 (n + 1) a hD

include hq hq1 in
/-- **S4, invertibility, other side**, by a dimension count `(n+3) + (n+1) = 2(n+2)`. -/
theorem cgG_inv_mul (n : ℕ) (hD : qz q (((n + 1 : ℕ) : ℤ) + 1) ≠ 0) :
    cgGinv q n * cgG q n = 1 := by
  have hc : Fintype.card (Fin (n + 3) ⊕ Fin (n + 1)) = Fintype.card (Fin (n + 2) × Fin 2) := by
    simp; ring
  let e := Fintype.equivOfCardEq hc.symm
  have h1 : (cgG q n).submatrix id e * (cgGinv q n).submatrix e id = 1 := by
    rw [submatrix_mul_equiv, cgG_mul_inv hq hq1 n hD]; rfl
  have h2 := mul_eq_one_comm.mp h1
  rw [← submatrix_mul _ _ _ _ _ Function.bijective_id] at h2
  have h3 := congrArg (fun M => M.submatrix e.symm e.symm) h2
  simpa [submatrix_submatrix, submatrix_one_equiv] using h3

end QOU.Mass.QuantumSl2
