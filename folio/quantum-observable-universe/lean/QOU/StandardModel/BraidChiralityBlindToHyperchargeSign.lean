import QOU.StandardModel.HyperchargeSignIsBringOrientation

/-!
# Braid chirality on `UT(Σ₄)` cannot fix the hypercharge sign

Bean `qou-h0zz` (owner pick "Orientation from braid chirality", 2026-11-28).

`prop:hypercharge-sign-is-bring-orientation` identifies the open hypercharge sign with the
orientation of Bring's surface: in the reflection-odd copy of `H¹` the orientation reversal `c`
sends `Y` to `−Y` (`minus_copy_c_flips`). The question here is whether the braid side fixes
that orientation. The corpus puts the strands on the unit tangent bundle `UT(Σ₄)` and fixes
their crossing signs by `q₀ > 1` and the canonical contact orientation `α ∧ dα`
(`QOU/BringsSurface/BringUTContactChirality.lean`, owner ruling 2026-10-12, geodesic `α`).

## The obstruction

An isometry `φ` of the base with orientation sign `ε = det dφ` lifts to `UT(Σ)` with Jacobian
`ε` on the base and `ε` on the fibre angle, so its orientation sign on `UT(Σ)` is `ε · ε = 1`
(`lift_orientation_sign`). The derivative is computed, not assumed: an isometry `A` that scales the
area form by `ε` sends the circle tangent `J v` to `ε · J (A v)` (`fibre_factor`), so the fibre
contributes exactly `ε` (bean `qou-7t4v`). This is `iota_lift_det` (`diag(−1, 1, −1)`, determinant `+1`) for
`z ↦ −z̄`, and it is why `iota_pullback_alpha` finds conjugation preserving `α` itself. So
`c` preserves the orientation of `UT(Σ₄)`, the contact form, every crossing sign and the
canonical residue `−1/6`, while it sends `Y` to `−Y`.

`no_equivariant_hypercharge_from_UT` makes this exact: no rule that reads a hypercharge vector
off the `UT(Σ₄)` orientation can send the two base orientations to `Y` and `−Y`. This is a
structural exclusion for this one ingredient, with the invariant `ε² = 1`. It does not exclude a
source that sees the base orientation directly, for example the complex structure of Bring's
curve itself.

Integer and rational arithmetic only. No empirical value enters.
-/

namespace QOU.StandardModel.BraidChiralityBlind

open QOU.StandardModel.BringTwist QOU.StandardModel.BringOrientation

/-! ## The derivative of the lift

Work in any algebra `E` of linear operators on the tangent plane over a commutative ring `R`
(for example the endomorphisms of `R²`); no basis is used. A base isometry is an operator `A`
with inverse `At`. Its orientation sign `ε` is, by definition, the factor by which it scales the
area form: `At J A = ε J`, where `J` is the quarter turn representing the area form. The lift to
`UT(Σ)` sends a unit tangent `v` to `A v`, so the circle tangent `J v` goes to `A J v`.
`fibre_factor` shows `A J = ε · J A`: the fibre angle is carried to the fibre angle and scaled by
`ε`, and by no other factor (`fibre_factor_unique`). The lift's orientation sign is the base sign
times the fibre factor, `ε · ε`, which is `liftSign ε` (`lift_orientation_sign_of_area`). -/

