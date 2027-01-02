import BraidKnotOctonion.BorromeanClosedBraidTrace

/-!
# Sliding a rotated crossing

Let `rot` be the quarter turn of operators on `V ⊗ V` and `M` an operator that slides through a strand. Then

  `Ř · rot (M Ř) = (-1)ᵐ θ⁻¹ · rot (Ř⁻¹ · rot M)`,  `θ = s^{m(m+2)}`.

**Why.** Read `rot (M Ř)` as `M Ř` with a cup and a cap. The crossing `Ř` at the cup turns into `Ř⁻¹` on the other side of the cup. Now `M` stands
between `Ř` and `Ř⁻¹` on the two last of three strands, so it slides to the other pair of strands. The crossing that is left at the cup is a curl.

It is the relation `T S T = c · S T⁻¹ S` of the modular group, for `T = Ř ·` and `S = rot`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

theorem on12_mul (f g : Module.End R (V R m ⊗[R] V R m)) : on12 (f * g) = on12 f * on12 g := LinearMap.rTensor_mul _ f g

theorem on23_eq (f : Module.End R (V R m ⊗[R] V R m)) : on23 f = leg23 m f := rfl

theorem on23_mul (f g : Module.End R (V R m ⊗[R] V R m)) : on23 (f * g) = on23 f * on23 g := map_mul (leg23 m) f g

theorem on12_one : on12 (1 : Module.End R (V R m ⊗[R] V R m)) = 1 := LinearMap.rTensor_id _ _

theorem on23_one : on23 (1 : Module.End R (V R m ⊗[R] V R m)) = 1 := map_one (leg23 m)

