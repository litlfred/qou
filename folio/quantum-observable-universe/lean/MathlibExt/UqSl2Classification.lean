import MathlibExt.UqSl2Modules
import MathlibExt.Sl2HighestWeight
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Finite-dimensional simple `U_q(sl₂)`-modules, `q` not a root of unity

Over a field `𝕜` and for `q ∈ 𝕜ˣ` not a root of unity, every simple finite-dimensional
`U_q(sl₂)`-module (`UqSl2Mod.QRep`) is isomorphic to one of the modules `V_{ε,n}` of
`MathlibExt.UqSl2Modules`, with `ε = ±1` and `n + 1` its dimension, and each `V_{ε,n}` is
simple [kassel1995, Th. VI.3.5]. The modules of type 1 are the `V_{1,n}`.

The identities that hold over any commutative ring are proved first (namespace `QRep`): the
commutation of `k` with powers of `e` and `f`, and, for `e x = 0`,

    (q − q⁻¹) e f^{l+1} x = [l+1] f^l (q^{−l} k − q^{l} k⁻¹) x .

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI
-/

namespace UqSl2Mod

variable {R : Type*} [CommRing R] {q : Rˣ} {M : Type*} [AddCommGroup M] [Module R M]

/-- `[n]! = [1][2]⋯[n]`. -/
def qFact (q : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => qInt q (n + 1) * qFact q n

/-- `∏_{j<r} (q^{−j} a − q^{j} b)`, the value of `P_r` on a vector with `k x = a x`,
`k⁻¹ x = b x`. -/
def kPolyC (q : Rˣ) (a b : R) : ℕ → R
  | 0 => 1
  | r + 1 => kPolyC q a b r * (((q⁻¹ : Rˣ) : R) ^ r * a - (q : R) ^ r * b)

namespace QRep

variable (ρ : QRep q M)

local notation "p" => ((q⁻¹ : Rˣ) : R)

lemma k_kinv_apply (x : M) : ρ.k (ρ.kinv x) = x := by
  rw [← Module.End.mul_apply, ρ.k_kinv, Module.End.one_apply]

lemma kinv_k_apply (x : M) : ρ.kinv (ρ.k x) = x := by
  rw [← Module.End.mul_apply, ρ.kinv_k, Module.End.one_apply]

lemma k_e_pow (j : ℕ) : ρ.k * ρ.e ^ j = ((q : R) ^ (2 * j)) • (ρ.e ^ j * ρ.k) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ', ← mul_assoc, ρ.ke, smul_mul_assoc, mul_assoc, ih, mul_smul_comm, smul_smul,
      ← mul_assoc, ← pow_succ', ← pow_add]
    ring_nf

lemma e_k_apply (x : M) : ρ.e (ρ.k x) = p ^ 2 • ρ.k (ρ.e x) := by
  have h := congrArg (fun T : Module.End R M => T x) ρ.ke
  simp only [Module.End.mul_apply, LinearMap.smul_apply] at h
  rw [h, smul_smul, ← mul_pow, q.inv_mul, one_pow, one_smul]

lemma e_kinv_apply (x : M) : ρ.e (ρ.kinv x) = (q : R) ^ 2 • ρ.kinv (ρ.e x) := by
  have h := congrArg (fun T : Module.End R M => T (ρ.kinv x)) ρ.ke
  simp only [Module.End.mul_apply, LinearMap.smul_apply, k_kinv_apply] at h
  rw [← ρ.kinv_k_apply (ρ.e (ρ.kinv x)), h, map_smul]

lemma k_f_apply (x : M) : ρ.k (ρ.f x) = p ^ 2 • ρ.f (ρ.k x) := by
  have h := congrArg (fun T : Module.End R M => T x) ρ.kf
  simp only [Module.End.mul_apply, LinearMap.smul_apply] at h
  rw [← h, smul_smul, ← mul_pow, q.inv_mul, one_pow, one_smul]

lemma kinv_f_apply (x : M) : ρ.kinv (ρ.f x) = (q : R) ^ 2 • ρ.f (ρ.kinv x) := by
  have h := congrArg (fun T : Module.End R M => T (ρ.kinv x)) ρ.kf
  simp only [Module.End.mul_apply, LinearMap.smul_apply, k_kinv_apply] at h
  rw [← h, map_smul, kinv_k_apply]

lemma k_f_pow_apply (l : ℕ) (x : M) : ρ.k ((ρ.f ^ l) x) = p ^ (2 * l) • (ρ.f ^ l) (ρ.k x) := by
  induction l generalizing x with
  | zero => simp
  | succ l ih =>
    rw [pow_succ, Module.End.mul_apply, ih, k_f_apply, map_smul, smul_smul, ← pow_add,
      ← Module.End.mul_apply, ← pow_succ]
    ring_nf

lemma kinv_f_pow_apply (l : ℕ) (x : M) :
    ρ.kinv ((ρ.f ^ l) x) = (q : R) ^ (2 * l) • (ρ.f ^ l) (ρ.kinv x) := by
  induction l generalizing x with
  | zero => simp
  | succ l ih =>
    rw [pow_succ, Module.End.mul_apply, ih, kinv_f_apply, map_smul, smul_smul, ← pow_add,
      ← Module.End.mul_apply, ← pow_succ]
    ring_nf

lemma ef_apply (x : M) :
    ((q : R) - p) • ρ.e (ρ.f x) = ((q : R) - p) • ρ.f (ρ.e x) + ρ.k x - ρ.kinv x := by
  have h := congrArg (fun T : Module.End R M => T x) ρ.ef
  simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply, smul_sub] at h
  linear_combination (norm := module) h

