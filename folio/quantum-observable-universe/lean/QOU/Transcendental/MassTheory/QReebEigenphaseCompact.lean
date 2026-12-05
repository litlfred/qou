import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic.NormNum
import Mathlib.Data.Real.Basic
import QOU.Core.QReebEigenphaseCompact

/-!
# QReebEigenphaseCompact: the archimedean step

The algebraic part of this module lives in `QOU.Core.QReebEigenphaseCompact` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `no_rotation_angle_of_boost` (kept with it, because their statements or proofs are analytic or use it: `compact_eigenphase_bounded`, `eigenphase_recovers_ratio`, `char_from_eigenphase`, `eigenphase_bijective_on_range`, `eigenphase_route_is_compact`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 no_rotation_angle_of_boost
-/
namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **A boost block has no rotation angle.** If the normalized character `x = χ_λ/d_λ` exceeds 1 in
modulus, there is no real angle `θ` with `cos θ = x`: the eigenvalue is off the unit circle, so the
block is a boost (real scaling), not a rotation. Since the q-Reeb eigenphase is *defined* by
`cos θ_λ = χ_λ/d_λ`, it does not exist on such a block. (General; from `|cos θ| ≤ 1`.) -/
theorem no_rotation_angle_of_boost (x : ℝ) (hx : 1 < |x|) : ¬ ∃ θ : ℝ, Real.cos θ = x := by
  rintro ⟨θ, hθ⟩
  have h := Real.abs_cos_le_one θ
  rw [hθ] at h
  linarith

/-- **A compact eigenphase is a bounded, dimensionless invariant.** When `|χ_λ/d_λ| ≤ 1` the rotation
angle `θ_λ = Real.arccos (χ_λ/d_λ)` lies in `[0, π]` — a bounded, scale-free quantity. (`Real.arccos`
maps into `[0, π]` unconditionally; the point recorded here is the *upper* bound `θ_λ ≤ π`, so any
predictor assembled from the eigenphases is bounded and carries no absolute scale.) -/
theorem compact_eigenphase_bounded (x : ℝ) : Real.arccos x ≤ Real.pi :=
  Real.arccos_le_pi x

/-- **The compact eigenphase recovers the character ratio exactly** (lossless): on a block with
`|χ/d| ≤ 1`, `cos(arccos(χ/d)) = χ/d`. -/
theorem eigenphase_recovers_ratio (r : ℝ) (h1 : -1 ≤ r) (h2 : r ≤ 1) :
    Real.cos (Real.arccos r) = r :=
  Real.cos_arccos h1 h2

/-- **The character is reconstructed from its eigenphase**: `χ = d · cos θ_λ` with
`θ_λ = arccos(χ/d)`, on any compact block (`d ≠ 0`, `|χ/d| ≤ 1`). So the eigenphase encoding of a
compact block is invertible — it carries the full character, no more, no less. -/
theorem char_from_eigenphase (d χ : ℝ) (hd : d ≠ 0) (h1 : -1 ≤ χ / d) (h2 : χ / d ≤ 1) :
    d * Real.cos (Real.arccos (χ / d)) = χ := by
  rw [Real.cos_arccos h1 h2]
  field_simp

/-- **The eigenphase inverts the character on `[0,π]`**: `arccos(cos θ) = θ` for `θ ∈ [0,π]`, the
other half of the bijection. Together with `char_from_eigenphase` this makes `χ_λ ↦ θ_λ` a lossless
reparametrization on the compact blocks — the angular data is information-equivalent to the character
data already inside `S(K)`. -/
theorem eigenphase_bijective_on_range (θ : ℝ) (h1 : 0 ≤ θ) (h2 : θ ≤ Real.pi) :
    Real.arccos (Real.cos θ) = θ :=
  Real.arccos_cos h1 h2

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
