import BraidKnotOctonion.QuantumSl2QArith
import Mathlib.Tactic.Module
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# `U_q(sl₂)` representation data in an algebra, and the polynomial part of the R-matrix

Basis-free form of the ring layer of `QuantumSl2RMatrixRing` (matrix-to-end strangler, Layer A).
A representation of `U_q(sl₂)` over a commutative ring `R` is given here by four elements
`E, F, K, K⁻¹` of an arbitrary `R`-algebra `A` satisfying the cleared relations
(`qi` stands for `q⁻¹`, `q * qi = 1`):

    K K⁻¹ = K⁻¹ K = 1,   K E K⁻¹ = q² E,   K F K⁻¹ = qi² F,   (q − qi)[E, F] = K − K⁻¹.

A representation on a module `M` is the case `A = Module.End R M`; a coordinate one is the case
`A = Mat_n(R)`.  Nothing here uses a basis.

## Results

* Kassel's commutators `[E, F^{n+1}] = [n+1] Fⁿ D_n`, `[E^{n+1}, F] = [n+1] D_n Eⁿ`
  (`RepIn.E_F_pow`, `RepIn.E_pow_F`), `D_n = (q − qi)⁻¹ (qiⁿ K − qⁿ K⁻¹)` with `Ring.inverse`.
* The coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ(K^{±1}) = K^{±1} ⊗ K^{±1}`
  as a representation in `A ⊗[R] B` (`RepIn.tensor`).
* The polynomial part `S = Σ_{n ≤ M} c_n Eⁿ ⊗ Fⁿ ∈ A ⊗[R] B` intertwines `Δ` with
  `Δ' = (E ⊗ K⁻¹ + 1 ⊗ E, F ⊗ 1 + K ⊗ F)` and commutes with `K ⊗ K`, `K⁻¹ ⊗ K⁻¹`
  (`RepIn.rSum_E`, `rSum_F`, `rSum_Kp`, `rSum_Km`), when `E^{M+1} = 0` (resp. `F^{M+1} = 0`)
  and the relevant `[k]!` are units.
* `S` is a unit when `c₀ = 1` and `(E ⊗ F)^{M+1} = 0` (`isUnit_sum_smul_pow`).

## Base ring (§7c)

`[CommRing R]`, `[Ring A] [Algebra R A]`: no field, no fraction; `q − qi` and `[k]!` enter as
`Ring.inverse` under explicit unit hypotheses.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

variable {R : Type*} [CommRing R]

/-! ### Generic ring facts -/

/-- **A unipotent polynomial in a nilpotent element is a unit.** If `X^{d+1} = 0` and `c₀ = 1`,
then `Σ_{n ≤ d} cₙ Xⁿ = 1 + X·P` with `X·P` nilpotent. -/
theorem isUnit_sum_smul_pow {S A : Type*} [CommRing S] [Ring A] [Algebra S A] (c : ℕ → S)
    (hc : c 0 = 1) (X : A) (d : ℕ) (hX : X ^ (d + 1) = 0) :
    IsUnit (∑ n ∈ Finset.range (d + 1), c n • X ^ n) := by
  set P := ∑ n ∈ Finset.range d, c (n + 1) • X ^ n with hP
  have hsplit : ∑ n ∈ Finset.range (d + 1), c n • X ^ n = 1 + X * P := by
    rw [Finset.sum_range_succ', pow_zero, hc, one_smul, hP, Finset.mul_sum, add_comm]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [mul_smul_comm, pow_succ']
  rw [hsplit]
  refine IsNilpotent.isUnit_one_add ⟨d + 1, ?_⟩
  have hcomm : Commute X P := by
    rw [hP]
    exact Commute.sum_right _ _ _ fun n _ => (Commute.pow_right (Commute.refl X) n).smul_right _
  rw [hcomm.mul_pow, hX, zero_mul]

/-- **Ring maps commute with `Ring.inverse` on units**, in any (noncommutative) ring. -/
theorem map_ringInverse {A B F : Type*} [Ring A] [Ring B] [FunLike F A B] [RingHomClass F A B]
    (f : F) {x : A} (hx : IsUnit x) : f (Ring.inverse x) = Ring.inverse (f x) := by
  obtain ⟨u, rfl⟩ := hx
  have h : f ↑u = ↑(Units.map (f : A →* B) u) := rfl
  rw [Ring.inverse_unit, h, Ring.inverse_unit]
  rfl

