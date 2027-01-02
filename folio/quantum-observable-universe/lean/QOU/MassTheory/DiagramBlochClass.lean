import MathlibExt.TileIntegral.DiagramKnots
import MathlibExt.TileIntegral.Moves
import QOU.Core.ChargeForm
import QOU.MassTheory.PreBlochSymmetry

/-!
# The Bloch class of a link diagram, and the figure-eight knot from its braid word

A point of the region equations gives five shapes at each crossing (`MathlibExt.TileIntegral.Regions`). Three tiles are
upright and two are upside down, so the class of the diagram is the sum over the crossings of
`s ([w_r/w_b] + [w_l/w_b] + [w_t w_b/(w_l w_r)] - [w_t/w_l] - [w_t/w_r])` (`diagramClass`).

* `form_eq`, `charge_eq`: the charges and the form that the braiding gives are those of `QOU.Core.ChargeForm.diagram`. So
  the rule stated there for a diagram is a consequence of the splitting of the crossing in
  `MathlibExt.TileIntegral.braiding_entry`, and every point has a class in the extended Bloch group.
* `two_smul_bigon`: the class of the two crossings of the second Reidemeister move is zero, up to `2`. The shapes cancel
  in pairs `z`, `1/z`.
* `figureEight_diagramClass`: **the twenty tiles of the closed braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻¹` have the class `[1 - ω] - [ω]`**, for
  `ω² - ω + 1 = 0`, over every commutative ring in which `6` is a unit. This is `-2 [ω] + c` with `c = [ω] + [1 - ω]`: up to
  `c`, two regular ideal tetrahedra with the same orientation. The equality is exact. One five-term relation is enough, at `(-ω, ω)`, next to the
  relations for `1 - z` and `1/z` (`inv_mul`: `[z] + [1/z]` is multiplicative).

-- Ref: [cho-murakami2013] Cho, Murakami, Optimistic limits of the colored Jones polynomials, J. Korean Math. Soc. 50 (2013) 641-693.
-/

set_option autoImplicit false

namespace QOU.Archimedean.DiagramBlochClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.PreBlochSymmetry
  MathlibExt.TileIntegral QOU.Core.RingInverse

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- A crossing in the notation of `QOU.Core.ChargeForm`. -/
def toCharge {κ : Type*} (c : Crossing κ) : QOU.Core.ChargeForm.Crossing κ := ⟨c.bot, c.rgt, c.top, c.lft, c.s⟩

/-- **The form of the Gaussians of the braiding is the form of the charge form of the diagram.** -/
theorem form_eq {κ χ : Type*} [Fintype χ] [DecidableEq κ] (c : χ → Crossing κ) (a b : κ) :
    form c a b = (QOU.Core.ChargeForm.diagram fun x => toCharge (c x)).B a b := rfl

/-- **The charges of the five tiles are those of the charge form of the diagram**: a shift `m` of the region charges
changes them by `∑ l m`, in the order upside down, upside down, `n`, `r`, `j`. -/
theorem charge_eq {κ : Type*} [Fintype κ] [DecidableEq κ] (c : Crossing κ) (k : κ → ℤ) :
    (fun i => ∑ r, (toCharge c).charge i r * k r) =
      ![c.s * down (c.jj k) (c.rr k) (c.nn k) 0, c.s * down (c.jj k) (c.rr k) (c.nn k) 1, c.s * c.nn k, c.s * c.rr k,
        c.s * c.jj k] := by
  have hs : (c.s : ℤ) * c.s = 1 := by rcases Int.units_eq_one_or c.s with h | h <;> simp [h]
  have e : ∀ x y : κ, ∑ r, QOU.Core.ChargeForm.side x y r * k r = k x - k y := sum_side (k := k)
  funext i
  fin_cases i <;>
    simp [toCharge, QOU.Core.ChargeForm.Crossing.charge, down, Crossing.jj, Crossing.rr, Crossing.nn, add_mul,
      Finset.sum_add_distrib, e]
  · linear_combination (k c.lft - k c.top) * hs
  · linear_combination (k c.rgt - k c.top) * hs
  · linear_combination (k c.lft + k c.rgt - k c.top - k c.bot) * hs
  · linear_combination (k c.bot - k c.lft) * hs
  · linear_combination (k c.bot - k c.rgt) * hs

/-- The five tiles of a crossing. -/
def crossingClass {κ : Type*} (c : Crossing κ) (w : κ → F) : PreBloch F :=
  cls (w c.rgt * Ring.inverse (w c.bot)) + cls (w c.lft * Ring.inverse (w c.bot)) +
    cls (w c.top * w c.bot * Ring.inverse (w c.lft * w c.rgt)) - cls (w c.top * Ring.inverse (w c.lft)) -
    cls (w c.top * Ring.inverse (w c.rgt))

/-- **The class of a diagram** at a point. -/
def diagramClass {κ χ : Type*} [Fintype χ] (c : χ → Crossing κ) (w : κ → F) : PreBloch F :=
  ∑ x, ((c x).s : ℤ) • crossingClass (c x) w

theorem crossingClass_eq {κ : Type*} {c : Crossing κ} {w : κ → F} {b l r u₀ u₁ u₂ v₀ v₁ : F} (hb : w c.bot * b = 1)
    (hl : w c.lft * l = 1) (hr : w c.rgt * r = 1) (h0 : w c.rgt * b = u₀) (h1 : w c.lft * b = u₁)
    (h2 : w c.top * w c.bot * (l * r) = u₂) (h3 : w c.top * l = v₀) (h4 : w c.top * r = v₁) :
    crossingClass c w = cls u₀ + cls u₁ + cls u₂ - cls v₀ - cls v₁ := by
  rw [crossingClass, inverse_eq_of_mul_eq_one hb, inverse_eq_of_mul_eq_one hl, inverse_eq_of_mul_eq_one hr,
    inverse_eq_of_mul_eq_one (show w c.lft * w c.rgt * (l * r) = 1 by linear_combination w c.rgt * r * hl + hr), h0, h1, h2,
    h3, h4]

theorem unit_of {x y : F} (h : x * y = 1) : IsUnit x := IsUnit.of_mul_eq_one _ h

/-- `[x] + [1 - x]` does not depend on `x`. -/
theorem refl_eq {x y x' y' : F} (hx : IsUnit x) (hx1 : IsUnit (1 - x)) (hy : IsUnit y) (hy1 : IsUnit (1 - y))
    (hd : IsUnit (x - y)) (ex : 1 - x = x') (ey : 1 - y = y') : cls x + cls x' = cls y + cls y' := by
  rw [← ex, ← ey]; exact reflSum_eq ⟨hx, hx1, hy, hy1, hd⟩

/-- `2 ([b] + [1/b]) = 0`. -/
theorem inv_two {a b b' : F} (ha : IsUnit a) (ha1 : IsUnit (1 - a)) (hb : b * b' = 1) (hb1 : IsUnit (1 - b))
    (hab : IsUnit (1 - a * b)) : (2 : ℕ) • (cls b + cls b') = 0 := by
  have := two_smul_invSum_of_aux ha (unit_of hb) ha1 hb1 hab
  rwa [invSum_eq hb] at this

/-- `[z] + [1/z]` is multiplicative in `z`. -/
theorem inv_mul {a b a' b' p p' : F} (ha : a * a' = 1) (hb : b * b' = 1) (ha1 : IsUnit (1 - a)) (hb1 : IsUnit (1 - b))
    (hab : IsUnit (1 - a * b)) (e : a * b = p) (e' : a' * b' = p') :
    cls a + cls a' + (cls b + cls b') = cls p + cls p' := by
  have m := invSum_mul (unit_of ha) (unit_of hb) ha1 hb1 hab
  rw [invSum_eq ha, invSum_eq hb, invSum_eq (show a * b * (a' * b') = 1 by linear_combination b * b' * ha + hb)] at m
  rw [← e, ← e', m]

/-- **The second move on the class**: two crossings of opposite signs, one above the other, have class zero up to `2`. -/
theorem two_smul_bigon {w : Fin 5 → F} (h : w 0 = w 4) (hu : ∀ i, IsUnit (w i)) (h1 : IsUnit (w 0 ^ 2 - w 1 ^ 2))
    (h2 : IsUnit (w 0 ^ 2 - w 3 ^ 2)) (h3 : IsUnit (w 1 ^ 2 - w 2 ^ 2)) (h4 : IsUnit (w 3 ^ 2 - w 2 ^ 2)) :
    (2 : ℕ) • diagramClass bigon w = 0 := by
  have key : ∀ {x y : F}, IsUnit x → IsUnit y → IsUnit (y ^ 2 - x ^ 2) →
      (2 : ℕ) • (cls (x * Ring.inverse y) + cls (y * Ring.inverse x)) = 0 := by
    intro x y hx hy hxy
    have eX := Ring.mul_inverse_cancel x hx
    have eY := Ring.mul_inverse_cancel y hy
    have hi : IsUnit (Ring.inverse y) := unit_of (y := y) (by linear_combination eY)
    have hz : x * Ring.inverse y * (y * Ring.inverse x) = 1 := by linear_combination y * Ring.inverse y * eX + eY
    have := two_smul_invSum (hx.mul hi) (by
      rw [show 1 - (x * Ring.inverse y) ^ 2 = (y ^ 2 - x ^ 2) * Ring.inverse y ^ 2 by
        linear_combination (-(1 + y * Ring.inverse y)) * eY]
      exact hxy.mul (hi.pow 2))
    rwa [invSum_eq hz] at this
  have k1 := key (hu 1) (hu 0) h1
  have k2 := key (hu 3) (hu 0) h2
  have k3 := key (hu 2) (hu 1) h3
  have k4 := key (hu 2) (hu 3) h4
  have hs : diagramClass bigon w = crossingClass (bigon 0) w - crossingClass (bigon 1) w := by
    simp only [diagramClass, Fin.sum_univ_two]
    simp [bigon_zero, bigon_one, sub_eq_add_neg]
  rw [hs]
  simp only [crossingClass, bigon_zero, bigon_one, ← h, mul_comm (w 2) (w 0)]
  linear_combination (norm := module) k1 + k2 - k3 - k4

/-! ## The figure-eight knot -/

private theorem figureEight_c0 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    crossingClass (figureEight 0) (figureEightPoint ω) = cls (-1) + cls ((3 - 3*ω) * c ^ 1) + cls (2*ω - 1) - cls (1 - 2*ω) - cls ((3*ω + 3) * c ^ 1) := by
  refine crossingClass_eq (b := (3 - 3*ω) * c ^ 1) (l := 1) (r := (3*ω - 3) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [figureEight_0, figureEightPoint_1]; linear_combination (-6*c) * h + (1) * hc
  · simp only [figureEight_0, figureEightPoint_0]; ring
  · simp only [figureEight_0, figureEightPoint_3]; linear_combination (-6*c) * h + (1) * hc
  · simp only [figureEight_0, figureEightPoint_3]; linear_combination (6*c) * h + (-1) * hc
  · simp only [figureEight_0, figureEightPoint_0]; ring
  · simp only [figureEight_0, figureEightPoint_1, figureEightPoint_2]; linear_combination (-12*ω*c + 6*c) * h + (2*ω - 1) * hc
  · simp only [figureEight_0, figureEightPoint_2]; ring
  · simp only [figureEight_0, figureEightPoint_2]; linear_combination (-6*c) * h

private theorem figureEight_c1 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    crossingClass (figureEight 1) (figureEightPoint ω) = cls ((3*ω) * c ^ 1) + cls ((3*ω + 3) * c ^ 1) + cls (2*ω) - cls (ω - 1) - cls (2*ω - 1) := by
  refine crossingClass_eq (b := (3*ω - 3) * c ^ 1) (l := (4*ω - 2) * c ^ 1) (r := ω) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [figureEight_1, figureEightPoint_3]; linear_combination (-6*c) * h + (1) * hc
  · simp only [figureEight_1, figureEightPoint_2]; linear_combination (-8*c) * h + (1) * hc
  · simp only [figureEight_1, figureEightPoint_5]; linear_combination (-1) * h
  · simp only [figureEight_1, figureEightPoint_5]; linear_combination (-3*c) * h
  · simp only [figureEight_1, figureEightPoint_2]; linear_combination (-6*c) * h
  · simp only [figureEight_1, figureEightPoint_3, figureEightPoint_4]; linear_combination (-8*ω^2*c - 12*ω*c) * h + (2*ω) * hc
  · simp only [figureEight_1, figureEightPoint_4]; linear_combination (4*c) * h + (ω - 1) * hc
  · simp only [figureEight_1, figureEightPoint_4]; linear_combination (1) * h

private theorem figureEight_c2 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    crossingClass (figureEight 2) (figureEightPoint ω) = cls (ω - 1) + cls ((4*ω - 2) * c ^ 1) + cls (2 - 2*ω) - cls (2*ω) - cls ((4*ω + 4) * c ^ 1) := by
  refine crossingClass_eq (b := (4*ω - 2) * c ^ 1) (l := 1) (r := (4 - 2*ω) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [figureEight_2, figureEightPoint_2]; linear_combination (-8*c) * h + (1) * hc
  · simp only [figureEight_2, figureEightPoint_0]; ring
  · simp only [figureEight_2, figureEightPoint_4]; linear_combination (-2*c) * h + (1) * hc
  · simp only [figureEight_2, figureEightPoint_4]; linear_combination (4*c) * h + (ω - 1) * hc
  · simp only [figureEight_2, figureEightPoint_0]; ring
  · simp only [figureEight_2, figureEightPoint_1, figureEightPoint_2]; linear_combination (8*ω*c - 12*c) * h + (2 - 2*ω) * hc
  · simp only [figureEight_2, figureEightPoint_1]; ring
  · simp only [figureEight_2, figureEightPoint_1]; linear_combination (-4*c) * h

private theorem figureEight_c3 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    crossingClass (figureEight 3) (figureEightPoint ω) = cls ((2 - 4*ω) * c ^ 1) + cls ((4*ω + 4) * c ^ 1) + cls (1 - 2*ω) - cls (-1) - cls (2 - 2*ω) := by
  refine crossingClass_eq (b := (4 - 2*ω) * c ^ 1) (l := (3 - 3*ω) * c ^ 1) (r := ω) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [figureEight_3, figureEightPoint_4]; linear_combination (-2*c) * h + (1) * hc
  · simp only [figureEight_3, figureEightPoint_1]; linear_combination (-6*c) * h + (1) * hc
  · simp only [figureEight_3, figureEightPoint_5]; linear_combination (-1) * h
  · simp only [figureEight_3, figureEightPoint_5]; linear_combination (2*c) * h
  · simp only [figureEight_3, figureEightPoint_1]; linear_combination (-4*c) * h
  · simp only [figureEight_3, figureEightPoint_3, figureEightPoint_4]; linear_combination (6*ω^2*c + 6*ω*c - 6*c) * h + (1 - 2*ω) * hc
  · simp only [figureEight_3, figureEightPoint_3]; linear_combination (6*c) * h + (-1) * hc
  · simp only [figureEight_3, figureEightPoint_3]; linear_combination (-2) * h

private theorem figureEight_f0 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (-ω) + cls (-1) + cls (2*ω - 1) = cls (ω) + cls (1 - 2*ω) := by
  have e := five_term (x := -ω) (y := ω) (t := -1) (s := 2*ω - 1)
    ⟨(unit_of (y := ω - 1) (by linear_combination (-1) * h)), (unit_of (y := (4 - 2*ω) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)),
      (unit_of (y := 1 - ω) (by linear_combination (-1) * h)), (unit_of (y := ω) (by linear_combination (-1) * h)), (unit_of (y := (3*ω - 3) * c ^ 1) (by linear_combination (-6*c) * h + (1) * hc))⟩
    (by ring) (by linear_combination (-2) * h)
  rwa [show (-1) * (2*ω - 1) = 1 - 2*ω by ring] at e

private theorem figureEight_i0 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    (2 : ℕ) • (cls ((3*ω + 3) * c ^ 1) + cls ((8 - 4*ω) * c ^ 1)) = 0 :=
  inv_two (a := 2*ω) (unit_of (y := (3 - 3*ω) * c ^ 1) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := (4*ω - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (by linear_combination (-12*c^2) * h + (6*c + 1) * hc)
    (unit_of (y := 2*ω) (by linear_combination (-6*c) * h + (1 - 2*ω) * hc)) (unit_of (y := (3*ω) * c ^ 1) (by linear_combination (-18*ω*c^2 - 36*c^2) * h + (-3*ω*c + 6*c + 1) * hc))

private theorem figureEight_r0 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (2*ω) + cls (1 - 2*ω) = cls (2*ω - 1) + cls (2 - 2*ω) :=
  refl_eq (unit_of (y := (3 - 3*ω) * c ^ 1) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := (4*ω - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (2 - 4*ω) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (3*ω) * c ^ 1) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := 1) (by ring))
    (by ring) (by ring)

private theorem figureEight_r1 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (2*ω) + cls (1 - 2*ω) = cls ((8 - 4*ω) * c ^ 1) + cls ((4*ω - 2) * c ^ 1) :=
  refl_eq (unit_of (y := (3 - 3*ω) * c ^ 1) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := (4*ω - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (3*ω + 3) * c ^ 1) (by linear_combination (-12*c^2) * h + (6*c + 1) * hc)) (unit_of (y := 1 - 2*ω) (by linear_combination (-8*c) * h + (2*ω) * hc)) (unit_of (y := (9 - 18*ω) * c ^ 2) (by linear_combination (-72*c^3 - 36*c^2) * h + (18*ω*c^2 + 6*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem figureEight_r2 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (2*ω - 1) + cls (2 - 2*ω) = cls ((2 - 4*ω) * c ^ 1) + cls ((4*ω + 4) * c ^ 1) :=
  refl_eq (unit_of (y := (2 - 4*ω) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (3*ω) * c ^ 1) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := 2*ω - 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (6 - 3*ω) * c ^ 1) (by linear_combination (-12*c^2) * h + (3*ω*c + 1) * hc)) (unit_of (y := (9 - 18*ω) * c ^ 2) (by linear_combination (-72*c^3 - 36*c^2) * h + (9*c^2 + 6*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem figureEight_m0 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (-1) + cls (-1) + (cls (ω - 1) + cls (-ω)) = cls (1 - ω) + cls (ω) :=
  inv_mul (by ring) (by linear_combination (-1) * h)
    (unit_of (y := (3) * c ^ 1) (by linear_combination (1) * hc)) (unit_of (y := (2*ω + 2) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := 1 - ω) (by linear_combination (-1) * h))
    (by ring) (by ring)

private theorem figureEight_m1 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (-1) + cls (-1) + (cls ((2 - 4*ω) * c ^ 1) + cls (2*ω - 1)) = cls ((4*ω - 2) * c ^ 1) + cls (1 - 2*ω) :=
  inv_mul (by ring) (by linear_combination (-8*c) * h + (1) * hc)
    (unit_of (y := (3) * c ^ 1) (by linear_combination (1) * hc)) (unit_of (y := (6 - 3*ω) * c ^ 1) (by linear_combination (-12*c^2) * h + (3*ω*c + 1) * hc)) (unit_of (y := (3*ω + 3) * c ^ 1) (by linear_combination (-12*c^2) * h + (-3*ω*c + 3*c + 1) * hc))
    (by ring) (by ring)

private theorem figureEight_m2 {ω c : F} (h : ω ^ 2 - ω + 1 = 0) (hc : 6 * c - 1 = 0) :
    cls (ω - 1) + cls (-ω) + (cls ((3 - 3*ω) * c ^ 1) + cls (2*ω)) = cls ((3*ω) * c ^ 1) + cls (2 - 2*ω) :=
  inv_mul (by linear_combination (-1) * h) (by linear_combination (-6*c) * h + (1) * hc)
    (unit_of (y := (2*ω + 2) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (8 - 4*ω) * c ^ 1) (by linear_combination (-12*c^2) * h + (4*ω*c - 2*c + 1) * hc)) (unit_of (y := (4*ω + 4) * c ^ 1) (by linear_combination (12*ω*c^2) * h + (-4*ω*c + 2*c + 1) * hc))
    (by linear_combination (-3*c) * h) (by linear_combination (-2) * h)

/-- **The class of the diagram**: the class of the twenty tiles is `[1 - ω] - [ω]`, if `6` is a unit. The other root `1 - ω` has the opposite class. -/
theorem figureEight_diagramClass {ω : F} (h : ω ^ 2 - ω + 1 = 0) (hu : IsUnit (6 : F)) :
    diagramClass figureEight (figureEightPoint ω) = cls (1 - ω) - cls ω := by
  obtain ⟨c, hc0⟩ := hu.exists_right_inv
  have hc : 6 * c - 1 = 0 := by linear_combination hc0
  have hs : diagramClass figureEight (figureEightPoint ω) =
      crossingClass (figureEight 0) (figureEightPoint ω) - crossingClass (figureEight 1) (figureEightPoint ω) + crossingClass (figureEight 2) (figureEightPoint ω) - crossingClass (figureEight 3) (figureEightPoint ω) := by
    simp only [diagramClass, Fin.sum_univ_succ, Fin.sum_univ_zero]
    simp [figureEight_0, figureEight_1, figureEight_2, figureEight_3, sub_eq_add_neg, add_assoc]
  rw [hs, figureEight_c0 h hc, figureEight_c1 h hc, figureEight_c2 h hc, figureEight_c3 h hc]
  linear_combination (norm := module) (-2 : ℤ) • figureEight_f0 h hc + (-1 : ℤ) • figureEight_i0 h hc + (-1 : ℤ) • figureEight_r0 h hc +
    (-2 : ℤ) • figureEight_r1 h hc + (2 : ℤ) • figureEight_r2 h hc + (1 : ℤ) • figureEight_m0 h hc +
    (1 : ℤ) • figureEight_m1 h hc + (1 : ℤ) • figureEight_m2 h hc

end

end QOU.Archimedean.DiagramBlochClass
