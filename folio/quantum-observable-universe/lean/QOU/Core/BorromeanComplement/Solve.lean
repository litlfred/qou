import QOU.Core.BorromeanComplement.Cube

/-!
# Solving for the point of the cube

Five numbers `u, v, w 0, w 1, w 2 ≥ 0` with sum one and `u v = w 0 * w 1 * w 2` are the numbers `low p, high p, arc p i` of a point of
the cube, if the `1 - w i` have inverses: `p i = (w i + v) / (1 - w (i + 2))` (`exists_of_arc`). The mirror image `p i ↦ p (-i)`
exchanges the arcs and the sides, so the same holds with the numbers `side p i` (`exists_of_side`).
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The point with given numbers `low`, `high` and `arc`.** -/
theorem exists_of_arc {u v : R} {w c : Fin 3 → R} (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : ∀ i, 0 ≤ w i) (hc : ∀ i, 0 ≤ c i)
    (hcw : ∀ i, c i * (1 - w i) = 1) (hs : u + v + (w 0 + w 1 + w 2) = 1) (hm : u * v = w 0 * w 1 * w 2) :
    ∃ p : Fin 3 → R, InCube p ∧ low p = u ∧ high p = v ∧ (∀ i, arc p i = w i) ∧ ∀ i, p i = (w i + v) * c (i + 2) := by
  let p : Fin 3 → R := fun i => (w i + v) * c (i + 2)
  have hq : ∀ i, 1 - p i = (w (i + 1) + u) * c (i + 2) := by
    intro i
    have h1 := hcw (i + 2)
    have h2 : w i + w (i + 1) + w (i + 2) = w 0 + w 1 + w 2 := by
      fin_cases i
      · rfl
      · show w 1 + w 2 + w 0 = _; ring
      · show w 2 + w 0 + w 1 = _; ring
    show 1 - (w i + v) * c (i + 2) = _
    linear_combination (-1 : R) * h1 - c (i + 2) * h2 - c (i + 2) * hs
  have h0 := hcw 0
  have h1 := hcw 1
  have h2 := hcw 2
  refine ⟨p, fun i => ⟨mul_nonneg (add_nonneg (hw i) hv) (hc _), ?_⟩, ?_, ?_, fun i => ?_, fun _ => rfl⟩
  · have : 0 ≤ 1 - p i := by rw [hq]; exact mul_nonneg (add_nonneg (hw _) hu) (hc _)
    linarith
  · have e : low p = (w 0 + u) * (w 1 + u) * (w 2 + u) * (c 0 * c 1 * c 2) := by
      rw [low, hq, hq, hq]
      show (w 1 + u) * c 2 * ((w 2 + u) * c 0) * ((w 0 + u) * c 1) = _
      ring
    have e2 : (w 0 + u) * (w 1 + u) * (w 2 + u) = u * ((1 - w 0) * (1 - w 1) * (1 - w 2)) := by
      linear_combination (u ^ 2 + u) * hs - (1 + u) * hm
    rw [e, e2]
    linear_combination u * (c 1 * (1 - w 1)) * (c 2 * (1 - w 2)) * h0 + u * (c 2 * (1 - w 2)) * h1 + u * h2
  · have e : high p = (w 0 + v) * (w 1 + v) * (w 2 + v) * (c 0 * c 1 * c 2) := by
      show (w 0 + v) * c 2 * ((w 1 + v) * c 0) * ((w 2 + v) * c 1) = _
      ring
    have e2 : (w 0 + v) * (w 1 + v) * (w 2 + v) = v * ((1 - w 0) * (1 - w 1) * (1 - w 2)) := by
      linear_combination (v ^ 2 + v) * hs - (1 + v) * hm
    rw [e, e2]
    linear_combination v * (c 1 * (1 - w 1)) * (c 2 * (1 - w 2)) * h0 + v * (c 2 * (1 - w 2)) * h1 + v * h2
  · have e : (w i + v) * (w i + u) = w i * ((1 - w (i + 1)) * (1 - w (i + 2))) := by
      fin_cases i
      · show (w 0 + v) * (w 0 + u) = w 0 * ((1 - w 1) * (1 - w 2))
        linear_combination w 0 * hs + hm
      · show (w 1 + v) * (w 1 + u) = w 1 * ((1 - w 2) * (1 - w 0))
        linear_combination w 1 * hs + hm
      · show (w 2 + v) * (w 2 + u) = w 2 * ((1 - w 0) * (1 - w 1))
        linear_combination w 2 * hs + hm
    have a : i + 2 + 1 = i := by fin_cases i <;> rfl
    have b : i + 2 + 2 = i + 1 := by fin_cases i <;> rfl
    have h3 := hcw (i + 1)
    have h4 := hcw (i + 2)
    rw [arc, hq, a, b]
    show (w i + v) * c (i + 2) * ((w i + u) * c (i + 1)) = w i
    linear_combination c (i + 1) * c (i + 2) * e + w i * (c (i + 2) * (1 - w (i + 2))) * h3 + w i * h4

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The mirror image exchanges the sides and the arcs. -/
theorem mirror_numbers (p : Fin 3 → R) :
    low (fun i => p (-i)) = low p ∧ high (fun i => p (-i)) = high p ∧ ∀ i, side (fun i => p (-i)) i = arc p (1 - i) := by
  refine ⟨?_, ?_, fun i => ?_⟩
  · show (1 - p 0) * (1 - p 2) * (1 - p 1) = _
    rw [low]; ring
  · show p 0 * p 2 * p 1 = _
    rw [high]; ring
  · fin_cases i <;> rfl

