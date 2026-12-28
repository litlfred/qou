import BraidKnotOctonion.Topology.OneLoop.PachnerZeroTwo

/-!
# The 0–2 move for every flattening

`exists_oneLoop_zeroTwo` has a condition on the flattening after the move: the sum at the outer corners is
zero. Here we remove it. The rows of the gluing equations are isotropic for the form of Neumann and Zagier
(`OneLoop.form_eq_zero`, for a triangulation), and this is what the proof needs.

* `dual a`: the integers with `∑ b_q (dual a)_q = pairing a b`;
* `signEq_zetaPow_dual`: `∏ ζ^(m · dual n)` is the value of the equation `n` to the power `m`, up to the sign;
* `exists_oneLoop_zeroTwo_flattening`: a flattening after the move gives one before the move with the same
  value of the 1-loop invariant. The new flattening is the old one minus `m` times the dual of the first half
  of the divided edge, where `m` is the sum at the outer corners.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word

variable {A E J K : Type*} [CommRing A] [Fintype J] [Fintype K]

/-- **The form of Neumann and Zagier** on the integers at one tetrahedron. -/
def pairing (a b : Fin 3 → ℤ) : ℤ := a 0 * (b 1 - b 2) + a 1 * (b 2 - b 0) + a 2 * (b 0 - b 1)

/-- The dual integers. -/
def dual (a : Fin 3 → ℤ) (q : Fin 3) : ℤ := a (q + 2) - a (q + 1)

theorem sum_dual (a : Fin 3 → ℤ) : dual a 0 + (dual a 1 + dual a 2) = 0 := by
  change a 2 - a 1 + (a 0 - a 2 + (a 1 - a 0)) = 0
  ring

theorem gluingSum_dual (a b : J → Fin 3 → ℤ) :
    gluingSum b (fun j => dual (a j)) = ∑ j, pairing (a j) (b j) := by
  refine sum_congr rfl fun j _ => ?_
  rw [Fin.sum_univ_three]
  change b j 0 * (a j 2 - a j 1) + b j 1 * (a j 0 - a j 2) + b j 2 * (a j 1 - a j 0) = _
  rw [pairing]
  ring

theorem gluingSum_add_smul (n f g : J → Fin 3 → ℤ) (m : ℤ) :
    gluingSum n (fun j q => f j q + m * g j q) = gluingSum n f + m * gluingSum n g := by
  simp only [gluingSum, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun j _ => sum_congr rfl fun q _ => by ring

theorem gluingSum_add_left (n n' f : J → Fin 3 → ℤ) :
    gluingSum (n + n') f = gluingSum n f + gluingSum n' f := by
  simp only [gluingSum, Pi.add_apply, add_mul, sum_add_distrib]

theorem zetaPow_add_smul (s : J → Fin 3 → Aˣ) (f g : J → Fin 3 → ℤ) (m : ℤ) :
    zetaPow s (fun j q => f j q + m * g j q) = zetaPow s f * zetaPow s g ^ m := by
  simp only [zetaPow, zpow_add, prod_mul_distrib, ← prod_zpow, mul_comm m, zpow_mul]

/-- The exponents of `mk_zeta_dual`, in a commutative group. -/
theorem dual_aux {G : Type*} [AddCommGroup G] (z u : G) (a : Fin 3 → ℤ) :
    (a 2 - a 1) • -z + (a 0 - a 2) • u + (a 1 - a 0) • (-z + u) = a 0 • z + a 1 • u + a 2 • (-z + -u) := by
  module

/-- One tetrahedron: `∏ ζ^(dual a) = ∏ z^a`, up to the sign. -/
theorem mk_zeta_dual {s : Fin 3 → Aˣ} (hs : IsShape s) (a : Fin 3 → ℤ) :
    (QuotientGroup.mk (∏ q, zeta s q ^ dual a q) : Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)) =
      QuotientGroup.mk (∏ q, s q ^ a q) := by
  have z0 : zeta s 0 = (s 0)⁻¹ := by simp [zeta]
  have z1 : zeta s 1 = s 1 := by simp [zeta]
  have d0 : dual a 0 = a 2 - a 1 := rfl
  have d1 : dual a 1 = a 0 - a 2 := rfl
  have d2 : dual a 2 = a 1 - a 0 := rfl
  simp only [Fin.prod_univ_three, z0, z1, zeta_two_unit hs, shape_two hs, d0, d1, d2, QuotientGroup.mk_mul,
    QuotientGroup.mk_zpow, mk_neg, QuotientGroup.mk_inv]
  exact dual_aux (G := Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)))
    (.ofMul (QuotientGroup.mk (s 0))) (.ofMul (QuotientGroup.mk (s 1))) a

