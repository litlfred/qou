import BraidKnotOctonion.Topology.OneLoop.PachnerTwoThree
import Mathlib.Tactic.Module

/-!
# The 1-loop invariant under the 2–3 move

The 1-loop invariant of an ideal triangulation is `det (G diag ζ + G' diag ζ' + G'' diag ζ'') / ∏ ζ^f`, up to
the sign (Dimofte–Garoufalidis, arXiv 1202.6268; Garoufalidis–Yoon, arXiv 2411.03801). We prove that it does
not change under a 2–3 move, for any gluing pattern and for shape parameters that are units of any commutative
ring:

* `exists_oneLoop_twoThree`: the invariant is the same before and after the move, for every flattening;
* `exists_twoThree`, `exists_twoThree_of_axis`: the shape parameters after the move exist when `1 - z y` is a
  unit, and the ones before the move exist when the equation of the axis holds;
* `gluingProd_some`, `gluingProd_none`: the shape parameters solve the equations after the move exactly when
  they solve them before the move, and the equation of the axis holds;
* `IsFlat.merge`, `exists_merge_eq`: every flattening after the move gives one before the move, and every
  flattening before the move comes from one after the move.

The invariant is in `A` up to the sign, so the products are compared by `SignEq`. No division is used.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word

variable {A E J : Type*} [CommRing A] [Fintype J]

section Sign

/-- Equality of units up to the sign. -/
def SignEq (x y : Aˣ) : Prop := ∃ ε : ℤˣ, (x : A) = ((ε : ℤ) : A) * y

theorem signEq_iff {x y : Aˣ} : SignEq x y ↔
    (QuotientGroup.mk x : Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)) = QuotientGroup.mk y := by
  rw [eq_comm, QuotientGroup.eq, Subgroup.mem_zpowers_iff]
  constructor
  · rintro ⟨ε, h⟩
    rcases Int.units_eq_one_or ε with rfl | rfl
    · exact ⟨0, by rw [zpow_zero, eq_comm, inv_mul_eq_one]; exact Units.ext (by simpa using h.symm)⟩
    · refine ⟨1, ?_⟩
      rw [zpow_one, eq_inv_mul_iff_mul_eq]
      exact Units.ext (by simpa using h.symm)
  · rintro ⟨k, hk⟩
    rw [eq_inv_mul_iff_mul_eq] at hk
    have h : (-1 : Aˣ) ^ k = 1 ∨ (-1 : Aˣ) ^ k = -1 :=
      (Int.even_or_odd k).imp Even.neg_one_zpow fun ⟨n, hn⟩ => by
        rw [hn, zpow_add, zpow_mul, zpow_one, zpow_ofNat, neg_one_sq, one_zpow, one_mul]
    rcases h with h | h <;> rw [h] at hk
    · exact ⟨1, by simp [← hk]⟩
    · exact ⟨-1, by simp [← hk]⟩

end Sign

/-- **A flattening of a gluing pattern**: integers with the sum `1` on each tetrahedron and with the value
`c e` at the equation `e`. The value is `2` for an edge and `0` for the meridian. -/
structure IsFlat (N : E → J → Fin 3 → ℤ) (c : E → ℤ) (f : J → Fin 3 → ℤ) : Prop where
  tet : ∀ j, f j 0 + (f j 1 + f j 2) = 1
  sum : ∀ e, gluingSum (N e) f = c e

section Patterns

variable {K : Type*} [Fintype K] (N : E → K → Fin 3 → ℤ) (m : E → Fin 3 → ℤ)
  (p : E → Fin 2 → Fin 3 → ℤ)

/-- The integers at an angle that the axis divides: the sum of the integers at the two parts. -/
def divided (g : Fin 3 → Fin 3 → ℤ) (i : Fin 2) (k : Fin 3) : ℤ :=
  g (k + 1) (if i = 0 then 2 else 1) + g (k + 2) (if i = 0 then 1 else 2)

/-- The flattening of the two tetrahedra that a flattening of the three tetrahedra gives. -/
def merge (f : K ⊕ Fin 3 → Fin 3 → ℤ) : K ⊕ Fin 2 → Fin 3 → ℤ :=
  Sum.elim (fun k => f (.inl k)) fun i q => divided (fun l => f (.inr l)) i (idx i q)

theorem n1 : (-1 : Fin 3) = 2 := rfl
theorem n2 : (-2 : Fin 3) = 1 := rfl

