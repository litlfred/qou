# The tau connector bound and the loop form of the lepton rule (2026-12-15)

Thread "Restate the muon premise pre-archimedean". Owner card "Record the tau bound, then search";
owner asked "can we write that rule in terms of cap/cup/vacuum ring?" and "lean prove all you can".

## Literature
Floyd–Hatcher and Guéritaud 2006 (layered triangulation of a once-punctured torus bundle: one
tetrahedron per letter of the monodromy word in R, L; the layered complex is canonical);
Thurston 1978 (Anosov monodromy gives a hyperbolic bundle; a straightened ideal tetrahedron has
volume at most v_tet = 1.01494...); Neumann–Zagier 1985 (Bloch invariant). The corpus already had
the layering code (QOU/Observations/LayeredTriangulation.lean) and the muon connector chain
(ConnectorVol41Chain.lean); the tau computation reuses both.

## Proved (Lean, ring level)
TauConnectorMonodromy.lean:
- connector_conj: sigma0^-2 (sigma0^n sigma1^-1 e^-1) sigma0^2 = sigma0^(n-3) sigma1^-1 for all n.
  One conjugator for muon (n = 4) and tau (n = 6).
- rho(sigma0^k sigma1^-1) = R^k L; rho(tau e^-1) = R^2 (R^3 L) R^-2, so tau connector ~ R^3 L (trace 5 via the layering closing map). Group equations only, no coordinate matrices (matrix-use ratchet).
- tau mu^-1 = sigma0^2 (image R^2, parabolic).
- layering of LLLR: four tetrahedra, closing map R^3 L, edges assigned, faces match.
- tau_le_two_mu: under one rule hbar^2 m_x = m_e Vol for both, with Vol(mu) = 2v and
  Vol(tau) <= 4v, m_tau <= 2 m_mu. No q.
MassRuleVacuumLoop.lean:
- q hbar_q^2 = -(d + 2), d = cap o cup the loop (Kauffman sign, q root of t^2 + d t + 1).
- hbar_q unit iff d + 2 unit; the restated muon premise is equivalent to
  -(d + 2) mu = q m_e iota(2[zeta]); the cone sum satisfies -(d + 2) phi(C) = q; the same identity
  in End(1) of any preadditive monoidal category, for any cup and cap.

## The bound against measurement (here only, never in a proof)
| quantity | volume rule | measured | factor |
|---|---|---|---|
| m_tau / m_mu | <= 2 (q-free) | 16.817 (PDG) | >= 8.4 short |
| m_tau / m_e at the production q0 | <= 2 x 206.77 = 413.5 | 3477.2 | >= 8.4 short |
So the volume rule cannot be the single lepton rule. The stale tau word in ConnectorVol41Chain.lean
(sigma0^2 sigma1^-1 sigma0 sigma1^-1, connector parabolic) and the "tau connector parabolic" note
in cone-jackson.md predate the 2026-12-04 ruling; under the ruled word the connector is hyperbolic
but too small.

## Cup/cap reading of the rule
hbar_q^2 = -q^-1 (cap o cup + 2): the step is the loop's departure from its classical value -2,
times the chirality q^-1. So the rule needs the loop, q and one weight per connector. The volume
weight is the regulator of a Bloch class (the only archimedean step); the next candidates are
closure weights (Markov trace, Jones, Burau trace), all vacuum-ring scalars from cup and cap.

## Next
Preregistered search: computations/probes/lepton_trace_weight_rule/PREREG.md (not yet run).
