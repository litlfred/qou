import MathlibExt.ModularBranching.AffineAction
import Mathlib.Tactic.NoncommRing

/-!
# The additive Jucys–Murphy elements give an action of the affine Hecke algebra

Let `T 0, …, T (n - 2)` satisfy the braid relations and `T j ^ 2 = (q - 1) T j + q` in an algebra
over a commutative ring, with `u q = 1`. The additive Jucys–Murphy elements are `L 0 = 0` and
`L (l + 1) = u (T l * L l * T l + T l)`. On every module they satisfy, with the `T j`, the relations
of the affine Hecke algebra (`isAffine_jm`).

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Proposition 3.26
-/

set_option autoImplicit false

namespace ModularBranching

open Module

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The relations of the Hecke algebra of the symmetric group on `n` strands. -/
structure IsHecke (q : R) (n : ℕ) (T : ℕ → A) : Prop where
  quad : ∀ j, j + 1 < n → T j * T j = (q - 1) • T j + q • 1
  braid : ∀ j, j + 2 < n → T j * T (j + 1) * T j = T (j + 1) * T j * T (j + 1)
  far : ∀ i j, i + 1 < j → j + 1 < n → T i * T j = T j * T i

/-- The additive Jucys–Murphy elements. -/
def jm (u : R) (T : ℕ → A) : ℕ → A
  | 0 => 0
  | l + 1 => u • (T l * jm u T l * T l + T l)

variable {q u : R} {n : ℕ} {T : ℕ → A}

namespace IsHecke

/-- An element that commutes with the generators below `l` commutes with `jm u T l`. -/
theorem commute_jm_of {a : A} : ∀ {l : ℕ}, (∀ i < l, a * T i = T i * a) →
    a * jm u T l = jm u T l * a
  | 0, _ => by simp [jm]
  | l + 1, h => by
    have h1 := commute_jm_of fun i hi => h i (Nat.lt_succ_of_lt hi)
    have h2 := h l l.lt_succ_self
    have h3 : a * (T l * jm u T l * T l) = T l * jm u T l * T l * a := by
      calc a * (T l * jm u T l * T l) = a * T l * jm u T l * T l := by noncomm_ring
        _ = T l * (a * jm u T l) * T l := by rw [h2]; noncomm_ring
        _ = T l * jm u T l * (a * T l) := by rw [h1]; noncomm_ring
        _ = _ := by rw [h2]; noncomm_ring
    rw [jm, mul_smul_comm, smul_mul_assoc, mul_add, add_mul, h3, h2]

theorem T_jm_low (H : IsHecke q n T) {j l : ℕ} (hj : j + 1 < n) (hl : l < j) :
    T j * jm u T l = jm u T l * T j :=
  commute_jm_of fun i hi => (H.far i j (by omega) hj).symm

theorem T_mul_jm_succ (H : IsHecke q n T) (hu : u * q = 1) {j : ℕ} (hj : j + 1 < n) :
    T j * jm u T (j + 1) = (q - 1) • jm u T (j + 1) + jm u T j * T j + 1 := by
  have h : T j * jm u T (j + 1) = u • (T j * T j * jm u T j * T j + T j * T j) := by
    rw [jm, mul_smul_comm]; congr 1; noncomm_ring
  rw [h, H.quad j hj, jm]
  simp only [add_mul, smul_mul_assoc, one_mul, smul_add, smul_smul, hu, one_smul,
    mul_comm (q - 1) u]
  abel

theorem jm_succ_mul_T (H : IsHecke q n T) (hu : u * q = 1) {j : ℕ} (hj : j + 1 < n) :
    jm u T (j + 1) * T j = (q - 1) • jm u T (j + 1) + T j * jm u T j + 1 := by
  have h : jm u T (j + 1) * T j = u • (T j * jm u T j * (T j * T j) + T j * T j) := by
    rw [jm, smul_mul_assoc]; congr 1; noncomm_ring
  rw [h, H.quad j hj, jm]
  simp only [mul_add, mul_smul_comm, mul_one, smul_add, smul_smul, hu, one_smul,
    mul_comm (q - 1) u]
  abel

