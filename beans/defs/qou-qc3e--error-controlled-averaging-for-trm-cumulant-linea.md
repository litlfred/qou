---
# qou-qc3e
$schema: bean/1.0.0
title: 'Error-controlled averaging for tr_M at many strands: cumulant linearity, cited Berry-Esseen, transfer matrix'
status: in-progress
type: task
priority: normal
tags:
    - qclt
created_at: 2026-11-29T12:00:00Z
updated_at: 2026-12-22T19:40:29Z
parent: qou-dk7p
---

Mirror of issue #10323 (owner pick A + B + D, "lean all you can", 2026-11-29). Branch claude/project-thread-z2x41a.

- A: Lean, cumulants of S_n = sum(e_i - eps) under a Markov trace on the TL tower are affine in n. File QOU/Observations/QCltMarkovCumulants.lean (kappa3 = n(delta-2eps)v; kappa4 = n(mu4 - 2 delta eps v - 3v^2) + 2 delta eps v).
- B: ingest FMN mod-phi II (1705.10485), Brandao-Cramer (1502.03263), Anshu (1508.07873), Kuwahara-Saito (1906.10872); state as named Lean hypotheses.
- D: probe nuclear braid words for bounded-depth translation-invariant structure (transfer matrix).

Open: general-r cumulant linearity (needs the conditional expectation e x e = E(x) e); the analytic bounds T2-T5 need an Archimedean field. Do not close while those stay open.

## 2026-11-29 update (PR #10327)
Proved in Lean, sorry-free: kappa3..kappa6 affine with explicit slopes; Markov-trace uniqueness `tau_ext`; shift invariance `tau_sh`; gap-1 factorisation `tau_up_mul_sh`; and `kap_affine` (QCltMarkovCumulantsAllOrders.lean): every classical cumulant of S_n is affine in n for n >= r-1, any TL MarkovTower. FMN Corollary 30 stated as a cited hypothesis (QCltBerryEsseenCited.lean).

STILL OPEN (do not close):
1. A classical random variable / spectral measure realising the Markov trace on S_n.
2. The uniform bound |kappa_r| <= N r^(r-2) (2D)^(r-1) A^r that FMN Corollary 30 needs.
3. Sharp threshold and closed-form slope for general r.

## 2026-11-29 later (PR #10327)
CLOSED in Lean: the tree-graph bound (`treeGraphBound`), so |kappa_r(S_n)| <= n r^(r-2) 24^(r-1) A^r is unconditional (`abs_kap_mom_le_fmn`). Spectral law of S_n built (`QCltMarkovSpectralMeasure`): Mathlib cumulants = kap, law exists iff spectral weights >= 0, level one settled. `lawS_kolmogorov_of_spectral`: O(1/sqrt n) Kolmogorov bound conditional only on FMN Cor 30 (cited) and hann/hpos at level n.
STILL OPEN: (1) hann/hpos for n >= 2 (needs finite-dim + star structure on TLFin; at eps = 1/delta this is Jones positivity); (2) sharp threshold and closed-form slope for general r; (3) FMN Cor 30 is cited, not proved.

## Update 2026-11-29 (PR #10402)
- Jones positivity proved on the spin chain (QCltMarkovJonesSymmetric / QCltMarkovJonesPositivity).
- `jones_kolmogorov_of_two_le`: for δ ≥ 2, ε = 1/δ, a probability law with moments τ_n(S_n^k) satisfies the 1/√n Kolmogorov bound, conditional only on cited FMN Cor 30. `hpos` discharged.
- Open: `hann` in TLFin (faithfulness), μ = lawS identification, δ = 2cos(π/k), FMN Cor 30 cited, sharp threshold / closed-form slope.

## Update 2026-11-29 (PR #10406)
- lawS identified with the spin-chain law (`lawS_eq_specMeasure_jones`, `lawS_eq_jones`); Λ-independence (`lawS_indep`); `lawS_kolmogorov_jones'`: under hann, lawS is a probability law with the 1/√n bound, conditional on FMN Cor 30.
- Next: δ = 2cos(π/k) positivity (owner card "Then A").

## Update 2026-11-29 (δ = 2cos(π/k))
- `jones_kolmogorov_root` (k ≥ 4): same 1/√n Kolmogorov bound at δ = 2cos(π/k), ε = 1/δ, via path rep on A_{k−1} (QCltMarkovJonesRoot*.lean). Conditional only on FMN Cor 30.
- Open: hann in TLFin (faithfulness), FMN Cor 30 cited, sharp threshold / closed-form slope. (Other δ ∈ (1,2): Jones trace not positive, no law expected.)

## Update 2026-11-29 (hann proved)
- `exists_ann_TLFin` / `lawS_kolmogorov_unconditional` (QCltMarkovJonesFaithful.lean): for δ = q + q⁻¹ ≥ 2, hann holds in TLFin (nondegenerate trace ⇒ spin chain injective); lawS Berry–Esseen depends only on FMN Cor 30.
- Open: FMN Cor 30 (cited), sharp threshold / closed-form slope.

