# F10j(c) whole-nucleus test at colour K ≥ 3 — pre-registration (bean qou-5a9z)

Committed before any number is computed. Sibling of the M_tower lead, 2026-12-01.

## Object (unchanged from F10j(c), `f10j_cable_register.md`)

M(W) = Σ_k τ(P_k)·g(f(1/R̂_k(W))), τ(P_k) = w_k = [k+1]/[2]^k, R̂_k = [k+1]^n J_k(W†W)/J_k(W)²,
J_k the unframed coloured trace in the definition's per-letter unframing (F7 engine normalisation,
J(unknot) = [k+1]), W† = reversed word, f(x) = h Σ_m ln(1 + x q^{−(2m+1)}), q = q₀ (proton pin).
Words: nucleons W_p, W_n (3 strands); nucleus = blocks in order, coupler T1 (Δ²_n · Π_i Δ⁻²_block i)
or T2 (R33² between adjacent blocks), exactly as in `f10j_unframed_rerun_probe.py`.
Nuclei ²H = pn, ³H = pnn, ³He = ppn, ⁴He = pnpn.

Vacuum forms (owner 2026-12-01: D chosen, F and S kept as backups):
- F: g(f) = f;  D: g(f) = f(1) − f;  S: g(f) = f − f(1).
- B_form = Σ_i M(nucleon_i) − M(nucleus).

## Method (new): block-tree factorisation

Both couplers are central or block-central in the braid group: Δ²_n is central in B_n, Δ²_block is
central in the block's B₃, and R33² is the double braiding of two 3-cables. Reversal fixes all three.
So in the block-tree basis (each 3-strand block coupled to a channel c_i with multiplicity space
M_{c_i}, then the channels coupled sequentially to J) every word factorises:

J_k(W) = A_k^n Σ_{c_1..c_A} Π_i t_i(c_i) · O(c_1..c_A),

with t_i(c) = tr_{M_c}(block word i, unframed letters) on 3 strands, and O the outer trace of the
coupler on the fat strands of colours c_i (T1: the scalar θ_J/Π θ_{c_i}; T2: double braidings
θ_x/(θ_a θ_b) conjugated by orthogonal q-6j recouplings), times the per-letter unframing factor
of the coupler's pure σ^{±} letters. Cost is polynomial in k and independent of n beyond A.

## Validation gates (must pass before any k ≥ 2 number on 9–12 strands is used)

V1. k = 1: R̂_1 for p, n, pn·R33², and the whole words ³H, ³He, ⁴He (T1, T2) agree with the TL route
    (`f10j_unframed_rerun_probe.py`) and with F7's dense engine (`mtower_fusion_engine.py`, PR #10545)
    to ≥ 20 digits.
V2. k = 2, 3: ²H (n = 6, T1 and T2) and p, n agree with F7's engine to ≥ 20 digits.
V3. k = 2: ³H T2 (n = 9) direct F7-engine value, if it completes in the session budget.
V4. q-6j recoupling matrices orthogonal to arb precision.
If V1 or V2 fails the method is reported as failed and no ratio is reported.

## Truncation and decision rule

Under F the k-th summand of B is w_k(Σ_i f(x_ik) − f(x_bk)), 0 ≤ f(x) ≤ x ≤ 1, so the rigorous
remainder after K is (A+1)·Σ_{k>K} w_k·f(1)… bounded by (A+1)·Σ_{k>K} w_k (as in F10j(c)).
Under D, B_D = (A−1)[2]²f(1) − B_F exactly (Σ_k w_k = [2]²); under S, B_S = −B_D. So one tail bound
serves all three forms. K is raised until the remainder on every ratio is < 1 % of the ratio
(target K ≥ 20).

Reported: ⁴He/²H, ³H/²H, ³He/²H for D (primary), S and F, T1 and T2, against AME 12.720, 3.8128,
3.4695. Pass/fail criterion fixed in advance: **⁴He/²H within a factor 2 of 12.720 (i.e. in
[6.36, 25.44]) passes; outside fails.** ³H/²H and ³He/²H are reported with the same factor-2 window
as diagnostics, not as the decision. The test is decided only when the remainder interval on
⁴He/²H lies entirely on one side of the window edges.

No fitting, no choice among forms by result: all of D, S, F and T1, T2 are reported.

## Amendment 1 (2026-12-01, before the high-K run; F14 / F14b from the lead)

Context: the owner adopted cluster decomposition, M(A ⊔ B) = M(A) + M(B), and the stretch principle
(owner-rulings #10575); F3d (#10573) caps the whole-word f(1/R̂) chart for every coupler. Seen before this
amendment: the k = 1 validation (V1, V2, V3 passed: n = 9, k = 2 T2 equals F7's engine to 1e-100) and R̂_k for
the T2 words at k ≤ 8 and T1 at k ≤ 5 while timing the engine; no B or ratio beyond K = 3.

Measures added (all reported; none chosen by result):
- κ_k = x_k(W)/Π_Y x_k(Y) = Π_Y R̂_k(Y)/R̂_k(W); colour k binds iff κ_k < 1.
- B_cd = Σ_{k≥1} w_k [f(Π_Y x_k(Y)) − f(x_k(W))]; each term lies in [−f(1), f(1)], so the rigorous
  remainder after K is ±f(1)·t_K.
- Stretch chart (F14b): B_str = Σ_{k≥1} w_k [f(R̂_k(W)) − f(Π_Y R̂_k(Y))], positive iff R̂_W > Π R̂_Y.
  f(R̂) is uncapped, so no a-priori tail bound exists from f alone; the truncation is reported as the
  partial-sum sequence with the last increment, and stated as NOT rigorously controlled unless a growth
  bound on R̂_k is proved.
- R33 single exchange (F14): presentations fixed here. Chain: base · Π_{i<A−1} R33(3i) (each adjacent pair
  of cables crosses once, left to right). Complete: base · fat positive half twist (A = 2: R33(0);
  A = 3: R33(0)R33(3)R33(0); A = 4: R33(0)R33(3)R33(6)R33(0)R33(3)R33(0)). Computed at K = 1 by the TL route
  (per-letter unframing); K = 2 by F7's engine where it finishes. Same κ, B_cd, B_str reported, and the
  size of B against R33²'s.
Ratios ³H/²H, ³He/²H, ⁴He/²H against 3.8128, 3.4695, 12.720; MeV via Q_β (E₀ backup). No selection by AME.
