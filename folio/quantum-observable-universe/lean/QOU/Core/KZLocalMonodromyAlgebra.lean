import Mathlib.Tactic
import QOU.BraidsAndKnots.FuchsianFormal

/-!
# QOU.Core.KZLocalMonodromyAlgebra — the exchange symmetry of the KZ local monodromy

Algebraic part of `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` (per-theorem
transcendental strangler, epic qou-dk7p). Nothing here uses a norm, a limit or a field.
`A` is any ring that is an algebra over a commutative ring `K`, and `ρ : S_{m+2} →* A`
any representation.

* `KZHolonomy.resid ρ c a b = ρ(s_ab) − c`, the KZ residue;
* `Pm ρ = ρ(s₀₁)` is an involution (`Pm_sq`), and conjugation by it permutes the
  residues (`conj_resid`, `conj_resid01`, `conj_resid0`, `conj_resid1`);
* `McGen ρ κ c b` are the power-series coefficients of the KZ coefficient near the
  collision `z₀ = z₁`, with the spectator data `b k` left as a ring element (the
  analytic file puts `b k = (2k+3)⁻¹`). They satisfy the **exchange symmetry**
  `Mₙ = (−1)ⁿ P Mₙ P` (`McGen_sym`);
* any coefficient sequence with that symmetry has a normalised formal solution with
  the same symmetry, `Hₖ = (−1)ᵏ P Hₖ P` (`formalSol_sym`), by uniqueness of the formal
  solution (`QOU.KZ.FuchsianFormal.formalGauge_unique`).

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

open Finset QOU.KZ.FuchsianFormal

namespace KZHolonomy

variable {n : ℕ} {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The residue `ρ(s_ab) - c`. -/
def resid (ρ : Equiv.Perm (Fin n) →* A) (c : K) (a b : Fin n) : A :=
  ρ (Equiv.swap a b) - algebraMap K A c

namespace LocalMonodromy

variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A)

/-- The spectator strand `k + 2`. -/
def spec (k : Fin m) : Fin (m + 2) := k.succ.succ

lemma spec_ne_zero (k : Fin m) : spec k ≠ 0 := Fin.succ_ne_zero _

lemma spec_ne_one (k : Fin m) : spec k ≠ 1 := by
  intro h
  have : (k.succ.succ : Fin (m + 2)) = (0 : Fin (m + 1)).succ := by
    rw [Fin.succ_zero_eq_one]; exact h
  exact Fin.succ_ne_zero k (Fin.succ_injective _ this)

/-- `P = ρ(s₀₁)`. -/
abbrev Pm : A := ρ (Equiv.swap 0 1)

lemma Pm_sq : Pm ρ * Pm ρ = 1 := by
  rw [Pm, ← map_mul, Equiv.swap_mul_self, map_one]

lemma conj_swap (a b : Fin (m + 2)) :
    Pm ρ * ρ (Equiv.swap a b) * Pm ρ =
      ρ (Equiv.swap (Equiv.swap 0 1 a) (Equiv.swap 0 1 b)) := by
  rw [Equiv.swap_apply_apply, Pm, ← map_mul, ← map_mul, Equiv.swap_inv]

lemma conj_mul (x y : A) : Pm ρ * (x * y) * Pm ρ = (Pm ρ * x * Pm ρ) * (Pm ρ * y * Pm ρ) := by
  have h := Pm_sq ρ
  calc Pm ρ * (x * y) * Pm ρ = Pm ρ * x * (Pm ρ * Pm ρ) * y * Pm ρ := by
        rw [h, mul_one]; noncomm_ring
    _ = _ := by noncomm_ring

variable (c : K)

/-- `r₀₁ = P − c`, over any commutative coefficient ring (moved from
`QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy`, where `K = ℂ`). -/
lemma resid01_eq : resid ρ c 0 1 = Pm ρ - algebraMap K A c := rfl

lemma resid_comm (a b : Fin (m + 2)) : resid ρ c a b = resid ρ c b a := by
  unfold resid; rw [Equiv.swap_comm]

lemma conj_resid (a b : Fin (m + 2)) :
    Pm ρ * resid ρ c a b * Pm ρ = resid ρ c (Equiv.swap 0 1 a) (Equiv.swap 0 1 b) := by
  unfold resid
  rw [mul_sub, sub_mul, conj_swap, ← Algebra.commutes, mul_assoc, Pm_sq, mul_one]

lemma conj_resid01 : Pm ρ * resid ρ c 0 1 * Pm ρ = resid ρ c 0 1 := by
  rw [conj_resid, Equiv.swap_apply_left, Equiv.swap_apply_right]
  unfold resid; rw [Equiv.swap_comm]

