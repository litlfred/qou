import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Normal form of the Hecke mass element (conjecture class, §3b)

Content-bearing §3b conjecture carrier for `conj:mass-element-nf` over an ordered
commutative ring `R` (`qou-enyo` hygiene upgrade: replaces `gamma_zero : True`
with genuine photon-channel coefficient `a₀ : R` satisfying `a₀ = 0`, and removes
the fabricated unit-coefficient global instance per `AGENTS.md §3b`).

## References
- [leitner2026] conj:mass-element-nf
- [leitner2026] conj:mass-endomorphism
- [leitner2026] def:hecke-mass-element
-/

namespace QOU.BraidKnot

-- Ref: [leitner2026] conj:mass-element-nf

/-- Enumeration of the four NF basis elements of `H₃(R, q)`
    relevant to the mass element decomposition. -/
inductive MassNFBasis : Type
  | gamma      -- degree 0 (identity / photon channel)
  | sigma01    -- degree 1 (σ₀ + σ₁ crossing channels)
  | LpLm       -- degree 2 (L₊ + L₋ mixed channels)
  | eMinus     -- degree 3 (e⁻ channel)
  deriving DecidableEq

/-- **HeckeMassNF** — content-bearing §3b conjectural class (no global instance).

    An instance for braid data `β` over `R` asserts that the Hecke mass element
    decomposes in the 4-channel NF basis with vanishing `γ` coefficient `a₀ = 0`
    (photon masslessness) and strictly positive massive-channel coefficients
    `a₁, a₃, a₅ > 0`. These are hypotheses of the class, not results: the
    proposition `prop:mass-element-nf` (proved in
    `QOU.MassTheory.Backing.MassElementNF.mass_element_nf`) does not assert
    `a₀ = 0` or the signs of `a₁, a₃, a₅`. -/
-- Ref: [leitner2026] conj:mass-element-nf
-- Ref: [leitner2026] def:hecke-mass-element
class HeckeMassNF (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (β : Type*) where
  /-- NF coefficient `a₀` for the `γ` (identity / photon) channel (degree 0). -/
  a₀ : R
  /-- NF coefficient `a₁` for the `σ₀ + σ₁` channel (degree 1). -/
  a₁ : R
  /-- NF coefficient `a₃` for the `L₊ + L₋` channel (degree 2). -/
  a₃ : R
  /-- NF coefficient `a₅` for the `e⁻` channel (degree 3). -/
  a₅ : R
  /-- Photon masslessness: the identity/photon NF channel vanishes (`a₀ = 0`). -/
  gamma_zero : a₀ = 0
  /-- Strict positivity of the three massive NF channels. -/
  a₁_pos : 0 < a₁
  a₃_pos : 0 < a₃
  a₅_pos : 0 < a₅

namespace HeckeMassNF

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {β : Type*} [M : HeckeMassNF R β]

/-- Coordinate evaluation of the 4-channel NF decomposition on `MassNFBasis`. -/
def coeff : MassNFBasis → R
  | .gamma => M.a₀
  | .sigma01 => M.a₁
  | .LpLm => M.a₃
  | .eMinus => M.a₅

/-- Under `[HeckeMassNF R β]`, the `γ`-channel coordinate vanishes identically. -/
theorem coeff_gamma_eq_zero : coeff (R := R) (β := β) .gamma = 0 :=
  M.gamma_zero

/-- Under `[HeckeMassNF R β]`, the total NF coefficient sum reduces to `a₁ + a₃ + a₅`
    and is strictly positive. -/
theorem coeff_sum_pos :
    coeff (R := R) (β := β) .gamma + coeff (R := R) (β := β) .sigma01 +
        coeff (R := R) (β := β) .LpLm + coeff (R := R) (β := β) .eMinus =
      M.a₁ + M.a₃ + M.a₅ ∧
    0 < M.a₁ + M.a₃ + M.a₅ := by
  refine ⟨?_, ?_⟩
  · simp only [coeff, M.gamma_zero, zero_add]
  · exact add_pos (add_pos M.a₁_pos M.a₃_pos) M.a₅_pos

end HeckeMassNF

end QOU.BraidKnot
