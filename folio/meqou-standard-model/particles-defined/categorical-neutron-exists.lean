import Mathlib.Data.Real.Basic
import QOU.MassTheory.BorromeanNormalForm
import QOU.MassTheory.BorromeanLPStability
import QOU.BraidsAndKnots.NucleonStrandLabelTrace
import QOU.Transcendental.MassTheory.BorromeanLPStabilityReal


/-!
# QOU.CategoricalNeutron.exists — existence of the categorical neutron

𝔫 = 𝓑₃(𝔲, 𝔡, 𝔡) is a well-defined element of H₃(q) (`exists_in_hecke`), and its strand labels
separate it from the proton (`exists_labelled`). At
`z = q³/(q²+1)` it is LP-stable exactly for `1 < q ≤ q*` (`lpStable_at_zD`).

LaTeX: `\label{prop:categorical-neutron-exists}`

## References

- [leitner2026] §6-archimedean-universe/categorical-neutron-exists
- [jones1987] Hecke Algebra Representations of Braid Groups
-/

namespace QOU

/-- Defining data of the categorical neutron (mirror of
    [`def:categorical-neutron`], shared with `categorical-neutron-unique.lean`):
    the colour-linked triple `[u, d, d]_c ⋈ L_H` is determined by its pair-Skein
    masses `(S_ud, S_dd)`, with derived mass `2·S_ud + S_dd` and zero chirality. -/
structure CategoricalNeutron where
  /-- Pair Skein mass `S_ud`. -/
  skein_ud : ℝ
  /-- Pair Skein mass `S_dd`. -/
  skein_dd : ℝ
  /-- Mass `= 2·S_ud + S_dd`. -/
  mass : ℝ := 2 * skein_ud + skein_dd
  /-- Zero crossing chirality (electric charge `0`). -/
  chirality : ℤ := 0

/-- **Existence of the categorical neutron.**

    Inhabitation of the data structure only, by the zero witness. The Hecke element
    is `CategoricalNeutron.exists_in_hecke`; its LP stability is
    `CategoricalNeutron.lpStable_at_zD`. -/
-- Ref: [jones1987]
theorem CategoricalNeutron.exists : Nonempty CategoricalNeutron :=
  -- Trivial witness: skein_ud = skein_dd = 0.
  -- The Hecke element itself is `CategoricalNeutron.exists_in_hecke` below.
  -- Ref: [jones1987]
  ⟨{ skein_ud := 0, skein_dd := 0 }⟩

/-- **𝔫 = 𝓑₃(𝔲, 𝔡, 𝔡) is a well-defined element of `H₃(q)`.** The colour labels do not
    change the braid word, so this is the Borromean word `(σ₁σ₂⁻¹)³`: one
    normal-form coordinate vector evaluates to it in every algebra satisfying
    the Hecke quadratic and braid relations, with `σ₂⁻¹ = σ₂ − (q − q⁻¹)` a
    two-sided inverse. Frobenius stability is not claimed. -/
theorem CategoricalNeutron.exists_in_hecke {R : Type*} [CommRing R] (q : Rˣ) :
    ∃ v : BorromeanNF.Coord R, ∀ {A : Type*} [Ring A] [Algebra R A] (s1 s2 : A),
      s1 * s1 = ((q : R) - ↑q⁻¹) • s1 + 1 → s2 * s2 = ((q : R) - ↑q⁻¹) • s2 + 1 →
      s1 * s2 * s1 = s2 * s1 * s2 →
      s2 * (s2 - ((q : R) - ↑q⁻¹) • (1 : A)) = 1 ∧
      (s2 - ((q : R) - ↑q⁻¹) • (1 : A)) * s2 = 1 ∧
      BorromeanNF.eval s1 s2 v = (s1 * (s2 - ((q : R) - ↑q⁻¹) • (1 : A))) ^ 3 :=
  BorromeanNF.borromean_word_well_defined ((q : R) - ↑q⁻¹)

open BraidsAndKnots.NucleonStrandLabelTrace in
/-- **The labelled neutron exists and is not the proton.** The Borromean word has one normal-form
    coordinate vector in every algebra satisfying the Hecke and braid relations
    (`exists_in_hecke`). Acting on strands labelled `u` or `d`, it has quantum trace
    `-q (y³ - 3y² + 1)` on the labels `{u, d, d}` and `-q⁻¹ (y³ - 3y² + 1)` on `{u, u, d}`, where
    `y = q² + q⁻²`. Over a domain these differ when `q² ≠ 1` and `y³ - 3y² + 1 ≠ 0`, and
    they differ for the indeterminate `q` of `ℤ[q, q⁻¹]`. -/
theorem CategoricalNeutron.exists_labelled {R : Type*} [CommRing R] (q : Rˣ) :
    (∃ v : BorromeanNF.Coord R, ∀ {A : Type*} [Ring A] [Algebra R A] (s1 s2 : A),
      s1 * s1 = ((q : R) - ↑q⁻¹) • s1 + 1 → s2 * s2 = ((q : R) - ↑q⁻¹) • s2 + 1 →
      s1 * s2 * s1 = s2 * s1 * s2 →
      s2 * (s2 - ((q : R) - ↑q⁻¹) • (1 : A)) = 1 ∧
      (s2 - ((q : R) - ↑q⁻¹) • (1 : A)) * s2 = 1 ∧
      BorromeanNF.eval s1 s2 v = (s1 * (s2 - ((q : R) - ↑q⁻¹) • (1 : A))) ^ 3) ∧
    neutronTrace (q : R) ↑q⁻¹ = -(q * labelFactor (q : R) ↑q⁻¹) ∧
    protonTrace (q : R) ↑q⁻¹ = -(↑q⁻¹ * labelFactor (q : R) ↑q⁻¹) ∧
    (IsDomain R → (q : R) ^ 2 ≠ 1 → labelFactor (q : R) ↑q⁻¹ ≠ 0 →
      neutronTrace (q : R) ↑q⁻¹ ≠ protonTrace (q : R) ↑q⁻¹) ∧
    neutronTrace (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) (LaurentPolynomial.T (-1)) ≠
      protonTrace (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) :=
  ⟨CategoricalNeutron.exists_in_hecke q, neutronTrace_eq _ _ q.mul_inv,
    protonTrace_eq _ _ q.mul_inv, fun _ => neutronTrace_ne_protonTrace _ _ q.mul_inv,
    neutronTrace_ne_protonTrace_generic⟩

/-- **LP stability at `z_D = q³/(q²+1)`, settled for every `q > 1`.** The neutron is the Borromean
    element. Over any ordered commutative ring (so over `ℝ`), with `q·qi = 1`, `z(q²+1) = q³` and
    `h = q − qi`, it is LP-stable exactly when `sigmaPoly q ≤ 0`, the stable `q > 1` form an
    initial segment, and `sigmaPoly` has at most one root `q > 1`; over `ℚ`, it is stable for
    `1 < q ≤ 31/20` and unstable for `q ≥ 311/200`; over `ℝ`, the root
    `q* ∈ (31/20, 311/200)` exists and stability for `q > 1` is exactly `q ≤ q*`. See `QOU/MassTheory/BorromeanLPStability.lean`. -/
theorem CategoricalNeutron.lpStable_at_zD :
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
