import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.CharMapCyc
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DegIntCharMap

/-!
# The degrees of the characteristic map of a three-component link: `degrees_charMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `degrees_charMap`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- **DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler, Vela-Vick, Theorem A, first statement**: the degrees of the
characteristic map `g(s, t, u) = F(X(s), Y(t), Z(u)) / ‖F(X(s), Y(t), Z(u))‖` of a three-component link in `S³` on the
two-dimensional coordinate tori are the pairwise linking numbers. The tori have the cyclic orientations `(t, u)`, `(u, s)`,
`(s, t)`; the linking numbers are computed in the stereographic projections from any points `p`, `q`, `r` off the two curves.

Cited result: deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A (part; missing: link homotopy is the homotopy of the characteristic maps, and `ν = 2μ` modulo `2 gcd (p, q, r)`) -/
theorem degrees_charMap {a b c : ℝ} {X Y Z : ℝ → S3} (hX : S3.ClosedCurve a X) (hY : S3.ClosedCurve b Y) (hZ : S3.ClosedCurve c Z)
    (hXY : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, X s ≠ Y t) (hYZ : ∀ t ∈ Icc 0 b, ∀ u ∈ Icc 0 c, Y t ≠ Z u)
    (hZX : ∀ u ∈ Icc 0 c, ∀ s ∈ Icc 0 a, Z u ≠ X s) :
    (∀ s ∈ Icc 0 a, ∀ p : S3, (∀ t ∈ Icc 0 b, Y t ≠ p) → (∀ u ∈ Icc 0 c, Z u ≠ p) →
      degInt b c (fun t u => charMap (X s) (Y t) (Z u)) = link p b c Y Z) ∧
    (∀ t ∈ Icc 0 b, ∀ q : S3, (∀ u ∈ Icc 0 c, Z u ≠ q) → (∀ s ∈ Icc 0 a, X s ≠ q) →
      degInt c a (fun u s => charMap (X s) (Y t) (Z u)) = link q c a Z X) ∧
    ∀ u ∈ Icc 0 c, ∀ r : S3, (∀ s ∈ Icc 0 a, X s ≠ r) → (∀ t ∈ Icc 0 b, Y t ≠ r) →
      degInt a b (fun s t => charMap (X s) (Y t) (Z u)) = link r a b X Y := by
  have key : ∀ {b c : ℝ} {η ζ : ℝ → S3}, S3.ClosedCurve b η → S3.ClosedCurve c ζ → (∀ t ∈ Icc 0 b, ∀ u ∈ Icc 0 c, η t ≠ ζ u) →
      ∀ p₀ : S3, (∀ t ∈ Icc 0 b, η t ≠ p₀) → (∀ u ∈ Icc 0 c, ζ u ≠ p₀) →
      ∀ p : S3, (∀ t ∈ Icc 0 b, η t ≠ p) → (∀ u ∈ Icc 0 c, ζ u ≠ p) →
        degInt b c (fun t u => charMap p₀ (η t) (ζ u)) = link p b c η ζ := fun hη hζ hd p₀ h1 h2 p h3 h4 =>
    (degInt_charMap hη hζ hd h1 h2).trans ((link_leftInt hη hζ hd h1 h2).trans (link_leftInt hη hζ hd h3 h4).symm)
  refine ⟨fun s hs => key hY hZ hYZ (X s) (fun t ht => (hXY s hs t ht).symm) fun u hu => hZX u hu s hs, fun t ht => ?_, fun u hu => ?_⟩
  · simp only [← charMap_cyc (X _) (Y t) (Z _)]
    exact key hZ hX hZX (Y t) (fun u hu => (hYZ t ht u hu).symm) fun s hs => hXY s hs t ht
  · simp only [charMap_cyc (Z u) (X _) (Y _)]
    exact key hX hY hXY (Z u) (fun s hs => (hZX u hu s hs).symm) fun t ht => hYZ t ht u hu

end QOU.TripleLinking
