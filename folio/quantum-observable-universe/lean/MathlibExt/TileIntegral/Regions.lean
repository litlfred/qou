import MathlibExt.TileIntegral.Diagram
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FinCases

/-!
# The region equations of a link diagram

For meridians equal to one, the peak equations of a diagram are one polynomial equation for each region. With a value
`w r` for each region, a crossing with the regions `b`, `r`, `t`, `l` (below, right, above, left) contributes

* `x / ((w l - w t) (w r - w t))` above and `x / ((w b - w r) (w b - w l))` below,
* `(w b - w r) (w r - w t) / x` on the right and `(w b - w l) (w l - w t) / x` on the left,

with `x = w l w r - w t w b`, and the inverses for the other sign.

* `peak_iff_regions`: the peak equations hold for every shift exactly when `∏ regNum = ∏ regDen` at every region. The two
  sides are polynomials in the `w r`, so the condition makes sense in every commutative ring.
* `regNum_turn`: a quarter turn of the crossing with the opposite sign gives the same equations. So they depend on the
  crossing and not on the direction of time.
-/

-- Ref: [cho2013] Cho, Optimistic limits of colored Jones polynomials and complex volumes of hyperbolic links, arXiv:1303.3701, Proposition 1.1.
-- Ref: [yoon2018] Yoon, On the potential functions for a link diagram, arXiv:1810.09080, Section 2.1: over the complex numbers the factors at a region are the cross-ratios around its edge.

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R] {κ χ : Type*} [Fintype χ] [DecidableEq κ]

namespace Crossing

variable (c : Crossing κ) (w : κ → R)

/-- The four-term difference. -/
def xx : R := w c.lft * w c.rgt - w c.top * w c.bot

/-- The factors above the line, for the sign `1`. -/
def upper (r : κ) : R := (if r = c.top then c.xx w else 1) * (if r = c.bot then c.xx w else 1) *
  (if r = c.rgt then (w c.bot - w c.rgt) * (w c.rgt - w c.top) else 1) *
  (if r = c.lft then (w c.bot - w c.lft) * (w c.lft - w c.top) else 1)

/-- The factors below the line, for the sign `1`. -/
def lower (r : κ) : R := (if r = c.top then (w c.lft - w c.top) * (w c.rgt - w c.top) else 1) *
  (if r = c.bot then (w c.bot - w c.rgt) * (w c.bot - w c.lft) else 1) *
  (if r = c.rgt then c.xx w else 1) * (if r = c.lft then c.xx w else 1)

/-- The numerator of a crossing at a region. -/
def regNum (r : κ) : R := if c.s = 1 then c.upper w r else c.lower w r

/-- The denominator of a crossing at a region. -/
def regDen (r : κ) : R := if c.s = 1 then c.lower w r else c.upper w r

/-- A quarter turn with the opposite sign. -/
def turn : Crossing κ := ⟨c.lft, c.bot, c.rgt, c.top, -c.s⟩

