import BraidKnotOctonion.TwistKnotDiagram

/-!
# The belt and the clasps as kernels of the coloured state model

A chain of tangles on two antiparallel strands `A`, `B` is evaluated from level to level. A tangle with
operator `W` on `V ⊗ V` has the kernel `α(x) β(y) W(ŷ, x̂)`, where `x̂` reverses the label of strand
`A`, `α(x) = cupA(x̂₁) K(x₂)` and `β(y) = capB(y₁) K(ŷ₂)`, so that `α β = 1` and the factors
telescope. `TwistKnotDiagram.block_kernel` is the full twist. Here are the other two:

* `belt_kernel`: the belt, with operator `beltT`;
* `clasp_kernel_gen`: the clasp and its mirror image, with operators `claspX` and `claspXbar`.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Figure 1
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.TwistKnot

open Finset
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

theorem repr_ctr (p : Fin (m + 1)) (t : V3 R m) (i : Fin (m + 1) × Fin (m + 1)) :
    (tbasis m m).repr (ctr m p t) i = (tbasis3 m).repr t (i, p) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero, Finsupp.coe_zero, Pi.zero_apply]
  | tmul w z =>
    rw [ctr_tmul, LinearEquiv.map_smul, Finsupp.smul_apply, smul_eq_mul, tbasis3_repr_tmul, mul_comm]
  | add u v hu hv =>
    rw [LinearMap.map_add, LinearEquiv.map_add, Finsupp.add_apply, hu, hv, LinearEquiv.map_add,
      Finsupp.add_apply]

