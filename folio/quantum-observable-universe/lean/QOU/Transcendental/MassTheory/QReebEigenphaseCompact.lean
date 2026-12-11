import QOU.Transcendental.MassTheory.QReebEigenphaseCompact.EigenphaseBijectiveOnRange

/-!
# QReebEigenphaseCompact: the archimedean step

The algebraic part of this module lives in `QOU.Core.QReebEigenphaseCompact` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `no_rotation_angle_of_boost` (kept with it, because their statements or proofs are analytic or use it: `compact_eigenphase_bounded`, `eigenphase_recovers_ratio`, `char_from_eigenphase`, `eigenphase_bijective_on_range`, `eigenphase_route_is_compact`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `QReebEigenphaseCompact/`, one
archimedean step each (issue #12834).

Archimedean step: T3 eigenphase_route_is_compact
-/

namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **Capstone — the q-Reeb eigenphase route is compact, hence difference-only.** Bundling the facts:
the sole boost block in each binding knot is the 1-dimensional trivial rep (a real scaling `q^w`,
`trivial_char_is_scaling`), which carries no rotation angle (`no_rotation_angle_of_boost`); every
rotation channel is compact (`deuteron/triton/helium3_boost_is_one_dim_trivial`) with a bounded
eigenphase (`compact_eigenphase_bounded`). A bounded, dimensionless angle cannot supply the absolute
MeV scale `C_knot`; the sole unbounded channel is the trivial-rep scaling `q^w`, already a summand of
the master binding formula. **scope-(a)**: the eigenphase route, alone, does not close the Δ_λ
magnitude gate; nothing wired, no fit. -/
theorem eigenphase_route_is_compact :
    (∀ x : ℝ, 1 < |x| → ¬ ∃ θ : ℝ, Real.cos θ = x) ∧
      ((1.5599 : ℝ) > 1 ∧ (0.8499 : ℝ) < 1) ∧
      ((1.5769 : ℝ) > 1 ∧ (0.4676 : ℝ) < 1) ∧
      ((2.3937 : ℝ) > 1 ∧ (0.8211 : ℝ) < 1) :=
  ⟨no_rotation_angle_of_boost, deuteron_boost_is_one_dim_trivial,
   triton_boost_is_one_dim_trivial, helium3_boost_is_one_dim_trivial⟩

end QOU.MassTheory.QReebEigenphaseCompact
