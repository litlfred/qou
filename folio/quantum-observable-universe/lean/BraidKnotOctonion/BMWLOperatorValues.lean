import BraidKnotOctonion.BMWLOperators
import BraidKnotOctonion.BMWTensorRepresentation

/-!
# The L-operators of the vector `Ř` of `so(N)` and `sp(N)`

For `Ř = rMat q q⁻¹ d`, `z = q - q⁻¹` and `w_ab = d_{a'} d_{b'}⁻¹`:

* `lOp_rMat_lt`: `L_ab = z (E_ba - w_ab E_{a'b'})` for `a < b`, and `L_ab = 0` for `b < a`;
* `lOp_rMat_self`: `L_aa` is diagonal, with entry `q` at `a`, `q⁻¹` at `a'` and `1` elsewhere (`1`
  everywhere if `a = a'`);
* `lOp_rInv_gt`, `lOp_rInv_lt`, `lOp_rInv_self`: the same for `Ř⁻¹ = Ř - z + z E`, with `a > b`,
  `-z` for `z` and `q⁻¹` for `q`.

Here `E_ba e_a = e_b`.

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

lemma e_apply (k x : Fin N) : (e k : Fin N → K) x = if x = k then 1 else 0 := by
  change Pi.basisFun K (Fin N) k x = _
  rw [Pi.basisFun_apply, Pi.single_apply]

/-- `E_yx`: `e_x ↦ e_y` and `e_k ↦ 0` for `k ≠ x`. -/
noncomputable def unitOp (y x : Fin N) : Module.End K (Fin N → K) :=
  (LinearMap.proj x).smulRight (e y)

lemma unitOp_e (y x k : Fin N) : unitOp (K := K) y x (e k) = if k = x then e y else 0 := by
  change (e k : Fin N → K) x • (e y : Fin N → K) = _
  rw [e_apply, ite_smul, one_smul, zero_smul]
  simp only [eq_comm]

/-- The diagonal operator `e_k ↦ w_k e_k`. -/
noncomputable def diagOp (w : Fin N → K) : Module.End K (Fin N → K) :=
  (Pi.basisFun K (Fin N)).constr K fun k => w k • e k

lemma diagOp_e (w : Fin N → K) (k : Fin N) : diagOp w (e k) = w k • e k :=
  Module.Basis.constr_basis _ _ _ _

lemma end_ext {f g : Module.End K (Fin N → K)} (h : ∀ k, f (e k) = g (e k)) : f = g :=
  (Pi.basisFun K (Fin N)).ext h

lemma diagOp_mul (w w' : Fin N → K) : diagOp w * diagOp w' = diagOp (w * w') :=
  end_ext fun k => by
    rw [Module.End.mul_apply, diagOp_e, diagOp_e, map_smul, diagOp_e, smul_smul, Pi.mul_apply,
      mul_comm]

lemma coordL_e (a y : Fin N) (v : Fin N → K) :
    coordL (K := K) (Fin N → K) a (e y ⊗ₜ v) = if a = y then v else 0 := by
  rw [coordL_tmul, e_apply, ite_smul, one_smul, zero_smul]

section Linear

variable (c c' : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) (a b : Fin N)

lemma lOp_apply (k : Fin N) : lOp c a b (e k) = coordL _ a (c (e k ⊗ₜ e b)) := rfl

lemma lOp_one : lOp (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) a b = unitOp b a :=
  end_ext fun k => by
    rw [lOp_apply, unitOp_e, Module.End.one_apply, coordL_e]; simp only [eq_comm]

lemma lOp_capCup (d : Fin N → Kˣ) :
    lOp (capCup (cupT d) (capT d)) a b =
      ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) • unitOp a.rev b.rev :=
  end_ext fun k => by
    rw [lOp_apply, LinearMap.smul_apply, unitOp_e]
    change coordL _ a (capT d (e k ⊗ₜ e b) • cupT d) = _
    rw [capT_apply, map_smul, cupT, map_sum]
    simp only [map_smul, coordL_e]
    rw [Finset.sum_eq_single a.rev]
    · rw [Fin.rev_rev, if_pos rfl]
      by_cases h : b = k.rev
      · subst h; rw [if_pos rfl, Fin.rev_rev, if_pos rfl, smul_smul, Units.val_mul, mul_comm]
      · rw [if_neg h, if_neg fun h' => h (by rw [h', Fin.rev_rev]), zero_smul, smul_zero]
    · intro i _ hi
      rw [if_neg fun h => hi (by rw [h, Fin.rev_rev]), smul_zero]
    · exact fun h => absurd (Finset.mem_univ _) h

