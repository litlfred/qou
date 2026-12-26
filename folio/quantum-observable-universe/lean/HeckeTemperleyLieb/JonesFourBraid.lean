import HeckeTemperleyLieb.JonesThreeBraid

/-!
# The Jones polynomial of a closed 4-braid at `t` and `1/t`

For a braid `b` on four strands with exponent sum `e`, over every commutative ring and at every unit `√t = s`,

  `t^{−e} V(t) − (−1)^e t^e V(1/t) = (s³ + s + s⁻¹ + s⁻³) (s^e − (−s)^{−e}) − (t² + t + 2 + t⁻¹ + t⁻²) ∇`,

where `V` is the Jones polynomial of the closed braid and `∇` its Conway polynomial at `z = s − s⁻¹` (`jones_four_braid`). For a
knot `e` is odd, and this is the formula of Jones 1985, Theorem 22 (`jones_four_braid_knot`).

Both sides are traces on the Hecke algebra of four strands, so it is enough to compare them at the four unlinks
(`BraidSkein.eq_zero_of_increasing`).

Cited result: s0273-0979-1985-15304-2#theorem:22 (closed-braid form)
-/

namespace QOU.LinkCarrier

variable {R : Type*} [CommRing R] {s : Rˣ}

/-- **Jones 1985, Theorem 22, for every closed 4-braid.** `V` is the Jones polynomial at `√t = s`, and `V'` the one at
`√t = s⁻¹`. -/
theorem jones_four_braid {V V' D : BraidClosure → R} (hV : IsJones s V) (hV' : IsJones s⁻¹ V') (hD : IsConway s D) (b : Braid 3) :
    (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 3 b)) : R) * V (close ⟨3, b⟩)
        - ↑((-s ^ 2) ^ Multiplicative.toAdd (writhe 3 b)) * V' (close ⟨3, b⟩)
      = ((s : R) ^ 3 + s + ↑s⁻¹ + (↑s⁻¹ : R) ^ 3)
          * (↑(s ^ Multiplicative.toAdd (writhe 3 b)) - ↑((-s⁻¹) ^ Multiplicative.toAdd (writhe 3 b)))
        - ((s : R) ^ 4 + (s : R) ^ 2 + 2 + (↑s⁻¹ : R) ^ 2 + (↑s⁻¹ : R) ^ 4) * D (close ⟨3, b⟩) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  rw [← sub_eq_zero]
  refine BraidSkein.eq_zero_of_increasing (s := s) (g := fun b =>
    (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 3 b)) : R) * V (close ⟨3, b⟩)
        - ↑((-s ^ 2) ^ Multiplicative.toAdd (writhe 3 b)) * V' (close ⟨3, b⟩)
      - (((s : R) ^ 3 + s + ↑s⁻¹ + (↑s⁻¹ : R) ^ 3)
          * (↑(s ^ Multiplicative.toAdd (writhe 3 b)) - ↑((-s⁻¹) ^ Multiplicative.toAdd (writhe 3 b)))
        - ((s : R) ^ 4 + (s : R) ^ 2 + 2 + (↑s⁻¹ : R) ^ 2 + (↑s⁻¹ : R) ^ 4) * D (close ⟨3, b⟩))) ?_ ?_ ?_ b
  · intro β γ i
    have h1 := hV.skein 3 β γ i
    have h1' := hV'.skein 3 β γ i
    have h2 := hD.skein 3 β γ i
    have i1 : ((s⁻¹ ^ 2)⁻¹ : Rˣ) = s ^ 2 := by group
    have i2 : ((s ^ 2)⁻¹ : Rˣ) = s⁻¹ ^ 2 := by group
    rw [inv_inv] at h1'
    simp only [writhe_cross, writhe_cross_inv, zpow_add_one, zpow_sub_one, Units.val_mul, i1, i2, inv_neg, inv_inv, Units.val_neg]
    set F := (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 3 (β * γ))) : R)
    set G := (↑((-s ^ 2) ^ Multiplicative.toAdd (writhe 3 (β * γ))) : R)
    linear_combination F * h1 + G * h1' + ((s : R) ^ 4 + (s : R) ^ 2 + 2 + (↑s⁻¹ : R) ^ 2 + (↑s⁻¹ : R) ^ 4) * h2
  · intro i _ y
    simp only [writhe_mul_comm _ y, close_mul_comm _ y]
  · intro k w hw
    beta_reduce
    rw [hw.jones hV, hw.jones hV', hw.conway hD, hw.writhe_eq, inv_inv]
    have := hw.le
    interval_cases k <;> simp only [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_neg, reduceIte, Nat.reduceEqDiff,
      Nat.reduceSub]
    · ring
    · linear_combination ((↑s⁻¹ : R)^2 + 2*(↑s⁻¹ : R)*(s : R) + (s : R)^2) * hi
    · linear_combination (-(↑s⁻¹ : R)^3 - (↑s⁻¹ : R)^2*(s : R) + (↑s⁻¹ : R)*(s : R)^2 + (s : R)^3) * hi
    · linear_combination (-2*(↑s⁻¹ : R)^2*(s : R)^2 - (↑s⁻¹ : R)^2 - 2*(↑s⁻¹ : R)*(s : R) - (s : R)^2 - 2) * hi

/-- The exponent sum of a braid on `m + 1` strands whose closure is a knot has the parity of `m`. -/
theorem neg_one_zpow_writhe_of_knot {m : ℕ} {b : Braid m} (hb : components (close ⟨m, b⟩) = 1) :
    (-1 : ℤˣ) ^ Multiplicative.toAdd (writhe m b) = (-1) ^ m := by
  have h := closureSign_eq_writhe m b
  rw [closureSign_eq, hb, Nat.sub_self, pow_zero] at h
  have h1 : (-1 : ℤˣ) ^ m * (-1) ^ m = 1 := by rw [← mul_pow]; simp
  rw [← mul_left_inj ((-1 : ℤˣ) ^ m), h1]
  exact Units.ext (by simpa using h.symm)

/-- **Jones 1985, Theorem 22, as printed, on closed braids.** For a knot which is the closure of a 4-braid with exponent sum `e`,
`t^{−e} V(t) + t^e V(1/t) = (t^{−3/2} + t^{−1/2} + t^{1/2} + t^{3/2}) (t^{e/2} + t^{−e/2}) − (t⁻² + t⁻¹ + 2 + t + t²) ∇`. -/
theorem jones_four_braid_knot {V V' D : BraidClosure → R} (hV : IsJones s V) (hV' : IsJones s⁻¹ V') (hD : IsConway s D)
    {b : Braid 3} (hb : components (close ⟨3, b⟩) = 1) :
    (↑((s ^ 2) ^ (-Multiplicative.toAdd (writhe 3 b))) : R) * V (close ⟨3, b⟩)
        + ↑((s ^ 2) ^ Multiplicative.toAdd (writhe 3 b)) * V' (close ⟨3, b⟩)
      = ((↑s⁻¹ : R) ^ 3 + ↑s⁻¹ + s + (s : R) ^ 3)
          * (↑(s ^ Multiplicative.toAdd (writhe 3 b)) + ↑(s ^ (-Multiplicative.toAdd (writhe 3 b))))
        - ((↑s⁻¹ : R) ^ 4 + (↑s⁻¹ : R) ^ 2 + 2 + (s : R) ^ 2 + (s : R) ^ 4) * D (close ⟨3, b⟩) := by
  have h := jones_four_braid hV hV' hD b
  have ho : Odd (Multiplicative.toAdd (writhe 3 b)) := by
    by_contra h'
    have h1 := neg_one_zpow_writhe_of_knot hb
    rw [(Int.not_odd_iff_even.1 h').neg_one_zpow] at h1
    exact absurd h1 (by decide)
  have hn : ∀ a : Rˣ, (-a) ^ Multiplicative.toAdd (writhe 3 b) = -a ^ Multiplicative.toAdd (writhe 3 b) := fun a => by
    obtain ⟨k, hk⟩ := ho
    rw [hk, zpow_add_one, zpow_add_one, (even_two_mul k).neg_zpow, mul_neg]
  rw [hn, hn, inv_zpow, Units.val_neg, Units.val_neg, ← zpow_neg, inv_pow, inv_zpow, ← zpow_neg] at h
  linear_combination h

end QOU.LinkCarrier