## Update 2026-11-29 (sharp threshold)
- `kap_affine_sharp`: κ_r(S_n) affine for n ≥ ⌊r/2⌋ − 1; fails one step earlier for r = 4,5,6 (Lean), r ≤ 21 (exact probe tl_cumulant_sharp_threshold_probe.py).
- Slope c_r = Σ_{s ≤ ⌊r/2⌋} W_r(s) (window sums); exact polynomials r ≤ 21 in probe.
- Conjecture C1 (r ≤ 20 verified): top even window a_k = k·T_{2k−1}/2^{k−1} (tangent numbers), i.e. EGF (1−δ⁻²)·u·tanh u, u = t/√2. C2 (odd windows) weaker fit. Not proved.
- Open: FMN Cor 30 (agent working on Esseen route); C1; sharpness for all r.

## Update 2026-11-29 (FMN replaced, weaker rate)
- QCltEsseen*.lean: fully proved Kolmogorov bound, no cited hypothesis: d_Kol ≤ 59·C0^{1/3} = c·n^{−1/6} for lawS (δ ≥ 2) and δ = 2cos(π/k). Constants nontrivial only for n ≳ 10^19.
- Open: sharp n^{−1/2} rate (needs Esseen 1/|t| smoothing, ~600–900 lines); C1 tangent-number conjecture; Tendsto lemma.

## Update 2026-11-29 (sharp rate proved)
- QCltEsseenSharp*.lean: Esseen smoothing inequality; d_Kol ≤ 15·C0 = O(n^{−1/2}) for lawS, Jones δ ≥ 2 and 2cos(π/k), no cited hypothesis. In FMN normalisation constant 120e³ ≈ 2410 vs FMN 76.36; FMNCorollary30 itself still cited (gap is in charFun estimate radius 2eDA, and local-MGF hypothesis).

## Update 2026-11-29 (C1: paper proof, partial Lean)
Paper proof (agent, not yet formalised), β = 1 − δ⁻², ε = 1/δ, pair word w on window 1..k, χ_i(w)=1 iff chords i, i+1 cross:
- (A) τ(X_w) = β ∏_{i<k}(β − χ_i) — via conditional expectations F_m (p y p = F(y) p, F(y p z) = θ yz), chord cut/remove expansion.
- (B) cum(w) = (−1)^{k−1} β ∏ χ_i — partition formula + exponential formula on a path.
- (C) W_{2k}(k) = (−1)^{k−1} β N_k, N_k = # crossing chains (Lean: topWindow_eq_pairWindow reduces to pair words).
- (D) N_k = k T_{2k−1}/2^{k−1} — random chords on circle, kernel min(x,y), alternating-volume E_{2k−1}/(2k−1)!. Exact check k ≤ 11 (tl_top_window_crossing_probe.py).
Lean gaps: conditional expectation on TLFin for (A); partition/Möbius formula for cum for (B); discrete bijection for (D). C2 not attempted.

## Update 2026-11-29 (C1 A–C in Lean)
- Proved: M_pair (A), cum_pair (B), topWindow_eq_crossChain (C): W_{2k}(k) = (−1)^{k−1} β N_k. (QCltMarkovTopWindowMoment/Cumulant.lean)
- Open: (D) N_k = k T_{2k−1}/2^{k−1} — paper proof is continuous (min-kernel); needs a discrete bijection/Entringer recursion. C2 not attempted.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-e1uf` -> `qou-dk7p`. The old parent `qou-e1uf` is a task; its parent `qou-dk7p` is the nearest epic. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

## 2026-12-03 — triage (dk7p dispatch)
Last touched 2026-11-29, and no open PR cites it. Child qou-4r7y is advanced in PR #10949: the cumulant series sums to log τ_n(e^{tS_n}) for |t| < 1/(24eA), uniformly in n, and (1/n)·log → the slope series Σ c_r t^r/r!. Still open: (D) N_k = k·T_{2k−1}/2^{k−1} (discrete bijection / Entringer recursion), C2 (odd windows), and FMN Cor 30 as stated (cited). (D) was not attempted this session. Keep in-progress. Do not close: C1/C2 are open conjectures.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:04:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed. Working on item (D): N_k = k·T_{2k−1}/2^{k−1} (tangent numbers), by a discrete chord-insertion recursion.

## 2026-12-22T16:32:47Z ("Complete the Standard Model and isotope results", round-5 lane F5)
(D) is proved: crossChain_tangent, 2^(k-1) N_k = k T_(2k-1) for every k >= 1 (TangentNumberChordRecursion.lean, CrossingChainTangentNumbers.lean, commit a124211726), so conjecture C1 is a theorem (topWindow_tangent). Still open: C2 (odd windows) and FMN Corollary 30 as stated (cited; a proved replacement exists). The PR waits on an owner card.

## 2026-12-22T16:47:03Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** conjecture C2 (odd windows), and FMN Corollary 30 as stated, which is cited.

## 2026-12-22T17:55:12Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Draft PR https://github.com/litlfred/qou/pull/17456 (issue #17455) carries the results at 81793316f7 (owner tapped "Open one PR", 2026-12-22T17:51Z). Merging waits on its own card.

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17456 merged 2026-12-22 (eight Lean results). What this item still needs is unchanged from the previous note.