lemma lOp_rMat (q q' : K) (d : Fin N → Kˣ) (k : Fin N) :
    lOp (rMat q q' d) a b (e k) =
      (if a = b then (if b = k.rev then (if k = b then (1 : K) else q') else
        (if k = b then q else 1)) else 0) • e k +
      (if a < b then q - q' else 0) • (unitOp b a (e k) -
        ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) • unitOp a.rev b.rev (e k)) := by
  have hs : ∑ i, (if k < i then
      ((d i * (d k)⁻¹ : Kˣ) : K) • coordL (K := K) (Fin N → K) a (e i.rev ⊗ₜ e i) else 0) =
      if k < a.rev then ((d a.rev * (d k)⁻¹ : Kˣ) : K) • e a.rev else 0 := by
    rw [Finset.sum_eq_single a.rev]
    · rw [coordL_e, Fin.rev_rev, if_pos rfl]
    · intro i _ hi
      rw [coordL_e, if_neg (c := a = i.rev) fun h => hi (by rw [h, Fin.rev_rev]), smul_zero,
        ite_self]
    · exact fun h => absurd (Finset.mem_univ _) h
  rw [lOp_apply, rMat_apply, rVal, unitOp_e, unitOp_e]
  by_cases hb : b = k.rev
  · subst hb
    rw [if_pos rfl, if_pos rfl, map_sub, map_add, map_smul, map_smul, map_smul, map_sum]
    simp only [apply_ite (coordL (Fin N → K) a), map_smul, map_zero]
    rw [hs, coordL_e, coordL_e, Fin.rev_rev, if_pos rfl]
    have h1 : k < a.rev ↔ a < k.rev := by
      rw [Fin.lt_def, Fin.lt_def, Fin.val_rev, Fin.val_rev]; omega
    simp only [h1]
    by_cases h2 : a < k.rev
    · simp only [if_pos h2, if_neg h2.ne]
      by_cases h3 : k = a
      · subst h3; simp only [if_true, if_pos h2]; module
      · rw [if_neg (Ne.symm h3), if_neg h3]; module
    · rw [if_neg h2, if_neg h2]
      by_cases h3 : a = k.rev
      · subst h3
        by_cases h4 : k = k.rev
        · simp only [← h4, if_true, lt_irrefl, if_false]; module
        · simp only [if_neg h4, if_neg (Ne.symm h4), if_true]; module
      · rw [if_neg h3, if_neg h3]
        by_cases h4 : a = k
        · subst h4; rw [if_neg h2]; module
        · rw [if_neg h4]; module
  · have hb' : k ≠ b.rev := fun h => hb (by rw [h, Fin.rev_rev])
    rw [if_neg hb, if_neg hb, if_neg hb', map_add, map_smul, map_smul, coordL_e, coordL_e]
    by_cases h1 : a = k
    · subst h1
      by_cases h2 : a = b
      · subst h2; simp only [if_true, lt_irrefl, if_false]; module
      · simp only [if_neg h2, if_true]; module
    · rw [if_neg h1, if_neg (Ne.symm h1)]
      by_cases h2 : a = b
      · subst h2; simp only [if_true]; module
      · simp only [if_neg h2]; module

/-- The weight of `e_k` for `L_aa`, as an exponent. -/
def wt₁ (a k : Fin N) : ℤ := (if k = a then 1 else 0) - (if k = a.rev then 1 else 0)

variable {a b}

theorem lOp_rMat_lt (h : a < b) (q q' : K) (d : Fin N → Kˣ) : lOp (rMat q q' d) a b =
    (q - q') • (unitOp b a - ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) • unitOp a.rev b.rev) :=
  end_ext fun k => by
    rw [lOp_rMat, if_neg h.ne, if_pos h, zero_smul, zero_add]; rfl

theorem lOp_rMat_gt (h : b < a) (q q' : K) (d : Fin N → Kˣ) : lOp (rMat q q' d) a b = 0 :=
  end_ext fun k => by
    rw [lOp_rMat, if_neg h.ne', if_neg h.not_gt, zero_smul, zero_smul, zero_add]; rfl

variable (a)

theorem lOp_rMat_self (q : Kˣ) (d : Fin N → Kˣ) :
    lOp (rMat q.1 (q⁻¹ : Kˣ).1 d) a a = diagOp fun k => ((q ^ wt₁ a k : Kˣ) : K) :=
  end_ext fun k => by
    have hr : a = k.rev ↔ k = a.rev :=
      ⟨fun h => by rw [h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩
    rw [lOp_rMat, if_pos rfl, if_neg (lt_irrefl a), zero_smul, add_zero, diagOp_e, wt₁]
    simp only [hr]
    by_cases h1 : k = a.rev <;> by_cases h2 : k = a
    · simp only [if_pos h1, if_pos h2, sub_self, zpow_zero, Units.val_one]
    · simp only [if_pos h1, if_neg h2, zero_sub, zpow_neg, zpow_one]
    · simp only [if_neg h1, if_pos h2, sub_zero, zpow_one]
    · simp only [if_neg h1, if_neg h2, sub_zero, zpow_zero, Units.val_one]

/-- `Ř⁻¹ = Ř - z + z E`. -/
noncomputable def rInvMat (q q' : K) (d : Fin N → Kˣ) :
    Module.End K ((Fin N → K) ⊗[K] (Fin N → K)) :=
  rMat q q' d - (q - q') • 1 + (q - q') • capCup (cupT d) (capT d)

variable (b) in
lemma lOp_rInvMat (q q' : K) (d : Fin N → Kˣ) : lOp (rInvMat q q' d) a b =
    lOp (rMat q q' d) a b -
      (q - q') • (unitOp b a - ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) • unitOp a.rev b.rev) := by
  rw [← lOp_one, ← lOp_capCup]
  refine end_ext fun k => ?_
  simp only [lOp_apply, rInvMat, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    map_add, map_sub, map_smul, smul_sub]
  abel

variable {a}

theorem lOp_rInv_lt (h : a < b) (q q' : K) (d : Fin N → Kˣ) : lOp (rInvMat q q' d) a b = 0 := by
  rw [lOp_rInvMat, lOp_rMat_lt h, sub_self]

theorem lOp_rInv_gt (h : b < a) (q q' : K) (d : Fin N → Kˣ) : lOp (rInvMat q q' d) a b =
    (-(q - q')) • (unitOp b a - ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) • unitOp a.rev b.rev) := by
  rw [lOp_rInvMat, lOp_rMat_gt h, zero_sub]; exact (neg_smul _ _).symm

variable (a)

theorem lOp_rInv_self (q : Kˣ) (d : Fin N → Kˣ) :
    lOp (rInvMat q.1 (q⁻¹ : Kˣ).1 d) a a = diagOp fun k => ((q ^ (-wt₁ a k) : Kˣ) : K) :=
  end_ext fun k => by
    rw [lOp_rInvMat, lOp_rMat_self, mul_inv_cancel, Units.val_one, one_smul, LinearMap.sub_apply,
      diagOp_e, diagOp_e, LinearMap.smul_apply, LinearMap.sub_apply, unitOp_e, unitOp_e, wt₁]
    by_cases h1 : k = a.rev <;> by_cases h2 : k = a
    · simp only [if_pos h1, if_pos h2, sub_self, zpow_zero, Units.val_one, neg_zero]
      rw [← h1, h2]; module
    · simp only [if_pos h1, if_neg h2, zero_sub, zpow_neg, zpow_one, inv_inv]
      rw [← h1]; module
    · simp only [if_neg h1, if_pos h2, sub_zero, zpow_neg, zpow_one]
      rw [← h2]; module
    · simp only [if_neg h1, if_neg h2, sub_zero, zpow_zero, Units.val_one, neg_zero]
      module

end Linear

/-- `Ř⁻¹` is the inverse. -/
theorem _root_.QOU.KohnoBCD.PairExtension.IsBMW.rMat_mul_rInvMat {q q' r r' : K}
    {d : Fin N → Kˣ} (h : IsBMW q q' r r' (rMat q q' d) (cupT d) (capT d)) :
    rMat q q' d * rInvMat q q' d = 1 ∧ rInvMat q q' d * rMat q q' d = 1 := by
  have hE (x) : capCup (cupT d) (capT d) x = capT d x • cupT d := rfl
  constructor <;> refine LinearMap.ext fun x => ?_
  · simp only [Module.End.mul_apply, rInvMat, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, map_add, map_sub, map_smul, Module.End.one_apply, hE, h.skein,
      h.map_cup]
    module
  · simp only [Module.End.mul_apply, rInvMat, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, Module.End.one_apply, hE, h.skein, h.cap_map]
    module

end QOU.KohnoBCD.BMWTensor
