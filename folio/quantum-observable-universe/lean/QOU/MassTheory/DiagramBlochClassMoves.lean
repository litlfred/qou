import QOU.MassTheory.DiagramBlochClass

/-!
# The Bloch class of a link diagram under the Reidemeister moves

`F` is any nontrivial commutative ring. The only hypotheses on units are those of `MathlibExt.TileIntegral.Good`: the values of
the regions, and at every crossing the four differences of neighbours and `w_l w_r - w_t w_b`, before and after the move. They
say that all shapes `z` and all `1 - z` are units.

* `diagramClass_turn`: **a quarter turn** of the picture keeps the class.
* `diagramClass_kink`: **first move.** The class of a curl is zero. One five-term relation is enough, at `(v, v²)` with
  `v = (b - l) / b`.
* `diagramClass_bigon`: **second move.** The class of the pair is zero. `two_smul_bigon` has this only up to `2`, and with
  hypotheses on squares.
* `diagramClass_triangle`: **third move**, for three crossings of sign `1`. The class of the three crossings is the same before
  and after. Six five-term relations are enough, and every unit in them is, up to sign, a product of the given units.
* `diagramClass_triangle_rot`, `diagramClass_triangle_rot_rot`, `diagramClass_neg`: the third move for the **other signs**. The
  six outer regions are rotated by two or four places, with the quarter turn at single crossings (`crossingClass_turn`), or all
  signs change. This gives the six sign patterns of a third move.

`diagramClass_moves` puts the quarter turn and the three moves together.

The equalities are exact. The constant `[x] + [1 - x]` cancels, and the sums `⟨z⟩ = [z] + [1/z]`, for which `2⟨z⟩ = 0`, cancel
because `⟨z⟩` is multiplicative in `z` (`q_mul`) and the product of all `z` that occur is a square. No element such as `2`, `3`
or `1 + v²` has to be a unit. By the quarter turn the same holds for the moves in every position.

The six relations were found by a computer search; the proof does not depend on it.

-- Ref: [cho-murakami2015] Cho, Murakami, Reidemeister transformations of the potential function and the solution, arXiv:1509.02378.
-/

set_option autoImplicit false

namespace QOU.Archimedean.DiagramBlochClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.PreBlochSymmetry
  MathlibExt.TileIntegral QOU.Core.RingInverse

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-! ## Classes of fractions -/

/-- The class of the fraction `a / b`. -/
def q (a b : F) : PreBloch F := cls (a * Ring.inverse b)

theorem q_eq {a b c d : F} (hb : IsUnit b) (hd : IsUnit d) (h : a * d - c * b = 0) : q a b = q c d := by
  have eb := Ring.mul_inverse_cancel b hb
  have ed := Ring.mul_inverse_cancel d hd
  rw [q, q]; congr 1
  linear_combination (Ring.inverse b * Ring.inverse d) * h - a * Ring.inverse b * ed + c * Ring.inverse d * eb

omit [Nontrivial F] [DecidableEq F] in
theorem unit_of_eq {a b c : F} (_ : IsUnit a) (hb : IsUnit b) (h : a * c - b = 0) : IsUnit c :=
  isUnit_of_mul_isUnit_right (x := a) (by rwa [sub_eq_zero.1 h])

omit [Nontrivial F] [DecidableEq F] in
theorem frac_units {a b : F} (ha : IsUnit a) (hb : IsUnit b) (h : IsUnit (b - a)) :
    IsUnit (a * Ring.inverse b) ∧ IsUnit (1 - a * Ring.inverse b) := by
  have eb := Ring.mul_inverse_cancel b hb
  refine ⟨ha.mul hb.ringInverse, ?_⟩
  rw [show 1 - a * Ring.inverse b = (b - a) * Ring.inverse b by linear_combination -eb]
  exact h.mul hb.ringInverse

/-- The five-term relation at `(a / b, c / d)`. -/
theorem q_five {a b c d a₁ b₁ a₂ b₂ a₃ b₃ : F} (ha : IsUnit a) (hb : IsUnit b) (hc : IsUnit c) (hd : IsUnit d)
    (h1 : IsUnit (b - a)) (h2 : IsUnit (d - c)) (h3 : IsUnit (a * d - c * b)) (k1 : IsUnit b₁) (k2 : IsUnit b₂)
    (k3 : IsUnit b₃) (e1 : c * b * b₁ - a₁ * (d * a) = 0) (e2 : (b - a) * d * b₂ - a₂ * (b * (d - c)) = 0)
    (e3 : c * (b - a) * b₃ - a₃ * (a * (d - c)) = 0) : q a b + q a₁ b₁ + q a₂ b₂ = q c d + q a₃ b₃ := by
  rw [← q_eq (hd.mul ha) k1 e1, ← q_eq (hb.mul h2) k2 e2, ← q_eq (ha.mul h2) k3 e3]
  have eb := Ring.mul_inverse_cancel b hb
  have ed := Ring.mul_inverse_cancel d hd
  have e4 := Ring.mul_inverse_cancel _ (hd.mul ha)
  have e5 := Ring.mul_inverse_cancel _ (hb.mul h2)
  have e6 := Ring.mul_inverse_cancel _ (ha.mul h2)
  have A : Admissible (a * Ring.inverse b) (c * Ring.inverse d) := by
    refine ⟨(frac_units ha hb h1).1, (frac_units ha hb h1).2, (frac_units hc hd h2).1, (frac_units hc hd h2).2, ?_⟩
    rw [show a * Ring.inverse b - c * Ring.inverse d = (a * d - c * b) * (Ring.inverse b * Ring.inverse d) by
      linear_combination (-a * Ring.inverse b) * ed + c * Ring.inverse d * eb]
    exact h3.mul (hb.ringInverse.mul hd.ringInverse)
  have h := five_term A (t := c * b * Ring.inverse (d * a)) (s := (b - a) * d * Ring.inverse (b * (d - c)))
    (hd.mul_left_cancel (by
      linear_combination (c * d * a * Ring.inverse (d * a)) * eb + c * e4 - c * ed))
    ((hb.mul hd).mul_left_cancel (by
      linear_combination (-(b - a) * d * c * b * Ring.inverse (b * (d - c))) * ed + (b - a) * d * e5 + a * d * eb))
  rw [q, q, q, q, q, h]; congr 2
  refine ((hd.mul ha).mul (hb.mul h2)).mul_left_cancel ?_
  linear_combination (c * b * (b - a) * d * (b * (d - c)) * Ring.inverse (b * (d - c))) * e4 + c * b * (b - a) * d * e5 -
    d * b * c * (b - a) * e6

/-- `2 ([a/b] + [b/a]) = 0`, with the help of a second fraction `c / d`. -/
theorem q_inv {a b c d a₁ b₁ : F} (hc : IsUnit c) (hd : IsUnit d) (ha : IsUnit a) (hb : IsUnit b) (h2 : IsUnit (d - c))
    (h1 : IsUnit (b - a)) (h3 : IsUnit (d * b - c * a)) (k : IsUnit b₁) (e : b * b₁ - a₁ * a = 0) :
    (2 : ℕ) • (q a b + q a₁ b₁) = 0 := by
  rw [← q_eq ha k e]
  have ea := Ring.mul_inverse_cancel a ha
  have eb := Ring.mul_inverse_cancel b hb
  have ed := Ring.mul_inverse_cancel d hd
  refine inv_two (frac_units hc hd h2).1 (frac_units hc hd h2).2 ?_ (frac_units ha hb h1).2 ?_
  · linear_combination b * Ring.inverse b * ea + eb
  · rw [show 1 - c * Ring.inverse d * (a * Ring.inverse b) = (d * b - c * a) * (Ring.inverse d * Ring.inverse b) by
      linear_combination (-b * Ring.inverse b) * ed - eb]
    exact h3.mul (hd.ringInverse.mul hb.ringInverse)

/-- `[z] + [1/z]` is multiplicative, at `z = a / b` and `z = c / d`. -/
theorem q_mul {a b c d a₁ b₁ c₁ d₁ x y x₁ y₁ : F} (ha : IsUnit a) (hb : IsUnit b) (hc : IsUnit c) (hd : IsUnit d)
    (h1 : IsUnit (b - a)) (h2 : IsUnit (d - c)) (h3 : IsUnit (b * d - a * c)) (k1 : IsUnit b₁) (k2 : IsUnit d₁)
    (k3 : IsUnit y) (k4 : IsUnit y₁) (e1 : b * b₁ - a₁ * a = 0) (e2 : d * d₁ - c₁ * c = 0)
    (e3 : a * c * y - x * (b * d) = 0) (e4 : b * d * y₁ - x₁ * (a * c) = 0) :
    q a b + q a₁ b₁ + (q c d + q c₁ d₁) = q x y + q x₁ y₁ := by
  rw [← q_eq ha k1 e1, ← q_eq hc k2 e2, ← q_eq (hb.mul hd) k3 e3, ← q_eq (ha.mul hc) k4 e4]
  have ea := Ring.mul_inverse_cancel a ha
  have eb := Ring.mul_inverse_cancel b hb
  have ec := Ring.mul_inverse_cancel c hc
  have ed := Ring.mul_inverse_cancel d hd
  have ei : Ring.inverse (b * d) = Ring.inverse b * Ring.inverse d :=
    inverse_eq_of_mul_eq_one (by linear_combination d * Ring.inverse d * eb + ed)
  have ej : Ring.inverse (a * c) = Ring.inverse a * Ring.inverse c :=
    inverse_eq_of_mul_eq_one (by linear_combination c * Ring.inverse c * ea + ec)
  have m := invSum_mul (frac_units ha hb h1).1 (frac_units hc hd h2).1 (frac_units ha hb h1).2 (frac_units hc hd h2).2 (by
    rw [show 1 - a * Ring.inverse b * (c * Ring.inverse d) = (b * d - a * c) * (Ring.inverse b * Ring.inverse d) by
      linear_combination (-d * Ring.inverse d) * eb - ed]
    exact h3.mul (hb.ringInverse.mul hd.ringInverse))
  rw [invSum_eq (show a * Ring.inverse b * (b * Ring.inverse a) = 1 by linear_combination b * Ring.inverse b * ea + eb),
    invSum_eq (show c * Ring.inverse d * (d * Ring.inverse c) = 1 by linear_combination d * Ring.inverse d * ec + ed),
    invSum_eq (show a * Ring.inverse b * (c * Ring.inverse d) * (b * Ring.inverse a * (d * Ring.inverse c)) = 1 by
      linear_combination (b * Ring.inverse b * c * Ring.inverse d * d * Ring.inverse c) * ea +
        (c * Ring.inverse d * d * Ring.inverse c) * eb + (d * Ring.inverse d) * ec + ed)] at m
  rw [q, q, q, q, q, q, m, ei, ej]
  congr 2 <;> ring

