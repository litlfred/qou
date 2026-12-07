# Does the repulsive strength c come from the electrical network? Not derived; one lead, at chance level (bean `qou-mbfv`)

**Date:** 2026-12-05 · follows PR #12069 · owner question · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/repulsive_strength_from_network/PREREGISTRATION.md) (committed first; candidate set and trial count fixed there) · **Probe:** `network_conductance_probe.py`, witness `network-conductance.witness.json`. Scope (a); nothing wired.

**Literature first.** Rayleigh monotonicity and effective resistance (Klein–Randić 1993); corpus `ElectricalFoldingRebound` (pleating raises conductance: K₃ 3/2 → 2, unit K₄ hinge 2 → 8/3; turnaround y² ratio 3/4).

**Candidates.** 21 unit-conductance values (K₂..K₆ pair conductance n/2; the corpus pleating ratios 4/3, 3/4, 8/3; the FCC ball cluster of PR #11819 at A = 2..13; infinite FCC z/2 = 6) and their reciprocals: 42 values × 4 targets (k′ ∈ {3,4}, d ∈ {3/2, d*}) = **168 trials**, ±3 % window; chance expectation **1.44 hits**.

**Results.** The FCC cluster conductance rises 1.0, 1.5, 2.0, 2.14, 2.65, … 3.62 (A = 13), towards 6 in the infinite lattice, never near 10.04. No pleating ratio hits (N3 held; N4 held). Hits: **K₆ only, for k′ = 3** (conductance 3.0 against the needed 2.988 at d = 3/2 and 2.913 at d*; 0.4 % and 3.0 %). N1 held (2 window hits, chance 1.44 ⇒ within a factor 3). **N2 failed**: I predicted no candidate would hit both d targets, but the two windows are 2.5 % apart, so one candidate near both is expected, not a signal.

**Reading.**
1. **The network does not supply c for k′ = 4** (needs ~10; no network candidate within a factor 2.5 of it).
2. **For k′ = 3 the single hit is c = 3, a complete graph on six nodes.** Six is the strand count of the two-nucleon braid H₆, so a reading exists (all-to-all coupling of the six strands), but it is post hoc, sits at chance level with 168 trials, and needs two derivations that are absent: why the repulsion is a 3-strand bond, and why its strength is the K₆ pair conductance. With c = 3, k′ = 3: r_e = ln(9/2) = 1.504 λ̄, within 0.3 % of 3/2 (the earlier post hoc lead of PR #12069, now with a named candidate source).
3. The corpus pleating ratios are O(1) and cannot give c ≥ 3 except by multiplying by an unstated factor.

**Disposition.** Negative at chance level. Next, if wanted: preregister the two derivations that K₆/k′ = 3 would need (the repulsion range from a three-strand fold, the strength as conductance of the six-strand all-to-all network).
