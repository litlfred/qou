import CompactQuantumMetrics.OqSU2HaarDiagonal
import CompactQuantumMetrics.HaarMomentKernel

/-!
# Diagonal Haar values for the unique invariant state `haarState`

Bridge: `haarState` (`HaarMomentKernel`), which `q_ns_haar_coproduct_invariance` proves is the
unique left/right invariant state for `q` not a root of unity, satisfies
`S_k · h(α^k δ^k) = 1` (`OqSU2HaarDiagonal`).  Hypotheses: every `S_k` is a unit and `1 - q²`
cancels.  Scope: algebra only; no measured value.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [CommRing K] (q : Kˣ)

theorem haarState_diag (hq : ∀ k, IsUnit (qSqNum q k))
    (hcancel : ∀ x : K, (1 - (q : K) ^ 2) * x = 0 → x = 0) (k : ℕ) :
    qSqNum q k * haarState q (diagP q k) = 1 := by
  have := haar_diag_closed q (haarState q) (haarState_modular q hq) hcancel k
  rwa [haarState_one] at this

end QOU.AlgebraicSubstrate.OqSU2
#print axioms QOU.AlgebraicSubstrate.OqSU2.haarState_diag
