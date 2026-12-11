import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Tactic

/-!
# The `q`-Casimir of `U_q(sl₂)` over a ring: centrality and its value on `V_j`

Owner ruling 2026-12-11 ("Formalise now"), block `prop:q-casimir-exists`. The block-local Lean
(`QOU.UqSl2.Uq.casimir_central`) proves centrality over a **field**, drops the constant shift,
and does not touch the simple modules. This module proves the statement as written:

* Ground ring: any commutative ring `R`, with `q` a unit (`q * qi = 1`) and `q − q⁻¹`
  invertible (`d * (q − qi) = 1`). No field, no division.
* `Uq R q qi d` is `U_q(sl₂)` presented by generators `E, F, K, K'` and the relations
  `KK' = K'K = 1`, `KE = q²EK`, `KF = q⁻²FK`, `EF − FE = (K − K')/(q − q⁻¹)`.
* `Uq.casimir_central`: `C_q = FE + (qK + q⁻¹K' − (q + q⁻¹))/(q − q⁻¹)²`, with the constant
  shift, commutes with every element.
* `Vrep u d n : Uq R q q⁻¹ d →ₐ[R] End(R^{n+1})` is the spin-`j = n/2` module `V_j`
  (basis `v_0, …, v_n`, `K v_i = q^{n−2i} v_i`, `E v_i = [i] v_{i−1}`, `F v_i = [n−i] v_{i+1}`),
  built by checking the relations on explicit operators.
* `Vrep_casimir`: `C_q` acts on `V_j` as the scalar
  `Λ_n = (q^{n+1} + q^{−n−1} − q − q⁻¹)/(q − q⁻¹)²`;
  `casimirEigen_even`: for integer `j = m` this is `[m]_q [m+1]_q`;
  `casimirEigen_halfInt`: for every `n`, given a square root `s` of `q`, it is
  `[j]_q [j+1]_q` with `[x]_q = (s^{2x} − s^{−2x})/(q − q⁻¹)`.

Not proved here: that every simple module (of type 1, finite rank) is isomorphic to some
`V_j`, and that `V_j` is simple for generic `q`. These are the standard classification
(Kassel, *Quantum Groups*, §VI.3–VI.4); the block's statement is read on the standard
modules `V_j`, which is what the proof uses.

-- Ref: [kassel1995] Quantum Groups (Springer GTM 155), §VI.4
-/

namespace QOU.BraidsAndKnots.QCasimirRing

section Abstract
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

