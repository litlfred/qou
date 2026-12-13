# Neutrino seesaw: how much rides on discrete exponents (S7, qou-qydm) — handoff state

Preregistration: docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md (committed before the run).
Probe/witness: computations/probes/sm_closure/neutrino_seesaw_exponent_sensitivity_probe.py, .witness.json (mpmath 60 dps, proton q0).

## Findings (scope-(a) diagnostic; nothing wired, nothing Derived)
1. Bean qou-qydm says "no mechanism" but the appendix already carries a Weinberg-locked Type-I seesaw comparison (appendix-standard-model/bring-a4-seesaw-pmns-comparison.md, M_R = M_Z (q0^2-1)^-k, k=14, m_nu2/m_nu3 = 4 h0^2) and the framed carrier (sigma_1 vs sigma_1^-1, framing +-1, predicted-spectra/antineutrino-knot.md). So the carrier repair exists; the mass mechanism is a conditional seesaw. The bean is stale on that point.
2. P1 held: adjacent even k differ by 18.57; only k=14 lands within factor 3 (m_nu3 = 0.0505 eV, ratio 1.0075 to measured sqrt(dm31^2); k=12 gives 0.94 eV, k=16 gives 0.0027 eV).
3. P2 held: only c=4 in c*h0^2 lands within 5 percent of the measured ratio sqrt(dm21^2/dm31^2).
4. Consequence (P3, not testable in code): the neutrino scale is a prediction only if k=14 and c=4 are fixed independently of neutrino data. k=14 is described as a "pre-existing" threshold also used for sin^2 theta_W; c=4 is "balanced Hecke four-hop". Neither derivation was checked here. m_D = sqrt(q0) m_tau uses measured m_tau as a comparison input. Treat as possible selection until each is traced.

## Not done
S8 (quark masses): no new work. Existing heavy-quark Pendleton-Ross comparison already brackets the top pole mass at k=14 (-1.4 / +2.4 percent), so qou-b1k4 "no carrier for t" is also partly stale; m_s/m-hat is PR 11808 (not derived). Beans not yet claimed or edited. Precision gate (scripts/precision-gates.sh --changed) was started and may not have finished; rerun before merge.

## Next step for the successor
Trace where k=14 and c=4 are fixed (two-stage-weinberg-chiral-threshold-rg, sm-params-higgs-mass) and whether any fixing uses sin^2 theta_W or neutrino data; claim beans in qou-cohd; open issue and PR.
