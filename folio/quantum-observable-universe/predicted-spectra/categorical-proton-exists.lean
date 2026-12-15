import Mathlib.Data.Real.Basic
import QOU.MassTheory.BorromeanNormalForm
import QOU.MassTheory.BorromeanLPStability
import QOU.Transcendental.MassTheory.BorromeanLPStabilityReal


/-!
# QOU.CategoricalProton.exists — existence of the categorical proton

𝔭 = 𝓑₃(𝔲, 𝔲, 𝔡) is a well-defined element of H₃(q) (`exists_in_hecke`). At
`z = q³/(q²+1)` it is LP-stable exactly for `1 < q ≤ q*` (`lpStable_at_zD`).

LaTeX: `\label{prop:categorical-proton-exists}`

## References

- [leitner2026] §6-archimedean-universe/categorical-proton-exists
- [jones1987] Hecke Algebra Representations of Braid Groups
-/

namespace QOU

/-- Defining data of the categorical proton (mirror of
    [`def:categorical-proton`], shared with `categorical-proton-unique.lean`):
    the colour-linked triple `[u, u, d]_c` is determined by its pair-Skein
    masses `(S_uu, S_ud)`, with derived mass `S_uu + 2·S_ud` and chirality `+1`. -/
structure CategoricalProton where
  /-- Pair Skein mass `S_uu`. -/
  skein_uu : ℝ
  /-- Pair Skein mass `S_ud`. -/
  skein_ud : ℝ
  /-- Mass `= S_uu + 2·S_ud`. -/
  mass : ℝ := skein_uu + 2 * skein_ud
  /-- Positive crossing chirality (electric charge `+1`). -/
  chirality : ℤ := 1

/-- **Existence of the categorical proton.**

    Inhabitation of the data structure only, by the zero witness. The Hecke element
    is `CategoricalProton.exists_in_hecke`; its LP stability is
    `CategoricalProton.lpStable_at_zD`. -/
-- Ref: [jones1987]
theorem CategoricalProton.exists : Nonempty CategoricalProton :=
  -- Trivial witness: skein_uu = skein_ud = 0 (degenerate proton with
  -- zero mass and chirality from the default fields).
  -- The intended Borromean B₃(u,u,d) × L_- witness is sharper but
  -- requires the Hecke NF reduction infrastructure.
  -- Ref: [jones1987]
  ⟨{ skein_uu := 0, skein_ud := 0 }⟩

/-- **𝔭 = 𝓑₃(𝔲, 𝔲, 𝔡) is a well-defined element of `H₃(q)`.** The colour labels do not
    change the braid word, so this is the Borromean word `(σ₁σ₂⁻¹)³`: one
    normal-form coordinate vector evaluates to it in every algebra satisfying
    the Hecke quadratic and braid relations, with `σ₂⁻¹ = σ₂ − (q − q⁻¹)` a
    two-sided inverse. Frobenius stability is not claimed. -/
theorem CategoricalProton.exists_in_hecke {R : Type*} [CommRing R] (q : Rˣ) :
    ∃ v : BorromeanNF.Coord R, ∀ {A : Type*} [Ring A] [Algebra R A] (s1 s2 : A),
      s1 * s1 = ((q : R) - ↑q⁻¹) • s1 + 1 → s2 * s2 = ((q : R) - ↑q⁻¹) • s2 + 1 →
      s1 * s2 * s1 = s2 * s1 * s2 →
      s2 * (s2 - ((q : R) - ↑q⁻¹) • (1 : A)) = 1 ∧
      (s2 - ((q : R) - ↑q⁻¹) • (1 : A)) * s2 = 1 ∧
      BorromeanNF.eval s1 s2 v = (s1 * (s2 - ((q : R) - ↑q⁻¹) • (1 : A))) ^ 3 :=
  BorromeanNF.borromean_word_well_defined ((q : R) - ↑q⁻¹)

/-- **LP stability at `z_D = q³/(q²+1)`, settled for every `q > 1`.** The proton is the Borromean
    element. Over any ordered commutative ring (so over `ℝ`), with `q·qi = 1`, `z(q²+1) = q³` and
    `h = q − qi`, it is LP-stable exactly when `sigmaPoly q ≤ 0`, the stable `q > 1` form an
    initial segment, and `sigmaPoly` has at most one root `q > 1`; over `ℚ`, it is stable for
    `1 < q ≤ 31/20` and unstable for `q ≥ 311/200`; over `ℝ`, the root
    `q* ∈ (31/20, 311/200)` exists and stability for `q > 1` is exactly `q ≤ q*`. See `QOU/MassTheory/BorromeanLPStability.lean`. -/
theorem CategoricalProton.lpStable_at_zD :
    (∀ {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q qi z : R),
        1 < q → q * qi = 1 → z * (q ^ 2 + 1) = q ^ 3 →
        (BorromeanNF.BorromeanLPStableAt z (q - qi) ↔ BorromeanNF.sigmaPoly q ≤ 0)) ∧
      (∀ {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q q' : R),
        1 < q' → q' ≤ q → BorromeanNF.sigmaPoly q ≤ 0 → BorromeanNF.sigmaPoly q' ≤ 0) ∧
      (∀ {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q q' : R),
        1 < q' → q' < q → BorromeanNF.sigmaPoly q ≤ 0 → BorromeanNF.sigmaPoly q' < 0) ∧
      (∀ q : ℚ, 1 < q → q ≤ 31 / 20 →
        BorromeanNF.BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹)) ∧
      (∀ q : ℚ, 311 / 200 ≤ q →
        ¬ BorromeanNF.BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹)) ∧
      (∃ qs : ℝ, 31 / 20 < qs ∧ qs < 311 / 200 ∧ BorromeanNF.sigmaPoly qs = 0 ∧
        ∀ q : ℝ, 1 < q → (BorromeanNF.BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) ↔
          q ≤ qs)) :=
  ⟨fun q qi z hq hqi hz => BorromeanNF.borromean_lpStable_zD_iff q qi z hq hqi hz,
    fun _ _ h1 h2 h3 => BorromeanNF.sigmaPoly_nonpos_of_le h1 h2 h3,
    fun _ _ h1 h2 h3 => BorromeanNF.sigmaPoly_neg_of_lt h1 h2 h3,
    BorromeanNF.borromean_lpStable_zD_range.1, BorromeanNF.borromean_lpStable_zD_range.2,
    BorromeanNF.borromean_lpStable_zD_real⟩

end QOU