/-- **An equation has the same value** at the integers on the three tetrahedra and at the ones on the two. -/
theorem gluingSum_some {f : K ⊕ Fin 3 → Fin 3 → ℤ}
    (ht : ∀ l, f (.inr l) 0 + (f (.inr l) 1 + f (.inr l) 2) = 1)
    (hn : f (.inr 0) 0 + f (.inr 1) 0 + f (.inr 2) 0 = 2) (e : E) :
    gluingSum (threePattern N m p (some e)) f = gluingSum (twoPattern N m p e) (merge f) := by
  have t0 := ht 0
  have t1 := ht 1
  have t2 := ht 2
  simp only [gluingSum, threePattern, twoPattern, merge, divided, idx, Fintype.sum_sum_type,
    Sum.elim_inl, Sum.elim_inr, Fin.sum_univ_three, Fin.sum_univ_two, if_true, one_ne_zero, if_false,
    Fin.reduceEq, Fin.isValue, Fin.reduceAdd, n1, n2, neg_zero, zero_add]
  linear_combination (m e 0) * (hn - t1 - t2) + (m e 1) * (hn - t0 - t2) + (m e 2) * (hn - t0 - t1)

/-- **A flattening stays a flattening** when the three tetrahedra are replaced by the two. -/
theorem IsFlat.merge {c : E → ℤ} {f : K ⊕ Fin 3 → Fin 3 → ℤ}
    (h : IsFlat (threePattern N m p) (fun o => o.elim 2 c) f) :
    IsFlat (twoPattern N m p) c (merge f) := by
  have hn := h.sum none
  have t0 := h.tet (.inr 0)
  have t1 := h.tet (.inr 1)
  have t2 := h.tet (.inr 2)
  simp only [gluingSum, threePattern, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
    Fin.sum_univ_three, zero_mul, add_zero, sum_const_zero, zero_add, if_true, one_ne_zero, if_false,
    Fin.reduceEq, one_mul, Option.elim] at hn
  constructor
  · rintro (k | i)
    · exact h.tet (.inl k)
    · fin_cases i <;>
        simp only [OneLoopTorsion.merge, divided, idx, Sum.elim_inr, Fin.zero_eta, Fin.mk_one, Fin.isValue,
          if_true, one_ne_zero, if_false, Fin.reduceAdd, n1, n2, neg_zero, zero_add] <;>
        linarith
  · intro e
    rw [← gluingSum_some N m p (fun l => h.tet (.inr l)) hn e]
    exact h.sum (some e)

variable {t : Fin 2 → Fin 3 → Aˣ} {w : Fin 3 → Fin 3 → Aˣ}

/-- The product of powers in the 2–3 move, in a commutative group. -/
theorem move_aux {G : Type*} [AddCommGroup G] (a b c d u : G) (f : Fin 3 → Fin 3 → ℤ)
    (ht : ∀ l, f l 0 + (f l 1 + f l 2) = 1) (hn : f 0 0 + f 1 0 + f 2 0 = 2) :
    (-u + -(a + b) + (c + d)) +
      ((f 0 0 • -(a + b) + f 0 1 • u + f 0 2 • (-(a + b) + u)) +
       (f 1 0 • -(c + (-b + -d)) + f 1 1 • (b + -c + u) + f 1 2 • (-(c + (-b + -d)) + (b + -c + u))) +
       (f 2 0 • -(-a + -c + d) + f 2 1 • (a + -d + u) + f 2 2 • (-(-a + -c + d) + (a + -d + u)))) =
    ((f 1 2 + f 2 1) • -a + (f 2 2 + f 0 1) • c + (f 0 2 + f 1 1) • (-a + c)) +
      ((f 1 1 + f 2 2) • -b + (f 0 1 + f 1 2) • d + (f 2 1 + f 0 2) • (-b + d)) := by
  have h0 := ht 0
  have h1 := ht 1
  have h2 := ht 2
  have e0 : f 0 0 = 1 - f 0 1 - f 0 2 := by linarith
  have e1 : f 1 0 = 1 - f 1 1 - f 1 2 := by linarith
  have e2 : f 2 0 = 1 - f 2 1 - f 2 2 := by linarith
  have e3 : f 0 1 = 1 - f 0 2 - f 1 1 - f 1 2 - f 2 1 - f 2 2 := by linarith
  rw [e0, e1, e2, e3]
  module

