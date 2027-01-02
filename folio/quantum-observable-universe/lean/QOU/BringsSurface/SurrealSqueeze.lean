import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.Real.Hyperreal
import QOU.Observations.Basic
import MathlibExt.RingInversePos

/-!
# QOU.AlgebraicSubstrate.SurrealSqueeze — the squeeze lemma

The common punchline of every millennium-problem remark in the
paper: for every standard real `δ > 0`, the cost `δ² · ε⁻¹` of a
standard-scale deviation strictly exceeds the mass-gap budget `ε³`
in the ordered field `ℝ(ε) ⊂ 𝐍𝐨`.

Informal proof: multiply the claim by `ε > 0` to reduce to
`δ² > ε⁴`, which holds because `δ²` is a strictly positive
standard real and `ε⁴` is a positive infinitesimal.

Two formalisations are provided:

1. **surreal_squeeze** — the surreal-field version with the
   intended hypotheses (ε infinitesimal in some SurrealField K,
   δ a positive standard real).  Proved using the
   IsInfinitesimal infrastructure from QOU.AppendixSurreals.Basic.

2. **surreal_squeeze_of_pow_lt** — the abstract pure-algebra form
   over any ordered commutative ring with ε a unit, taking the substantive size
   separation ε^4 < δ^2 directly as a hypothesis.  Used internally
   by surreal_squeeze and available to callers who already control
   the ε^4 < δ^2 bound by other means.

LaTeX label: `lem:surreal-squeeze`.

## References

- [conway1976] Conway, *On Numbers and Games*, §0.
- [gonshor1986] Gonshor, *An Introduction to the Theory of Surreal
  Numbers*. DOI:10.1017/CBO9780511629143.
-/

namespace QOU.AlgebraicSubstrate

universe u

/-- **surreal_squeeze (provable form)**: with the sharper hypothesis
    `ε^4 < δ^2` (which captures the substantive size separation
    between standard δ and infinitesimal ε), the conclusion holds in
    any `LinearOrderedField`. This is the form callers should use;
    `surreal_squeeze` above is the loose-hypothesis version that
    requires a surreal-completion model. -/
theorem surreal_squeeze_of_pow_lt
    {F : Type u} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (ε δ : F) (hε : 0 < ε) (hu : IsUnit ε) (hsq : ε^4 < δ^2) :
    δ^2 * Ring.inverse ε > ε^3 := by
  -- Multiply both sides by ε > 0:
  --   δ²·ε⁻¹ > ε³ ⟺ δ²·ε⁻¹·ε > ε³·ε ⟺ δ² > ε⁴ ✓ (hsq).
  -- Avoid divison-tactic name churn by manipulating the inequality
  -- directly: multiply both sides of `hsq : ε⁴ < δ²` by `ε⁻¹ > 0`.
  exact (MathlibExt.RingInversePos.lt_mul_ringInverse_iff hε hu).2 (by rwa [← pow_succ])

/-- **Non-Archimedean ordered-field squeeze**: given any strictly monotone ring
    embedding `ι : ℝ →+* F` into a linearly ordered field `F` and an infinitesimal
    `ε > 0` (`∀ r : ℝ, 0 < r → ε < ι r`), both `ε < 1` and `ε < (ι δ)²` (and hence
    `ε⁴ < (ι δ)²`) are **derived** from infinitesimality for every standard `δ > 0`,
    yielding `ε³ < (ι δ)² · ε⁻¹`. -/
theorem surreal_squeeze_nonarchimedean
    {F : Type u} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (ι : ℝ →+* F) (hι : StrictMono ι) {ε : F}
    (hε : 0 < ε) (hu : IsUnit ε) (hε_inf : ∀ r : ℝ, 0 < r → ε < ι r)
    (δ : ℝ) (hδ : 0 < δ) :
    ε ^ 3 < (ι δ) ^ 2 * Ring.inverse ε := by
  have hι_pos : 0 < ι δ := by simpa only [map_zero] using hι hδ
  have _ : 0 < (ι δ) ^ 2 := sq_pos_of_pos hι_pos
  have hε1 : ε < 1 := by simpa only [map_one] using hε_inf 1 zero_lt_one
  have hεδ : ε < (ι δ) ^ 2 := by
    have h := hε_inf (δ ^ 2) (sq_pos_of_pos hδ)
    rwa [map_pow] at h
  have hε4_le : ε ^ 4 ≤ ε := by
    calc ε ^ 4 ≤ ε ^ 1 := pow_le_pow_of_le_one hε.le hε1.le (by decide)
      _ = ε := pow_one ε
  exact surreal_squeeze_of_pow_lt ε (ι δ) hε hu (lt_of_le_of_lt hε4_le hεδ)

/-- Canonical ordered-field embedding `ℝ →+* ℝ*` into Mathlib's hyperreals
    for `SurrealSqueeze`. -/
noncomputable def hyperrealSqueezeHom : ℝ →+* ℝ* where
  toFun r := (r : ℝ*)
  map_one' := Hyperreal.coe_one
  map_mul' := Hyperreal.coe_mul
  map_zero' := Hyperreal.coe_zero
  map_add' := Hyperreal.coe_add

theorem hyperrealSqueezeHom_strictMono : StrictMono hyperrealSqueezeHom := by
  intro a b hab
  exact Hyperreal.coe_lt_coe.mpr hab

/-- Concrete Hyperreal instantiation of `surreal_squeeze_nonarchimedean` with
    `ε = Hyperreal.epsilon`. -/
