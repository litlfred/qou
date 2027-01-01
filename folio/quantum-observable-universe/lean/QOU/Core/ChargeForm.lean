import QOU.Core.ExtendedBlochRing
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Fintype.BigOperators

/-!
# Charge lines, a symmetric form, and the extended Bloch class

Nahm's equation `1 − z_i = ∏_j z_j ^ A_ij` has a Bloch class because `A` is symmetric. The general form of
this statement has charges. The data (`ChargeForm ι κ`) are

* a lattice of lines `k : κ`, and tiles `a : ι` with a charge `l a k` on each line and a sign `s a`;
* a symmetric integer form `B` on the lines.

A point has a logarithm `u k` for each line. The tile `a` has the shape `z_a` with `log z_a = ∑_k l a k u_k`,
and the equations are `∑_a s_a l_ak log (1 − z_a) = ∑_j B_kj u_j`, one for each line.

* `sum_pairing`: for every alternating pairing `β`, `∑_a s_a β(log z_a, log (1 − z_a)) = ∑_k β(u_k, t_k)`,
  where `t_k` is the error in the equation `k`. So an error is the only obstruction.
* `extClass_mem`: **the class `∑_a s_a [z_a]` of every point is in the extended Bloch group**, over every
  commutative ring.
* `nahm`, `diagram`: Nahm's equation is the case of one line for each tile. A link diagram gives a charge
  form with five tiles for each crossing and one line for each region, and a crossing adds the product of
  two charges to `B`.
* `rows_of_symm`, `symm_of_wedge_eq_zero`: if `log (1 − z_a) = ∑_j Q_aj u_j` with integers `Q`, then the
  class is in the extended Bloch group exactly when `∑_a s_a l_ak Q_aj` is symmetric.

No field, order, limit or value of a shape enters.

-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group, in Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
-- Ref: [cho-murakami2013] Cho, Murakami, Optimistic limits of the colored Jones polynomials, J. Korean Math. Soc. 50 (2013) 641-693.
-/

set_option autoImplicit false

namespace QOU.Core.ChargeForm

open QOU.Core.AlternatingSquare QOU.Core.ExtendedBlochRing

noncomputable section

/-- **Charge data**: tiles with charges and signs, and a symmetric form on the lines. -/
structure ChargeForm (ι κ : Type*) where
  /-- The charge of a tile on a line. -/
  l : ι → κ → ℤ
  /-- The sign, or the multiplicity, of a tile. -/
  s : ι → ℤ
  /-- The form on the lines. -/
  B : κ → κ → ℤ
  symm : ∀ j k, B j k = B k j

variable {ι κ E A : Type*} [Fintype ι] [Fintype κ] [AddCommGroup E] [AddCommGroup A]

/-- The logarithm `∑_k l_ak u_k` of the tile `a`. -/
def ChargeForm.tileLog (Q : ChargeForm ι κ) (u : κ → E) (a : ι) : E := ∑ k, Q.l a k • u k

/-- A symmetric form has no alternating part. -/
theorem sum_symm_eq_zero [DecidableEq κ] (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0) {B : κ → κ → ℤ}
    (hB : ∀ j k, B j k = B k j) (u : κ → E) : ∑ k, ∑ j, B k j • β (u k) (u j) = 0 := by
  have key : ∀ S : Finset κ, ∑ k ∈ S, ∑ j ∈ S, B k j • β (u k) (u j) = 0 := fun S => by
    induction S using Finset.induction_on with
    | empty => simp
    | insert a S ha ih =>
      have h : ∀ k, B k a • β (u k) (u a) = -(B a k • β (u a) (u k)) := fun k => by
        rw [hB k a, antisymm_of_alternating hβ (u a) (u k), zsmul_neg]
      rw [Finset.sum_insert ha, Finset.sum_insert ha, hβ]
      simp only [Finset.sum_insert ha, Finset.sum_add_distrib, ih, h, Finset.sum_neg_distrib, zsmul_zero]
      abel
  exact key Finset.univ

