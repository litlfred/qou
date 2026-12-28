import QOU.Confinement.WordStability

/-!
# QOU.BraidKnot.stability_matrix_form — the matrix form of stability

Both items of the proposition in one statement; the proofs are in the library file.

LaTeX label: `prop:stability-matrix-form`
-/

namespace QOU.BraidKnot

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset
  QOU.SchurWeyl.OcneanuTraceAnyRing

variable {K : Type*} [CommRing K] [LE K] {q qi : K} {n : ℕ}

/-- Stability is tested on any reduced words, and by the table of trace pairings applied to the
coordinates of `x` in the standard basis. -/
theorem stability_matrix_form (z : K) (x : Hecke K q qi n) :
    (StableElt z x ↔ ∀ u : List (Fin n), u.length = ninv ((u.map adjT).prod) →
      0 ≤ tr q qi z n ((u.map (σ K q qi n)).prod * x)) ∧
    (StableElt z x ↔ ∀ v, 0 ≤ ∑ w, tr q qi z n (stdElt n v * stdElt n w)
      * (stdBasisAny q qi n).repr x w) :=
  ⟨stableElt_iff_reduced z x, stableElt_iff_coord z x⟩

end QOU.BraidKnot
