import HeckeTemperleyLieb.TLRectFibreBraided

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The extreme entry of the double crossing of two cables

Let `r` be the R-form of `O(SU_{s²}(2))` and `T = ((α, β), (γ, δ))`. The double crossing of two cables of `n` strands
sends the word `0ⁿ1ⁿ` to a combination of words; its coefficient at `1ⁿ0ⁿ` is
`r(αⁿ, δⁿ) · r(γⁿ, βⁿ) = ∏_{k=1}^{n} (1 - s^{-4k})` (`dblEntry`).

**Why.** `r(β, ·) = 0` and `r(·, γ) = 0`, so every other intermediate word gives `0`. For `r(γⁿ, βⁿ)`, the operator
`X₀₁ = G(β)` is a skew derivation with `X₀₁(γ) = (s - s⁻³) δ`; each application turns one `γ` into `δ`, and the `n` places
where this can happen give a geometric sum.

-- Ref: [habiro2000] §7; [kassel1995] ch. VIII.
-/

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open Coproduct QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 TensorProduct

universe u

variable {K : Type u} [CommRing K] (s : Kˣ)

theorem rForm_beta_left : rForm s (β (s ^ 2)) = 0 := by
  refine LinearMap.ext fun y => ?_
  induction y using induction_abgd with
  | ha => simpa using (rForm_generators s).2.2.2.2.2.2.2.1
  | hb => simpa using (rForm_generators s).2.2.2.2.2.2.2.2.1
  | hg => simpa using (rForm_generators s).2.2.2.2.2.2.2.2.2.1
  | hd => simpa using (rForm_generators s).2.2.2.2.2.2.2.2.2.2.1
  | hscal c => rw [Algebra.algebraMap_eq_smul_one, map_smul, rForm_one_right]; simp [diagCharAlgHom]
  | hadd y z hy hz => rw [map_add, hy, hz]; simp
  | hmul y z hy hz =>
    rw [rForm_mul_right]
    simp only [LinearMap.zero_apply] at hy hz
    simp [hy, hz]

theorem rForm_gamma_right : (rForm s).flip (γ (s ^ 2)) = 0 := by
  refine LinearMap.ext fun x => ?_
  rw [LinearMap.flip_apply, rForm_gamma, LinearMap.zero_apply]
  induction x using induction_abgd with
  | ha => simp [Lα]
  | hb => simp
  | hg => simp [Lγ]
  | hd => simp [Lδ]
  | hscal c => rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]; simp
  | hadd y z hy hz => rw [map_add]; exact (congrArg₂ (· + ·) hy hz).trans (add_zero (0 : K))
  | hmul y z hy hz =>
    rw [map_mul]
    change ∑ j, lamHom s y 1 j * lamHom s z j 0 = 0
    rw [Fin.sum_univ_two, hy, hz, zero_mul, mul_zero, add_zero]

