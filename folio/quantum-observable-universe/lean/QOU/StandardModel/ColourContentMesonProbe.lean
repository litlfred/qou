/-
# Colour-content probe: the meson's colour factor is above 1, but only at second order

Probe for Carl's card choice "Keep open, research slots" (2026-12-04, 16:01Z): does the colour
content of the strand slots tell the Hopf meson from the electron? Front `8f-ew`, sibling S4.
Audit: `docs/audits/2026-12-04-electroweak-gap-map.md` §6. Colour model from the S3 thread
(`/mnt/project-files/stability-sm-8fold-2026-12-04/colour-on-strand-slots.md`): the strand category
is a Deligne product `C_colour ⊠ C_weak`; a lepton strand is `𝟙 ⊠ V`, a quark strand `W ⊠ V`. The
weak factor is the corpus trace; the colour factor is the level-3 (`sl₃`) invariant of the
sub-braid on quark strands, normalised so the unlink gives `1`. A lepton has no quark strands, so
its colour factor is `1` and the electron mass `[4]/q³` is unchanged.

**Crossing-graph view.** Draw the strand slots as vertices and the crossings as edges. Only edges
between quark slots carry colour data. The electron's graph has no quark vertex. The meson's graph
is one quark–antiquark pair joined by a doubled edge (the antiparallel Hopf clasp). The baryon's
graph is a triangle of quark slots with alternating edge signs.

* **Meson.** The antiparallel `(W, W̄)` Hopf link decomposes over `W ⊗ W̄ = 𝟙 ⊕ 8`, with
  `dim_q 8 = [2][4]` and twist `θ₈ = q⁶`, and the framing normalisation `θ_W = q^{8/3}`. With
  `q = t³` the colour factor is `F = X / Y` with
  `X = 1 + [2][4] q⁶ = 1 + t⁶ + 2t¹² + 2t¹⁸ + 2t²⁴ + t³⁰` and
  `Y = q^{16/3}[3]² = t⁴ + 2t¹⁰ + 3t¹⁶ + 2t²² + t²⁸`.
  `meson_colour_excess`: `X − Y = (t² − 1)(t⁸ − 1)(t¹² + t⁶ + 1)(t⁸ + t² + 1)`.
  `meson_colour_factor_gt_one`: for `t > 0`, `t ≠ 1`, `X > Y`, so `F > 1`. At `t = 1`, `F = 1`.
  The excess has a **double** zero at `q = 1`: it is second order in `q − 1`.
* **Baryon, colour-singlet channel.** On `Λ³W ≅ 𝟙` each `σ` acts by `−q⁻¹` and each `σ⁻¹` by `−q`,
  so a word acts by `(−q)^{−writhe}`. The Borromean baryon `(σ₀σ₁⁻¹)³` has writhe `0`, so its
  singlet colour factor is exactly `1` (`borromean_singlet_factor`). The proton, and with it the
  proton pin `q₀`, is not moved by this reading.

**Reading.** Colour content does separate the meson from the electron (`F ≢ 1`), and in the right
direction (`F > 1`), with the proton untouched. But `F − 1` vanishes to second order at `q = 1`, so
near `q = 1` it is a small correction, not a binding scale. Whatever makes a meson much heavier
than an electron is not this normalised colour factor. Everything here is an identity over a
commutative ring or a strictly ordered commutative ring (Stage `T2`, zero `[Field]`); no measured
value enters.

-- Ref: [turaev1994] V. G. Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter (1994),
--   Ch. I–II (ribbon categories, quantum dimensions and twists).
-- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155, Springer (1995), Ch. XIV.
-/
import Mathlib.Tactic

namespace QOU.StandardModel.ColourContentMesonProbe

/-- `X = 1 + [2][4] q⁶` with `q = t³`, cleared to a polynomial in `t`. -/
def X {R : Type*} [CommRing R] (t : R) : R :=
  1 + t ^ 6 + 2 * t ^ 12 + 2 * t ^ 18 + 2 * t ^ 24 + t ^ 30

/-- `Y = q^{16/3} [3]²` with `q = t³`, cleared to a polynomial in `t`. -/
def Y {R : Type*} [CommRing R] (t : R) : R :=
  t ^ 4 + 2 * t ^ 10 + 3 * t ^ 16 + 2 * t ^ 22 + t ^ 28