theorem rcoefOf_zero (s si : R) : rcoefOf s si 0 = 1 := by
  simp [rcoefOf, qfactOf]

/-! ### Representation data in an algebra -/

/-- **Representation data of `U_q(sl₂)` in an `R`-algebra `A`**, with `qi = q⁻¹`:
`KK⁻¹ = K⁻¹K = 1`, `KEK⁻¹ = q²E`, `KFK⁻¹ = qi²F`, `(q − qi)[E,F] = K − K⁻¹`. -/
structure RepIn (q qi : R) (A : Type*) [Ring A] [Algebra R A] where
  E : A
  F : A
  Kp : A
  Km : A
  Kp_Km : Kp * Km = 1
  Km_Kp : Km * Kp = 1
  KE : Kp * E * Km = q ^ 2 • E
  KF : Kp * F * Km = qi ^ 2 • F
  EF : (q - qi) • (E * F - F * E) = Kp - Km

namespace RepIn

variable {q qi : R} {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]

/-- `E K⁻¹ = q² K⁻¹ E`. -/
theorem E_Km (ρ : RepIn q qi A) : ρ.E * ρ.Km = q ^ 2 • (ρ.Km * ρ.E) := by
  have h : ρ.Km * (ρ.Kp * ρ.E * ρ.Km) = ρ.Km * (q ^ 2 • ρ.E) := by rw [ρ.KE]
  rw [mul_smul_comm] at h
  rw [← h, ← mul_assoc, ← mul_assoc, ρ.Km_Kp, one_mul]

/-- `K F = qi² F K`. -/
theorem Kp_F (ρ : RepIn q qi A) : ρ.Kp * ρ.F = qi ^ 2 • (ρ.F * ρ.Kp) := by
  have h : (ρ.Kp * ρ.F * ρ.Km) * ρ.Kp = (qi ^ 2 • ρ.F) * ρ.Kp := by rw [ρ.KF]
  rw [smul_mul_assoc] at h
  rw [← h, mul_assoc, ρ.Km_Kp, mul_one]

/-- `T` commutes with all four generators. -/
def IsEndo (ρ : RepIn q qi A) (T : A) : Prop :=
  Commute T ρ.E ∧ Commute T ρ.F ∧ Commute T ρ.Kp ∧ Commute T ρ.Km

/-- The image of representation data under an algebra map. -/
def map {A' : Type*} [Ring A'] [Algebra R A'] (f : A →ₐ[R] A') (ρ : RepIn q qi A) :
    RepIn q qi A' where
  E := f ρ.E
  F := f ρ.F
  Kp := f ρ.Kp
  Km := f ρ.Km
  Kp_Km := by rw [← map_mul, ρ.Kp_Km, map_one]
  Km_Kp := by rw [← map_mul, ρ.Km_Kp, map_one]
  KE := by rw [← map_mul, ← map_mul, ρ.KE, map_smul]
  KF := by rw [← map_mul, ← map_mul, ρ.KF, map_smul]
  EF := by rw [← map_mul, ← map_mul, ← map_sub, ← map_smul, ρ.EF, map_sub]

