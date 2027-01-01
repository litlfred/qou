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
* `figureEight_diagramClass`: **the twenty tiles of the closed braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻¹` have the class of two regular ideal
  tetrahedra**, up to `2` and the orientation: `2 (class + 2 [ω]) = 0` for `ω² - ω + 1 = 0`. This holds over every
  commutative ring in which `6` is a unit. One five-term relation is enough, at `(1/2, ω/2)`.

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

/-- `2 ([x] + [1 - x]) = 0`, if `x - ω` is a unit. -/
theorem refl_two {ω x y z t : F} (h : ω ^ 2 - ω + 1 = 0) (h2 : IsUnit (2 : F)) (h3 : IsUnit (1 + ω)) (hx : x * y = 1)
    (hx1 : (1 - x) * z = 1) (hd : (x - ω) * t = 1) {x' : F} (e : 1 - x = x') : (2 : ℕ) • (cls x + cls x') = 0 := by
  have hω : ω * (1 - ω) = 1 := by linear_combination -h
  have h1 : reflSum x = reflSum ω :=
    reflSum_eq ⟨unit_of hx, unit_of hx1, unit_of hω, unit_of (y := ω) (by linear_combination hω), unit_of hd⟩
  have := two_smul_reflSum_of_phi6 h (a := -1) (isUnit_one.neg) (by convert h2 using 1; ring) (by convert h3 using 1; ring)
  rw [← h1] at this
  rw [← e]; exact this

/-- `[x] + [1 - x]` does not depend on `x`. -/
theorem refl_eq {x y x' y' : F} (hx : IsUnit x) (hx1 : IsUnit (1 - x)) (hy : IsUnit y) (hy1 : IsUnit (1 - y))
    (hd : IsUnit (x - y)) (ex : 1 - x = x') (ey : 1 - y = y') : cls x + cls x' = cls y + cls y' := by
  rw [← ex, ← ey]; exact reflSum_eq ⟨hx, hx1, hy, hy1, hd⟩

/-- `6 ([x] + [1 - x]) = 0`. -/
theorem refl_six {x x' y : F} (hx : x * x' = 1) (h2 : IsUnit (1 - x * x)) (h3 : IsUnit (1 - (1 - x) * (1 - x)))
    (h4 : IsUnit (1 - (1 - x') * (1 - x'))) (ey : 1 - x = y) : (6 : ℕ) • (cls x + cls y) = 0 := by
  rw [← ey]
  exact six_smul_reflSum (unit_of hx) (by rwa [pow_two]) (by rwa [pow_two])
    (by rwa [inverse_eq_of_mul_eq_one hx, pow_two])

/-- `2 ([b] + [1/b]) = 0`. -/
theorem inv_two {a b b' : F} (ha : IsUnit a) (ha1 : IsUnit (1 - a)) (hb : b * b' = 1) (hb1 : IsUnit (1 - b))
    (hab : IsUnit (1 - a * b)) : (2 : ℕ) • (cls b + cls b') = 0 := by
  have := two_smul_invSum_of_aux ha (unit_of hb) ha1 hb1 hab
  rwa [invSum_eq hb] at this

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

/-- **The figure-eight knot from its braid word.** The twenty tiles of the diagram have the class of the two regular ideal
tetrahedra with the other orientation, up to `2`. -/
theorem figureEight_diagramClass {ω : F} (h : ω ^ 2 - ω + 1 = 0) (h6 : IsUnit (6 : F)) :
    (2 : ℕ) • (diagramClass figureEight (figureEightPoint ω) + fig8Class ω) = 0 := by
  obtain ⟨c, hc0⟩ := h6.exists_right_inv
  have hc : 6 * c - 1 = 0 := by linear_combination hc0
  have u2 : IsUnit (2 : F) := unit_of (y := 3 * c) (by linear_combination hc)
  have u3 : IsUnit (1 + ω) := (unit_of (y := c*(4 - 2*ω)) (by linear_combination (-2*c) * h + (1) * hc))
  have c0 : crossingClass (figureEight 0) (figureEightPoint ω) = cls (-1) + cls (c*(3 - 3*ω)) + cls (2*ω - 1) - cls (1 - 2*ω) - cls (c*(3*ω + 3)) := by
    refine crossingClass_eq (b := c*(3 - 3*ω)) (l := 1) (r := c*(3*ω - 3)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-6*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; ring
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-6*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (6*c) * h + (-1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; ring
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-12*ω*c + 6*c) * h + (2*ω - 1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; ring
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-6*c) * h + (0) * hc
  have c1 : crossingClass (figureEight 1) (figureEightPoint ω) = cls (3*ω*c) + cls (c*(3*ω + 3)) + cls (2*ω) - cls (ω - 1) - cls (2*ω - 1) := by
    refine crossingClass_eq (b := c*(3*ω - 3)) (l := c*(4*ω - 2)) (r := ω) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-6*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-8*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-1) * h + (0) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-3*c) * h + (0) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-6*c) * h + (0) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-8*ω^2*c - 12*ω*c) * h + (2*ω) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (4*c) * h + (ω - 1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (1) * h + (0) * hc
  have c2 : crossingClass (figureEight 2) (figureEightPoint ω) = cls (ω - 1) + cls (c*(4*ω - 2)) + cls (2 - 2*ω) - cls (2*ω) - cls (c*(4*ω + 4)) := by
    refine crossingClass_eq (b := c*(4*ω - 2)) (l := 1) (r := c*(4 - 2*ω)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-8*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; ring
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-2*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (4*c) * h + (ω - 1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; ring
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (8*ω*c - 12*c) * h + (2 - 2*ω) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; ring
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-4*c) * h + (0) * hc
  have c3 : crossingClass (figureEight 3) (figureEightPoint ω) = cls (c*(2 - 4*ω)) + cls (c*(4*ω + 4)) + cls (1 - 2*ω) - cls (-1) - cls (2 - 2*ω) := by
    refine crossingClass_eq (b := c*(4 - 2*ω)) (l := c*(3 - 3*ω)) (r := ω) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-2*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-6*c) * h + (1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-1) * h + (0) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (2*c) * h + (0) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-4*c) * h + (0) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (6*ω^2*c + 6*ω*c - 6*c) * h + (1 - 2*ω) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (6*c) * h + (-1) * hc
    · simp only [figureEight_0, figureEight_1, figureEight_2, figureEight_3, figureEightPoint_0, figureEightPoint_1, figureEightPoint_2, figureEightPoint_3, figureEightPoint_4, figureEightPoint_5]; linear_combination (-2) * h + (0) * hc
  have i1 : (2 : ℕ) • (cls (2*ω) + cls (c*(3 - 3*ω))) = 0 :=
    inv_two (a := 3*c) (unit_of (y := 2) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := 2) (by linear_combination (0) * h + (-1) * hc)) (by linear_combination (-6*c) * h + (1) * hc)
      (unit_of (y := c*(4*ω - 2)) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := ω) (by linear_combination (-6*c) * h + (1 - ω) * hc))
  have i2 : (2 : ℕ) • (cls (2 - 2*ω) + cls (3*ω*c)) = 0 :=
    inv_two (a := 3*c) (unit_of (y := 2) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := 2) (by linear_combination (0) * h + (-1) * hc)) (by linear_combination (-6*c) * h + (1) * hc)
      (unit_of (y := c*(2 - 4*ω)) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := 1 - ω) (by linear_combination (-6*c) * h + (ω) * hc))
  have i3 : (2 : ℕ) • (cls (2*ω - 1) + cls (c*(2 - 4*ω))) = 0 :=
    inv_two (a := -1) (unit_of (y := -1) (by ring)) (unit_of (y := 3*c) (by linear_combination (0) * h + (1) * hc)) (by linear_combination (-8*c) * h + (1) * hc)
      (unit_of (y := 3*ω*c) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := c*(3 - 3*ω)) (by linear_combination (-6*c) * h + (1) * hc))
  have i4 : (2 : ℕ) • (cls (1 - 2*ω) + cls (c*(4*ω - 2))) = 0 :=
    inv_two (a := -1) (unit_of (y := -1) (by ring)) (unit_of (y := 3*c) (by linear_combination (0) * h + (1) * hc)) (by linear_combination (-8*c) * h + (1) * hc)
      (unit_of (y := c*(3 - 3*ω)) (by linear_combination (-6*c) * h + (1) * hc)) (unit_of (y := 3*ω*c) (by linear_combination (-6*c) * h + (1) * hc))
  have i5 : (2 : ℕ) • (cls (2 - ω) + cls (c*(2*ω + 2))) = 0 :=
    inv_two (a := 3*c) (unit_of (y := 2) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := 2) (by linear_combination (0) * h + (-1) * hc)) (by linear_combination (-2*c) * h + (1) * hc)
      (unit_of (y := -ω) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := 2 - 2*ω) (by linear_combination (-6*c) * h + (2*ω - 1) * hc))
  have r1 : (2 : ℕ) • (cls (c*(3*ω + 3)) + cls (c*(3 - 3*ω))) = 0 :=
    refl_two h u2 u3 (y := c*(8 - 4*ω)) (z := 2*ω) (t := 2*ω) (by linear_combination (-12*c^2) * h + (6*c + 1) * hc)
      (by linear_combination (-6*c) * h + (1 - 2*ω) * hc) (by linear_combination (6*c - 2) * h + (2*ω - 1) * hc) (by linear_combination (0) * h + (-1) * hc)
  have r2 : (2 : ℕ) • (cls (1 - 2*ω) + cls (2*ω)) = 0 :=
    refl_two (ω := 1 - ω) (by linear_combination h) u2 (unit_of (y := c*(2*ω + 2)) (by linear_combination (-2*c) * h + (1) * hc)) (y := c*(4*ω - 2)) (z := c*(3 - 3*ω)) (t := ω - 1) (by linear_combination (-8*c) * h + (1) * hc)
      (by linear_combination (-6*c) * h + (1) * hc) (by linear_combination (-1) * h + (0) * hc) (by ring)
  have r3 : (2 : ℕ) • (cls (2*ω - 1) + cls (2 - 2*ω)) = 0 :=
    refl_two h u2 u3 (y := c*(2 - 4*ω)) (z := 3*ω*c) (t := -ω) (by linear_combination (-8*c) * h + (1) * hc)
      (by linear_combination (-6*c) * h + (1) * hc) (by linear_combination (-1) * h + (0) * hc) (by ring)
  have r4 : (2 : ℕ) • (cls (c*(4*ω + 4)) + cls (c*(2 - 4*ω))) = 0 :=
    refl_two h u2 u3 (y := c*(6 - 3*ω)) (z := 2*ω - 1) (t := ω + 1) (by linear_combination (-12*c^2) * h + (6*c + 1) * hc)
      (by linear_combination (-8*c) * h + (2 - 2*ω) * hc) (by linear_combination (4*c - 1) * h + (2*ω) * hc) (by linear_combination (0) * h + (-1) * hc)
  have r5 : (2 : ℕ) • (cls (2 - ω) + cls (ω - 1)) = 0 :=
    refl_two h u2 u3 (y := c*(2*ω + 2)) (z := -ω) (t := 3*ω*c) (by linear_combination (-2*c) * h + (1) * hc)
      (by linear_combination (-1) * h + (0) * hc) (by linear_combination (-6*c) * h + (1) * hc) (by ring)
  have r6 : (2 : ℕ) • (cls (3*c) + cls (3*c)) = 0 :=
    refl_two h u2 u3 (y := 2) (z := 2) (t := c*(8*ω - 4)) (by linear_combination (0) * h + (1) * hc)
      (by linear_combination (0) * h + (-1) * hc) (by linear_combination (-8*c) * h + (4*ω*c - 2*c + 1) * hc) (by linear_combination (0) * h + (-1) * hc)
  have f : cls (3*c) + cls ω + cls (c*(2*ω + 2)) = cls (3*ω*c) + cls (c*(4*ω - 2)) := by
    have e := five_term (x := 3*c) (y := 3*ω*c) (t := ω) (s := c*(2*ω + 2))
      ⟨(unit_of (y := 2) (by linear_combination (0) * h + (1) * hc)), (unit_of (y := 2) (by linear_combination (0) * h + (-1) * hc)), (unit_of (y := 2 - 2*ω) (by linear_combination (-6*c) * h + (1) * hc)), (unit_of (y := c*(4*ω + 4)) (by linear_combination (-12*c^2) * h + (-4*ω*c + 2*c + 1) * hc)), (unit_of (y := 2*ω) (by linear_combination (-6*c) * h + (1) * hc))⟩
      (by ring) (by linear_combination (-6*c^2) * h + (-2*ω*c + c + 1) * hc)
    rwa [show ω * (c*(2*ω + 2)) = c*(4*ω - 2) by linear_combination (2*c) * h + (0) * hc] at e
  have m : (2 : ℕ) • (cls (-1 : F) + cls (-1)) = 0 := by
    have e1 := invSum_mul (a := (2 : F)) (b := -1) u2 isUnit_one.neg (by rw [show (1 - 2 : F) = -1 by ring]; exact isUnit_one.neg)
      (by rw [show (1 - -1 : F) = 2 by ring]; exact u2) (unit_of (y := 2 * c) (by linear_combination hc))
    have e2 := invSum_mul (a := (2 : F) * -1) (b := -1) (u2.mul isUnit_one.neg) isUnit_one.neg
      (unit_of (y := 2 * c) (by linear_combination hc)) (by rw [show (1 - -1 : F) = 2 by ring]; exact u2)
      (by rw [show (1 - 2 * -1 * -1 : F) = -1 by ring]; exact isUnit_one.neg)
    rw [show (2 : F) * -1 * -1 = 2 by ring] at e2
    have e3 : invSum (-1 : F) = cls (-1) + cls (-1) := invSum_eq (by ring)
    rw [← e3]
    linear_combination (norm := module) e1 + e2
  have hs : diagramClass figureEight (figureEightPoint ω) =
      crossingClass (figureEight 0) (figureEightPoint ω) - crossingClass (figureEight 1) (figureEightPoint ω) +
        crossingClass (figureEight 2) (figureEightPoint ω) - crossingClass (figureEight 3) (figureEightPoint ω) := by
    simp only [diagramClass, Fin.sum_univ_four]
    simp [figureEight_0, figureEight_1, figureEight_2, figureEight_3, sub_eq_add_neg]
  rw [hs, c0, c1, c2, c3]
  change (2 : ℕ) • (_ + (2 : ℕ) • cls ω) = 0
  linear_combination (norm := module) (4 : ℤ) • f + m - r6 + (3 : ℤ) • i1 + i2 + i3 + (3 : ℤ) • i4 - (2 : ℤ) • i5 -
    (2 : ℤ) • r1 - (5 : ℤ) • r2 + r3 - (2 : ℤ) • r4 + (2 : ℤ) • r5

end

end QOU.Archimedean.DiagramBlochClass
