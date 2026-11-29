import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# Figure-eight (`4₁`) deformed volume-conjecture — algebraic meridian winding lower bound

Formalises the substrate-matched Murakami meridian winding lower bound over any
strictly ordered commutative ring `R`, parameterised by an abstract positive
period `P > 0` (the imaginary-axis period of the formal exponential `u ↦ exp u`,
matching `QOU.QBeta.ChannelMeridianIdentification.winding_eq_zero_of_lt_period`).

Matching `q_eval = exp((u + i·P)/N)` to a real substrate boost `t` forces the
logarithmic meridian holonomy pair

    u = (a, -P · k),   a = N · t,   k ∈ ℕ.

For every `k ≥ 1` and `P > 0`, the squared norm `normSq u = u.re² + u.im²`
satisfies

    normSq u = a² + (P · k)² ≥ (P · k)² ≥ P²,

so no `k ≥ 1` meridian winding datum lies inside the small-deformation disk
`normSq u < P²` around the complete hyperbolic structure `u = 0`. The
archimedean `ℂ` / `P = 2π` specialisation lives in
`QOU.Transcendental.BraidKnotOctonion.FigureEightDeformedMeridianWindingReal`.

-- Ref: [murakami2004] Murakami, A version of the volume conjecture, Adv. Math. (math/0401084)
-- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-/

namespace QOU.Knot.DeformedMeridianWinding

/-- Two-component logarithmic meridian holonomy `(re, im)` over a ring `R`. -/
@[ext]
structure MeridianHolonomy (R : Type*) where
  /-- Real boost component `Re u`. -/
  re : R
  /-- Imaginary angular/winding component `Im u`. -/
  im : R
  deriving DecidableEq

instance {R : Type*} [Zero R] : Zero (MeridianHolonomy R) := ⟨⟨0, 0⟩⟩

@[simp] lemma zero_re {R : Type*} [Zero R] : (0 : MeridianHolonomy R).re = 0 := rfl
@[simp] lemma zero_im {R : Type*} [Zero R] : (0 : MeridianHolonomy R).im = 0 := rfl

/-- Squared Euclidean modulus `re² + im²` of a meridian holonomy pair. -/
def normSq {R : Type*} [CommRing R] (u : MeridianHolonomy R) : R :=
  u.re * u.re + u.im * u.im

@[simp] lemma normSq_zero {R : Type*} [CommRing R] :
    normSq (0 : MeridianHolonomy R) = 0 := by
  simp [normSq]

/-- The substrate-matched Murakami meridian datum `u = (a, -P · k)` with
logarithmic period `P : R`, real boost offset `a : R`, and winding integer `k : ℕ`. -/
def meridian {R : Type*} [CommRing R] (P a : R) (k : ℕ) : MeridianHolonomy R :=
  ⟨a, -(P * (k : R))⟩

@[simp] lemma meridian_re {R : Type*} [CommRing R] (P a : R) (k : ℕ) :
    (meridian P a k).re = a := rfl

@[simp] lemma meridian_im {R : Type*} [CommRing R] (P a : R) (k : ℕ) :
    (meridian P a k).im = -(P * (k : R)) := rfl

/-- `normSq (meridian P a k) = a² + (P · k)²`. -/
theorem meridian_normSq {R : Type*} [CommRing R] (P a : R) (k : ℕ) :
    normSq (meridian P a k) = a * a + (P * (k : R)) * (P * (k : R)) := by
  unfold normSq meridian
  ring

/-- **Winding lower bound (squared-modulus form)**: `(P · k)² ≤ normSq (meridian P a k)`. -/
theorem meridian_normSq_ge {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P a : R) (k : ℕ) :
    (P * (k : R)) * (P * (k : R)) ≤ normSq (meridian P a k) := by
  rw [meridian_normSq]
  nlinarith [mul_self_nonneg a]

/-- **Exclusion from the sub-period disk**: for `P > 0` and every winding `k ≥ 1`,
`P² ≤ normSq (meridian P a k)`. -/
theorem meridian_normSq_ge_floor
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P : R} (hP : 0 < P) (a : R) (k : ℕ) (hk : 1 ≤ k) :
    P * P ≤ normSq (meridian P a k) := by
  refine le_trans ?_ (meridian_normSq_ge P a k)
  have hk1 : (1 : R) ≤ (k : R) := by exact_mod_cast hk
  have hPk : P ≤ P * (k : R) := le_mul_of_one_le_right hP.le hk1
  nlinarith

/-- Consequently `meridian P a k ≠ 0` whenever `P > 0` and `k ≥ 1`. -/
theorem meridian_ne_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P : R} (hP : 0 < P) (a : R) (k : ℕ) (hk : 1 ≤ k) :
    meridian P a k ≠ 0 := by
  intro hzero
  have h := meridian_normSq_ge_floor hP a k hk
  rw [hzero, normSq_zero] at h
  nlinarith [mul_pos hP hP]

/-- **Strict monotonicity of `normSq (meridian P a k)` in the winding number `k`.** -/
theorem meridian_normSq_strict_mono_winding
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P : R} (hP : 0 < P) (a : R) {k₁ k₂ : ℕ} (hk : k₁ < k₂) :
    normSq (meridian P a k₁) < normSq (meridian P a k₂) := by
  rw [meridian_normSq, meridian_normSq]
  have hk_cast : (k₁ : R) < (k₂ : R) := by exact_mod_cast hk
  have hk_nonneg : (0 : R) ≤ (k₁ : R) := Nat.cast_nonneg k₁
  have hP2 : 0 < P * P := mul_pos hP hP
  have hdiff : 0 < (k₂ : R) * (k₂ : R) - (k₁ : R) * (k₁ : R) := by
    have hsum : 0 < (k₂ : R) + (k₁ : R) := by linarith
    nlinarith [mul_pos (sub_pos.mpr hk_cast) hsum]
  nlinarith [mul_pos hP2 hdiff]

/-- **Off-lattice points inside the small-`normSq` disk `a² + θ² < P²` are
disjoint from all `k ≥ 1` meridians.** -/
theorem off_lattice_inside_disk_ne_meridian
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P : R} (hP : 0 < P) (a θ a' : R) (k : ℕ) (hk : 1 ≤ k)
    (hdisk : a * a + θ * θ < P * P) :
    (⟨a, θ⟩ : MeridianHolonomy R) ≠ meridian P a' k := by
  intro heq
  have hfloor := meridian_normSq_ge_floor hP a' k hk
  rw [← heq] at hfloor
  unfold normSq at hfloor
  linarith

end QOU.Knot.DeformedMeridianWinding
