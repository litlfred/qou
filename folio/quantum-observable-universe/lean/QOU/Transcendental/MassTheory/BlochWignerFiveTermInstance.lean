import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.FiveSumEqZero

/-!
# Bloch–Wigner satisfies the five-term relation

This file proves that the Bloch–Wigner function satisfies Suslin's five-term
relation on `ℂ \ {0,1}`, and so gives an instance of
`QOU.Archimedean.BlochWignerFiveTerm` (bean `qou-o41q`, issue #7942).

The function is `blochD`, defined on all of `ℂ`:

* off the cut `(1, ∞)` it is the Neumann–Zagier formula
  `D(z) = Im Li₂(z) + log|z| · arg(1 − z)`;
* on the cut it is `−D(1/z)`.

The two pieces agree with each other on a neighbourhood of every point other than
`0` and `1` (inversion `D(1/w) = −D(w)`, proved here from the corpus's Rogers
inversion), so `blochD` has real derivative `v ↦ Im(c(z)·v)` there, with
`c(z) = −log|z|/(1−z) − log|1−z|/z`.

## Proof

1. Differentiate the five-term sum in `x`, then in `y`. In each case the five
   coefficients of `Im(· v)` add to `0`. This is the identity
   `Σ ±fᵢ ∧ (1 − fᵢ) = 0` written out in logarithms (`gradX_zero`, `gradY_zero`).
2. `ℂ` minus finitely many points is open and path connected, because the real
   dimension is `2 > 1`. So a function with zero derivative there is constant.
3. `blochD` is `0` on the real line. So the sum is `0` when both arguments are
   real. Hold a real `y` and vary `x`; then hold `x` and vary `y`.

The upper-half-plane values agree with `BlochWigner_lob` (Kummer's identity,
`QOU.Knot.KummerRadial.kummer`). `BlochWigner_lob` itself is `0` in the lower half
plane (a degenerate-tetrahedron convention), so it is **not** odd under
conjugation and is **not** the function this instance is for.

The rigidity class `BlochSuslinRigidity` is instantiated for `blochD` in
`BlochRigidity/Instance.lean`.

-- Ref: [zagier1991] Zagier, "Polylogarithms, Dedekind zeta functions and the algebraic K-theory of fields" (1991), §2.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.

The earlier steps of this file are a chain of modules under `BlochWignerFiveTermInstance/`, one
archimedean step each (issue #12834).

Archimedean step: T3 blochD_eq_lob
-/

open Complex QOU.MathlibExt

namespace QOU.Archimedean.FiveTermProof

/-- On the upper half plane `blochD` is the corpus's `BlochWigner_lob`. -/
theorem blochD_eq_lob {z : ℂ} (hz : 0 < z.im) : blochD z = BlochWignerLobachevsky.BlochWigner_lob z := by
  have hnot : ¬ (z.im = 0 ∧ 1 < z.re) := fun h => (ne_of_gt hz) h.1
  rw [QOU.Knot.KummerRadial.kummer hz]
  simp only [blochD, hnot, if_false, DNZ]

end QOU.Archimedean.FiveTermProof

namespace QOU.Archimedean

/-- **Bloch–Wigner satisfies Suslin's five-term relation** — a proved instance
of `BlochWignerFiveTerm`, for the Bloch–Wigner function `blochD` on all of `ℂ`. -/
instance blochWignerFiveTerm_blochD : BlochWignerFiveTerm FiveTermProof.blochD :=
  ⟨fun _ _ hx0 hx1 hy0 hy1 hxy => FiveTermProof.fiveSum_eq_zero hx0 hx1 hy0 hy1 hxy⟩

end QOU.Archimedean