theorem Xop_gamma : Xop s 0 0 (γ (s ^ 2)) = (s : K) • γ (s ^ 2) ∧
    Xop s 0 1 (γ (s ^ 2)) = ((s : K) - ((s⁻¹ : Kˣ) : K) ^ 3) • δ (s ^ 2) ∧
    Xop s 1 1 (γ (s ^ 2)) = ((s⁻¹ : Kˣ) : K) • γ (s ^ 2) ∧ Xop s 1 0 (γ (s ^ 2)) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [Xop, leftInvOp_apply', Lα, Lγ]

theorem Xop_delta : Xop s 0 1 (δ (s ^ 2)) = 0 ∧ Xop s 1 1 (δ (s ^ 2)) = (s : K) • δ (s ^ 2) := by
  refine ⟨?_, ?_⟩ <;> simp [Xop, leftInvOp_apply', Lδ]

theorem delta_mul_gamma : δ (s ^ 2) * γ (s ^ 2) = ((s⁻¹ : Kˣ) : K) ^ 2 • (γ (s ^ 2) * δ (R := K) (s ^ 2)) := by
  have h : γ (s ^ 2) * δ (R := K) (s ^ 2) = ((s ^ 2 : Kˣ) : K) • (δ (s ^ 2) * γ (s ^ 2)) := rel_gd _
  have e : ((s⁻¹ : Kˣ) : K) ^ 2 * ((s ^ 2 : Kˣ) : K) = 1 := by
    rw [Units.val_pow_eq_pow_val, ← mul_pow, Units.inv_mul, one_pow]
  rw [h, smul_smul, e, one_smul]

theorem delta_mul_gamma_pow (n : ℕ) : δ (s ^ 2) * γ (s ^ 2) ^ n =
    ((s⁻¹ : Kˣ) : K) ^ (2 * n) • (γ (s ^ 2) ^ n * δ (R := K) (s ^ 2)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ (γ (R := K) (s ^ 2)), ← mul_assoc, ih, smul_mul_assoc, mul_assoc, delta_mul_gamma, mul_smul_comm, smul_smul, mul_assoc]
    congr 1; ring

theorem Xop11_gamma_pow (n : ℕ) : Xop s 1 1 (γ (s ^ 2) ^ n) = ((s⁻¹ : Kˣ) : K) ^ n • γ (s ^ 2) ^ n := by
  induction n with
  | zero => simp [Xop, leftInvOp_apply', Algebra.TensorProduct.one_def]
  | succ n ih =>
    rw [pow_succ' (γ (R := K) (s ^ 2)), Xop_mul, Fin.sum_univ_two, (Xop_gamma s).2.2.2, (Xop_gamma s).2.2.1, ih, zero_mul, zero_add,
      smul_mul_smul_comm, ← pow_succ' (γ (R := K) (s ^ 2)), ← pow_succ']

theorem Xop11_delta_pow (n : ℕ) : Xop s 1 1 (δ (s ^ 2) ^ n) = (s : K) ^ n • δ (s ^ 2) ^ n ∧ Xop s 0 1 (δ (s ^ 2) ^ n) = 0 := by
  induction n with
  | zero => constructor <;> simp [Xop, leftInvOp_apply', Algebra.TensorProduct.one_def]
  | succ n ih =>
    constructor
    · rw [pow_succ (δ (R := K) (s ^ 2)), Xop_mul, Fin.sum_univ_two, (Xop_delta s).1, (Xop_delta s).2, ih.1, mul_zero, zero_add,
        smul_mul_smul_comm, ← pow_succ (δ (R := K) (s ^ 2)), ← pow_succ]
    · rw [pow_succ (δ (R := K) (s ^ 2)), Xop_mul, Fin.sum_univ_two, (Xop_delta s).1, ih.2, mul_zero, zero_mul, zero_add]

/-- The skew derivation `X₀₁` on `γⁿ`. -/
theorem Xop01_gamma_pow (n : ℕ) : Xop s 0 1 (γ (s ^ 2) ^ (n + 1)) =
    ((s : K) ^ (n + 1) * (1 - ((s⁻¹ : Kˣ) : K) ^ (4 * (n + 1)))) • (γ (s ^ 2) ^ n * δ (s ^ 2)) := by
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  induction n with
  | zero =>
    rw [zero_add, pow_one, (Xop_gamma s).2.1, pow_zero, one_mul]
    congr 1; linear_combination ((s⁻¹ : Kˣ) : K) ^ 3 * hs
  | succ n ih =>
    rw [pow_succ' (γ (R := K) (s ^ 2)), Xop_mul, Fin.sum_univ_two, (Xop_gamma s).1, (Xop_gamma s).2.1, ih, Xop11_gamma_pow,
      smul_mul_smul_comm, smul_mul_smul_comm, delta_mul_gamma_pow, smul_smul, ← mul_assoc (γ (R := K) (s ^ 2)), ← pow_succ' (γ (R := K) (s ^ 2)), ← add_smul]
    congr 1
    have h1 : (s : K) ^ (n + 1) * ((s⁻¹ : Kˣ) : K) ^ (n + 1) = 1 := by rw [← mul_pow, hs, one_pow]
    generalize ((s⁻¹ : Kˣ) : K) = t at *
    have e1 : (s : K) ^ (n + 1 + 1) = (s : K) ^ (n + 1) * s := pow_succ _ _
    have e2 : t ^ (4 * (n + 1)) = t ^ (n + 1) * t ^ (n + 1) * (t ^ (n + 1) * t ^ (n + 1)) := by rw [← pow_add, ← pow_add]; congr 1; ring
    have e3 : t ^ (4 * (n + 1 + 1)) = t ^ (n + 1) * t ^ (n + 1) * (t ^ (n + 1) * t ^ (n + 1)) * t ^ 4 := by
      rw [← pow_add, ← pow_add, ← pow_add]; congr 1; ring
    have e4 : t ^ (2 * (n + 1)) = t ^ (n + 1) * t ^ (n + 1) := by rw [← pow_add]; congr 1; ring
    rw [e1, e2, e3, e4]
    generalize (s : K) ^ (n + 1) = S at *
    generalize t ^ (n + 1) = T at *
    linear_combination (-(s : K) * T ^ 3 + t ^ 3 * T ^ 3) * h1 + S * T ^ 4 * t ^ 3 * hs

/-- `r(γⁿ δʲ, βⁿ)`. -/
theorem rForm_gamma_beta (n : ℕ) : ∀ j : ℕ, rForm s (γ (s ^ 2) ^ n * δ (s ^ 2) ^ j) (β (s ^ 2) ^ n) =
    (s : K) ^ (n * j + n * n) * ∏ k ∈ Finset.range n, (1 - ((s⁻¹ : Kˣ) : K) ^ (4 * (k + 1))) := by
  induction n with
  | zero => intro j; rw [pow_zero, pow_zero, rForm_one_right, one_mul, map_pow]; simp [diagCharAlgHom]
  | succ n ih =>
    intro j
    have h : rForm s (γ (s ^ 2) ^ (n + 1) * δ (s ^ 2) ^ j) (β (s ^ 2) ^ (n + 1)) =
        rForm s (Xop s 0 1 (γ (s ^ 2) ^ (n + 1) * δ (s ^ 2) ^ j)) (β (s ^ 2) ^ n) := by
      rw [rForm_apply, rForm_apply, pow_succ' (β (R := K) (s ^ 2)), G_mul_unop, G_beta]
    rw [h, Xop_mul, Fin.sum_univ_two, (Xop11_delta_pow s j).2, (Xop11_delta_pow s j).1, mul_zero, zero_add, Xop01_gamma_pow,
      smul_mul_smul_comm, mul_assoc ((γ (R := K) (s ^ 2)) ^ n), ← pow_succ' (δ (R := K) (s ^ 2)), map_smul, LinearMap.smul_apply, ih, Finset.prod_range_succ, smul_eq_mul]
    have e : (s : K) ^ ((n + 1) * j + (n + 1) * (n + 1)) = (s : K) ^ (n + 1) * (s : K) ^ j * (s : K) ^ (n * (j + 1) + n * n) := by
      rw [← pow_add, ← pow_add]; congr 1; ring
    rw [e]; ring

/-- `r(αⁿ, δᵐ) = s^{-nm}`. -/
theorem rForm_alpha_delta (n m : ℕ) : rForm s (α (s ^ 2) ^ n) (δ (s ^ 2) ^ m) = ((s⁻¹ : Kˣ) : K) ^ (n * m) := by
  have hX : ∀ n : ℕ, Xop s 1 1 (α (s ^ 2) ^ n) = ((s⁻¹ : Kˣ) : K) ^ n • α (s ^ 2) ^ n := by
    have h1 : Xop s 1 1 (α (R := K) (s ^ 2)) = ((s⁻¹ : Kˣ) : K) • α (s ^ 2) := by simp [Xop, leftInvOp_apply', Lα, Lγ]
    have h2 : Xop s 1 0 (α (R := K) (s ^ 2)) = 0 := by simp [Xop, leftInvOp_apply', Lα, Lγ]
    intro n
    induction n with
    | zero => simp [Xop, leftInvOp_apply', Algebra.TensorProduct.one_def]
    | succ n ih =>
      rw [pow_succ' (α (R := K) (s ^ 2)), Xop_mul, Fin.sum_univ_two, h1, h2, ih, zero_mul, zero_add, smul_mul_smul_comm, ← pow_succ' (α (R := K) (s ^ 2)),
        ← pow_succ']
  induction m with
  | zero => rw [pow_zero, rForm_one_right, map_pow]; simp [diagCharAlgHom]
  | succ m ih =>
    have h : rForm s (α (s ^ 2) ^ n) (δ (s ^ 2) ^ (m + 1)) = rForm s (Xop s 1 1 (α (s ^ 2) ^ n)) (δ (s ^ 2) ^ m) := by
      rw [rForm_apply, rForm_apply, pow_succ' (δ (R := K) (s ^ 2)), G_mul_unop, G_delta]
    rw [h, hX, map_smul, LinearMap.smul_apply, ih, smul_eq_mul, ← pow_add]; congr 1; ring

/-! ## Words -/

local notation "T" => tpow (oqMatrix (s ^ 2))

/-- The constant word. -/
def cw (n : ℕ) (a : Fin 2) : Fin n → Fin 2 := fun _ => a

theorem cw_succ (n : ℕ) (a : Fin 2) : cw (n + 1) a = sn (cw n a) a := by
  funext i; refine Fin.lastCases ?_ (fun j => ?_) i <;> simp [cw, sn]

theorem tpow_cw (n : ℕ) (a b : Fin 2) : T n (cw n a) (cw n b) = oqMatrix (R := K) (s ^ 2) a b ^ n := by
  induction n with
  | zero => rw [pow_zero]; exact tpow_zero_word s _ _
  | succ n ih => rw [cw_succ, cw_succ, tpow_sn, ih, pow_succ (oqMatrix (R := K) (s ^ 2) a b)]

theorem rForm_left_zero (n : ℕ) : ∀ v : Fin n → Fin 2, v ≠ cw n 0 → rForm s (T n (cw n 0) v) = 0 := by
  induction n with
  | zero => intro v hv; exact absurd (Subsingleton.elim _ _) hv
  | succ n ih =>
    intro v hv
    obtain ⟨u, a, rfl⟩ := exists_sn v
    refine LinearMap.ext fun y => ?_
    rw [cw_succ, tpow_sn, rForm_mul_left]
    by_cases hu : u = cw n 0
    · have ha : a = 1 := by
        by_contra h
        have h0 : a = 0 := by omega
        exact hv (by rw [cw_succ, hu, h0])
      have : rForm s (oqMatrix (s ^ 2) 0 a) = 0 := by rw [ha]; exact rForm_beta_left s
      rw [this, TensorProduct.map_zero_right]; simp
    · rw [ih u hu, TensorProduct.map_zero_left]; simp

theorem rForm_right_zero (n : ℕ) : ∀ v : Fin n → Fin 2, v ≠ cw n 1 → (rForm s).flip (T n (cw n 1) v) = 0 := by
  induction n with
  | zero => intro v hv; exact absurd (Subsingleton.elim _ _) hv
  | succ n ih =>
    intro v hv
    obtain ⟨u, a, rfl⟩ := exists_sn v
    refine LinearMap.ext fun y => ?_
    rw [cw_succ, tpow_sn, LinearMap.flip_apply, rForm_mul_right]
    by_cases hu : u = cw n 1
    · have ha : a = 0 := by
        by_contra h
        have h0 : a = 1 := by omega
        exact hv (by rw [cw_succ, hu, h0])
      have : (rForm s).flip (oqMatrix (s ^ 2) 1 a) = 0 := by rw [ha]; exact rForm_gamma_right s
      rw [this, TensorProduct.map_zero_left]; simp
    · rw [ih u hu, TensorProduct.map_zero_right]; simp

/-- **The entry of the double crossing** at `0ⁿ1ⁿ ↦ 1ⁿ0ⁿ`. -/
theorem brLin_sq_entry (n : ℕ) : coeff (brLin s n n ∘ₗ brLin s n n) (Fin.append (cw n 1) (cw n 0))
      (Fin.append (cw n 0) (cw n 1)) = ∏ k ∈ Finset.range n, (1 - ((s⁻¹ : Kˣ) : K) ^ (4 * (k + 1))) := by
  rw [coeff_comp, sum_words, Finset.sum_eq_single (cw n 0), Finset.sum_eq_single (cw n 1)]
  · simp only [coeff_brLin, wl_append, wr_append, tpow_cw]
    have h1 := rForm_alpha_delta s n n
    have h2 := rForm_gamma_beta s n 0
    rw [pow_zero, mul_one, Nat.mul_zero, Nat.zero_add] at h2
    have h3 : ((s⁻¹ : Kˣ) : K) ^ (n * n) * (s : K) ^ (n * n) = 1 := by rw [← mul_pow, Units.inv_mul, one_pow]
    show rForm s (α (s ^ 2) ^ n) (δ (s ^ 2) ^ n) * rForm s (γ (s ^ 2) ^ n) (β (s ^ 2) ^ n) = _
    rw [h1, h2, ← mul_assoc, h3, one_mul]
  · intro v _ hv
    simp only [coeff_brLin, wl_append, wr_append]
    have := LinearMap.congr_fun (rForm_right_zero s n v hv) (T n (cw n 0) (cw n 0))
    rw [LinearMap.flip_apply] at this
    rw [this]; simp
  · simp
  · intro v _ hv
    refine Finset.sum_eq_zero fun u _ => ?_
    simp only [coeff_brLin, wl_append, wr_append]
    rw [rForm_left_zero s n v hv]; simp
  · simp

end QOU.HeckeTemperleyLieb.TLRectFibre
