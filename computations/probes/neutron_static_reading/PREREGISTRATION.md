# Preregistration: static (reversal-consistent) reading of the one-sided vertex factor

Issue #12595. Written and committed before `probe.py` exists or runs. Scope (a), Conditional, nothing wired.
Comparison target only (enters no formula): `F_req = 0.824946708` from `computations/probes/neutron_vertex_factor/result.json`.
Proton pin q0 from `derived_masses._q_0()`; mpmath at `set_compute_dps()` (>= 80 dps) and exact sympy.

Hand estimate made before writing this file (disclosed): x = (q - 1/q)^2 is about 0.0437 at q0, and ln F_req / x is about -4.4.

## Premise (stated, not tested)
R. Reversal of the decay (beta- <-> beta+) acts on the dimensionless Q functional as bar, q -> 1/q. Support: eps_flavour(V^3) is exactly bar-odd (Lean `fV3_bar_odd`), and [2]^3/3 is bar-invariant, so the per-state functional flips sign under bar, which is m_n - m_p -> m_p - m_n.

## Tests and predictions
T1 (exact, sympy + Lean). If G * eps is bar-odd and eps is bar-odd and nonzero, then G is bar-invariant. (1+o)^-2 = q^-2 * [2]^2/4 exactly; [2]^2/4 is bar-invariant and >= 1 for real q > 0; (1+o)^-2 maps to (1-o)^-2 under bar. Prediction: all hold. Consequence: (1+o)^-2 is not a reversal-consistent factor on the functional.

T2 (family, preregistered). G = ([2]/2)^a ([3]/3)^b with a, b in {-3..3} (doublet and colour blocks, at most cubic as in V^3), plus the inter-block ratios rho = (4[3])/(3[2]^2) and its powers -2..2. Count candidates N; report every G within 1 % of F_req. Prediction: 0 hits. Bound: to first order in x, ln([n]/n) = (n^2-1) x / 24, so the family reaches at most |ln G| / x = 3*(3+8)/24 = 1.375, while about 4.4 is needed. Null: the share of a log-uniform multiplier on [0.3, 3] that lands within 1 %, times N.

T3 (reading, no selection). The only factor of the scored cell that is not bar-covariant is the energy unit E0 (it carries m_e/(q(q-1)) and the tower). So the static rewrite of the wired column is: E0 -> E0 * q^-2 (handed, in the unit) and functional -> functional * [2]^2/4 (invariant). Report the value of each piece. Prediction: q^-2 alone is -1.6 % from F_req (already on record as a P4 candidate of the decomposition audit); [2]^2/4 is +1.09 %; no selection is made.

B (sensitivity). Recompute F_req = Q_target / Q_scored with one ruled link changed at a time: (i) muon pin q0; (ii) tower 1/(1 - hbar^2) replaced by 1, by the mode-2 form 1/(1 - hbar^2 [2]^2), and by the bar-pairing form q/(q^2 - q + 1); (iii) class unit u removed. Prediction: (i) moves F_req by < 1e-6 relative; (ii) and (iii) move it by >= 1 %, larger than the spread of the near hits (-0.54 %, -0.17 %, +0.35 %, +0.54 %). If so, the near hits cannot be told apart until those links are derived.

Failure of any prediction is reported as found. Nothing in this probe changes a scored row.