/-- **The pairing of a charge form.** The sum over the tiles is the sum over the lines of the pairing with
the error `t` of the equations. -/
theorem sum_pairing [DecidableEq κ] (Q : ChargeForm ι κ) (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0) {u t : κ → E}
    {f : ι → E} (h : ∀ k, ∑ a, (Q.s a * Q.l a k) • f a = ∑ j, Q.B k j • u j + t k) :
    ∑ a, Q.s a • β (Q.tileLog u a) (f a) = ∑ k, β (u k) (t k) := by
  have h1 : ∀ a, Q.s a • β (Q.tileLog u a) (f a) = ∑ k, β (u k) ((Q.s a * Q.l a k) • f a) := fun a => by
    rw [ChargeForm.tileLog, map_sum, AddMonoidHom.finsetSum_apply, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_zsmul, AddMonoidHom.zsmul_apply, map_zsmul, mul_zsmul]
  simp only [h1]
  rw [Finset.sum_comm]
  simp only [← map_sum, h, map_add, Finset.sum_add_distrib]
  simp only [map_sum, map_zsmul]
  rw [sum_symm_eq_zero β hβ Q.symm, zero_add]

/-! ### Points and their classes -/

variable {R : Type*} [CommRing R]

/-- **A point of a charge form** in a ring with logarithms. -/
structure Point (D : LogData R E) (Q : ChargeForm ι κ) where
  /-- The logarithms of the lines. -/
  u : κ → E
  /-- The shapes. -/
  z : ι → R
  /-- The logarithms of the complements. -/
  f : ι → E
  hz : ∀ a, D.IsLog (Q.tileLog u a) (z a)
  hf : ∀ a, D.IsLog (f a) (1 - z a)
  rows : ∀ k, ∑ a, (Q.s a * Q.l a k) • f a = ∑ j, Q.B k j • u j

variable {D : LogData R E} {Q : ChargeForm ι κ}

/-- The flattening of a tile. -/
def Point.flat (p : Point D Q) (a : ι) : Flat D := ⟨p.z a, Q.tileLog p.u a, p.f a, p.hz a, p.hf a⟩

/-- **The extended class** `∑_a s_a [z_a; log z_a, log (1 − z_a)]` of a point. -/
def Point.extClass (p : Point D Q) : ExtPre D := ∑ a, Q.s a • ExtPre.of (p.flat a)

/-- **The class of every point is in the extended Bloch group.** -/
theorem Point.extClass_mem [DecidableEq κ] (p : Point D Q) : p.extClass ∈ ExtBloch D := by
  rw [ExtBloch, AddMonoidHom.mem_ker, Point.extClass, map_sum]
  simp only [map_zsmul, dehn_of]
  refine (sum_pairing Q wedge wedge_self (t := 0) fun k => ?_).trans ?_
  · exact (p.rows k).trans (add_zero _).symm
  · simp only [Pi.zero_apply, map_zero, Finset.sum_const_zero]

