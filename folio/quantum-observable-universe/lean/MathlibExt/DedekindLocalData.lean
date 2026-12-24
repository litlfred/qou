import Mathlib.RingTheory.DedekindDomain.Dvr
import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import Mathlib.RingTheory.Localization.LocalizationLocalization
import Mathlib.RingTheory.DiscreteValuationRing.Basic

/-!
# Local data of a Dedekind domain at a prime

For a discrete valuation ring `O` with fraction ring `K` and a uniformiser `ϖ`, `K = O[1/ϖ]`
(`isLocalization_away_of_irreducible`).  For a Dedekind domain `R` and a height-one prime `v`, the
localisation `O_v` of `R` at `v` is a discrete valuation ring whose fraction ring is
`FractionRing R`; `DedekindLocal.ϖ v` is a uniformiser.  These are the data on which the orbit
argument for lattices (`MathlibExt.LatticeOrbitArgument`) runs.
-/

open IsLocalization

/-- **A discrete valuation ring with a uniformiser inverted is its fraction ring.** -/
theorem isLocalization_away_of_irreducible {O K : Type*} [CommRing O] [IsDomain O]
    [IsDiscreteValuationRing O] [CommRing K] [Algebra O K] [IsFractionRing O K] {ϖ : O}
    (hϖ : Irreducible ϖ) : IsLocalization.Away ϖ K where
  map_units := by
    rintro ⟨_, n, rfl⟩
    exact IsLocalization.map_units K (⟨ϖ ^ n, mem_nonZeroDivisors_of_ne_zero
      (pow_ne_zero n hϖ.ne_zero)⟩ : nonZeroDivisors O)
  surj z := by
    obtain ⟨⟨a, s⟩, e⟩ := IsLocalization.surj (nonZeroDivisors O) z
    obtain ⟨n, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible
      (nonZeroDivisors.ne_zero s.2) hϖ
    refine ⟨⟨a * (u⁻¹ : Oˣ), ⟨ϖ ^ n, n, rfl⟩⟩, ?_⟩
    change z * algebraMap O K (ϖ ^ n) = algebraMap O K (a * (u⁻¹ : Oˣ))
    rw [map_mul, ← e, hu, map_mul, mul_assoc, mul_comm (algebraMap O K (u : O)), mul_assoc,
      ← map_mul, Units.mul_inv, map_one, mul_one]
  exists_of_eq {x y} h := ⟨1, by rw [IsFractionRing.injective O K h]⟩

namespace DedekindLocal

variable {R : Type*} [CommRing R] [IsDomain R] [IsDedekindDomain R]
  (v : IsDedekindDomain.HeightOneSpectrum R)

/-- The localisation of `R` at `v`. -/
abbrev O := Localization.AtPrime v.asIdeal

instance : IsDiscreteValuationRing (O v) :=
  IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain R v.ne_bot (O v)

instance : IsFractionRing (O v) (FractionRing R) :=
  IsFractionRing.isFractionRing_of_isLocalization v.asIdeal.primeCompl _ _
    v.asIdeal.primeCompl_le_nonZeroDivisors

/-- A uniformiser at `v`. -/
noncomputable def ϖ : O v := (IsDiscreteValuationRing.exists_irreducible (O v)).choose

theorem irreducible_ϖ : Irreducible (ϖ v) :=
  (IsDiscreteValuationRing.exists_irreducible (O v)).choose_spec

instance : IsLocalization.Away (ϖ v) (FractionRing R) :=
  isLocalization_away_of_irreducible (irreducible_ϖ v)

theorem not_isUnit_ϖ : ¬IsUnit (ϖ v) := (irreducible_ϖ v).not_isUnit

theorem maximalIdeal_eq : IsLocalRing.maximalIdeal (O v) = Ideal.span {ϖ v} :=
  (IsDiscreteValuationRing.irreducible_iff_uniformizer _).1 (irreducible_ϖ v)

omit [IsDedekindDomain R] in
theorem algebraMap_injective : Function.Injective (algebraMap (O v) (FractionRing R)) :=
  IsFractionRing.injective _ _

end DedekindLocal