/-- **The change of `∏ ζ^f` along a dual row** is the value of the equation, up to the sign. -/
theorem signEq_zetaPow_dual {s : J → Fin 3 → Aˣ} (hs : ∀ j, IsShape (s j)) (n : J → Fin 3 → ℤ) :
    SignEq (zetaPow s fun j => dual (n j)) (gluingProd s n) := by
  rw [signEq_iff]
  change QuotientGroup.mk' _ (∏ j, ∏ q, zeta (s j) q ^ dual (n j) q) = QuotientGroup.mk' _ (∏ j, ∏ q, s j q ^ n j q)
  rw [map_prod, map_prod]
  exact prod_congr rfl fun j _ => mk_zeta_dual (hs j) (n j)

theorem SignEq.mul {a b c d : Aˣ} (h : SignEq a b) (h' : SignEq c d) : SignEq (a * c) (b * d) := by
  rw [signEq_iff] at *
  rw [QuotientGroup.mk_mul, QuotientGroup.mk_mul, h, h']

theorem SignEq.zpow {a b : Aˣ} (h : SignEq a b) (m : ℤ) : SignEq (a ^ m) (b ^ m) := by
  rw [signEq_iff] at *
  rw [QuotientGroup.mk_zpow, QuotientGroup.mk_zpow, h]

theorem SignEq.trans {a b c : Aˣ} (h : SignEq a b) (h' : SignEq b c) : SignEq a c := by
  rw [signEq_iff] at *
  exact Eq.trans h h'

theorem SignEq.symm {a b : Aˣ} (h : SignEq a b) : SignEq b a := by
  rw [signEq_iff] at *
  exact Eq.symm h

section Patterns

variable (N : E → K → Fin 3 → ℤ) (P Q : K → Fin 3 → ℤ) (x y : Option (Option E) → ℤ)
variable {w : Fin 2 → Fin 3 → Aˣ} (s : K → Fin 3 → Aˣ)

/-- The product of powers in the 0–2 move, for any sum `m` at the outer corners. -/
theorem fold_aux_general {G : Type*} [AddCommGroup G] (a u : G) (f g : Fin 3 → ℤ) (m : ℤ)
    (hf : f 0 + (f 1 + f 2) = 1) (hg : g 0 + (g 1 + g 2) = 1) (h : f 0 + g 0 = 2) (h0 : f 1 + g 2 = m) :
    (f 0 • -a + f 1 • u + f 2 • (-a + u)) + (g 0 • a + g 1 • (a + u) + g 2 • (a + (a + u))) = m • a := by
  have e1 : g 2 = m - f 1 := by linarith
  have e2 : g 0 = 2 - f 0 := by linarith
  have e3 : g 1 = f 0 + f 1 - m - 1 := by linarith
  have e4 : f 2 = 1 - f 0 - f 1 := by linarith
  rw [e1, e2, e3, e4]
  module

/-- **The products `∏ ζ^f` before and after a 0–2 move** for any integers with the sums of a flattening at the two
new tetrahedra and at the new edge. -/
theorem signEq_zetaPow_zeroTwo_general (h : ZeroTwo w) {f : K ⊕ Fin 2 → Fin 3 → ℤ} {m : ℤ}
    (t0 : f (.inr 0) 0 + (f (.inr 0) 1 + f (.inr 0) 2) = 1)
    (t1 : f (.inr 1) 0 + (f (.inr 1) 1 + f (.inr 1) 2) = 1) (a : f (.inr 0) 0 + f (.inr 1) 0 = 2)
    (h0 : f (.inr 0) 1 + f (.inr 1) 2 = m) :
    SignEq (zetaPow (withShapes s w) f) (zetaPow s (fun k => f (.inl k)) * w 0 0 ^ m) := by
  have aux := fold_aux_general (G := Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)))
    (.ofMul (QuotientGroup.mk (w 0 0))) (.ofMul (QuotientGroup.mk (w 0 1))) (f (.inr 0)) (f (.inr 1)) m
    t0 t1 a h0
  obtain ⟨u0, u1⟩ := h.units
  have z0 : ∀ s : Fin 3 → Aˣ, zeta s 0 = (s 0)⁻¹ := fun s => by simp [zeta]
  have z1 : ∀ s : Fin 3 → Aˣ, zeta s 1 = s 1 := fun s => by simp [zeta]
  rw [signEq_iff]
  simp only [zetaPow, withShapes, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr]
  rw [QuotientGroup.mk_mul, QuotientGroup.mk_mul]
  refine congrArg (_ * ·) ?_
  simp only [Fin.prod_univ_three, Fin.prod_univ_two, z0, z1, zeta_two_unit (h.shape _), u0, u1, inv_inv,
    mul_neg, neg_neg, QuotientGroup.mk_mul, QuotientGroup.mk_zpow, mk_neg, QuotientGroup.mk_inv]
  exact aux

variable {N P Q x y s}

/-- **The 1-loop invariant under a 0–2 move, for every flattening after the move.** The hypotheses are the
equation of the first half of the divided edge, and that its row is orthogonal to the other rows. -/
theorem exists_oneLoop_zeroTwo_flattening [DecidableEq K] (h : ZeroTwo w) (hs : ∀ k, IsShape (s k))
    (hP : gluingProd (withShapes s w) (openPattern N P Q x y (some none)) = 1)
    (hQ : ∑ j, pairing (openPattern N P Q x y (some none) j) (openPattern N P Q x y (some (some none)) j) = 0)
    (hN : ∀ e, ∑ j, pairing (openPattern N P Q x y (some none) j)
      (openPattern N P Q x y (some (some (some e))) j) = 0)
    {c : E → ℤ} {f : K ⊕ Fin 2 → Fin 3 → ℤ}
    (hf : IsFlat (openPattern N P Q x y) (fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c) f)
    (σ : K ≃ Option E) (τ : K ⊕ Fin 2 ≃ Option (Option (Option E))) :
    ∃ g, IsFlat (closedPattern N P Q) (fun o => o.elim 2 c) g ∧ ∃ ε : ℤˣ,
      oneLoopDet (withShapes s w) (openPattern N P Q x y) τ * zetaPow s g =
        ((ε : ℤ) : A) * oneLoopDet s (closedPattern N P Q) σ * zetaPow (withShapes s w) f := by
  have t0 := hf.tet (.inr 0)
  have t1 := hf.tet (.inr 1)
  have a : f (.inr 0) 0 + f (.inr 1) 0 = 2 := by
    refine Eq.trans ?_ (hf.sum none)
    simp [gluingSum, openPattern, Fin.sum_univ_three]
  have b : gluingSum P (fun k => f (.inl k)) + ((f (.inr 0) 0 + x none * f (.inr 0) 1 + y none * f (.inr 0) 2) +
      (y none * f (.inr 1) 1 + x none * f (.inr 1) 2)) = 2 := by
    refine Eq.trans ?_ (hf.sum (some none))
    simp [gluingSum, openPattern, Fin.sum_univ_three]
  have d : gluingSum Q (fun k => f (.inl k)) + ((x (some none) * f (.inr 0) 1 + y (some none) * f (.inr 0) 2) +
      (f (.inr 1) 0 + y (some none) * f (.inr 1) 1 + x (some none) * f (.inr 1) 2)) = 2 := by
    refine Eq.trans ?_ (hf.sum (some (some none)))
    simp [gluingSum, openPattern, Fin.sum_univ_three]
  have he : ∀ e, gluingSum (N e) (fun k => f (.inl k)) + ((x (some (some e)) * f (.inr 0) 1 +
      y (some (some e)) * f (.inr 0) 2) + (y (some (some e)) * f (.inr 1) 1 + x (some (some e)) * f (.inr 1) 2)) =
        c e := fun e => by
    refine Eq.trans ?_ (hf.sum (some (some (some e))))
    simp [gluingSum, openPattern, Fin.sum_univ_three]
  have hQ' : ∑ k, pairing (P k) (Q k) + ((x none - y none) + (x (some none) - y (some none))) = 0 := by
    refine Eq.trans ?_ hQ
    simp [openPattern, pairing]
    ring
  have hN' : ∀ e, ∑ k, pairing (P k) (N e k) + (x (some (some e)) - y (some (some e))) = 0 := fun e => by
    refine Eq.trans ?_ (hN e)
    simp [openPattern, pairing]
    ring
  have hP' : gluingProd s P * w 0 0 = 1 := by rw [← hP, gluingProd_open N P Q x y s h]
  have hPP : ∑ k, pairing (P k) (P k) = 0 := sum_eq_zero fun k _ => by rw [pairing]; ring
  set m := f (.inr 0) 1 + f (.inr 1) 2 with hm
  set g : K → Fin 3 → ℤ := fun k q => f (.inl k) q + -m * dual (P k) q with hg
  refine ⟨g, ⟨fun k => ?_, ?_⟩, ?_⟩
  · have e1 := hf.tet (.inl k)
    have e2 := sum_dual (P k)
    simp only [hg]
    linear_combination e1 - m * e2
  · rintro (_ | e)
    · change gluingSum (P + Q) g = 2
      rw [hg, gluingSum_add_smul, gluingSum_dual, gluingSum_add_left]
      have : ∑ k, pairing (P k) ((P + Q) k) = ∑ k, pairing (P k) (P k) + ∑ k, pairing (P k) (Q k) := by
        rw [← sum_add_distrib]
        exact sum_congr rfl fun k _ => by simp only [pairing, Pi.add_apply]; ring
      rw [this, hPP]
      linear_combination b + d - a - m * hQ' - (y none + y (some none)) * (t0 + t1 - a)
    · change gluingSum (N e) g = c e
      rw [hg, gluingSum_add_smul, gluingSum_dual]
      linear_combination he e - m * hN' e - y (some (some e)) * (t0 + t1 - a)
  · have h1 : SignEq (zetaPow (withShapes s w) f) (zetaPow s g) := by
      have h2 := signEq_zetaPow_zeroTwo_general s h t0 t1 a hm.symm
      have h3 := ((signEq_iff.2 rfl : SignEq (zetaPow s fun k => f (.inl k)) _).mul
        ((signEq_zetaPow_dual hs P).zpow (-m)))
      rw [hg, zetaPow_add_smul]
      refine h2.trans ?_
      have h4 : w 0 0 ^ m = gluingProd s P ^ (-m) := by
        rw [eq_inv_of_mul_eq_one_left hP', inv_zpow, zpow_neg, inv_inv]
      rw [h4]
      exact h3.symm
    obtain ⟨ε, e1⟩ := exists_oneLoopDet_zeroTwo N P Q x y s h σ τ
    obtain ⟨δ, e2⟩ := h1
    have hd : ((δ : ℤ) : A) * ((δ : ℤ) : A) = 1 := by
      rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]
    refine ⟨ε * δ, ?_⟩
    rw [e1, e2]
    push_cast
    linear_combination (-(ε : ℤ) * oneLoopDet s (closedPattern N P Q) σ * (zetaPow s g : Aˣ)) * hd

end Patterns

end OneLoopTorsion
