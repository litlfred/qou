import BraidKnotOctonion.QuantumSl2RMatrix

/-!
# The `U_q(sl₂)` R-matrix over a commutative ring

The ring form of `QuantumSl2RMatrix`: over a commutative ring `R`, with `s` a unit with
inverse `si` (`s * si = 1`), `q = s²`, `s² − si²` a unit and `[k]!` a unit for
`k ≤ max m m'`, the R-matrix `rMatOf = Θ S` on `V_{m+1} ⊗ V_{m'+1}` satisfies

* `R Δ(E) = Δ^op(E) R`, `R Δ(F) = Δ^op(F) R`,
* `R` commutes with `Δ(K^{±1})`.

The Kassel commutators `[E, F^{n+1}] = [n+1] F^n D_n`, `[E^{n+1}, F] = [n+1] D_n E^n` hold for
every `RepOf` with `q − qi` a unit, where `D_n = (q − qi)⁻¹ (qiⁿ K − qⁿ K⁻¹)`.  Over a field
with `s² − s⁻² ≠ 0` the objects are the field ones at `si = s⁻¹` (`rMat_eq_rMatOf`), so the
field theorems of `QuantumSl2RMatrix` are the special case.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-/

namespace QOU.Mass.QuantumSl2

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-! ### Kassel's commutators for a `RepOf` -/

namespace RepOf

variable {q qi : R} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- `D_n = (q − qi)⁻¹ (qiⁿ K − qⁿ K⁻¹)` over a commutative ring. -/
noncomputable def Dk (ρ : RepOf q qi ι) (n : ℕ) : Matrix ι ι R :=
  Ring.inverse (q - qi) • (qi ^ n • ρ.Kp - q ^ n • ρ.Km)

/-- `[E, F] = D_0` when `q − qi` is a unit. -/
theorem EF_eq_Dk (hu : IsUnit (q - qi)) (ρ : RepOf q qi ι) :
    ρ.E * ρ.F - ρ.F * ρ.E = ρ.Dk 0 := by
  rw [Dk, pow_zero, pow_zero, one_smul, one_smul, ← ρ.EF, smul_smul,
    Ring.inverse_mul_cancel _ hu, one_smul]

/-- `K⁻¹ F = q² F K⁻¹`. -/
theorem Km_F (hqi : q * qi = 1) (ρ : RepOf q qi ι) : ρ.Km * ρ.F = q ^ 2 • (ρ.F * ρ.Km) := by
  have h : ρ.Km * (ρ.Kp * ρ.F * ρ.Km) = ρ.Km * (qi ^ 2 • ρ.F) := by rw [ρ.KF]
  rw [← mul_assoc, ← mul_assoc, ρ.Km_Kp, one_mul, mul_smul_comm] at h
  rw [h, smul_smul, ← mul_pow, hqi, one_pow, one_smul]

