import QOU.Transcendental.FluidDynamics.LambCalculusArchimedean.Sl2Lamb

/-!
# The two archimedean Lamb calculi

* `coord`: ℝ³ in coordinates, scalar fields `SField`, vector fields `Fin 3 → SField`.
  The Lamb identity is `lamb₁/₂/₃` of `BeltramiSteadyEuler`, on fields with
  differentiable coordinate slices. This is where the analysis (`deriv`) lives.
* `sl2 s`: left-invariant fields on `(sl₂(ℝ), diag(1,1,s²))` in the basis `(X, Y, V)`,
  with the Koszul connection and the metric cross product. Here `|u|²` is constant, so
  the gradient is zero and the Lamb identity reads `∇_u u = −u × curl u`, which is
  polynomial algebra (`sl2_lamb`).

Both instances feed `LambCalculus.steady_euler_of_beltrami`. For `sl2` this gives
`∇_V V = 0` from `curl V = −s V` (`sl2_nab_V`), recovering `L3.nab_VV` from the class.

The `sl₂` Lamb calculus (`sl2`, `sl2_lamb`, `sl2_curl_V`, `sl2_nab_V`) is pure Lie-algebraic
polynomial algebra and lives in `QOU.Core.Sl2Cross` (re-exported via `Sl2Lamb`); the coordinate
`deriv` calculus (`coord`) lives in `LambCalculusArchimedean/Sl2Lamb.lean`.
-/
