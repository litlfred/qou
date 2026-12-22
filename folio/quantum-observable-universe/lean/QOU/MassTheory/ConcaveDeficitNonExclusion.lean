import Mathlib.Tactic

/-!
# "A linear term minus a concave deficit" is convexity restated, not a narrowing

`QOU.MassTheory.AggregatorConvexityDichotomy` narrowed the many-body binding
magnitude to **convex-through-the-origin** aggregators `Φ` in `B(A) = Φ(m_A·g)`:
the measured `b₃ = +1.4262225 > 0` excludes every concave-through-the-origin `Φ`
for every bond weight and every bond set, and AME's own `Φ` is convex on the
light-nucleus grid.

`QOU.MassTheory.AggregatorFamilyExclusions` then excluded, with nothing fitted,
five **fixed** correction shapes in the two-parameter family `Φ = c·x + a·ψ(x)`
— among them the semi-empirical volume-minus-surface member `c·x − a·x^{2/3}`.

A follow-up was proposed off the back of that: excluding the whole
*linear-minus-concave-deficit class* `Φ(x) = c·x − a·ψ(x)`, `ψ` concave, by
showing its local exponent must **decrease** while the measured one increases.

**This file shows that route is not merely unproved — it cannot succeed**, and
the obstruction is not analytic but definitional.

## The content

On a three-point grid through the origin, write the three secant slopes
`s₀ = f₁/x₁`, `s₁ = (f₂−f₁)/(x₂−x₁)`, `s₂ = (f₃−f₂)/(x₃−x₂)`. Convexity through
the origin is `s₀ ≤ s₁ ≤ s₂`; concavity is the reverse chain.

Subtracting the data from a linear function negates every slope
(`deficit_secant₀`, `deficit_secant₁`, `deficit_secant₂`: the deficit's slopes
are `c − sⱼ`). Hence:

* `deficit_concave_iff_convex` — the deficit `ψ := c·x − Φ` is concave through
  the origin **iff** `Φ` is convex through the origin, for *every* `c`;
* `deficit_increasing_of_gt_secant₂` — and `ψ` is strictly increasing as soon as
  `c` exceeds the largest secant slope.

So `exists_concaveDeficit_of_convex`: **every** convex-through-the-origin
dataset is exactly `c·x − ψ(x)` for a strictly increasing concave-through-the-
origin `ψ`, for every `c` above its top slope — an open ray of witnesses, not a
lucky one. `concaveDeficit_class_not_excludable` states the consequence in the
form the follow-up needs: no three-point test can exclude the class, because
membership *follows from* the convexity the same three points establish.

## Why this does not contradict the determinant exclusions

`AggregatorFamilyExclusions.not_realizable_of_det3_ne_zero` excludes a
**two-parameter family with `ψ` fixed in advance**: three points, two parameters,
one residual. Here `ψ` is a free *shape* — chosen after the data — so the family
has as many parameters as the grid has points and there is no residual left to
fail. The five shape exclusions are about parameter counting; they say nothing
about the concave-deficit *structure*, and this file says the structure is
vacuous as a constraint.

`ame_grid_is_convex` pins the antecedent on the corpus's own numbers, and
`ame_grid_has_concave_deficit` exhibits a concrete witness at `c = 7`, so the
statement is not vacuously true here.

## What this does NOT establish

* It says nothing about whether any **particular** `ψ` is right — only that
  "concave deficit" is not a filter. A fixed shape is still testable by `det3`.
* It does not refute the proposed monotone-exponent claim as a statement about
  `ψ(x) = x^s`, where it is true. It shows that no such claim can generalise to
  the class, since the class contains the data itself.
* Three points are three points: this is a statement about what a three-point
  grid can decide, and the standing recommendation to extend the grid past
  `A = 4` is what would change it.