/-- **The coproduct**, `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`,
`Δ(K^{±1}) = K^{±1} ⊗ K^{±1}`, as representation data in `A ⊗[R] B`. -/
def tensor (hqi : q * qi = 1) (ρ : RepIn q qi A) (σ : RepIn q qi B) :
    RepIn q qi (A ⊗[R] B) where
  E := ρ.E ⊗ₜ σ.Kp + 1 ⊗ₜ σ.E
  F := ρ.F ⊗ₜ 1 + ρ.Km ⊗ₜ σ.F
  Kp := ρ.Kp ⊗ₜ σ.Kp
  Km := ρ.Km ⊗ₜ σ.Km
  Kp_Km := by rw [Algebra.TensorProduct.tmul_mul_tmul, ρ.Kp_Km, σ.Kp_Km]; rfl
  Km_Kp := by rw [Algebra.TensorProduct.tmul_mul_tmul, ρ.Km_Kp, σ.Km_Kp]; rfl
  KE := by
    simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [ρ.KE, σ.KE, mul_assoc σ.Kp σ.Kp σ.Km, σ.Kp_Km, mul_one, ρ.Kp_Km]
    simp only [← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_add]
  KF := by
    simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [ρ.KF, σ.KF, σ.Kp_Km, mul_assoc ρ.Kp ρ.Km ρ.Km, ← mul_assoc ρ.Kp ρ.Km,
      ρ.Kp_Km, one_mul]
    simp only [← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_add]
  EF := by
    simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    have hc : (ρ.E * ρ.Km) ⊗ₜ[R] (σ.Kp * σ.F) = (ρ.Km * ρ.E) ⊗ₜ[R] (σ.F * σ.Kp) := by
      rw [ρ.E_Km, σ.Kp_F, TensorProduct.smul_tmul, smul_smul, ← mul_pow, hqi, one_pow,
        one_smul]
    have h1 : (q - qi) • ((ρ.E * ρ.F) ⊗ₜ[R] σ.Kp - (ρ.F * ρ.E) ⊗ₜ[R] σ.Kp)
        = (ρ.Kp - ρ.Km) ⊗ₜ[R] σ.Kp := by
      rw [← TensorProduct.sub_tmul, TensorProduct.smul_tmul', ρ.EF]
    have h2 : (q - qi) • (ρ.Km ⊗ₜ[R] (σ.E * σ.F) - ρ.Km ⊗ₜ[R] (σ.F * σ.E))
        = ρ.Km ⊗ₜ[R] (σ.Kp - σ.Km) := by
      rw [← TensorProduct.tmul_sub, ← TensorProduct.tmul_smul, σ.EF]
    have h3 : (ρ.Kp - ρ.Km) ⊗ₜ[R] σ.Kp + ρ.Km ⊗ₜ[R] (σ.Kp - σ.Km)
        = ρ.Kp ⊗ₜ[R] σ.Kp - ρ.Km ⊗ₜ[R] σ.Km := by
      rw [TensorProduct.sub_tmul, TensorProduct.tmul_sub]; abel
    rw [← h3, ← h1, ← h2, ← smul_add, hc]
    congr 1
    abel

/-! ### Kassel's commutators -/

/-- `D_n = (q − qi)⁻¹ (qiⁿ K − qⁿ K⁻¹)` over a commutative ring. -/
noncomputable def Dk (ρ : RepIn q qi A) (n : ℕ) : A :=
  Ring.inverse (q - qi) • (qi ^ n • ρ.Kp - q ^ n • ρ.Km)

/-- `[E, F] = D_0` when `q − qi` is a unit. -/
theorem EF_eq_Dk (hu : IsUnit (q - qi)) (ρ : RepIn q qi A) :
    ρ.E * ρ.F - ρ.F * ρ.E = ρ.Dk 0 := by
  rw [Dk, pow_zero, pow_zero, one_smul, one_smul, ← ρ.EF, smul_smul,
    Ring.inverse_mul_cancel _ hu, one_smul]

/-- `K⁻¹ F = q² F K⁻¹`. -/
theorem Km_F (hqi : q * qi = 1) (ρ : RepIn q qi A) : ρ.Km * ρ.F = q ^ 2 • (ρ.F * ρ.Km) := by
  have h : ρ.Km * (ρ.Kp * ρ.F * ρ.Km) = ρ.Km * (qi ^ 2 • ρ.F) := by rw [ρ.KF]
  rw [← mul_assoc, ← mul_assoc, ρ.Km_Kp, one_mul, mul_smul_comm] at h
  rw [h, smul_smul, ← mul_pow, hqi, one_pow, one_smul]

/-- `D_n F = F D_{n+2}`. -/
theorem Dk_F (hqi : q * qi = 1) (ρ : RepIn q qi A) (n : ℕ) :
    ρ.Dk n * ρ.F = ρ.F * ρ.Dk (n + 2) := by
  unfold Dk
  rw [smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, smul_mul_assoc, smul_mul_assoc,
    mul_smul_comm, mul_smul_comm, Kp_F, Km_F hqi, smul_smul, smul_smul]
  congr 2 <;> rw [← pow_add]

/-- The scalar recursion `[n+1] D_{n+2} + D_0 = [n+2] D_{n+1}`. -/
theorem Dk_comb (hqi : q * qi = 1) (ρ : RepIn q qi A) (n : ℕ) :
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
theorem E_F_pow (hqi : q * qi = 1) (hu : IsUnit (q - qi)) (ρ : RepIn q qi A) (n : ℕ) :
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
theorem Km_F_pow (hqi : q * qi = 1) (ρ : RepIn q qi A) (n : ℕ) :
    ρ.Km * ρ.F ^ n = (q ^ 2) ^ n • (ρ.F ^ n * ρ.Km) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Km_F hqi, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (q ^ 2)]