/-- `D_n F = F D_{n+2}`. -/
theorem Dk_F (hqi : q * qi = 1) (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.Dk n * ρ.F = ρ.F * ρ.Dk (n + 2) := by
  unfold Dk
  rw [smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, smul_mul_assoc, smul_mul_assoc,
    mul_smul_comm, mul_smul_comm, Kp_F, Km_F hqi, smul_smul, smul_smul]
  congr 2 <;> rw [← pow_add]

/-- The scalar recursion `[n+1] D_{n+2} + D_0 = [n+2] D_{n+1}`. -/
theorem Dk_comb (hqi : q * qi = 1) (ρ : RepOf q qi ι) (n : ℕ) :
    qintOf q qi (n + 1) • ρ.Dk (n + 2) + ρ.Dk 0 = qintOf q qi (n + 2) • ρ.Dk (n + 1) := by
  unfold Dk
  have hn : q ^ (n + 1) * qi ^ (n + 1) = 1 := by rw [← mul_pow, hqi, one_pow]
  have h1 : qintOf q qi (n + 2) = q ^ (n + 1) + qi * qintOf q qi (n + 1) :=
    qintOf_succ q qi (n + 1)
  have h2 : qintOf q qi (n + 2) = qi ^ (n + 1) + q * qintOf q qi (n + 1) :=
    qintOf_succ' q qi (n + 1)
  set c := Ring.inverse (q - qi)
  match_scalars
  · linear_combination (-(c * qi ^ (n + 1))) * h1 - c * hn
  · linear_combination (c * q ^ (n + 1)) * h2 + c * hn

/-- **`[E, F^{n+1}] = [n+1] F^n D_n`** over a commutative ring. -/
theorem E_F_pow (hqi : q * qi = 1) (hu : IsUnit (q - qi)) (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.E * ρ.F ^ (n + 1) - ρ.F ^ (n + 1) * ρ.E = qintOf q qi (n + 1) • (ρ.F ^ n * ρ.Dk n) := by
  induction n with
  | zero =>
    simp only [zero_add, pow_one, pow_zero, one_mul, qintOf_one, one_smul, EF_eq_Dk hu ρ]
  | succ n ih =>
    have hsplit : ρ.E * ρ.F ^ (n + 1 + 1) - ρ.F ^ (n + 1 + 1) * ρ.E
        = (ρ.E * ρ.F ^ (n + 1) - ρ.F ^ (n + 1) * ρ.E) * ρ.F
          + ρ.F ^ (n + 1) * (ρ.E * ρ.F - ρ.F * ρ.E) := by
      rw [pow_succ ρ.F (n + 1), sub_mul, mul_sub, ← mul_assoc, ← mul_assoc, mul_assoc _ ρ.F ρ.E]
      abel
    rw [hsplit, ih, EF_eq_Dk hu ρ, smul_mul_assoc, mul_assoc, Dk_F hqi, ← mul_assoc, ← pow_succ,
      ← mul_smul_comm, ← mul_add, Dk_comb hqi ρ n, mul_smul_comm]

/-- `K⁻¹ Fⁿ = q^{2n} Fⁿ K⁻¹`. -/
theorem Km_F_pow (hqi : q * qi = 1) (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.Km * ρ.F ^ n = (q ^ 2) ^ n • (ρ.F ^ n * ρ.Km) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Km_F hqi, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (q ^ 2)]

/-- `K Fⁿ = qi^{2n} Fⁿ K`. -/
theorem Kp_F_pow (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.Kp * ρ.F ^ n = (qi ^ 2) ^ n • (ρ.F ^ n * ρ.Kp) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Kp_F, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (qi ^ 2)]

/-- `K E = q² E K`. -/
theorem Kp_E (ρ : RepOf q qi ι) : ρ.Kp * ρ.E = q ^ 2 • (ρ.E * ρ.Kp) := by
  have h := congrArg (· * ρ.Kp) ρ.KE
  simp only [mul_assoc, ρ.Km_Kp, mul_one, smul_mul_assoc] at h
  exact h

/-- `E K = qi² K E`. -/
theorem E_Kp (hqi : q * qi = 1) (ρ : RepOf q qi ι) : ρ.E * ρ.Kp = qi ^ 2 • (ρ.Kp * ρ.E) := by
  rw [Kp_E, smul_smul, ← mul_pow, mul_comm qi q, hqi, one_pow, one_smul]

/-- `K⁻¹ E = qi² E K⁻¹`. -/
theorem Km_E (hqi : q * qi = 1) (ρ : RepOf q qi ι) : ρ.Km * ρ.E = qi ^ 2 • (ρ.E * ρ.Km) := by
  rw [E_Km, smul_smul, ← mul_pow, mul_comm qi q, hqi, one_pow, one_smul]

/-- `K Eⁿ = q^{2n} Eⁿ K`. -/
theorem Kp_E_pow (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.Kp * ρ.E ^ n = (q ^ 2) ^ n • (ρ.E ^ n * ρ.Kp) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Kp_E, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (q ^ 2)]

/-- `K⁻¹ Eⁿ = qi^{2n} Eⁿ K⁻¹`. -/
theorem Km_E_pow (hqi : q * qi = 1) (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.Km * ρ.E ^ n = (qi ^ 2) ^ n • (ρ.E ^ n * ρ.Km) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Km_E hqi, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (qi ^ 2)]

/-- `E D_n = D_{n+2} E`. -/
theorem E_Dk (hqi : q * qi = 1) (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.E * ρ.Dk n = ρ.Dk (n + 2) * ρ.E := by
  unfold Dk
  simp only [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, E_Kp hqi, E_Km, smul_smul]
  congr 2 <;> congr 1 <;> ring

/-- **`[E^{n+1}, F] = [n+1] D_n Eⁿ`** over a commutative ring. -/
theorem E_pow_F (hqi : q * qi = 1) (hu : IsUnit (q - qi)) (ρ : RepOf q qi ι) (n : ℕ) :
    ρ.E ^ (n + 1) * ρ.F - ρ.F * ρ.E ^ (n + 1) = qintOf q qi (n + 1) • (ρ.Dk n * ρ.E ^ n) := by
  induction n with
  | zero =>
    simp only [zero_add, pow_one, pow_zero, mul_one, qintOf_one, one_smul, EF_eq_Dk hu ρ]
  | succ n ih =>
    have hsplit : ρ.E ^ (n + 1 + 1) * ρ.F - ρ.F * ρ.E ^ (n + 1 + 1)
        = ρ.E * (ρ.E ^ (n + 1) * ρ.F - ρ.F * ρ.E ^ (n + 1))
          + (ρ.E * ρ.F - ρ.F * ρ.E) * ρ.E ^ (n + 1) := by
      rw [pow_succ' ρ.E (n + 1), mul_sub, sub_mul]
      simp only [mul_assoc]
      abel
    rw [hsplit, ih, EF_eq_Dk hu ρ, mul_smul_comm, ← mul_assoc, E_Dk hqi, mul_assoc, ← pow_succ',
      ← smul_mul_assoc, ← add_mul, Dk_comb hqi ρ n, smul_mul_assoc]

/-! ### The polynomial part `S` -/

/-- The termwise identity `c_{k+1} [k+1] Fᵏ D_k = c_k (Fᵏ K − K⁻¹ Fᵏ)`. -/
theorem rcoefOf_term {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (σ : RepOf (s ^ 2) (si ^ 2) κ) (k : ℕ) (hk : IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rcoefOf s si (k + 1) • qintOf (s ^ 2) (si ^ 2) (k + 1) • (σ.F ^ k * σ.Dk k)
      = rcoefOf s si k • (σ.F ^ k * σ.Kp - σ.Km * σ.F ^ k) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hc := rcoefOf_succ s si k hk
  rw [Km_F_pow hqi, smul_smul, hc]
  unfold Dk
  simp only [mul_sub, mul_smul_comm]
  have eD : (s ^ 2 - si ^ 2) * Ring.inverse (s ^ 2 - si ^ 2) = 1 := Ring.mul_inverse_cancel _ hu
  have eQ : (s ^ 2) ^ k * (si ^ 2) ^ k = 1 := by rw [← mul_pow, hqi, one_pow]
  match_scalars
  · linear_combination rcoefOf s si k * (s ^ 2) ^ k * (si ^ 2) ^ k * eD + rcoefOf s si k * eQ
  · linear_combination (-(rcoefOf s si k * (s ^ 2) ^ k * (s ^ 2) ^ k)) * eD

/-- The termwise identity for `F`: `−c_{k+1}[k+1] D_k Eᵏ = c_k (Eᵏ K⁻¹ − K Eᵏ)`. -/
theorem rcoefOf_termF {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (ρ : RepOf (s ^ 2) (si ^ 2) ι) (k : ℕ) (hk : IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rcoefOf s si (k + 1) • -(qintOf (s ^ 2) (si ^ 2) (k + 1) • (ρ.Dk k * ρ.E ^ k))
      = rcoefOf s si k • (ρ.E ^ k * ρ.Km - ρ.Kp * ρ.E ^ k) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hc := rcoefOf_succ s si k hk
  rw [smul_neg, smul_smul, hc]
  unfold Dk
  simp only [smul_mul_assoc, sub_mul, Kp_E_pow, Km_E_pow hqi]
  have eD : (s ^ 2 - si ^ 2) * Ring.inverse (s ^ 2 - si ^ 2) = 1 := Ring.mul_inverse_cancel _ hu
  have eQ : (s ^ 2) ^ k * (si ^ 2) ^ k = 1 := by rw [← mul_pow, hqi, one_pow]
  match_scalars
  · linear_combination (-(rcoefOf s si k * ((s ^ 2) ^ 2) ^ k * (s ^ 2) ^ k * (si ^ 2) ^ k)) * eD
      - rcoefOf s si k * ((s ^ 2) ^ 2) ^ k * eQ
  · linear_combination rcoefOf s si k * ((s ^ 2) ^ k) ^ 2 * ((si ^ 2) ^ k) ^ 2 * eD
      + rcoefOf s si k * ((s ^ 2) ^ k * (si ^ 2) ^ k + 1) * eQ

/-- **`S Δ(E) = Δ'(E) S`** over a commutative ring. -/
theorem rSumOf_E {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (ρ : RepOf (s ^ 2) (si ^ 2) ι) (σ : RepOf (s ^ 2) (si ^ 2) κ) (M : ℕ)
    (hE : ρ.E ^ (M + 1) = 0) (hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rSumOf s si ρ.E σ.F M * (ρ.E ⊗ₖ σ.Kp + 1 ⊗ₖ σ.E)
      = (1 ⊗ₖ σ.E + ρ.E ⊗ₖ σ.Km) * rSumOf s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hB : rSumOf s si ρ.E σ.F M * (ρ.E ⊗ₖ σ.Kp) - (ρ.E ⊗ₖ σ.Km) * rSumOf s si ρ.E σ.F M
      = ∑ k ∈ Finset.range M,
          rcoefOf s si k • ((ρ.E ^ (k + 1)) ⊗ₖ (σ.F ^ k * σ.Kp - σ.Km * σ.F ^ k)) := by
    simp only [rSumOf, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ]
    rw [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, ← mul_kronecker_mul, ← pow_succ,
      ← pow_succ', hE, zero_kronecker, zero_kronecker, smul_zero, sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, ← mul_kronecker_mul, ← pow_succ,
      ← pow_succ', ← smul_sub, kronecker_sub']
  have hA : (1 ⊗ₖ σ.E) * rSumOf s si ρ.E σ.F M - rSumOf s si ρ.E σ.F M * (1 ⊗ₖ σ.E)
      = ∑ k ∈ Finset.range M,
          rcoefOf s si (k + 1) •
            ((ρ.E ^ (k + 1)) ⊗ₖ (σ.E * σ.F ^ (k + 1) - σ.F ^ (k + 1) * σ.E)) := by
    simp only [rSumOf, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ']
    simp only [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, pow_zero, one_mul, mul_one,
      sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [kronecker_sub', smul_sub]
  have key : rSumOf s si ρ.E σ.F M * (ρ.E ⊗ₖ σ.Kp) - (ρ.E ⊗ₖ σ.Km) * rSumOf s si ρ.E σ.F M
      = (1 ⊗ₖ σ.E) * rSumOf s si ρ.E σ.F M - rSumOf s si ρ.E σ.F M * (1 ⊗ₖ σ.E) := by
    rw [hA, hB]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [E_F_pow hqi hu]
    simp only [← kronecker_smul]
    rw [rcoefOf_term hsi hu σ k (hint k (Finset.mem_range.mp hk))]
  rw [mul_add, add_mul]
  exact sub_eq_sub_iff_add_eq_add.mp key

/-- **`S Δ(F) = Δ'(F) S`** over a commutative ring. -/
theorem rSumOf_F {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (ρ : RepOf (s ^ 2) (si ^ 2) ι) (σ : RepOf (s ^ 2) (si ^ 2) κ) (M : ℕ)
    (hF : σ.F ^ (M + 1) = 0) (hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rSumOf s si ρ.E σ.F M * (ρ.Km ⊗ₖ σ.F + ρ.F ⊗ₖ 1)
      = (ρ.F ⊗ₖ 1 + ρ.Kp ⊗ₖ σ.F) * rSumOf s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hB : rSumOf s si ρ.E σ.F M * (ρ.Km ⊗ₖ σ.F) - (ρ.Kp ⊗ₖ σ.F) * rSumOf s si ρ.E σ.F M
      = ∑ k ∈ Finset.range M,
          rcoefOf s si k • ((ρ.E ^ k * ρ.Km - ρ.Kp * ρ.E ^ k) ⊗ₖ (σ.F ^ (k + 1))) := by
    simp only [rSumOf, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ]
    simp only [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, ← pow_succ, ← pow_succ', hF,
      kronecker_zero, smul_zero, sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [sub_kronecker', smul_sub]
  have hA : (ρ.F ⊗ₖ 1) * rSumOf s si ρ.E σ.F M - rSumOf s si ρ.E σ.F M * (ρ.F ⊗ₖ 1)
      = ∑ k ∈ Finset.range M,
          rcoefOf s si (k + 1) •
            ((ρ.F * ρ.E ^ (k + 1) - ρ.E ^ (k + 1) * ρ.F) ⊗ₖ (σ.F ^ (k + 1))) := by
    simp only [rSumOf, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ']
    simp only [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, pow_zero, one_mul, mul_one,
      sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [sub_kronecker', smul_sub]
  have key : rSumOf s si ρ.E σ.F M * (ρ.Km ⊗ₖ σ.F) - (ρ.Kp ⊗ₖ σ.F) * rSumOf s si ρ.E σ.F M
      = (ρ.F ⊗ₖ 1) * rSumOf s si ρ.E σ.F M - rSumOf s si ρ.E σ.F M * (ρ.F ⊗ₖ 1) := by
    rw [hA, hB]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [← neg_sub (ρ.E ^ (k + 1) * ρ.F), E_pow_F hqi hu, ← smul_kronecker, ← smul_kronecker,
      rcoefOf_termF hsi hu ρ k (hint k (Finset.mem_range.mp hk))]
  rw [mul_add, add_mul]
  exact sub_eq_sub_iff_add_eq_add.mp key

/-- **`S` commutes with `Δ(K) = K⊗K`.** -/
theorem rSumOf_Kp {s si : R} (hsi : s * si = 1) (ρ : RepOf (s ^ 2) (si ^ 2) ι)
    (σ : RepOf (s ^ 2) (si ^ 2) κ) (M : ℕ) :
    rSumOf s si ρ.E σ.F M * (ρ.Kp ⊗ₖ σ.Kp) = (ρ.Kp ⊗ₖ σ.Kp) * rSumOf s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  simp only [rSumOf, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, ← mul_kronecker_mul, Kp_E_pow,
    Kp_F_pow, smul_kronecker, kronecker_smul, smul_smul, smul_smul, mul_assoc, ← mul_pow,
    ← mul_pow, hqi, one_pow, one_pow, mul_one]

/-- **`S` commutes with `Δ(K⁻¹) = K⁻¹⊗K⁻¹`.** -/
theorem rSumOf_Km {s si : R} (hsi : s * si = 1) (ρ : RepOf (s ^ 2) (si ^ 2) ι)
    (σ : RepOf (s ^ 2) (si ^ 2) κ) (M : ℕ) :
    rSumOf s si ρ.E σ.F M * (ρ.Km ⊗ₖ σ.Km) = (ρ.Km ⊗ₖ σ.Km) * rSumOf s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  simp only [rSumOf, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [smul_mul_assoc, mul_smul_comm, ← mul_kronecker_mul, ← mul_kronecker_mul, Km_E_pow hqi,
    Km_F_pow hqi, smul_kronecker, kronecker_smul, smul_smul, smul_smul, mul_assoc, ← mul_pow,
    ← mul_pow, mul_comm (si ^ 2) (s ^ 2), hqi, one_pow, one_pow, mul_one]

end RepOf

/-! ### Nilpotency of `E` and `F` on `V_{m+1}` over a ring -/

theorem irrepEOf_pow_apply (q qi : R) (m k : ℕ) (i j : Fin (m + 1)) (h : (i : ℕ) + k ≠ j) :
    (irrepEOf q qi m ^ k) i j = 0 := by
  induction k generalizing j with
  | zero =>
    rw [pow_zero, Matrix.one_apply, if_neg]
    intro hij; exact h (by simp [hij])
  | succ k ih =>
    rw [pow_succ, Matrix.mul_apply]
    refine Finset.sum_eq_zero fun l _ => ?_
    by_cases hl : (i : ℕ) + k = l
    · have : irrepEOf q qi m l j = 0 := by
        simp only [irrepEOf]; rw [if_neg]; omega
      rw [this, mul_zero]
    · rw [ih l hl, zero_mul]

theorem irrepEOf_pow_nil (q qi : R) (m : ℕ) : irrepEOf q qi m ^ (m + 1) = 0 := by
  ext i j
  rw [irrepEOf_pow_apply q qi m (m + 1) i j (by omega), Matrix.zero_apply]

theorem irrepFOf_pow_apply (q qi : R) (m k : ℕ) (i j : Fin (m + 1)) (h : (i : ℕ) ≠ j + k) :
    (irrepFOf q qi m ^ k) i j = 0 := by
  induction k generalizing j with
  | zero =>
    rw [pow_zero, Matrix.one_apply, if_neg]
    intro hij; exact h (by simp [hij])
  | succ k ih =>
    rw [pow_succ, Matrix.mul_apply]
    refine Finset.sum_eq_zero fun l _ => ?_
    by_cases hl : (l : ℕ) = j + 1
    · rw [ih l (by omega), zero_mul]
    · have : irrepFOf q qi m l j = 0 := by
        simp only [irrepFOf]; rw [if_neg hl]
      rw [this, mul_zero]

theorem irrepFOf_pow_nil (q qi : R) (m : ℕ) : irrepFOf q qi m ^ (m + 1) = 0 := by
  ext i j
  rw [irrepFOf_pow_apply q qi m (m + 1) i j (by omega), Matrix.zero_apply]

/-! ### The Cartan factor over a ring -/

section Cartan

variable (s si : R) (hsi : s * si = 1)

theorem zpowOf_neg_natCast (n : ℕ) : zpowOf s si hsi (-(n : ℤ)) = si ^ n := by
  rw [zpowOf, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  rfl

include hsi in
/-- The `K` eigenvalue `q^{m−2p}`, `q = s²`, as `s^{2(m−2p)}`. -/
theorem irrepKpOf_diag_eq {m p : ℕ} (hp : p ≤ m) :
    (s ^ 2) ^ (m - p) * (si ^ 2) ^ p = zpowOf s si hsi (2 * wt m p) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hp
  unfold wt
  rw [Nat.add_sub_cancel_left,
    show (2 : ℤ) * (((p + k : ℕ) : ℤ) - 2 * p) = ((2 * k : ℕ) : ℤ) + -((2 * p : ℕ) : ℤ) by
      push_cast; ring,
    zpowOf_add, zpowOf_natCast, zpowOf_neg_natCast, ← pow_mul, ← pow_mul]

include hsi in
/-- The `K⁻¹` eigenvalue as `s^{−2(m−2p)}`. -/
theorem irrepKmOf_diag_eq {m p : ℕ} (hp : p ≤ m) :
    (si ^ 2) ^ (m - p) * (s ^ 2) ^ p = zpowOf s si hsi (-(2 * wt m p)) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hp
  unfold wt
  rw [Nat.add_sub_cancel_left,
    show -((2 : ℤ) * (((p + k : ℕ) : ℤ) - 2 * p)) = ((2 * p : ℕ) : ℤ) + -((2 * k : ℕ) : ℤ) by
      push_cast; ring,
    zpowOf_add, zpowOf_natCast, zpowOf_neg_natCast, ← pow_mul, ← pow_mul, mul_comm]

/-- **`Θ (E⊗1) = (E⊗K) Θ`** over a ring. -/
theorem cartanThetaOf_E_one (m m' : ℕ) :
    cartanThetaOf s si hsi m m' *
        (irrepEOf (s ^ 2) (si ^ 2) m ⊗ₖ (1 : Matrix (Fin (m' + 1)) (Fin (m' + 1)) R))
      = (irrepEOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKpOf (s ^ 2) (si ^ 2) m')
          * cartanThetaOf s si hsi m m' := by
  ext ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ ⟨⟨p', hp'⟩, ⟨r', hr'⟩⟩
  simp only [cartanThetaOf, diagonal_mul, mul_diagonal, kroneckerMap_apply, irrepEOf, irrepKpOf,
    diagonal_apply, one_apply, Fin.mk.injEq]
  by_cases h1 : p + 1 = p'
  · by_cases h2 : r = r'
    · subst h1 h2
      simp only [if_true, mul_one]
      rw [irrepKpOf_diag_eq s si hsi (by omega), mul_assoc, ← zpowOf_add, mul_comm]
      congr 1; congr 1
      unfold wt; push_cast; ring
    · simp [h2]
  · simp [h1]

/-- **`Θ (1⊗E) = (K⊗E) Θ`** over a ring. -/
theorem cartanThetaOf_one_E (m m' : ℕ) :
    cartanThetaOf s si hsi m m' *
        ((1 : Matrix (Fin (m + 1)) (Fin (m + 1)) R) ⊗ₖ irrepEOf (s ^ 2) (si ^ 2) m')
      = (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepEOf (s ^ 2) (si ^ 2) m')
          * cartanThetaOf s si hsi m m' := by
  ext ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ ⟨⟨p', hp'⟩, ⟨r', hr'⟩⟩
  simp only [cartanThetaOf, diagonal_mul, mul_diagonal, kroneckerMap_apply, irrepEOf, irrepKpOf,
    diagonal_apply, one_apply, Fin.mk.injEq]
  by_cases h1 : p = p'
  · by_cases h2 : r + 1 = r'
    · subst h1 h2
      simp only [if_true, one_mul]
      rw [irrepKpOf_diag_eq s si hsi (by omega), mul_comm (zpowOf s si hsi (2 * wt m p)),
        mul_assoc, ← zpowOf_add, mul_comm]
      congr 1; congr 1
      unfold wt; push_cast; ring
    · simp [h2]
  · simp [h1]

/-- **`Θ (F⊗1) = (F⊗K⁻¹) Θ`** over a ring. -/
theorem cartanThetaOf_F_one (m m' : ℕ) :
    cartanThetaOf s si hsi m m' *
        (irrepFOf (s ^ 2) (si ^ 2) m ⊗ₖ (1 : Matrix (Fin (m' + 1)) (Fin (m' + 1)) R))
      = (irrepFOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m')
          * cartanThetaOf s si hsi m m' := by
  ext ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ ⟨⟨p', hp'⟩, ⟨r', hr'⟩⟩
  simp only [cartanThetaOf, diagonal_mul, mul_diagonal, kroneckerMap_apply, irrepFOf, irrepKmOf,
    diagonal_apply, one_apply, Fin.mk.injEq]
  by_cases h1 : p = p' + 1
  · by_cases h2 : r = r'
    · subst h1 h2
      simp only [if_true, mul_one]
      rw [irrepKmOf_diag_eq s si hsi (by omega), mul_assoc, ← zpowOf_add, mul_comm]
      congr 1; congr 1
      unfold wt; push_cast; ring
    · simp [h2]
  · simp [h1]

/-- **`Θ (1⊗F) = (K⁻¹⊗F) Θ`** over a ring. -/
theorem cartanThetaOf_one_F (m m' : ℕ) :
    cartanThetaOf s si hsi m m' *
        ((1 : Matrix (Fin (m + 1)) (Fin (m + 1)) R) ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) m')
      = (irrepKmOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) m')
          * cartanThetaOf s si hsi m m' := by
  ext ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ ⟨⟨p', hp'⟩, ⟨r', hr'⟩⟩
  simp only [cartanThetaOf, diagonal_mul, mul_diagonal, kroneckerMap_apply, irrepFOf, irrepKmOf,
    diagonal_apply, one_apply, Fin.mk.injEq]
  by_cases h1 : p = p'
  · by_cases h2 : r = r' + 1
    · subst h1 h2
      simp only [if_true, one_mul]
      rw [irrepKmOf_diag_eq s si hsi (by omega), mul_comm (zpowOf s si hsi (-(2 * wt m p))),
        mul_assoc, ← zpowOf_add, mul_comm]
      congr 1; congr 1
      unfold wt; push_cast; ring
    · simp [h2]
  · simp [h1]

/-- **`Θ (E⊗K⁻¹) = (E⊗1) Θ`** over a ring. -/
theorem cartanThetaOf_E_Km (m m' : ℕ) :
    cartanThetaOf s si hsi m m' *
        (irrepEOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m')
      = (irrepEOf (s ^ 2) (si ^ 2) m ⊗ₖ (1 : Matrix (Fin (m' + 1)) (Fin (m' + 1)) R))
          * cartanThetaOf s si hsi m m' := by
  ext ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ ⟨⟨p', hp'⟩, ⟨r', hr'⟩⟩
  simp only [cartanThetaOf, diagonal_mul, mul_diagonal, kroneckerMap_apply, irrepEOf, irrepKmOf,
    diagonal_apply, one_apply, Fin.mk.injEq]
  by_cases h1 : p + 1 = p'
  · by_cases h2 : r = r'
    · subst h1 h2
      simp only [if_true, mul_one]
      rw [irrepKmOf_diag_eq s si hsi (by omega), mul_left_comm, ← zpowOf_add]
      congr 1; congr 1
      unfold wt; push_cast; ring
    · simp [h2]
  · simp [h1]

/-- **`Θ (K⊗F) = (1⊗F) Θ`** over a ring. -/
theorem cartanThetaOf_Kp_F (m m' : ℕ) :
    cartanThetaOf s si hsi m m' *
        (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) m')
      = ((1 : Matrix (Fin (m + 1)) (Fin (m + 1)) R) ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) m')
          * cartanThetaOf s si hsi m m' := by
  ext ⟨⟨p, hp⟩, ⟨r, hr⟩⟩ ⟨⟨p', hp'⟩, ⟨r', hr'⟩⟩
  simp only [cartanThetaOf, diagonal_mul, mul_diagonal, kroneckerMap_apply, irrepFOf, irrepKpOf,
    diagonal_apply, one_apply, Fin.mk.injEq]
  by_cases h1 : p = p'
  · by_cases h2 : r = r' + 1
    · subst h1 h2
      simp only [if_true, one_mul]
      rw [irrepKpOf_diag_eq s si hsi (by omega), ← mul_assoc, ← zpowOf_add, mul_comm]
      congr 1; congr 1
      unfold wt; push_cast; ring
    · simp [h2]
  · simp [h1]

theorem cartanThetaOf_comm_diag (m m' : ℕ) (d : Fin (m + 1) × Fin (m' + 1) → R) :
    cartanThetaOf s si hsi m m' * Matrix.diagonal d
      = Matrix.diagonal d * cartanThetaOf s si hsi m m' := by
  unfold cartanThetaOf
  rw [diagonal_mul_diagonal, diagonal_mul_diagonal]
  congr 1; funext x; exact mul_comm _ _

end Cartan

/-! ### The R-matrix intertwines over a commutative ring -/

section RMatrixRing

variable {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))

include hu in
/-- **`R Δ(E) = Δ^op(E) R`** over a commutative ring. -/
theorem rMatOf_E (m m' : ℕ)
    (hint : ∀ k < rOrder m m', IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rMatOf s si hsi m m' *
        (irrepEOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKpOf (s ^ 2) (si ^ 2) m'
          + 1 ⊗ₖ irrepEOf (s ^ 2) (si ^ 2) m')
      = (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepEOf (s ^ 2) (si ^ 2) m'
          + irrepEOf (s ^ 2) (si ^ 2) m ⊗ₖ 1) * rMatOf s si hsi m m' := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hE : (irrepOf hqi m).E ^ (rOrder m m' + 1) = 0 :=
    pow_eq_zero_of_le (by unfold rOrder; omega) (irrepEOf_pow_nil (s ^ 2) (si ^ 2) m)
  have h := RepOf.rSumOf_E hsi hu (irrepOf hqi m) (irrepOf hqi m') (rOrder m m') hE hint
  unfold rMatOf
  rw [mul_assoc]
  erw [h]
  rw [← mul_assoc, mul_add]
  erw [cartanThetaOf_one_E s si hsi, cartanThetaOf_E_Km s si hsi]
  rw [← add_mul, mul_assoc]
  rfl

include hu in
/-- **`R Δ(F) = Δ^op(F) R`** over a commutative ring. -/
theorem rMatOf_F (m m' : ℕ)
    (hint : ∀ k < rOrder m m', IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rMatOf s si hsi m m' *
        (irrepKmOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) m'
          + irrepFOf (s ^ 2) (si ^ 2) m ⊗ₖ 1)
      = (1 ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) m'
          + irrepFOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m')
          * rMatOf s si hsi m m' := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hF : (irrepOf hqi m').F ^ (rOrder m m' + 1) = 0 :=
    pow_eq_zero_of_le (by unfold rOrder; omega) (irrepFOf_pow_nil (s ^ 2) (si ^ 2) m')
  have h := RepOf.rSumOf_F hsi hu (irrepOf hqi m) (irrepOf hqi m') (rOrder m m') hF hint
  unfold rMatOf
  rw [mul_assoc]
  erw [h]
  rw [← mul_assoc, mul_add]
  erw [cartanThetaOf_F_one s si hsi, cartanThetaOf_Kp_F s si hsi]
  rw [← add_mul, mul_assoc]
  congr 1
  abel

/-- **`R` commutes with `Δ(K) = K⊗K`** over a commutative ring. -/
theorem rMatOf_Kp (m m' : ℕ) :
    rMatOf s si hsi m m' * (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKpOf (s ^ 2) (si ^ 2) m')
      = (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKpOf (s ^ 2) (si ^ 2) m')
          * rMatOf s si hsi m m' := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h := RepOf.rSumOf_Kp hsi (irrepOf hqi m) (irrepOf hqi m') (rOrder m m')
  unfold rMatOf
  rw [mul_assoc]
  erw [h]
  rw [← mul_assoc, ← mul_assoc]
  congr 1
  change cartanThetaOf s si hsi m m' * (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKpOf (s ^ 2) (si ^ 2) m')
    = (irrepKpOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKpOf (s ^ 2) (si ^ 2) m') * cartanThetaOf s si hsi m m'
  rw [irrepKpOf, irrepKpOf, diagonal_kronecker_diagonal, cartanThetaOf_comm_diag]

/-- **`R` commutes with `Δ(K⁻¹) = K⁻¹⊗K⁻¹`** over a commutative ring. -/
theorem rMatOf_Km (m m' : ℕ) :
    rMatOf s si hsi m m' * (irrepKmOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m')
      = (irrepKmOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m')
          * rMatOf s si hsi m m' := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h := RepOf.rSumOf_Km hsi (irrepOf hqi m) (irrepOf hqi m') (rOrder m m')
  unfold rMatOf
  rw [mul_assoc]
  erw [h]
  rw [← mul_assoc, ← mul_assoc]
  congr 1
  change cartanThetaOf s si hsi m m' * (irrepKmOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m')
    = (irrepKmOf (s ^ 2) (si ^ 2) m ⊗ₖ irrepKmOf (s ^ 2) (si ^ 2) m') * cartanThetaOf s si hsi m m'
  rw [irrepKmOf, irrepKmOf, diagonal_kronecker_diagonal, cartanThetaOf_comm_diag]

end RMatrixRing

end QOU.Mass.QuantumSl2