/-- **The half turn reverses products.** -/
theorem rotL_rotL_mul (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
    {P Q : Module.End R (V R m ⊗[R] V R m)} (hP : rotL hsi m (rotL hsi m P) = P) (hQ : rotL hsi m (rotL hsi m Q) = Q) :
    rotL hsi m (rotL hsi m (Q * P)) = P * Q := by
  refine ext_ent m fun ⟨y1, y2⟩ ⟨x1, x2⟩ => ?_
  rw [ent_rotL_rotL, ent_mul, ent_mul, mul_sum, mul_sum]
  let e : Fin (m + 1) × Fin (m + 1) ≃ Fin (m + 1) × Fin (m + 1) :=
    { toFun := fun p => (p.2.rev, p.1.rev), invFun := fun p => (p.2.rev, p.1.rev), left_inv := fun p => by simp, right_inv := fun p => by simp }
  refine (Fintype.sum_equiv e _ _ fun p => ?_).symm
  obtain ⟨z1, z2⟩ := p
  simp only [e, Equiv.coe_fn_mk]
  conv_lhs => rw [← hP, ← hQ, ent_rotL_rotL, ent_rotL_rotL]
  have h1 := cupA_rev_capB hsi m hu hfact z1
  have h2 := cupA_rev_capB hsi m hu hfact z2
  linear_combination ((capB hsi m x1 * cupA hsi m y2.rev * capB hsi m x2 * cupA hsi m y1.rev
    * ent Q (x2.rev, x1.rev) (z2.rev, z1.rev) * ent P (z2.rev, z1.rev) (y2.rev, y1.rev))) * (cupA hsi m z2.rev * capB hsi m z2 * h1 + h2)

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The curl at a cup**: `Ř` maps the cup to `(-1)ᵐ θ⁻¹` times the cup. -/
theorem rCheck_cup (a c : Fin (m + 1)) :
    ∑ e : Fin (m + 1), cupA hsi m e * ent Ř (a, c) (e, e.rev)
      = (-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2))) * if a = c.rev then cupA hsi m a else 0 := by
  have h := rCheckInv_kink_left hsi m hu hfact a c.rev
  rw [← Equiv.sum_comp Fin.revPerm] at h ⊢
  have e1 : ∀ e : Fin (m + 1), cupA hsi m (Fin.revPerm e) * ent Ř (a, c) (Fin.revPerm e, (Fin.revPerm e).rev)
      = (-1) ^ m * cupA hsi m c.rev * (ent (Ring.inverse Ř) (e, a) (e, c.rev) * zpowOf s si hsi (-(2 * wt m e))) := fun e => by
    conv_lhs => rw [← rotL_rCheckInv hsi m hu hfact, ent_rotL]
    simp only [Fin.revPerm_apply, Fin.rev_rev]
    have := cupA_mul_capB hsi m hu hfact e.rev
    rw [zpowOf_wt_rev] at this
    linear_combination (cupA hsi m c.rev * ent (Ring.inverse Ř) (e, a) (e, c.rev)) * this
  rw [sum_congr rfl fun e _ => e1 e, ← mul_sum]
  have h' := (Equiv.sum_comp Fin.revPerm fun i : Fin (m + 1) => ent (Ring.inverse Ř) (i, a) (i, c.rev) * zpowOf s si hsi (-(2 * wt m i))).symm.trans h
  rw [h']
  by_cases ha : a = c.rev
  · subst ha; simp only [if_true]; ring
  · simp only [if_neg ha]; ring

/-- **The slide.** If `M` slides through a strand and is its own half turn, then `Ř · rot (M Ř) = (-1)ᵐ θ⁻¹ · rot (Ř⁻¹ · rot M)`. -/
theorem rCheck_mul_rotL {M : Module.End R (V R m ⊗[R] V R m)}
    (hs : on23 Ř * on12 M * on23 (Ring.inverse Ř) = on12 (Ring.inverse Ř) * on23 M * on12 Ř)
    (hh : rotL hsi m (rotL hsi m M) = M) :
    Ř * rotL hsi m (M * Ř) = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) • rotL hsi m (Ring.inverse Ř * rotL hsi m M) := by
  refine ext_ent m fun ⟨y1, y2⟩ ⟨x1, x2⟩ => ?_
  have hcr : ∀ e f q : Fin (m + 1), cupA hsi m q.rev * ent Ř (e, f) (x2, q.rev) = cupA hsi m e * ent (Ring.inverse Ř) (f, q) (e.rev, x2) := fun e f q => by
    rw [ent_rCheckInv hsi m hu hfact, Fin.rev_rev]
    linear_combination (-(cupA hsi m q.rev * ent Ř (e, f) (x2, q.rev))) * cupA_capB_rev hsi m hu hfact e
  have h3 : ∀ e : Fin (m + 1), ∑ f, ∑ q, ∑ p, ent Ř (y1, y2) (p, q) * ent M (x1.rev, p) (e, f) * ent (Ring.inverse Ř) (f, q) (e.rev, x2)
      = ∑ a, ∑ c, ∑ b, ent (Ring.inverse Ř) (x1.rev, y1) (a, b) * ent M (b, y2) (c, x2) * ent Ř (a, c) (e, e.rev) := fun e => by
    have h := congrArg (fun F => ent3 F ((x1.rev, y1), y2) ((e, e.rev), x2)) hs
    simpa only [ent3_mul, ent3_on12, ent3_on23, Fintype.sum_prod_type, mul_ite, ite_mul, zero_mul, mul_zero, sum_ite_eq, sum_ite_eq',
      sum_ite_irrel, sum_const_zero, mem_univ, if_true, sum_mul] using h
  have eL : ent (Ř * rotL hsi m (M * Ř)) (y1, y2) (x1, x2) = capB hsi m x1 * ∑ e : Fin (m + 1), cupA hsi m e
      * ∑ f, ∑ q, ∑ p, ent Ř (y1, y2) (p, q) * ent M (x1.rev, p) (e, f) * ent (Ring.inverse Ř) (f, q) (e.rev, x2) := by
    rw [ent_mul, Fintype.sum_prod_type]
    simp only [ent_rotL, ent_mul, Fintype.sum_prod_type, mul_sum]
    rw [sum_swap4' fun p q e f => ent Ř (y1, y2) (p, q) * (capB hsi m x1 * cupA hsi m q.rev * (ent M (x1.rev, p) (e, f) * ent Ř (e, f) (x2, q.rev)))]
    refine sum_congr rfl fun e _ => sum_congr rfl fun f _ => ?_
    refine sum_congr rfl fun q _ => sum_congr rfl fun p _ => ?_
    linear_combination (capB hsi m x1 * ent Ř (y1, y2) (p, q) * ent M (x1.rev, p) (e, f)) * hcr e f q
  have eM : ∑ e : Fin (m + 1), cupA hsi m e * ∑ a, ∑ c, ∑ b, ent (Ring.inverse Ř) (x1.rev, y1) (a, b) * ent M (b, y2) (c, x2) * ent Ř (a, c) (e, e.rev)
      = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) * ∑ a, ∑ b, ent (Ring.inverse Ř) (x1.rev, y1) (a, b)
        * (cupA hsi m a * ent M (b, y2) (a.rev, x2)) := by
    simp only [mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun a _ => ?_
    have h5 : ∀ c b : Fin (m + 1), ∑ e : Fin (m + 1), cupA hsi m e * (ent (Ring.inverse Ř) (x1.rev, y1) (a, b) * ent M (b, y2) (c, x2) * ent Ř (a, c) (e, e.rev))
        = if c = a.rev then ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) * (ent (Ring.inverse Ř) (x1.rev, y1) (a, b)
          * (cupA hsi m a * ent M (b, y2) (c, x2))) else 0 := fun c b => by
      have h := rCheck_cup hsi m hu hfact a c
      rw [sum_congr rfl fun (e : Fin (m + 1)) _ => (show _ = (ent (Ring.inverse Ř) (x1.rev, y1) (a, b) * ent M (b, y2) (c, x2)) * (cupA hsi m e * ent Ř (a, c) (e, e.rev)) by ring),
        ← mul_sum, h]
      by_cases hc : c = a.rev
      · rw [if_pos hc, if_pos (by rw [hc, Fin.rev_rev])]; ring
      · rw [if_neg hc, if_neg (fun h' => hc (by rw [h', Fin.rev_rev]))]; ring
    rw [sum_comm]
    rw [sum_congr rfl fun c _ => (sum_comm.trans (sum_congr rfl fun b _ => h5 c b)), sum_comm]
    exact sum_congr rfl fun b _ => by rw [sum_ite_eq', if_pos (mem_univ _)]
  rw [eL, sum_congr rfl fun (e : Fin (m + 1)) _ => congrArg (cupA hsi m e * ·) (h3 e), eM, ent_smul, ent_rotL, ent_mul, Fintype.sum_prod_type]
  simp only [mul_sum]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  have hM : ent M (b, y2) (a.rev, x2) = capB hsi m a.rev * cupA hsi m y2.rev * (capB hsi m x2 * cupA hsi m b.rev * ent M (x2.rev, a) (y2.rev, b.rev)) := by
    conv_lhs => rw [← hh, ent_rotL_rotL, Fin.rev_rev]
  rw [hM, ent_rotL]
  linear_combination ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2))) * capB hsi m x1 * ent (Ring.inverse Ř) (x1.rev, y1) (a, b) * cupA hsi m y2.rev
    * capB hsi m x2 * cupA hsi m b.rev * ent M (x2.rev, a) (y2.rev, b.rev)) * cupA_capB_rev hsi m hu hfact a

