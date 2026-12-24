import QOU.Core.SeminormedAdelicStep
import QOU.Core.ArchimedeanStep

/-!
# QOU.Transcendental.Core.SeminormedBridge — pointwise recovery of `AdelicStep`

`QOU.Core.Seminormed.SeminormedAdelicStep` is stated in `Core` over a
commutative ordered ring of values.  `AdelicStep` needs a field, so the two-way
bridge lives here: a point of the family whose seminorm is `|φ ·|` for a ring map
`φ` is an `AdelicStep`, and an `AdelicStep` is the one-compact family.  So
`eulerStep_located` is the special case, not a second proof.

Archimedean step: T2 `QOU.Transcendental.Core.SeminormedBridge.pointwise_located`

No empirical value enters this file.
-/

namespace QOU.Transcendental.Core.SeminormedBridge

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Seminormed
open QOU.Core.Seminormed.SeminormedAdelicStep

variable {R : Type*} [CommRing R]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {κ : Type*}

/-- The pointwise case: if the seminorm of the compact `k` is `|φ ·|` for a ring
map `φ` into `K`, the family restricts to an `AdelicStep` at that place. -/
def pointwise (S : SeminormedAdelicStep R κ K) (k : κ) (φ : R →+* K)
    (h : ∀ x, S.nm k x = |φ x|) : AdelicStep R K where
  tower := S.tower
  real := φ
  rate := S.rate k
  tail n m hnm := by
    rw [← map_sub, ← h]; exact S.tail k n m hnm
  rate_small := S.rate_small k


/-- An `AdelicStep` is the one-compact family with seminorm `|real ·|`. -/
def toSeminormed (S : AdelicStep R K) : SeminormedAdelicStep R Unit K where
  tower := S.tower
  nm _ x := |S.real x|
  nm_nonneg _ _ := abs_nonneg _
  rate _ := S.rate
  tail _ n m hnm := by
    rw [map_sub]; exact S.tail n m hnm
  rate_small _ := S.rate_small

/-- **Each compact of the family is located**, in the real-place sense, as soon as its
seminorm is `|φ ·|`: this is the one archimedean statement, and it is
`AdelicStep.located` applied to the restriction. -/
theorem pointwise_located [DenselyOrdered K] (S : SeminormedAdelicStep R κ K) (k : κ) (φ : R →+* K)
    (h : ∀ x, S.nm k x = |φ x|) : (pointwise S k φ h).realCut.Located :=
  (pointwise S k φ h).located

end QOU.Transcendental.Core.SeminormedBridge
