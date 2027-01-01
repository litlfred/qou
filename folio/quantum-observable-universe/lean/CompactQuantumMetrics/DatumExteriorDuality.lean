import CompactQuantumMetrics.DatumUniverse
import MathlibExt.DualQuasiBialgebra.ExteriorDuality

/-!
# Exterior powers of a strand of a datum, and their duals

In the quantum universe of a datum the exterior powers `Λᵃ` and `Λᵇ` of a strand of degree `a + b` are dual to each other
(`UniverseDatum.exteriorPairing`), if `1 + q²` is a unit. `UniverseDatum.levels` lists the powers `0, …, k`.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt.ForceOfAStrand
open QOU.AlgebraicSubstrate.OqMat

universe u

namespace QOU.QuantumUniverse.UniverseDatum

variable {R : Type u} [CommRing R] (D : UniverseDatum R) (j : Fin D.n)

/-- The volume form of a strand is a map of comodules of the quantum universe. -/
theorem volume_covariant_strand : (𝟙_ D.Cat).coaction.ρ ∘ₗ Comod.volume (Y := D.Y j) (D.letters j) (D.strand j).q =
    TensorProduct.map (Comod.volume (Y := D.Y j) (D.letters j) (D.strand j).q) .id ∘ₗ
      (copies (D.Y j) (D.strand j).k).coaction.ρ :=
  Comod.along_volume (i := D.strandIncl j) (Y := QOU.AlgebraicSubstrate.OqMat.strand R (D.strand j).q (D.strand j).k)
    (e := strandBasis R (D.strand j).q (D.strand j).k) (volume_covariant (D.strand j).q)

/-- **Complementary exterior powers of a strand are dual.** -/
@[reducible] noncomputable def exteriorPairing (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) {a b : ℕ} (h : b + a = (D.strand j).k) :
    ExactPairing (D.strandExterior j hq b).obj (D.strandExterior j hq a).obj :=
  letI : ExactPairing (Comod.wedge (D.strand_letters j) hq b) (D.exterior_dual j hq b).choose :=
    (D.exterior_dual j hq b).choose_spec.some
  Comod.wedgeExactPairingOf (D := (D.exterior_dual j hq b).choose) hq h (D.strand_letters j) (D.volume_covariant_strand j)

/-- The exterior levels `0, …, k` of a strand. -/
noncomputable def levels (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) (k : ℕ) (a : Fin (k + 1)) : D.Cat :=
  (D.strandExterior j hq a.val).obj

/-- Opposite levels are dual. -/
@[reducible] noncomputable def levelsPairing (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) {k : ℕ} (h : (D.strand j).k = k)
    (a : Fin (k + 1)) : ExactPairing (D.levels j hq k a) (D.levels j hq k a.rev) :=
  D.exteriorPairing j hq (by rw [Fin.val_rev, h]; omega)

end QOU.QuantumUniverse.UniverseDatum
