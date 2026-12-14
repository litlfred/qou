import QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge.HessianNegDefiniteOfShape

/-
  The shape-parameter bridge: every `z` with `Im z > 0` IS an ideal-tetrahedron
  angle triple, so the concavity theorems apply at `z_q`.

  THE QUESTION THIS ANSWERS.  "How does an ideal tetrahedron map into Bring's
  surface under `z_q` coordinates?"  The corpus already had both halves and no
  link between them:

    * `BlochWignerLobachevsky` — the SHAPE side.  For `Im z > 0` the three
      Möbius images `z`, `1/(1−z)`, `1−1/z` have positive imaginary part
      (`tet_im_pos`), their args lie in `(0, π)` (`arg_mem_Ioo_of_im_pos`), and
      they sum to `π` (`tetAngles_sum_eq_pi`).
    * `IdealTetrahedronConcavity` — the ANGLE side.  `AngleTriple` is exactly
      "three positive reals summing to `π`", and the Hessian of the volume is
      negative definite at every such triple.

  `AngleTriple` is *precisely* the data `tetAngles_sum_eq_pi` produces, so the
  two files describe the same object from opposite ends.  `ofShape` below is the
  one-line constructor nobody had written, and with it the concavity result
  transports to the shape parameter for free (`hessian_neg_definite_ofShape`).

  WHY IT MATTERS FOR `z_q`.  `conj:crossing-graded-mass-expansion` fixes "the
  universal shape parameter `z_q` from the Descartes elliptic curve" and builds
  the depth scalar `ξ(q) = D(z_q)/ℏ_q²` from it — `D` being Bloch–Wigner, i.e.
  the volume of the ideal tetrahedron of shape `z_q`.  `𝓔_q` is the chiral
  fibration of Bring's surface, so the chain is

      Bring's surface → chiral fibration 𝓔_q → shape z_q
                      → ideal tetrahedron of shape z_q → volume D(z_q) → ξ(q)

  `ofShape` is the fourth arrow, made mechanical.  Given `Im z_q > 0`, the
  tetrahedron at `z_q` is a legitimate `AngleTriple` and every theorem in
  `IdealTetrahedronConcavity` applies to it with no further hypotheses.

  WHAT IS *NOT* CLAIMED — read before citing.

  * **No `Im z_q > 0` is proved here.**  `ofShape` takes it as a hypothesis.
    Whether the Descartes shape parameter lands in the upper half plane at the
    substrate `q₀` is a separate question this file does not touch, and it is
    the actual precondition for anything above to apply at `z_q`.
  * **Nothing about Bring's surface is proved here.**  The chain above is how
    the corpus's blocks connect in prose; only the fourth arrow is Lean.
  * **`Vol = Λ(α)+Λ(β)+Λ(γ)` is still not proved** (bean `qou-idvt` T2).  This
    file transports the *concavity of the cotangent Hessian* to shape
    coordinates; it does not identify that Hessian with a hyperbolic volume.
  * **No mass or binding claim.**  `conj:crossing-graded-mass-expansion` is a
    conjecture and is not wired to production; the canonical absolute-mass route
    is the muon-anchored Hecke energy via `computations/canonical_mass.py`, which
    does not pass through `ξ(q)` at all.

  Archimedean (ℝ, ℂ): `arg`, ordering — §7c.

  -- Ref: [leitner2026] beans qou-idvt (T1/T3), qou-krvm (iv)
  -- Ref: [thurston1978] Ch. 7 (shape parameters and ideal simplices)
-/

/-!

The earlier steps of this file are a chain of modules under `IdealTetrahedronShapeBridge/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hessian_det_eq_one_ofShape
-/

namespace IdealTetrahedronConcavity
open _root_.BlochWignerLobachevsky
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

/-- **The determinant is exactly `1` at every shape.**  The `det H = 1`
rigidity, transported the same way — it does not degenerate anywhere in the
upper half plane. -/
theorem hessian_det_eq_one_ofShape (z : ℂ) (hz : 0 < z.im) :
    letI t := AngleTriple.ofShape z hz
    (-(Real.cos t.α / Real.sin t.α + Real.cos t.γ / Real.sin t.γ))
        * (-(Real.cos t.β / Real.sin t.β + Real.cos t.γ / Real.sin t.γ))
      - (-(Real.cos t.γ / Real.sin t.γ)) ^ 2 = 1 :=
  hessian_det_eq_one (AngleTriple.ofShape z hz)

end IdealTetrahedronConcavity
