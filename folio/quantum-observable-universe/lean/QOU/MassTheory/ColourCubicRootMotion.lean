import MathlibContrib.LowDimTopology.ColourCubicMorseBranch
import Mathlib.Algebra.CubicDiscriminant
import Mathlib.Tactic

/-!
# The roots of the colour cubic near a branch point: the algebra

`P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)` is the colour cubic and `Δ` its discriminant.

* `exists_critical`: where `Δ(z) = 0`, two roots of `P(·, z)` meet.
* `blowUp`: the polynomial `F(w, y)` with `P(x₀ + w y, z₀ + w²) = w² F(w, y)` at a double root
  `x₀` of `P(·, z₀)` (`P_blowUp`). At `w = 0` it is `a y² + b`, with `a = ½ ∂_X² P` and
  `b = ∂_z P` both nonzero, so each of its roots `y₀` is simple and not `0` (`blowUp_root`).
* `P_eq_prod`: two different roots determine the third, so the roots are finite in number
  (`finite_roots`).
* `exists_roots`, `disc_ne`: there are three different roots exactly where `Δ(z) ≠ 0`.

Everything is over an integral domain. Where roots have to exist, the hypothesis `HasRoots` asks
that every monic polynomial of positive degree has one.

The analysis that turns this into a motion of the three roots is in
`QOU.Transcendental.MassTheory.RootHalfTurn`.
-/

namespace QOU.Mass.ColourCubicRoots

open QOU.Brings.ColourCubicMorse

variable {K : Type*} [CommRing K] [IsDomain K]

variable (K) in
/-- Every monic polynomial of positive degree has a root. -/
def HasRoots : Prop := ∀ p : Polynomial K, p.Monic → p.degree ≠ 0 → ∃ x, p.IsRoot x

omit [IsDomain K] in
/-- The colour cubic has a root `r`, and the other two are the roots of a quadratic. -/
theorem HasRoots.exists_root [Nontrivial K] (hK : HasRoots K) (z : K) : ∃ r s : K, P r z = 0 ∧
    s ^ 2 + (r + z + 1) * s + (r ^ 2 + (z + 1) * r + z ^ 2 + z + 1) = 0 := by
  obtain ⟨r, hr⟩ : ∃ r : K, P r z = 0 := by
    let p : Cubic K := ⟨1, z + 1, z ^ 2 + z + 1, z ^ 3 + z ^ 2 + z + 1⟩
    obtain ⟨r, hr⟩ := hK p.toPoly (Cubic.monic_of_a_eq_one rfl) (by
      rw [Cubic.degree_of_a_ne_zero (show p.a ≠ 0 from one_ne_zero)]; decide)
    refine ⟨r, ?_⟩
    simp only [Polynomial.IsRoot, Cubic.toPoly, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, p] at hr
    unfold P; linear_combination hr
  let p : Cubic K := ⟨0, 1, r + z + 1, r ^ 2 + (z + 1) * r + z ^ 2 + z + 1⟩
  obtain ⟨s, hs⟩ := hK p.toPoly (Cubic.monic_of_b_eq_one rfl rfl) (by
    rw [Cubic.degree_of_b_ne_zero rfl (show p.b ≠ 0 from one_ne_zero)]; decide)
  refine ⟨r, s, hr, ?_⟩
  simp only [Polynomial.IsRoot, Cubic.toPoly, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, p] at hs
  linear_combination hs

/-- Two different roots `r₀, r₁` of `P(·, z)` determine the third, `-(z+1) - r₀ - r₁`. -/
theorem P_eq_prod {z r₀ r₁ : K} (h₀ : P r₀ z = 0) (h₁ : P r₁ z = 0) (h : r₀ ≠ r₁) (X : K) :
    P X z = (X - r₀) * (X - r₁) * (X - (-(z + 1) - r₀ - r₁)) := by
  have hd : r₀ - r₁ ≠ 0 := sub_ne_zero.mpr h
  have e : (r₀ - r₁) * (P X z - (X - r₀) * (X - r₁) * (X - (-(z + 1) - r₀ - r₁))) = 0 := by
    unfold P at *
    linear_combination (X - r₁) * h₀ - (X - r₀) * h₁
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left hd)