/-- `K Fⁿ = qi^{2n} Fⁿ K`. -/
theorem Kp_F_pow (ρ : RepIn q qi A) (n : ℕ) :
    ρ.Kp * ρ.F ^ n = (qi ^ 2) ^ n • (ρ.F ^ n * ρ.Kp) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Kp_F, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (qi ^ 2)]

/-- `K E = q² E K`. -/
theorem Kp_E (ρ : RepIn q qi A) : ρ.Kp * ρ.E = q ^ 2 • (ρ.E * ρ.Kp) := by
  have h := congrArg (· * ρ.Kp) ρ.KE
  simp only [mul_assoc, ρ.Km_Kp, mul_one, smul_mul_assoc] at h
  exact h

/-- `E K = qi² K E`. -/
theorem E_Kp (hqi : q * qi = 1) (ρ : RepIn q qi A) : ρ.E * ρ.Kp = qi ^ 2 • (ρ.Kp * ρ.E) := by
  rw [Kp_E, smul_smul, ← mul_pow, mul_comm qi q, hqi, one_pow, one_smul]

/-- `K⁻¹ E = qi² E K⁻¹`. -/
theorem Km_E (hqi : q * qi = 1) (ρ : RepIn q qi A) : ρ.Km * ρ.E = qi ^ 2 • (ρ.E * ρ.Km) := by
  rw [E_Km, smul_smul, ← mul_pow, mul_comm qi q, hqi, one_pow, one_smul]

/-- `K Eⁿ = q^{2n} Eⁿ K`. -/
theorem Kp_E_pow (ρ : RepIn q qi A) (n : ℕ) :
    ρ.Kp * ρ.E ^ n = (q ^ 2) ^ n • (ρ.E ^ n * ρ.Kp) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Kp_E, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (q ^ 2)]

/-- `K⁻¹ Eⁿ = qi^{2n} Eⁿ K⁻¹`. -/
theorem Km_E_pow (hqi : q * qi = 1) (ρ : RepIn q qi A) (n : ℕ) :
    ρ.Km * ρ.E ^ n = (qi ^ 2) ^ n • (ρ.E ^ n * ρ.Km) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, Km_E hqi, mul_smul_comm, smul_smul,
      ← mul_assoc]
    congr 1
    rw [pow_succ (qi ^ 2)]

/-- `E D_n = D_{n+2} E`. -/
theorem E_Dk (hqi : q * qi = 1) (ρ : RepIn q qi A) (n : ℕ) :
    ρ.E * ρ.Dk n = ρ.Dk (n + 2) * ρ.E := by
  unfold Dk
  simp only [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, E_Kp hqi, E_Km, smul_smul]
  congr 2 <;> congr 1 <;> ring

/-- **`[E^{n+1}, F] = [n+1] D_n Eⁿ`** over a commutative ring. -/
theorem E_pow_F (hqi : q * qi = 1) (hu : IsUnit (q - qi)) (ρ : RepIn q qi A) (n : ℕ) :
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

/-! ### The polynomial part `S ∈ A ⊗[R] B` -/

