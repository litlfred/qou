import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# `U_q(sl₂)`-modules over a commutative ring: quantum integers and the modules `V_{ε,n}`

For a unit `q` of a commutative ring `R`, write `q⁻¹` for its inverse. A `U_q(sl₂)`-module
structure on an `R`-module `M` (`UqSl2Mod.QRep q M`) is four endomorphisms `e, f, k, k⁻¹` with

    k k⁻¹ = k⁻¹ k = 1,   k e = q² e k,   q² k f = f k,   (q − q⁻¹)(e f − f e) = k − k⁻¹ .

Over a field in which `q² ≠ 1` the last relation is Kassel's `[e, f] = (k − k⁻¹)/(q − q⁻¹)`
[kassel1995, Def. VI.1.1]; the form with no division is the ring-first one.

The quantum integers are `[n] = qⁿ⁻¹ + qⁿ⁻³ + ⋯ + q¹⁻ⁿ` (`UqSl2Mod.qInt`), so that
`(q − q⁻¹)[n] = qⁿ − q⁻ⁿ`.

`UqSl2Mod.V q ε hε n`, for `ε² = 1`, is the module `V_{ε,n}` of [kassel1995, Th. VI.3.5] on
`Fin (n+1) → R`: with `v_i` the `i`-th coordinate vector,

    k v_i = ε q^{n−2i} v_i,   f v_i = [i+1] v_{i+1},   e v_i = ε [n−i+1] v_{i−1}.

No field, no division, no matrices.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI
-/

namespace UqSl2Mod

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The quantum integer `[n] = qⁿ⁻¹ + qⁿ⁻³ + ⋯ + q¹⁻ⁿ`, by `[n+1] = qⁿ + q⁻¹ [n]`. -/
def qInt : ℕ → R
  | 0 => 0
  | n + 1 => (q : R) ^ n + ((q⁻¹ : Rˣ) : R) * qInt n

@[simp] lemma qInt_zero : qInt q 0 = 0 := rfl

lemma qInt_succ (n : ℕ) : qInt q (n + 1) = (q : R) ^ n + ((q⁻¹ : Rˣ) : R) * qInt q n := rfl

@[simp] lemma qInt_one : qInt q 1 = 1 := by simp [qInt_succ]

/-- `[n+1] = q⁻ⁿ + q [n]`. -/
lemma qInt_succ' (n : ℕ) : qInt q (n + 1) = ((q⁻¹ : Rˣ) : R) ^ n + (q : R) * qInt q n := by
  induction n with
  | zero => simp [qInt_succ]
  | succ n ih =>
    rw [qInt_succ q (n + 1)]
    conv_lhs => rw [ih]
    conv_rhs => rw [qInt_succ]
    ring

