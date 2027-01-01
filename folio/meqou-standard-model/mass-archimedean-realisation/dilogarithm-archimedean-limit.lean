import QOU.Transcendental.MassTheory.DilogarithmLimitTheorem

/-!
# Archimedean limit of Φ_n(x; q)

Content sibling of `thm:dilogarithm-archimedean-limit`. The theorem is
`QOU.Archimedean.dilogarithm_limit`, in the library module imported above. As
`q → 1` with `n |1 - q| → ∞`:

* `q < 1`, `0 ≤ x < 1`: `(1 - q) log Φ_n → Li₂(x)`, uniformly for
  `η (1 - q) ≤ 1 - x` (`archimedeanLimit_uniform`);
* `q < 1`, `x > 1`: the limit is `Re Li₂(x)`, for `q` off the zeros of the
  factors (`offResonanceArchimedeanLimit`);
* `q > 1`, `0 < x < 1`: with the pole and phase of each negative factor removed,
  the limit is `Li₂(x) - π²/3` (`regLog_limit`).

The primitives `denomPolyLocal`, `partialProductLocal`, `LiTwo` and the class
`ArchimedeanLimit` live in
`QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit`.

-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
-- Ref: [faddeev1994] Faddeev, "Current-like variables in massive and massless integrable models," Lectures 1994
-- Ref: [kashaev1997] Kashaev, "The hyperbolic volume of knots from the quantum dilogarithm," Lett. Math. Phys. 39 (1997)
-/