/-- `[x] + [1 - x]` is the same for `a / b` and `c / d`. -/
theorem q_refl {a b c d a₁ b₁ c₁ d₁ : F} (ha : IsUnit a) (hb : IsUnit b) (hc : IsUnit c) (hd : IsUnit d)
    (h1 : IsUnit (b - a)) (h2 : IsUnit (d - c)) (h3 : IsUnit (a * d - c * b)) (k1 : IsUnit b₁) (k2 : IsUnit d₁)
    (e1 : (b - a) * b₁ - a₁ * b = 0) (e2 : (d - c) * d₁ - c₁ * d = 0) : q a b + q a₁ b₁ = q c d + q c₁ d₁ := by
  rw [← q_eq hb k1 e1, ← q_eq hd k2 e2]
  have eb := Ring.mul_inverse_cancel b hb
  have ed := Ring.mul_inverse_cancel d hd
  refine refl_eq (frac_units ha hb h1).1 (frac_units ha hb h1).2 (frac_units hc hd h2).1 (frac_units hc hd h2).2 ?_
    (by linear_combination -eb) (by linear_combination -ed)
  rw [show a * Ring.inverse b - c * Ring.inverse d = (a * d - c * b) * (Ring.inverse b * Ring.inverse d) by
    linear_combination (-a * Ring.inverse b) * ed + c * Ring.inverse d * eb]
  exact h3.mul (hb.ringInverse.mul hd.ringInverse)

theorem crossingClass_q {κ : Type*} (c : Crossing κ) (w : κ → F) : crossingClass c w =
    q (w c.rgt) (w c.bot) + q (w c.lft) (w c.bot) + q (w c.top * w c.bot) (w c.lft * w c.rgt) - q (w c.top) (w c.lft) -
      q (w c.top) (w c.rgt) := rfl

/-! ## A quarter turn of the picture -/

/-- **One crossing after a quarter turn**: its class changes the sign. The sums `[z] + [1/z]`
cancel, because `w_l/w_b · w_t w_b/(w_l w_r) = w_t/w_r`. -/
theorem crossingClass_turn {κ χ : Type*} {c : χ → Crossing κ} {w : κ → Fˣ} (hg : Good (R := F) c w) (x : χ) :
    crossingClass (c x).turn (fun r => (w r : F)) = -crossingClass (c x) fun r => (w r : F) := by
  have u := fun r => (w r).isUnit
  have h2 := hg.bl x
  have h4 := hg.rt x
  have h5 : IsUnit ((w (c x).lft : F) * w (c x).rgt - w (c x).top * w (c x).bot) := hg.x x
  have k : q (w (c x).lft : F) (w (c x).bot) + q (w (c x).bot : F) (w (c x).lft) +
      (q ((w (c x).top : F) * w (c x).bot) (w (c x).lft * w (c x).rgt) +
        q ((w (c x).rgt : F) * w (c x).lft) (w (c x).top * w (c x).bot)) =
      q (w (c x).top : F) (w (c x).rgt) + q (w (c x).rgt : F) (w (c x).top) :=
    q_mul (u _) (u _) ((u _).mul (u _)) ((u _).mul (u _)) h2 h5
      (by convert ((u (c x).bot).mul (u (c x).lft)).mul h4 using 1; ring) (u _) ((u _).mul (u _)) (u _) (u _)
      (by ring) (by ring) (by ring) (by ring)
  rw [crossingClass_q, crossingClass_q]
  simp only [Crossing.turn]
  linear_combination (norm := module) k

/-- **A quarter turn keeps the class**: the class of a diagram does not depend on the direction in which it is
read. -/
theorem diagramClass_turn {κ χ : Type*} [Fintype χ] {c : χ → Crossing κ} {w : κ → Fˣ} (hg : Good (R := F) c w) :
    diagramClass (fun x => (c x).turn) (fun r => (w r : F)) = diagramClass c fun r => (w r : F) := by
  simp only [diagramClass]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [crossingClass_turn hg]
  simp [Crossing.turn]

/-! ## First move -/

