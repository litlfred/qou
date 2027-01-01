import CompactQuantumMetrics.OqSLSector
import CompactQuantumMetrics.OqSLStrand

/-!
# The sector of the strand in `SLCat`

`strand K q k` is the strand with its volume form. Over a field in which no `q`-integer is zero, every object
with a dual lies in the sector it generates (`generated_by_strand_of_dual`).
-/

set_option autoImplicit false

universe u

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.HopfIntegral MathlibExt.ForceOfAStrand TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra

/-- The strand is the comodule of the corepresentation with entries the generators. -/
noncomputable def strandIso {R : Type u} [CommRing R] (q : Rˣ) (n : ℕ) : strand R q n ≅ (strandCorep q n).obj :=
  Corep.isoOfBasis (strandCorep q n) (strand R q n).coaction fun j => by
    have h1 := strandρ_basis R q n j
    simp only [Pi.basisFun_apply] at h1
    exact h1

variable {K : Type u} [CommRing K] {q : Kˣ}

/-- **Every finite-dimensional comodule is in the sector of the strand.** -/
theorem generated_by_strand (hK : IsField K) (h : QIntNeZero q) {k : ℕ} (hk : 1 ≤ k) (X : SLCat K q k) [Module.Finite K X.carrier] :
    Generated (· = strand K q k) X :=
  generated_trans (by rintro _ rfl; exact generated_of_iso (.gen rfl) (strandIso q k).symm) (generated_strand hK h hk X)

/-- **Every object with a dual is in the sector of the strand.** -/
theorem generated_by_strand_of_dual (hK : IsField K) (h : QIntNeZero q) {k : ℕ} (hk : 1 ≤ k) (X Y : SLCat K q k) [ExactPairing X Y] :
    Generated (· = strand K q k) X :=
  generated_trans (by rintro _ rfl; exact generated_of_iso (.gen rfl) (strandIso q k).symm) (generated_strand_of_dual hK h hk X Y)

end QOU.AlgebraicSubstrate.OqMat