/-- **Where the discriminant vanishes, two roots meet.** -/
theorem exists_critical (hK : HasRoots K) {z : K} (h : Δ z = 0) :
    ∃ x, P x z = 0 ∧ PX x z = 0 := by
  obtain ⟨r, s, hr, hs⟩ := hK.exists_root z
  have hsP : P s z = 0 := by unfold P at *; linear_combination (s - r) * hs + hr
  by_cases hrs : r = s
  · subst hrs
    exact ⟨r, hr, by unfold PX; linear_combination hs⟩
  set t := -(z + 1) - r - s with ht
  have hp := P_eq_prod hr hsP hrs
  have hD : ((r - s) * (r - t) * (s - t)) ^ 2 = 0 := by
    have h' : -(16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z +
      16) = 0 := h
    have hr' : r ^ 3 + (z + 1) * r ^ 2 + (z ^ 2 + z + 1) * r + (z ^ 3 + z ^ 2 + z + 1) = 0 := hr
    rw [ht]
    linear_combination h' + (31*r^4 - 19*r^3*s + 35*r^3*z + 35*r^3 - 15*r^2*s^2 - 29*r^2*s*z -
      29*r^2*s + 28*r^2*z^2 + 33*r^2*z + 28*r^2 + 8*r*s^3 - 2*r*s^2*z - 2*r*s^2 - 13*r*s*z^2 -
      22*r*s*z - 13*r*s + 11*r*z^3 + 19*r*z^2 + 19*r*z + 11*r + 4*s^4 + 8*s^3*z + 8*s^3 +
      s^2*z^2 + 6*s^2*z + s^2 - 3*s*z^3 - 5*s*z^2 - 5*s*z - 3*s + 3*z^4 + 5*z^3 + 8*z^2 + 5*z +
      3) * hs +
      (-27*r^3 - 27*r^2*z - 27*r^2 - 27*r*z^2 - 27*r*z - 27*r + 13*z^3 + 3*z^2 + 3*z + 13) * hr'
  have hD' := pow_eq_zero_iff (two_ne_zero) |>.mp hD
  rcases mul_eq_zero.mp hD' with h1 | h1
  · rcases mul_eq_zero.mp h1 with h2 | h2
    · exact absurd (sub_eq_zero.mp h2) hrs
    · refine ⟨r, hr, ?_⟩
      unfold PX; rw [ht] at h2
      linear_combination hs + (r - s) * h2
  · refine ⟨s, hsP, ?_⟩
    unfold PX; rw [ht] at h1
    linear_combination hs + (s - r) * h1

/-- `P(x₀ + w y, z₀ + w²) / w²` at a double root `x₀` of `P(·, z₀)`. -/
def blowUp (x₀ z₀ w y : K) : K :=
  (3 * x₀ + z₀ + 1) * y ^ 2 + Pz x₀ z₀ + w * (y ^ 3 + (2 * x₀ + 2 * z₀ + 1) * y) +
    w ^ 2 * (y ^ 2 + x₀ + 3 * z₀ + 1) + w ^ 3 * y + w ^ 4

omit [IsDomain K] in
theorem P_blowUp {x₀ z₀ : K} (h₀ : P x₀ z₀ = 0) (h₁ : PX x₀ z₀ = 0) (w y : K) :
    P (x₀ + w * y) (z₀ + w ^ 2) = w ^ 2 * blowUp x₀ z₀ w y := by
  unfold P PX at *; unfold blowUp Pz
  linear_combination h₀ + w * y * h₁