Base ring: generic `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (§7c) —
no archimedean construct is used.
-/

namespace QOU.MassTheory.ConcaveDeficitNonExclusion

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Three data points on a positive, strictly increasing grid, read together
with the origin, carrying unit step denominators `ux₁, ux₁₂, ux₂₃ : Rˣ` over `[CommRing R]`. -/
structure GridData (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    where
  x₁ : R
  x₂ : R
  x₃ : R
  f₁ : R
  f₂ : R
  f₃ : R
  ux₁ : Rˣ
  ux₁₂ : Rˣ
  ux₂₃ : Rˣ
  hux₁ : (ux₁ : R) = x₁
  hux₁₂ : (ux₁₂ : R) = x₂ - x₁
  hux₂₃ : (ux₂₃ : R) = x₃ - x₂
  hx₁ : 0 < x₁
  hx₁₂ : x₁ < x₂
  hx₂₃ : x₂ < x₃

namespace GridData

variable (d : GridData R)

/-- Secant slope from the origin to the first point. -/
def secant₀ : R := d.f₁ * (↑d.ux₁⁻¹ : R)

/-- Secant slope across the first interval. -/
def secant₁ : R := (d.f₂ - d.f₁) * (↑d.ux₁₂⁻¹ : R)

/-- Secant slope across the second interval. -/
def secant₂ : R := (d.f₃ - d.f₂) * (↑d.ux₂₃⁻¹ : R)

/-- Convex through the origin: the three secant slopes increase. -/
def ConvexThroughOrigin : Prop := d.secant₀ ≤ d.secant₁ ∧ d.secant₁ ≤ d.secant₂

/-- Concave through the origin: the three secant slopes decrease. -/
def ConcaveThroughOrigin : Prop := d.secant₁ ≤ d.secant₀ ∧ d.secant₂ ≤ d.secant₁

/-- Strictly increasing through the origin, in the secant sense. -/
def IncreasingThroughOrigin : Prop := 0 < d.secant₂ ∧ 0 < d.secant₁ ∧ 0 < d.secant₀

/-- The deficit of `d` against the linear function `c·x`: same grid, values
`c·xᵢ − fᵢ`. This is the `ψ` of `Φ(x) = c·x − ψ(x)`. -/
def deficit (c : R) : GridData R where
  x₁ := d.x₁
  x₂ := d.x₂
  x₃ := d.x₃
  f₁ := c * d.x₁ - d.f₁
  f₂ := c * d.x₂ - d.f₂
  f₃ := c * d.x₃ - d.f₃
  ux₁ := d.ux₁
  ux₁₂ := d.ux₁₂
  ux₂₃ := d.ux₂₃
  hux₁ := d.hux₁
  hux₁₂ := d.hux₁₂
  hux₂₃ := d.hux₂₃
  hx₁ := d.hx₁
  hx₁₂ := d.hx₁₂
  hx₂₃ := d.hx₂₃

end GridData

open GridData

theorem deficit_secant₀ (d : GridData R) (c : R) :
    (d.deficit c).secant₀ = c - d.secant₀ := by
  simp only [GridData.deficit, GridData.secant₀]
  calc (c * d.x₁ - d.f₁) * (↑d.ux₁⁻¹ : R)
      = c * ((d.ux₁ : R) * (↑d.ux₁⁻¹ : R)) - d.f₁ * (↑d.ux₁⁻¹ : R) := by rw [d.hux₁]; ring
    _ = c - d.f₁ * (↑d.ux₁⁻¹ : R) := by rw [d.ux₁.mul_inv, mul_one]

theorem deficit_secant₁ (d : GridData R) (c : R) :
    (d.deficit c).secant₁ = c - d.secant₁ := by
  simp only [GridData.deficit, GridData.secant₁]
  calc ((c * d.x₂ - d.f₂) - (c * d.x₁ - d.f₁)) * (↑d.ux₁₂⁻¹ : R)
      = c * ((d.x₂ - d.x₁) * (↑d.ux₁₂⁻¹ : R)) - (d.f₂ - d.f₁) * (↑d.ux₁₂⁻¹ : R) := by ring
    _ = c - (d.f₂ - d.f₁) * (↑d.ux₁₂⁻¹ : R) := by rw [← d.hux₁₂, d.ux₁₂.mul_inv, mul_one]

theorem deficit_secant₂ (d : GridData R) (c : R) :
    (d.deficit c).secant₂ = c - d.secant₂ := by
  simp only [GridData.deficit, GridData.secant₂]
  calc ((c * d.x₃ - d.f₃) - (c * d.x₂ - d.f₂)) * (↑d.ux₂₃⁻¹ : R)
      = c * ((d.x₃ - d.x₂) * (↑d.ux₂₃⁻¹ : R)) - (d.f₃ - d.f₂) * (↑d.ux₂₃⁻¹ : R) := by ring
    _ = c - (d.f₃ - d.f₂) * (↑d.ux₂₃⁻¹ : R) := by rw [← d.hux₂₃, d.ux₂₃.mul_inv, mul_one]

/-- **Subtracting from a line exchanges convexity for concavity, exactly.** -/
theorem deficit_concave_iff_convex (d : GridData R) (c : R) :
    (d.deficit c).ConcaveThroughOrigin ↔ d.ConvexThroughOrigin := by
  simp only [GridData.ConcaveThroughOrigin, GridData.ConvexThroughOrigin,
    deficit_secant₀, deficit_secant₁, deficit_secant₂, sub_le_sub_iff_left]

/-- The deficit is strictly increasing as soon as `c` clears the largest secant
slope of the data. -/
theorem deficit_increasing_of_gt_secant₂ (d : GridData R) (c : R)
    (hconv : d.ConvexThroughOrigin) (hc : d.secant₂ < c) :
    (d.deficit c).IncreasingThroughOrigin := by
  obtain ⟨h01, h12⟩ := hconv
  refine ⟨?_, ?_, ?_⟩
  · rw [deficit_secant₂]; linarith
  · rw [deficit_secant₁]; linarith
  · rw [deficit_secant₀]; linarith

/-- **The main statement.** Every convex-through-the-origin dataset *is* a
linear term minus a strictly increasing concave-through-the-origin deficit. -/
theorem exists_concaveDeficit_of_convex (d : GridData R)
    (hconv : d.ConvexThroughOrigin) (c : R) (hc : d.secant₂ < c) :
    (d.deficit c).ConcaveThroughOrigin ∧
      (d.deficit c).IncreasingThroughOrigin ∧
      d.f₁ = c * d.x₁ - (d.deficit c).f₁ ∧
      d.f₂ = c * d.x₂ - (d.deficit c).f₂ ∧
      d.f₃ = c * d.x₃ - (d.deficit c).f₃ :=
  ⟨(deficit_concave_iff_convex d c).mpr hconv,
   deficit_increasing_of_gt_secant₂ d c hconv hc,
   by simp [GridData.deficit], by simp [GridData.deficit],
   by simp [GridData.deficit]⟩

/-- **The consequence for the proposed exclusion.** -/
theorem concaveDeficit_class_not_excludable (d : GridData R)
    (hconv : d.ConvexThroughOrigin) :
    ∀ c : R, d.secant₂ < c →
      (d.deficit c).ConcaveThroughOrigin ∧ (d.deficit c).IncreasingThroughOrigin :=
  fun c hc => ⟨(deficit_concave_iff_convex d c).mpr hconv,
    deficit_increasing_of_gt_secant₂ d c hconv hc⟩

/-- The AME2020 light-nucleus grid, bond-count reading: bond counts `1, 3, 6`
against `B(D)`, the isospin-averaged `B(A=3)`, and `B(⁴He)` in MeV. -/
def ameGrid : GridData ℚ where
  x₁ := 1
  x₂ := 3
  x₃ := 6
  f₁ := 2224566 / 1000000
  f₂ := 80999205 / 10000000
  f₃ := 28295673 / 1000000
  ux₁ := Units.mk0 1 (by norm_num)
  ux₁₂ := Units.mk0 2 (by norm_num)
  ux₂₃ := Units.mk0 3 (by norm_num)
  hux₁ := rfl
  hux₁₂ := by norm_num
  hux₂₃ := by norm_num
  hx₁ := by norm_num
  hx₁₂ := by norm_num
  hx₂₃ := by norm_num

/-- The AME grid is convex through the origin: secant slopes
`2.224566 → 2.93767725 → 6.7319175`. -/
theorem ame_grid_is_convex : ameGrid.ConvexThroughOrigin := by
  constructor <;>
    · simp only [GridData.secant₀, GridData.secant₁, GridData.secant₂, ameGrid,
        Units.val_inv_eq_inv_val]
      norm_num

/-- So the AME grid itself carries a concave deficit — at `c = 7`, just above its
top secant slope `6.7319175`. -/
theorem ame_grid_has_concave_deficit :
    (ameGrid.deficit 7).ConcaveThroughOrigin ∧
      (ameGrid.deficit 7).IncreasingThroughOrigin :=
  concaveDeficit_class_not_excludable ameGrid ame_grid_is_convex 7 (by
    simp only [GridData.secant₂, ameGrid, Units.val_inv_eq_inv_val]; norm_num)

/-! ## The same statement on an arbitrary grid -/

/-- Secant slope of `f` across the `i`-th grid interval with unit step `dx i : Rˣ`. -/
def slope {n : ℕ} (dx : Fin n → Rˣ) (f : Fin (n + 1) → R) (i : Fin n) : R :=
  (f i.succ - f i.castSucc) * (↑(dx i)⁻¹ : R)

/-- The deficit of `f` against the line `c·x`, on an arbitrary grid. -/
def deficitFun {n : ℕ} (x f : Fin (n + 1) → R) (c : R) : Fin (n + 1) → R :=
  fun j => c * x j - f j

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem slope_deficitFun {n : ℕ} (x f : Fin (n + 1) → R) (dx : Fin n → Rˣ) (c : R)
    (hdx : ∀ i : Fin n, ((dx i : Rˣ) : R) = x i.succ - x i.castSucc) (i : Fin n) :
    slope dx (deficitFun x f c) i = c - slope dx f i := by
  simp only [slope, deficitFun]
  calc ((c * x i.succ - f i.succ) - (c * x i.castSucc - f i.castSucc)) * (↑(dx i)⁻¹ : R)
      = c * ((x i.succ - x i.castSucc) * (↑(dx i)⁻¹ : R)) -
          (f i.succ - f i.castSucc) * (↑(dx i)⁻¹ : R) := by ring
    _ = c - (f i.succ - f i.castSucc) * (↑(dx i)⁻¹ : R) := by
          rw [← hdx i, (dx i).mul_inv, mul_one]

/-- **Uniform in the grid size.** -/
theorem deficitFun_antitone_iff_monotone {n : ℕ} (x f : Fin (n + 1) → R) (dx : Fin n → Rˣ) (c : R)
    (hdx : ∀ i : Fin n, ((dx i : Rˣ) : R) = x i.succ - x i.castSucc) :
    Antitone (slope dx (deficitFun x f c)) ↔ Monotone (slope dx f) := by
  constructor
  · intro h a b hab
    have hba := h hab
    rw [slope_deficitFun x f dx c hdx, slope_deficitFun x f dx c hdx] at hba
    linarith
  · intro h a b hab
    have hab' := h hab
    rw [slope_deficitFun x f dx c hdx, slope_deficitFun x f dx c hdx]
    linarith

/-- The deficit is increasing on every interval exactly when `c` clears every
secant slope of the data. -/
theorem deficitFun_slopes_pos_iff {n : ℕ} (x f : Fin (n + 1) → R) (dx : Fin n → Rˣ) (c : R)
    (hdx : ∀ i : Fin n, ((dx i : Rˣ) : R) = x i.succ - x i.castSucc) :
    (∀ i, 0 < slope dx (deficitFun x f c) i) ↔ (∀ i, slope dx f i < c) := by
  constructor <;> intro h i <;> have := h i <;>
    rw [slope_deficitFun x f dx c hdx] at * <;> linarith [h i]

/-- **Extra data points do not help.** -/
theorem concaveDeficit_not_excludable_on_any_grid {n : ℕ}
    (x f : Fin (n + 1) → R) (dx : Fin n → Rˣ) (c : R)
    (hdx : ∀ i : Fin n, ((dx i : Rˣ) : R) = x i.succ - x i.castSucc)
    (hconv : Monotone (slope dx f)) (hc : ∀ i, slope dx f i < c) :
    Antitone (slope dx (deficitFun x f c)) ∧
      (∀ i, 0 < slope dx (deficitFun x f c) i) ∧
      (∀ j, f j = c * x j - deficitFun x f c j) :=
  ⟨(deficitFun_antitone_iff_monotone x f dx c hdx).mpr hconv,
   (deficitFun_slopes_pos_iff x f dx c hdx).mpr hc,
   fun j => by simp [deficitFun]⟩

end QOU.MassTheory.ConcaveDeficitNonExclusion