/-- **First move on the class**: a curl has class zero. -/
theorem diagramClass_kink {b l : F} (s : ℤˣ) (hb : IsUnit b) (hl : IsUnit l) (hg : IsUnit (2 * b - l)) (hd : IsUnit (b - l)) :
    diagramClass (fun _ : Unit => (⟨0, 1, 0, 2, s⟩ : Crossing (Fin 3))) ![b, 2 * b - l, l] = 0 := by
  have hx := hl.mul hg
  have hd' : IsUnit (l - b) := by simpa using hd.neg
  have f : q (b - l) b + q (b - l) b + q b (2 * b - l) = q ((b - l) ^ 2) (b ^ 2) + q (b - l) (2 * b - l) := by
    refine q_five hd hb (hd.pow 2) (hb.pow 2) (by simpa using hl) (by convert hx using 1; ring)
      (by convert (hd.mul hb).mul hl using 1; ring) hb hg hg ?_ ?_ ?_ <;> ring
  have r1 : q b (2 * b - l) + q (b - l) (2 * b - l) = q l b + q (b - l) b := by
    refine q_refl hb hg hl hb (by convert hd using 1; ring) hd (by convert hd.pow 2 using 1; ring) hg hb ?_ ?_ <;> ring
  have r2 : q (l * (2 * b - l)) (b ^ 2) + q ((b - l) ^ 2) (b ^ 2) = q l b + q (b - l) b := by
    refine q_refl hx (hb.pow 2) hl hb (by convert hd.pow 2 using 1; ring) hd (by convert (hl.mul hb).mul hd using 1; ring)
      (hb.pow 2) hb ?_ ?_ <;> ring
  have i1 : (2 : ℕ) • (q (2 * b - l) b + q b (2 * b - l)) = 0 :=
    q_inv hl hb hg hb hd (by convert hd' using 1; ring) (by convert hd.pow 2 using 1; ring) hg (by ring)
  have m : q (2 * b - l) b + q b (2 * b - l) + (q l b + q b l) = q (l * (2 * b - l)) (b ^ 2) + q (b * b) (l * (2 * b - l)) := by
    refine q_mul hg hb hl hb (by convert hd' using 1; ring) hd (by convert hd.pow 2 using 1; ring) hg hl (hb.pow 2) hx
      ?_ ?_ ?_ ?_ <;> ring
  have key : crossingClass (⟨0, 1, 0, 2, s⟩ : Crossing (Fin 3)) ![b, 2 * b - l, l] = 0 := by
    rw [crossingClass_q]
    change q (2 * b - l) b + q l b + q (b * b) (l * (2 * b - l)) - q b l - q b (2 * b - l) = 0
    linear_combination (norm := module) i1 - m - f - r1 - r2
  simp only [diagramClass, Finset.univ_unique, Finset.sum_singleton]
  rw [key, smul_zero]

/-! ## Second move -/

/-- **Second move on the class**, with no hypothesis beyond the shapes: two crossings of opposite signs, one above the other,
have class zero. -/
theorem diagramClass_bigon {w : Fin 5 → Fˣ} (hg : Good (R := F) bigon w) (h : (w 0 : F) = w 4) :
    diagramClass bigon (fun r => (w r : F)) = 0 := by
  have u := fun r => (w r).isUnit
  have h1 : IsUnit ((w 0 : F) - w 1) := hg.br 0
  have h2 : IsUnit ((w 0 : F) - w 3) := hg.bl 0
  have h3 : IsUnit ((w 3 : F) - w 2) := hg.lt 0
  have h4 : IsUnit ((w 1 : F) - w 2) := hg.rt 0
  have h5 : IsUnit ((w 3 : F) * w 1 - w 2 * w 0) := hg.x 0
  have ux := (u 2).mul (u 0)
  have uy := (u 3).mul (u 1)
  have m1 : q (w 1 : F) (w 0) + q (w 0 : F) (w 1) + (q ((w 2 : F) * w 0) (w 3 * w 1) + q ((w 3 : F) * w 1) (w 2 * w 0)) =
      q (w 2 : F) (w 3) + q (w 3 : F) (w 2) :=
    q_mul (u 1) (u 0) ux uy h1 h5 (by convert ((u 0).mul (u 1)).mul h3 using 1; ring) (u 1) ux (u 3) (u 2) (by ring) (by ring)
      (by ring) (by ring)
  have m2 : q (w 3 : F) (w 0) + q (w 0 : F) (w 3) + (q ((w 2 : F) * w 0) (w 3 * w 1) + q ((w 3 : F) * w 1) (w 2 * w 0)) =
      q (w 2 : F) (w 1) + q (w 1 : F) (w 2) :=
    q_mul (u 3) (u 0) ux uy h2 h5 (by convert ((u 0).mul (u 3)).mul h4 using 1; ring) (u 3) ux (u 1) (u 2) (by ring) (by ring)
      (by ring) (by ring)
  have k : (2 : ℕ) • (q ((w 2 : F) * w 0) (w 3 * w 1) + q ((w 3 : F) * w 1) (w 2 * w 0)) = 0 :=
    q_inv (u 1) (u 2) ux uy (by simpa using h4.neg) h5 (by convert ((u 1).mul (u 2)).mul h2.neg using 1; ring) ux (by ring)
  have hs : diagramClass bigon (fun r => (w r : F)) =
      crossingClass (bigon 0) (fun r => (w r : F)) - crossingClass (bigon 1) fun r => (w r : F) := by
    simp only [diagramClass, Fin.sum_univ_two]
    simp [bigon_zero, bigon_one, sub_eq_add_neg]
  rw [hs]
  simp only [crossingClass_q, bigon_zero, bigon_one, ← h, mul_comm (w 2 : F) (w 0)]
  linear_combination (norm := module) m1 + m2 - k

/-! ## Third move -/

section Triangle

variable {L B₁ B₂ G T₁ T₂ X Y e : F}

private theorem triF0 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q B₁ B₂ + q X L + q (-(L * (B₁ - B₂))) (L * B₂ - X * B₁) = q (B₁ * X) (L * B₂) + q (-(X * (B₁ - B₂))) (L * B₂ - X * B₁) := by
  refine q_five u1 u2 (u1.mul u6) (u0.mul u2)
      (unit_of_eq u2 ((u8.neg).mul u2) (by ring))
      (unit_of_eq (u0.mul u2) (u12.mul (u0.mul u2)) (by ring))
      (unit_of_eq (u0.mul u2) ((u1.mul u10).mul (u2.mul (u0.mul u2))) (by ring)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact u0
  · exact u12
  · exact u12
  · ring
  · ring
  · ring

private theorem triF1 (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u3 : IsUnit G) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q B₂ B₁ + q Y G + q (-(G * (L * B₂ - X * B₁))) ((B₁ - B₂) * (X * G - T₂ * B₂)) = q (B₂ * Y) (B₁ * G) + q (-(Y * (L * B₂ - X * B₁))) ((B₁ - B₂) * (X * G - T₂ * B₂)) := by
  subst hG hY
  refine q_five u2 u1 (u2.mul u7) (u1.mul u3)
      (unit_of_eq u1 (u8.mul u1) (by ring))
      (unit_of_eq ((u1.mul u3).mul u12) ((((u8.pow 2).mul u16).neg).mul (u1.mul u3)) (by linear_combination (B₁*B₂*T₂*e^2*(B₁ - B₂)^2*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he))
      (unit_of_eq ((u1.mul u3).mul u10) (((u2.mul u8).mul u18).mul (u1.mul (u1.mul u3))) (by linear_combination (-B₁^2*B₂*e^2*(B₁ - B₂)*(T₁ - T₂)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact u3
  · exact u8.mul u16
  · exact u8.mul u16
  · ring
  · linear_combination (B₁*B₂*T₂*e^2*(B₁ - B₂)^2*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he
  · linear_combination (B₂^2*T₂*e^2*(B₁ - B₂)^2*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he

private theorem triF2 (u0 : IsUnit L) (u4 : IsUnit T₁) (u5 : IsUnit T₂) (u6 : IsUnit X) (u10 : IsUnit (L - X))
    (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁)) (he : (L - X) * e - 1 = 0)
    (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q X L + q T₁ T₂ + q (-(T₂ * (L * B₂ - X * B₁))) ((L - X) * (X * G - T₂ * B₂)) = q (T₁ * X) (L * T₂) + q (-(T₁ * (L * B₂ - X * B₁))) ((L - X) * (X * G - T₂ * B₂)) := by
  subst hG
  refine q_five u6 u0 (u4.mul u6) (u0.mul u5)
      (unit_of_eq u0 (u10.mul u0) (by ring))
      (unit_of_eq ((u0.mul u5).mul u12) ((((u10.pow 2).mul u16).neg).mul (u0.mul u5)) (by linear_combination (L*T₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he))
      (unit_of_eq (u0.mul u5) ((u6.mul u18).mul (u0.mul (u0.mul u5))) (by ring)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact u5
  · exact u10.mul u16
  · exact u10.mul u16
  · ring
  · linear_combination (L*T₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he
  · linear_combination (T₁*X^2*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he

private theorem triF3 (u3 : IsUnit G) (u4 : IsUnit T₁) (u5 : IsUnit T₂) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u18 : IsUnit (T₂ - T₁)) (he : (L - X) * e - 1 = 0)
    (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q T₁ T₂ + q (T₂ * Y) (G * T₁) + q (G * (L - X)) (T₂ * (B₁ - B₂)) = q Y G + q (Y * (L - X)) (T₁ * (B₁ - B₂)) := by
  subst hG hY
  refine q_five u4 u5 u7 u3
      (unit_of_eq u5 (u18.mul u5) (by ring))
      (unit_of_eq (u3.mul u10) ((u8.mul u18).mul u3) (by linear_combination (-e^2*(B₁ - B₂)*(T₁ - T₂)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he))
      (unit_of_eq ((u3.mul u5).mul (u10.pow 2)) ((u12.mul (u18.pow 2)).mul (u5.mul u3)) (by linear_combination (-T₂*e^2*(T₁ - T₂)^2*(B₁*X - B₂*L)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact u3.mul u4
  · exact u5.mul u8
  · exact u4.mul u8
  · ring
  · linear_combination (T₂*e^2*(B₁ - B₂)*(T₁ - T₂)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he
  · linear_combination (T₁*e^2*(B₁ - B₂)*(T₁ - T₂)*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he

private theorem triF4 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q (-(B₂ * T₂)) (X * G - T₂ * B₂) + q (-((L - X) * (X * G - T₂ * B₂))) (T₂ * (L * B₂ - X * B₁)) + q (-(G * (L * B₂ - X * B₁))) ((B₁ - B₂) * (X * G - T₂ * B₂)) = q (B₂ * (L - X)) (L * B₂ - X * B₁) + q (G * (L - X)) (T₂ * (B₁ - B₂)) := by
  subst hG
  refine q_five ((u2.mul u5).neg) u16 (u2.mul u10) u12
      (unit_of_eq u16 ((u3.mul u6).mul u16) (by ring))
      (unit_of_eq u12 (((u6.mul u8).neg).mul u12) (by ring))
      (unit_of_eq (u10.mul u16) (((u2.mul u6).mul u18).mul (u16.mul u12)) (by linear_combination (-B₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)*(B₁*L*T₂*X*e^2 - B₁*T₁*X^2*e^2 + B₂*L*T₁*X*e^2 - 2*B₂*L*T₂*X*e^2 + B₂*T₂*X^2*e^2 - B₂*T₂)) * he)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact u5.mul u12
  · exact u8.mul u16
  · exact u5.mul u8
  · ring
  · ring
  · ring

private theorem triF5 (u0 : IsUnit L) (u1 : IsUnit B₁) (u4 : IsUnit T₁) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q (-(X * G - T₂ * B₂)) (B₁ * T₁) + q (-(T₁ * (L * B₂ - X * B₁))) ((L - X) * (X * G - T₂ * B₂)) + q (Y * (L - X)) (T₁ * (B₁ - B₂)) = q (L * B₂ - X * B₁) (B₁ * (L - X)) + q (-(Y * (L * B₂ - X * B₁))) ((B₁ - B₂) * (X * G - T₂ * B₂)) := by
  subst hG hY
  refine q_five (u16.neg) (u1.mul u4) u12 (u1.mul u10)
      (unit_of_eq (u1.mul u4) ((u0.mul u7).mul (u1.mul u4)) (by linear_combination (-B₁*T₁*(B₁*T₁ - B₂*T₂)*(L*e - X*e + 1)) * he))
      (unit_of_eq (u1.mul u10) ((u0.mul u8).mul (u1.mul u10)) (by ring))
      (unit_of_eq ((u1.mul u4).mul (u10.pow 2)) (((u0.mul u12).mul u18).mul ((u1.mul u4).mul (u1.mul u10))) (by linear_combination (-B₁^2*T₁*X*(L - X)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact u10.mul u16
  · exact u4.mul u8
  · exact u8.mul u16
  · ring
  · linear_combination (-B₁*T₁*(B₁ - B₂)*(L - X)*(B₁*T₁ - B₂*T₂)*(L*e - X*e + 1)) * he
  · linear_combination ((B₁ - B₂)*(B₁*T₁ - B₂*T₂)*(B₁*X - B₂*L)*(L*e - X*e + 1)*(B₁*L*T₂*X*e^2 - B₁*T₁*X^2*e^2 + B₂*L*T₁*X*e^2 - 2*B₂*L*T₂*X*e^2 + B₂*T₂*X^2*e^2 - B₂*T₂)) * he

private theorem triI2 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u11 : IsUnit (B₂ - X))
    (u15 : IsUnit (G - T₂)) (u16 : IsUnit (X * G - T₂ * B₂)) :
    (2 : ℕ) • (q (G * X) (B₂ * T₂) + q (B₂ * T₂) (G * X)) = 0 := by
  refine q_inv u2 u6 (u3.mul u6) (u2.mul u5)
      (unit_of_eq u6 ((u11.neg).mul u6) (by ring))
      (unit_of_eq (u2.mul u5) ((u16.neg).mul (u2.mul u5)) (by ring))
      (unit_of_eq u5 ((u15.neg).mul (u6.mul (u2.mul u5))) (by ring)) (u3.mul u6) ?_
  ring

private theorem triR0 (u0 : IsUnit L) (u1 : IsUnit B₁) (u4 : IsUnit T₁) (u7 : IsUnit Y) (u9 : IsUnit (B₁ - L))
    (u16 : IsUnit (X * G - T₂ * B₂)) (u20 : IsUnit (Y - T₁)) (he : (L - X) * e - 1 = 0)
    (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q (-(X * G - T₂ * B₂)) (B₁ * T₁) + q (L * Y) (B₁ * T₁) = q (B₁ - L) B₁ + q L B₁ := by
  subst hG hY
  refine q_refl (u16.neg) (u1.mul u4) u9 u1
      (unit_of_eq (u1.mul u4) ((u0.mul u7).mul (u1.mul u4)) (by linear_combination (-B₁*T₁*(B₁*T₁ - B₂*T₂)*(L*e - X*e + 1)) * he))
      (unit_of_eq u1 (u0.mul u1) (by ring))
      (unit_of_eq (u1.mul u4) (((u0.mul u20).neg).mul ((u1.mul u4).mul u1)) (by linear_combination (B₁^2*T₁*(B₁*T₁ - B₂*T₂)*(L*e - X*e + 1)) * he)) (u1.mul u4) u1 ?_ ?_
  · linear_combination (-B₁*T₁*(B₁*T₁ - B₂*T₂)*(L*e - X*e + 1)) * he
  · ring

private theorem triR1 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u9 : IsUnit (B₁ - L))
    (u11 : IsUnit (B₂ - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q (B₁ - L) B₁ + q L B₁ = q (B₂ - X) B₂ + q X B₂ := by
  refine q_refl u9 u1 u11 u2
      (unit_of_eq u1 (u0.mul u1) (by ring))
      (unit_of_eq u2 (u6.mul u2) (by ring))
      (unit_of_eq (u1.mul u2) ((u12.neg).mul (u1.mul u2)) (by ring)) u1 u2 ?_ ?_
  · ring
  · ring

private theorem triR2 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u11 : IsUnit (B₂ - X))
    (u15 : IsUnit (G - T₂)) (u16 : IsUnit (X * G - T₂ * B₂)) :
    q (B₂ - X) B₂ + q X B₂ = q (-(X * G - T₂ * B₂)) (B₂ * T₂) + q (G * X) (B₂ * T₂) := by
  refine q_refl u11 u2 (u16.neg) (u2.mul u5)
      (unit_of_eq u2 (u6.mul u2) (by ring))
      (unit_of_eq (u2.mul u5) ((u3.mul u6).mul (u2.mul u5)) (by ring))
      (unit_of_eq (u2.mul u5) ((u6.mul u15).mul (u2.mul (u2.mul u5))) (by ring)) u2 (u2.mul u5) ?_ ?_
  · ring
  · ring

private theorem triR3 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q (B₁ * (L - X)) (L * B₂ - X * B₁) + q (-(L * (B₁ - B₂))) (L * B₂ - X * B₁) = q B₁ B₂ + q (-(B₁ - B₂)) B₂ := by
  refine q_refl (u1.mul u10) u12 u1 u2
      (unit_of_eq u12 (((u0.mul u8).neg).mul u12) (by ring))
      (unit_of_eq u2 ((u8.neg).mul u2) (by ring))
      (unit_of_eq (u2.mul u12) (((u1.mul u6).mul u8).mul (u12.mul u2)) (by ring)) u12 u2 ?_ ?_
  · ring
  · ring

private theorem triR4 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q B₁ B₂ + q (-(B₁ - B₂)) B₂ = q (L * B₂ - X * B₁) (B₂ * (L - X)) + q (X * (B₁ - B₂)) (B₂ * (L - X)) := by
  refine q_refl u1 u2 u12 (u2.mul u10)
      (unit_of_eq u2 ((u8.neg).mul u2) (by ring))
      (unit_of_eq (u2.mul u10) ((u6.mul u8).mul (u2.mul u10)) (by ring))
      (unit_of_eq (u2.mul u10) ((u0.mul u8).mul (u2.mul (u2.mul u10))) (by ring)) u2 (u2.mul u10) ?_ ?_
  · ring
  · ring

private theorem triR5 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q (L * B₂ - X * B₁) (B₂ * (L - X)) + q (X * (B₁ - B₂)) (B₂ * (L - X)) = q (-(X * G - T₂ * B₂)) (B₂ * T₂) + q (G * X) (B₂ * T₂) := by
  subst hG
  refine q_refl u12 (u2.mul u10) (u16.neg) (u2.mul u5)
      (unit_of_eq (u2.mul u10) ((u6.mul u8).mul (u2.mul u10)) (by ring))
      (unit_of_eq (u2.mul u5) ((u3.mul u6).mul (u2.mul u5)) (by ring))
      (unit_of_eq ((u2.mul u5).mul (u10.pow 2)) ((((u6.mul u12).mul u18).neg).mul ((u2.mul u10).mul (u2.mul u5))) (by linear_combination (B₂^2*T₂*X*(L - X)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he)) (u2.mul u10) (u2.mul u5) ?_ ?_
  · ring
  · ring

private theorem triR6 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q (B₂ * (L - X)) (L * B₂ - X * B₁) + q (-(X * (B₁ - B₂))) (L * B₂ - X * B₁) = q (-((L - X) * (X * G - T₂ * B₂))) (T₂ * (L * B₂ - X * B₁)) + q (-(X * (T₂ - T₁))) (T₂ * (L - X)) := by
  subst hG
  refine q_refl (u2.mul u10) u12 ((u10.mul u16).neg) (u5.mul u12)
      (unit_of_eq u12 (((u6.mul u8).neg).mul u12) (by ring))
      (unit_of_eq (u5.mul u10) (((u6.mul u18).neg).mul (u5.mul u12)) (by linear_combination (T₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he))
      (unit_of_eq (u5.mul u12) (((u3.mul u6).mul u10).mul (u12.mul (u5.mul u12))) (by ring)) u12 (u5.mul u10) ?_ ?_
  · ring
  · linear_combination (T₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he

private theorem triR7 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q (-((L - X) * (X * G - T₂ * B₂))) (T₂ * (L * B₂ - X * B₁)) + q (-(X * (T₂ - T₁))) (T₂ * (L - X)) = q (-(X * G - T₂ * B₂)) (B₂ * T₂) + q (G * X) (B₂ * T₂) := by
  subst hG
  refine q_refl ((u10.mul u16).neg) (u5.mul u12) (u16.neg) (u2.mul u5)
      (unit_of_eq (u5.mul u10) (((u6.mul u18).neg).mul (u5.mul u12)) (by linear_combination (T₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he))
      (unit_of_eq (u2.mul u5) ((u3.mul u6).mul (u2.mul u5)) (by ring))
      (unit_of_eq ((u2.mul u5).mul u12) ((((u6.mul u8).mul u16).neg).mul ((u5.mul u12).mul (u2.mul u5))) (by ring)) (u5.mul u10) (u2.mul u5) ?_ ?_
  · linear_combination (T₂*X*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he
  · ring

private theorem triI8 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    (2 : ℕ) • (q (B₂ * (L - X)) (L * B₂ - X * B₁) + q (L * B₂ - X * B₁) (B₂ * (L - X))) = 0 := by
  refine q_inv u1 u2 (u2.mul u10) u12
      (unit_of_eq u2 ((u8.neg).mul u2) (by ring))
      (unit_of_eq u12 (((u6.mul u8).neg).mul u12) (by ring))
      (unit_of_eq u12 (((u0.mul u8).neg).mul (u2.mul u12)) (by ring)) (u2.mul u10) ?_
  ring

private theorem triI9 (u3 : IsUnit G) (u4 : IsUnit T₁) (u5 : IsUnit T₂) (u7 : IsUnit Y) (u10 : IsUnit (L - X))
    (u12 : IsUnit (L * B₂ - X * B₁)) (u15 : IsUnit (G - T₂)) (u18 : IsUnit (T₂ - T₁)) (u20 : IsUnit (Y - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    (2 : ℕ) • (q (G * T₁) (T₂ * Y) + q (T₂ * Y) (G * T₁)) = 0 := by
  subst hG hY
  refine q_inv u5 u3 (u3.mul u4) (u5.mul u7)
      (unit_of_eq u3 (u15.mul u3) (by ring))
      (unit_of_eq ((u5.mul u7).mul (u10.pow 2)) (((u12.mul (u18.pow 2)).neg).mul (u5.mul u7)) (by linear_combination (T₂*e^2*(T₁ - T₂)^2*(B₁*X - B₂*L)*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he))
      (unit_of_eq u7 (u20.mul (u3.mul (u5.mul u7))) (by ring)) (u3.mul u4) ?_
  ring

private theorem triM0 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q (B₂ * (L - X)) (X * (B₁ - B₂)) + q (X * (B₁ - B₂)) (B₂ * (L - X)) + (q (T₂ * (B₁ - B₂)) (G * (L - X)) + q (G * (L - X)) (T₂ * (B₁ - B₂))) = q (B₂ * T₂) (G * X) + q (G * X) (B₂ * T₂) := by
  subst hG
  refine q_mul (u2.mul u10) (u6.mul u8) (u5.mul u8) (u3.mul u10)
      (unit_of_eq (u6.mul u8) ((u12.neg).mul (u6.mul u8)) (by ring))
      (unit_of_eq (u3.mul (u10.pow 2)) (((u12.mul u18).neg).mul (u3.mul u10)) (by linear_combination (e^2*(L - X)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)^2) * he))
      (unit_of_eq (u3.mul u6) (u16.mul ((u6.mul u8).mul (u3.mul u10))) (by ring)) (u2.mul u10) (u5.mul u8) (u3.mul u6) (u2.mul u5) ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM1 (u0 : IsUnit L) (u1 : IsUnit B₁) (u4 : IsUnit T₁) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q (L * (B₁ - B₂)) (B₁ * (L - X)) + q (B₁ * (L - X)) (L * (B₁ - B₂)) + (q (Y * (L - X)) (T₁ * (B₁ - B₂)) + q (T₁ * (B₁ - B₂)) (Y * (L - X))) = q (L * Y) (B₁ * T₁) + q (B₁ * T₁) (L * Y) := by
  subst hG hY
  refine q_mul (u0.mul u8) (u1.mul u10) (u7.mul u10) (u4.mul u8)
      (unit_of_eq (u1.mul u10) (u12.mul (u1.mul u10)) (by ring))
      (unit_of_eq ((u4.mul u8).mul u10) ((u12.mul u18).mul (u4.mul u8)) (by linear_combination (-T₁*(B₁ - B₂)*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he))
      (unit_of_eq (u1.mul u4) ((u16.neg).mul ((u1.mul u10).mul (u4.mul u8))) (by linear_combination (-B₁*T₁*(B₁ - B₂)*(L - X)*(B₁*T₁ - B₂*T₂)*(L*e - X*e + 1)) * he)) (u0.mul u8) (u7.mul u10) (u1.mul u4) (u0.mul u7) ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM2 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q (B₁ * X) (L * B₂) + q (L * B₂) (B₁ * X) + (q B₂ B₁ + q B₁ B₂) = q X L + q L X := by
  refine q_mul (u1.mul u6) (u0.mul u2) u2 u1
      (unit_of_eq (u0.mul u2) (u12.mul (u0.mul u2)) (by ring))
      (unit_of_eq u1 (u8.mul u1) (by ring))
      (unit_of_eq u0 (u10.mul ((u0.mul u2).mul u1)) (by ring)) (u1.mul u6) u2 u0 u6 ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM3 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q (L * B₂ - X * B₁) (B₂ * (L - X)) + q (B₂ * (L - X)) (L * B₂ - X * B₁) + (q (B₁ * (L - X)) (L * B₂ - X * B₁) + q (L * B₂ - X * B₁) (B₁ * (L - X))) = q B₁ B₂ + q B₂ B₁ := by
  refine q_mul u12 (u2.mul u10) (u1.mul u10) u12
      (unit_of_eq (u2.mul u10) ((u6.mul u8).mul (u2.mul u10)) (by ring))
      (unit_of_eq u12 (((u0.mul u8).neg).mul u12) (by ring))
      (unit_of_eq u2 ((u8.neg).mul ((u2.mul u10).mul u12)) (by ring)) u12 (u1.mul u10) u2 u1 ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM4 (u2 : IsUnit B₂) (u3 : IsUnit G) (u5 : IsUnit T₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u16 : IsUnit (X * G - T₂ * B₂)) (u18 : IsUnit (T₂ - T₁))
    (he : (L - X) * e - 1 = 0) (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2) :
    q (-(X * G - T₂ * B₂)) (B₂ * T₂) + q (-(B₂ * T₂)) (X * G - T₂ * B₂) + (q (-(T₂ * (L * B₂ - X * B₁))) ((L - X) * (X * G - T₂ * B₂)) + q (-((L - X) * (X * G - T₂ * B₂))) (T₂ * (L * B₂ - X * B₁))) = q (L * B₂ - X * B₁) (B₂ * (L - X)) + q (B₂ * (L - X)) (L * B₂ - X * B₁) := by
  subst hG
  refine q_mul (u16.neg) (u2.mul u5) ((u5.mul u12).neg) (u10.mul u16)
      (unit_of_eq (u2.mul u5) ((u3.mul u6).mul (u2.mul u5)) (by ring))
      (unit_of_eq ((u10.pow 2).mul u16) ((((u6.mul u12).mul u18).neg).mul (u10.mul u16)) (by linear_combination (X*(L - X)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)*(B₁*L*T₂*X*e^2 - B₁*T₁*X^2*e^2 + B₂*L*T₁*X*e^2 - 2*B₂*L*T₂*X*e^2 + B₂*T₂*X^2*e^2 - B₂*T₂)) * he))
      (unit_of_eq (u2.mul u10) ((u6.mul u8).mul ((u2.mul u5).mul (u10.mul u16))) (by ring)) u16 (u5.mul u12) (u2.mul u10) u12 ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM5 (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u6 : IsUnit X) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) :
    q (B₂ * (L - X)) (X * (B₁ - B₂)) + q (X * (B₁ - B₂)) (B₂ * (L - X)) + (q (L * (B₁ - B₂)) (B₁ * (L - X)) + q (B₁ * (L - X)) (L * (B₁ - B₂))) = q (L * B₂) (B₁ * X) + q (B₁ * X) (L * B₂) := by
  refine q_mul (u2.mul u10) (u6.mul u8) (u0.mul u8) (u1.mul u10)
      (unit_of_eq (u6.mul u8) ((u12.neg).mul (u6.mul u8)) (by ring))
      (unit_of_eq (u1.mul u10) (u12.mul (u1.mul u10)) (by ring))
      (unit_of_eq (u1.mul u6) ((u12.neg).mul ((u6.mul u8).mul (u1.mul u10))) (by ring)) (u2.mul u10) (u0.mul u8) (u1.mul u6) (u0.mul u2) ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM6 (u3 : IsUnit G) (u4 : IsUnit T₁) (u5 : IsUnit T₂) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u18 : IsUnit (T₂ - T₁)) (he : (L - X) * e - 1 = 0)
    (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q (Y * (L - X)) (T₁ * (B₁ - B₂)) + q (T₁ * (B₁ - B₂)) (Y * (L - X)) + (q (T₂ * (B₁ - B₂)) (G * (L - X)) + q (G * (L - X)) (T₂ * (B₁ - B₂))) = q (T₂ * Y) (G * T₁) + q (G * T₁) (T₂ * Y) := by
  subst hG hY
  refine q_mul (u7.mul u10) (u4.mul u8) (u5.mul u8) (u3.mul u10)
      (unit_of_eq ((u4.mul u8).mul u10) ((u12.mul u18).mul (u4.mul u8)) (by linear_combination (-T₁*(B₁ - B₂)*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he))
      (unit_of_eq (u3.mul (u10.pow 2)) (((u12.mul u18).neg).mul (u3.mul u10)) (by linear_combination (e^2*(L - X)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)^2) * he))
      (unit_of_eq ((u3.mul u4).mul (u10.pow 2)) ((u12.mul (u18.pow 2)).mul ((u4.mul u8).mul (u3.mul u10))) (by linear_combination (-T₁*e^2*(B₁ - B₂)*(L - X)*(T₁ - T₂)^2*(B₁*X - B₂*L)*(L*e - X*e + 1)*(B₁*L*T₂ - B₁*T₁*X + B₂*L*T₁ - 2*B₂*L*T₂ + B₂*T₂*X)) * he)) (u7.mul u10) (u5.mul u8) (u3.mul u4) (u5.mul u7) ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem triM7 (u3 : IsUnit G) (u4 : IsUnit T₁) (u5 : IsUnit T₂) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂))
    (u10 : IsUnit (L - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u18 : IsUnit (T₂ - T₁)) (he : (L - X) * e - 1 = 0)
    (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    q (G * T₁) (T₂ * Y) + q (T₂ * Y) (G * T₁) + (q T₂ T₁ + q T₁ T₂) = q G Y + q Y G := by
  subst hG hY
  refine q_mul (u3.mul u4) (u5.mul u7) u5 u4
      (unit_of_eq ((u5.mul u7).mul (u10.pow 2)) (((u12.mul (u18.pow 2)).neg).mul (u5.mul u7)) (by linear_combination (T₂*e^2*(T₁ - T₂)^2*(B₁*X - B₂*L)*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he))
      (unit_of_eq u4 ((u18.neg).mul u4) (by ring))
      (unit_of_eq (u7.mul u10) (((u8.mul u18).neg).mul ((u5.mul u7).mul u4)) (by linear_combination (T₁*T₂*e^2*(B₁ - B₂)*(T₁ - T₂)*(L*e - X*e + 1)*(B₁*L*T₁ - 2*B₁*T₁*X + B₁*T₂*X - B₂*L*T₂ + B₂*T₁*X)) * he)) (u3.mul u4) u5 u7 u3 ?_ ?_ ?_ ?_
  · ring
  · ring
  · ring
  · ring

private theorem tri_sum (u0 : IsUnit L) (u1 : IsUnit B₁) (u2 : IsUnit B₂) (u3 : IsUnit G) (u4 : IsUnit T₁) (u5 : IsUnit T₂)
    (u6 : IsUnit X) (u7 : IsUnit Y) (u8 : IsUnit (B₁ - B₂)) (u9 : IsUnit (B₁ - L)) (u10 : IsUnit (L - X))
    (u11 : IsUnit (B₂ - X)) (u12 : IsUnit (L * B₂ - X * B₁)) (u14 : IsUnit (X - T₂))
    (u15 : IsUnit (G - T₂)) (u16 : IsUnit (X * G - T₂ * B₂)) (u17 : IsUnit (L - T₁)) (u18 : IsUnit (T₂ - T₁))
    (u19 : IsUnit (B₁ - Y)) (u20 : IsUnit (Y - T₁)) (he : (L - X) * e - 1 = 0)
    (hG : G = (B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X) * e ^ 2)
    (hY : Y = (B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) * e ^ 2) :
    diagramClass before (outside L B₁ B₂ G T₁ T₂ X Y) - diagramClass after (outside L B₁ B₂ G T₁ T₂ X Y) = 0 := by
  have b02 : q (X * B₁) (L * B₂) = q (B₁ * X) (L * B₂) := q_eq (u0.mul u2) (u0.mul u2) (by ring)
  have b12 : q (T₂ * B₂) (X * G) = q (B₂ * T₂) (G * X) := q_eq (u6.mul u3) (u3.mul u6) (by ring)
  have a02 : q (Y * B₂) (B₁ * G) = q (B₂ * Y) (B₁ * G) := q_eq (u1.mul u3) (u1.mul u3) (by ring)
  have a12 : q (T₁ * B₁) (L * Y) = q (B₁ * T₁) (L * Y) := q_eq (u0.mul u7) (u0.mul u7) (by ring)
  have a22 : q (T₂ * Y) (T₁ * G) = q (T₂ * Y) (G * T₁) := q_eq (u4.mul u3) (u3.mul u4) (by ring)
  have F0 := triF0 u0 u1 u2 u6 u8 u10 u12
  have F1 := triF1 u1 u2 u3 u7 u8 u10 u12 u16 u18 he hG hY
  have F2 := triF2 u0 u4 u5 u6 u10 u12 u16 u18 he hG
  have F3 := triF3 u3 u4 u5 u7 u8 u10 u12 u18 he hG hY
  have F4 := triF4 u2 u3 u5 u6 u8 u10 u12 u16 u18 he hG
  have F5 := triF5 u0 u1 u4 u7 u8 u10 u12 u16 u18 he hG hY
  have I2 := triI2 u2 u3 u5 u6 u11 u15 u16
  have R0 := triR0 u0 u1 u4 u7 u9 u16 u20 he hG hY
  have R1 := triR1 u0 u1 u2 u6 u9 u11 u12
  have R2 := triR2 u2 u3 u5 u6 u11 u15 u16
  have R3 := triR3 u0 u1 u2 u6 u8 u10 u12
  have R4 := triR4 u0 u1 u2 u6 u8 u10 u12
  have R5 := triR5 u2 u3 u5 u6 u8 u10 u12 u16 u18 he hG
  have R6 := triR6 u2 u3 u5 u6 u8 u10 u12 u16 u18 he hG
  have R7 := triR7 u2 u3 u5 u6 u8 u10 u12 u16 u18 he hG
  have I8 := triI8 u0 u1 u2 u6 u8 u10 u12
  have I9 := triI9 u3 u4 u5 u7 u10 u12 u15 u18 u20 he hG hY
  have M0 := triM0 u2 u3 u5 u6 u8 u10 u12 u16 u18 he hG
  have M1 := triM1 u0 u1 u4 u7 u8 u10 u12 u16 u18 he hG hY
  have M2 := triM2 u0 u1 u2 u6 u8 u10 u12
  have M3 := triM3 u0 u1 u2 u6 u8 u10 u12
  have M4 := triM4 u2 u3 u5 u6 u8 u10 u12 u16 u18 he hG
  have M5 := triM5 u0 u1 u2 u6 u8 u10 u12
  have M6 := triM6 u3 u4 u5 u7 u8 u10 u12 u18 he hG hY
  have M7 := triM7 u3 u4 u5 u7 u8 u10 u12 u18 he hG hY
  simp only [diagramClass, Fin.sum_univ_three, crossingClass_q]
  simp [before, after, outside]
  linear_combination (norm := module) - (1 : ℤ) • F0 + (1 : ℤ) • F1 - (1 : ℤ) • F2 - (1 : ℤ) • F3 - (1 : ℤ) • F4 - (1 : ℤ) • F5 + (1 : ℤ) • I2 + (1 : ℤ) • R0 + (1 : ℤ) • R1 + (1 : ℤ) • R2 + (1 : ℤ) • R3 + (1 : ℤ) • R4 + (1 : ℤ) • R5 - (1 : ℤ) • R6 - (1 : ℤ) • R7 + (1 : ℤ) • I8 - (1 : ℤ) • I9 + (1 : ℤ) • M0 + (1 : ℤ) • M1 - (1 : ℤ) • M2 - (1 : ℤ) • M3 + (1 : ℤ) • M4 - (1 : ℤ) • M5 - (1 : ℤ) • M6 + (1 : ℤ) • M7 + (1 : ℤ) • b02 + (1 : ℤ) • b12 - (1 : ℤ) • a02 - (1 : ℤ) • a12 - (1 : ℤ) • a22

/-- **Third move on the class**, for three crossings of sign `1`: the class is the same before and after. The value
`G` of the region on the right is given by the equation of the old triangle (`triangle_before`), and `Y` is the value of the
new one. All values, and the differences at the six crossings, are units. -/
theorem diagramClass_triangle {w : Fin 8 → Fˣ} (hb : Good (R := F) before w) (ha : Good (R := F) after w)
    (h : (fun r => (w r : F)) = outside L B₁ B₂ G T₁ T₂ X Y)
    (hG : G * (L - X) ^ 2 = B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X)
    (hY : Y * (L - X) ^ 2 = B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) :
    diagramClass before (fun r => (w r : F)) = diagramClass after fun r => (w r : F) := by
  have e0 : (w 0 : F) = L := congrFun h 0
  have e1 : (w 1 : F) = B₁ := congrFun h 1
  have e2 : (w 2 : F) = B₂ := congrFun h 2
  have e3 : (w 3 : F) = G := congrFun h 3
  have e4 : (w 4 : F) = T₁ := congrFun h 4
  have e5 : (w 5 : F) = T₂ := congrFun h 5
  have e6 : (w 6 : F) = X := congrFun h 6
  have e7 : (w 7 : F) = Y := congrFun h 7
  have b0 : IsUnit ((w 1 : F) - w 2) := hb.br 0
  have b1 : IsUnit ((w 1 : F) - w 0) := hb.bl 0
  have b2 : IsUnit ((w 0 : F) - w 6) := hb.lt 0
  have b3 : IsUnit ((w 2 : F) - w 6) := hb.rt 0
  have b4 : IsUnit ((w 0 : F) * w 2 - w 6 * w 1) := hb.x 0
  have b6 : IsUnit ((w 6 : F) - w 5) := hb.lt 1
  have b7 : IsUnit ((w 3 : F) - w 5) := hb.rt 1
  have b8 : IsUnit ((w 6 : F) * w 3 - w 5 * w 2) := hb.x 1
  have b9 : IsUnit ((w 0 : F) - w 4) := hb.lt 2
  have b10 : IsUnit ((w 5 : F) - w 4) := hb.rt 2
  have a0 : IsUnit ((w 1 : F) - w 7) := ha.lt 0
  have a1 : IsUnit ((w 7 : F) - w 4) := ha.rt 1
  rw [e1, e2] at b0
  rw [e1, e0] at b1
  rw [e0, e6] at b2
  rw [e2, e6] at b3
  rw [e0, e2, e6, e1] at b4
  rw [e6, e5] at b6
  rw [e3, e5] at b7
  rw [e6, e3, e5, e2] at b8
  rw [e0, e4] at b9
  rw [e5, e4] at b10
  rw [e1, e7] at a0
  rw [e7, e4] at a1
  obtain ⟨e, he⟩ := b2.exists_right_inv
  rw [h, ← sub_eq_zero]
  refine tri_sum (e := e) (e0 ▸ (w 0).isUnit) (e1 ▸ (w 1).isUnit) (e2 ▸ (w 2).isUnit) (e3 ▸ (w 3).isUnit) (e4 ▸ (w 4).isUnit)
    (e5 ▸ (w 5).isUnit) (e6 ▸ (w 6).isUnit) (e7 ▸ (w 7).isUnit) b0 b1 b2 b3 b4 b6 b7 b8 b9 b10 a0 a1 (by linear_combination he)
    (by linear_combination e ^ 2 * hG - G * ((L - X) * e + 1) * he) (by linear_combination e ^ 2 * hY - Y * ((L - X) * e + 1) * he)

/-! ### Other signs -/

/-- The crossings of `c` with the signs `s`. -/
def signs {κ : Type*} (s : Fin 3 → ℤˣ) (c : Fin 3 → Crossing κ) (x : Fin 3) : Crossing κ := ⟨(c x).bot, (c x).rgt, (c x).top, (c x).lft, s x⟩

/-- **All signs change**: the class changes its sign, and the region equations stay the same (`regNum_neg`). So each third move
gives the one with the opposite signs. -/
theorem diagramClass_neg {κ : Type*} (s : Fin 3 → ℤˣ) (c : Fin 3 → Crossing κ) (w : κ → F) :
    diagramClass (signs (fun x => -s x) c) w = -diagramClass (signs s c) w := by
  simp [diagramClass, signs, crossingClass]

omit [Nontrivial F] [DecidableEq F] in
theorem regNum_neg {κ : Type*} [DecidableEq κ] (c : Crossing κ) (w : κ → F) (r : κ) :
    (⟨c.bot, c.rgt, c.top, c.lft, -c.s⟩ : Crossing κ).regNum w r = c.regDen w r ∧
      (⟨c.bot, c.rgt, c.top, c.lft, -c.s⟩ : Crossing κ).regDen w r = c.regNum w r := by
  obtain ⟨b, g, t, l, s⟩ := c
  rcases Int.units_eq_one_or s with rfl | rfl <;>
    constructor <;> simp [Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]

omit [Nontrivial F] [DecidableEq F] in
theorem _root_.MathlibExt.TileIntegral.Good.turn {κ χ : Type*} {c : χ → Crossing κ} {w : κ → Fˣ} (h : Good (R := F) c w) :
    Good (R := F) (fun x => (c x).turn) w := by
  refine ⟨fun x => ?_, h.lt, fun x => ?_, h.br, fun x => ?_⟩
  · simpa [Crossing.turn] using (h.bl x).neg
  · simpa [Crossing.turn] using (h.rt x).neg
  · have := (h.x x).neg
    change IsUnit ((w (c x).top : F) * w (c x).bot - w (c x).rgt * w (c x).lft)
    change IsUnit (-((w (c x).lft : F) * w (c x).rgt - w (c x).top * w (c x).bot)) at this
    convert this using 1; ring

/-- **Third move with the signs `+ - -`** before and `- - +` after. It is `diagramClass_triangle` with the six outer regions rotated by two
places. -/
theorem diagramClass_triangle_rot {w : Fin 8 → Fˣ} (hb : Good (R := F) before w) (ha : Good (R := F) after w)
    (h : (fun r => (w r : F)) = outside L B₁ B₂ G T₁ T₂ X Y)
    (hG : T₁ * (B₂ - X) ^ 2 = G * B₂ * L - G * B₁ * X + T₂ * B₂ * B₁ - 2 * T₂ * B₂ * L + T₂ * L * X)
    (hY : Y * (B₂ - X) ^ 2 = G * B₂ * B₁ - 2 * G * B₁ * X + G * L * X - T₂ * B₂ * L + T₂ * B₁ * X) :
    diagramClass (signs ![1, -1, -1] before) (fun r => (w r : F)) =
      diagramClass (signs ![-1, -1, 1] after) fun r => (w r : F) := by
  have e0 : (w 0 : F) = L := congrFun h 0
  have e1 : (w 1 : F) = B₁ := congrFun h 1
  have e2 : (w 2 : F) = B₂ := congrFun h 2
  have e3 : (w 3 : F) = G := congrFun h 3
  have e4 : (w 4 : F) = T₁ := congrFun h 4
  have e5 : (w 5 : F) = T₂ := congrFun h 5
  have e6 : (w 6 : F) = X := congrFun h 6
  have e7 : (w 7 : F) = Y := congrFun h 7
  have gb : Good (R := F) before (fun i => w (![2, 3, 5, 4, 1, 0, 6, 7] i)) := by
    constructor
    · intro x; fin_cases x
      · have h : IsUnit ((w 3 : F) - w 5) := hb.rt 1
        change IsUnit ((w 3 : F) - w 5)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 5 : F) - w 4) := hb.rt 2
        change IsUnit ((w 5 : F) - w 4)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 0 : F) - w 6) := hb.lt 0
        change IsUnit ((w 6 : F) - w 0)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 2 : F) - w 3) := hb.br 1
        change IsUnit ((w 3 : F) - w 2)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 6 : F) - w 5) := hb.lt 1
        change IsUnit ((w 5 : F) - w 6)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 2 : F) - w 6) := hb.rt 0
        change IsUnit ((w 6 : F) - w 2)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 2 : F) - w 6) := hb.rt 0
        change IsUnit ((w 2 : F) - w 6)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 0 : F) - w 6) := hb.lt 0
        change IsUnit ((w 6 : F) - w 0)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 2) := hb.br 0
        change IsUnit ((w 2 : F) - w 1)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 6 : F) - w 5) := hb.lt 1
        change IsUnit ((w 5 : F) - w 6)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 0 : F) - w 4) := hb.lt 2
        change IsUnit ((w 4 : F) - w 0)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 0) := hb.bl 0
        change IsUnit ((w 0 : F) - w 1)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 6 : F) * w 3 - w 5 * w 2) := hb.x 1
        change IsUnit ((w 2 : F) * w 5 - w 6 * w 3)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 0 : F) * w 5 - w 4 * w 6) := hb.x 2
        change IsUnit ((w 6 : F) * w 4 - w 0 * w 5)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 0 : F) * w 2 - w 6 * w 1) := hb.x 0
        change IsUnit ((w 2 : F) * w 0 - w 1 * w 6)
        convert h using 1 <;> ring
  have ga : Good (R := F) after (fun i => w (![2, 3, 5, 4, 1, 0, 6, 7] i)) := by
    constructor
    · intro x; fin_cases x
      · have h : IsUnit ((w 5 : F) - w 4) := hb.rt 2
        change IsUnit ((w 5 : F) - w 4)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 3 : F) - w 7) := ha.rt 0
        change IsUnit ((w 3 : F) - w 7)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 7 : F) - w 4) := ha.rt 1
        change IsUnit ((w 7 : F) - w 4)
        convert h using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 3 : F) - w 5) := hb.rt 1
        change IsUnit ((w 5 : F) - w 3)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 2 : F) - w 3) := hb.br 1
        change IsUnit ((w 3 : F) - w 2)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 7) := ha.lt 0
        change IsUnit ((w 7 : F) - w 1)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 3 : F) - w 7) := ha.rt 0
        change IsUnit ((w 3 : F) - w 7)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 2) := hb.br 0
        change IsUnit ((w 2 : F) - w 1)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 0) := hb.bl 0
        change IsUnit ((w 1 : F) - w 0)
        convert h using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 7 : F) - w 4) := ha.rt 1
        change IsUnit ((w 4 : F) - w 7)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 7) := ha.lt 0
        change IsUnit ((w 7 : F) - w 1)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 0 : F) - w 4) := hb.lt 2
        change IsUnit ((w 4 : F) - w 0)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 4 : F) * w 3 - w 5 * w 7) := ha.x 2
        change IsUnit ((w 3 : F) * w 4 - w 7 * w 5)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 1 : F) * w 3 - w 7 * w 2) := ha.x 0
        change IsUnit ((w 2 : F) * w 7 - w 1 * w 3)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 0 : F) * w 7 - w 4 * w 1) := ha.x 1
        change IsUnit ((w 1 : F) * w 4 - w 0 * w 7)
        convert h.neg using 1 <;> ring
  have t := diagramClass_triangle gb ga (L := B₂) (B₁ := G) (B₂ := T₂) (G := T₁) (T₁ := B₁) (T₂ := L) (X := X) (Y := Y)
    (by funext i; fin_cases i <;> simp [outside, e0, e1, e2, e3, e4, e5, e6, e7]) hG hY
  have b00 := crossingClass_turn (hb) 1
  have b01 := crossingClass_turn (hb.turn) 1
  have b02 := crossingClass_turn (hb.turn.turn) 1
  have b10 := crossingClass_turn (hb) 2
  have b11 := crossingClass_turn (hb.turn) 2
  have b12 := crossingClass_turn (hb.turn.turn) 2
  have b20 := crossingClass_turn (hb) 0
  have b21 := crossingClass_turn (hb.turn) 0
  have a00 := crossingClass_turn (ha) 2
  have a01 := crossingClass_turn (ha.turn) 2
  have a10 := crossingClass_turn (ha) 0
  have a11 := crossingClass_turn (ha.turn) 0
  have a12 := crossingClass_turn (ha.turn.turn) 0
  have a20 := crossingClass_turn (ha) 1
  have a21 := crossingClass_turn (ha.turn) 1
  have a22 := crossingClass_turn (ha.turn.turn) 1
  simp only [diagramClass, Fin.sum_univ_three, crossingClass_q] at t ⊢
  simp only [crossingClass_q] at b00 b01 b02 b10 b11 b12 b20 b21 a00 a01 a10 a11 a12 a20 a21 a22
  simp only [Crossing.turn, before, after, signs] at t b00 b01 b02 b10 b11 b12 b20 b21 a00 a01 a10 a11 a12 a20 a21 a22 ⊢
  simp at t b00 b01 b02 b10 b11 b12 b20 b21 a00 a01 a10 a11 a12 a20 a21 a22 ⊢
  linear_combination (norm := module) t - b00 + b01 - b02 - b10 + b11 - b12 + b20 - b21 - a00 + a01 + a10 - a11 + a12 + a20 - a21 + a22