structure UqRels (q qi d : R) (E F K K' : A) : Prop where
  kk' : K * K' = 1
  k'k : K' * K = 1
  ke : K * E = (q ^ 2) • (E * K)
  kf : K * F = (qi ^ 2) • (F * K)
  ef : E * F = F * E + d • (K - K')

def qCasimir (q qi d : R) (E F K K' : A) : A :=
  F * E + (d ^ 2) • (q • K + qi • K' - (q + qi) • (1 : A))

namespace UqRels
variable {q qi d : R} {E F K K' : A}

theorem k'e (h : UqRels q qi d E F K K') (hqi : q * qi = 1) : K' * E = (qi ^ 2) • (E * K') := by
  have ek : E * K = (qi ^ 2) • (K * E) := by
    rw [h.ke, smul_smul, ← mul_pow, mul_comm qi q, hqi, one_pow, one_smul]
  calc K' * E = K' * (E * K) * K' := by rw [mul_assoc, mul_assoc, h.kk', mul_one]
    _ = (qi ^ 2) • (E * K') := by
      rw [ek, mul_smul_comm, smul_mul_assoc, ← mul_assoc, h.k'k, one_mul]

theorem k'f (h : UqRels q qi d E F K K') (hqi : q * qi = 1) : K' * F = (q ^ 2) • (F * K') := by
  have fk : F * K = (q ^ 2) • (K * F) := by
    rw [h.kf, smul_smul, ← mul_pow, hqi, one_pow, one_smul]
  calc K' * F = K' * (F * K) * K' := by rw [mul_assoc, mul_assoc, h.kk', mul_one]
    _ = (q ^ 2) • (F * K') := by
      rw [fk, mul_smul_comm, smul_mul_assoc, ← mul_assoc, h.k'k, one_mul]

theorem casimir_comm_K (h : UqRels q qi d E F K K') (hqi : q * qi = 1) :
    qCasimir q qi d E F K K' * K = K * qCasimir q qi d E F K K' := by
  unfold qCasimir
  simp only [add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, h.kk', h.k'k,
    one_mul, mul_one]
  rw [mul_assoc F E K, ← mul_assoc K F E, h.kf, smul_mul_assoc, mul_assoc, h.ke,
    mul_smul_comm, smul_smul, ← mul_assoc, ← mul_pow, mul_comm qi q, hqi, one_pow, one_smul]

theorem casimir_comm_E (h : UqRels q qi d E F K K') (hqi : q * qi = 1)
    (hd : d * (q - qi) = 1) :
    qCasimir q qi d E F K K' * E = E * qCasimir q qi d E F K K' := by
  have hk'e := h.k'e hqi
  unfold qCasimir
  simp only [add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_sub, mul_assoc, one_mul, mul_one]
  rw [← mul_assoc E F E, h.ef]
  simp only [add_mul, sub_mul, smul_mul_assoc, smul_add, smul_sub, smul_smul, mul_assoc,
    h.ke, hk'e, mul_smul_comm]
  match_scalars <;> grind

theorem casimir_comm_F (h : UqRels q qi d E F K K') (hqi : q * qi = 1)
    (hd : d * (q - qi) = 1) :
    qCasimir q qi d E F K K' * F = F * qCasimir q qi d E F K K' := by
  have hk'f := h.k'f hqi
  unfold qCasimir
  simp only [add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_sub, mul_assoc, one_mul, mul_one]
  rw [h.ef]
  simp only [mul_add, mul_sub, mul_smul_comm, smul_add, smul_sub, smul_smul, mul_assoc,
    h.kf, hk'f, smul_mul_assoc]
  match_scalars <;> grind

theorem casimir_comm_K' (h : UqRels q qi d E F K K') (hqi : q * qi = 1) :
    qCasimir q qi d E F K K' * K' = K' * qCasimir q qi d E F K K' := by
  have hk'f := h.k'f hqi
  have hk'e := h.k'e hqi
  unfold qCasimir
  simp only [add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, h.kk', h.k'k,
    mul_assoc, one_mul, mul_one]
  rw [← mul_assoc K' F E, hk'f, smul_mul_assoc, mul_assoc, hk'e, mul_smul_comm, smul_smul,
    ← mul_pow, hqi, one_pow, one_smul]

end UqRels

end Abstract

section Module
variable {R : Type*} [CommRing R]

/-- quantum integer `[m] = d (u^m - u^{-m})`. -/
def qInt (u : Rˣ) (d : R) (m : ℤ) : R := d * (((u ^ m : Rˣ) : R) - ((u ^ (-m) : Rˣ) : R))

theorem qInt_zero (u : Rˣ) (d : R) : qInt u d 0 = 0 := by simp [qInt]

variable (u : Rˣ) (d : R) (n : ℕ)

/-- weight `u^(n - 2i)` -/
def wt (i : ℕ) : R := ((u ^ ((n : ℤ) - 2 * i) : Rˣ) : R)

def Kop : Module.End R (Fin (n + 1) → R) where
  toFun f i := wt u n i * f i
  map_add' f g := by funext i; simp [mul_add]
  map_smul' c f := by funext i; simp; ring

def K'op : Module.End R (Fin (n + 1) → R) where
  toFun f i := ((u ^ ((2 * i : ℤ) - n) : Rˣ) : R) * f i
  map_add' f g := by funext i; simp [mul_add]
  map_smul' c f := by funext i; simp; ring

def Eop : Module.End R (Fin (n + 1) → R) where
  toFun f i := if h : (i : ℕ) + 1 < n + 1 then qInt u d ((i : ℤ) + 1) * f ⟨i + 1, h⟩ else 0
  map_add' f g := by funext i; simp only [Pi.add_apply]; split <;> simp [mul_add]
  map_smul' c f := by funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split <;> first | ring | simp

def Fop : Module.End R (Fin (n + 1) → R) where
  toFun f i := if h : 0 < (i : ℕ) then qInt u d ((n : ℤ) - i + 1) * f ⟨i - 1, by omega⟩ else 0
  map_add' f g := by funext i; simp only [Pi.add_apply]; split <;> simp [mul_add]
  map_smul' c f := by funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split <;> first | ring | simp

theorem Kop_apply (f : Fin (n + 1) → R) (i : Fin (n + 1)) : Kop u n f i = wt u n i * f i := rfl
theorem K'op_apply (f : Fin (n + 1) → R) (i : Fin (n + 1)) :
    K'op u n f i = ((u ^ ((2 * i : ℤ) - n) : Rˣ) : R) * f i := rfl
theorem Eop_apply (f : Fin (n + 1) → R) (i : Fin (n + 1)) : Eop u d n f i =
    if h : (i : ℕ) + 1 < n + 1 then qInt u d ((i : ℤ) + 1) * f ⟨i + 1, h⟩ else 0 := rfl
theorem Fop_apply (f : Fin (n + 1) → R) (i : Fin (n + 1)) : Fop u d n f i =
    if h : 0 < (i : ℕ) then qInt u d ((n : ℤ) - i + 1) * f ⟨i - 1, by omega⟩ else 0 := rfl

theorem KK' : Kop u n * K'op u n = 1 := by
  ext f i; simp [Kop, K'op, wt, ← mul_assoc, ← Units.val_mul, ← zpow_add]

theorem K'K : K'op u n * Kop u n = 1 := by
  ext f i; simp [Kop, K'op, wt, ← mul_assoc, ← Units.val_mul, ← zpow_add]

theorem KE : Kop u n * Eop u d n = ((u : R) ^ 2) • (Eop u d n * Kop u n) := by
  refine LinearMap.ext fun f => funext fun i => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, Kop_apply, Eop_apply, wt,
    Pi.smul_apply, smul_eq_mul]
  split
  · have : ((u ^ ((n : ℤ) - 2 * (i : ℕ)) : Rˣ) : R) =
        (u : R) ^ 2 * ((u ^ ((n : ℤ) - 2 * ((i : ℕ) + 1 : ℕ)) : Rˣ) : R) := by
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]
      congr 2; push_cast; ring
    rw [this]; ring
  · simp

theorem KF : Kop u n * Fop u d n = ((↑u⁻¹ : R) ^ 2) • (Fop u d n * Kop u n) := by
  refine LinearMap.ext fun f => funext fun i => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, Kop_apply, Fop_apply, wt,
    Pi.smul_apply, smul_eq_mul]
  split
  · rename_i h
    have : ((u ^ ((n : ℤ) - 2 * (i : ℕ)) : Rˣ) : R) =
        (↑u⁻¹ : R) ^ 2 * ((u ^ ((n : ℤ) - 2 * ((i : ℕ) - 1 : ℕ)) : Rˣ) : R) := by
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_neg_one, ← zpow_mul, ← zpow_add]
      congr 2; push_cast [Nat.cast_sub (show 1 ≤ (i : ℕ) by omega)]; ring
    rw [this]; ring
  · simp


theorem uz_add (a b : ℤ) : ((u ^ (a + b) : Rˣ) : R) = ((u ^ a : Rˣ) : R) * ((u ^ b : Rˣ) : R) := by
  rw [zpow_add, Units.val_mul]

theorem uz_split (k a b : ℤ) (h : k = a + b) :
    ((u ^ k : Rˣ) : R) = ((u ^ a : Rˣ) : R) * ((u ^ b : Rˣ) : R) := by
  rw [h, uz_add]

theorem uz_one : ((u ^ (1 : ℤ) : Rˣ) : R) = u := by simp

theorem uz_negone : ((u ^ (-1 : ℤ) : Rˣ) : R) = ((u⁻¹ : Rˣ) : R) := by simp

/-- The quantum-integer identity behind `EF - FE = d (K - K')`, at weight index `m`. -/
theorem ef_coeff (hd : d * ((u : R) - ((u⁻¹ : Rˣ) : R)) = 1) (m : ℤ) :
    qInt u d (m + 1) * qInt u d ((n : ℤ) - m) - qInt u d ((n : ℤ) - m + 1) * qInt u d m =
      d * (((u ^ ((n : ℤ) - 2 * m)) : Rˣ) - ((u ^ (2 * m - (n : ℤ))) : Rˣ) : R) := by
  simp only [qInt]
  have e1 : ((n : ℤ) - 2 * m) = ((n : ℤ) - m) + (-m) := by ring
  have e2 : (2 * m - (n : ℤ)) = m + (-((n : ℤ) - m)) := by ring
  have e3 : (-(m + 1)) = (-m) + (-1) := by ring
  have e4 : (-((n : ℤ) - m + 1)) = (-((n : ℤ) - m)) + (-1) := by ring
  rw [e1, e2, e3, e4, uz_add, uz_add, uz_add, uz_add, uz_add, uz_add]
  have hu : ((u ^ (1 : ℤ) : Rˣ) : R) = u := by simp
  have hui : ((u ^ (-1 : ℤ) : Rˣ) : R) = ((u⁻¹ : Rˣ) : R) := by simp
  rw [hu, hui]
  set A := ((u ^ m : Rˣ) : R)
  set Ai := ((u ^ (-m) : Rˣ) : R)
  set B := ((u ^ ((n : ℤ) - m) : Rˣ) : R)
  set Bi := ((u ^ (-((n : ℤ) - m)) : Rˣ) : R)
  linear_combination (d * (B * Ai - A * Bi)) * hd

theorem EF (hd : d * ((u : R) - ((u⁻¹ : Rˣ) : R)) = 1) :
    Eop u d n * Fop u d n = Fop u d n * Eop u d n + d • (Kop u n - K'op u n) := by
  refine LinearMap.ext fun f => funext fun i => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.sub_apply,
    Kop_apply, K'op_apply, Eop_apply, Fop_apply, wt, Pi.smul_apply, Pi.add_apply, Pi.sub_apply,
    smul_eq_mul]
  have key := ef_coeff u d n hd (i : ℕ)
  have hfi1 : ∀ h, f ⟨(i : ℕ) + 1 - 1, h⟩ = f i := fun h => congrArg f (Fin.ext (by simp))
  have hn : (i : ℕ) ≤ n := Nat.lt_succ_iff.mp i.isLt
  by_cases h1 : (i : ℕ) + 1 < n + 1 <;> by_cases h2 : 0 < (i : ℕ)
  · have hfi2 : ∀ h, f ⟨(i : ℕ) - 1 + 1, h⟩ = f i := fun h => congrArg f (Fin.ext (by simp; omega))
    simp only [h1, h2, dite_true, show 0 < (i : ℕ) + 1 from Nat.succ_pos _, show (i : ℕ) - 1 + 1 < n + 1 by omega, hfi1, hfi2]
    have c1 : ((n : ℤ) - ((i : ℕ) + 1 : ℕ) + 1) = (n : ℤ) - (i : ℕ) := by push_cast; ring
    have c2 : (((i : ℕ) - 1 : ℕ) : ℤ) + 1 = (i : ℕ) := by push_cast [Nat.cast_sub (show 1 ≤ (i : ℕ) by omega)]; ring
    rw [c1, c2]
    linear_combination (f i) * key
  · have hi0 : (i : ℕ) = 0 := by omega
    simp only [h1, h2, dite_true, dite_false, show 0 < (i : ℕ) + 1 from Nat.succ_pos _, hfi1]
    have c1 : ((n : ℤ) - ((i : ℕ) + 1 : ℕ) + 1) = (n : ℤ) - (i : ℕ) := by push_cast; ring
    rw [c1]
    have hz : qInt u d ((i : ℕ) : ℤ) = 0 := by rw [hi0]; simpa using qInt_zero u d
    linear_combination (f i) * key + (qInt u d ((n : ℤ) - (i : ℕ) + 1) * f i) * hz
  · have hin : (i : ℕ) = n := by omega
    have hfi2 : ∀ h, f ⟨(i : ℕ) - 1 + 1, h⟩ = f i := fun h => congrArg f (Fin.ext (by simp; omega))
    simp only [h1, h2, dite_true, dite_false, show (i : ℕ) - 1 + 1 < n + 1 by omega, hfi2]
    have c2 : (((i : ℕ) - 1 : ℕ) : ℤ) + 1 = (i : ℕ) := by push_cast [Nat.cast_sub (show 1 ≤ (i : ℕ) by omega)]; ring
    rw [c2]
    have hz : qInt u d ((n : ℤ) - (i : ℕ)) = 0 := by rw [hin]; simpa using qInt_zero u d
    linear_combination (f i) * key - (qInt u d (((i : ℕ) : ℤ) + 1) * f i) * hz
  · have hi0 : (i : ℕ) = 0 := by omega
    have hn0 : n = 0 := by omega
    simp only [h1, h2, dite_false]
    rw [hi0, hn0]; simp

/-! ## The Casimir on `V_n` -/

/-- The Casimir eigenvalue `Λ_n = d² (q^{n+1} + q^{-(n+1)} − q − q⁻¹)`. -/
def casimirEigen : R :=
  d ^ 2 * (((u ^ ((n : ℤ) + 1) : Rˣ) : R) + ((u ^ (-((n : ℤ) + 1)) : Rˣ) : R) - u - ((u⁻¹ : Rˣ) : R))

/-- The Casimir expression evaluated on the operators of `V_n`. -/
theorem casimir_on_Vn :
    Fop u d n * Eop u d n + (d ^ 2) • ((u : R) • Kop u n + ((u⁻¹ : Rˣ) : R) • K'op u n
        - ((u : R) + ((u⁻¹ : Rˣ) : R)) • (1 : Module.End R (Fin (n + 1) → R))) =
      casimirEigen u d n • (1 : Module.End R (Fin (n + 1) → R)) := by
  refine LinearMap.ext fun f => funext fun i => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.sub_apply,
    Kop_apply, K'op_apply, Eop_apply, Fop_apply, wt, Pi.smul_apply, Pi.add_apply, Pi.sub_apply,
    smul_eq_mul, Module.End.one_apply, casimirEigen]
  have hn : (i : ℕ) ≤ n := Nat.lt_succ_iff.mp i.isLt
  -- the identity with `A = u^i`, `B = u^(n-i)`
  have key : qInt u d ((n : ℤ) - (i : ℕ) + 1) * qInt u d ((i : ℕ) : ℤ) +
      d ^ 2 * ((u : R) * ((u ^ ((n : ℤ) - 2 * ((i : ℕ) : ℤ)) : Rˣ) : R) +
        ((u⁻¹ : Rˣ) : R) * ((u ^ (2 * ((i : ℕ) : ℤ) - (n : ℤ)) : Rˣ) : R) - (u + ((u⁻¹ : Rˣ) : R))) =
      d ^ 2 * (((u ^ ((n : ℤ) + 1) : Rˣ) : R) + ((u ^ (-((n : ℤ) + 1)) : Rˣ) : R) - u -
        ((u⁻¹ : Rˣ) : R)) := by
    simp only [qInt]
    set m : ℤ := ((i : ℕ) : ℤ)
    rw [uz_split u ((n : ℤ) - m + 1) ((n : ℤ) - m) 1 (by ring),
      uz_split u (-((n : ℤ) - m + 1)) (-((n : ℤ) - m)) (-1) (by ring),
      uz_split u ((n : ℤ) - 2 * m) ((n : ℤ) - m) (-m) (by ring),
      uz_split u (2 * m - (n : ℤ)) m (-((n : ℤ) - m)) (by ring),
      uz_split u ((n : ℤ) + 1) ((n : ℤ) - m + 1) m (by ring),
      uz_split u ((n : ℤ) - m + 1) ((n : ℤ) - m) 1 (by ring),
      uz_split u (-((n : ℤ) + 1)) (-((n : ℤ) - m + 1)) (-m) (by ring),
      uz_split u (-((n : ℤ) - m + 1)) (-((n : ℤ) - m)) (-1) (by ring), uz_one, uz_negone]
    ring
  by_cases h2 : 0 < (i : ℕ)
  · have hfi2 : ∀ h, f ⟨(i : ℕ) - 1 + 1, h⟩ = f i := fun h => congrArg f (Fin.ext (by simp; omega))
    simp only [h2, dite_true, show (i : ℕ) - 1 + 1 < n + 1 by omega, hfi2]
    have c2 : (((i : ℕ) - 1 : ℕ) : ℤ) + 1 = (i : ℕ) := by
      push_cast [Nat.cast_sub (show 1 ≤ (i : ℕ) by omega)]; ring
    rw [c2]
    linear_combination (f i) * key
  · have hi0 : (i : ℕ) = 0 := by omega
    simp only [h2, dite_false]
    have hz : qInt u d ((i : ℕ) : ℤ) = 0 := by rw [hi0]; simpa using qInt_zero u d
    linear_combination (f i) * key - (qInt u d ((n : ℤ) - (i : ℕ) + 1) * f i) * hz

/-- For even `n = 2m` (integer spin `j = m`): `Λ_n = [m]_q [m+1]_q`. -/
theorem casimirEigen_even (m : ℕ) :
    casimirEigen u d (2 * m) = qInt u d m * qInt u d (m + 1) := by
  simp only [casimirEigen, qInt]
  have hm : ((u ^ (m : ℤ) : Rˣ) : R) * ((u ^ (-(m : ℤ)) : Rˣ) : R) = 1 := by
    rw [← uz_add]; simp
  rw [uz_split u (((2 * m : ℕ) : ℤ) + 1) (m : ℤ) ((m : ℤ) + 1) (by push_cast; ring),
    uz_split u (-(((2 * m : ℕ) : ℤ) + 1)) (-(m : ℤ)) (-((m : ℤ) + 1)) (by push_cast; ring)]
  rw [uz_split u ((m : ℤ) + 1) (m : ℤ) 1 (by ring),
    uz_split u (-((m : ℤ) + 1)) (-(m : ℤ)) (-1) (by ring), uz_one, uz_negone]
  linear_combination (d ^ 2 * ((u : R) + ((u⁻¹ : Rˣ) : R))) * hm

/-- For any `n` and any square root `s` of `q` (so `j = n/2` may be a half-integer):
`Λ_n = [j]_q [j+1]_q` with `[x]_q = (q^x − q^{−x})/(q − q⁻¹)` and `q^{1/2} = s`. -/
theorem casimirEigen_halfInt (s : Rˣ) (hs : s ^ 2 = u) :
    casimirEigen u d n =
      (d * (((s ^ (n : ℤ) : Rˣ) : R) - ((s ^ (-(n : ℤ)) : Rˣ) : R))) *
        (d * (((s ^ ((n : ℤ) + 2) : Rˣ) : R) - ((s ^ (-((n : ℤ) + 2)) : Rˣ) : R))) := by
  subst hs
  simp only [casimirEigen]
  have hz : ∀ k : ℤ, (((s ^ 2) ^ k : Rˣ) : R) = ((s ^ (2 * k) : Rˣ) : R) := by
    intro k; rw [← zpow_natCast, ← zpow_mul]; norm_num
  have hinv : (((s ^ 2)⁻¹ : Rˣ) : R) = ((s ^ (-2 : ℤ) : Rˣ) : R) := by
    rw [zpow_neg, zpow_ofNat]
  have hsq : (((s ^ 2 : Rˣ)) : R) = ((s ^ (2 : ℤ) : Rˣ) : R) := by rw [zpow_ofNat]
  rw [hz, hz, hinv, hsq]
  have hs1 : ((s ^ ((n : ℤ) + 2) : Rˣ) : R) = ((s ^ (n : ℤ) : Rˣ) : R) * ((s ^ (2 : ℤ) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]
  have hs2 : ((s ^ (-((n : ℤ) + 2)) : Rˣ) : R) =
      ((s ^ (-(n : ℤ)) : Rˣ) : R) * ((s ^ (-2 : ℤ) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  have hs3 : ((s ^ (2 * ((n : ℤ) + 1)) : Rˣ) : R) =
      ((s ^ (n : ℤ) : Rˣ) : R) * ((s ^ (n : ℤ) : Rˣ) : R) * ((s ^ (2 : ℤ) : Rˣ) : R) := by
    rw [← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add]; congr 2; ring
  have hs4 : ((s ^ (2 * (-((n : ℤ) + 1))) : Rˣ) : R) =
      ((s ^ (-(n : ℤ)) : Rˣ) : R) * ((s ^ (-(n : ℤ)) : Rˣ) : R) * ((s ^ (-2 : ℤ) : Rˣ) : R) := by
    rw [← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add]; congr 2; ring
  have hn1 : ((s ^ (n : ℤ) : Rˣ) : R) * ((s ^ (-(n : ℤ)) : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, ← zpow_add]; simp
  rw [hs1, hs2, hs3, hs4]
  linear_combination (d ^ 2 * (((s ^ (-2 : ℤ) : Rˣ) : R) + ((s ^ (2 : ℤ) : Rˣ) : R))) * hn1

end Module

/-! ## The presented algebra and the module map -/

section Presented
variable (R : Type*) [CommRing R]

/-- Defining relations on the free algebra with generators `0 = E, 1 = F, 2 = K, 3 = K'`. -/
inductive UqRel (q qi d : R) : FreeAlgebra R (Fin 4) → FreeAlgebra R (Fin 4) → Prop
  | kk' : UqRel q qi d (FreeAlgebra.ι R 2 * FreeAlgebra.ι R 3) 1
  | k'k : UqRel q qi d (FreeAlgebra.ι R 3 * FreeAlgebra.ι R 2) 1
  | ke : UqRel q qi d (FreeAlgebra.ι R 2 * FreeAlgebra.ι R 0)
      ((q ^ 2) • (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 2))
  | kf : UqRel q qi d (FreeAlgebra.ι R 2 * FreeAlgebra.ι R 1)
      ((qi ^ 2) • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 2))
  | ef : UqRel q qi d (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1)
      (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0 + d • (FreeAlgebra.ι R 2 - FreeAlgebra.ι R 3))

/-- **`U_q(sl₂)` over the ring `R`**, as a quotient of the free algebra. -/
abbrev Uq (q qi d : R) := RingQuot (UqRel R q qi d)

variable {R}

/-- The generator images `E, F, K, K'`. -/
noncomputable def Uq.gen (q qi d : R) (i : Fin 4) : Uq R q qi d :=
  RingQuot.mkAlgHom R (UqRel R q qi d) (FreeAlgebra.ι R i)

theorem Uq.rels (q qi d : R) :
    UqRels q qi d (Uq.gen q qi d 0) (Uq.gen q qi d 1) (Uq.gen q qi d 2) (Uq.gen q qi d 3) := by
  have hr := fun {x y} (h : UqRel R q qi d x y) => RingQuot.mkAlgHom_rel R h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [Uq.gen, ← map_mul]
  · rw [hr UqRel.kk', map_one]
  · rw [hr UqRel.k'k, map_one]
  · rw [hr UqRel.ke, map_smul, map_mul]
  · rw [hr UqRel.kf, map_smul, map_mul]
  · rw [hr UqRel.ef, map_add, map_smul, map_sub, map_mul]

/-- The `q`-Casimir of the block, constant shift included, as an element of `U_q(sl₂)`. -/
noncomputable def Uq.casimir (q qi d : R) : Uq R q qi d :=
  qCasimir q qi d (Uq.gen q qi d 0) (Uq.gen q qi d 1) (Uq.gen q qi d 2) (Uq.gen q qi d 3)

/-- **The `q`-Casimir is central in `U_q(sl₂)`**, over any commutative ring in which `q` and
`q − q⁻¹` are invertible. -/
theorem Uq.casimir_central (q qi d : R) (hqi : q * qi = 1) (hd : d * (q - qi) = 1)
    (a : Uq R q qi d) : Uq.casimir q qi d * a = a * Uq.casimir q qi d := by
  have h := Uq.rels q qi d
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective R (UqRel R q qi d) a
  show Commute (Uq.casimir q qi d) _
  induction x using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Algebra.commute_algebraMap_right r _
  | grade1 i =>
    fin_cases i
    · exact h.casimir_comm_E hqi hd
    · exact h.casimir_comm_F hqi hd
    · exact h.casimir_comm_K hqi
    · exact h.casimir_comm_K' hqi
  | mul a b ha hb => rw [map_mul]; exact ha.mul_right hb
  | add a b ha hb => rw [map_add]; exact ha.add_right hb

/-- Generator images on `V_n`. -/
noncomputable def Vgen (u : Rˣ) (d : R) (n : ℕ) : Fin 4 → Module.End R (Fin (n + 1) → R) :=
  ![Eop u d n, Fop u d n, Kop u n, K'op u n]

/-- **The module `V_j`, `j = n/2`**: the algebra map `U_q(sl₂) → End(R^{n+1})`. -/
noncomputable def Vrep (u : Rˣ) (d : R) (hd : d * ((u : R) - ((u⁻¹ : Rˣ) : R)) = 1) (n : ℕ) :
    Uq R (u : R) ((u⁻¹ : Rˣ) : R) d →ₐ[R] Module.End R (Fin (n + 1) → R) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (Vgen u d n), fun x y hxy => by
    cases hxy <;> simp only [map_mul, map_one, map_add, map_smul, map_sub,
      FreeAlgebra.lift_ι_apply, Vgen, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    · exact KK' u n
    · exact K'K u n
    · exact KE u d n
    · exact KF u d n
    · exact EF u d n hd⟩

theorem Vrep_gen (u : Rˣ) (d : R) (hd : d * ((u : R) - ((u⁻¹ : Rˣ) : R)) = 1) (n : ℕ)
    (i : Fin 4) : Vrep u d hd n (Uq.gen (u : R) ((u⁻¹ : Rˣ) : R) d i) = Vgen u d n i := by
  simp [Vrep, Uq.gen]

/-- **`C_q` acts on `V_j` as the scalar `Λ_n`.** -/
theorem Vrep_casimir (u : Rˣ) (d : R) (hd : d * ((u : R) - ((u⁻¹ : Rˣ) : R)) = 1) (n : ℕ) :
    Vrep u d hd n (Uq.casimir (u : R) ((u⁻¹ : Rˣ) : R) d) =
      casimirEigen u d n • (1 : Module.End R (Fin (n + 1) → R)) := by
  simp only [Uq.casimir, qCasimir, map_add, map_mul, map_smul, map_sub, map_one, Vrep_gen]
  exact casimir_on_Vn u d n

/-- **The block's statement, on `V_j`.** Over any commutative ring with `q` and `q − q⁻¹`
invertible, `C_q` is central, and on `V_j` (`j = n/2`) it acts as `[j]_q [j+1]_q · id`, where
`q^{1/2} = s` is any square root of `q` (needed only to write `[j]_q` for half-integral `j`). -/
theorem q_casimir_exists (u : Rˣ) (d : R) (hd : d * ((u : R) - ((u⁻¹ : Rˣ) : R)) = 1) :
    (∀ a : Uq R (u : R) ((u⁻¹ : Rˣ) : R) d,
        Uq.casimir (u : R) ((u⁻¹ : Rˣ) : R) d * a = a * Uq.casimir (u : R) ((u⁻¹ : Rˣ) : R) d) ∧
      (∀ (n : ℕ) (s : Rˣ), s ^ 2 = u →
        Vrep u d hd n (Uq.casimir (u : R) ((u⁻¹ : Rˣ) : R) d) =
          ((d * (((s ^ (n : ℤ) : Rˣ) : R) - ((s ^ (-(n : ℤ)) : Rˣ) : R))) *
            (d * (((s ^ ((n : ℤ) + 2) : Rˣ) : R) - ((s ^ (-((n : ℤ) + 2)) : Rˣ) : R)))) •
            (1 : Module.End R (Fin (n + 1) → R))) ∧
      (∀ m : ℕ, Vrep u d hd (2 * m) (Uq.casimir (u : R) ((u⁻¹ : Rˣ) : R) d) =
          (qInt u d m * qInt u d (m + 1)) • (1 : Module.End R (Fin (2 * m + 1) → R))) := by
  refine ⟨Uq.casimir_central _ _ _ (Units.mul_inv u) hd, fun n s hs => ?_, fun m => ?_⟩
  · rw [Vrep_casimir, casimirEigen_halfInt u d n s hs]
  · rw [Vrep_casimir, casimirEigen_even u d m]

end Presented

end QOU.BraidsAndKnots.QCasimirRing