section LiftDerivative

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- **The fibre factor.** If `A` has right inverse `At` and scales the area form `J` by the sign
`ε`, then `A J = ε · J A`: the lift scales the fibre angle by `ε`. -/
theorem fibre_factor (A At J : E) (ε : ℤˣ) (hA' : A * At = 1)
    (hArea : At * J * A = ((ε : ℤ) : R) • J) :
    A * J = ((ε : ℤ) : R) • (J * A) := by
  have hε : ((ε : ℤ) : R) * ((ε : ℤ) : R) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]
  have h1 : J * A = ((ε : ℤ) : R) • (A * J) := by
    calc J * A = (A * At) * J * A := by rw [hA', one_mul]
      _ = A * (At * J * A) := by simp only [mul_assoc]
      _ = ((ε : ℤ) : R) • (A * J) := by rw [hArea, mul_smul_comm]
  rw [h1, smul_smul, hε, one_smul]

/-- **The fibre factor is unique**, when `J` is invertible and scalars act faithfully. -/
theorem fibre_factor_unique (A At J Jt : E) (ε : ℤˣ) (c : R) (hA' : A * At = 1)
    (hJ : J * Jt = 1) (hfaith : Function.Injective (algebraMap R E))
    (hArea : At * J * A = ((ε : ℤ) : R) • J) (hc : A * J = c • (J * A)) :
    c = ((ε : ℤ) : R) := by
  have h := hc.symm.trans (fibre_factor A At J ε hA' hArea)
  have hinv : (J * A) * (At * Jt) = 1 := by
    calc (J * A) * (At * Jt) = J * (A * At) * Jt := by simp only [mul_assoc]
      _ = 1 := by rw [hA', mul_one, hJ]
  have h2 := congrArg (· * (At * Jt)) h
  simp only [smul_mul_assoc, hinv] at h2
  apply hfaith
  rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
  exact h2

end LiftDerivative

/-- Orientation sign on `UT(Σ)` of the lift of a base isometry with orientation sign `ε`: the
base contributes `ε` and the fibre angle contributes `ε`. That the fibre angle contributes
exactly `ε` is the theorem `fibre_factor` (see `lift_orientation_sign_of_area`). -/
def liftSign (ε : ℤˣ) : ℤˣ := ε * ε

theorem lift_orientation_sign (ε : ℤˣ) : liftSign ε = 1 := by
  rcases Int.units_eq_one_or ε with h | h <;> simp [liftSign, h]

theorem Y_ne_neg_Y : Y ≠ -Y := by
  intro h; have := congrFun h 3; simp [Y] at this; norm_num at this

/-- **No hypercharge from the `UT(Σ₄)` orientation.** A rule `h` reading a charge vector off
the orientation of `UT(Σ₄)` cannot give `Y` for one base orientation and `−Y` for the other,
which is what the orientation reversal `c` does in the reflection-odd copy. -/
theorem no_equivariant_hypercharge_from_UT (h : ℤˣ → (Fin 5 → ℚ)) :
    ¬ (h (liftSign 1) = Y ∧ h (liftSign (-1)) = act (-1) 1 true Y) := by
  rintro ⟨h1, h2⟩
  rw [minus_copy_c_flips, lift_orientation_sign] at h2
  rw [lift_orientation_sign] at h1
  exact Y_ne_neg_Y (h1.symm.trans h2)

/-- **The lift's orientation sign is `liftSign ε`**: the base contributes `ε` (the definition of
the orientation sign) and the fibre contributes the factor of `fibre_factor`. -/
theorem lift_orientation_sign_of_area {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (A At J : E) (ε : ℤˣ) (hA' : A * At = 1) (hArea : At * J * A = ((ε : ℤ) : R) • J) :
    ∃ fibre : R, A * J = fibre • (J * A) ∧
      ((ε : ℤ) : R) * fibre = (((liftSign ε : ℤˣ) : ℤ) : R) :=
  ⟨((ε : ℤ) : R), fibre_factor A At J ε hA' hArea, by
    rw [liftSign, Units.val_mul, Int.cast_mul]⟩

/-- **No hypercharge from the computed lift orientation.** Let `A` preserve and `B` reverse the
area form. Whatever fibre factors a rule `h` is handed (they are forced by `fibre_factor_unique`),
the lift orientations `1 · f_A` and `−1 · f_B` coincide, so `h` cannot give `Y` for `A` and `−Y`
for `B`. No modelling input is used. -/
theorem no_equivariant_hypercharge_from_lift {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (h : R → (Fin 5 → ℚ)) (A At B Bt J Jt : E) (hA' : A * At = 1) (hB' : B * Bt = 1)
    (hJ : J * Jt = 1) (hfaith : Function.Injective (algebraMap R E))
    (hAreaA : At * J * A = J) (hAreaB : Bt * J * B = -J)
    (fA fB : R) (hfA : A * J = fA • (J * A)) (hfB : B * J = fB • (J * B)) :
    ¬ (h fA = Y ∧ h (-fB) = act (-1) 1 true Y) := by
  rintro ⟨h1, h2⟩
  have hA2 : At * J * A = (((1 : ℤˣ) : ℤ) : R) • J := by simpa using hAreaA
  have hB2 : Bt * J * B = (((-1 : ℤˣ) : ℤ) : R) • J := by simpa using hAreaB
  have eA := fibre_factor_unique A At J Jt 1 fA hA' hJ hfaith hA2 hfA
  have eB := fibre_factor_unique B Bt J Jt (-1) fB hB' hJ hfaith hB2 hfB
  simp only [Units.val_one, Int.cast_one, Units.val_neg, Int.cast_neg] at eA eB
  rw [eA] at h1
  rw [eB, neg_neg, minus_copy_c_flips] at h2
  exact Y_ne_neg_Y (h1.symm.trans h2)

end QOU.StandardModel.BraidChiralityBlind