/-- **Third move with the signs `- - +`** before and `+ - -` after: the outer regions rotated by four places. -/
theorem diagramClass_triangle_rot_rot {w : Fin 8 → Fˣ} (hb : Good (R := F) before w) (ha : Good (R := F) after w)
    (h : (fun r => (w r : F)) = outside L B₁ B₂ G T₁ T₂ X Y)
    (hG : B₁ * (T₂ - X) ^ 2 = T₁ * T₂ * B₂ - T₁ * G * X + L * T₂ * G - 2 * L * T₂ * B₂ + L * B₂ * X)
    (hY : Y * (T₂ - X) ^ 2 = T₁ * T₂ * G - 2 * T₁ * G * X + T₁ * B₂ * X - L * T₂ * B₂ + L * G * X) :
    diagramClass (signs ![-1, -1, 1] before) (fun r => (w r : F)) =
      diagramClass (signs ![1, -1, -1] after) fun r => (w r : F) := by
  have e0 : (w 0 : F) = L := congrFun h 0
  have e1 : (w 1 : F) = B₁ := congrFun h 1
  have e2 : (w 2 : F) = B₂ := congrFun h 2
  have e3 : (w 3 : F) = G := congrFun h 3
  have e4 : (w 4 : F) = T₁ := congrFun h 4
  have e5 : (w 5 : F) = T₂ := congrFun h 5
  have e6 : (w 6 : F) = X := congrFun h 6
  have e7 : (w 7 : F) = Y := congrFun h 7
  have gb : Good (R := F) before (fun i => w (![5, 4, 0, 1, 3, 2, 6, 7] i)) := by
    constructor
    · intro x; fin_cases x
      · have h : IsUnit ((w 0 : F) - w 4) := hb.lt 2
        change IsUnit ((w 4 : F) - w 0)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 0) := hb.bl 0
        change IsUnit ((w 0 : F) - w 1)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 2 : F) - w 6) := hb.rt 0
        change IsUnit ((w 6 : F) - w 2)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 5 : F) - w 4) := hb.rt 2
        change IsUnit ((w 4 : F) - w 5)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 0 : F) - w 6) := hb.lt 0
        change IsUnit ((w 0 : F) - w 6)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 6 : F) - w 5) := hb.lt 1
        change IsUnit ((w 6 : F) - w 5)
        convert h using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 6 : F) - w 5) := hb.lt 1
        change IsUnit ((w 5 : F) - w 6)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 2 : F) - w 6) := hb.rt 0
        change IsUnit ((w 6 : F) - w 2)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 3 : F) - w 5) := hb.rt 1
        change IsUnit ((w 5 : F) - w 3)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 0 : F) - w 6) := hb.lt 0
        change IsUnit ((w 0 : F) - w 6)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 2) := hb.br 0
        change IsUnit ((w 1 : F) - w 2)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 2 : F) - w 3) := hb.br 1
        change IsUnit ((w 2 : F) - w 3)
        convert h using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 0 : F) * w 5 - w 4 * w 6) := hb.x 2
        change IsUnit ((w 5 : F) * w 0 - w 6 * w 4)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 0 : F) * w 2 - w 6 * w 1) := hb.x 0
        change IsUnit ((w 6 : F) * w 1 - w 2 * w 0)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 6 : F) * w 3 - w 5 * w 2) := hb.x 1
        change IsUnit ((w 5 : F) * w 2 - w 3 * w 6)
        convert h.neg using 1 <;> ring
  have ga : Good (R := F) after (fun i => w (![5, 4, 0, 1, 3, 2, 6, 7] i)) := by
    constructor
    · intro x; fin_cases x
      · have h : IsUnit ((w 1 : F) - w 0) := hb.bl 0
        change IsUnit ((w 0 : F) - w 1)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 7 : F) - w 4) := ha.rt 1
        change IsUnit ((w 4 : F) - w 7)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 7) := ha.lt 0
        change IsUnit ((w 7 : F) - w 1)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 0 : F) - w 4) := hb.lt 2
        change IsUnit ((w 0 : F) - w 4)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 5 : F) - w 4) := hb.rt 2
        change IsUnit ((w 4 : F) - w 5)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 3 : F) - w 7) := ha.rt 0
        change IsUnit ((w 7 : F) - w 3)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 7 : F) - w 4) := ha.rt 1
        change IsUnit ((w 4 : F) - w 7)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 3 : F) - w 5) := hb.rt 1
        change IsUnit ((w 5 : F) - w 3)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 2 : F) - w 3) := hb.br 1
        change IsUnit ((w 3 : F) - w 2)
        convert h.neg using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 1 : F) - w 7) := ha.lt 0
        change IsUnit ((w 1 : F) - w 7)
        convert h using 1 <;> ring
      · have h : IsUnit ((w 3 : F) - w 7) := ha.rt 0
        change IsUnit ((w 7 : F) - w 3)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) - w 2) := hb.br 0
        change IsUnit ((w 1 : F) - w 2)
        convert h using 1 <;> ring
    · intro x; fin_cases x
      · have h : IsUnit ((w 0 : F) * w 7 - w 4 * w 1) := ha.x 1
        change IsUnit ((w 4 : F) * w 1 - w 7 * w 0)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 4 : F) * w 3 - w 5 * w 7) := ha.x 2
        change IsUnit ((w 5 : F) * w 7 - w 3 * w 4)
        convert h.neg using 1 <;> ring
      · have h : IsUnit ((w 1 : F) * w 3 - w 7 * w 2) := ha.x 0
        change IsUnit ((w 3 : F) * w 1 - w 2 * w 7)
        convert h using 1 <;> ring
  have t := diagramClass_triangle gb ga (L := T₂) (B₁ := T₁) (B₂ := L) (G := B₁) (T₁ := G) (T₂ := B₂) (X := X) (Y := Y)
    (by funext i; fin_cases i <;> simp [outside, e0, e1, e2, e3, e4, e5, e6, e7]) hG hY
  have b00 := crossingClass_turn (hb) 2
  have b01 := crossingClass_turn (hb.turn) 2
  have b10 := crossingClass_turn (hb) 0
  have b20 := crossingClass_turn (hb) 1
  have a00 := crossingClass_turn (ha) 1
  have a10 := crossingClass_turn (ha) 2
  have a20 := crossingClass_turn (ha) 0
  have a21 := crossingClass_turn (ha.turn) 0
  simp only [diagramClass, Fin.sum_univ_three, crossingClass_q] at t ⊢
  simp only [crossingClass_q] at b00 b01 b10 b20 a00 a10 a20 a21
  simp only [Crossing.turn, before, after, signs] at t b00 b01 b10 b20 a00 a10 a20 a21 ⊢
  simp at t b00 b01 b10 b20 a00 a10 a20 a21 ⊢
  linear_combination (norm := module) t + b00 - b01 - b10 - b20 + a00 + a10 - a20 + a21