/-- The last shape parameter, from the first two. -/
theorem shape_two {s : Fin 3 → Aˣ} (hs : IsShape s) : s 2 = -((s 0)⁻¹ * (s 1)⁻¹) := by
  have h := hs.prod
  rw [← mul_assoc, ← eq_inv_mul_iff_mul_eq] at h
  rw [h, mul_inv, mul_neg, mul_one]

/-- The units of the move, from `z`, `y`, `(1 - z)⁻¹`, `(1 - y)⁻¹` and `(1 - y z)⁻¹`. -/
theorem TwoThree.units (h : TwoThree t w) :
    (w 0 0 = t 0 0 * t 1 0 ∧ w 1 0 = -(t 0 1 * ((t 1 0)⁻¹ * (t 1 1)⁻¹)) ∧
      w 2 0 = -((t 0 0)⁻¹ * (t 0 1)⁻¹ * t 1 1)) ∧
    (w 1 1 = t 1 0 * (t 0 1)⁻¹ * w 0 1 ∧ w 2 1 = t 0 0 * (t 1 1)⁻¹ * w 0 1) := by
  refine ⟨⟨h.axis 0, ?_, ?_⟩, ?_, ?_⟩
  · rw [h.axis 1, n1, shape_two (h.small 1), mul_neg]
  · rw [h.axis 2, n2, shape_two (h.small 0), neg_mul]
  · obtain ⟨a, b, a1, b1, c, d, u, ⟨ea, eb, -, -, -, -, eu⟩, -, -, ⟨u1, -⟩⟩ := h.relations
    refine Units.ext ?_
    rw [u1, ea, eb, eu, Units.val_mul, Units.val_mul, (h.small 0).one]
  · obtain ⟨a, b, a1, b1, c, d, u, ⟨ea, eb, -, -, -, -, eu⟩, -, -, ⟨-, u2⟩⟩ := h.relations
    refine Units.ext ?_
    rw [u2, ea, eb, eu, Units.val_mul, Units.val_mul, (h.small 1).one]

theorem zeta_two_unit {s : Fin 3 → Aˣ} (hs : IsShape s) : zeta s 2 = -((s 0)⁻¹ * s 1) :=
  Units.ext (by rw [TwoThree.zeta_two_eq hs, Units.val_neg, Units.val_mul])

theorem mk_neg (x : Aˣ) :
    (QuotientGroup.mk (-x) : Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)) = QuotientGroup.mk x :=
  signEq_iff.1 ⟨-1, by simp⟩

/-- **The products `∏ ζ^f` before and after a 2–3 move**, up to the sign. -/
theorem signEq_zetaPow_twoThree (h : TwoThree t w) (s : K → Fin 3 → Aˣ) {c : E → ℤ}
    {f : K ⊕ Fin 3 → Fin 3 → ℤ} (hf : IsFlat (threePattern N m p) (fun o => o.elim 2 c) f) :
    SignEq ((-((w 0 1)⁻¹ * (w 0 0)⁻¹ * (t 0 1 * t 1 1))) * zetaPow (withShapes s w) f)
      (zetaPow (withShapes s t) (merge f)) := by
  have hn := hf.sum none
  simp only [gluingSum, threePattern, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
    Fin.sum_univ_three, zero_mul, add_zero, sum_const_zero, zero_add, if_true, one_ne_zero, if_false,
    Fin.reduceEq, one_mul, Option.elim] at hn
  have aux := move_aux (G := Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)))
    (.ofMul (QuotientGroup.mk (t 0 0))) (.ofMul (QuotientGroup.mk (t 1 0)))
    (.ofMul (QuotientGroup.mk (t 0 1))) (.ofMul (QuotientGroup.mk (t 1 1)))
    (.ofMul (QuotientGroup.mk (w 0 1))) (fun l => f (.inr l)) (fun l => hf.tet (.inr l)) hn
  obtain ⟨⟨w0, w1, w2⟩, u1, u2⟩ := h.units
  have z0 : ∀ s : Fin 3 → Aˣ, zeta s 0 = (s 0)⁻¹ := fun s => by simp [zeta]
  have z1 : ∀ s : Fin 3 → Aˣ, zeta s 1 = s 1 := fun s => by simp [zeta]
  rw [signEq_iff]
  simp only [zetaPow, withShapes, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr, OneLoopTorsion.merge]
  rw [mul_left_comm]
  simp only [QuotientGroup.mk_mul]
  refine congrArg _ ?_
  simp only [Fin.prod_univ_three, Fin.prod_univ_two, z0, z1, zeta_two_unit (h.large _),
    zeta_two_unit (h.small _), divided, idx, if_true, one_ne_zero, if_false, n1, n2, neg_zero, zero_add,
    Fin.reduceAdd, Fin.isValue, w0, w1, w2, u1, u2, QuotientGroup.mk_mul, QuotientGroup.mk_zpow, mk_neg,
    QuotientGroup.mk_inv]
  exact aux

