import CompactQuantumMetrics.OqSU2HaarBiinvariant
import BraidKnotOctonion.QuantumSl2YangBaxterRing

/-!
# The spin corepresentations of `O_q(SU(2))`

For every `n` this file builds the `(n+1)`-dimensional corepresentation `V_n` of `O_q(SU(2))`
(spin `n/2`) as an explicit matrix of elements `spinCoeff q n i j`, `0 ≤ i, j ≤ n`, and proves
`Δ D_ij = ∑_k D_ik ⊗ D_kj` and `ε D_ij = δ_ij` (`spinCorep_isCorep`).

The construction starts from `α^n`, the matrix coefficient of the highest weight vector. Let
`E = X₊` and `F = X₋` be the left-invariant fields of `OqSU2OffDiagonal`, and let `F'` be the
field `F` acting from the other side, `F' x = (φ_E ⊗ id) Δ x`. Then

`D_ij = m_i⁻¹ F'^i F^j α^n`, where `E^i F^i α^n = m_i α^n`.

`F` moves along a row of the matrix and `F'` along a column. The scalar
`m_i = ∏_{l<i} q^{2l} [n−l] [l+1]` (with `[k] = 1 + q⁻² + ⋯ + q^{−2(k−1)}`) is a unit when
`[1], …, [n]` are.

The formula for `Δ D_ij` follows from one case, `Δ α^n = ∑_k m_k⁻¹ F^k α^n ⊗ F'^k α^n`, because
`F'` acts on the left tensor factor of `Δ` and `F` on the right one. That case is the quantum
binomial theorem for `(α ⊗ α + β ⊗ γ)^n`. The formula for `ε D_ij` holds because `ε F' = ε E`.

Base ring: any commutative ring `R`, with `q` a unit. No division.

-- Ref: [klimyk-schmudgen1997] §4.2 (the matrix coefficients of the corepresentations of SU_q(2))
-- Ref: [woronowicz1987-twisted-su2]
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open TensorProduct Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.Mass.QuantumSl2.Alg

/-! ## The quantum binomial coefficient -/

section Gauss

variable {R : Type*} [CommRing R] (p : R)

/-- `[n][n−1]⋯[n−k+1]`. -/
def descFact (n k : ℕ) : R := ∏ l ∈ range k, jk p (n - l)

/-- `[1][2]⋯[k]`. -/
def ascFact (k : ℕ) : R := ∏ l ∈ range k, jk p (l + 1)

theorem descFact_succ_succ (n k : ℕ) :
    descFact p (n + 1) (k + 1) = jk p (n + 1) * descFact p n k := by
  rw [descFact, prod_range_succ', descFact, mul_comm]
  simp

/-- `[n choose k] [k]! = [n]⋯[n−k+1]`. -/
theorem gauss_mul_ascFact {n k : ℕ} (hk : k ≤ n) :
    gauss p n (n - k) * ascFact p k = descFact p n k := by
  induction n generalizing k with
  | zero =>
    obtain rfl : k = 0 := by omega
    simp [gauss, ascFact, descFact]
  | succ n ih =>
    rcases k with _ | k
    · simp [gauss_self, ascFact, descFact]
    · rw [descFact_succ_succ, ← ih (by omega : k ≤ n)]
      rcases Nat.lt_or_ge k n with h | h
      · obtain ⟨m, rfl⟩ : ∃ m, n = k + 1 + m := ⟨n - (k + 1), by omega⟩
        have h1 := ih (by omega : k + 1 ≤ k + 1 + m)
        have h0 := ih (by omega : k ≤ k + 1 + m)
        have hd : descFact p (k + 1 + m) (k + 1) = descFact p (k + 1 + m) k * jk p (m + 1) := by
          rw [descFact, prod_range_succ, descFact]; congr 2; omega
        rw [show k + 1 + m + 1 - (k + 1) = m + 1 by omega]
        rw [show k + 1 + m - (k + 1) = m by omega] at h1
        rw [show k + 1 + m - k = m + 1 by omega] at h0 ⊢
        have ha : ascFact p (k + 1) = ascFact p k * jk p (k + 1) := by
          rw [ascFact, prod_range_succ, ascFact]
        have hj : jk p (k + 1 + m + 1) = jk p (m + 1) + p ^ (m + 1) * jk p (k + 1) := by
          rw [← jk_add]; congr 1; omega
        show (gauss p (k + 1 + m) m + p ^ (m + 1) * gauss p (k + 1 + m) (m + 1)) * _ = _
        rw [add_mul, h1, hd, ← h0, ha, hj]
        ring
      · obtain rfl : k = n := by omega
        simp only [Nat.sub_self, gauss_zero_right, one_mul]
        rw [ascFact, prod_range_succ, ascFact, mul_comm]

end Gauss

section Spin

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "A" => OqSU2 R q
local notation "qi" => (((q⁻¹ : Rˣ) : R))
local notation "P" => (qi * qi)

/-! ## The two fields and the coproduct -/

/-- The field `F` acting from the other side: `F' x = (φ_E ⊗ id) Δ x`. -/
noncomputable def fieldMinus' : A →ₗ[R] A := leftConv q (triFun q 0 1 0)

theorem triFun_transpose (sp sm : R) :
    triFun q 0 sp sm ∘ₗ (transpose q).toLinearMap = triFun q 0 sm sp := by
  have hχ : (diagCharAlgHom q q⁻¹).comp (transpose q) = diagCharAlgHom q q⁻¹ := by
    apply algHom_ext <;> simp [diagCharAlgHom]
  have hε : (counit q).comp (transpose q) = counit q := by
    apply algHom_ext <;> simp [counit, diagCharAlgHom]
  have h := twistedDeriv_eq_triFun q (triFun q 0 sp sm ∘ₗ (transpose q).toLinearMap)
    (fun x y => by
      have h1 := AlgHom.congr_fun hχ y
      have h2 := AlgHom.congr_fun hε x
      simp only [AlgHom.comp_apply] at h1 h2
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul, triFun_twisted, h1, h2])
  rw [h]
  simp