/-- The cleared forms agree with the bracket expressions, in any commutative ring with unit `t : Rˣ`. -/
theorem X_Y_brackets {R : Type*} [CommRing R] (t : Rˣ) :
    let q : R := (t : R) ^ 3
    let qi : R := ((t⁻¹ : Rˣ) : R) ^ 3
    X (t : R) = 1 + (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * q ^ 6 ∧
      Y (t : R) = (t : R) ^ 16 * (q ^ 2 + 1 + qi ^ 2) ^ 2 := by
  intro q qi
  have hti : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := Units.mul_inv t
  have e : q * qi = 1 := by
    dsimp [q, qi]
    rw [← mul_pow, hti, one_pow]
  refine ⟨?_, ?_⟩ <;> simp only [X, Y, q, qi]
  · linear_combination (-((t : R) ^ 6) *
      ((t : R) ^ 18 + (t : R) ^ 12 * ((t⁻¹ : Rˣ) : R) ^ 6 + 2 * (t : R) ^ 12
        + (t : R) ^ 9 * ((t⁻¹ : Rˣ) : R) ^ 9 + 2 * (t : R) ^ 9 * ((t⁻¹ : Rˣ) : R) ^ 3
        + (t : R) ^ 6 * ((t⁻¹ : Rˣ) : R) ^ 6 + 2 * (t : R) ^ 6
        + (t : R) ^ 3 * ((t⁻¹ : Rˣ) : R) ^ 3 + 1)) * e
  · linear_combination (-((t : R) ^ 4) * ((t : R) ^ 3 * ((t⁻¹ : Rˣ) : R) ^ 3 + 1) *
      (2 * (t : R) ^ 12 + (t : R) ^ 6 * ((t⁻¹ : Rˣ) : R) ^ 6 + 2 * (t : R) ^ 6 + 1)) * e

/-- **The meson's colour excess factors.** -/
theorem meson_colour_excess {R : Type*} [CommRing R] (t : R) :
    X t - Y t =
      (t ^ 2 - 1) * (t ^ 8 - 1) * (t ^ 12 + t ^ 6 + 1) * (t ^ 8 + t ^ 2 + 1) := by
  unfold X Y; ring

/-- At `q = 1` the colour factor is `1`. -/
theorem meson_colour_factor_at_one {R : Type*} [CommRing R] : X (1 : R) = Y 1 := by
  unfold X Y; norm_num

/-- `Y > 0` for `t > 0`. -/
theorem Y_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t : R) (ht : 0 < t) : 0 < Y t := by
  unfold Y; positivity

/-- **The meson's colour factor exceeds `1` away from `q = 1`.** -/
theorem meson_colour_factor_gt_one {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t : R) (ht : 0 < t) (h1 : t ≠ 1) : Y t < X t := by
  have hpos : 0 < (t ^ 2 - 1) * (t ^ 8 - 1) := by
    rcases lt_or_gt_of_ne h1 with hlt | hgt
    · have a : t ^ 2 < 1 := pow_lt_one₀ ht.le hlt (by norm_num)
      have b : t ^ 8 < 1 := pow_lt_one₀ ht.le hlt (by norm_num)
      exact mul_pos_of_neg_of_neg (by linarith) (by linarith)
    · have a : 1 < t ^ 2 := one_lt_pow₀ hgt (by norm_num)
      have b : 1 < t ^ 8 := one_lt_pow₀ hgt (by norm_num)
      exact mul_pos (by linarith) (by linarith)
  have h3 : 0 < t ^ 12 + t ^ 6 + 1 := by positivity
  have h4 : 0 < t ^ 8 + t ^ 2 + 1 := by positivity
  have := meson_colour_excess t
  have hprod : 0 < (t ^ 2 - 1) * (t ^ 8 - 1) * (t ^ 12 + t ^ 6 + 1) * (t ^ 8 + t ^ 2 + 1) :=
    mul_pos (mul_pos hpos h3) h4
  linarith

/-- **The excess vanishes to second order at `q = 1`:** `(t − 1)²` divides `X − Y`. -/
theorem meson_colour_excess_double_zero {R : Type*} [CommRing R] (t : R) :
    X t - Y t = (t - 1) ^ 2 *
      ((t + 1) * (t ^ 7 + t ^ 6 + t ^ 5 + t ^ 4 + t ^ 3 + t ^ 2 + t + 1) *
        (t ^ 12 + t ^ 6 + 1) * (t ^ 8 + t ^ 2 + 1)) := by
  rw [meson_colour_excess]; ring

/-- **Baryon singlet channel.** On `Λ³W` the Borromean word `(σ₀σ₁⁻¹)³` acts by
`(−q⁻¹)³ (−q)³ = 1`: three positive and three negative letters. -/
theorem borromean_singlet_factor {R : Type*} [CommRing R] (q : Rˣ) :
    (-((q⁻¹ : Rˣ) : R)) ^ 3 * (-(q : R)) ^ 3 = 1 := by
  have hq : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := Units.inv_mul q
  rw [← mul_pow, neg_mul_neg, hq, one_pow]

/-- On `Λ³W` a word with `n₊` positive and `n₋` negative letters acts by
`(−q⁻¹)^{n₊} (−q)^{n₋}`, which is `1` whenever the writhe `n₊ − n₋` is `0`. -/
theorem singlet_factor_writhe_zero {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) :
    (-((q⁻¹ : Rˣ) : R)) ^ n * (-(q : R)) ^ n = 1 := by
  have hq : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := Units.inv_mul q
  rw [← mul_pow, neg_mul_neg, hq, one_pow]

end QOU.StandardModel.ColourContentMesonProbe
