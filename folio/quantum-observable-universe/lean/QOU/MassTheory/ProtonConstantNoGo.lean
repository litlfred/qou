/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.ProtonBlochRelation
import QOU.MassTheory.ProtonTwelveKoszulAugmentationBridge
import QOU.MassTheory.CuspNeutralityAndCrossSectorKoszulBridge
import QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge
import Mathlib.Algebra.Polynomial.Eval.Coeff

/-!
# QOU.MassTheory.ProtonConstantNoGo — the constant of the proton identity is its value at zero volume

The restated proton identity `ħ_q² · π = m_e · (F · ι(4[ζ]) − 12 ħ_q²)` has a pole term, which is
read from a Bloch class through an additive map `ι`, and a constant. A *mass rule* is a map `G`
that assigns a mass to every readout `ι`. If a rule satisfies the identity for every readout, then
evaluating at `ι = 0` leaves only the constant:

* `rule_at_zero`: such a rule has `G 0 = −12 m_e`;
* `twelve_eq_zero_of_rule`: if a rule gives mass zero at zero readout, as every additive or
  homogeneous one does, then `12 m_e = 0`;
* `coeff_zero_of_polynomial_rule`: if the proton mass is a polynomial in the muon mass for every
  readout, the constant coefficient of that polynomial is `−12 m_e`.

So the pole term, the muon mass and whatever is built from them without a constant term cannot
produce the constant. A derivation has to supply the value at zero volume. The second part shows
that the premises do not select that value:

* `OffsetRelation`: the same identity with a parameter `c` in place of `12`;
* `existsUnique_offset`: for every `c` there is exactly one mass that satisfies it, with the same
  `q`, `F`, `ζ` and `ι`, whether or not the muon premise is assumed;
* `offset_eq_iff`: two constants give the same mass exactly when `c m_e = c' m_e`.

All of it holds over an arbitrary commutative ring. The theorems are about rules that are natural
in the readout; they say nothing about a rational invariant of another origin. No measured value is
used.
-/

namespace QOU.MassTheory.ProtonRelation

open QOU.Archimedean.PreArchimedeanBloch QOU.MassTheory.MuonRelation Polynomial

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
variable {K : Type*} [CommRing K] {E : Type*} [CommRing E] [Algebra K E]

/-- The proton identity with a parameter `c` in place of the constant `12`. -/
structure OffsetRelation (c q mE fBor : K) (ζ : F) (ι : PreBloch F →+ E) (π : E) : Prop where
  /-- `ħ_q` is a unit. -/
  hbar_unit : IsUnit (hbarQ q)
  /-- `ζ` is a root of the sixth cyclotomic polynomial. -/
  phi6 : ζ ^ 2 - ζ + 1 = 0
  /-- The identity with constant `c`. -/
  relation : algebraMap K E (hbarQ q ^ 2) * π =
    algebraMap K E mE * (algebraMap K E fBor * ι (letterClass ζ) - algebraMap K E (c * hbarQ q ^ 2))

/-- The proton identity is the case `c = 12`. -/
theorem offsetRelation_twelve_iff {q mE fBor : K} {ζ : F} {ι : PreBloch F →+ E} {π : E} :
    OffsetRelation 12 q mE fBor ζ ι π ↔ ProtonBlochRelation q mE fBor ζ ι π :=
  ⟨fun h => ⟨h.1, h.2, h.3⟩, fun h => ⟨h.1, h.2, h.3⟩⟩

/-- **The constant is the mass at zero readout.** -/
theorem OffsetRelation.at_zero {c q mE fBor : K} {ζ : F} {π : E}
    (h : OffsetRelation c q mE fBor ζ (0 : PreBloch F →+ E) π) : π = -algebraMap K E (c * mE) := by
  apply ((h.hbar_unit.pow 2).map (algebraMap K E)).mul_left_cancel
  rw [h.relation]
  simp only [AddMonoidHom.zero_apply, map_mul]
  ring

/-- A rule that satisfies the identity for every readout has the value `−c m_e` at zero readout. -/
theorem rule_at_zero {c q mE fBor : K} {ζ : F} (G : (PreBloch F →+ E) → E)
    (h : ∀ ι, OffsetRelation c q mE fBor ζ ι (G ι)) : G 0 = -algebraMap K E (c * mE) :=
  (h 0).at_zero

