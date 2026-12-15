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

lemma kOp_eigen {x : M} {a b : R} (hk : ρ.k x = a • x) (hki : ρ.kinv x = b • x) (j : ℕ) :
    ρ.kOp j x = (p ^ j * a - (q : R) ^ j * b) • x := by
  rw [kOp, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smul_apply, hk, hki, smul_smul,
    smul_smul, sub_smul]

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

/-- A submodule stable under `e`, `f`, `k` and `k⁻¹`. -/
def Stable (S : Submodule R M) : Prop :=
  ∀ x ∈ S, ρ.e x ∈ S ∧ ρ.f x ∈ S ∧ ρ.k x ∈ S ∧ ρ.kinv x ∈ S

/-- A simple module: nonzero, with `⊥` and `⊤` its only stable submodules. -/
def IsSimple : Prop :=
  Nontrivial M ∧ ∀ S : Submodule R M, ρ.Stable S → S = ⊥ ∨ S = ⊤

end QRep

lemma QIntertwines.kinv {N : Type*} [AddCommGroup N] [Module R N] {ρ : QRep q M} {σ : QRep q N}
    {φ : M →ₗ[R] N} (h : QIntertwines ρ σ φ) : φ ∘ₗ ρ.kinv = σ.kinv ∘ₗ φ := by
  refine LinearMap.ext fun x => ?_
  have := LinearMap.congr_fun h.k (ρ.kinv x)
  simp only [LinearMap.comp_apply, QRep.k_kinv_apply] at this ⊢
  rw [← σ.kinv_k_apply (φ (ρ.kinv x)), ← this]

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

omit hq in
lemma kPolyC_ne_zero {a b : 𝕜} (r : ℕ) (h : ∀ j < r, p ^ j * a - (q : 𝕜) ^ j * b ≠ 0) :
    kPolyC q a b r ≠ 0 := by
  induction r with
  | zero => simp [kPolyC]
  | succ r ih => exact mul_ne_zero (ih fun j hj => h j (by omega)) (h r (by omega))

namespace QRep

variable (ρ : QRep q W)

