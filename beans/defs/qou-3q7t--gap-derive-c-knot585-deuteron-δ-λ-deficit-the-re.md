---
# qou-3q7t
$schema: bean/1.0.0
title: 'GAP (re-scoped 2026-12-05): derive A ≥ 3 binding in the connected channel of a split-multiplicative trace; C_knot retired as a target'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-01T23:41:01Z
updated_at: 2026-12-05T10:42:00Z
parent: qou-v2om
---

## 2026-08-02 (PR #4556) — single-factor / single-scale route REFUTED with the pinned weight

With the binding weight now pinned to the derived Wenzl y_λ (#4543), the clean cross-isotope test:
C_knot(D/T/³He/⁴He) = 5.85/4.44/3.29/9.31 → spread 2.83× → NON-UNIVERSAL.

RULED OUT (all 0-fit): (1) weight (#4543); (2) dimension — f^λ is already tightest (vs d_q 116×, none 122×); (3) any single scale — global scale leaves the spread invariant, C_knot/A and C_knot/(A-1) non-constant, log C/log A non-constant, and a deuteron-pinned 0-fit scale mispredicts T/³He/⁴He by +32/+78/−37% (≫ isospin ±8%). Parallel checks also ruled out 'simple known invariant' and showed C_knot(D) 5.85× ≈ [sgn-chirality-cancellation 2.23×, NOT scale-fixable] × [intrinsic 2.62×].

Lean (sorry-free): T,³He at the SAME H₉ need C_knot differing 35% → no level-only rescale g(n,q₀) closes both (mirror_cross_ne / no_level_only_closure). scope-(b) for that closure class.

STILL OPEN: a genuine per-knot Δ_λ magnitude derivation. SURVIVING DIRECTION: the residual lives in the per-knot χ^λ-magnitude / word content, above a chirality-cancellation floor — NOT reachable by any weight/dim/scale choice. The one non-circular opening remains the per-vertex seminormal eigenphase / q-Reeb Δθ_λ (E₀-options audit Candidate #1), which to date closes only differences, not absolute magnitude. Audit: docs/audits/2026-08-02-c-knot-nonuniversal-pinned-weight.md.

## 2026-08-02 (PR #4619) — NA-Stokes surface-term sector: tessellation-independent but archimedean-degenerate; the blocker is the fibre τ-transfer, NOT a missing discretization

Attacked the pincer (#4615 qou-prjo + #4617 qou-i4pz) claim that the whole deuteron deficit = the transverse Yekutieli surface term over the σ₁³ Seifert surface, blocked on a missing surface discretization. Findings (empirical probe + Mathlib-free Lean; nothing wired):

1. **NOT a missing discretization.** Seifert's genus-1 CW tessellation (2 disks + 3 bands, χ=−1, g=1, rankH1=2) is canonical (Lean `Sigma1CubedSeifertTessellation`, decide, exit 0), and the SnapPy octahedral triangulation already exists.
2. **Tessellation-INDEPENDENT (owner's make-or-break test): YES.** The per-cell-DOF-free surface state-sum (writhe-normalised Kauffman/Jones) is identical on TESS-A (σ₁³, 8 states) and TESS-B (R2-refined, 32 states) to 5e-51 — a topological invariant, no tunable DOF ⇒ not a fit. (`sigma1cubed-seifert-surface-term.witness.json`.)
3. **But it does NOT reproduce 5.853.** At archimedean q₀ the σ₁³ (torus-knot, Vol=0, pinched octahedron `PinchedOctahedronDegenerate.lean`) surface state-sum is degenerate (value/target = 0.136).
4. **Scalar/character channel is provably null.** The surface-ordering correction is a product of commutators; χ^λ = block trace annihilates it (`tr[A,B]=0`, confirmed 0 @ 40 dps). Unifies holonomy_perm (#4357) + torus-knot Vol=0 + mi-sw-abelianisation. scope-(b) exclusion of the "Δ_λ = surface-curvature character correction" class.
5. **Real blocker = fibre→archimedean τ-transfer** of the pinched WRT regular part (already documented, geometric-qdilog-lifted-amplitude "SHARPENED WALL"; infra beans bwse/qou-nalu/qou-d7lh) — NOT surface discretization.
6. **Structurally-distinct Δ_λ candidate named (not computed, not a fit):** eigenphase-weighted per-block charge Σ_i θ_i^λ ⟨λ,i|[a₁,b₁]|λ,i⟩ of the handle commutator — naturally mixed-sign / sum-to-zero (matches PROBE-4 chirality req that KL-positivity can't supply), distinct from the six failed ansätze. Needs the H₁-handle holonomies inside the H₆ interface braid (H₂ trefoil is abelian ⇒ degenerate) — NOT in corpus. That identification is the honest next datum. Audit: docs/audits/2026-08-02-sigma1cubed-seifert-surface-term-trace-cyclicity-prune.md.

SUPERSESSION NOTE (added when #4619 was merged, 2026-08-25). Item 6 above names the
eigenphase-weighted per-block charge as a structurally-distinct Δ_λ candidate. The
2026-08-21 entry immediately below closes that channel for ABSOLUTE magnitude:
`qreeb_eigenphase_compactness_probe.py` measures every rotational block (dim ≥ 2) as
compact, so the eigenphase channel is bounded and cannot supply a scale. Item 6's
specific object — the handle-commutator charge inside the H₆ interface braid — was
never computed, so it is not individually refuted; but it inherits the boundedness
argument unless it is shown to live outside the rotational blocks. Read items 1–5 as
standing and item 6 as needing that check first.

## 2026-08-21 (PR #5406) — the recorded figures were CONVENTION-C-STALE, and the 59× spread is a coordinate artifact

TWO CORRECTIONS to the 2026-08-02 entry above, both 0-fit (convention D, proton pin, mpmath 50 dps).

(1) STALE FIGURES. The 5.85/4.44/3.29/9.31 → spread 2.83× recorded above is CONVENTION-C. The producer was refreshed to canonical convention D on 2026-08-11 (70d1ade383, bean qou-4jut); the committed witness reads C_knot(D/T/3He/4He) = 6.0679/6.7061/4.9054/290.007 → spread 59.12×, mirror ratio 1.35 → 1.3671. Do NOT quote 2.83× or 'C_knot ≈ 5.85' (including this bean's own TITLE, which names 5.85). Every VERDICT above survives and strengthens; only the magnitudes moved. Audit doc corrected with a banner in the same PR.

(2) THE 59× IS ILL-CONDITIONED. S(K) = Σ_λ t_λ is ALTERNATING, so |S| can sit far below the scale of its summands. Cancellation ratio κ(K) = |S|/Σ_λ|t_λ| is the reciprocal condition number under per-block relative perturbation (‖δ‖_∞ ≤ ε ⇒ |S′−S| ≤ ε·Σ|t| = (ε/κ)|S|; ε = κ drives S to 0 and C_knot to +∞). Measured: κ = 0.2911 (D) / 0.4137 (T) / 0.2944 (3He) / 0.0079548 (4He). 4He sits on a 126× near-cancellation, its largest single block term 52× the whole signed sum — a 0.8% per-block correction moves C_knot(4He) anywhere, sign included. Corroborated independently: threerow_4he_completion_probe.py (qou-prjo) already records a 4He sign change in q for the ℓ(λ)≥3 stratum of the same object; a sign change is a zero, hence κ=0 on the physical interval. Historical check: under the C→D migration |S| moved 3.5/34/33/96.8% for D/T/3He/4He — a ~24% per-term perturbation amplified by 1/κ≈126 reproduces the 96.8%, no 4He-specific mechanism needed.

RE-SCOPED TARGET. In per-block coordinates δ_min^∞ = |B_AME/m_e − S|/Σ|t| (minimum sup-norm relative per-block correction reaching the target) = 1.475/2.361/1.150/2.299 → spread 2.05×, not 59×. This does NOT rescue universality (δ_min is a LOWER BOUND on the missing structure; equal δ_min does not mean equal correction DIRECTION) and does NOT weaken the Lean mirror-pair exclusion no_level_only_closure (T and 3He are both well-conditioned, κ ≈ 0.29–0.41). What it says: the missing per-block magnitude is an ORDER-UNITY relative correction uniformly across all four isotopes. 'Derive C_knot ≈ 6' and 'derive C_knot ≈ 290' are the SAME SIZE of problem in per-block coordinates; reading 59× as '4He is qualitatively harder' is reading a coordinate artifact.

scope-(a) only — a correction to the INTERPRETATION of the spread, resting on the triangle inequality |Σt| ≤ Σ|t| plus the measured κ. No structural exclusion asserted, no ansatz proposed, nothing wired, B_AME used only as a diagnostic ratio (never inverted into a weight). Δ_λ MAGNITUDE STILL OPEN. Probe: computations/deltalambda/c_knot_cancellation_conditioning_probe.py.

## 2026-08-21 (PR #5406, cont.) — the 'SURVIVING DIRECTION' named above is SUPERSEDED

The entry above (and the 2026-08-02 audit) ends by naming the per-vertex q-Reeb eigenphase Δθ_λ (E₀-options Candidate #1) as 'the one non-circular opening', closing only differences to date. That is no longer accurate. qreeb_eigenphase_compactness_probe.py (bean qou-0g4z, audit docs/audits/2026-08-02-qreeb-eigenphase-compactness.md — landed the SAME DAY as the C_knot audit, which is why neither cites the other) measured |χ_λ/f^λ| block by block, 0-fit, reads_B_AME=false, and found: in every binding knot the ONLY block with |χ/d| > 1 is the trivial 1-dim rep (n) — character q^w, a pure writhe scaling with no mixing and hence no rotation angle at all. Every genuinely-rotational block (dim ≥ 2, where θ_λ = arccos(χ_λ/f^λ) is defined) is COMPACT. So the eigenphase channel is BOUNDED and cannot supply an absolute scale, and the sole unbounded channel q^w is already a summand of the master formula. The difference-only behaviour has a STRUCTURAL REASON (boundedness), not merely a failed search. scope-(a) for that construction; covers D/T/³He, with ⁴He falsified separately (docs/audits/2026-06-24-he4-qreeb-phase-falsification.md).

ADDED HERE: the blocks that actually DOMINATE the master sum are the compact ones, in every isotope — max|t_λ| sits at (5,1)/(6,3)/(6,3)/(8,4), all two-row, all dim ≥ 2, never the trivial rep. So the §2 near-cancellation is a compact-block phenomenon and the one unbounded channel contributes a minority share. The two results point the same way rather than merely coexisting.

WHAT IS ACTUALLY LEFT. The VALUE Δ_λ = (−1)^{n(λ)}·dim V_λ is proved sorry-free general-n and is untouched. Per-block weights are excluded as a class (six failed ansätze + no per-block weight converts intensive → extensive, cap exchangeDet_pow_two_le_four) — and the δ_min measurement agrees, the required correction being order-unity, i.e. not a refinement of the block weights but a comparably-sized separate object. The eigenphase opening is now closed for absolute magnitude. The honest remaining shape is the one AGENTS.md already names and which this session does NOT improve on: a separate, super-pairwise, ADDITIVE EXTENSIVE term. Two things would move it, neither attempted: (i) GAP-A-1 — fix the binding operator K(𝔥) ∈ H_{3A}(q₀) by substrate-only SDP and read its block content directly, bypassing any χ^λ → M_λ rule (E₀-options Candidate #2, multi-week); (ii) an absolute per-block energy normalization, which is a NEW SUBSTRATE AXIOM — the E₀-options audit already flags that if every candidate collapses to difference-only then Subgoal-1 is unreachable without one, and qou-0g4z is one more collapse of exactly that kind.

METHODOLOGICAL: any future cross-isotope diagnostic on this axis should report κ alongside the ratio. A spread computed across points of wildly differing κ compares one ill-conditioned measurement against three well-conditioned ones, and the resulting number is not a property of the physics.

NOTE ON THIS BEAN'S TITLE: it still names 'C_knot=5.85', a convention-C value; the convention-D deuteron figure is 6.0679. Not retitled here because that renames the file and siblings may reference it — flagged instead. Full write-up: docs/audits/2026-08-21-c-knot-conditioning-and-stale-convention.md.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-21 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 76 Progress (2026-11-17T12:02:46Z)
- Advanced in PR `litlfred/qou#8337` (branch `feat/round76-torusmass-pinchoct-gramsig-motivic-spectrahedral-43c1`, head `df1ab810bdd422f72dc74878dc341f5f55564271`).

Claimed 2026-11-23 by claude/w4-colour-reconn-stokes-aomega-20261123 (Worker 16, session ): formalizing ColourReconnectionStokesAssembly.lean + 80-dps probe w4_colour_reconn_stokes_aomega.


## W4 Progress 2026-11-23 (Worker 16 — PR litlfred/qou#9221, Issue litlfred/qou#9220, head cc9bf82aa8b)
- Formalized the figure-eight ($4_1$) algebraic origin of the Stokes constant $A_\omega = 3$ and Neumann–Zagier cusp-modulus jet in `QOU/Nuclear/ColourReconnectionStokesAssembly.lean` (`0 sorry`, `0 custom axioms`, §7c generic):
  - `eisenstein_minimal_poly`, `two_tetrahedra_gluing_variety_degree`, `three_flat_connections_card` (exact rank-3 flat-connection saddle multiplicity), `aPolyFourOne_degree_and_meridian_one` (degree-3 $L$-span of CCGLS & GK $A$-polynomials), and `aPoly_nz_cusp_jet` ($\delta_Y = -3\delta_X - \delta_X^2 \implies \tau^2 = -3$ and $3v_3 = \tau$).
  - `ggm_stokes_symmetry_three` & `ggm_discharges_symmetryConstant_and_imV41`: proves over `[CommRing R]` that GGM's cusp Wronskian sandwich $\tilde{S}(W) = A_{\mathrm{GGM}} W B_{\mathrm{GGM}} W^T C_{\mathrm{GGM}}$ satisfies $\tilde{S}_{01}(W) + \tilde{S}_{10}(W) = 3 \tilde{S}_{00}(W)$ for **every** $2\times 2$ matrix $W$ and evaluates at $W_{-1}(0) = \begin{pmatrix}0&-2\\1&1\end{pmatrix}$ to $2\begin{pmatrix}1&3\\0&1\end{pmatrix}$.
- Pre-registered 80-dps witness `computations/probes/w4_colour_reconn_stokes_aomega/w4_colour_reconn_stokes_aomega_probe.witness.json` (`q0Anchor = "proton"`):
  - Certifies GGM Stokes series through $q^{40}$ and at substrate $q_{\mathrm{sub}} = q_0^{-1} \approx 0.900918$ (`ORD_SUB = 1600`): $R_1 = S^+_{12} \approx 1.58516$, $R_2 = S^+_{12}/S^+_{11} \approx 3.70673$, $R_3 = (S^+_{12}+S^+_{21})/S^+_{11} = 3$ to $8.82 \times 10^{-74}$; at $A_\omega = 3$ the T5 pure-boost cap lifts to $0.014143 > S_\mu = 0.009683$ (while $\vartheta_K$ in `qou-qnnq` and the per-block $\ell^1$ ceiling remain open).
  - Records both legacy Convention-C `C_knot(D) = 5.85` and canonical Convention-D `C_knot = 6.0679 / 6.7061 / 4.9054 / 290.007` alongside $\kappa = 0.2911 / 0.4137 / 0.2944 / 0.007955$, and evaluates the additive $6q/9q/12q$ Schur-complement colour-reconnection carrier (`G2__V2` in $E_{\mathrm{osc}}(q_0)$ chart gives $2.2648\;\mathrm{MeV}$ at ${}^2\mathrm{H}$ vs CODATA $2.2246\;\mathrm{MeV}$, $+1.81\%$; in $E_0(q_0)$ chart $0.2244\;\mathrm{MeV}$).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-05 — re-scoped (PR litlfred/qou#11669, merged)
The master functional Φ = Σ_λ y_λ (−1)^{n(λ)} f^λ χ^λ is not split-multiplicative: Lean `QOU/MassTheory/DeuteronDescentSplit.lean` `masterPhi_not_split_multiplicative` (N₆(4) = −3023 ≠ N₃(4)² = 25). Free pair Φ/product: D 0.1765, T −2.11, ³He −2.22, ⁴He −2.09; the Markov trace gives exactly 1. Convention D Wenzl parameter Q^r = q⁴ (r = 2). So C_knot = B/(m_e|S|) divides by a quantity that does not reduce to the free pair; retired as a target (kept here for the record). The deuteron has a derived connected-channel row (#11448). New scope: A ≥ 3 binding in the connected channel of a split-multiplicative trace. Re-scope under Carl's standing pick (recommended option, card in thread "Close the deuteron deficit and descent split"). Audit: docs/audits/2026-12-05-deuteron-descent-split-and-split-channel.md.

## 2026-12-05 — PR #11772 (issue #11771)
Connected channel of tr_D on the torus word c^(A+1) with scale E+(A), rule preregistered. A ≤ 4 is close (³H −12.4 %, ³He −3.8 %, ⁴He −0.36 %). A = 5 overbinds 4.6× and A = 6 overbinds 20×, so this is a scope-(a) negative. The result depends strongly on which word is used, and the trace does not tell protons from neutrons. A revival needs a word whose connected trace saturates in A, with the rule fixed before comparing. Audit: docs/audits/2026-12-05-a3-connected-channel.md. (Appended for the owning thread, which cannot push to the beans branch.)

## 2026-12-05 — Pauli/Wigner SU(4) cap (PR #11828, issue #11815)

Preregistered Pauli/Wigner SU(4) cap (Young blocks with λ₁ ≤ 4) on the #11772 connected channel. A = 5, 6 come out unbound (−51.8, −4.5 MeV): scope-(a) negative. At every A = 2..6 the one-row symmetric block is positive and all others negative, so the #11772 runaway is binding in a Pauli-forbidden channel. Next: a rule fixed before comparing. Audit: docs/audits/2026-12-05-a3-pauli-column-cap.md. Status stays todo.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
