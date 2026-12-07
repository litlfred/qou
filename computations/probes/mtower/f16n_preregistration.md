# F16n pre-registration — recursion-size bounds and slope predictions for the nucleon coloured Jones

2026-12-01. Lead assignment F16n (supporting F10's compiled engine for F12f H7). Owner, verbatim:
*"work all tractable"*; standing rule *"formalize first.... only reduce fittings from here on
out.. do not add"*.

**Order of work, stated honestly.** The exact degree table (`f16n_degree_probe.py`, k = 1..7)
was computed BEFORE this file was written; the predictions below are read off it. What is
pre-registered here is the TEST of those predictions, which is F10's recursion (not yet computed
when this file is written) and a larger-k degree run for word f.

Fixed rules:
- R1 (derived): Δ²δ_max(k) of J_k is a slope at z = ∞ (J_k itself grows like q^{δ_max} for q > 1).
- R2 (empirical, 3/3 controls: trefoil, Hopf, trefoil#trefoil): −Δ²δ_min(k) is a slope at z = ∞.
  Only the two OUTER edges are predicted; interior slopes are not (T#T has an interior slope 6).
- Predictions: p outer slopes {8, 14}; n {12, 14}; a {1, 14}; b {8, 14}; c {4, 10}; d = e {8, 10};
  f: max slope 12, min side undetermined at k ≤ 7.
- Decision rule on F10's result: R2 CONFIRMED for the nucleons if F10's certified/held-out-verified
  recursion for p and n has outer slopes exactly as predicted; REFUTED-(b) otherwise (report the
  actual polygon). R1 failing would mean an engine or reading error, not a refutation.
- Bounds: lower bounds on (r, D, K) follow from R1+R2 (r ≥ 2, D ≥ extent); the a priori upper
  bound is Garoufalidis–Lê Thm 5. No fitted or selected quantity is introduced.