/-- The termwise identity `c_{k+1} [k+1] Fᵏ D_k = c_k (Fᵏ K − K⁻¹ Fᵏ)`. -/
theorem rcoefOf_term {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (σ : RepIn (s ^ 2) (si ^ 2) B) (k : ℕ) (hk : IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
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
    (ρ : RepIn (s ^ 2) (si ^ 2) A) (k : ℕ) (hk : IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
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

end RepIn

/-- **The truncated polynomial part** `S = Σ_{n ≤ M} c_n Eⁿ ⊗ Fⁿ ∈ A ⊗[R] B`. -/
noncomputable def rSum {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (s si : R) (E : A) (F : B) (M : ℕ) : A ⊗[R] B :=
  ∑ n ∈ Finset.range (M + 1), rcoefOf s si n • ((E ^ n) ⊗ₜ[R] (F ^ n))

namespace RepIn

variable {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]

open Algebra.TensorProduct (tmul_mul_tmul tmul_pow)

/-- **`S Δ(E) = Δ'(E) S`** over a commutative ring. -/
theorem rSum_E {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (ρ : RepIn (s ^ 2) (si ^ 2) A) (σ : RepIn (s ^ 2) (si ^ 2) B) (M : ℕ)
    (hE : ρ.E ^ (M + 1) = 0) (hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rSum s si ρ.E σ.F M * (ρ.E ⊗ₜ σ.Kp + 1 ⊗ₜ σ.E)
      = (1 ⊗ₜ σ.E + ρ.E ⊗ₜ σ.Km) * rSum s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hB : rSum s si ρ.E σ.F M * (ρ.E ⊗ₜ σ.Kp) - (ρ.E ⊗ₜ σ.Km) * rSum s si ρ.E σ.F M
      = ∑ k ∈ Finset.range M,
          rcoefOf s si k • ((ρ.E ^ (k + 1)) ⊗ₜ[R] (σ.F ^ k * σ.Kp - σ.Km * σ.F ^ k)) := by
    simp only [rSum, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ]
    rw [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul, ← pow_succ,
      ← pow_succ', hE, TensorProduct.zero_tmul, TensorProduct.zero_tmul, smul_zero, sub_self,
      add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul, ← pow_succ,
      ← pow_succ', ← smul_sub, TensorProduct.tmul_sub]
  have hA : (1 ⊗ₜ σ.E) * rSum s si ρ.E σ.F M - rSum s si ρ.E σ.F M * (1 ⊗ₜ σ.E)
      = ∑ k ∈ Finset.range M,
          rcoefOf s si (k + 1) •
            ((ρ.E ^ (k + 1)) ⊗ₜ[R] (σ.E * σ.F ^ (k + 1) - σ.F ^ (k + 1) * σ.E)) := by
    simp only [rSum, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ']
    simp only [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, pow_zero, one_mul, mul_one,
      sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [TensorProduct.tmul_sub, smul_sub]
  have key : rSum s si ρ.E σ.F M * (ρ.E ⊗ₜ σ.Kp) - (ρ.E ⊗ₜ σ.Km) * rSum s si ρ.E σ.F M
      = (1 ⊗ₜ σ.E) * rSum s si ρ.E σ.F M - rSum s si ρ.E σ.F M * (1 ⊗ₜ σ.E) := by
    rw [hA, hB]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [E_F_pow hqi hu]
    simp only [← TensorProduct.tmul_smul]
    rw [rcoefOf_term hsi hu σ k (hint k (Finset.mem_range.mp hk))]
  rw [mul_add, add_mul]
  exact sub_eq_sub_iff_add_eq_add.mp key

/-- **`S Δ(F) = Δ'(F) S`** over a commutative ring. -/
theorem rSum_F {s si : R} (hsi : s * si = 1) (hu : IsUnit (s ^ 2 - si ^ 2))
    (ρ : RepIn (s ^ 2) (si ^ 2) A) (σ : RepIn (s ^ 2) (si ^ 2) B) (M : ℕ)
    (hF : σ.F ^ (M + 1) = 0) (hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rSum s si ρ.E σ.F M * (ρ.Km ⊗ₜ σ.F + ρ.F ⊗ₜ 1)
      = (ρ.F ⊗ₜ 1 + ρ.Kp ⊗ₜ σ.F) * rSum s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hB : rSum s si ρ.E σ.F M * (ρ.Km ⊗ₜ σ.F) - (ρ.Kp ⊗ₜ σ.F) * rSum s si ρ.E σ.F M
      = ∑ k ∈ Finset.range M,
          rcoefOf s si k • ((ρ.E ^ k * ρ.Km - ρ.Kp * ρ.E ^ k) ⊗ₜ[R] (σ.F ^ (k + 1))) := by
    simp only [rSum, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ]
    simp only [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, ← pow_succ, ← pow_succ', hF,
      TensorProduct.tmul_zero, smul_zero, sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [TensorProduct.sub_tmul, smul_sub]
  have hA : (ρ.F ⊗ₜ 1) * rSum s si ρ.E σ.F M - rSum s si ρ.E σ.F M * (ρ.F ⊗ₜ 1)
      = ∑ k ∈ Finset.range M,
          rcoefOf s si (k + 1) •
            ((ρ.F * ρ.E ^ (k + 1) - ρ.E ^ (k + 1) * ρ.F) ⊗ₜ[R] (σ.F ^ (k + 1))) := by
    simp only [rSum, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ']
    simp only [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, pow_zero, one_mul, mul_one,
      sub_self, add_zero]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [TensorProduct.sub_tmul, smul_sub]
  have key : rSum s si ρ.E σ.F M * (ρ.Km ⊗ₜ σ.F) - (ρ.Kp ⊗ₜ σ.F) * rSum s si ρ.E σ.F M
      = (ρ.F ⊗ₜ 1) * rSum s si ρ.E σ.F M - rSum s si ρ.E σ.F M * (ρ.F ⊗ₜ 1) := by
    rw [hA, hB]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [← neg_sub (ρ.E ^ (k + 1) * ρ.F), E_pow_F hqi hu, TensorProduct.smul_tmul',
      TensorProduct.smul_tmul', rcoefOf_termF hsi hu ρ k (hint k (Finset.mem_range.mp hk))]
  rw [mul_add, add_mul]
  exact sub_eq_sub_iff_add_eq_add.mp key

/-- **`S` commutes with `Δ(K) = K⊗K`.** -/
theorem rSum_Kp {s si : R} (hsi : s * si = 1) (ρ : RepIn (s ^ 2) (si ^ 2) A)
    (σ : RepIn (s ^ 2) (si ^ 2) B) (M : ℕ) :
    rSum s si ρ.E σ.F M * (ρ.Kp ⊗ₜ σ.Kp) = (ρ.Kp ⊗ₜ σ.Kp) * rSum s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  simp only [rSum, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul, Kp_E_pow, Kp_F_pow]
  simp only [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul]
  congr 1
  have e : ((s ^ 2) ^ 2) ^ n * ((si ^ 2) ^ 2) ^ n = 1 := by
    rw [← mul_pow, ← mul_pow, hqi, one_pow, one_pow]
  linear_combination (-rcoefOf s si n) * e

/-- **`S` commutes with `Δ(K⁻¹) = K⁻¹⊗K⁻¹`.** -/
theorem rSum_Km {s si : R} (hsi : s * si = 1) (ρ : RepIn (s ^ 2) (si ^ 2) A)
    (σ : RepIn (s ^ 2) (si ^ 2) B) (M : ℕ) :
    rSum s si ρ.E σ.F M * (ρ.Km ⊗ₜ σ.Km) = (ρ.Km ⊗ₜ σ.Km) * rSum s si ρ.E σ.F M := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  simp only [rSum, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [smul_mul_assoc, mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul, Km_E_pow hqi, Km_F_pow hqi]
  simp only [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul]
  congr 1
  have e : ((s ^ 2) ^ 2) ^ n * ((si ^ 2) ^ 2) ^ n = 1 := by
    rw [← mul_pow, ← mul_pow, hqi, one_pow, one_pow]
  linear_combination (-rcoefOf s si n) * e

/-- **`S` is a unit** when `E^{M+1} = 0`: `S = Σ c_n (E ⊗ F)ⁿ` with `c₀ = 1`. -/
theorem isUnit_rSum (s si : R) (E : A) (F : B) (M : ℕ) (hE : E ^ (M + 1) = 0) :
    IsUnit (rSum s si E F M) := by
  unfold rSum
  simp only [← tmul_pow]
  exact isUnit_sum_smul_pow (rcoefOf s si) (rcoefOf_zero s si) _ M
    (by rw [tmul_pow, hE, TensorProduct.zero_tmul])

/-- `rSum` commutes with algebra maps on each factor. -/
theorem map_rSum {A' B' : Type*} [Ring A'] [Algebra R A'] [Ring B'] [Algebra R B']
    (f : A →ₐ[R] A') (g : B →ₐ[R] B') (s si : R) (E : A) (F : B) (M : ℕ) :
    Algebra.TensorProduct.map f g (rSum s si E F M) = rSum s si (f E) (g F) M := by
  simp only [rSum, map_sum, map_smul, Algebra.TensorProduct.map_tmul, map_pow]

end RepIn

end QOU.Mass.QuantumSl2.Alg