/-- The entries of `f₂₃ g₁₂ g₁₂ f₂₃` on `V ⊗ V ⊗ V`. -/
theorem ent3_belt (f g : Module.End R (V R m ⊗[R] V R m)) (y1 y2 x1 x2 p p' : Fin (m + 1)) :
    ent3 (leg23 m f * leg12 m g * (leg12 m g * leg23 m f)) ((y1, y2), p) ((x1, x2), p')
      = ∑ q, ∑ v, ∑ w, ∑ t, ∑ u, ent f (y2, p) (q, v) * ent g (y1, q) (w, t)
          * (ent g (w, t) (x1, u) * ent f (u, v) (x2, p')) := by
  have h1 : ∀ w t v : Fin (m + 1), ent3 (leg23 m f * leg12 m g) ((y1, y2), p) ((w, t), v)
      = ∑ q, ent f (y2, p) (q, v) * ent g (y1, q) (w, t) := fun w t v => by
    rw [ent3_mul]
    simp only [Fintype.sum_prod_type, ent3_leg23, ent3_leg12, mul_ite, ite_mul, mul_one, one_mul, mul_zero,
      zero_mul, sum_ite_eq, sum_ite_eq', sum_ite_irrel, sum_const_zero, mem_univ, if_true]
  have h2 : ∀ w t v : Fin (m + 1), ent3 (leg12 m g * leg23 m f) ((w, t), v) ((x1, x2), p')
      = ∑ u, ent g (w, t) (x1, u) * ent f (u, v) (x2, p') := fun w t v => by
    rw [ent3_mul]
    simp only [Fintype.sum_prod_type, ent3_leg23, ent3_leg12, mul_ite, ite_mul, mul_one, one_mul, mul_zero,
      zero_mul, sum_ite_eq, sum_ite_eq', sum_ite_irrel, sum_const_zero, mem_univ, if_true]
  rw [ent3_mul]
  simp only [Fintype.sum_prod_type, h1, h2, sum_mul_sum]
  -- `w t v q u` to `q v w t u`
  calc _ = ∑ w, ∑ v, ∑ t, ∑ q, ∑ u, ent f (y2, p) (q, v) * ent g (y1, q) (w, t)
          * (ent g (w, t) (x1, u) * ent f (u, v) (x2, p')) := sum_congr rfl fun w _ => sum_comm
    _ = ∑ w, ∑ v, ∑ q, ∑ t, ∑ u, ent f (y2, p) (q, v) * ent g (y1, q) (w, t)
          * (ent g (w, t) (x1, u) * ent f (u, v) (x2, p')) :=
        sum_congr rfl fun w _ => sum_congr rfl fun v _ => sum_comm
    _ = ∑ w, ∑ q, ∑ v, ∑ t, ∑ u, ent f (y2, p) (q, v) * ent g (y1, q) (w, t)
          * (ent g (w, t) (x1, u) * ent f (u, v) (x2, p')) := sum_congr rfl fun w _ => sum_comm
    _ = ∑ q, ∑ w, ∑ v, ∑ t, ∑ u, ent f (y2, p) (q, v) * ent g (y1, q) (w, t)
          * (ent g (w, t) (x1, u) * ent f (u, v) (x2, p')) := sum_comm
    _ = _ := sum_congr rfl fun q _ => sum_comm

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- The entries of the belt: the trace over the belt strand with the weight `K`. -/
theorem ent_beltT (y x : Fin (m + 1) × Fin (m + 1)) :
    ent (beltT hsi m) y x = ∑ p : Fin (m + 1), (Kw p) * ent3 (beltM hsi m) (y, p) (x, p) := by
  unfold ent
  rw [beltT, LinearMap.smul_apply, LinearEquiv.map_smul, Finsupp.smul_apply, smul_eq_mul, trRW_apply]
  simp only [map_sum, LinearEquiv.map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
    smul_eq_mul, repr_ctr, mul_sum]
  refine sum_congr rfl fun p _ => ?_
  have h : (tbasis m m x ⊗ₜ[R] vb m p : V3 R m) = tbasis3 m (x, p) := by
    rw [tbasis3_apply, tbasis_apply]
  rw [h, cupA_mul_capB hsi m hu hfact]
  unfold ent3
  linear_combination ((Kw p) * (tbasis3 m).repr ((beltM hsi m) (tbasis3 m (x, p))) (y, p)) * neg_one_pow_sq (R := R) m

/-- **The kernel of the belt.** Strand `A` meets the belt in two negative crossings, strand `B` in two
positive ones; the belt strand carries the weight of its turns. -/
theorem belt_kernel (x y : Fin (m + 1) × Fin (m + 1)) :
    ∑ a, ∑ b, ∑ c, ∑ r, ∑ k, ∑ l,
        ent (Ring.inverse Ř) (x.1, l) (c, a) * ent Ř (c, b) (x.2, r) * ent Ř (y.2, r) (k, b)
          * ent (Ring.inverse Ř) (k, a) (y.1, l) * ((Kw r) * (Kw k.rev) * (Kw l))
      = (cupA hsi m x.1.rev * Kw x.2) * (capB hsi m y.1 * Kw y.2.rev)
        * ent (beltT hsi m) (hat m y) (hat m x) := by
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  simp only [hat]
  have hZ := rotL_rCheck_eq_inv hsi m hu hfact
  have hZi := rotL_rCheckInv hsi m hu hfact
  have hg : GradeP m Ř := gradeP_rCheck hsi m
  -- one term
  have key : ∀ a b c r k l : Fin (m + 1),
      ent (Ring.inverse Ř) (x1, l) (c, a) * ent Ř (c, b) (x2, r) * ent Ř (y2, r) (k, b)
          * ent (Ring.inverse Ř) (k, a) (y1, l) * ((Kw r) * (Kw k.rev) * (Kw l))
        = (cupA hsi m x1.rev * Kw x2) * (capB hsi m y1 * Kw y2.rev)
          * ((Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a.rev)
            * (ent Ř (l, a.rev) (x1.rev, c) * ent Ř (c, b) (x2, r)))) := fun a b c r k l => by
    have e4 := ent_rotL hsi m Ř k a y1 l
    have e1 := ent_rotL hsi m (Ring.inverse Ř) l a.rev x1.rev c
    rw [hZ] at e4
    rw [hZi, Fin.rev_rev, Fin.rev_rev] at e1
    have c1 := cupA_capB_rev hsi m hu hfact x1
    have c2 := cupA_capB_rev hsi m hu hfact a
    have c3 := cupA_mul_capB hsi m hu hfact a.rev
    have c4 := cupA_rev' hsi m x1
    have hs := neg_one_pow_sq (R := R) m
    have e1' : ent (Ring.inverse Ř) (x1, l) (c, a)
        = cupA hsi m x1 * capB hsi m a.rev * ent Ř (l, a.rev) (x1.rev, c) := by
      rw [e1]
      linear_combination (-(cupA hsi m a * capB hsi m a.rev * ent (Ring.inverse Ř) (x1, l) (c, a))) * c1
        - ent (Ring.inverse Ř) (x1, l) (c, a) * c2
    rw [e4, e1']
    by_cases g1 : (l : ℕ) + a.rev = x1.rev + c
    swap
    · rw [hg.ent_eq_zero m (l, a.rev) (x1.rev, c) g1]; ring
    by_cases g2 : (c : ℕ) + b = x2 + r
    swap
    · rw [hg.ent_eq_zero m (c, b) (x2, r) g2]; ring
    by_cases g3 : (y2 : ℕ) + r = k + b
    swap
    · rw [hg.ent_eq_zero m (y2, r) (k, b) g3]; ring
    by_cases g4 : (y1.rev : ℕ) + k = l + a.rev
    swap
    · rw [hg.ent_eq_zero m (y1.rev, k) (l, a.rev) g4]; ring
    have hw : (Kw k.rev) * (Kw l) * (Kw a.rev) * (Kw x1) = (Kw x2) * (Kw y2.rev) := by
      simp only [← zpowOf_add]; congr 1
      simp only [Fin.val_rev] at g1 g4 ⊢
      unfold wt
      have := x1.isLt; have := y1.isLt; have := a.isLt; have := k.isLt; have := y2.isLt
      omega
    set P := ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a.rev)
      * (ent Ř (l, a.rev) (x1.rev, c) * ent Ř (c, b) (x2, r)) with hP
    calc _ = (Kw r) * P * capB hsi m y1 * (cupA hsi m x1 * (cupA hsi m a.rev * capB hsi m a.rev)
          * (Kw k.rev) * (Kw l)) := by rw [hP]; ring
      _ = (Kw r) * P * capB hsi m y1 * (((-1) ^ m) ^ 2 * cupA hsi m x1.rev
          * ((Kw k.rev) * (Kw l) * (Kw a.rev) * (Kw x1))) := by rw [c3, c4]; ring
      _ = _ := by rw [hs, hw]; ring
  simp only [key, ← mul_sum]
  congr 1
  rw [ent_beltT hsi m hu hfact]
  simp only [beltM, ent3_belt, mul_sum]
  rw [← Equiv.sum_comp Fin.revPerm]
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  -- `a b c r k l` to `r k b l a c`
  calc _ = ∑ a, ∑ r : Fin (m + 1), ∑ k, ∑ b, ∑ l, ∑ c, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) := by
        refine sum_congr rfl fun a _ => ?_
        calc _ = ∑ b, ∑ r : Fin (m + 1), ∑ c, ∑ k, ∑ l, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) := sum_congr rfl fun b _ => sum_comm
          _ = ∑ r : Fin (m + 1), ∑ b, ∑ c, ∑ k, ∑ l, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) := sum_comm
          _ = ∑ r : Fin (m + 1), ∑ b, ∑ k, ∑ c, ∑ l, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) :=
              sum_congr rfl fun r _ => sum_congr rfl fun b _ => sum_comm
          _ = ∑ r : Fin (m + 1), ∑ k, ∑ b, ∑ c, ∑ l, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) := sum_congr rfl fun r _ => sum_comm
          _ = _ := sum_congr rfl fun r _ => sum_congr rfl fun k _ => sum_congr rfl fun b _ => sum_comm
    _ = ∑ r : Fin (m + 1), ∑ a, ∑ k, ∑ b, ∑ l, ∑ c, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) := sum_comm
    _ = ∑ r : Fin (m + 1), ∑ k, ∑ a, ∑ b, ∑ l, ∑ c, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) := sum_congr rfl fun r _ => sum_comm
    _ = ∑ r : Fin (m + 1), ∑ k, ∑ b, ∑ a, ∑ l, ∑ c, (Kw r) * (ent Ř (y2, r) (k, b) * ent Ř (y1.rev, k) (l, a)
            * (ent Ř (l, a) (x1.rev, c) * ent Ř (c, b) (x2, r))) :=
          sum_congr rfl fun r _ => sum_congr rfl fun k _ => sum_comm
    _ = _ := sum_congr rfl fun r _ => sum_congr rfl fun k _ => sum_congr rfl fun b _ => sum_comm

/-- **The kernel of a clasp** whose two crossings read `Z' = rot Z`, with `rot Z' = Z`: the operator is
`rot(Z²)`. `Z = Ř` is the clasp, `Z = Ř⁻¹` its mirror image. -/
theorem clasp_kernel_gen {Z Z' : Module.End R (V R m ⊗[R] V R m)} (hZ : rotL hsi m Z = Z')
    (hZi : rotL hsi m Z' = Z) (hgZ : GradeP m Z) (x y : Fin (m + 1) × Fin (m + 1)) :
    ∑ l, ∑ r, ent Z' (r, y.2) (l, x.2) * ent Z' (l, x.1) (r, y.1)
        * ((Kw y.2.rev) * (Kw r.rev) * Kw x.2)
      = (cupA hsi m x.1.rev * Kw x.2) * (capB hsi m y.1 * Kw y.2.rev)
        * ((-1) ^ m * ent (rotL hsi m (Z * Z)) (hat m y) (hat m x)) := by
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  simp only [hat]
  rw [ent_rotL, ent_mul, Fintype.sum_prod_type, Fin.rev_rev]
  simp only [mul_sum]
  rw [← Equiv.sum_comp Fin.revPerm]
  refine sum_congr rfl fun l _ => sum_congr rfl fun r _ => ?_
  rw [Fin.revPerm_apply]
  have e1 := ent_rotL hsi m Z r y2 l.rev x2
  have e2 := ent_rotL hsi m Z' x1 y1.rev l r
  rw [hZ, Fin.rev_rev] at e1
  rw [hZi, Fin.rev_rev] at e2
  rw [e1, e2]
  by_cases h2 : (x1 : ℕ) + y1.rev = l + r
  swap
  · have h0 : ent Z (x1, y1.rev) (l, r) = 0 := hgZ.ent_eq_zero m _ _ h2
    have c1 := cupA_capB_rev hsi m hu hfact y1
    have c2 := cupA_rev_capB hsi m hu hfact l
    have e3 : ent Z' (l.rev, x1) (r, y1) = 0 := by
      rw [e2] at h0
      linear_combination (-(cupA hsi m l.rev * capB hsi m l * ent Z' (l.rev, x1) (r, y1))) * c1
        - ent Z' (l.rev, x1) (r, y1) * c2 + cupA hsi m l.rev * capB hsi m y1.rev * h0
    rw [e3]; ring
  have h3 : ((l.rev : Fin (m + 1)) : ℕ) + r.rev = y1 + x1.rev := by
    simp only [Fin.val_rev] at h2 ⊢; omega
  have k := Kw_mul_eq hsi m h3
  have c3 := cupA_mul_capB hsi m hu hfact x1.rev
  have c4 := cupA_mul_capB hsi m hu hfact y1
  have c5 := capB_rev hsi m hu hfact l
  have hs := neg_one_pow_sq (R := R) m
  have key : capB hsi m l.rev * (Kw r.rev)
      = (-1) ^ m * (cupA hsi m y1 * capB hsi m y1) * (cupA hsi m x1.rev * capB hsi m x1.rev) * capB hsi m l := by
    rw [c3, c4, c5]
    linear_combination ((-1) ^ m * capB hsi m l) * k
      - ((-1) ^ m * (Kw y1) * (Kw x1.rev) * capB hsi m l) * hs
  linear_combination (cupA hsi m y2.rev * ent Z (l, r) (x2, y2.rev) * ent Z' (l.rev, x1) (r, y1)
    * (Kw y2.rev) * (Kw x2)) * key

end QOU.Mass.QuantumSl2.TwistKnot