/-- **No rule without a value at zero volume gives the constant.** If a rule satisfies the identity
for every readout and is zero at zero readout, then `c m_e = 0`. -/
theorem offset_eq_zero_of_rule {c q mE fBor : K} {ζ : F} (G : (PreBloch F →+ E) → E) (h0 : G 0 = 0)
    (h : ∀ ι, OffsetRelation c q mE fBor ζ ι (G ι)) : algebraMap K E (c * mE) = 0 := by
  have := rule_at_zero G h
  rwa [h0, eq_comm, neg_eq_zero] at this

/-- The case of the proton identity: `12 m_e = 0`. -/
theorem twelve_eq_zero_of_rule {q mE fBor : K} {ζ : F} (G : (PreBloch F →+ E) → E) (h0 : G 0 = 0)
    (h : ∀ ι, ProtonBlochRelation q mE fBor ζ ι (G ι)) : algebraMap K E (12 * mE) = 0 :=
  offset_eq_zero_of_rule G h0 fun ι => offsetRelation_twelve_iff.2 (h ι)

/-- **No polynomial law in the muon mass avoids the constant.** If for every readout the proton
mass is the value at the muon mass of one polynomial `P`, then `P` has constant coefficient
`−c m_e`. -/
theorem coeff_zero_of_polynomial_rule {c q mE fBor : K} {ζ : F} (P : E[X])
    (h : ∀ (ι : PreBloch F →+ E) (μ : E), MuonBlochRelation q mE ζ ι μ →
      OffsetRelation c q mE fBor ζ ι (P.eval μ))
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0) :
    P.coeff 0 = -algebraMap K E (c * mE) := by
  have := (h 0 _ (muonBlochRelation_of_isUnit 0 hu hζ)).at_zero
  rwa [AddMonoidHom.zero_apply, mul_zero, ← coeff_zero_eq_eval_zero] at this

/-- **The premises do not select the constant.** For every `c` exactly one mass satisfies the
identity with constant `c`. -/
theorem existsUnique_offset (c : K) {q mE : K} (fBor : K) {ζ : F} (ι : PreBloch F →+ E)
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0) :
    ∃! π : E, OffsetRelation c q mE fBor ζ ι π := by
  have hU : IsUnit (algebraMap K E (hbarQ q ^ 2)) := (hu.pow 2).map (algebraMap K E)
  obtain ⟨u, e⟩ := hU
  refine ⟨↑u⁻¹ * (algebraMap K E mE *
    (algebraMap K E fBor * ι (letterClass ζ) - algebraMap K E (c * hbarQ q ^ 2))),
    ⟨hu, hζ, ?_⟩, fun π h => ?_⟩
  · rw [← e, ← mul_assoc, Units.mul_inv, one_mul]
  · rw [← h.relation, ← e, ← mul_assoc, Units.inv_mul, one_mul]