theorem T_jm_two (H : IsHecke q n T) (hu : u * q = 1) {j : ℕ} (hj : j + 2 < n) :
    T j * jm u T (j + 2) = jm u T (j + 2) * T j := by
  have hb := H.braid j hj
  have hq := H.quad j (by omega)
  have hc := H.T_jm_low (u := u) hj j.lt_succ_self
  set a := T j
  set b := T (j + 1)
  set x := jm u T j
  have e1 : a * (b * (a * x * a) * b) = b * (a * x * a) * b * a := by
    calc a * (b * (a * x * a) * b) = a * b * a * (x * a * b) := by noncomm_ring
      _ = b * a * (b * x) * a * b := by rw [hb]; noncomm_ring
      _ = b * a * x * (b * a * b) := by rw [hc]; noncomm_ring
      _ = _ := by rw [← hb]; noncomm_ring
  have e2 : a * (b * a * b) = (q - 1) • (a * b * a) + q • (b * a) := by
    rw [← hb, show a * (a * b * a) = a * a * (b * a) by noncomm_ring, hq, add_mul, smul_mul_assoc,
      smul_mul_assoc, one_mul, mul_assoc]
  have e3 : b * a * b * a = (q - 1) • (a * b * a) + q • (a * b) := by
    rw [← hb, show a * b * a * a = a * b * (a * a) by noncomm_ring, hq, mul_add, mul_smul_comm,
      mul_smul_comm, mul_one]
  have hu2 : u * (u * q) = u := by rw [hu, mul_one]
  have hx : jm u T (j + 2) = u • (b * (u • (a * x * a + a)) * b + b) := rfl
  have e4 : jm u T (j + 2)
      = (u * u) • (b * (a * x * a) * b) + (u * u) • (b * a * b) + u • b := by
    rw [hx, mul_smul_comm, smul_mul_assoc, smul_add, smul_smul, mul_add, add_mul, smul_add]
  rw [e4]
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc]
  rw [e1, e2, e3]
  simp only [smul_add, smul_smul, mul_assoc u u q, hu2]
  abel

theorem T_jm_high (H : IsHecke q n T) (hu : u * q = 1) {j : ℕ} (d : ℕ) (hd : j + 2 + d < n) :
    T j * jm u T (j + 2 + d) = jm u T (j + 2 + d) * T j := by
  induction d with
  | zero => exact H.T_jm_two hu hd
  | succ d ih =>
    have h1 := ih (by omega)
    have h2 := H.far j (j + 2 + d) (by omega) (by omega)
    rw [← Nat.add_assoc, jm, mul_smul_comm, smul_mul_assoc, mul_add, add_mul, h2]
    congr 2
    calc _ = T j * T (j + 2 + d) * jm u T (j + 2 + d) * T (j + 2 + d) := by noncomm_ring
      _ = T (j + 2 + d) * (T j * jm u T (j + 2 + d)) * T (j + 2 + d) := by rw [h2]; noncomm_ring
      _ = T (j + 2 + d) * jm u T (j + 2 + d) * (T j * T (j + 2 + d)) := by rw [h1]; noncomm_ring
      _ = _ := by rw [h2]; noncomm_ring

theorem T_jm_far (H : IsHecke q n T) (hu : u * q = 1) {j l : ℕ} (hj : j + 1 < n) (hl : l < n)
    (h1 : l ≠ j) (h2 : l ≠ j + 1) : T j * jm u T l = jm u T l * T j := by
  rcases Nat.lt_or_ge l j with h | h
  · exact H.T_jm_low hj h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (show j + 2 ≤ l by omega)
    exact H.T_jm_high hu d hl

theorem jm_comm (H : IsHecke q n T) (hu : u * q = 1) {i l : ℕ} (hi : i < n) (hl : l < n) :
    jm u T i * jm u T l = jm u T l * jm u T i := by
  have key : ∀ {i l : ℕ}, i < l → l < n → jm u T i * jm u T l = jm u T l * jm u T i :=
    fun {i l} h hl => (commute_jm_of fun j hj =>
      (H.T_jm_far hu (by omega) hl (by omega) (by omega)).symm).symm
  rcases lt_trichotomy i l with h | rfl | h
  · exact key h hl
  · rfl
  · exact (key h hi).symm

variable {M : Type*} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]

/-- The action of an element of the algebra on a module, linear over the base ring. -/
def act (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A] (M : Type*) [AddCommGroup M]
    [Module R M] [Module A M] [IsScalarTower R A M] (a : A) : End R M where
  toFun v := a • v
  map_add' := smul_add a
  map_smul' r v := by
    rw [← algebraMap_smul A r v, smul_smul, ← Algebra.commutes, mul_smul, algebraMap_smul,
      RingHom.id_apply]

@[simp] theorem act_apply (a : A) (v : M) : act R M a v = a • v := rfl

/-- **Every module of the Hecke algebra is one of the affine Hecke algebra**, through the additive
Jucys–Murphy elements. -/
theorem isAffine_jm (H : IsHecke q n T) (hu : u * q = 1) :
    IsAffine q n (fun j => act R M (T j)) (fun l => act R M (jm u T l)) where
  quad j hj v := by
    simp only [act_apply, smul_smul, H.quad j hj, add_smul, smul_assoc, one_smul]
  braid j hj v := by
    simp only [act_apply, smul_smul]
    rw [← mul_assoc, H.braid j hj, mul_assoc]
  far i j hi hj v := by simp only [act_apply, smul_smul, H.far i j hi hj]
  xx i hi j hj v := by simp only [act_apply, smul_smul, H.jm_comm hu hi hj]
  Tx_far j l hj hl h1 h2 v := by simp only [act_apply, smul_smul, H.T_jm_far hu hj hl h1 h2]
  Tx j hj v := by
    simp only [act_apply, smul_smul, H.jm_succ_mul_T hu hj, add_smul, smul_assoc, one_smul]
    abel
  Tx' j hj v := by
    simp only [act_apply, smul_smul, H.T_mul_jm_succ hu hj, add_smul, smul_assoc, one_smul]
    abel

end IsHecke

end ModularBranching