/-- **The 1-loop invariant does not change under a 2–3 move.** The determinant divided by `∏ ζ^f` is the
same, up to the sign, for the pattern with three tetrahedra around the new edge and for the pattern
with two tetrahedra. It is written without division. The integers `f` are any flattening of the
three tetrahedra, and `merge f` is the one that it gives on the two. -/
theorem exists_oneLoop_twoThree [DecidableEq K] (h : TwoThree t w) (s : K → Fin 3 → Aˣ) {c : E → ℤ}
    {f : K ⊕ Fin 3 → Fin 3 → ℤ} (hf : IsFlat (threePattern N m p) (fun o => o.elim 2 c) f)
    (σ : K ⊕ Fin 2 ≃ E) (τ : K ⊕ Fin 3 ≃ Option E) :
    ∃ ε : ℤˣ, oneLoopDet (withShapes s w) (threePattern N m p) τ * zetaPow (withShapes s t) (merge f) =
      ((ε : ℤ) : A) * oneLoopDet (withShapes s t) (twoPattern N m p) σ * zetaPow (withShapes s w) f := by
  obtain ⟨ε, h1⟩ := exists_oneLoopDet_twoThree N m p s h σ τ
  obtain ⟨δ, h2⟩ := signEq_zetaPow_twoThree N m p h s hf
  have hd : ((δ : ℤ) : A) * ((δ : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]
  refine ⟨δ * ε, ?_⟩
  rw [Units.val_mul] at h2
  push_cast at h1 h2 ⊢
  generalize oneLoopDet (withShapes s w) (threePattern N m p) τ = X at *
  generalize oneLoopDet (withShapes s t) (twoPattern N m p) σ = Y at *
  generalize (zetaPow (withShapes s t) (merge f) : A) = P at *
  generalize (zetaPow (withShapes s w) f : A) = Q at *
  linear_combination (-X * P) * hd - (δ : ℤ) * X * h2 + (δ : ℤ) * Q * h1

/-- **Every flattening of the two tetrahedra comes from one of the three.** -/
theorem exists_merge_eq {c : E → ℤ} {g : K ⊕ Fin 2 → Fin 3 → ℤ} (hg : IsFlat (twoPattern N m p) c g) :
    ∃ f, IsFlat (threePattern N m p) (fun o => o.elim 2 c) f ∧ merge f = g := by
  have t0 := hg.tet (.inr 0)
  have t1 := hg.tet (.inr 1)
  -- `x l` is the integer at the angle `1` of the tetrahedron `l`, `y l` the one at the angle `2`.
  let x : Fin 3 → ℤ := fun l => if l = 0 then 0 else
    if l = 1 then g (.inr 0) 2 - 1 + g (.inr 0) 0 + g (.inr 1) 0 else
      g (.inr 0) 0 - 1 + g (.inr 0) 1 + g (.inr 1) 2 + (g (.inr 0) 2 - 1 + g (.inr 0) 0 + g (.inr 1) 0)
  let ax : Fin 3 → ℤ := fun l => g (.inr 0) l + g (.inr 1) (-l)
  let f : K ⊕ Fin 3 → Fin 3 → ℤ := Sum.elim (fun k => g (.inl k)) fun l q =>
    if q = 0 then ax l else if q = 1 then x l else 1 - ax l - x l
  have hm : merge f = g := by
    funext j q
    rcases j with k | i
    · rfl
    · fin_cases i <;> fin_cases q <;>
        simp only [f, ax, x, merge, divided, idx, Sum.elim_inr, Fin.zero_eta, Fin.mk_one, Fin.isValue,
          Fin.reduceFinMk, Fin.reduceEq, if_true, one_ne_zero, if_false, Fin.reduceAdd, n1, n2, neg_zero,
          zero_add] <;>
        linarith
  have ht : ∀ l, f (.inr l) 0 + (f (.inr l) 1 + f (.inr l) 2) = 1 := fun l => by
    simp only [f, Sum.elim_inr, if_true, one_ne_zero, if_false, Fin.reduceEq, Fin.isValue]
    ring
  have hn : f (.inr 0) 0 + f (.inr 1) 0 + f (.inr 2) 0 = 2 := by
    simp only [f, ax, Sum.elim_inr, if_true, n1, n2, neg_zero]
    linarith
  refine ⟨f, ⟨?_, ?_⟩, hm⟩
  · rintro (k | l)
    · exact hg.tet (.inl k)
    · exact ht l
  · rintro (_ | e)
    · simp only [gluingSum, threePattern, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
        Fin.sum_univ_three, zero_mul, add_zero, sum_const_zero, zero_add, if_true, one_ne_zero, if_false,
        Fin.reduceEq, one_mul, Option.elim]
      exact hn
    · change _ = c e
      rw [gluingSum_some N m p ht hn e, hm, hg.sum e]

/-- Shape parameters from `z` and `(1 - z)⁻¹`. -/
theorem exists_shape (z v : Aˣ) (h : (v : A) * (1 - z) = 1) : ∃ s, IsShape s ∧ s 0 = z ∧ s 1 = v := by
  have hv : (↑v⁻¹ : A) = 1 - z := (Units.eq_inv_of_mul_eq_one_right (by rw [mul_comm]; exact h)).symm
  have hz : (z : A) * ↑z⁻¹ = 1 := Units.mul_inv z
  refine ⟨![z, v, -(z⁻¹ * v⁻¹)], ⟨hv, ?_⟩, rfl, rfl⟩
  change ((-(z⁻¹ * v⁻¹) : Aˣ) : A) = 1 - ↑z⁻¹
  rw [Units.val_neg, Units.val_mul, hv]
  linear_combination hz

/-- **The three tetrahedra exist** when `1 - z y` is a unit, for the parameters `z` and `y` of the two. -/
theorem exists_twoThree (ht : ∀ i, IsShape (t i)) (hu : IsUnit (1 - (t 0 0 * t 1 0 : A))) :
    ∃ w, TwoThree t w := by
  obtain ⟨v, hv⟩ := hu
  have e0 := (ht 0).one
  have e1 := (ht 1).one
  have c0 : (t 0 1 : A) * ↑(t 0 1)⁻¹ = 1 := Units.mul_inv _
  have c1 : (t 1 1 : A) * ↑(t 1 1)⁻¹ = 1 := Units.mul_inv _
  have a0 : (t 0 0 : A) * ↑(t 0 0)⁻¹ = 1 := Units.mul_inv _
  have a1 : (t 1 0 : A) * ↑(t 1 0)⁻¹ = 1 := Units.mul_inv _
  have hv' : (↑v⁻¹ : A) * (1 - t 0 0 * t 1 0) = 1 := by rw [← hv]; exact Units.inv_mul v
  rw [e0] at c0
  rw [e1] at c1
  obtain ⟨s0, h0, p0, -⟩ := exists_shape (t 0 0 * t 1 0) v⁻¹ (by rw [Units.val_mul]; exact hv')
  obtain ⟨s1, h1, p1, -⟩ := exists_shape (t 0 1 * t 1 2) (t 1 0 * (t 0 1)⁻¹ * v⁻¹) (by
    simp only [Units.val_mul, (ht 1).two, e0]
    linear_combination hv' - (t 1 0 * ↑v⁻¹ * (1 - ↑(t 1 0)⁻¹) : A) * c0 + (↑v⁻¹ : A) * a1)
  obtain ⟨s2, h2, p2, -⟩ := exists_shape (t 0 2 * t 1 1) (t 0 0 * (t 1 1)⁻¹ * v⁻¹) (by
    simp only [Units.val_mul, (ht 0).two, e1]
    linear_combination hv' - (t 0 0 * ↑v⁻¹ * (1 - ↑(t 0 0)⁻¹) : A) * c1 + (↑v⁻¹ : A) * a0)
  refine ⟨![s0, s1, s2], ht, fun l => ?_, fun l => ?_⟩
  · fin_cases l
    exacts [h0, h1, h2]
  · fin_cases l
    exacts [p0, p1, p2]

/-- Two angles of two shapes, with a third shape parameter that closes the axis, are shape parameters. -/
theorem isShape_mul {p q r : Fin 3 → Aˣ} (hp : IsShape p) (hq : IsShape q) (hr : IsShape r)
    (h : p 0 * q 0 * r 0 = 1) {s : Fin 3 → Aˣ} (s0 : s 0 = q 2 * r 1) (s1 : s 1 = r 2 * p 1)
    (s2 : s 2 = p 2 * q 1) : IsShape s := by
  have hr0 : r 0 = (p 0)⁻¹ * (q 0)⁻¹ := by rw [← mul_inv]; exact (inv_eq_of_mul_eq_one_right h).symm
  have ha : (p 0 : A) * ↑(p 0)⁻¹ = 1 := Units.mul_inv _
  have hb : (q 0 : A) * ↑(q 0)⁻¹ = 1 := Units.mul_inv _
  have hP : (p 1 : A) * (1 - p 0) = 1 := by rw [← hp.one]; exact Units.mul_inv _
  have hQ : (q 1 : A) * (1 - q 0) = 1 := by rw [← hq.one]; exact Units.mul_inv _
  have hR : (r 1 : A) * (1 - ↑(p 0)⁻¹ * ↑(q 0)⁻¹) = 1 := by
    rw [← Units.val_mul, ← hr0, ← hr.one]; exact Units.mul_inv _
  have r2 : (r 2 : A) = 1 - p 0 * q 0 := by rw [hr.two, hr0, ← mul_inv, inv_inv, Units.val_mul]
  have hs : (s 0 : A) * ↑(s 0)⁻¹ = 1 := Units.mul_inv _
  have hs1 : (s 1 : A) * ↑(s 1)⁻¹ = 1 := Units.mul_inv _
  have v0 : (s 0 : A) = (1 - ↑(q 0)⁻¹) * r 1 := by rw [s0, Units.val_mul, hq.two]
  have v1 : (s 1 : A) = (1 - p 0 * q 0) * p 1 := by rw [s1, Units.val_mul, r2]
  have v2 : (s 2 : A) = (1 - ↑(p 0)⁻¹) * q 1 := by rw [s2, Units.val_mul, hp.two]
  have hX : (1 - p 0 * q 0 : A) * r 1 = -(p 0 * q 0) := by
    linear_combination (-(p 0 * q 0) : A) * hR - (r 1 * q 0 * ↑(q 0)⁻¹ : A) * ha - (r 1 : A) * hb
  have hY : 1 - (1 - ↑(q 0)⁻¹ : A) * r 1 = ↑(q 0)⁻¹ * (1 - ↑(p 0)⁻¹) * r 1 := by linear_combination -hR
  have hZ : (1 - ↑(q 0)⁻¹ : A) * q 1 = -↑(q 0)⁻¹ := by
    linear_combination (-↑(q 0)⁻¹ : A) * hQ - (q 1 : A) * hb
  have g1 : (s 1 : A) * (1 - s 0) = 1 := by
    rw [v0, v1]
    linear_combination ((1 - p 0 * q 0) * p 1 : A) * hY + (↑(q 0)⁻¹ * (1 - ↑(p 0)⁻¹) * p 1 : A) * hX -
      (p 0 * (1 - ↑(p 0)⁻¹) * p 1 : A) * hb + (p 1 : A) * ha + hP
  have g2 : (s 0 : A) * s 2 = s 0 - 1 := by
    rw [v0, v2]
    linear_combination (r 1 * (1 - ↑(p 0)⁻¹) : A) * hZ + hY
  constructor
  · linear_combination (-↑(s 1)⁻¹ : A) * g1 + (1 - s 0 : A) * hs1
  · linear_combination (↑(s 0)⁻¹ : A) * g2 - (s 2 - 1 : A) * hs

/-- **The two tetrahedra exist** when the equation of the axis holds. -/
theorem exists_twoThree_of_axis {w : Fin 3 → Fin 3 → Aˣ} (hw : ∀ l, IsShape (w l))
    (h : w 0 0 * w 1 0 * w 2 0 = 1) : ∃ t, TwoThree t w := by
  refine ⟨![![w 1 2 * w 2 1, w 2 2 * w 0 1, w 0 2 * w 1 1], ![w 1 1 * w 2 2, w 0 1 * w 1 2, w 2 1 * w 0 2]],
    fun i => ?_, hw, fun l => ?_⟩
  · fin_cases i
    · exact isShape_mul (hw 0) (hw 1) (hw 2) h rfl rfl rfl
    · exact isShape_mul (hw 0) (hw 2) (hw 1) (by rw [mul_right_comm]; exact h) (mul_comm _ _) (mul_comm _ _)
        (mul_comm _ _)
  · have h1 : w 1 0 = (w 0 0)⁻¹ * (w 2 0)⁻¹ := by
      rw [← mul_inv, eq_comm, inv_eq_of_mul_eq_one_right]; rw [← h, mul_right_comm]
    fin_cases l <;> simp [shape_two (hw _), n1, n2, h1] <;> apply Additive.ofMul.injective <;>
      simp only [ofMul_mul, ofMul_inv] <;> abel

/-- The angle of a tetrahedron at a polar edge is the product of its two parts. -/
theorem TwoThree.polar (h : TwoThree t w) (i : Fin 2) (k : Fin 3) :
    t i (idx i k) = w (k + 1) (if i = 0 then 2 else 1) * w (k + 2) (if i = 0 then 1 else 2) := by
  obtain ⟨⟨w0, w1, w2⟩, u1, u2⟩ := h.units
  have y := shape_two (h.small 0)
  have y' := shape_two (h.small 1)
  have hw := fun l => shape_two (h.large l)
  fin_cases i <;> fin_cases k <;>
    simp only [idx, Fin.zero_eta, Fin.mk_one, Fin.isValue, if_true, one_ne_zero, if_false, Fin.reduceFinMk,
      Fin.reduceAdd, n1, n2, neg_zero, zero_add, y, y', hw, w0, w1, w2, u1, u2, mul_inv, inv_inv, inv_neg,
      neg_mul, mul_neg, neg_neg, neg_inj] <;>
    apply Additive.ofMul.injective <;> simp only [ofMul_mul, ofMul_inv] <;> abel

/-- **The equations correspond**: the equation `e` has the same value for the two patterns. -/
theorem gluingProd_some (h : TwoThree t w) (s : K → Fin 3 → Aˣ) (e : E) :
    gluingProd (withShapes s w) (threePattern N m p (some e)) =
      gluingProd (withShapes s t) (twoPattern N m p e) := by
  have hp : ∀ i k, t i (idx i k) =
      w (k + 1) (if i = 0 then 2 else 1) * w (k + 2) (if i = 0 then 1 else 2) := h.polar
  have a0 : t 0 0 = w 1 2 * w 2 1 := hp 0 0
  have a1 : t 0 1 = w 2 2 * w 0 1 := hp 0 1
  have a2 : t 0 2 = w 0 2 * w 1 1 := hp 0 2
  have b0 : t 1 0 = w 1 1 * w 2 2 := hp 1 0
  have b1 : t 1 2 = w 2 1 * w 0 2 := hp 1 1
  have b2 : t 1 1 = w 0 1 * w 1 2 := hp 1 2
  have w0 := h.axis 0
  have w1 := h.axis 1
  have w2 := h.axis 2
  rw [neg_zero, a0, b0] at w0
  rw [n1, a1, b1] at w1
  rw [n2, a2, b2] at w2
  simp only [gluingProd, threePattern, twoPattern, idx, withShapes, Fintype.prod_sum_type, Sum.elim_inl,
    Sum.elim_inr, Fin.prod_univ_three, Fin.prod_univ_two, if_true, one_ne_zero, if_false, Fin.reduceEq,
    Fin.isValue, Fin.reduceAdd, n1, n2, neg_zero, zero_add, w0, w1, w2, a0, a1, a2, b0, b1, b2]
  refine congrArg _ ?_
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_zpow]
  module

/-- **The equation of the axis holds.** -/
theorem gluingProd_none (h : TwoThree t w) (s : K → Fin 3 → Aˣ) :
    gluingProd (withShapes s w) (threePattern N m p none) = 1 := by
  obtain ⟨⟨w0, w1, w2⟩, -, -⟩ := h.units
  simp only [gluingProd, threePattern, withShapes, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr,
    Fin.prod_univ_three, zpow_zero, prod_const_one, if_true, one_ne_zero, if_false, Fin.reduceEq, zpow_one,
    mul_one, one_mul, w0, w1, w2, neg_mul, mul_neg, neg_neg]
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_inv, ofMul_one]
  abel

end Patterns

end OneLoopTorsion