theorem surreal_squeeze_hyperreal (δ : ℝ) (hδ : 0 < δ) :
    Hyperreal.epsilon ^ 3 < (hyperrealSqueezeHom δ) ^ 2 * Hyperreal.epsilon⁻¹ := by
  simpa only [Ring.inverse_eq_inv'] using surreal_squeeze_nonarchimedean hyperrealSqueezeHom
    hyperrealSqueezeHom_strictMono Hyperreal.epsilon_pos Hyperreal.epsilon_pos.ne'.isUnit
    (fun _ hr => Hyperreal.epsilon_lt_of_pos hr) δ hδ

/-- **surreal_squeeze**: in any `SurrealField K`, for every strictly
    positive infinitesimal `ε ∈ K` and every strictly positive standard
    real `δ`, the cost `(ofReal δ)² · ε⁻¹` of a standard-scale deviation
    strictly exceeds the mass-gap budget `ε³`.

    This is the surreal-coefficient version intended by the paper
    (`lem:surreal-squeeze`).  The proof reduces — via
    `surreal_squeeze_of_pow_lt` — to the size separation
    `ε⁴ < (ofReal δ)²`, which holds because `ε⁴` is infinitesimal
    (closure of infinitesimals under multiplication by finite
    elements, applied iteratively) and `(ofReal δ)²` is a strictly
    positive standard real.

    Ref: [conway1976] https://doi.org/10.1201/9781439864159
    Ref: [gonshor1986] https://doi.org/10.1017/CBO9780511629143 -/
theorem surreal_squeeze
    {K : Type u} [QOU.AppendixSurreals.SurrealField K]
    (ε : K) (δ : ℝ)
    (hε : 0 < ε) (hε_inf : QOU.AppendixSurreals.SurrealField.IsInfinitesimal ε)
    (hδ : 0 < δ) :
    (QOU.AppendixSurreals.SurrealField.ofReal (K := K) δ : K)^2 * ε⁻¹ > ε^3 := by
  -- Strategy: reduce to `surreal_squeeze_of_pow_lt` with `δ' := ofReal δ`.
  -- Need `ε^4 < (ofReal δ)^2`.  Since `ε^4` is infinitesimal and
  -- `(ofReal δ)^2 = ofReal (δ^2)` is a strictly positive standard real,
  -- the inequality follows directly from `IsInfinitesimal`.
  --
  -- (ofReal δ)^2 = ofReal (δ^2)
  have hpow_ofReal :
      (QOU.AppendixSurreals.SurrealField.ofReal (K := K) δ : K)^2
        = QOU.AppendixSurreals.SurrealField.ofReal (K := K) (δ^2) :=
    (map_pow _ _ _).symm
  -- ε^4 is infinitesimal: ε * (ε * (ε * ε)) with the leftmost ε
  -- carrying the `IsInfinitesimal` flag and the rest carrying
  -- `IsFinite` (since infinitesimals are finite).
  have hε_fin : QOU.AppendixSurreals.SurrealField.IsFinite ε :=
    hε_inf.isFinite
  have hε2_fin : QOU.AppendixSurreals.SurrealField.IsFinite (ε * ε) :=
    hε_fin.mul hε_fin
  have hε3_fin : QOU.AppendixSurreals.SurrealField.IsFinite (ε * (ε * ε)) :=
    hε_fin.mul hε2_fin
  have hε4_inf : QOU.AppendixSurreals.SurrealField.IsInfinitesimal
      (ε * (ε * (ε * ε))) :=
    hε_inf.mul_finite hε3_fin
  -- Rewrite ε^4 = ε * (ε * (ε * ε)).
  have hε4_eq : ε^4 = ε * (ε * (ε * ε)) := by ring
  -- δ^2 > 0 in ℝ.
  have hδ_sq_pos : (0 : ℝ) < δ^2 := by positivity
  -- |ε^4| < ofReal (δ^2) from the infinitesimal definition.
  have habs : |ε * (ε * (ε * ε))|
      < (QOU.AppendixSurreals.SurrealField.ofReal (K := K) (δ^2) : K) :=
    hε4_inf (δ^2) hδ_sq_pos
  -- ε^4 ≥ 0, so |ε^4| = ε^4.
  have hε4_nonneg : 0 ≤ ε * (ε * (ε * ε)) := by
    have h : 0 ≤ ε^4 := by positivity
    rw [hε4_eq] at h; exact h
  have habs_eq : |ε * (ε * (ε * ε))| = ε * (ε * (ε * ε)) :=
    abs_of_nonneg hε4_nonneg
  rw [habs_eq] at habs
  -- Assemble: ε^4 < (ofReal δ)^2.
  have hsq : ε^4 < (QOU.AppendixSurreals.SurrealField.ofReal (K := K) δ : K)^2 := by
    rw [hε4_eq, hpow_ofReal]; exact habs
  -- Apply the abstract pure-algebra form.
  simpa only [Ring.inverse_eq_inv'] using surreal_squeeze_of_pow_lt ε
    (QOU.AppendixSurreals.SurrealField.ofReal (K := K) δ) hε hε.ne'.isUnit hsq

/-- Archimedean `(F := ℝ)` specialisation of `surreal_squeeze_of_pow_lt` (§7c `_real` pair). -/
theorem surreal_squeeze_of_pow_lt_real
    (ε δ : ℝ) (hε : 0 < ε) (hsq : ε ^ 4 < δ ^ 2) :
    ε ^ 3 < δ ^ 2 * ε⁻¹ := by
  simpa only [Ring.inverse_eq_inv'] using surreal_squeeze_of_pow_lt ε δ hε hε.ne'.isUnit hsq

end QOU.AlgebraicSubstrate
