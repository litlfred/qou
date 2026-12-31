---
# qou-pa7n
$schema: bean/1.0.0
title: 'GAP: q-NS Part A needs a modal model of the actual nonlinearity (triads + Parseval) to be stated non-vacuously'
status: todo
type: task
priority: normal
tags:
    - needs-owner
created_at: 2026-11-27T18:05:00Z
updated_at: 2026-12-31T15:44:25Z
parent: qou-a3n3
targets:
    - 'conj:regularity-breakdown'
---

After the owner weakened property 3 of `thm:q-ns-wellposedness` (2026-11-27, card "Weaken decay clause, keep Part A"), the modal law in `QNsWellposednessContext` reads `d/dt|v̂_k| ≤ −ν_q[k]_q²|v̂_k| + T_k` with `T_k` free data.

**What was attempted.** Stating Part A of `conj:regularity-breakdown` as a primary-conjecture class over that context, with substrate-fixed data.

**Why it fails.** The class links neither the amplitudes `|v̂_k|` to the energy (no Parseval field) nor `T_k` to a triad nonlinearity. `junkContext` (`QOU/FluidDynamics/q_ns_enstrophy_order_parameter.lean`) satisfies every field with datum `δ_{k,1}` and has unbounded enstrophy as `q → 1⁺` (`partA_trivial_over_weakened_class`, sorry-free). So Part A over this class is trivially true.