/-- Two constants give the same mass exactly when `c m_e = c' m_e`. -/
theorem offset_eq_iff {c c' q mE fBor : K} {ζ : F} {ι : PreBloch F →+ E} {π π' : E}
    (h : OffsetRelation c q mE fBor ζ ι π) (h' : OffsetRelation c' q mE fBor ζ ι π') :
    π = π' ↔ algebraMap K E (c * mE) = algebraMap K E (c' * mE) := by
  have hU : IsUnit (algebraMap K E (hbarQ q ^ 2)) := (h.hbar_unit.pow 2).map (algebraMap K E)
  rw [← hU.mul_right_inj, h.relation, h'.relation, ← hU.mul_right_inj (b := algebraMap K E (c * mE))]
  simp only [map_mul]
  constructor <;> intro e <;> linear_combination -e

/-! ## Welding the Zero-Volume No-Go to the Degree-0 Koszul Cusp-Neutrality Augmentation Kernel -/

section KoszulAugmentationResolution

open QOU.MassTheory.CuspNeutralityAndCrossSectorKoszulBridge
open QOU.MassTheory.ProtonTwelveKoszulAugmentationBridge
open QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge

/-- **Cusp-neutral Koszul augmentation resolves `twelve_eq_zero_of_rule`.**
Whereas `twelve_eq_zero_of_rule` forbids any rule `G` with `G 0 = 0`, projecting a 2-letter
Koszul-dressed bulk state `b_bulk : B` onto the cusp-neutral kernel
`cuspNeutralProj ε₀ σ b_bulk ∈ ε₀.ker` (`CuspNeutralityAndCrossSectorKoszulBridge`) supplies an
exact zero-volume degree-0 boundary subtraction `m (σ (ε₀ b_bulk)) = algebraMap K E (c * mE)`,
producing `OffsetRelation c q mE fBor ζ ι (m (cuspNeutralProj ε₀ σ b_bulk))` over every
commutative ring. -/
theorem offsetRelation_of_cusp_neutral_augmentation
    {B Z : Type*} [AddCommGroup B] [AddCommGroup Z]
    (ε₀ : B →+ Z) (σ : Z →+ B) (hsec : ∀ z, ε₀ (σ z) = z)
    (m : B →+ E) {c q mE fBor : K} {ζ : F} (ι : PreBloch F →+ E) (bBulk : B)
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0)
    (hBulk : algebraMap K E (hbarQ q ^ 2) * m bBulk =
      algebraMap K E mE * (algebraMap K E fBor * ι (letterClass ζ)))
    (hBdry : m (σ (ε₀ bBulk)) = algebraMap K E (c * mE)) :
    cuspNeutralProj ε₀ σ bBulk ∈ ε₀.ker ∧
      OffsetRelation c q mE fBor ζ ι (m (cuspNeutralProj ε₀ σ bBulk)) := by
  have hker := (cusp_neutral_canonical_decomposition ε₀ σ hsec bBulk).1
  have hsub2 := (cusp_neutral_mass_subtraction_forced ε₀ σ m bBulk).2
  refine ⟨hker, ⟨hu, hζ, ?_⟩⟩
  rw [hsub2, hBdry, mul_sub, hBulk]
  simp only [map_mul]
  ring

/-- **Specialization to `c = 12` via `F31UnitWeightPremise` (`φ 1 = m_e → φ 12 = 12 m_e`).**
Pairing the unital simplicial augmentation `φ : ℤ →+ K` (`φ 1 = mE`) on the `12` Rule-M ideal
tetrahedra (`tetUnitAugmentation_unique`) with `offsetRelation_of_cusp_neutral_augmentation`
produces `ProtonBlochRelation q mE fBor ζ ι (m (cuspNeutralProj ε₀ σ b_bulk))`, whose value at
zero Bloch readout (`ι = 0`) is `-12 m_e`. -/
theorem protonBlochRelation_of_cusp_neutral_unit_weight
    {B Z : Type*} [AddCommGroup B] [AddCommGroup Z]
    (ε₀ : B →+ Z) (σ : Z →+ B) (hsec : ∀ z, ε₀ (σ z) = z)
    (m : B →+ E) {q mE fBor : K} {ζ : F} (ι : PreBloch F →+ E) (bBulk : B)
    (φ : ℤ →+ K) (hφ1 : φ 1 = mE)
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0)
    (hBulk : algebraMap K E (hbarQ q ^ 2) * m bBulk =
      algebraMap K E mE * (algebraMap K E fBor * ι (letterClass ζ)))
    (hBdry : m (σ (ε₀ bBulk)) = algebraMap K E (φ 12)) :
    ProtonBlochRelation q mE fBor ζ ι (m (cuspNeutralProj ε₀ σ bBulk)) := by
  have hφ12 : φ 12 = 12 * mE := by
    rw [tetUnitAugmentation_unique mE φ hφ1 12]
    simp [tetUnitAugmentation]
  rw [hφ12] at hBdry
  exact offsetRelation_twelve_iff.mp
    (offsetRelation_of_cusp_neutral_augmentation ε₀ σ hsec m ι bBulk hu hζ hBulk hBdry).2

end KoszulAugmentationResolution

end QOU.MassTheory.ProtonRelation
