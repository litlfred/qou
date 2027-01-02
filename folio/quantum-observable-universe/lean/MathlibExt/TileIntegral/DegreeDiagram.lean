import MathlibExt.TileIntegral.Degree
import MathlibExt.TileIntegral.DiagramKnots
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.IntervalCases

/-!
# The equations of a link diagram with strands of degree `k`

Every region has `k` charges, one for each state, and every crossing has the numbers of quanta of its `k (k - 1) / 2` passes. The charges of
the arcs are the differences of the two regions beside them.

* `States k c A`: the charges of a diagram, with values in an abelian group `A`. For `A = ℤ` these are the states of the sum. For `A = Rˣ`,
  written additively, these are the points at `q = 1`. The value of a tile is the unit of its charge, or the inverse for the sign `-1` (`val`).
* `degree_step`: **the exact equations of a diagram of degree `k`**, for every shift.
* `degree_peak_iff`: **the equations at `q = 1`**. Each pass gives five factors, as a crossing of degree two does.
* `two_jj`, `two_rr`: for `k = 2` there is one pass, and its charges are the charges of the outgoing arcs.
* `three_inner`: for `k = 3` there is one more equation inside each crossing, in the direction that changes no region.
* `arcs_cancel`: in a closed diagram the phases that `MathlibExt.TileIntegral.Degree.arcs` leaves at the crossings cancel.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Degree

/-! ## Any family of passes -/

section Passes

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]

/-- The exact equation of a product of entries, for any shifts `a`, `b`, `c` of the charges. -/
theorem passes_step {p : ι → Rˣ} {f : ι → ℤ → R} (hf : ∀ x, IsTile (p x) (f x)) (j r n a b c : ι → ℤ) :
    (∏ x, crossL (p x) (a x) (b x) (c x) (fun i => p x ^ up (j x) (r x) (n x) i) (fun i => p x ^ down (j x) (r x) (n x) i)) *
        ∏ x, entry (p x) (f x) (j x) (r x) (n x) =
      (∏ x, crossR (p x) (a x) (b x) (c x) (fun i => p x ^ up (j x) (r x) (n x) i) (fun i => p x ^ down (j x) (r x) (n x) i)) *
        ∏ x, entry (p x) (f x) (j x - a x) (r x - b x) (n x - c x) := by
  rw [← prod_mul_distrib, ← prod_mul_distrib]
  exact prod_congr rfl fun x _ => cross_step (hf x) _ _ _ _ _ _

