import Mathlib.Data.Real.Basic

-- Ref: [leitner2026] Ch. 7, §aether-line-bundle
-- Aether line bundle L_θ

/-- The **aether line bundle** L_θ associated to the aether
    parameter field θ : M → ℝ_{>1}.

    This is the pullback of the canonical line bundle on ℝ_{>1}
    along θ. Sections of L_θ encode q-dependent quantities. -/
structure SubstrateLineBundle where
  /-- Base manifold dimension. -/
  dim : Nat
  /-- The aether parameter is bounded below by 1. -/
  q_lower_bound : ℝ := 1