/-- A nonzero vector of an `e`-stable subspace has a nonzero multiple `eʲ x` killed by `e`. -/
lemma exists_ker_e_mem (S : Submodule 𝕜 W) (hS : ∀ x ∈ S, ρ.e x ∈ S) {x : W} (hx : x ∈ S)
    (hx0 : x ≠ 0) : ∃ y ∈ S, y ≠ 0 ∧ ρ.e y = 0 := by
  classical
  obtain ⟨n, hn⟩ := ρ.isNilpotent_e hq
  have hex : ∃ k, (ρ.e ^ k) x = 0 := ⟨n, by simp [hn]⟩
  have hk0 : Nat.find hex ≠ 0 := by
    intro h; have := Nat.find_spec hex; rw [h] at this; exact hx0 (by simpa using this)
  have hmem : ∀ j, (ρ.e ^ j) x ∈ S := by
    intro j; induction j with
    | zero => simpa using hx
    | succ j ih => rw [pow_succ', Module.End.mul_apply]; exact hS _ ih
  refine ⟨(ρ.e ^ (Nat.find hex - 1)) x, hmem _, Nat.find_min hex (by omega), ?_⟩
  rw [← Module.End.mul_apply, ← pow_succ', Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr hk0)]
  exact Nat.find_spec hex

/-- Every nonzero finite-dimensional module has a highest-weight vector, of weight `ε qⁿ` with
`ε = ±1` and `n ∈ ℕ` [kassel1995, Prop. VI.3.3]. -/
theorem exists_highest_weight [Nontrivial W] :
    ∃ w : W, ∃ n : ℕ, ∃ ε : 𝕜, (ε = 1 ∨ ε = -1) ∧ w ≠ 0 ∧ ρ.e w = 0 ∧
      ρ.k w = (ε * (q : 𝕜) ^ n) • w := by
  obtain ⟨x0, hx0⟩ := exists_ne (0 : W)
  obtain ⟨x, -, hx, hex⟩ := ρ.exists_ker_e_mem hq ⊤ (fun _ _ => trivial) trivial hx0
  obtain ⟨m, hm⟩ := ρ.isNilpotent_f hq
  have h1 := ρ.e_pow_f_pow m x hex
  rw [hm, LinearMap.zero_apply, map_zero, smul_zero, eq_comm, smul_eq_zero] at h1
  have hP := h1.resolve_left (qFact_ne_zero hq m)
  obtain ⟨j, -, y, hy, hey, hAy⟩ := ρ.exists_eigen_of_kPoly m x hx hex hP
  have h2 := congrArg ρ.k hAy
  simp only [kOp, LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, k_kinv_apply,
    map_zero] at h2
  have hqj : (q : 𝕜) ^ j * p ^ j = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  have hkk : ρ.k (ρ.k y) = ((q : 𝕜) ^ j * (q : 𝕜) ^ j) • y := by
    linear_combination (norm := module) ((q : 𝕜) ^ j) • h2 - hqj • ρ.k (ρ.k y)
  by_cases hz : ρ.k y + (q : 𝕜) ^ j • y = 0
  · refine ⟨y, j, -1, Or.inr rfl, hy, hey, ?_⟩
    linear_combination (norm := module) hz
  · refine ⟨ρ.k y + (q : 𝕜) ^ j • y, j, 1, Or.inl rfl, hz, ?_, ?_⟩
    · simp [e_k_apply, hey]
    · rw [map_add, map_smul, hkk]
      module

variable {ρ}

omit hq [FiniteDimensional 𝕜 W] in
lemma kinv_of_k {w : W} {n : ℕ} {ε : 𝕜} (hε : ε * ε = 1) (hk : ρ.k w = (ε * (q : 𝕜) ^ n) • w) :
    ρ.kinv w = (ε * p ^ n) • w := by
  have h0 : (ε * (q : 𝕜) ^ n) • ρ.kinv w = w := by rw [← map_smul, ← hk, kinv_k_apply]
  have hpq : p ^ n * (q : 𝕜) ^ n = 1 := by rw [← mul_pow, q.inv_mul, one_pow]
  linear_combination (norm := module) (ε * p ^ n) • h0 - (hε + ε * ε * hpq) • ρ.kinv w

theorem f_pow_succ_eq_zero {w : W} {n : ℕ} {ε : 𝕜} (hε : ε * ε = 1) (he : ρ.e w = 0)
    (hk : ρ.k w = (ε * (q : 𝕜) ^ n) • w) : (ρ.f ^ (n + 1)) w = 0 := by
  have hki := kinv_of_k hε hk
  set x := (ρ.f ^ (n + 1)) w with hxdef
  have hex : ρ.e x = 0 := by
    have h := ρ.e_f_pow_succ w he n
    rw [ρ.kOp_eigen hk hki, map_smul, smul_smul] at h
    have hc : qInt q (n + 1) * (p ^ n * (ε * (q : 𝕜) ^ n) - (q : 𝕜) ^ n * (ε * p ^ n)) = 0 := by
      ring
    rw [hc, zero_smul, smul_eq_zero] at h
    exact h.resolve_left (sub_inv_ne_zero hq)
  have hkx : ρ.k x = (p ^ (2 * (n + 1)) * (ε * (q : 𝕜) ^ n)) • x := by
    rw [hxdef, k_f_pow_apply, hk, map_smul, smul_smul]
  have hkix : ρ.kinv x = ((q : 𝕜) ^ (2 * (n + 1)) * (ε * p ^ n)) • x := by
    rw [hxdef, kinv_f_pow_apply, hki, map_smul, smul_smul]
  obtain ⟨m, hm⟩ := ρ.isNilpotent_f hq
  have h1 := ρ.e_pow_f_pow m x hex
  rw [hm, LinearMap.zero_apply, map_zero, smul_zero, ρ.kPoly_eigen hkx hkix, smul_smul,
    eq_comm, smul_eq_zero] at h1
  refine h1.resolve_left (mul_ne_zero (qFact_ne_zero hq m) (kPolyC_ne_zero m fun j _ => ?_))
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  have : p ^ j * (p ^ (2 * (n + 1)) * (ε * (q : 𝕜) ^ n)) -
      (q : 𝕜) ^ j * ((q : 𝕜) ^ (2 * (n + 1)) * (ε * p ^ n)) =
      ε * (p ^ (j + 2 * (n + 1)) * (q : 𝕜) ^ n - (q : 𝕜) ^ (j + 2 * (n + 1)) * p ^ n) := by ring
  rw [this]
  exact mul_ne_zero hε0 (sub_ne_zero.mpr (cross_ne hq (by omega)))


omit hq [FiniteDimensional 𝕜 W] in
lemma e_f_pow_succ_hw {w : W} {n : ℕ} {ε : 𝕜} (hε : ε * ε = 1) (he : ρ.e w = 0)
    (hk : ρ.k w = (ε * (q : 𝕜) ^ n) • w) (l : ℕ) :
    ((q : 𝕜) - p) • ρ.e ((ρ.f ^ (l + 1)) w) =
      (qInt q (l + 1) * (ε * (p ^ l * (q : 𝕜) ^ n - (q : 𝕜) ^ l * p ^ n))) • (ρ.f ^ l) w := by
  rw [ρ.e_f_pow_succ w he l, ρ.kOp_eigen hk (kinv_of_k hε hk), map_smul, smul_smul]
  congr 1; ring

omit [FiniteDimensional 𝕜 W] in
lemma f_pow_ne_zero {w : W} {n : ℕ} {ε : 𝕜} (hε : ε * ε = 1) (hw : w ≠ 0) (he : ρ.e w = 0)
    (hk : ρ.k w = (ε * (q : 𝕜) ^ n) • w) : ∀ l, l ≤ n → (ρ.f ^ l) w ≠ 0 := by
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  intro l
  induction l with
  | zero => intro _; simpa using hw
  | succ l ih =>
    intro hl h0
    have h := e_f_pow_succ_hw hε he hk l
    rw [h0, map_zero, smul_zero, eq_comm, smul_eq_zero] at h
    refine ih (by omega) (h.resolve_left ?_)
    exact mul_ne_zero (qInt_ne_zero hq (by omega))
      (mul_ne_zero hε0 (sub_ne_zero.mpr (cross_ne hq (by omega))))

omit hq [FiniteDimensional 𝕜 W] in
variable (ρ) in
/-- `v_l ↦ f^l w / [l]!`, the map `V_{ε,n} → W` generated by `w`. -/
noncomputable def hwMap (w : W) (n : ℕ) : (Fin (n + 1) → 𝕜) →ₗ[𝕜] W :=
  Fintype.linearCombination 𝕜 fun l : Fin (n + 1) => (qFact q l.val)⁻¹ • (ρ.f ^ l.val) w

omit hq [FiniteDimensional 𝕜 W] in
lemma hwMap_single (w : W) (n : ℕ) (l : Fin (n + 1)) :
    ρ.hwMap w n (Pi.single l 1) = (qFact q l.val)⁻¹ • (ρ.f ^ l.val) w := by
  simp [hwMap, Fintype.linearCombination_apply_single]

/-- A highest-weight vector `w` of weight `ε qⁿ` generates a map of modules `V_{ε,n} → W`. -/
theorem hwMap_intertwines {w : W} {n : ℕ} {ε : 𝕜} (hε : ε * ε = 1) (he : ρ.e w = 0)
    (hk : ρ.k w = (ε * (q : 𝕜) ^ n) • w) : QIntertwines (V q n hε) ρ (ρ.hwMap w n) := by
  have hf := f_pow_succ_eq_zero hq hε he hk
  have hpq : ∀ i : ℕ, p ^ i * (q : 𝕜) ^ i = 1 := fun i => by rw [← mul_pow, q.inv_mul, one_pow]
  refine ⟨?_, ?_, ?_⟩ <;> refine (Pi.basisFun 𝕜 (Fin (n + 1))).ext fun i => ?_ <;>
    simp only [Pi.basisFun_apply, LinearMap.comp_apply, V_e, V_f, V_k]
  · rw [eV_single]
    split_ifs with hi
    · obtain ⟨i, hin⟩ := i
      obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by simp at hi; omega⟩
      rw [map_smul, hwMap_single, hwMap_single, map_smul]
      simp only [Nat.add_sub_cancel]
      have hne := sub_inv_ne_zero hq
      have hE := e_f_pow_succ_hw hε he hk j
      have hE' : ρ.e ((ρ.f ^ (j + 1)) w) =
          (((q : 𝕜) - p)⁻¹ * (qInt q (j + 1) * (ε * (p ^ j * (q : 𝕜) ^ n - (q : 𝕜) ^ j * p ^ n)))) •
            (ρ.f ^ j) w := by
        rw [← smul_smul, ← hE, smul_smul, inv_mul_cancel₀ hne, one_smul]
      rw [hE', smul_smul, smul_smul]
      congr 1
      obtain ⟨m, rfl⟩ : ∃ m, n = j + 1 + m := ⟨n - (j + 1), by omega⟩
      have hm : j + 1 + m - (j + 1) + 1 = m + 1 := by omega
      have hc : p ^ j * (q : 𝕜) ^ (j + 1 + m) - (q : 𝕜) ^ j * p ^ (j + 1 + m) =
          ((q : 𝕜) - p) * qInt q (m + 1) := by
        rw [sub_mul_qInt, show j + 1 + m = j + (m + 1) by omega, pow_add, pow_add]
        linear_combination ((q : 𝕜) ^ (m + 1) - p ^ (m + 1)) * hpq j
      rw [hm, hc, qFact]
      have h1 : (qInt q (j + 1))⁻¹ * qInt q (j + 1) = 1 :=
        inv_mul_cancel₀ (qInt_ne_zero hq (by omega))
      have h2 : ((q : 𝕜) - p)⁻¹ * ((q : 𝕜) - p) = 1 := inv_mul_cancel₀ hne
      rw [mul_inv]
      linear_combination -(ε * qInt q (m + 1) * (qFact q j)⁻¹ * ((q : 𝕜) - p)⁻¹ *
        ((q : 𝕜) - p)) * h1 - (ε * qInt q (m + 1) * (qFact q j)⁻¹) * h2
    · obtain ⟨i, hin⟩ := i
      have : i = 0 := by simp at hi; omega
      subst this
      simp [hwMap_single, he]
  · rw [fV_single]
    split_ifs with hi
    · rw [map_smul, hwMap_single, hwMap_single, map_smul, smul_smul, ← Module.End.mul_apply,
        ← pow_succ']
      congr 1
      simp only [qFact, mul_inv]
      rw [← mul_assoc, mul_inv_cancel₀ (qInt_ne_zero hq (by omega)), one_mul]
    · have : i.val = n := by omega
      rw [map_zero, hwMap_single, map_smul, ← Module.End.mul_apply, ← pow_succ', this, hf,
        smul_zero]
  · rw [kV_single, map_smul, hwMap_single, map_smul, k_f_pow_apply, hk, map_smul, smul_smul,
      smul_smul, smul_smul]
    congr 1
    obtain ⟨i, hin⟩ := i
    obtain ⟨m, rfl⟩ : ∃ m, n = i + m := ⟨n - i, by omega⟩
    simp only [Nat.add_sub_cancel_left]
    rw [pow_add]
    linear_combination (-(ε * (q : 𝕜) ^ m * p ^ i * (qFact q i)⁻¹)) * hpq i

omit [FiniteDimensional 𝕜 W] in
lemma pinv_pow_ne_pow {a b : ℕ} (hab : a ≠ b) : p ^ a ≠ p ^ b := by
  intro h
  apply pow_ne_pow hq (Ne.symm hab)
  have ha : (q : 𝕜) ^ a * p ^ a = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  have hb : (q : 𝕜) ^ b * p ^ b = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  linear_combination ((q : 𝕜) ^ a * (q : 𝕜) ^ b) * h - (q : 𝕜) ^ b * ha + (q : 𝕜) ^ a * hb

omit [FiniteDimensional 𝕜 W] in
/-- The map `V_{ε,n} → W` generated by a highest-weight vector is injective. -/
theorem hwMap_injective {w : W} {n : ℕ} {ε : 𝕜} (hε : ε * ε = 1) (hw : w ≠ 0)
    (he : ρ.e w = 0) (hk : ρ.k w = (ε * (q : 𝕜) ^ n) • w) : Function.Injective (ρ.hwMap w n) := by
  classical
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro c hc
  rw [LinearMap.mem_ker, hwMap, Fintype.linearCombination_apply] at hc
  funext l
  have h0 := Sl2Mod.eq_zero_of_sum_eigen ρ.k
    (fun l : Fin (n + 1) => p ^ (2 * l.val) * (ε * (q : 𝕜) ^ n)) Finset.univ
    (fun a _ b _ hab => by
      refine Ne.isUnit ?_
      rw [← sub_mul]
      exact mul_ne_zero (sub_ne_zero.mpr (pinv_pow_ne_pow hq fun h => hab (Fin.ext (by omega))))
        (mul_ne_zero hε0 (pow_ne_zero _ q.ne_zero)))
    (fun l => c l • (qFact q l.val)⁻¹ • (ρ.f ^ l.val) w)
    (fun l _ => by
      simp only [map_smul, k_f_pow_apply, hk, smul_smul]
      congr 1; ring)
    hc l (Finset.mem_univ _)
  rw [smul_eq_zero, smul_eq_zero] at h0
  rcases h0 with h0 | h0 | h0
  · exact h0
  · exact absurd h0 (inv_ne_zero (qFact_ne_zero hq _))
  · exact absurd h0 (f_pow_ne_zero hq hε hw he hk l (by omega))

omit hq [FiniteDimensional 𝕜 W] in
lemma hwMap_mem {S : Submodule 𝕜 W} (hS : ρ.Stable S) {w : W} (hw : w ∈ S) (n : ℕ)
    (c : Fin (n + 1) → 𝕜) : ρ.hwMap w n c ∈ S := by
  rw [hwMap, Fintype.linearCombination_apply]
  refine Submodule.sum_mem _ fun l _ => S.smul_mem _ (S.smul_mem _ ?_)
  induction l.val with
  | zero => simpa using hw
  | succ j ih => rw [pow_succ', Module.End.mul_apply]; exact (hS _ ih).2.1

variable (ρ)

/-- **Classification for `q` not a root of unity** [kassel1995, Th. VI.3.5]: a simple
finite-dimensional `U_q(sl₂)`-module is isomorphic to `V_{ε,n}` with `ε = ±1` and `n + 1` its
dimension. -/
theorem exists_iso_of_isSimple (hs : ρ.IsSimple) :
    ∃ n : ℕ, ∃ ε : 𝕜, ∃ hε : ε * ε = 1, (ε = 1 ∨ ε = -1) ∧ Module.finrank 𝕜 W = n + 1 ∧
      ∃ φ : (Fin (n + 1) → 𝕜) ≃ₗ[𝕜] W, QIntertwines (V q n hε) ρ φ.toLinearMap := by
  haveI := hs.1
  obtain ⟨w, n, ε, hε1, hw, he, hk⟩ := ρ.exists_highest_weight hq
  have hε : ε * ε = 1 := by rcases hε1 with rfl | rfl <;> norm_num
  have hint := hwMap_intertwines hq hε he hk
  have hinj := hwMap_injective hq hε hw he hk
  have hrange : LinearMap.range (ρ.hwMap w n) = ⊤ := by
    refine (hs.2 _ ?_).resolve_left ?_
    · rintro _ ⟨c, rfl⟩
      exact ⟨⟨_, LinearMap.congr_fun hint.e c⟩, ⟨_, LinearMap.congr_fun hint.f c⟩,
        ⟨_, LinearMap.congr_fun hint.k c⟩, ⟨_, LinearMap.congr_fun hint.kinv c⟩⟩
    · intro h0
      have : ρ.hwMap w n (Pi.single 0 1) ∈ LinearMap.range (ρ.hwMap w n) := ⟨_, rfl⟩
      rw [h0, Submodule.mem_bot, hwMap_single] at this
      simp [qFact] at this
      exact hw this
  let φ := LinearEquiv.ofBijective (ρ.hwMap w n) ⟨hinj, LinearMap.range_eq_top.mp hrange⟩
  refine ⟨n, ε, hε, hε1, ?_, φ, hint⟩
  rw [← φ.finrank_eq, Module.finrank_fin_fun]

end QRep

omit [FiniteDimensional 𝕜 W] in
/-- Each `V_{ε,n}` is simple [kassel1995, Th. VI.3.5]. -/
theorem isSimple_V (n : ℕ) {ε : 𝕜} (hε : ε * ε = 1) : (V q n hε).IsSimple := by
  classical
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  refine ⟨inferInstance, fun S hS => or_iff_not_imp_left.mpr fun hne => ?_⟩
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  obtain ⟨y, hy, hy0, hey⟩ :=
    (V q n hε).exists_ker_e_mem hq S (fun z hz => (hS z hz).1) hx hx0
  have hyi : ∀ i : Fin (n + 1), 0 < i.val → y i = 0 := by
    intro i hi
    have := congrFun hey ⟨i.val - 1, by omega⟩
    rw [V_e, eV_apply, dif_pos (show i.val - 1 < n by omega)] at this
    simp only [Pi.zero_apply, mul_eq_zero] at this
    rcases this with (h | h) | h
    · exact absurd h hε0
    · exact absurd h (qInt_ne_zero hq (by omega))
    · simpa [Nat.sub_add_cancel hi] using h
  have hy_eq : y = y 0 • (Pi.single 0 1 : Fin (n + 1) → 𝕜) := by
    funext i
    by_cases hi : i = 0
    · subst hi; simp
    · simp [hi, hyi i (Nat.pos_of_ne_zero (fun h => hi (Fin.ext h)))]
  have hy00 : y 0 ≠ 0 := by intro h; apply hy0; rw [hy_eq, h, zero_smul]
  have hv0 : (Pi.single 0 1 : Fin (n + 1) → 𝕜) ∈ S := by
    have h1 : (y 0)⁻¹ • y = Pi.single 0 1 := by
      rw [congrArg ((y 0)⁻¹ • ·) hy_eq, smul_smul, inv_mul_cancel₀ hy00, one_smul]
    rw [← h1]; exact S.smul_mem _ hy
  have he0 : (V q n hε).e (Pi.single 0 1) = 0 := by
    rw [V_e, eV_single]; simp
  have hk0 : (V q n hε).k (Pi.single 0 1) =
      (ε * (q : 𝕜) ^ n) • (Pi.single 0 1 : Fin (n + 1) → 𝕜) := by
    rw [V_k, kV_single]; simp
  have hinj := (V q n hε).hwMap_injective hq hε (by simp [funext_iff, Pi.single_apply]) he0 hk0
  have hsurj := LinearMap.injective_iff_surjective.mp hinj
  rw [eq_top_iff]
  intro z _
  obtain ⟨c, rfl⟩ := hsurj z
  exact (V q n hε).hwMap_mem hS hv0 n c

end Field


end UqSl2Mod