/-- The structure with `e ↔ f` and `k ↔ k⁻¹` exchanged. -/
def symm : QRep q M where
  e := ρ.f
  f := ρ.e
  k := ρ.kinv
  kinv := ρ.k
  k_kinv := ρ.kinv_k
  kinv_k := ρ.k_kinv
  ke := LinearMap.ext fun x => by
    simp only [Module.End.mul_apply, LinearMap.smul_apply, kinv_f_apply]
  kf := LinearMap.ext fun x => by
    simp only [Module.End.mul_apply, LinearMap.smul_apply, e_kinv_apply]
  ef := by
    linear_combination (norm := module) -ρ.ef

/-- `A_j = q^{−j} k − q^{j} k⁻¹`. -/
def kOp (j : ℕ) : Module.End R M := p ^ j • ρ.k - (q : R) ^ j • ρ.kinv

lemma e_kOp_of_e (x : M) (hx : ρ.e x = 0) (j : ℕ) : ρ.e (ρ.kOp j x) = 0 := by
  simp [kOp, e_k_apply, e_kinv_apply, hx]

/-- For `e x = 0`: `(q − q⁻¹) e f^{l+1} x = [l+1] f^l A_l x`. -/
lemma e_f_pow_succ (x : M) (hx : ρ.e x = 0) (l : ℕ) :
    ((q : R) - p) • ρ.e ((ρ.f ^ (l + 1)) x) = qInt q (l + 1) • (ρ.f ^ l) (ρ.kOp l x) := by
  have hqp : (q : R) * p = 1 := q.mul_inv
  induction l with
  | zero => simp [ef_apply, hx, kOp]
  | succ l ih =>
    rw [pow_succ', Module.End.mul_apply, ef_apply, ← map_smul, ih, k_f_pow_apply, kinv_f_pow_apply,
      map_smul, ← Module.End.mul_apply ρ.f, ← pow_succ']
    have h1 := qInt_succ q (l + 1)
    have h2 := qInt_succ' q (l + 1)
    simp only [kOp, LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul]
    linear_combination (norm := module)
      (-(qInt q (l + 1) * p ^ l) * hqp - p ^ (l + 1) * h2) • (ρ.f ^ (l + 1)) (ρ.k x) +
      (qInt q (l + 1) * (q : R) ^ l * hqp + (q : R) ^ (l + 1) * h1) • (ρ.f ^ (l + 1)) (ρ.kinv x)

/-- `P_r = A_0 A_1 ⋯ A_{r−1}`. -/
def kPoly : ℕ → Module.End R M
  | 0 => 1
  | r + 1 => kPoly r * ρ.kOp r

/-- For `e x = 0`: `(q − q⁻¹)ʳ eʳ fʳ x = [r]! P_r x`. -/
lemma e_pow_f_pow (r : ℕ) : ∀ x : M, ρ.e x = 0 →
    ((q : R) - p) ^ r • (ρ.e ^ r) ((ρ.f ^ r) x) = qFact q r • ρ.kPoly r x := by
  induction r with
  | zero => intro x _; simp [kPoly, qFact]
  | succ r ih =>
    intro x hx
    rw [pow_succ ρ.e, Module.End.mul_apply, pow_succ, mul_smul, ← map_smul (ρ.e ^ r),
      ρ.e_f_pow_succ x hx, map_smul, smul_comm (((q : R) - p) ^ r),
      ih _ (ρ.e_kOp_of_e x hx r), kPoly, Module.End.mul_apply, qFact, mul_smul]

lemma exists_eigen_of_kPoly (r : ℕ) : ∀ x : M, x ≠ 0 → ρ.e x = 0 → ρ.kPoly r x = 0 →
    ∃ j : ℕ, j < r ∧ ∃ y : M, y ≠ 0 ∧ ρ.e y = 0 ∧ ρ.kOp j y = 0 := by
  induction r with
  | zero => intro x hx _ h; simp [kPoly] at h; exact absurd h hx
  | succ r ih =>
    intro x hx hex h
    rw [kPoly, Module.End.mul_apply] at h
    by_cases h0 : ρ.kOp r x = 0
    · exact ⟨r, by omega, x, hx, hex, h0⟩
    · obtain ⟨j, hj, y, hy⟩ := ih _ h0 (ρ.e_kOp_of_e x hex _) h
      exact ⟨j, by omega, y, hy⟩

/-- On a common eigenvector of `k` and `k⁻¹`, `P_r` is the scalar `kPolyC q a b r`. -/
lemma kPoly_eigen {x : M} {a b : R} (hk : ρ.k x = a • x) (hki : ρ.kinv x = b • x) (r : ℕ) :
    ρ.kPoly r x = kPolyC q a b r • x := by
  induction r with
  | zero => simp [kPoly, kPolyC]
  | succ r ih =>
    rw [kPoly, Module.End.mul_apply, kOp, LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.smul_apply, hk, hki, smul_smul, smul_smul, ← sub_smul, map_smul, ih, smul_smul,
      kPolyC, mul_comm]

end QRep

/-! ### Over a field, `q` not a root of unity -/

section Field

variable {𝕜 : Type*} [Field 𝕜] {q : 𝕜ˣ} (hq : ∀ n : ℕ, 0 < n → (q : 𝕜) ^ n ≠ 1)
  {W : Type*} [AddCommGroup W] [Module 𝕜 W]

local notation "p" => ((q⁻¹ : 𝕜ˣ) : 𝕜)

include hq

lemma pow_ne_pow {a b : ℕ} (hab : a ≠ b) : (q : 𝕜) ^ a ≠ (q : 𝕜) ^ b := by
  intro h
  have hq0 : ∀ n : ℕ, (q : 𝕜) ^ n ≠ 0 := fun n => pow_ne_zero _ q.ne_zero
  rcases Nat.lt_or_gt_of_ne hab with hlt | hlt
  · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    rw [add_assoc, pow_add] at h
    exact hq (c + 1) (by omega) (mul_left_cancel₀ (hq0 a) (by rw [mul_one]; exact h.symm))
  · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    rw [add_assoc, pow_add] at h
    exact hq (c + 1) (by omega) (mul_left_cancel₀ (hq0 b) (by rw [mul_one]; exact h))

lemma cross_ne {a b : ℕ} (hab : a ≠ b) : p ^ a * (q : 𝕜) ^ b ≠ (q : 𝕜) ^ a * p ^ b := by
  intro h
  apply pow_ne_pow hq (show 2 * b ≠ 2 * a by omega)
  have hqp : (q : 𝕜) * p = 1 := q.mul_inv
  have ha : (q : 𝕜) ^ a * p ^ a = 1 := by rw [← mul_pow, hqp, one_pow]
  have hb : (q : 𝕜) ^ b * p ^ b = 1 := by rw [← mul_pow, hqp, one_pow]
  linear_combination ((q : 𝕜) ^ a * (q : 𝕜) ^ b) * h - (q : 𝕜) ^ (2 * b) * ha +
    (q : 𝕜) ^ (2 * a) * hb

lemma sub_inv_ne_zero : (q : 𝕜) - p ≠ 0 := by
  have := cross_ne hq (show 1 ≠ 0 by omega)
  simp only [pow_one, pow_zero, mul_one] at this
  exact sub_ne_zero.mpr (Ne.symm this)

lemma qInt_ne_zero {n : ℕ} (hn : 0 < n) : qInt q n ≠ 0 := by
  intro h
  have := sub_mul_qInt q n
  rw [h, mul_zero] at this
  exact cross_ne hq (show 0 ≠ n by omega) (by simp only [pow_zero, one_mul]; linear_combination -this)

lemma qFact_ne_zero (n : ℕ) : qFact q n ≠ 0 := by
  induction n with
  | zero => simp [qFact]
  | succ n ih => exact mul_ne_zero (qInt_ne_zero hq (by omega)) ih

variable [FiniteDimensional 𝕜 W]

/-- In a finite-dimensional module, `e` is nilpotent: the powers `eʲ` are eigenvectors of
`X ↦ k X k⁻¹` with the distinct eigenvalues `q^{2j}`. -/
theorem QRep.isNilpotent_e (ρ : QRep q W) : IsNilpotent ρ.e := by
  by_contra hne
  have hx : ∀ k : ℕ, ρ.e ^ k ≠ 0 := fun k hk => hne ⟨k, hk⟩
  set D := Module.finrank 𝕜 (Module.End 𝕜 W)
  let T : Module.End 𝕜 (Module.End 𝕜 W) :=
    LinearMap.mulLeft 𝕜 ρ.k ∘ₗ LinearMap.mulRight 𝕜 ρ.kinv
  have hT : ∀ j : ℕ, T (ρ.e ^ j) = ((q : 𝕜) ^ (2 * j)) • ρ.e ^ j := fun j => by
    simp only [T, LinearMap.comp_apply, LinearMap.mulRight_apply, LinearMap.mulLeft_apply]
    rw [← mul_assoc, ρ.k_e_pow, smul_mul_assoc, mul_assoc, ρ.k_kinv, mul_one]
  have hli : LinearIndependent 𝕜 fun i : Fin (D + 1) => ρ.e ^ (i.val + 1) := by
    rw [linearIndependent_iff']
    intro s g hg i hi
    have h0 := Sl2Mod.eq_zero_of_sum_eigen T
      (fun i : Fin (D + 1) => (q : 𝕜) ^ (2 * (i.val + 1))) s
      (fun a _ b _ hab => Ne.isUnit (sub_ne_zero.mpr
        (pow_ne_pow hq fun h => hab (Fin.ext (by omega)))))
      (fun i => g i • ρ.e ^ (i.val + 1))
      (fun i _ => by rw [map_smul, hT, smul_comm]) hg i hi
    exact (smul_eq_zero.mp h0).resolve_right (hx _)
  have := hli.fintype_card_le_finrank
  simp [D] at this

theorem QRep.isNilpotent_f (ρ : QRep q W) : IsNilpotent ρ.f := ρ.symm.isNilpotent_e hq

end Field


end UqSl2Mod
