import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Symbol
import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.InvComboEq
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.LogOneSubInvAddLogNeg
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExtPrime

/-!
# `LiWangRegulatorPeriods`: flat sections of a symbol, definitions

The overview is in `LiWangRegulatorPeriods.lean`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric
open scoped TensorProduct
open QOU.MathlibExt

/-- The winding of the logarithm `b` of `1 - z` relative to the principal one. -/
noncomputable def wind (z b : ℂ) : ℤ := round ((b - log (1 - z)) / (2 * Real.pi * I)).re

/-- The section off the cut `[1, ∞)`. -/
noncomputable def steinbergMain (z b : ℂ) : ℂ := exp (cLiTwoExt z / (2 * Real.pi * I)) * z ^ (-wind z b)

/-- The same section, written through the inversion formula, near the cut. -/
noncomputable def steinbergInverted (z b : ℂ) : ℂ :=
  exp (-((b - log (1 - z⁻¹)) * log z - log z ^ 2 / 2 - Real.pi ^ 2 / 2 + Real.pi ^ 2 / 6 + cLiTwoExt z⁻¹) /
    (2 * Real.pi * I))

/-- The flat section of the Steinberg symbol `(z, 1 - z)`: `steinbergMain` off the cut `[1, ∞)`
(where `z ∈ notCut`, that is `Im z ≠ 0 ∨ Re z < 1`), `steinbergInverted` on it. -/
noncomputable def steinbergSection (z b : ℂ) : ℂ :=
    if z.im ≠ 0 ∨ z.re < 1 then steinbergMain z b else steinbergInverted z b

/-- The integer `a / 2πi`. -/
noncomputable def turns (a : ℂ) : ℤ := round (a / (2 * Real.pi * I)).re

section

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The logarithmic derivative in the chart at `y`. -/
noncomputable def dlog (y : X) (f : HoloUnits X) : ℂ := deriv (inChart y fun x => (f.1 x : ℂ))
    (chartPoint y) / f.1 y

/-- A choice of logarithms at `y`. -/
def IsLog (y : X) (l : HoloUnits X → ℂ) : Prop := ∀ g : HoloUnits X, exp (l g) = g.1 y

/-- Change of a section when the logarithms change from `l` to `l'`. -/
noncomputable def transition (y : X) (l l' : HoloUnits X → ℂ) : FreeAbelianGroup
    (HoloUnits X × HoloUnits X) →+ Additive ℂˣ :=
  FreeAbelianGroup.lift fun p => Additive.ofMul (p.1.1 y ^ turns (l' p.2 - l p.2))

/-- The connection form `Σ nᵢ λ(gᵢ) dlog fᵢ / 2πi`. -/
noncomputable def connForm (y : X) (l : HoloUnits X → ℂ) : FreeAbelianGroup (HoloUnits X × HoloUnits X) →+ ℂ :=
  FreeAbelianGroup.lift fun p => l p.2 * dlog y p.1 / (2 * Real.pi * I)

/-- A flat section of the bundle of the formal sum `s`. -/
structure IsSection (s : FreeAbelianGroup (HoloUnits X × HoloUnits X)) (Φ : X → (HoloUnits X → ℂ) → ℂˣ) :
    Prop where
  shift : ∀ y l l', IsLog y l → IsLog y l' → Φ y l' = Φ y l * (transition y l l' s).toMul
  flat : ∀ y (L : X → HoloUnits X → ℂ), (∀ x, IsLog x (L x)) → (∀ g, ContinuousAt (fun x => L x g) y) →
    HasDerivAt (inChart y fun x => (Φ x (L x) : ℂ)) (Φ y (L y) * connForm y (L y) s) (chartPoint y)

/-- The formal symbol `(f, g)`. -/
abbrev symb (f g : HoloUnits X) : FreeAbelianGroup (HoloUnits X × HoloUnits X) := FreeAbelianGroup.of (f, g)

end

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- A flat section of the `N`-th multiple of the symbol of `l` and `m` off `T`,
    as a function of the point and of the
logarithm of `m`. -/
structure FlatOff (T : Set M) (N : ℕ) (l m : M → ℂ) (Φ : M → ℂ → ℂ) : Prop where
  ne : ∀ y ∉ T, ∀ u, exp u = m y → Φ y u ≠ 0
  shift : ∀ y ∉ T, ∀ u, exp u = m y → ∀ k : ℤ, Φ y (u + k * (2 * Real.pi * I)) = Φ y u * l y ^ (N * k)
  flat : ∀ y ∉ T, ∀ q : M → ℂ, ContinuousAt q y → (∀ᶠ x in 𝓝 y, exp (q x) = m x) →
    HasDerivAt (inChart y fun x => Φ x (q x)) (Φ y (q y) * (N * (q y * (deriv (inChart y l) (chartPoint y)
        / l y)) / (2 * Real.pi * I))) (chartPoint y)

/-- `Φ` is `C exp(N P/2πi)` on the disc of radius `r` about `p`, with `P` a primitive of `q dlog l`. -/
structure LocalForm (S T : Set M) (N : ℕ) (l m : M → ℂ) (Φ : M → ℂ → ℂ) (p : M) (r : ℝ) (q P : ℂ → ℂ) (C :
    ℂ) : Prop where
  pos : 0 < r
  C0 : C ≠ 0
  sub : ball (chartPoint p) r ⊆ (chartAt ℂ p).target
  off : ∀ w ∈ ball (chartPoint p) r, (chartAt ℂ p).symm w ∉ S
  dl : DifferentiableOn ℂ (inChart p l) (ball (chartPoint p) r)
  dq : ∀ w ∈ ball (chartPoint p) r, ContinuousAt q w
  eq : ∀ w ∈ ball (chartPoint p) r, exp (q w) = inChart p m w
  dP : ∀ w ∈ ball (chartPoint p) r, HasDerivAt P (q w * (deriv (inChart p l) w / inChart p l w)) w
  offT : ∀ w ∈ ball (chartPoint p) r, w ≠ chartPoint p → (chartAt ℂ p).symm w ∉ T
  local_eq : ∀ w ∈ ball (chartPoint p) r, w ≠ chartPoint p ∨ p ∉ T → Φ ((chartAt ℂ p).symm w) (q w) =
      C * exp (N * P w / (2 * Real.pi * I))

end

end QOU.MassTheory.LiWangRegulatorPeriods