/-- **The point with given numbers `low`, `high` and `side`.** -/
theorem exists_of_side {u v : R} {w c : Fin 3 → R} (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : ∀ i, 0 ≤ w i) (hc : ∀ i, 0 ≤ c i)
    (hcw : ∀ i, c i * (1 - w i) = 1) (hs : u + v + (w 0 + w 1 + w 2) = 1) (hm : u * v = w 0 * w 1 * w 2) :
    ∃ p : Fin 3 → R, InCube p ∧ low p = u ∧ high p = v ∧ (∀ i, side p i = w i) ∧
      ∀ i, p i = (w (i + 1) + v) * c (i + 2) := by
  obtain ⟨p, h1, h2, h3, h4, h5⟩ := exists_of_arc (w := fun i => w (1 - i)) (c := fun i => c (1 - i)) hu hv
    (fun _ => hw _) (fun _ => hc _) (fun _ => hcw _)
    (by show u + v + (w 1 + w 0 + w 2) = 1; linear_combination hs)
    (by show u * v = w 1 * w 0 * w 2; linear_combination hm)
  obtain ⟨m1, m2, m3⟩ := mirror_numbers p
  refine ⟨fun i => p (-i), fun i => h1 _, m1.trans h2, m2.trans h3, fun i => ?_, fun i => ?_⟩
  · rw [m3, h4]
    fin_cases i <;> rfl
  · show p (-i) = _
    rw [h5]
    fin_cases i <;> rfl

/-- **A point of the cube from a point of the bipyramid** and a root `μ` of `3 μ (3 μ + |δ|) = ∏ (c i - 2 μ)`: the difference of `low` and `high` is
`δ`, and the coordinates on the axes are `c`. The minimum of `low` and `high` is `3 μ`. -/
theorem exists_of_root {δ μ : R} {c e : Fin 3 → R} (hμ : 0 ≤ μ) (hw : ∀ i, 0 ≤ c i - 2 * μ) (he : ∀ i, 0 ≤ e i)
    (hcw : ∀ i, e i * (1 - (c i - 2 * μ)) = 1) (hs : |δ| + (c 0 + c 1 + c 2) = 1)
    (hm : 3 * μ * (3 * μ + |δ|) = (c 0 - 2 * μ) * (c 1 - 2 * μ) * (c 2 - 2 * μ)) :
    ∃ p : Fin 3 → R, InCube p ∧ (∀ i, arc p i ≠ 1) ∧ low p - high p = δ ∧ ∀ i, 3 * arc p i + 2 * mid p = 3 * c i := by
  have hab : 0 ≤ 3 * μ + max δ 0 ∧ 0 ≤ 3 * μ + max (-δ) 0 ∧ (3 * μ + max δ 0) + (3 * μ + max (-δ) 0) = 2 * (3 * μ) + |δ| ∧
      (3 * μ + max δ 0) * (3 * μ + max (-δ) 0) = 3 * μ * (3 * μ + |δ|) ∧ (3 * μ + max δ 0) - (3 * μ + max (-δ) 0) = δ ∧
      min (3 * μ + max δ 0) (3 * μ + max (-δ) 0) = 3 * μ := by
    rcases le_total δ 0 with h | h
    · rw [max_eq_right h, max_eq_left (neg_nonneg.2 h), abs_of_nonpos h, min_eq_left (by linarith)]
      refine ⟨by linarith, by linarith, by ring, by ring, by ring, by ring⟩
    · rw [max_eq_left h, max_eq_right (neg_nonpos.2 h), abs_of_nonneg h, min_eq_right (by linarith)]
      refine ⟨by linarith, by linarith, by ring, by ring, by ring, by ring⟩
  obtain ⟨hu, hv, hsum, hprod, hdiff, hmin⟩ := hab
  obtain ⟨p, hp, hl, hh, ha, -⟩ := exists_of_arc (w := fun i => c i - 2 * μ) hu hv hw he hcw (by rw [hsum]; linear_combination hs)
    (by rw [hprod, hm])
  refine ⟨p, hp, fun i h => ?_, by rw [hl, hh, hdiff], fun i => ?_⟩
  · have := hcw i
    rw [ha] at h
    rw [h, sub_self, mul_zero] at this
    exact zero_ne_one this
  · rw [ha, mid, hl, hh, hmin]; ring

end QOU.Core.BorromeanComplement
