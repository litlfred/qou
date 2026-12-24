import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeCore
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli

/-!
# The six edge lengths at a critical point

`a i` stands for `π (x - T i)` and `b j` for `π (Q j - x)`, with `b 3 = π (2 - x)`, where `T` and
`Q` are the sums over the triples and the quadruples. These eight angles determine the six dihedral
angles, and at a critical point also the six edge lengths, as logarithms of sines.

Archimedean step: T3 edge_table
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

/-- Eight angles with sum `2π`, in two groups of four. -/
def Split (a b : Fin 4 → ℝ) : Prop :=
  (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧ (∀ i j, a i + b j < π) ∧ ∑ i, a i + ∑ j, b j = 2 * π

/-- The condition for a critical point of the phase function. -/
def Crit (a b : Fin 4 → ℝ) : Prop := ∏ i, sin (a i) = ∏ j, sin (b j)

/-- Twice the colour of an edge, times `π`. -/
def dbl (a b : Fin 4 → ℝ) : Fin 6 → ℝ :=
  ![a 2 + a 3 + (b 0 + b 1),
    a 1 + a 3 + (b 0 + b 2),
    a 1 + a 2 + (b 1 + b 2),
    a 0 + a 1 + (b 0 + b 1),
    a 0 + a 2 + (b 0 + b 2),
    a 0 + a 3 + (b 1 + b 2)]

theorem Split.sin_a {a b : Fin 4 → ℝ} (h : Split a b) (i : Fin 4) : 0 < sin (a i) :=
  sin_pos_of_pos_of_lt_pi (h.1 i) (by linarith [h.2.1 0, h.2.2.1 i 0])

theorem Split.sin_b {a b : Fin 4 → ℝ} (h : Split a b) (j : Fin 4) : 0 < sin (b j) :=
  sin_pos_of_pos_of_lt_pi (h.2.1 j) (by linarith [h.1 0, h.2.2.1 0 j])

theorem Split.sin_ab {a b : Fin 4 → ℝ} (h : Split a b) (i j : Fin 4) : 0 < sin (a i + b j) :=
  sin_pos_of_pos_of_lt_pi (add_pos (h.1 i) (h.2.1 j)) (h.2.2.1 i j)

/-- The square of `cosh` of an edge length. -/
theorem coshL_sq_mul {x : Fin 6 → ℝ} (h : Signs x) (i j : Fin 4) :
    coshL x i j ^ 2 * (gcof x i i * gcof x j j) = gcof x i j ^ 2 := by
  have h1 := h.diag i
  have h2 := h.diag j
  have hD := h.det
  have e1 : vnorm x i ^ 2 = gcof x i i * gdet x := sq_sqrt (mul_pos_of_neg_of_neg h1 hD).le
  have e2 : vnorm x j ^ 2 = gcof x j j * gdet x := sq_sqrt (mul_pos_of_neg_of_neg h2 hD).le
  rw [coshL, div_pow, mul_pow (vnorm x i), e1, e2]
  have := h1.ne; have := h2.ne; have := hD.ne
  field_simp

/-- `log sin`. -/
noncomputable def ls (t : ℝ) : ℝ := log (sin t)

/-- `edge_core` with the logarithms expanded. -/
theorem edge_core' {a b : Fin 4 → ℝ} (h : Split a b) (hcrit : Crit a b) {X : Fin 6 → ℝ}
    (hX : Signs X) (i i' k l m m' : Fin 4) (n : Fin 4) (hii : i ≠ i') {v : ℝ}
    (ha : ∑ i, a i = a k + a l + (a i + a i')) (hb : ∑ j, b j = b m + b m' + (b n + b 3))
    (hap : ∏ i, sin (a i) = sin (a k) * sin (a l) * (sin (a i) * sin (a i')))
    (hbp : ∏ j, sin (b j) = sin (b m) * sin (b m') * (sin (b n) * sin (b 3)))
    (hP : a k + a l + (b m + b m') = π + 2 * π * v) (hv : |v| < 1 / 2)
    (hG₁ : gcof X i i =
      1 - (-cos (a k + a l + (b m + b m'))) ^ 2 - (-cos (a i' + a l + (b n + b m'))) ^ 2 -
      (-cos (a i' + a k + (b n + b m))) ^ 2 -
        2 * -cos (a k + a l + (b m + b m')) * -cos (a i' + a l + (b n + b m')) *
          -cos (a i' + a k + (b n + b m)))
    (hG₂ : gcof X i' i' =
      1 - (-cos (a k + a l + (b m + b m'))) ^ 2 - (-cos (a i + a k + (b n + b m'))) ^ 2 -
      (-cos (a i + a l + (b n + b m))) ^ 2 -
        2 * -cos (a k + a l + (b m + b m')) * -cos (a i + a k + (b n + b m')) *
          -cos (a i + a l + (b n + b m)))
    (hC : gcof X i i' = (-cos (a i + a k + (b n + b m')) +
          -cos (a k + a l + (b m + b m')) * -cos (a i + a l + (b n + b m))) *
        (-cos (a i' + a k + (b n + b m)) +
          -cos (a k + a l + (b m + b m')) * -cos (a i' + a l + (b n + b m'))) +
      (1 - (-cos (a k + a l + (b m + b m'))) ^ 2) *
        (-cos (a i + a l + (b n + b m)) * -cos (a i' + a l + (b n + b m')) +
          -cos (a i + a i' + (b m + b m')))) :
    2 * |v| * log (expNeg X i i') =
      v * (ls (a k + b m) + ls (a l + b m') + ls (a k + b m') + ls (a l + b m) +
        2 * (ls (a i) + ls (a i')) -
        (ls (a i + b n) + ls (a i' + b 3) + ls (a i + b 3) + ls (a i' + b n)) -
        2 * (ls (b m) + ls (b m'))) := by
  obtain ⟨hs, hs1, hsc⟩ := expNeg_eq hX hii
  have hsum : a k + a l + (b m + b m') + (a i + a i' + (b n + b 3)) = 2 * π := by
    linarith [h.2.2.2]
  have hcr : sin (a k) * sin (a l) * (sin (a i) * sin (a i')) =
      sin (b m) * sin (b m') * (sin (b n) * sin (b 3)) := by rw [← hap, ← hbp]; exact hcrit
  have key := edge_core hsum (h.sin_a k) (h.sin_a l) (h.sin_b m) (h.sin_b m') (h.sin_a i)
    (h.sin_a i') (h.sin_b n) (h.sin_b 3) (h.sin_ab k m) (h.sin_ab l m') (h.sin_ab k m')
    (h.sin_ab l m) (h.sin_ab i n) (h.sin_ab i' 3) (h.sin_ab i 3) (h.sin_ab i' n) hcr hs hs1 hsc
    hP hv (coshL_sq_mul hX i i') hG₁ hG₂ hC
  rw [← key, log_mul (mul_pos (h.sin_ab k m) (h.sin_ab l m')).ne'
      (mul_pos (h.sin_ab k m') (h.sin_ab l m)).ne', log_mul (h.sin_ab k m).ne' (h.sin_ab l m').ne',
    log_mul (h.sin_ab k m').ne' (h.sin_ab l m).ne', log_mul (h.sin_a i).ne' (h.sin_a i').ne',
    log_mul (mul_pos (h.sin_ab i n) (h.sin_ab i' 3)).ne'
      (mul_pos (h.sin_ab i 3) (h.sin_ab i' n)).ne', log_mul (h.sin_ab i n).ne' (h.sin_ab i' 3).ne',
    log_mul (h.sin_ab i 3).ne' (h.sin_ab i' n).ne', log_mul (h.sin_b m).ne' (h.sin_b m').ne']
  simp only [ls]; ring

/-- **The six edge lengths at a critical point.** -/
theorem edge_table {a b : Fin 4 → ℝ} (h : Split a b) (hcrit : Crit a b) {v : Fin 6 → ℝ}
    (hv : ∀ e, |v e| < 1 / 2) (hd : ∀ e, dbl a b e = π + 2 * π * v e) {X : Fin 6 → ℝ}
    (hX : Signs X) (hXd : ∀ e, X e = -cos (dbl a b e)) :
    (2 * |v 0| * log (expNeg X 0 1) =
      v 0 * (ls (a 2 + b 1) + ls (a 3 + b 0) + ls (a 2 + b 0) + ls (a 3 + b 1) +
        2 * (ls (a 0) + ls (a 1)) -
        (ls (a 0 + b 2) + ls (a 1 + b 3) + ls (a 0 + b 3) + ls (a 1 + b 2)) -
        2 * (ls (b 1) + ls (b 0)))) ∧
    (2 * |v 1| * log (expNeg X 0 2) =
      v 1 * (ls (a 1 + b 2) + ls (a 3 + b 0) + ls (a 1 + b 0) + ls (a 3 + b 2) +
        2 * (ls (a 0) + ls (a 2)) -
        (ls (a 0 + b 1) + ls (a 2 + b 3) + ls (a 0 + b 3) + ls (a 2 + b 1)) -
        2 * (ls (b 2) + ls (b 0)))) ∧
    (2 * |v 2| * log (expNeg X 0 3) =
      v 2 * (ls (a 1 + b 2) + ls (a 2 + b 1) + ls (a 1 + b 1) + ls (a 2 + b 2) +
        2 * (ls (a 0) + ls (a 3)) -
        (ls (a 0 + b 0) + ls (a 3 + b 3) + ls (a 0 + b 3) + ls (a 3 + b 0)) -
        2 * (ls (b 2) + ls (b 1)))) ∧
    (2 * |v 5| * log (expNeg X 1 2) =
      v 5 * (ls (a 0 + b 2) + ls (a 3 + b 1) + ls (a 0 + b 1) + ls (a 3 + b 2) +
        2 * (ls (a 1) + ls (a 2)) -
        (ls (a 1 + b 0) + ls (a 2 + b 3) + ls (a 1 + b 3) + ls (a 2 + b 0)) -
        2 * (ls (b 2) + ls (b 1)))) ∧
    (2 * |v 4| * log (expNeg X 1 3) =
      v 4 * (ls (a 0 + b 2) + ls (a 2 + b 0) + ls (a 0 + b 0) + ls (a 2 + b 2) +
        2 * (ls (a 1) + ls (a 3)) -
        (ls (a 1 + b 1) + ls (a 3 + b 3) + ls (a 1 + b 3) + ls (a 3 + b 1)) -
        2 * (ls (b 2) + ls (b 0)))) ∧
    (2 * |v 3| * log (expNeg X 2 3) =
      v 3 * (ls (a 0 + b 1) + ls (a 1 + b 0) + ls (a 0 + b 0) + ls (a 1 + b 1) +
        2 * (ls (a 2) + ls (a 3)) -
        (ls (a 2 + b 2) + ls (a 3 + b 3) + ls (a 2 + b 3) + ls (a 3 + b 2)) -
        2 * (ls (b 1) + ls (b 0)))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have k0 : -cos (a 2 + a 3 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 1 + a 3 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k2 : -cos (a 1 + a 2 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k4 : -cos (a 0 + a 2 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k5 : -cos (a 0 + a 3 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k3 : -cos (a 0 + a 1 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    refine edge_core' h hcrit hX 0 1 2 3 1 0 2 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 0) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 0, show dbl a b 0 = a 2 + a 3 + (b 0 + b 1) from rfl]; ring
    · rw [k0, k1, k2,
      show gcof X 0 0 = 1 - X 2 ^ 2 - X 1 ^ 2 - X 0 ^ 2 - 2 * X 2 * X 1 * X 0 from rfl]; ring
    · rw [k0, k4, k5,
      show gcof X 1 1 = 1 - X 4 ^ 2 - X 5 ^ 2 - X 0 ^ 2 - 2 * X 4 * X 5 * X 0 from rfl]; ring
    · rw [k0, k4, k5, k1, k2, k3,
      show gcof X 0 1 = (X 4 + X 0 * X 5) * (X 2 + X 0 * X 1) + (1 - X 0 ^ 2) * (X 5 * X 1 + X 3)
        from rfl]
  · have k1 : -cos (a 1 + a 3 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k0 : -cos (a 2 + a 3 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k2 : -cos (a 2 + a 1 + (b 1 + b 2)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 2 + a 1 + (b 1 + b 2) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k3 : -cos (a 0 + a 1 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k5 : -cos (a 0 + a 3 + (b 1 + b 2)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 1 + b 2) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k4 : -cos (a 0 + a 2 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 0 2 1 3 2 0 1 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 1) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 1, show dbl a b 1 = a 1 + a 3 + (b 0 + b 2) from rfl]; ring
    · rw [k1, k0, k2,
      show gcof X 0 0 = 1 - X 2 ^ 2 - X 1 ^ 2 - X 0 ^ 2 - 2 * X 2 * X 1 * X 0 from rfl]; ring
    · rw [k1, k3, k5,
      show gcof X 2 2 = 1 - X 3 ^ 2 - X 5 ^ 2 - X 1 ^ 2 - 2 * X 3 * X 5 * X 1 from rfl]; ring
    · rw [k1, k3, k5, k0, k2, k4,
      show gcof X 0 2 = (X 3 + X 1 * X 5) * (X 2 + X 1 * X 0) + (1 - X 1 ^ 2) * (X 5 * X 0 + X 4)
        from rfl]
  · have k2 : -cos (a 1 + a 2 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k0 : -cos (a 3 + a 2 + (b 0 + b 1)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 3 + a 2 + (b 0 + b 1) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 3 + a 1 + (b 0 + b 2)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 3 + a 1 + (b 0 + b 2) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k3 : -cos (a 0 + a 1 + (b 0 + b 1)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 0 + b 1) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k4 : -cos (a 0 + a 2 + (b 0 + b 2)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 0 + b 2) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k5 : -cos (a 0 + a 3 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 0 3 1 2 2 1 0 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 2) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 2, show dbl a b 2 = a 1 + a 2 + (b 1 + b 2) from rfl]; ring
    · rw [k2, k0, k1,
      show gcof X 0 0 = 1 - X 2 ^ 2 - X 1 ^ 2 - X 0 ^ 2 - 2 * X 2 * X 1 * X 0 from rfl]; ring
    · rw [k2, k3, k4,
      show gcof X 3 3 = 1 - X 3 ^ 2 - X 4 ^ 2 - X 2 ^ 2 - 2 * X 3 * X 4 * X 2 from rfl]; ring
    · rw [k2, k3, k4, k0, k1, k5,
      show gcof X 0 3 = (X 3 + X 2 * X 4) * (X 1 + X 2 * X 0) + (1 - X 2 ^ 2) * (X 4 * X 0 + X 5)
        from rfl]
  · have k5 : -cos (a 0 + a 3 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k0 : -cos (a 2 + a 3 + (b 0 + b 1)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 0 + b 1) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k4 : -cos (a 2 + a 0 + (b 0 + b 2)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 2 + a 0 + (b 0 + b 2) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k3 : -cos (a 1 + a 0 + (b 0 + b 1)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 1 + a 0 + (b 0 + b 1) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 1 + a 3 + (b 0 + b 2)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 0 + b 2) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k2 : -cos (a 1 + a 2 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 1 2 0 3 2 1 0 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 5) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 5, show dbl a b 5 = a 0 + a 3 + (b 1 + b 2) from rfl]; ring
    · rw [k5, k0, k4,
      show gcof X 1 1 = 1 - X 4 ^ 2 - X 5 ^ 2 - X 0 ^ 2 - 2 * X 4 * X 5 * X 0 from rfl]; ring
    · rw [k5, k3, k1,
      show gcof X 2 2 = 1 - X 3 ^ 2 - X 5 ^ 2 - X 1 ^ 2 - 2 * X 3 * X 5 * X 1 from rfl]; ring
    · rw [k5, k3, k1, k0, k4, k2,
      show gcof X 1 2 = (X 3 + X 5 * X 1) * (X 4 + X 5 * X 0) + (1 - X 5 ^ 2) * (X 1 * X 0 + X 2)
        from rfl]
  · have k4 : -cos (a 0 + a 2 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k0 : -cos (a 3 + a 2 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 3 + a 2 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k5 : -cos (a 3 + a 0 + (b 1 + b 2)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 3 + a 0 + (b 1 + b 2) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k3 : -cos (a 1 + a 0 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 1 + a 0 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k2 : -cos (a 1 + a 2 + (b 1 + b 2)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 1 + b 2) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k1 : -cos (a 1 + a 3 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 1 3 0 2 2 0 1 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 4) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 4, show dbl a b 4 = a 0 + a 2 + (b 0 + b 2) from rfl]; ring
    · rw [k4, k0, k5,
      show gcof X 1 1 = 1 - X 4 ^ 2 - X 5 ^ 2 - X 0 ^ 2 - 2 * X 4 * X 5 * X 0 from rfl]; ring
    · rw [k4, k3, k2,
      show gcof X 3 3 = 1 - X 3 ^ 2 - X 4 ^ 2 - X 2 ^ 2 - 2 * X 3 * X 4 * X 2 from rfl]; ring
    · rw [k4, k3, k2, k0, k5, k1,
      show gcof X 1 3 = (X 3 + X 4 * X 2) * (X 5 + X 4 * X 0) + (1 - X 4 ^ 2) * (X 2 * X 0 + X 1)
        from rfl]
  · have k3 : -cos (a 0 + a 1 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 3 + a 1 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 3 + a 1 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k5 : -cos (a 3 + a 0 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 3 + a 0 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k4 : -cos (a 2 + a 0 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 2 + a 0 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k2 : -cos (a 2 + a 1 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 2 + a 1 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k0 : -cos (a 2 + a 3 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    refine edge_core' h hcrit hX 2 3 0 1 1 0 2 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 3) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 3, show dbl a b 3 = a 0 + a 1 + (b 0 + b 1) from rfl]; ring
    · rw [k3, k1, k5,
      show gcof X 2 2 = 1 - X 3 ^ 2 - X 5 ^ 2 - X 1 ^ 2 - 2 * X 3 * X 5 * X 1 from rfl]; ring
    · rw [k3, k4, k2,
      show gcof X 3 3 = 1 - X 3 ^ 2 - X 4 ^ 2 - X 2 ^ 2 - 2 * X 3 * X 4 * X 2 from rfl]
    · rw [k3, k4, k2, k1, k5, k0,
      show gcof X 2 3 = (X 4 + X 3 * X 2) * (X 5 + X 3 * X 1) + (1 - X 3 ^ 2) * (X 2 * X 1 + X 0)
        from rfl]

end QOU.HyperbolicVolume.TruncatedTetrahedron