lemma conj_resid0 (k : Fin m) :
    Pm ρ * resid ρ c 0 (spec k) * Pm ρ = resid ρ c 1 (spec k) := by
  rw [conj_resid, Equiv.swap_apply_left,
    Equiv.swap_apply_of_ne_of_ne (spec_ne_zero k) (spec_ne_one k)]

lemma conj_resid1 (k : Fin m) :
    Pm ρ * resid ρ c 1 (spec k) * Pm ρ = resid ρ c 0 (spec k) := by
  rw [conj_resid, Equiv.swap_apply_right,
    Equiv.swap_apply_of_ne_of_ne (spec_ne_zero k) (spec_ne_one k)]

omit [Algebra K A] in
lemma neg_one_pow_mul_self (n : ℕ) : ((-1 : K) ^ n) * (-1) ^ n = 1 := by
  rw [← mul_pow]; norm_num

/-- The power-series coefficients of `M(u) = 2κ r₀₁ + 2κ Σ_k (u/(u+a_k) r₀ₖ + u/(u−a_k) r₁ₖ)`
with `b k = a_k⁻¹` left as a ring element. -/
def McGen (κ : K) (b : Fin m → K) : ℕ → A
  | 0 => (2 * κ) • resid ρ c 0 1
  | n + 1 => ∑ k : Fin m, (2 * κ) •
      (((-1) ^ n * b k ^ (n + 1)) • resid ρ c 0 (spec k) -
        (b k ^ (n + 1)) • resid ρ c 1 (spec k))

/-- **Exchange symmetry of the coefficients**: `Mₙ = (−1)ⁿ P Mₙ P`. -/
lemma McGen_sym (κ : K) (b : Fin m → K) (n : ℕ) :
    ((-1 : K) ^ n) • (Pm ρ * McGen ρ c κ b n * Pm ρ) = McGen ρ c κ b n := by
  rcases n with _ | n
  · simp only [McGen, pow_zero, one_smul, mul_smul_comm, smul_mul_assoc, conj_resid01]
  · simp only [McGen, Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm,
      smul_mul_assoc, mul_sub, sub_mul, conj_resid0, conj_resid1]
    refine Finset.sum_congr rfl fun k _ => ?_
    have h := neg_one_pow_mul_self (K := K) n
    rw [pow_succ]
    generalize (-1 : K) ^ n = σ at h ⊢
    simp only [smul_sub, smul_smul]
    match_scalars <;> first
      | ring1
      | linear_combination (-(2 * κ * b k ^ (n + 1))) * h

/-- **Exchange symmetry of the formal solution**: if `Mₙ = (−1)ⁿ P Mₙ P` for an involution
`P`, the normalised formal solution satisfies `Hₖ = (−1)ᵏ P Hₖ P`. -/
theorem formalSol_sym (P : A) (hP : P * P = 1) (M : ℕ → A)
    (hM : ∀ n, ((-1 : K) ^ n) • (P * M n * P) = M n) (hNR : NonResonant (M 0)) (k : ℕ) :
    ((-1 : K) ^ k) • (P * formalSol M hNR k * P) = formalSol M hNR k := by
  set H := formalSol M hNR
  have hH : IsFormalGauge M H := formalSol_isFormalGauge M hNR
  have hconj : ∀ x y : A, P * (x * y) * P = (P * x * P) * (P * y * P) := by
    intro x y
    calc P * (x * y) * P = P * x * (P * P) * y * P := by rw [hP, mul_one]; noncomm_ring
      _ = _ := by noncomm_ring
  set H' : ℕ → A := fun k => ((-1 : K) ^ k) • (P * H k * P)
  have h0' : H' 0 = 1 := by
    simp only [H', pow_zero, one_smul, H, formalSol_zero, mul_one, hP]
  have hM0 : P * M 0 * P = M 0 := by simpa using hM 0
  have hcast : ∀ (k : ℕ) (x : A), P * ((k : A) * x) * P = (k : A) * (P * x * P) := by
    intro k x; rw [← mul_assoc, ← (Nat.cast_commute k P).eq]; simp only [mul_assoc]
  have hG : IsFormalGauge M H' := by
    intro k
    have e := congrArg (fun x => ((-1 : K) ^ k) • (P * x * P)) (hH k)
    simp only at e
    rw [mul_add, add_mul, hcast, hconj, hM0, Finset.mul_sum, Finset.sum_mul,
      Finset.smul_sum] at e
    simp only [H']
    rw [mul_smul_comm, smul_mul_assoc, ← smul_add, e]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hjk : j ≤ k := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
    rw [hconj, mul_smul_comm]
    conv_rhs => rw [show M (k - j) = _ from (hM (k - j)).symm]
    rw [smul_mul_assoc, smul_smul, ← pow_add, Nat.add_sub_cancel' hjk]
  have := formalGauge_unique M H' H (fun k hk => (hNR k hk).1) h0' (formalSol_zero M hNR) hG hH
  exact congrFun this k

end LocalMonodromy

end KZHolonomy
