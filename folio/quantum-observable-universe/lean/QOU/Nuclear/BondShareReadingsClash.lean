import QOU.Nuclear.ProjectorBondShare
import QOU.Nuclear.TurnbackTraceShare

/-!
# The cup–cap share and the projector share cannot both hold on one closed edge

Work item `qou-bpn1`. `conj:closed-edge-carries-turnback` gives a closed edge the share `tr E`, with
`E = q − σ` and `E² = [2]·E`. `conj:bond-share-is-projector-trace` gives every edge the share `tr P₀`,
with `E = [2]·P₀`. Here `[2] = q + u` with `q·u = 1`.

* `loop_mul_share`: if both hold for the same share `s`, then `(q + u)·s = s`.
* `closed_edge_projector_clash`: over an ordered commutative ring, with the trace values of the
  Markov trace, the two readings together are contradictory. So at most one of them applies to a given
  closed edge, for every unit `q`, and no value of `q` has to be singled out.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondShareReadingsClash

open TurnbackTraceShare ProjectorBondShare

/-- If one edge has both shares, the share is fixed by multiplication with the loop value. -/
theorem loop_mul_share {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]
    [Algebra R A] {tr : A → R} {q u s : R} {σ P₀ : A} (hmul : ∀ (r : R) (x : A), tr (algebraMap R A r * x) = r * tr x)
    (hP : turnback q σ = algebraMap R A (q + u) * P₀)
    [hE : ClosedEdgeCarriesTurnback tr q σ s] [hS : BondShareIsProjectorTrace tr P₀ s] :
    (q + u) * s = s := by
  have h := hE.closed
  rw [hP, hmul, ← hS.share] at h
  exact h.symm

/-- **The two readings exclude each other on a closed edge**, for every unit `q` of an ordered
commutative ring. -/
theorem closed_edge_projector_clash {R A : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [Ring A] [Algebra R A] {tr : A → R} {q u z s : R} {σ P₀ : A}
    (hqu : q * u = 1) (hsub : ∀ x y : A, tr (x - y) = tr x - tr y)
    (halg : ∀ r : R, tr (algebraMap R A r) = r)
    (hmul : ∀ (r : R) (x : A), tr (algebraMap R A r * x) = r * tr x)
    (hz : tr σ = z) (hD : z * (q ^ 2 + 1) = q ^ 3)
    (hP : turnback q σ = algebraMap R A (q + u) * P₀)
    [hE : ClosedEdgeCarriesTurnback tr q σ s] [BondShareIsProjectorTrace tr P₀ s] : False := by
  have h1 : (q + u) * s = s := loop_mul_share (σ := σ) (P₀ := P₀) hmul hP
  have h2 : s * (q ^ 2 + 1) = q := by
    rw [hE.closed]; exact trace_turnback_mul tr hsub halg hz hD
  -- `(q² + 1)·s = q` and `[2]·s = s` give `q = q·s`, hence `s = 1` and `q² + 1 = q`
  have h3 : q * s = q := by linear_combination h2 - q * h1 + s * hqu
  have h4 : s = 1 := by linear_combination u * h3 + (1 - s) * hqu
  have h5 : q ^ 2 + 1 = q := by rw [h4, one_mul] at h2; exact h2
  nlinarith [sq_nonneg (2 * q - 1)]

end QOU.Nuclear.BondShareReadingsClash
