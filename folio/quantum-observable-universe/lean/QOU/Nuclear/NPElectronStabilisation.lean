import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# The 3-strand and 2-strand electron give the same bound-electron ratios (2026-12-18)

The corpus electron is the word `e⁻ = σ₀σ₁σ₀` (three strands, closure the Hopf link,
`def:electron-knot`); the n–p unit reads it on its minimal two-strand representative `σ₀²`. In the
bound-electron reading (`QOU.Nuclear.NPBoundElectronMarkovRatios`) the electron strands sit after
the nucleon. On `m + 1` strands the 3-strand electron in the last three slots is
`ι(g) · σ_last · ι(g)` with `g = σ_{m−1}` of `H_m`, and for every element `X` of `H_m` (the nucleon
word times any coupling to the electron's first strand)

  `tr_{m+1}(ι(X·g) · σ_last · ι(g)) = z · tr_m(X · g²)`  (`three_strand_electron`).

So the 3-strand electron's value is `z` times the 2-strand (Hopf) electron's value, for **every**
coupling `X`. Every ratio of two couplings is therefore the same for both electron forms
(`ratio_independent`). This holds for any Markov trace family (`MarkovTraceFamily`: linear, unital,
cyclic, compatible with the inclusions, Markov at `z`), in particular the convention-D trace at
`z = q³/(q²+1)` (`BraidKnotOctonion.MarkovTraceInstance`). The probe checks the K-weighted trace on
`V^{⊗6}` and `V^{⊗5}` against this (`stab.py`: ratio `q²` unnormalised, i.e. `z_D` after `÷[2]`).

Generic `[CommRing K]`; no ordering, nothing archimedean, no measured value.
-/

namespace QOU.Nuclear.NPElectronStabilisation

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset Hecke HeckeInclusion

variable {K : Type*} [CommRing K] {q qi z : K}

/-- The 3-strand electron in the last slots reduces to `z` times the 2-strand (Hopf) electron. -/
theorem three_strand_electron (T : MarkovTraceFamily K q qi z) (m : ℕ)
    (X g : Hecke K q qi m) :
    T.tr (m + 1) (heckeIncl K q qi m (X * g) * σ K q qi (m + 1) (Fin.last m)
        * heckeIncl K q qi m g) = z * T.tr m (X * (g * g)) := by
  rw [mul_assoc, T.tr_coset, T.tr_cyclic m g (X * g), mul_assoc]

/-- Ratios of two couplings agree for the 3-strand and the 2-strand electron (cross-multiplied). -/
theorem ratio_independent (T : MarkovTraceFamily K q qi z) (m : ℕ)
    (X Y g : Hecke K q qi m) :
    T.tr (m + 1) (heckeIncl K q qi m (X * g) * σ K q qi (m + 1) (Fin.last m)
        * heckeIncl K q qi m g) * T.tr m (Y * (g * g))
      = T.tr (m + 1) (heckeIncl K q qi m (Y * g) * σ K q qi (m + 1) (Fin.last m)
        * heckeIncl K q qi m g) * T.tr m (X * (g * g)) := by
  rw [three_strand_electron, three_strand_electron]; ring

end QOU.Nuclear.NPElectronStabilisation