/-- The image of a point under a map of rings with logarithms. -/
def Point.map {R' E' : Type*} [CommRing R'] [AddCommGroup E'] {D' : LogData R' E'} (p : Point D Q)
    (φ : Hom D D') : Point D' Q where
  u k := φ.log (p.u k)
  z a := φ.ring (p.z a)
  f a := φ.log (p.f a)
  hz a := by
    have h := φ.isLog (p.hz a)
    rwa [ChargeForm.tileLog, map_sum, Finset.sum_congr rfl fun k _ => map_zsmul φ.log _ _] at h
  hf a := (φ.isLog (p.hf a)).congr (by rw [map_sub, map_one])
  rows k := by
    have h := congrArg φ.log (p.rows k)
    simpa only [map_sum, map_zsmul] using h

/-- **The class is natural.** -/
theorem Point.map_extClass {R' E' : Type*} [CommRing R'] [AddCommGroup E'] {D' : LogData R' E'}
    (p : Point D Q) (φ : Hom D D') : ExtendedBlochRing.map φ p.extClass = (p.map φ).extClass := by
  rw [Point.extClass, Point.extClass, map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [map_zsmul, map_of]
  refine congrArg (fun t => Q.s a • ExtPre.of t) (Flat.ext rfl ?_ rfl)
  exact (map_sum φ.log _ _).trans (Finset.sum_congr rfl fun k _ => map_zsmul φ.log _ _)

/-! ### Nahm's equation -/

/-- **Nahm's equation** `1 − z_i = ∏_j z_j ^ A_ij`: one line for each tile, with charge one. -/
def nahm [DecidableEq ι] (A : ι → ι → ℤ) (hA : ∀ i j, A i j = A j i) : ChargeForm ι ι where
  l a k := if a = k then 1 else 0
  s _ := 1
  B := A
  symm := hA

/-- The equations of `nahm A` are `log (1 − z_k) = ∑_j A_kj log z_j`. -/
theorem nahm_rows [DecidableEq ι] {A : ι → ι → ℤ} (hA : ∀ i j, A i j = A j i) (f : ι → E) (k : ι) :
    ∑ a, ((nahm A hA).s a * (nahm A hA).l a k) • f a = f k := by
  simp [nahm]

/-! ### Logarithms in the lattice of the lines -/

/-- If every `log (1 − z_a)` is an integer combination `∑_j q_aj u_j`, then the equations hold for the form
`B_kj = ∑_a s_a l_ak q_aj`. -/
theorem rows_of_symm (l : ι → κ → ℤ) (s : ι → ℤ) (q : ι → κ → ℤ) (u : κ → E) (k : κ) :
    ∑ a, (s a * l a k) • (∑ j, q a j • u j) = ∑ j, (∑ a, s a * l a k * q a j) • u j := by
  simp only [Finset.smul_sum, Finset.sum_smul, mul_zsmul]
  exact Finset.sum_comm

/-- The pairing `x_j y_k − x_k y_j` of two integer vectors. -/
def minor (j k : κ) : (κ → ℤ) →+ (κ → ℤ) →+ ℤ :=
  AddMonoidHom.mk' (fun x => AddMonoidHom.mk' (fun y => x j * y k - x k * y j) fun y y' => by
    simp only [Pi.add_apply]; ring) fun x x' => by
    ext1 y
    change (x + x') j * y k - (x + x') k * y j = (x j * y k - x k * y j) + (x' j * y k - x' k * y j)
    simp only [Pi.add_apply]; ring

/-- **The symmetry of the form is necessary.** If the class of free lines is in the kernel, then the form is
symmetric. -/
theorem symm_of_wedge_eq_zero (l : ι → κ → ℤ) (s : ι → ℤ) (q : ι → κ → ℤ)
    (h : ∑ a, s a • wedge (l a) (q a) = 0) (j k : κ) :
    ∑ a, s a * l a j * q a k = ∑ a, s a * l a k * q a j := by
  have hm : ∀ x, minor (κ := κ) j k x x = 0 := fun x => by
    change x j * x k - x k * x j = 0
    ring
  have h1 := congrArg (lift (minor j k) hm) h
  simp only [map_sum, map_zsmul, lift_wedge, map_zero] at h1
  rw [← sub_eq_zero, ← Finset.sum_sub_distrib, ← h1]
  refine Finset.sum_congr rfl fun a _ => ?_
  change _ = s a • (l a j * q a k - l a k * q a j)
  rw [smul_eq_mul]
  ring

/-! ### Link diagrams -/

/-- **A crossing**: the four regions around it, with `j` opposite to `l` and `k` opposite to `m`, and the
sign. -/
structure Crossing (κ : Type*) where
  /-- The first region. -/
  j : κ
  /-- The second region. -/
  k : κ
  /-- The region opposite to `j`. -/
  l : κ
  /-- The region opposite to `k`. -/
  m : κ
  /-- The sign of the crossing. -/
  s : ℤ

variable {χ : Type*} [Fintype χ] [DecidableEq κ]

/-- The charge `w_x / w_y` of two regions. An arc of the diagram has the charge of its two sides. -/
def side (x y : κ) (r : κ) : ℤ := (if r = x then 1 else 0) - (if r = y then 1 else 0)

/-- The charges of the five tiles at a crossing: `w_l/w_m`, `w_l/w_k`, `w_j w_l/(w_k w_m)`, `w_m/w_j` and
`w_k/w_j`. -/
def Crossing.charge (c : Crossing κ) : Fin 5 → κ → ℤ :=
  ![side c.l c.m, side c.l c.k, side c.j c.k + side c.l c.m, side c.m c.j, side c.k c.j]

/-- The signs of the five tiles at a positive crossing. -/
def tileSign : Fin 5 → ℤ := ![-1, -1, 1, 1, 1]

/-- **The charge form of a link diagram.** Each crossing adds the symmetric product of the charges
`w_m/w_j` and `w_k/w_j` of its two lines to the form. -/
def diagram (c : χ → Crossing κ) : ChargeForm (χ × Fin 5) κ where
  l a := (c a.1).charge a.2
  s a := (c a.1).s * tileSign a.2
  B p r := ∑ x, (c x).s * (side (c x).m (c x).j p * side (c x).k (c x).j r +
    side (c x).k (c x).j p * side (c x).m (c x).j r)
  symm p r := Finset.sum_congr rfl fun x _ => by ring

end

end QOU.Core.ChargeForm