/-- `(q − q⁻¹)[n] = qⁿ − q⁻ⁿ`. -/
lemma sub_mul_qInt (n : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q n = (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [qInt_succ]
    linear_combination ((q⁻¹ : Rˣ) : R) * ih

/-- `(q − q⁻¹)([a+1][b] − [a][b+1]) = q⁻ᵃ qᵇ − qᵃ q⁻ᵇ`: the commutator `[e, f]` on `V_{ε,n}`. -/
lemma sub_mul_qInt_cross (a b : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * (qInt q (a + 1) * qInt q b - qInt q a * qInt q (b + 1)) =
      ((q⁻¹ : Rˣ) : R) ^ a * (q : R) ^ b - (q : R) ^ a * ((q⁻¹ : Rˣ) : R) ^ b := by
  induction a with
  | zero => simpa using sub_mul_qInt q b
  | succ a ih =>
    have h1 := sub_mul_qInt q b
    have h2 := sub_mul_qInt q (b + 1)
    have e1 := qInt_succ q (a + 1)
    have e2 := qInt_succ q a
    linear_combination ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q b * e1 -
      ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q (b + 1) * e2 + ((q⁻¹ : Rˣ) : R) * ih +
      (q : R) ^ (a + 1) * h1 - (q : R) ^ a * h2

/-- A `U_q(sl₂)`-module structure on `M`. -/
structure QRep (M : Type*) [AddCommGroup M] [Module R M] where
  /-- The raising operator. -/
  e : Module.End R M
  /-- The lowering operator. -/
  f : Module.End R M
  /-- The group-like generator `K`. -/
  k : Module.End R M
  /-- Its inverse `K⁻¹`. -/
  kinv : Module.End R M
  k_kinv : k * kinv = 1
  kinv_k : kinv * k = 1
  ke : k * e = (q : R) ^ 2 • (e * k)
  kf : (q : R) ^ 2 • (k * f) = f * k
  ef : ((q : R) - ((q⁻¹ : Rˣ) : R)) • (e * f - f * e) = k - kinv

/-- `U_q(sl₂)`-module maps. -/
structure QIntertwines {q : Rˣ} {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N]
    [Module R N] (ρ : QRep q M) (σ : QRep q N) (φ : M →ₗ[R] N) : Prop where
  e : φ ∘ₗ ρ.e = σ.e ∘ₗ φ
  f : φ ∘ₗ ρ.f = σ.f ∘ₗ φ
  k : φ ∘ₗ ρ.k = σ.k ∘ₗ φ

/-! ### The modules `V_{ε,n}` -/

section V

variable (ε : R) (n : ℕ)

/-- `(k v)_i = ε q^{n−i} q^{−i} v_i`. -/
def kV : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i => (ε * (q : R) ^ (n - i.val) * ((q⁻¹ : Rˣ) : R) ^ i.val) • LinearMap.proj i

/-- `(k⁻¹ v)_i = ε q^{−(n−i)} q^{i} v_i`. -/
def kinvV : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i => (ε * ((q⁻¹ : Rˣ) : R) ^ (n - i.val) * (q : R) ^ i.val) • LinearMap.proj i

/-- `(f v)_i = [i] v_{i−1}`, so `f v_i = [i+1] v_{i+1}`. -/
def fV : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i =>
    if hi : 0 < i.val then qInt q i.val • LinearMap.proj ⟨i.val - 1, by omega⟩ else 0

/-- `(e v)_i = ε [n−i] v_{i+1}`, so `e v_i = ε [n−i+1] v_{i−1}`. -/
def eV : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i =>
    if hi : i.val < n then (ε * qInt q (n - i.val)) • LinearMap.proj ⟨i.val + 1, by omega⟩ else 0

lemma kV_apply (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    kV q ε n v i = ε * (q : R) ^ (n - i.val) * ((q⁻¹ : Rˣ) : R) ^ i.val * v i := by
  simp [kV]

lemma kinvV_apply (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    kinvV q ε n v i = ε * ((q⁻¹ : Rˣ) : R) ^ (n - i.val) * (q : R) ^ i.val * v i := by
  simp [kinvV]

lemma fV_apply (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    fV q n v i = if hi : 0 < i.val then qInt q i.val * v ⟨i.val - 1, by omega⟩ else 0 := by
  simp only [fV, LinearMap.pi_apply]; split_ifs <;> simp

lemma eV_apply (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    eV q ε n v i = if hi : i.val < n then ε * qInt q (n - i.val) * v ⟨i.val + 1, by omega⟩
      else 0 := by
  unfold eV; split_ifs <;> simp [*]

lemma kV_single (i : Fin (n + 1)) :
    kV q ε n (Pi.single i 1) = (ε * (q : R) ^ (n - i.val) * ((q⁻¹ : Rˣ) : R) ^ i.val) •
      (Pi.single i 1 : Fin (n + 1) → R) := by
  funext j
  simp only [kV_apply, Pi.single_apply, Pi.smul_apply, smul_eq_mul]
  split_ifs with h <;> simp [h]

lemma fV_single (i : Fin (n + 1)) :
    fV q n (Pi.single i 1) =
      if h : i.val < n then qInt q (i.val + 1) •
        (Pi.single ⟨i.val + 1, by omega⟩ 1 : Fin (n + 1) → R) else 0 := by
  funext j
  obtain ⟨i, hi⟩ := i; obtain ⟨j, hj⟩ := j
  simp only [fV_apply, dite_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Pi.single_apply,
    Fin.mk.injEq]
  split_ifs <;> simp_all <;> omega

lemma eV_single (i : Fin (n + 1)) :
    eV q ε n (Pi.single i 1) =
      if h : 0 < i.val then (ε * qInt q (n - i.val + 1)) •
        (Pi.single ⟨i.val - 1, by omega⟩ 1 : Fin (n + 1) → R) else 0 := by
  funext j
  obtain ⟨i, hi⟩ := i; obtain ⟨j, hj⟩ := j
  simp only [eV_apply, dite_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Pi.single_apply,
    Fin.mk.injEq]
  split_ifs <;> simp_all <;> first | omega | (congr 2; omega)

variable {ε}

/-- The module `V_{ε,n}` of [kassel1995, Th. VI.3.5], for `ε² = 1`. -/
def V (hε : ε * ε = 1) : QRep q (Fin (n + 1) → R) where
  e := eV q ε n
  f := fV q n
  k := kV q ε n
  kinv := kinvV q ε n
  k_kinv := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp only [Module.End.mul_apply, kV_apply, kinvV_apply, Module.End.one_apply]
    have h1 : (q : R) ^ (n - i.val) * ((q⁻¹ : Rˣ) : R) ^ (n - i.val) = 1 := by
      rw [← mul_pow, q.mul_inv, one_pow]
    have h2 : ((q⁻¹ : Rˣ) : R) ^ i.val * (q : R) ^ i.val = 1 := by
      rw [← mul_pow, q.inv_mul, one_pow]
    linear_combination (v i) * hε + ε * ε * (((q⁻¹ : Rˣ) : R) ^ i.val * (q : R) ^ i.val) *
      (v i) * h1 + ε * ε * (v i) * h2
  kinv_k := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp only [Module.End.mul_apply, kV_apply, kinvV_apply, Module.End.one_apply]
    have h1 : (q : R) ^ (n - i.val) * ((q⁻¹ : Rˣ) : R) ^ (n - i.val) = 1 := by
      rw [← mul_pow, q.mul_inv, one_pow]
    have h2 : ((q⁻¹ : Rˣ) : R) ^ i.val * (q : R) ^ i.val = 1 := by
      rw [← mul_pow, q.inv_mul, one_pow]
    linear_combination (v i) * hε + ε * ε * (((q⁻¹ : Rˣ) : R) ^ i.val * (q : R) ^ i.val) *
      (v i) * h1 + ε * ε * (v i) * h2
  ke := by
    have hqp : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    refine LinearMap.ext fun v => funext fun i => ?_
    obtain ⟨i, hi⟩ := i
    simp only [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, kV_apply,
      eV_apply]
    split_ifs with h
    · obtain ⟨m, hm⟩ : ∃ m, n - i = m + 1 := ⟨n - i - 1, by omega⟩
      have hm' : n - (i + 1) = m := by omega
      rw [hm, hm']
      linear_combination -(ε * ε * qInt q (m + 1) * v ⟨i + 1, by omega⟩ * (q : R) ^ (m + 1) *
        ((q⁻¹ : Rˣ) : R) ^ i) * hqp
    · simp
  kf := by
    have hqp : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    refine LinearMap.ext fun v => funext fun i => ?_
    obtain ⟨i, hi⟩ := i
    simp only [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, kV_apply,
      fV_apply]
    split_ifs with h
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      obtain ⟨m, hm⟩ : ∃ m, n - j = m + 1 := ⟨n - j - 1, by omega⟩
      have hm' : n - (j + 1) = m := by omega
      simp only [Nat.add_sub_cancel, hm, hm']
      linear_combination (ε * qInt q (j + 1) * v ⟨j, by omega⟩ * (q : R) ^ (m + 1) *
        ((q⁻¹ : Rˣ) : R) ^ j) * hqp
    · simp
  ef := by
    refine LinearMap.ext fun v => funext fun i => ?_
    obtain ⟨i, hi⟩ := i
    simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.sub_apply, Pi.smul_apply,
      Pi.sub_apply, smul_eq_mul, kV_apply, kinvV_apply, eV_apply, fV_apply]
    obtain ⟨b, hb⟩ : ∃ b, n - i = b := ⟨_, rfl⟩
    have hc := sub_mul_qInt_cross q i b
    split_ifs with h1 h2 h3 h3 <;> (try (exfalso; omega))
    · have hb1 : n - (i - 1) = b + 1 := by omega
      have hv : ∀ h, v ⟨i - 1 + 1, h⟩ = v ⟨i, hi⟩ := fun _ => congrArg v (Fin.ext (by simp; omega))
      simp only [Nat.add_sub_cancel, hb, hb1, hv]
      linear_combination ε * v ⟨i, hi⟩ * hc
    · obtain rfl : i = 0 := by omega
      simp only [Nat.add_sub_cancel, hb, qInt_zero] at hc ⊢
      linear_combination ε * v ⟨0, hi⟩ * hc
    · obtain rfl : b = 0 := by omega
      have hb1 : n - (i - 1) = 1 := by omega
      have hv : ∀ h, v ⟨i - 1 + 1, h⟩ = v ⟨i, hi⟩ := fun _ => congrArg v (Fin.ext (by simp; omega))
      simp only [hb, hb1, hv, qInt_zero] at hc ⊢
      linear_combination ε * v ⟨i, hi⟩ * hc
    · obtain rfl : i = 0 := by omega
      obtain rfl : n = 0 := by omega
      simp

@[simp] lemma V_e (hε : ε * ε = 1) : (V q n hε).e = eV q ε n := rfl
@[simp] lemma V_f (hε : ε * ε = 1) : (V q n hε).f = fV q n := rfl
@[simp] lemma V_k (hε : ε * ε = 1) : (V q n hε).k = kV q ε n := rfl
@[simp] lemma V_kinv (hε : ε * ε = 1) : (V q n hε).kinv = kinvV q ε n := rfl

end V

end UqSl2Mod