/-- **A quarter turn of the picture changes the sign of the crossing and not the equations.** -/
theorem regNum_turn (r : κ) : c.turn.regNum w r * c.regDen w r = c.turn.regDen w r * c.regNum w r := by
  have hx : c.turn.xx w = -c.xx w := by simp only [turn, xx]; ring
  have key : c.turn.lower w r * c.lower w r = c.turn.upper w r * c.upper w r := by
    have i : ∀ (p : Prop) [Decidable p] {a b a' b' : R}, a * b = a' * b' →
        (if p then a else 1) * (if p then b else 1) = (if p then a' else 1) * if p then b' else 1 := by
      intro p _ a b a' b' h; split_ifs <;> simp [h]
    have e1 : c.turn.lower w r = (if r = c.rgt then (w c.top - w c.rgt) * (w c.bot - w c.rgt) else 1) *
        (if r = c.lft then (w c.lft - w c.bot) * (w c.lft - w c.top) else 1) * (if r = c.bot then -c.xx w else 1) *
        (if r = c.top then -c.xx w else 1) := by rw [← hx]; rfl
    have e2 : c.turn.upper w r = (if r = c.rgt then -c.xx w else 1) * (if r = c.lft then -c.xx w else 1) *
        (if r = c.bot then (w c.lft - w c.bot) * (w c.bot - w c.rgt) else 1) *
        (if r = c.top then (w c.lft - w c.top) * (w c.top - w c.rgt) else 1) := by rw [← hx]; rfl
    rw [e1, e2, lower, upper]
    have h1 := i (r = c.rgt) (a := (w c.top - w c.rgt) * (w c.bot - w c.rgt)) (b := c.xx w) (a' := -c.xx w)
      (b' := (w c.bot - w c.rgt) * (w c.rgt - w c.top)) (by ring)
    have h2 := i (r = c.lft) (a := (w c.lft - w c.bot) * (w c.lft - w c.top)) (b := c.xx w) (a' := -c.xx w)
      (b' := (w c.bot - w c.lft) * (w c.lft - w c.top)) (by ring)
    have h3 := i (r = c.bot) (a := -c.xx w) (b := (w c.bot - w c.rgt) * (w c.bot - w c.lft))
      (a' := (w c.lft - w c.bot) * (w c.bot - w c.rgt)) (b' := c.xx w) (by ring)
    have h4 := i (r = c.top) (a := -c.xx w) (b := (w c.lft - w c.top) * (w c.rgt - w c.top))
      (a' := (w c.lft - w c.top) * (w c.top - w c.rgt)) (b' := c.xx w) (by ring)
    have h := congrArg₂ (· * ·) (congrArg₂ (· * ·) h1 h2) (congrArg₂ (· * ·) h3 h4)
    linear_combination h
  rcases Int.units_eq_one_or c.s with h | h
  · have h' : c.turn.s ≠ 1 := by simp [turn, h]
    simp only [regNum, regDen, h, h', ite_true, ite_false]; exact key
  · have h' : c.turn.s = 1 := by simp [turn, h]
    have h2 : c.s ≠ 1 := by rw [h]; decide
    simp only [regNum, regDen, h2, h', ite_true, ite_false]; linear_combination -key

end Crossing

/-- The corner of a crossing for units `w` with unit differences, and meridians one. -/
noncomputable def cornerOf (c : Crossing κ) (w : κ → Rˣ) (h1 : IsUnit ((w c.bot : R) - w c.rgt)) (h2 : IsUnit ((w c.bot : R) - w c.lft))
    (h3 : IsUnit ((w c.lft : R) - w c.top)) (h4 : IsUnit ((w c.rgt : R) - w c.top))
    (h5 : IsUnit (c.xx fun r => (w r : R))) : Corner R where
  wb := w c.bot
  wr := w c.rgt
  wt := w c.top
  wl := w c.lft
  y₁ := 1
  y₂ := 1
  br := h1.unit
  bl := h2.unit
  lt := h3.unit
  rt := h4.unit
  x := h5.unit
  hbr := by simp
  hbl := by simp
  hlt := by simp
  hrt := by simp
  hx := by simp [Crossing.xx]

/-- The units at all crossings of a diagram. -/
structure Good (c : χ → Crossing κ) (w : κ → Rˣ) : Prop where
  br : ∀ x, IsUnit ((w (c x).bot : R) - w (c x).rgt)
  bl : ∀ x, IsUnit ((w (c x).bot : R) - w (c x).lft)
  lt : ∀ x, IsUnit ((w (c x).lft : R) - w (c x).top)
  rt : ∀ x, IsUnit ((w (c x).rgt : R) - w (c x).top)
  x : ∀ x, IsUnit ((c x).xx fun r => (w r : R))

variable {c : χ → Crossing κ} {w : κ → Rˣ}

/-- The corners of the diagram. -/
noncomputable def Good.corner (h : Good (R := R) c w) (x : χ) : Corner R :=
  cornerOf (c x) w (h.br x) (h.bl x) (h.lt x) (h.rt x) (h.x x)

/-- The peak equations in the direction `m`. -/
def Peak (c : χ → Crossing κ) (e : χ → Corner R) (m : κ → ℤ) : Prop :=
  ∏ x, crossL 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v =
    ∏ x, crossR 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v

theorem rest_add (e : Corner R) (a b c a' b' c' : ℤ) :
    e.rest (a + a') (b + b') (c + c') = e.rest a b c * e.rest a' b' c' := by
  have : ∀ {G : Type _} [AddCommGroup G] (br bl x lt rt y₁ y₂ : G),
      (a + a') • br + (b + b') • bl + (c + c') • x + -((a + a' + (c + c')) • lt) + -((b + b' + (c + c')) • rt) +
        -((a + a') • y₂ + (b + b') • y₁) =
      (a • br + b • bl + c • x + -((a + c) • lt) + -((b + c) • rt) + -(a • y₂ + b • y₁)) +
      (a' • br + b' • bl + c' • x + -((a' + c') • lt) + -((b' + c') • rt) + -(a' • y₂ + b' • y₁)) := by
    intros; module
  exact this (G := Additive Rˣ) e.br e.bl e.x e.lt e.rt e.y₁ e.y₂

omit [DecidableEq κ] in
theorem jj_add (c : Crossing κ) (k m : κ → ℤ) : c.jj (k + m) = c.jj k + c.jj m := by simp [Crossing.jj]; ring
omit [DecidableEq κ] in
theorem rr_add (c : Crossing κ) (k m : κ → ℤ) : c.rr (k + m) = c.rr k + c.rr m := by simp [Crossing.rr]; ring
omit [DecidableEq κ] in
theorem nn_add (c : Crossing κ) (k m : κ → ℤ) : c.nn (k + m) = c.nn k + c.nn m := by simp [Crossing.nn]; ring

/-- What is left at the crossings, as a character of the shifts. -/
def restHom (c : χ → Crossing κ) (e : χ → Corner R) : Multiplicative (κ → ℤ) →* Rˣ :=
  MonoidHom.mk' (fun m => ∏ x, (e x).rest ((c x).jj m.toAdd) ((c x).rr m.toAdd) ((c x).nn m.toAdd)) fun m m' => by
    simp only [toAdd_mul, jj_add, rr_add, nn_add, rest_add, prod_mul_distrib]

theorem rest_single (c : Crossing κ) (e : Corner R) (h1 : e.y₁ = 1) (h2 : e.y₂ = 1) (r : κ) :
    e.rest (c.jj (Pi.single r 1)) (c.rr (Pi.single r 1)) (c.nn (Pi.single r 1)) =
      (((if r = c.top then e.x / (e.lt * e.rt) else 1) * (if r = c.bot then e.x / (e.br * e.bl) else 1) *
        (if r = c.rgt then e.br * e.rt / e.x else 1) * (if r = c.lft then e.bl * e.lt / e.x else 1))) ^ (c.s : ℤ) := by
  have key : ∀ {G : Type _} [AddCommGroup G] (t b g l s : ℤ) (br bl x lt rt : G),
      (s * (g - b)) • br + (s * (l - b)) • bl + (s * (t + b - l - g)) • x +
        -((s * (g - b) + s * (t + b - l - g)) • lt) + -((s * (l - b) + s * (t + b - l - g)) • rt) =
      s • (t • (x - (lt + rt)) + b • (x - (br + bl)) + g • (br + rt - x) + l • (bl + lt - x)) := by
    intros; module
  have h := key (G := Additive Rˣ) (if r = c.top then 1 else 0) (if r = c.bot then 1 else 0)
    (if r = c.rgt then 1 else 0) (if r = c.lft then 1 else 0) c.s e.br e.bl e.x e.lt e.rt
  have e1 : ∀ (p : Prop) [Decidable p] (g : Rˣ), (if p then g else 1) = g ^ (if p then (1 : ℤ) else 0) := by
    intro p _ g; split_ifs <;> simp
  have e2 : ∀ y : κ, (Pi.single r (1 : ℤ) : κ → ℤ) y = if r = y then 1 else 0 := fun y => by
    rw [Pi.single_apply]; simp only [eq_comm]
  rw [Corner.rest, h1, h2, one_zpow, one_zpow, one_mul, inv_one, mul_one]
  simp only [Crossing.jj, Crossing.rr, Crossing.nn, e2, e1]
  exact h

/-- The factors of `Crossing.upper` as units. -/
def upU (c : Crossing κ) (e : Corner R) (r : κ) : Rˣ := (if r = c.top then e.x else 1) * (if r = c.bot then e.x else 1) *
  (if r = c.rgt then e.br * e.rt else 1) * (if r = c.lft then e.bl * e.lt else 1)

/-- The factors of `Crossing.lower` as units. -/
def loU (c : Crossing κ) (e : Corner R) (r : κ) : Rˣ := (if r = c.top then e.lt * e.rt else 1) *
  (if r = c.bot then e.br * e.bl else 1) * (if r = c.rgt then e.x else 1) * (if r = c.lft then e.x else 1)

theorem rest_single' (c : Crossing κ) (e : Corner R) (h1 : e.y₁ = 1) (h2 : e.y₂ = 1) (r : κ) :
    e.rest (c.jj (Pi.single r 1)) (c.rr (Pi.single r 1)) (c.nn (Pi.single r 1)) =
      (upU c e r / loU c e r) ^ (c.s : ℤ) := by
  have i : ∀ (p : Prop) [Decidable p] (a b : Rˣ), (if p then a / b else 1) = (if p then a else 1) / if p then b else 1 := by
    intro p _ a b; split_ifs <;> simp
  rw [rest_single c e h1 h2]
  simp only [i, upU, loU, div_mul_div_comm]

omit [Fintype χ] in
theorem Good.num (h : Good (R := R) c w) (x : χ) (r : κ) : (c x).regNum (fun r => (w r : R)) r =
    (if (c x).s = 1 then upU (c x) (h.corner x) r else loU (c x) (h.corner x) r : Rˣ) := by
  simp only [Crossing.regNum, Crossing.upper, Crossing.lower, upU, loU, Good.corner, cornerOf, apply_ite (Units.val (α := R)),
    Units.val_mul, IsUnit.unit_spec, Units.val_one]

omit [Fintype χ] in
theorem Good.den (h : Good (R := R) c w) (x : χ) (r : κ) : (c x).regDen (fun r => (w r : R)) r =
    (if (c x).s = 1 then loU (c x) (h.corner x) r else upU (c x) (h.corner x) r : Rˣ) := by
  simp only [Crossing.regDen, Crossing.upper, Crossing.lower, upU, loU, Good.corner, cornerOf, apply_ite (Units.val (α := R)),
    Units.val_mul, IsUnit.unit_spec, Units.val_one]

/-- **The peak equations are the region equations.** -/
theorem peak_iff_regions [Fintype κ] (h : Good (R := R) c w) :
    (∀ m, Peak c h.corner m) ↔
      ∀ r, ∏ x, (c x).regNum (fun r => (w r : R)) r = ∏ x, (c x).regDen (fun r => (w r : R)) r := by
  have h1 : (∀ m, Peak c h.corner m) ↔ restHom c h.corner = 1 := by
    simp only [Peak, peak_iff_corner]
    exact ⟨fun H => MonoidHom.ext fun m => H m.toAdd, fun H m => DFunLike.congr_fun H (Multiplicative.ofAdd m)⟩
  have h2 : restHom c h.corner = 1 ↔ ∀ r, restHom c h.corner (.ofAdd (Pi.single r 1)) = 1 := by
    refine ⟨fun H r => by rw [H]; rfl, fun H => MonoidHom.ext fun m => ?_⟩
    have hm : m = ∏ r, Multiplicative.ofAdd (Pi.single r (1 : ℤ) : κ → ℤ) ^ (m.toAdd r) := by
      apply Multiplicative.toAdd.injective
      rw [toAdd_prod]
      ext y
      simp [Pi.single_apply, Finset.sum_apply]
    rw [hm, map_prod, MonoidHom.one_apply]
    exact prod_eq_one fun r _ => by rw [map_zpow, H r, one_zpow]
  rw [h1, h2]
  refine forall_congr' fun r => ?_
  simp only [h.num, h.den, ← Units.coe_prod, Units.val_inj]
  conv_rhs => rw [← div_eq_one, ← prod_div_distrib]
  change ∏ x, (h.corner x).rest ((c x).jj (Pi.single r 1)) ((c x).rr (Pi.single r 1)) ((c x).nn (Pi.single r 1)) = 1 ↔ _
  rw [prod_congr rfl fun x _ => ?_]
  rw [rest_single' _ _ rfl rfl]
  rcases Int.units_eq_one_or (c x).s with hs | hs
  · simp [hs]
  · have h2 : ¬ ((-1 : ℤˣ) = 1) := by decide
    simp [hs, h2]

end MathlibExt.TileIntegral
