import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.IsModularResurgentType6

/-!
# McSpirit–Rolen, Corollary 1.6 (c)

-- Ref: [mcspirit-rolen2025] Corollary 1.6 (c), Type 6 of Theorem 1.5.

The series is the asymptotic expansion at `0`, by Watson's lemma, and it is modular resurgent: the
Stokes constants are a constant times `d(|m|)`, whose Dirichlet series is `ζ(s)²`.

Archimedean step: T2 mcSpirit_rolen_corollary_1_6_c
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **McSpirit–Rolen, Corollary 1.6 (c)**, for the concrete notions: the periodic function of
`E_{1/2}`, without the singular part of its expansion at `0`, has an asymptotic series; the series
is modular resurgent and its median sum is that function; and the periodic function is a
holomorphic quantum modular form of weight `1` for `SL₂(ℤ)`. -/
-- Errata (a), (d), (f)
theorem mcSpirit_rolen_corollary_1_6_c :
    (∃ φ, IsAsymptoticAt (fun z => type6 z - type6Singular z) 0 φ ∧ IsModularResurgent φ ∧
      ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) z (type6 z - type6Singular z)) ∧
    IsHolQMF type6 1 Set.univ (fun _ => 1) :=
  ⟨⟨_, isAsymptoticAt_type6, isModularResurgent_type6, fun _ hz => isMedianSum_type6 hz⟩,
    type6_isHolQMF⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
