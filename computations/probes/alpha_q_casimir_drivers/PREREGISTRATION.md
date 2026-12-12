# Alpha-decay Q drivers under the SU(4) Casimir replacement (preregistered 2026-12-12, before any run)

Question (coordinator, with the Casimir thread): PR 13722 reports the alpha-Q median error rising 102.0 % to 125.2 % under rule R3 (isospin cusp replaced by the per-chain Casimir shape), 1477 AME transitions with A >= 20 and Q_alpha(AME) > 1 MeV, while binding and beta improve. Which nuclides drive the rise, and does any corpus object explain its sign? Diagnostic only: the committed model, witnesses and the Casimir thread's probe are untouched; nothing is wired; zero fit.

Literature first: Q_alpha = B(A-4, Z-2) + B(4He) - B(A, Z); the 4He term is the AME value on both sides, so the model error is d(daughter) - d(parent) with d = B_model - B_AME. For an alpha transition Tz = (A-2Z)/2 is the SAME for parent and daughter, so any correction that depends on Tz alone cancels in Q_alpha; only the A-dependence of the per-chain coefficients survives (this is an identity, not a result). Bethe-Weizsaecker symmetry-term structure; SU(4) supermultiplet content as in the Casimir thread's audit.

Definitions (fixed now). R3 correction per nuclide: dR3(A,Z) = -(m1_A |Tz| + m2_A Tz^2) + k_A (Tz^2 + |Tz|), with (m1_A, m2_A) the exact least-squares isospin part of the chain {B_pred + E_C_corpus - B_shell} at fixed A (chains of at least 4 members) and k_A their projection onto Tz^2 + |Tz|, exactly as in PR 13722 (functions copied verbatim with attribution; the shared inputs are mass-table-comprehensive.witness.json and ame2020.json). Per transition: s0 = Q_model - Q_AME (baseline signed error), d = dR3(A-4,Z-2) - dR3(A,Z) (the R3 shift of Q), e0 = |s0|/Q_AME, e3 = |s0 + d|/Q_AME, worsening w = e3 - e0. Bands: A 20-149 and 150-399. Magic numbers {28, 50, 82, 126}; "near magic" = parent or daughter has N or Z within 2 of one.
Reproduction check (must hold or the run is void): baseline median 1.020 and R3 median 1.252 on the same 1477 transitions.

Predictions (exact thresholds, fixed before the run):
- A1 Concentration: the 25 % of transitions with the largest w carry more than 60 % of the total positive worsening.
- A2 Growth: median |d| in A 150-399 exceeds median |d| in A 20-149.
- A3 Trend: |Spearman(d, A)| > 0.3 over all transitions.
- A4 Sign: among worsened transitions, the share with sign(d) = sign(s0) is 100 % by construction, so the informative quantity is reported instead: the share of ALL transitions with sign(s0) > 0 (model Q above AME) and the share with d > 0; if both exceed 60 % the rise is a systematic same-sign overshoot, otherwise it is scatter.
- A5 Shell: the worsened set is enriched near magic by a factor above 1.3 against the base rate of near-magic transitions in all 1477.
- A6 Chain fit: the share of the worsening carried by transitions whose parent or daughter chain has fewer than 6 members exceeds that group's share of transitions by a factor above 1.5 (unstable per-chain fits, not physics).
Falsified: "a corpus object explains the sign" is falsified if A3, A4 and A5 all fail (no trend with A, no systematic sign, no shell enrichment); then the rise is scatter from per-chain coefficient noise and the Casimir replacement is simply not an alpha-Q quantity. A level constant is not applied anywhere. Part A5 and A6 report counts so a reader can recompute the factors.