omit hu hfact in
/-- Two braid generators `a, b` with `a b a = b a b`: conjugating a power of `a` by `b` is conjugating the power of `b` by `a⁻¹`. -/
theorem conj_pow_of_braid {G : Type*} [Monoid G] {a b a' b' : G} (h : a * b * a = b * a * b) (ha : a' * a = 1) (hb : b * b' = 1) (k : ℕ) :
    b * a ^ k * b' = a' * b ^ k * a := by
  induction k with
  | zero => simp [ha, hb]
  | succ k ih =>
    have h3 : a * (b * a) = b * (a * b) := by simpa only [mul_assoc] using h
    have h4 : ∀ k : ℕ, b ^ k * (a * b) = (a * b) * a ^ k := fun k => by
      induction k with
      | zero => simp
      | succ k ih => rw [pow_succ', mul_assoc, ih, ← mul_assoc, ← h3, pow_succ']; simp only [mul_assoc]
    calc b * a ^ (k + 1) * b' = a' * ((a * b) * a ^ (k + 1)) * b' := by simp only [← mul_assoc, ha, one_mul]
      _ = a' * b ^ (k + 1) * a * (b * b') := by rw [← h4]; simp only [mul_assoc]
      _ = _ := by rw [hb, mul_one]

/-- **The slide for a power of the crossing.** -/
theorem rCheck_pow_slide (k : ℕ) :
    on23 Ř * on12 (Ř ^ k) * on23 (Ring.inverse Ř) = on12 (Ring.inverse Ř) * on23 (Ř ^ k) * on12 (Ř : Module.End R (V R m ⊗[R] V R m)) := by
  have hR := isUnit_rCheck (s := s) (si := si) (hsi := hsi) m
  have e1 : ∀ f : Module.End R (V R m ⊗[R] V R m), on12 (f ^ k) = on12 f ^ k := fun f => map_pow (leg12 m) f k
  have e2 : ∀ f : Module.End R (V R m ⊗[R] V R m), on23 (f ^ k) = on23 f ^ k := fun f => map_pow (leg23 m) f k
  rw [e1, e2]
  refine conj_pow_of_braid (rCheck_braid hsi m hu hfact) ?_ ?_ k
  · exact (on12_mul m _ _).symm.trans (by rw [Ring.inverse_mul_cancel _ hR, on12_one])
  · exact (on23_mul m _ _).symm.trans (by rw [Ring.mul_inverse_cancel _ hR, on23_one])

theorem rotL_rotL_pow (k : ℕ) (hk : 1 ≤ k) : rotL hsi m (rotL hsi m (Ř ^ k)) = Ř ^ k := by
  induction k, hk using Nat.le_induction with
  | base => rw [pow_one, rotL_rotL_rCheck hsi m hu hfact]
  | succ k _ ih => rw [pow_succ, rotL_rotL_mul hsi m hu hfact (rotL_rotL_rCheck hsi m hu hfact) ih, ← pow_succ', pow_succ]

/-- **The slide relation for powers**: `Ř · rot (Řᵏ⁺¹) = (-1)ᵐ θ⁻¹ · rot (Ř⁻¹ · rot (Řᵏ))`. -/
theorem rCheck_mul_rotL_pow (k : ℕ) (hk : 1 ≤ k) :
    Ř * rotL hsi m (Ř ^ (k + 1)) = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) • rotL hsi m (Ring.inverse Ř * rotL hsi m (Ř ^ k)) := by
  rw [pow_succ]
  exact rCheck_mul_rotL hsi m hu hfact (rCheck_pow_slide hsi m hu hfact k) (rotL_rotL_pow hsi m hu hfact k hk)

end QOU.Mass.QuantumSl2.FigureEightClosure