**What a non-vacuous carrier needs.**
- Parseval: `‖v‖² = Σ_k |v̂_k|²`.
- `T_k` given by a triad sum with Biot–Savart structure, conserving energy in total (`Σ_k` of the energy transfer `= 0`).
- Infinitely many modes. On a finite complex (DEC model, PR #9434) the enstrophy is at most `λ_max·E` with `λ_max` bounded as `q → 1⁺`, so Part A fails on every finite truncation.

**Next honest step.** Formalise a modal q-NS model with those three properties (or the DEC model with a mode-count parameter `N` and a limit `N → ∞`), then state Part A over it as a content-bearing class with no instance.

Stays open (rule 13a): its subject is an open conjecture.

## 2026-11-27 progress (owner picks: "Modal triad model + Parseval" and "the DEC to infinity"; PR #9537)

- `q_ns_modal_triad.lean` (sorry-free). The modes are SU_q(2) Peter–Weyl labels and the triads follow the generic-q fusion rule. `TriadCoeff` couplings are supported on fusion triads and conserve the Parseval energy triad by triad. Proved: Galerkin energy conservation, support growth (modes `≤ m` feed only modes `≤ 2m`), and `dE/dt = −2νΩ`. `partA_fails_on_truncation` (scope (b)) gives `sup_t Ω ≤ [N]_{q0}²·E(0)` on every truncation to modes `≤ N`, for every coefficient system and every `ν ≥ 0`. Non-vacuity: `kraichnan` and `singleMode`.
- `q_ns_dec_refinement.lean` (sorry-free). Given an enstrophy-skew advection (hypothesis `hens`, the 2D property), the enstrophy of the 2-complex DEC model is nonincreasing at every resolution and every `ν ≥ 0`. So mesh refinement of a 2D model cannot carry Part A.
- Audit: `docs/audits/2026-11-27-qns-part-a-triad-model-and-dec-refinement.md`.

**Still open.** Part A needs infinitely many modes, and in the DEC picture it needs three dimensions. The missing pieces are the q-Clebsch–Gordan coefficients of `μ∘(v⊗∇_q v)` and a 3-complex DEC model (gap bean `qou-q3dc`). Do not close: Part A is an open conjecture.

## 2026-11-27T20:41:00Z — triad front (thread "Part A of conj:regularity-breakdown"), PR #9681

- Property 3 vs anomaly: already settled by 9a8e9d9 (owner card "Weaken decay clause, keep Part A"). Property 3 is now a modal balance with transfer T_k, so it does not forbid an anomaly. Property 2 (the energy inequality) does not forbid one either.
- On the block K[ζ]: the X₊X₋ pair budget term is 2νq² times the energy rate of u̇ = −νLu, h(u·Lu) ≥ 0, and that flow dissipates (q_ns_block_viscous_dissipation.lean).
- A candidate triad coupling: X₊ζ^{j+1}·X₋ζ^{k+1} = [j+1]_{q²}[k+1]_{q²}(q ζ^{j+k+1} + q² ζ^{j+k+2}). That is forward-only in ζ-degree, with coefficients ≥ (j+1)(k+1) for q ≥ 1 (q_ns_block_pair_cascade.lean). Sorry-free.
- Still open: (i) that this pair product is the q-NS advection (no ∇_q on O_q(SU(2))); (ii) the coefficients in the little q-Jacobi basis; (iii) a transfer lower bound along a solution; (iv) Part A. This bean stays open.

2026-11-28: surreal reading formalised (PR #9986, q_ns_qlegendre_surreal_band.lean): for q-1 infinitesimal, Rc q s >= (s+1)^2/32 for every s : N, so no standard mode decouples; the band cutoff sits at an infinite index ~log(1/delta)/delta, needing hypernatural indices (open). Chapter intro status account #9977, placeholder relabels #9980. Part A itself stays open.

2026-11-28: band edge formalised (PR #9992, q_ns_qlegendre_band_edge.lean): in z = P^{s+1}, 1/(16384(dz)^2) <= Rcz <= 256/(dz)^2, so coupling infinitesimal iff delta*z infinite; edge at z~1/delta. #9977/#9980/#9986 merged. Open: energy reaching the edge; Part A itself.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-innq` -> `qou-a3n3`. The old parent `qou-innq` is a task; its parent `qou-a3n3` is the nearest epic. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

2026-12-04: one-link transfer vs dissipation (PR #11301, q_ns_qlegendre_link_flux.lean, sorry-free). rho=Rc/(nu*lam_{s+2})^2 with two-sided bounds; rho infinitesimal iff u infinite (viscous), infinite iff u infinitesimal (inertial). Reading: viscous cut-off s~1/delta precedes coupling edge s~log(1/delta)/delta. Model on one link; Part A stays OPEN (no lower bound on inertial-range enstrophy).

2026-12-04: dissipation window (PR #11338, q_ns_qlegendre_dissipation_window.lean, sorry-free). nu*lambda <= 4u(u+delta)/delta and >= u(u+delta)/(12 delta(1+u)). Finite energy on modes with u(u+delta)/delta uniformly infinitesimal carries infinitesimal dissipation; so saturation (alpha=1, D non-infinitesimal) needs energy at deep modes. Reading: window delta^{-1/2} <~ m <~ delta^{-1}. Part A OPEN: moving energy into the window needs chain dynamics.

2026-12-04: PR #11356. Scales now PROVED in Lean (q_ns_qlegendre_scales, no logs): window n^2 delta/24 <= nu*lambda <= 24 n^2 delta; rho_s of exact order ((s+1)delta)^-2; coupling of order one exactly while delta*2^k is (s+1 ~ k/delta). Chain model (q_ns_chain_cut_flux): cut balance, one-way flux for nonnegative transfers, non-infinitesimal shallow loss forces non-infinitesimal flux into the window. Part A OPEN: shallow loss and transfer signs along a solution unproved.

2026-12-04: PR #11367 eigenvalue cut (q_ns_eigenvalue_cut.lean, sorry-free). Role coeff lambda_k-lambda_m-lambda_n (#11364): at most one gainer per triad, top by eigenvalue and by index; deep never feeds shallow gains across any eigenvalue cut; gain forces m^2+n^2<576k^2 (kdelta<=1/2). Assumes triple products >=0 (numerical only). Gamma is dissipative budget, not advection. Part A OPEN.

2026-12-04: PR #11378 audit. Blocking lemma for the eigenvalue-cut gain rule: h(p_k p_m p_n) >= 0 (nonnegative linearisation of zeta-monic little q-Legendre). Exact-rational check: 0/146 negative zeta-monic (55/146 negative x-monic); corpus jacobiPoly is positive multiple of zeta-monic for q^2>1. Askey criterion fails (negative diagonal coeffs). Proof route = q-CG tensor decomposition (Koornwinder), not in corpus. Part A OPEN.

2026-12-05: Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXjBQcQJrJoT1VgmehzErSi): Part A uses Temam skew form B̃ beside corpus B (def unchanged). PR #11727 q_ns_skew_advection.lean sorry-free: B̃ conserves energy at every q, = B when B skew, modal couplings pairwise skew (feeds ofTransportSkew). Next: C̃ on Peter–Weyl modes. Part A OPEN.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

Status note; Part A stays OPEN. New on main since the last note: PR #13444 (commit 5dbe82adbe, 2026-12-11), QOU/FluidDynamics/q_ns_skew_block_coupling.lean: the Temam skew advection B̃ block by block on O_q(SU(2)). The C̃ couplings on Peter–Weyl modes and the triple-product sign lemma remain open.