/-- `F' = T F T`, with `T` the transpose. -/
theorem fieldMinus'_transpose (x : A) :
    fieldMinus' q (transpose q x) = transpose q (fieldMinus q x) := by
  rw [fieldMinus', QOU.FluidDynamics.HaarCoproductInvariance.leftConv_transpose, triFun_transpose]
  rfl

/-- `F` and `F'` commute, as do `E` and `F'`. -/
theorem fieldMinus'_field (sp sm : R) (x : A) :
    fieldMinus' q (field q 0 sp sm x) = field q 0 sp sm (fieldMinus' q x) :=
  leftConv_leftInvOp q _ _ x

/-- `Δ (id ⊗ φ)Δ = (id ⊗ (id ⊗ φ)Δ) Δ`. -/
theorem coprod_leftInvOp (φ : A →ₗ[R] R) (x : A) :
    coprod q (leftInvOp q φ x) = (leftInvOp q φ).lTensor A (coprod q x) := by
  have h := coprod_coassoc_apply q x
  have e1 : ∀ t : A ⊗[R] A, coprod q (conv q φ t) =
      (conv q φ).lTensor A (TensorProduct.assoc R A A A ((coprod q).toLinearMap.rTensor A t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul y z =>
      rw [conv_tmul, map_smul, LinearMap.rTensor_tmul, AlgHom.toLinearMap_apply]
      induction coprod q y using TensorProduct.induction_on with
      | zero => simp
      | add s₁ s₂ h₁ h₂ => simp only [add_tmul, map_add, smul_add, h₁, h₂]
      | tmul u v => simp
  rw [leftInvOp_apply', e1, h, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp]
  rfl

/-- `Δ (f ⊗ id)Δ = ((f ⊗ id)Δ ⊗ id) Δ`. -/
theorem coprod_leftConv (f : A →ₗ[R] R) (x : A) :
    coprod q (leftConv q f x) = (leftConv q f).rTensor A (coprod q x) := by
  have h := coprod_coassoc_apply q x
  have e1 : ∀ t : A ⊗[R] A, coprod q (convL q f t) =
      (convL q f).rTensor A ((TensorProduct.assoc R A A A).symm
        ((coprod q).toLinearMap.lTensor A t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul y z =>
      rw [convL_tmul, map_smul, LinearMap.lTensor_tmul, AlgHom.toLinearMap_apply]
      induction coprod q z using TensorProduct.induction_on with
      | zero => simp
      | add s₁ s₂ h₁ h₂ => simp only [tmul_add, map_add, smul_add, h₁, h₂]
      | tmul u v => simp [smul_tmul']
  rw [leftConv_apply, e1, ← h, LinearEquiv.symm_apply_apply, ← LinearMap.comp_apply,
    ← LinearMap.rTensor_comp]
  rfl

/-! ## The chain through `α^n` -/

/-- `F (α^m β^k) = q^k [m] α^{m−1} β^{k+1}`. -/
theorem fieldMinus_alpha_beta (m k : ℕ) :
    fieldMinus q (α q ^ m * β q ^ k) =
      ((q : R) ^ k * jk P m) • (α q ^ (m - 1) * β q ^ (k + 1)) := by
  have ha : ∀ m, fieldMinus q (α (R := R) q ^ m) = jk P m • (α q ^ (m - 1) * β q) := by
    intro m
    induction m with
    | zero => simp [field_one q 0 0 1]
    | succ m ih =>
      rw [pow_succ, field_leibniz, ih, (fieldMinus_generators q).1,
        (field_twist_generators q).1, mul_smul_comm, smul_mul_assoc, mul_assoc, beta_alpha_skew,
        mul_smul_comm, smul_smul, smul_smul, ← mul_assoc, jk_succ', add_smul, one_smul, add_comm]
      rcases m with _ | m
      · simp
      · rw [Nat.add_sub_cancel, ← pow_succ, Nat.add_sub_cancel]
        congr 2; ring
  rw [field_leibniz, ha, QOU.FluidDynamics.HaarCoproductInvariance.fieldMinus_beta_pow, mul_zero,
    add_zero, map_pow, (field_twist_generators q).2.1, smul_pow, smul_mul_smul_comm, mul_assoc,
    ← pow_succ', mul_comm]

/-- `E (α^m β^{k+1}) = q^k [k+1] α^{m+1} β^k`. -/
theorem fieldPlus_alpha_beta (m k : ℕ) :
    fieldPlus q (α q ^ m * β q ^ (k + 1)) =
      ((q : R) ^ k * jk P (k + 1)) • (α q ^ (m + 1) * β q ^ k) := by
  rw [field_leibniz, QOU.FluidDynamics.HaarCoproductInvariance.fieldPlus_alpha_pow, zero_mul,
    zero_add, QOU.FluidDynamics.HaarCoproductInvariance.fieldPlus_beta_pow_succ, mul_smul_comm,
    ← mul_assoc, ← pow_succ]

/-- `F^j α^n`. -/
noncomputable def chain (n j : ℕ) : A := (⇑(fieldMinus q))^[j] (α q ^ n)

theorem chain_succ (n j : ℕ) : chain q n (j + 1) = fieldMinus q (chain q n j) :=
  Function.iterate_succ_apply' _ _ _

/-- `F^k α^n = q^{0+1+⋯+(k−1)} [n]⋯[n−k+1] α^{n−k} β^k`. -/
theorem chain_eq (n k : ℕ) :
    chain q n k = ((∏ l ∈ range k, (q : R) ^ l) * descFact P n k) • (α q ^ (n - k) * β q ^ k) := by
  induction k with
  | zero => simp [chain, descFact]
  | succ k ih =>
    rw [chain_succ, ih, map_smul, fieldMinus_alpha_beta, smul_smul, prod_range_succ, descFact,
      descFact, prod_range_succ, Nat.sub_sub]
    congr 1; ring

theorem chain_eq_zero {n k : ℕ} (h : n < k) : chain q n k = 0 := by
  have h0 : descFact P n k = 0 := prod_eq_zero (mem_range.2 h) (by simp)
  rw [chain_eq, h0, mul_zero, zero_smul]

/-- `μ_j = q^{2j} [n−j] [j+1]`, with `E F^{j+1} α^n = μ_j F^j α^n`. -/
def step (n j : ℕ) : R := (q : R) ^ j * (q : R) ^ j * (jk P (n - j) * jk P (j + 1))

/-- `m_i = μ_0 ⋯ μ_{i−1}`, with `E^i F^i α^n = m_i α^n`. -/
def norm (n i : ℕ) : R := ∏ l ∈ range i, step q n l

theorem norm_succ (n i : ℕ) : norm q n (i + 1) = norm q n i * step q n i := prod_range_succ _ _

theorem fieldPlus_chain_zero (n : ℕ) : fieldPlus q (chain q n 0) = 0 :=
  QOU.FluidDynamics.HaarCoproductInvariance.fieldPlus_alpha_pow q n

theorem fieldPlus_chain (n j : ℕ) :
    fieldPlus q (chain q n (j + 1)) = step q n j • chain q n j := by
  rcases Nat.lt_or_ge j n with h | h
  · rw [chain_eq, chain_eq, map_smul, fieldPlus_alpha_beta, smul_smul, smul_smul,
      prod_range_succ, descFact, prod_range_succ, descFact, step,
      show n - (j + 1) + 1 = n - j by omega]
    congr 1; ring
  · rw [chain_eq_zero q (by omega), map_zero, step, show n - j = 0 by omega]
    simp

theorem counit_chain (n k : ℕ) : counit q (chain q n k) = if k = 0 then 1 else 0 := by
  rcases k with _ | k
  · simp [chain]
  · rw [chain_eq, map_smul, map_mul, map_pow, map_pow, counitK_beta]; simp

theorem iterate_smul (f : A →ₗ[R] A) (i : ℕ) (r : R) (x : A) :
    (⇑f)^[i] (r • x) = r • (⇑f)^[i] x := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply', ih, map_smul, Function.iterate_succ_apply']

theorem counit_iterate (n i j : ℕ) :
    counit q ((⇑(fieldPlus q))^[i] (chain q n j)) = if i = j then norm q n i else 0 := by
  induction i generalizing j with
  | zero => rw [Function.iterate_zero_apply, counit_chain]; simp [norm, eq_comm]
  | succ i ih =>
    rw [Function.iterate_succ_apply]
    rcases j with _ | j
    · rw [fieldPlus_chain_zero, iterate_map_zero, map_zero]; simp
    · rw [fieldPlus_chain, iterate_smul, map_smul, ih, norm_succ]
      by_cases h : i = j
      · subst h; simp [mul_comm]
      · simp [h]

/-! ## The matrix coefficients -/

/-- `F'^i F^j α^n`. -/
noncomputable def raw (n i j : ℕ) : A := (⇑(fieldMinus' q))^[i] (chain q n j)

theorem raw_succ_left (n i j : ℕ) : raw q n (i + 1) j = fieldMinus' q (raw q n i j) :=
  Function.iterate_succ_apply' _ _ _

theorem fieldMinus'_iterate_field (sp sm : R) (i : ℕ) (x : A) :
    (⇑(fieldMinus' q))^[i] (field q 0 sp sm x) = field q 0 sp sm ((⇑(fieldMinus' q))^[i] x) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply', ih, fieldMinus'_field,
      Function.iterate_succ_apply']

theorem fieldMinus_raw (n i j : ℕ) : fieldMinus q (raw q n i j) = raw q n i (j + 1) := by
  rw [raw, raw, chain_succ, fieldMinus'_iterate_field]

theorem fieldPlus_raw_zero (n i : ℕ) : fieldPlus q (raw q n i 0) = 0 := by
  rw [raw, ← fieldMinus'_iterate_field, fieldPlus_chain_zero, iterate_map_zero]

theorem fieldPlus_raw (n i j : ℕ) :
    fieldPlus q (raw q n i (j + 1)) = step q n j • raw q n i j := by
  rw [raw, ← fieldMinus'_iterate_field, fieldPlus_chain, iterate_smul, raw]

theorem leftInvOp_counit (x : A) : leftInvOp q (counit q).toLinearMap x = x := by
  have h := AlgHom.congr_fun (rightTrans_counit (R := R) q) x
  rw [rightTrans_apply] at h
  exact h

theorem leftConv_counit (x : A) : leftConv q (counit q).toLinearMap x = x := by
  have hε : (counit q).toLinearMap ∘ₗ (transpose q).toLinearMap = (counit (R := R) q).toLinearMap := by
    have : (counit q).comp (transpose q) = counit q := by
      apply algHom_ext <;> simp [counit, diagCharAlgHom]
    exact congrArg AlgHom.toLinearMap this
  have h := QOU.FluidDynamics.HaarCoproductInvariance.leftConv_transpose q
    (counit q).toLinearMap (transpose q x)
  rwa [hε, leftInvOp_counit, transpose_transpose] at h

/-- `ε F' = ε E`. -/
theorem counit_fieldMinus' (x : A) : counit q (fieldMinus' q x) = counit q (fieldPlus q x) := by
  have h1 := pair_leftInvOp q (counit q).toLinearMap (triFun q 0 1 0) x
  have h2 := pair_leftInvOp q (triFun q 0 1 0) (counit q).toLinearMap x
  rw [leftConv_counit] at h1
  rw [leftInvOp_counit] at h2
  exact h2.symm.trans h1.symm

theorem counit_iterate_fieldMinus' (i : ℕ) (x : A) :
    counit q ((⇑(fieldMinus' q))^[i] x) = counit q ((⇑(fieldPlus q))^[i] x) := by
  induction i generalizing x with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply', counit_fieldMinus', ← fieldMinus'_iterate_field, ih,
      Function.iterate_succ_apply]

theorem counit_raw (n i j : ℕ) : counit q (raw q n i j) = if i = j then norm q n i else 0 := by
  rw [raw, counit_iterate_fieldMinus', counit_iterate]

/-- `F'^k α^n = T (F^k α^n)`. -/
theorem raw_zero_right (n k : ℕ) : raw q n k 0 = transpose q (chain q n k) := by
  have ht : ∀ x : A, (⇑(fieldMinus' q))^[k] (transpose q x) =
      transpose q ((⇑(fieldMinus q))^[k] x) := by
    induction k with
    | zero => intro x; rfl
    | succ k ih => intro x; rw [Function.iterate_succ_apply', ih, fieldMinus'_transpose,
        Function.iterate_succ_apply']
  have h := ht (α q ^ n)
  rw [map_pow, transpose_alpha] at h
  exact h

/-- The coefficient of `F^k α^n ⊗ F'^k α^n` in the quantum binomial theorem. -/
theorem gauss_eq {n k : ℕ} (hk : k ≤ n) :
    gauss P n (n - k) * norm q n k =
      ((∏ l ∈ range k, (q : R) ^ l) * descFact P n k) *
        ((∏ l ∈ range k, (q : R) ^ l) * descFact P n k) := by
  have h : norm q n k = (∏ l ∈ range k, (q : R) ^ l) * (∏ l ∈ range k, (q : R) ^ l) *
      (descFact P n k * ascFact P k) := by
    simp only [norm, step, descFact, ascFact, prod_mul_distrib]
  rw [h]
  linear_combination (∏ l ∈ range k, (q : R) ^ l) * (∏ l ∈ range k, (q : R) ^ l) *
    descFact P n k * gauss_mul_ascFact P hk

/-- The quantum binomial theorem in `A ⊗ A`. -/
theorem binom {x y : A ⊗[R] A} (h : y * x = P • (x * y)) (n : ℕ) :
    (x + y) ^ n = ∑ k ∈ range (n + 1), gauss P n k • (x ^ k * y ^ (n - k)) :=
  by
  letI i1 : Ring (A ⊗[R] A) := inferInstance
  letI i2 : Algebra R (A ⊗[R] A) := inferInstance
  have := @qbinom_pow R _ (A ⊗[R] A) i1 i2 x y P h n
  exact this

/-- **`Δ α^n = ∑_k m_k⁻¹ F^k α^n ⊗ F'^k α^n`.** -/
theorem coprod_alpha_pow {n : ℕ} (hn : ∀ k ≤ n, IsUnit (norm q n k)) :
    coprod q (α q ^ n) =
      ∑ k ∈ range (n + 1), Ring.inverse (norm q n k) • (raw q n 0 k ⊗ₜ[R] raw q n k 0) := by
  have hYX : ((β q) ⊗ₜ[R] (γ q)) * ((α q) ⊗ₜ[R] (α q)) =
      P • (((α q) ⊗ₜ[R] (α q)) * ((β q) ⊗ₜ[R] (γ q)) : A ⊗[R] A) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
      beta_alpha_skew, gamma_alpha_skew, smul_tmul_smul]
  have hb := binom q hYX n
  rw [map_pow, coprod_alpha, hb]
  rw [← sum_range_reflect]
  refine sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.1 (mem_range.1 hk)
  rw [show n + 1 - 1 - k = n - k by omega, show n - (n - k) = k by omega,
    Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow,
    Algebra.TensorProduct.tmul_mul_tmul, raw_zero_right, show raw q n 0 k = chain q n k from rfl,
    chain_eq, map_smul, map_mul, map_pow, map_pow, transpose_alpha, transpose_beta,
    smul_tmul_smul, smul_smul, ← gauss_eq q hk']
  congr 1
  rw [mul_comm (gauss _ _ _), ← mul_assoc, Ring.inverse_mul_cancel _ (hn k hk'), one_mul]

/-- `Δ (F'^i F^j α^n) = ∑_k m_k⁻¹ F'^i F^k α^n ⊗ F'^k F^j α^n`. -/
theorem coprod_raw {n : ℕ} (hn : ∀ k ≤ n, IsUnit (norm q n k)) (i j : ℕ) :
    coprod q (raw q n i j) =
      ∑ k ∈ range (n + 1), Ring.inverse (norm q n k) • (raw q n i k ⊗ₜ[R] raw q n k j) := by
  have h0 : ∀ j, coprod q (raw q n 0 j) =
      ∑ k ∈ range (n + 1), Ring.inverse (norm q n k) • (raw q n 0 k ⊗ₜ[R] raw q n k j) := by
    intro j
    induction j with
    | zero => exact coprod_alpha_pow q hn
    | succ j ih =>
      rw [← fieldMinus_raw, fieldMinus, field, coprod_leftInvOp, ih, map_sum]
      refine sum_congr rfl fun k _ => ?_
      rw [map_smul, LinearMap.lTensor_tmul, ← fieldMinus_raw]
      rfl
  induction i with
  | zero => exact h0 j
  | succ i ih =>
    rw [raw_succ_left, fieldMinus', coprod_leftConv, ih, map_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [map_smul, LinearMap.rTensor_tmul, raw_succ_left]
    rfl

/-- **The matrix coefficients of the spin-`n/2` corepresentation**, `D_ij = m_i⁻¹ F'^i F^j α^n`. -/
noncomputable def spinCoeff (n i j : ℕ) : A := Ring.inverse (norm q n i) • raw q n i j

/-- **`V_n` is a corepresentation** of dimension `n + 1`: `Δ D_ij = ∑_k D_ik ⊗ D_kj` and
`ε D_ij = δ_ij`, over any commutative ring in which `m_0, …, m_n` are units. -/
theorem spinCorep_isCorep {n : ℕ} (hn : ∀ k ≤ n, IsUnit (norm q n k)) :
    IsCorep q (fun i j : Fin (n + 1) => spinCoeff q n i j) where
  coprod_eq i j := by
    rw [spinCoeff, map_smul, coprod_raw q hn, ← Fin.sum_univ_eq_sum_range
      (fun k => Ring.inverse (norm q n k) • (raw q n i k ⊗ₜ[R] raw q n k j)), smul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [spinCoeff, spinCoeff, smul_tmul_smul, smul_smul]
  counit_eq i j := by
    rw [spinCoeff, map_smul, counit_raw]
    by_cases h : i = j
    · subst h
      simp [Ring.inverse_mul_cancel _ (hn i (Nat.lt_succ_iff.1 i.2))]
    · rw [if_neg h, if_neg (fun e => h (Fin.ext e)), smul_zero]

/-- `[k]` at `q⁻²` is a unit for `k ≥ 1` when `q` is not a root of unity. -/
theorem isUnit_jk (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) {k : ℕ} (hk : 0 < k) :
    IsUnit (jk P k) := by
  have h : jk P k * (P - 1) = P ^ k - 1 := geom_sum_mul _ _
  have h1 : P ^ k - 1 = -(qi ^ (2 * k) * ((q : R) ^ (2 * k) - 1)) := by
    have : qi ^ (2 * k) * (q : R) ^ (2 * k) = 1 := by rw [← mul_pow]; simp
    rw [mul_sub, this, pow_mul, sq]; ring
  rw [h1] at h
  refine isUnit_of_mul_isUnit_left (y := P - 1) ?_
  rw [h]
  exact (((q⁻¹).isUnit.pow _).mul (hq _ (by omega))).neg

/-- The scalars `m_k`, `k ≤ n`, are units when `q` is not a root of unity. -/
theorem isUnit_norm (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) {n k : ℕ} (hk : k ≤ n) :
    IsUnit (norm q n k) := by
  refine (IsUnit.prod_iff).2 fun l hl => ?_
  have := mem_range.1 hl
  exact ((q.isUnit.pow l).mul (q.isUnit.pow l)).mul
    ((isUnit_jk q hq (by omega)).mul (isUnit_jk q hq (Nat.succ_pos l)))

end Spin

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