end Triangle

/-- **The Bloch class of a link diagram is kept by a quarter turn and by the three Reidemeister moves**: a curl has class zero, two
crossings of opposite signs one above the other have class zero, and three crossings of sign `1` have the same class before
and after the third move. -/
theorem diagramClass_moves :
    (∀ {κ χ : Type} [Fintype χ] (c : χ → Crossing κ) (w : κ → Fˣ), Good (R := F) c w →
      diagramClass (fun x => (c x).turn) (fun r => (w r : F)) = diagramClass c fun r => (w r : F)) ∧
    (∀ (b l : F) (s : ℤˣ), IsUnit b → IsUnit l → IsUnit (2 * b - l) → IsUnit (b - l) →
      diagramClass (fun _ : Unit => (⟨0, 1, 0, 2, s⟩ : Crossing (Fin 3))) ![b, 2 * b - l, l] = 0) ∧
    (∀ w : Fin 5 → Fˣ, Good (R := F) bigon w → (w 0 : F) = w 4 → diagramClass bigon (fun r => (w r : F)) = 0) ∧
    ∀ (w : Fin 8 → Fˣ) (L B₁ B₂ G T₁ T₂ X Y : F), Good (R := F) before w → Good (R := F) after w →
      (fun r => (w r : F)) = outside L B₁ B₂ G T₁ T₂ X Y →
      G * (L - X) ^ 2 = B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X →
      Y * (L - X) ^ 2 = B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X →
      diagramClass before (fun r => (w r : F)) = diagramClass after fun r => (w r : F) :=
  ⟨fun _ _ hg => diagramClass_turn hg, fun _ _ s hb hl hg hd => diagramClass_kink s hb hl hg hd, fun _ hg h => diagramClass_bigon hg h,
    fun _ _ _ _ _ _ _ _ _ hb ha h hG hY => diagramClass_triangle hb ha h hG hY⟩

end

end QOU.Archimedean.DiagramBlochClass
