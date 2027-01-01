import QOU.MassTheory.Backing.MarkovTraceRatioExact

/-!
# Content-block Lean companion for `prop:markov-trace-ratio-exact`

Authoritative Stage-`T2` proof lives in
`QOU.MassTheory.Backing.MarkovTraceRatioExact.markov_trace_ratio_exact`
(`folio/quantum-observable-universe/lean/QOU/MassTheory/Backing/MarkovTraceRatioExact.lean`),
proving both the writhe-framed Jones ratio (`jones_ratio_cleared`, `jones_ratio`) and
the LP primal/dual rescaling theorems (`ratio_scale_invariant`, `argmin_scale_invariant`,
`positivity_scale_invariant`, `dualFeasible_scale`, `dualOptimal_scale`) over
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.

-- Ref: [jones1987] Jones, "Hecke algebra representations of braid groups and link polynomials"
-- Ref: [leitner2026] prop:markov-trace-ratio-exact — content block
-/

set_option autoImplicit false