/-- **The roots at `w = 0` are simple** and not zero. -/
theorem blowUp_root [CharZero K] {x₀ z₀ y : K} (h₀ : P x₀ z₀ = 0) (h₁ : PX x₀ z₀ = 0)
    (hy : (3 * x₀ + z₀ + 1) * y ^ 2 = -Pz x₀ z₀) :
    y ≠ 0 ∧ blowUp x₀ z₀ 0 y = 0 ∧ 2 * (3 * x₀ + z₀ + 1) * y ≠ 0 := by
  obtain ⟨ha, hb⟩ := morse_branch_point x₀ z₀ h₀ h₁
  have ha' : 3 * x₀ + z₀ + 1 ≠ 0 := fun h => ha (by unfold PXX; linear_combination 2 * h)
  have hy0 : y ≠ 0 := by
    rintro rfl
    exact hb (by linear_combination hy)
  refine ⟨hy0, ?_, mul_ne_zero (mul_ne_zero two_ne_zero ha') hy0⟩
  unfold blowUp; linear_combination hy

/-- The colour cubic has finitely many roots. -/
theorem finite_roots (z : K) : {x : K | P x z = 0}.Finite := by
  by_cases hs : {x : K | P x z = 0}.Subsingleton
  · exact hs.finite
  · obtain ⟨r, hr, s, hs, hne⟩ := Set.not_subsingleton_iff.mp hs
    refine (Set.toFinite {r, s, -(z + 1) - r - s}).subset fun x hx => ?_
    have := (P_eq_prod hr hs hne x).symm.trans hx
    rcases mul_eq_zero.mp this with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact Or.inl (sub_eq_zero.mp h)
      · exact Or.inr (Or.inl (sub_eq_zero.mp h))
    · exact Or.inr (Or.inr (sub_eq_zero.mp h))

/-- Three different roots are all the roots. -/
theorem eq_prod_of_roots {x : Fin 3 → K} (hx : Function.Injective x) {z : K}
    (h : ∀ i, P (x i) z = 0) (X : K) : P X z = (X - x 0) * (X - x 1) * (X - x 2) := by
  have h01 : x 0 ≠ x 1 := fun e => absurd (hx e) (by decide)
  have h20 : x 2 ≠ x 0 := fun e => absurd (hx e) (by decide)
  have h21 : x 2 ≠ x 1 := fun e => absurd (hx e) (by decide)
  have hp := P_eq_prod (h 0) (h 1) h01
  have h2 : x 2 = -(z + 1) - x 0 - x 1 := by
    have := (hp (x 2)).symm.trans (h 2)
    rcases mul_eq_zero.mp this with h' | h'
    · rcases mul_eq_zero.mp h' with h' | h'
      · exact absurd (sub_eq_zero.mp h') h20
      · exact absurd (sub_eq_zero.mp h') h21
    · exact sub_eq_zero.mp h'
  rw [hp, h2]

/-- Three different roots force a nonzero discriminant. -/
theorem disc_ne [CharZero K] {x : Fin 3 → K} (hx : Function.Injective x) {z : K}
    (h : ∀ X, P X z = (X - x 0) * (X - x 1) * (X - x 2)) : Δ z ≠ 0 := by
  have h01 : x 0 - x 1 ≠ 0 := sub_ne_zero.mpr fun e => absurd (hx e) (by decide)
  have h02 : x 0 - x 2 ≠ 0 := sub_ne_zero.mpr fun e => absurd (hx e) (by decide)
  have h12 : x 1 - x 2 ≠ 0 := sub_ne_zero.mpr fun e => absurd (hx e) (by decide)
  have e0 := h 0
  have e1 := h 1
  have e2 := h (-1)
  generalize x 0 = a at *
  generalize x 1 = b at *
  generalize x 2 = c at *
  unfold P at e0 e1 e2
  have two : (2 : K) ≠ 0 := two_ne_zero
  have s1 : a + b + c = -(z + 1) := mul_left_cancel₀ two (by linear_combination e1 + e2 - 2 * e0)
  have s3 : a * b * c = -(z ^ 3 + z ^ 2 + z + 1) := by linear_combination e0
  have s2 : a * b + a * c + b * c = z ^ 2 + z + 1 :=
    mul_left_cancel₀ two (by linear_combination e2 - e1)
  have key : ((a - b) * (a - c) * (b - c)) ^ 2 = Δ z := by
    have : ((a - b) * (a - c) * (b - c)) ^ 2 =
        (a + b + c) ^ 2 * (a * b + a * c + b * c) ^ 2 - 4 * (a * b + a * c + b * c) ^ 3
          - 4 * (a + b + c) ^ 3 * (a * b * c)
          + 18 * (a + b + c) * (a * b + a * c + b * c) * (a * b * c) - 27 * (a * b * c) ^ 2 := by
      ring
    rw [this, s1, s2, s3]; unfold Δ; ring
  rw [← key]
  exact pow_ne_zero _ (mul_ne_zero (mul_ne_zero h01 h02) h12)

/-- **Off the discriminant there are three different roots.** -/
theorem exists_roots (hK : HasRoots K) {z : K} (hz : Δ z ≠ 0) : ∃ x : Fin 3 → K,
    Function.Injective x ∧ ∀ X, P X z = (X - x 0) * (X - x 1) * (X - x 2) := by
  obtain ⟨r, s, hr, hs⟩ := hK.exists_root z
  have hP : ∀ X, P X z = (X - r) * (X - s) * (X - (-(z + 1) - r - s)) := fun X => by
    unfold P at *
    linear_combination hr + (X - r) * hs
  have hPX : ∀ X, PX X z = (X - s) * (X - (-(z + 1) - r - s)) + (X - r) * (X - (-(z + 1) - r - s))
      + (X - r) * (X - s) := fun X => by
    unfold PX
    linear_combination hs
  have hd : ∀ X, P X z = 0 → PX X z ≠ 0 := fun X h h' => hz (disc_of_critical _ _ h h')
  have h01 : r ≠ s := fun e => hd r (by rw [hP]; ring) (by rw [hPX, ← e]; ring)
  have h02 : r ≠ -(z + 1) - r - s := fun e => hd r (by rw [hP]; ring) (by rw [hPX, ← e]; ring)
  have h12 : s ≠ -(z + 1) - r - s := fun e => hd s (by rw [hP]; ring) (by rw [hPX, ← e]; ring)
  refine ⟨![r, s, -(z + 1) - r - s], fun i j h => ?_, hP⟩
  fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; revert h; simp_all [eq_comm])

end QOU.Mass.ColourCubicRoots