/-- The shapes of a pass: the values of the three upright charges, and the units `1 - z` of the five tiles. -/
structure Pass (R : Type*) [CommRing R] where
  /-- The value of the state of the first strand. -/
  j : Rˣ
  /-- The value of the state of the second strand. -/
  r : Rˣ
  /-- The value of the number of quanta. -/
  n : Rˣ
  /-- `1 - j` -/
  j' : Rˣ
  /-- `1 - r` -/
  r' : Rˣ
  /-- `1 - n` -/
  n' : Rˣ
  /-- `1 - j n` -/
  jn' : Rˣ
  /-- `1 - r n` -/
  rn' : Rˣ
  hj : (j' : R) = 1 - j
  hr : (r' : R) = 1 - r
  hn : (n' : R) = 1 - n
  hjn : (jn' : R) = 1 - j * n
  hrn : (rn' : R) = 1 - r * n

/-- A pass is a crossing with four regions of its own. -/
def Pass.corner (e : Pass R) : Corner R where
  wb := 1
  wr := e.j
  wl := e.r
  wt := e.j * e.r * e.n
  y₁ := 1
  y₂ := 1
  br := e.j'
  bl := e.r'
  lt := e.r * e.jn'
  rt := e.j * e.rn'
  x := e.r * e.j * e.n'
  hbr := by rw [e.hj]; simp
  hbl := by rw [e.hr]; simp
  hlt := by push_cast; rw [e.hjn]; ring
  hrt := by push_cast; rw [e.hrn]; ring
  hx := by push_cast; rw [e.hn]; ring

private theorem ab {G : Type*} [CommGroup G] {a b : G} (h : Additive.ofMul a = Additive.ofMul b) : a = b := h

theorem Pass.corner_u (e : Pass R) : e.corner.u = ![e.j, e.r, e.n] := by
  have h : ∀ j r n : Rˣ, 1 * j / 1 = j ∧ 1 * r / 1 = r ∧ j * r * n * 1 / (r * j) = n := fun j r n =>
    ⟨by simp, by simp, ab (by simp only [ofMul_mul, ofMul_div, ofMul_one]; abel)⟩
  simp only [Corner.u, Pass.corner, (h e.j e.r e.n).1, (h e.j e.r e.n).2.1, (h e.j e.r e.n).2.2]

theorem Pass.corner_v (e : Pass R) : e.corner.v = ![e.j * e.n, e.r * e.n] := by
  have h : ∀ j r n : Rˣ, 1 * (j * r * n) / r = j * n ∧ 1 * (j * r * n) / j = r * n := fun j r n =>
    ⟨ab (by simp only [ofMul_mul, ofMul_div, ofMul_one]; abel), ab (by simp only [ofMul_mul, ofMul_div, ofMul_one]; abel)⟩
  simp only [Corner.v, Pass.corner, h]

theorem Pass.rest (e : Pass R) (a b c : ℤ) :
    e.corner.rest a b c = e.j' ^ a * e.r' ^ b * e.n' ^ c / (e.jn' ^ (a + c) * e.rn' ^ (b + c) * (e.r ^ a * e.j ^ b)) := by
  simp only [Corner.rest, Pass.corner]
  refine ab ?_
  simp only [ofMul_mul, ofMul_div, ofMul_inv, ofMul_zpow, ofMul_one]
  module

/-- **The equation of a family of passes at `q = 1`.** -/
theorem passes_iff (e : ι → Pass R) (a b c : ι → ℤ) :
    (∏ x, crossL 1 (a x) (b x) (c x) ![(e x).j, (e x).r, (e x).n] ![(e x).j * (e x).n, (e x).r * (e x).n] =
      ∏ x, (crossR 1 (a x) (b x) (c x) ![(e x).j, (e x).r, (e x).n] ![(e x).j * (e x).n, (e x).r * (e x).n] : R)) ↔
      ∏ x, ((e x).j' ^ a x * (e x).r' ^ b x * (e x).n' ^ c x) =
        ∏ x, ((e x).jn' ^ (a x + c x) * (e x).rn' ^ (b x + c x) * ((e x).r ^ a x * (e x).j ^ b x)) := by
  have hu : ∀ x, IsUnit (crossR (R := R) 1 (a x) (b x) (c x) (e x).corner.u (e x).corner.v) := fun x => by
    rw [(cross_at_one _ _ _ _ _).2]
    simp only [Corner.one_sub_u, Corner.one_sub_v]
    refine (IsUnit.mul ?_ ?_).mul (Units.isUnit _)
    · exact IsUnit.prod_univ_iff.2 fun i => (Units.isUnit _).pow _
    · exact IsUnit.prod_univ_iff.2 fun i => (Units.isUnit _).pow _
  have hU := IsUnit.prod_univ_iff.2 hu
  simp only [← Pass.corner_u, ← Pass.corner_v, Corner.cross_eq_corner, prod_mul_distrib (f := fun x => crossR _ _ _ _ _ _)]
  rw [hU.mul_eq_left, ← Units.coe_prod, ← Units.val_one, Units.val_inj]
  simp only [Pass.rest]
  rw [prod_div_distrib, div_eq_one]

end Passes

/-! ## Diagrams -/

section Diagrams

variable {κ χ : Type*} {A : Type*} [AddCommGroup A]

/-- The label of a state: for the sign `-1` the states are counted from the other end. -/
def lab (k : ℕ) (c : Crossing κ) (a : ℕ) : ℕ := if c.s = 1 then a else k - 1 - a

/-- The states of the arc between the regions `u` and `v`. -/
def arc (k : ℕ) (c : Crossing κ) (w : κ → ℕ → A) (u v : κ) (a : ℕ) : A := w u (lab k c a) - w v (lab k c a)

theorem arc_add (k : ℕ) (c : Crossing κ) (w w' : κ → ℕ → A) (u v : κ) : arc k c (w + w') u v = arc k c w u v + arc k c w' u v := by
  ext a; simp only [arc, Pi.add_apply]; abel

theorem arc_neg (k : ℕ) (c : Crossing κ) (w : κ → ℕ → A) (u v : κ) : arc k c (-w) u v = -arc k c w u v := by
  ext a; simp only [arc, Pi.neg_apply]; abel

section Additive

variable (k : ℕ) (x x' : ℕ → A) (N N' : ℕ → ℕ → A) (i j : ℕ)

theorem jj_add : jj k (x + x') (N + N') i j = jj k x N i j + jj k x' N' i j := by
  simp only [jj, Pi.add_apply, sum_add_distrib]; abel
theorem rr_add : rr k (x + x') (N + N') i j = rr k x N i j + rr k x' N' i j := by
  simp only [rr, Pi.add_apply, sum_add_distrib]; abel
theorem outX_add : outX k (x + x') (N + N') i = outX k x N i + outX k x' N' i := by
  simp only [outX, Pi.add_apply, sum_add_distrib]; abel
theorem outY_add : outY k (x + x') (N + N') i = outY k x N i + outY k x' N' i := by
  simp only [outY, Pi.add_apply, sum_add_distrib]; abel
theorem jj_neg : jj k (-x) (-N) i j = -jj k x N i j := by simp only [jj, Pi.neg_apply, sum_neg_distrib]; abel
theorem rr_neg : rr k (-x) (-N) i j = -rr k x N i j := by simp only [rr, Pi.neg_apply, sum_neg_distrib]; abel
theorem outX_neg : outX k (-x) (-N) i = -outX k x N i := by simp only [outX, Pi.neg_apply, sum_neg_distrib]; abel
theorem outY_neg : outY k (-x) (-N) i = -outY k x N i := by simp only [outY, Pi.neg_apply, sum_neg_distrib]; abel

end Additive

variable (k : ℕ) (c : χ → Crossing κ)

/-- **The charges of a diagram of degree `k`**: `k` charges for each region and the quanta of each crossing, such that the outgoing states of each
crossing are the differences of the regions beside the outgoing arcs. -/
def States (A : Type*) [AddCommGroup A] : AddSubgroup ((κ → ℕ → A) × (χ → ℕ → ℕ → A)) where
  carrier := {z | ∀ x, ∀ a < k,
    outX k (arc k (c x) z.1 (c x).lft (c x).bot) (z.2 x) a = arc k (c x) z.1 (c x).top (c x).rgt a ∧
    outY k (arc k (c x) z.1 (c x).bot (c x).rgt) (z.2 x) a = arc k (c x) z.1 (c x).lft (c x).top a}
  zero_mem' := fun x a _ => by simp [outX, outY, arc]
  add_mem' := fun {z z'} h h' x a ha => by
    obtain ⟨h1, h2⟩ := h x a ha
    obtain ⟨h3, h4⟩ := h' x a ha
    simp only [Prod.fst_add, Prod.snd_add, arc_add, Pi.add_apply, outX_add, outY_add, h1, h2, h3, h4, and_self]
  neg_mem' := fun {z} h x a ha => by
    obtain ⟨h1, h2⟩ := h x a ha
    simp only [Prod.fst_neg, Prod.snd_neg, arc_neg, Pi.neg_apply, outX_neg, outY_neg, h1, h2, and_self]

/-- The passes of a diagram. -/
abbrev PassIndex (χ : Type*) (k : ℕ) : Type _ := χ × {ij : Fin k × Fin k // ij.1 < ij.2}

variable {k c}

/-- The charge of the first strand at a pass. -/
def passJ (z : States k c A) (x : PassIndex χ k) : A :=
  jj k (arc k (c x.1) z.1.1 (c x.1).lft (c x.1).bot) (z.1.2 x.1) x.2.1.1 x.2.1.2

/-- The charge of the second strand at a pass. -/
def passR (z : States k c A) (x : PassIndex χ k) : A :=
  rr k (arc k (c x.1) z.1.1 (c x.1).bot (c x.1).rgt) (z.1.2 x.1) x.2.1.1 x.2.1.2

/-- The quanta of a pass. -/
def passN (z : States k c A) (x : PassIndex χ k) : A := z.1.2 x.1 x.2.1.1 x.2.1.2

theorem passJ_sub (z m : States k c A) (x : PassIndex χ k) : passJ (z - m) x = passJ z x - passJ m x := by
  rw [sub_eq_add_neg, sub_eq_add_neg, passJ, passJ, passJ, ← jj_neg, ← jj_add, ← arc_neg, ← arc_add]; rfl

theorem passR_sub (z m : States k c A) (x : PassIndex χ k) : passR (z - m) x = passR z x - passR m x := by
  rw [sub_eq_add_neg, sub_eq_add_neg, passR, passR, passR, ← rr_neg, ← rr_add, ← arc_neg, ← arc_add]; rfl

theorem passN_sub (z m : States k c A) (x : PassIndex χ k) : passN (z - m) x = passN z x - passN m x := rfl

variable {R : Type*} [CommRing R] [Fintype χ]

/-- The state sum of a diagram of degree `k`, before the sum: each pass of each crossing gives an entry. -/
def degreeWeight (p : χ → Rˣ) (f : χ → ℤ → R) (z : States k c ℤ) : R := ∏ x : PassIndex χ k, entry (p x.1) (f x.1) (passJ z x) (passR z x) (passN z x)

/-- **The exact equations of a diagram of degree `k`**, for every shift `m`. -/
theorem degree_step {p : χ → Rˣ} {f : χ → ℤ → R} (hf : ∀ x, IsTile (p x) (f x)) (z m : States k c ℤ) :
    (∏ x : PassIndex χ k, crossL (p x.1) (passJ m x) (passR m x) (passN m x) (fun i => p x.1 ^ up (passJ z x) (passR z x) (passN z x) i)
        (fun i => p x.1 ^ down (passJ z x) (passR z x) (passN z x) i)) * degreeWeight p f z =
      (∏ x : PassIndex χ k, crossR (p x.1) (passJ m x) (passR m x) (passN m x) (fun i => p x.1 ^ up (passJ z x) (passR z x) (passN z x) i)
        (fun i => p x.1 ^ down (passJ z x) (passR z x) (passN z x) i)) * degreeWeight p f (z - m) := by
  simp only [degreeWeight, passJ_sub, passR_sub, passN_sub]
  exact passes_step (fun x : PassIndex χ k => hf x.1) _ _ _ _ _ _

/-- The value at `q = 1` of the tiles of a charge: the unit for the charge, and its inverse for the sign `-1`, where the parameter is inverted. -/
def val (c : χ → Crossing κ) (x : PassIndex χ k) (a : Additive Rˣ) : Rˣ := a.toMul ^ ((c x.1).s : ℤ)

/-- The units at a point: the five tiles of every pass have a value other than one, and the difference is a unit. -/
structure GoodPoint (z : States k c (Additive Rˣ)) : Prop where
  j : ∀ x, IsUnit (1 - (val c x (passJ z x) : R))
  r : ∀ x, IsUnit (1 - (val c x (passR z x) : R))
  n : ∀ x, IsUnit (1 - (val c x (passN z x) : R))
  jn : ∀ x, IsUnit (1 - (val c x (passJ z x) : R) * (val c x (passN z x) : R))
  rn : ∀ x, IsUnit (1 - (val c x (passR z x) : R) * (val c x (passN z x) : R))

/-- The shapes of the passes at a point. -/
noncomputable def GoodPoint.pass {z : States k c (Additive Rˣ)} (h : GoodPoint z) (x : PassIndex χ k) : Pass R where
  j := val c x (passJ z x)
  r := val c x (passR z x)
  n := val c x (passN z x)
  j' := (h.j x).unit
  r' := (h.r x).unit
  n' := (h.n x).unit
  jn' := (h.jn x).unit
  rn' := (h.rn x).unit
  hj := rfl
  hr := rfl
  hn := rfl
  hjn := rfl
  hrn := rfl

/-- The shifts that keep the colours: at every region the changes of the `k` charges add up to zero. The colours are fixed in the sum over the
states, so these are the directions of its equations. -/
def KeepsColours (m : States k c ℤ) : Prop := ∀ u, ∑ a ∈ range k, m.1.1 u a = 0

/-- The equation at `q = 1` in the direction `m`. -/
def DegreePeak {z : States k c (Additive Rˣ)} (h : GoodPoint z) (m : States k c ℤ) : Prop :=
  ∏ x, crossL 1 (passJ m x) (passR m x) (passN m x) ![(h.pass x).j, (h.pass x).r, (h.pass x).n]
      ![(h.pass x).j * (h.pass x).n, (h.pass x).r * (h.pass x).n] =
    ∏ x, (crossR 1 (passJ m x) (passR m x) (passN m x) ![(h.pass x).j, (h.pass x).r, (h.pass x).n]
      ![(h.pass x).j * (h.pass x).n, (h.pass x).r * (h.pass x).n] : R)

/-- **The equations of a diagram of degree `k` at `q = 1`**: a product over all passes, with the five factors of a crossing of degree two.
It is the equation of the sum if `m` keeps the colours. -/
theorem degree_peak_iff {z : States k c (Additive Rˣ)} (h : GoodPoint z) (m : States k c ℤ) :
    DegreePeak h m ↔ ∏ x, ((h.pass x).j' ^ passJ m x * (h.pass x).r' ^ passR m x * (h.pass x).n' ^ passN m x) =
      ∏ x, ((h.pass x).jn' ^ (passJ m x + passN m x) * (h.pass x).rn' ^ (passR m x + passN m x) * ((h.pass x).r ^ passJ m x * (h.pass x).j ^ passR m x)) :=
  passes_iff _ _ _ _

/-- For `k = 2` the charge of the only pass is the charge of the outgoing arc of the first strand. -/
theorem two_jj (x : ℕ → A) (N : ℕ → ℕ → A) : jj 2 x N 0 1 = outX 2 x N 1 := by simp [jj, outX]

/-- For `k = 2` the other charge is the charge of the outgoing arc of the second strand. -/
theorem two_rr (y : ℕ → A) (N : ℕ → ℕ → A) : rr 2 y N 0 1 = outY 2 y N 0 := by simp [rr, outY]

/-! ## Degree three -/

/-- The three passes of degree three. -/
theorem prod_three {M : Type*} [CommMonoid M] (g : {ij : Fin 3 × Fin 3 // ij.1 < ij.2} → M) :
    ∏ ij, g ij = g ⟨(1, 2), by decide⟩ * g ⟨(0, 2), by decide⟩ * g ⟨(0, 1), by decide⟩ := by
  rw [show (univ : Finset {ij : Fin 3 × Fin 3 // ij.1 < ij.2}) = {⟨(1, 2), by decide⟩, ⟨(0, 2), by decide⟩, ⟨(0, 1), by decide⟩} by decide,
    prod_insert (by decide), prod_insert (by decide), prod_singleton, mul_assoc]

/-- The quanta of the shift inside one crossing: one quantum more goes directly, and one less in two steps. -/
def innerN : ℕ → ℕ → ℤ
  | 0, 2 => 1
  | 0, 1 => -1
  | 1, 2 => -1
  | _, _ => 0

/-- **The shift inside one crossing** of degree three: it changes no region. -/
def inner [DecidableEq χ] (c : χ → Crossing κ) (x₀ : χ) : States 3 c ℤ :=
  ⟨(0, fun x => if x = x₀ then innerN else 0), fun x a ha => by
    have h0 : ∀ u v, arc 3 (c x) (0 : κ → ℕ → ℤ) u v = 0 := fun u v => by ext; simp [arc]
    simp only [h0]
    by_cases hx : x = x₀
    · simp only [hx, ite_true]; interval_cases a <;> decide
    · simp [hx, outX, outY]⟩

omit [Fintype χ] in
theorem inner_keepsColours [DecidableEq χ] (c : χ → Crossing κ) (x₀ : χ) : KeepsColours (inner c x₀) := fun u => by simp [inner]

/-- **The equation inside a crossing of degree three.** It is the only kind of equation that does not belong to a region. -/
theorem three_inner [DecidableEq χ] {z : States 3 c (Additive Rˣ)} (h : GoodPoint z) (x₀ : χ) :
    DegreePeak h (inner c x₀) ↔
      (1 - ((h.pass (x₀, ⟨(1, 2), by decide⟩)).r : R)) * (1 - ((h.pass (x₀, ⟨(0, 2), by decide⟩)).n : R)) *
          (1 - ((h.pass (x₀, ⟨(0, 1), by decide⟩)).j : R) * ((h.pass (x₀, ⟨(0, 1), by decide⟩)).n : R)) =
        (1 - ((h.pass (x₀, ⟨(1, 2), by decide⟩)).n : R)) * (1 - ((h.pass (x₀, ⟨(0, 1), by decide⟩)).n : R)) *
          (((h.pass (x₀, ⟨(0, 2), by decide⟩)).n : R) * ((h.pass (x₀, ⟨(1, 2), by decide⟩)).r : R)) := by
  set a : PassIndex χ 3 := (x₀, ⟨(1, 2), by decide⟩) with ha
  set b : PassIndex χ 3 := (x₀, ⟨(0, 2), by decide⟩) with hb
  set d : PassIndex χ 3 := (x₀, ⟨(0, 1), by decide⟩) with hd
  have e1 : passJ z a = passJ z b + passN z b := by
    simp [ha, hb, passJ, passN, jj, sum_range_succ]; abel
  have e2 : passR z b = passR z d + passN z d := by
    simp [hb, hd, passR, passN, rr, sum_Ico_succ_top]; abel
  have v : ∀ x : PassIndex χ 3, passJ (inner c x₀) x = (if x = a then 1 else 0) ∧
      passR (inner c x₀) x = (if x = a then 1 else 0) - (if x = b then 1 else 0) ∧
      passN (inner c x₀) x = (if x = b then 1 else 0) - (if x = a then 1 else 0) - (if x = d then 1 else 0) := by
    rintro ⟨x, ⟨⟨i, j⟩, hij⟩⟩
    have h0 : ∀ u v, arc 3 (c x) (0 : κ → ℕ → ℤ) u v = 0 := fun u v => by ext; simp [arc]
    simp only [passJ, passR, passN, inner, h0, ha, hb, hd, Prod.mk.injEq, Subtype.mk.injEq]
    by_cases hx : x = x₀
    · simp only [hx, ite_true, true_and]
      revert hij; revert i j; decide
    · simp [hx, jj, rr]
  rw [degree_peak_iff, Fintype.prod_prod_type, Fintype.prod_prod_type, prod_eq_single x₀, prod_eq_single x₀]
  · rw [prod_three, prod_three]
    have hab : a ≠ b := by simp [ha, hb]
    have had : a ≠ d := by simp [ha, hd]
    have hbd : b ≠ d := by simp [hb, hd]
    simp only [← ha, ← hb, ← hd, (v _).1, (v _).2.1, (v _).2.2, hab, had, hbd, hab.symm, had.symm, hbd.symm, ite_true, ite_false]
    norm_num
    have f1 : (h.pass a).j = (h.pass b).j * (h.pass b).n := by
      change val c a _ = val c b _ * val c b _
      rw [e1, val, val, val, toMul_add, mul_zpow]
    have f2 : (h.pass b).r = (h.pass d).r * (h.pass d).n := by
      change val c b _ = val c d _ * val c d _
      rw [e2, val, val, val, toMul_add, mul_zpow]
    have f3 : (h.pass b).jn' = (h.pass a).j' := Units.ext (by rw [Pass.hjn, Pass.hj, f1, Units.val_mul])
    have f4 : (h.pass d).rn' = (h.pass b).r' := Units.ext (by rw [Pass.hrn, Pass.hr, f2, Units.val_mul])
    have key : ∀ J r r' n₁ B n' n₃ j n D : Rˣ, J * r' * n₁⁻¹ * (B⁻¹ * n') * n₃⁻¹ = r * (j * n) * (J * j⁻¹) * (D⁻¹ * B⁻¹) ↔
        r' * n' * D = n₁ * n₃ * (n * r) := fun J r r' n₁ B n' n₃ j n D => by
      rw [← div_eq_one, ← div_eq_one (a := r' * n' * D)]
      have : J * r' * n₁⁻¹ * (B⁻¹ * n') * n₃⁻¹ / (r * (j * n) * (J * j⁻¹) * (D⁻¹ * B⁻¹)) = r' * n' * D / (n₁ * n₃ * (n * r)) :=
        ab (by simp only [ofMul_mul, ofMul_div, ofMul_inv]; abel)
      rw [this]
    rw [f1, f3, f4, key, ← Units.val_inj]
    simp only [Units.val_mul, Pass.hr, Pass.hn, Pass.hjn]
  · intro x _ hx
    refine prod_eq_one fun ij _ => ?_
    have hne : ∀ kl, (x, ij) ≠ ((x₀, kl) : PassIndex χ 3) := fun kl h' => hx (congrArg Prod.fst h')
    simp [(v _).1, (v _).2.1, (v _).2.2, ha, hb, hd, hne]
  · exact fun h' => absurd (mem_univ _) h'
  · intro x _ hx
    refine prod_eq_one fun ij _ => ?_
    have hne : ∀ kl, (x, ij) ≠ ((x₀, kl) : PassIndex χ 3) := fun kl h' => hx (congrArg Prod.fst h')
    simp [(v _).1, (v _).2.1, (v _).2.2, ha, hb, hd, hne]
  · exact fun h' => absurd (mem_univ _) h'

/-- **A closed diagram**: the arcs that enter the crossings are the arcs that leave them. An arc is the pair of the regions on its left and right. -/
def Closed (c : χ → Crossing κ) : Prop :=
  ∑ x, ({((c x).lft, (c x).bot), ((c x).bot, (c x).rgt)} : Multiset (κ × κ)) =
    ∑ x, ({((c x).top, (c x).rgt), ((c x).lft, (c x).top)} : Multiset (κ × κ))

/-- **The phases at the crossings of a closed diagram cancel.** -/
theorem arcs_cancel (h : Closed c) (k : ℕ) (w : κ → ℕ → ℤ) :
    ∑ x, (arcForm k (w (c x).lft) (w (c x).bot) + arcForm k (w (c x).bot) (w (c x).rgt) - arcForm k (w (c x).top) (w (c x).rgt) -
      arcForm k (w (c x).lft) (w (c x).top)) = 0 := by
  have h' := congrArg ((Multiset.sumAddMonoidHom (M := ℤ)).comp
    (Multiset.mapAddMonoidHom fun a : κ × κ => arcForm k (w a.1) (w a.2))) h
  rw [map_sum, map_sum] at h'
  simp only [AddMonoidHom.comp_apply, Multiset.coe_mapAddMonoidHom, Multiset.coe_sumAddMonoidHom, Multiset.insert_eq_cons, Multiset.map_cons,
    Multiset.map_singleton, Multiset.sum_cons, Multiset.sum_singleton] at h'
  simp only [sub_sub]
  rw [sum_sub_distrib, h', sub_self]

/-- The diagrams of the figure-eight knot, of the knot `5_2` and of the Whitehead link are closed. -/
theorem closed_examples : Closed figureEight ∧ Closed fiveTwo ∧ Closed whitehead := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold Closed <;> decide

end Diagrams

end MathlibExt.TileIntegral.Degree
