# Preregistration: GS filtration weights on the Tait edges; module weight for W (issue #13867, beans qou-tnur, qou-m6pc)

Stacked on PR 13851; network of PR 13817. Scope (a), nothing wired, no measured value in any proof.

## A. GS / jet filtration weights on the Tait edges
Corpus: `docs/audits/2026-06-10-binding-gs-filtration-multiplicative-suppression.md`: the bridges (inter-nucleon letters, g mod 3 = 2) far-commute, the GS normal form is a binomial product over bonds, and each bridge contributes a trace factor f = 0.34 to 0.44 (D 0.395, T 0.339, 3He 0.444, 4He 0.385; those are measured trace values used here only as a scale of the weight, not as a proof input).
Arms (interface letters multiplied by the weight, intra letters 1), bond-average G, modes U and S, A in {8, 12, 17, 24, 40, 56}:
- F1: interface x 0.395 (filtration factor per bond).
- F2: interface letter of bond j x q^(-d), d = |j - k| the bond distance to the terminal bond k (filtration order grows with distance).
Predictions, fixed now.
- PA1. F1: G*A is not flat (max/min > 2.0). The GS normal form is a product over independent bonds, so a per-bond weight leaves the per-bond conductance A-independent.
- PA2. F2: G saturates faster than F1 (it weights far bonds down), G*A still not flat (max/min > 2.0).
Relabelling and cable averages: NOT run here. The relabelling arm is exact only for A <= 5 (PR 13817 preregistration), which carries no A-scaling information; the cable rule (PR 13831) is not wired to the word. Reported as not run, with that reason.

## B. Module weight for the bound weight W
Candidate (preregistered): mu(p) = [m(p)]_q with m = p (valence module of the period-p shell, dimension p), and arm m = 2p - 1; equilibrium length v = (n+1) mu/(n+2) (`BoundKnotWeightLinear`), so length ratios to period 1 equal mu(p)/mu(1) = [m]_q/[m(1)]_q.
Target: the period factor of the in-sample rule, f(p) = 1 + (p-1)/r with r = q-spiral step (r^2 = q + 1 + 1/q). This tests whether a module dimension reproduces the rule's own period dependence; it uses no measured r_e.
Predictions. PB1: [p]_q/[1]_q is within 10 % of f(p) for no p >= 3 (slope 1 per period against 1/r = 0.576). PB2: the arm m = 2p-1 misses by more than 30 % at p = 5. Free choices: m(p), thresholds.
