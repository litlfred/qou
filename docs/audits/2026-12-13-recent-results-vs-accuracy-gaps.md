# Which results of 2026-12-11 to 2026-12-13 give a new attack on accuracy

**Date:** 2026-12-13. **Scope (a):** survey and ranking only. Nothing wired, no number changed, no Lean, no Conditional row. Every candidate below is a proposal for a preregistered test; none is a result. Measured values appear only as the current error of a scored row (the comparison boundary); none enters a derivation or a proof.

**Question (owner, 2026-12-13 15:05Z):** *"do any of the results last two days let us attack accuracy of mass, binding, decay (alpha, beta), color lines?"*

**Short answer.** Yes, five of them give a concrete attack that is not already on the record, and two of those use only engines and Lean that already exist. Most of the 559 PRs opened in the window are infrastructure (strangler, float64 drains, base ring, chain splits) or Standard Model bookkeeping (SM-36 rows, N table), which do not touch a scored accuracy row. Several accuracy probes in the window are negatives that close routes; they are listed in §4 so nobody repeats them.

## 1. Method

1. Listed every PR created 2026-12-11 to 2026-12-13 (`gh api search/issues`, 559 PRs) and read the body of 95 whose title touches a scored observable or a structure that a scored observable uses.
2. Took the current error of each target from [`ACCURACY.md`](../../ACCURACY.md) (Key results, §1b, §1c, §2, §5.1) and the split of each error from [`2026-12-04-error-attribution.md`](2026-12-04-error-attribution.md).
3. For each result asked: does it supply an object (an exact identity, an engine, a Lean lemma, a count) that a derivation of a missing term could use, and which scored error would that term move?
4. Ranked by tractability (what exists already, how many steps, how much selection risk) times reach (how many scored rows move).

**Literature first.** Each attack names the textbook comparison it would have to agree with. These are comparison only and supply no coefficient: Mayer cluster expansion (Ursell 1927; Mayer 1937) for §3.1; Wigner 1937 and Bohr–Mottelson–Pines 1958 for §3.3; Hückel 1931, Kuhn 1948 and the bond-alternation gap (Peierls 1955; Longuet-Higgins and Salem 1959) for §3.6; Bethe 1947, Eides–Grotch–Shelyuto 2001 and Jentschura–Mohr 2005 for §3.7. The coordinator's brief also named "Kesten fusion gap", "Medina-Revoy" and "inverse problem"; no PR in the window carries those words in title or body (searched), so they are not covered here.

## 2. The targets and their current errors

| Target | Scored error now | Where the error sits (error attribution) |
|---|---|---|
| Nuclear binding, 2548 nuclei | production `arm_4` median `0.556 %`; tetrahedral arm mean `5.84 %` | strong part 97–98 % of squared error; per-contact deficit ratio `R = 1.093, 1.080, 1.051, 1.026` by band (#13745), not flat |
| Light nuclei | ²H `+28.6 %` / `-48.8 %` (two arms), ³H `-26.9 %`, ⁴He `-69.0 %` (production trace, #13873) | missing many-body (cycle) term; deuteron exchange-sign reading |
| Composite β⁻ Q, 1009 | median `9.63 %` production; `71–301 %` by band on the ruled-law table | binding difference 91–99 %; asymmetry band `0.2 ≤ I < 0.3` carries 71 % of squared error, odd–odd 39 % (#13772) |
| Free neutron Q_β, Δm_np | `-2.20 %`, `-1.33 %` | second order in q − 1; first order is right (#13707) |
| Derived Q_α, 1051 | median `18.44 %` production | parent–daughter binding difference 98–99 %; top quarter of nuclides carries 74 % of the worsening (#13770) |
| α half-lives at measured Q | `0.076` dex median (24 decades, Conditional) | not a derived-Q row |
| Atomic lines (H, D, T, He⁺) | Rydberg Form C `0.043 ppb`; lines limited by QED terms (#14119) | Lamb shift; QOU has no self-energy loop (#13809) |
| Molecular colour (polyene HOMO–LUMO) | not scored; witness shows ethylene `0.9 %`, `31 %` at N = 11 (#13850) | Hückel-type gap closure |

## 3. Attacks, ranked

### 3.1 Rank 1. The strong deficit as the first connected cluster term

**Results used.** #14068 (connected h-order: the connected part of a product of generator departures has h-order at least the number of vertices, with equality iff the leading symbols multiply to a nonzero element of ℤ[S_n]; 32 B₃ pairs vanish exactly); #14122 (T_w basis over ℤ[h] for every σ² = aσ + b, and the h-order bridge, owner option A); #14113 (exact central idempotent of the (2,1) block of H₃(q), ring-first); #13745 (the deficit is a per-contact multiplicative ratio declining with A, and the only corpus candidate with the right decline is C2, the triangle-to-edge count exponent).

**Attack.** Write the per-contact correction as a cluster sum, one term per connected k-vertex cycle through the contact. #14068 fixes the order of each term (h^k at the leading symbol) and its coefficient is the leading-symbol product, computable exactly over ℤ[h] with #14122. The A-decline comes from the number of triangles (and tetrahedra) per edge on the FCC core, which C2 already matched in shape. So the size is fixed by algebra and the shape by counting, and neither is chosen against AME.

**Why it is plausible, and the hazard.** h = q₀ − q₀⁻¹ = 0.209, so h² = 0.0437: the first connected correction is naturally a few percent, the size of `R − 1`. This is a statement about the natural size of the term, not a match: a constant 1 + h² cannot be the answer because R declines with A, and #13746 already showed that 1 + y^k candidates land in a window too wide to discriminate. The preregistration must fix the coefficient from the leading-symbol product before any comparison, and score only the A-shape and the level together.

**Moves.** Binding (tetrahedral mean `5.84 %`; #13745's diagnostic factor takes it to `3.15 %`), and through the binding difference Q_α and composite Q_β⁻. Comparison: Mayer–Ursell cluster expansion.

**Tractability: high.** Every engine exists. Work: one preregistration, one exact probe (leading symbols of the cup-cap bond word e = q − σ on triangle and tetrahedron graphs), one count of cycles per edge on the production core. Bean: `qou-h1e0` / `qou-brng` line of work (strong deficit, ACCURACY §5.1 row 1).

### 3.2 Rank 2. First non-tree light nuclei: ⁴He and ⁶Li with the cycle term

**Results used.** #13472 (cup-cap cycle term, exact in ℚ(q): trees are additive, `k ln[2]_q`; the triangle with cells depends only on the middle nucleon); #13893 (the framed trace is word-blind on every tree bond graph, so it can only change a value on a graph with a cycle); #13807 (sparse two-row Markov trace: dim² per letter, A = 5 and A = 6 feasible at 15 and 18 strands, agreement with the dense engine to 1e-90).

**Attack.** All chain words with A ≤ 7 are trees, which is why both the raw and framed columns miss ⁴He by about 69 %. ⁴He is the first nucleus whose natural bond graph (K₄, the tetrahedron) has cycles. Evaluate the ruled bond word on K₄ at 12 strands with the cycle term of #13472, and ⁶Li on its cycle graph at 18 strands with #13807. This is the first time the pipeline can see a many-body term on a light nucleus at all.

**Moves.** ⁴He (`-69.0 %`), ⁶Li, ³H/³He (triangle), and the A ≤ 4 chains of §5.1 row 7. The ⁴He error is only 1–2 % of the Q_α error budget, so this does not move Q_α directly; it tests the cluster term of §3.1 where it is largest.

**Tractability: high.** Engines exist; the choice of bond graph per nucleus is the one premise and must be stated (K₄ for ⁴He follows the FCC tetrahedral core already in production). Selection hazard: do not pick the graph by its result.

### 3.3 Rank 3. Asymmetry from a quantum Haar average of the edge weight

**Results used.** #14010 (Haar values on O_q(SU(2)), h(α^k δ^k) = 1/S_k, Lean, with instance); #14022 (exact weight-0 invariance on O_q(SL_n), n = 2, 3, 4); #13901 (exact jets of the SU(3) Haar weights: dim_q and the normalisation have only even ħ jets). Owner ruling 2026-12-11: the edge weight is the unpolarised mean over physical contact states.

**Attack.** The ruled edge weight is an average over contact states. So far every arm took that average classically (counting states). With exact quantum Haar values on O_q(SU(2)) and O_q(SU(4)), the unpolarised mean becomes a Haar integral, which weights the like and unlike channels differently at q ≠ 1. The test is whether the q-deformed average supplies the missing asymmetry curvature g(A) (#13724 demands 85, 80, 55, 32 E₀ at A = 28, 65, 120, 200, not constant) and its A-shape, with no new parameter. The even-jet result of #13901 says the correction starts at order ħ², which again is a few percent.

**Moves.** Composite Q_β⁻ (the asymmetry band carries 71 % of the squared error), the symmetry part of binding, drip lines. Comparison: Wigner 1937 SU(4) supermultiplet energy.

**Tractability: medium.** The SU(2) case is ready; SU(4) needs the n = 4 Haar values beyond weight 0 (#14023 preregistered the (2,2) and (3,1) cases). Bean `qou-o16c`.

### 3.4 Rank 4. Deuteron: the unlike-pair share from the spin–isospin channel split

**Results used.** #13741 (on the ruled bond e = q − σ, moving the unlike share from 1/2 to 1 takes production ²H from `-48.8 %` to `+2.4 %`); #13746 (the deuteron cell is consistent only if the H₂ shape tracks spin, 0.08 %, isospin gives 67 % off; the map is not derived); #13407 (spin–isospin channel split of the like/pn edge classes, ring-first Lean, draft).

**Attack.** Derive the unlike share from #13407's channel split under the spin reading, instead of setting it. If the split gives 1 for the deuteron channel (S = 1, T = 0) and 1/2 for the mixed edge, the ²H improvement is derived; if not, the `+2.4 %` stays a choice.

**Moves.** ²H, the A ≤ 4 chains, §5.1 row 7. **Tractability: medium-high**, but the selection hazard is high: the share that fits is already known, so the preregistration must state the channel reading first. Needs the owner's call on re-scoring row 7 on e (#13741 left it open; default no change).

### 3.5 Rank 5. The free-neutron Q_β second-order gap on the (2,1) block

**Results used.** #14113 (hook idempotent K/(PP′) of H₃(q), central, ring-first); #13707 (the gap is second order in q − 1; first order, handedness +2, is right; ruled out: count/trace, EM vertex, associator, placement, shunts); #13554/#13572 (second-row skein readout V̂ = z·M₂₁ + M₂₂).

**Attack.** The nucleon is the pure (2,1) Borromean core. Project the n − p readout with K/(PP′) and compute its h² coefficient exactly. A second-order term that lives only on the (2,1) block was not among the excluded sources.

**Moves.** Q_β(n) `-2.20 %`, Δm_np `-1.33 %`, m_n, τ_n. **Tractability: medium.** Risk: the projection may reproduce the existing readout identically (then it is a clean negative).

### 3.6 Rank 6. Molecular colour: score the polyene gap

**Results used.** #13850 (preregistration; the polyene HOMO–LUMO series already exists in `organic_toolbox_95dps` and was never scored; its own reference values are unverified); #13854 (q-spiral bond-length rule, unit corrected to the Hartree length, #13884).

**Attack.** Score the existing series against verified absorption maxima and test whether the q-spiral bond-length alternation supplies the gap that a uniform chain misses at large N. This gives the first colour-line row.

**Tractability: high for the score, low for the closure.** The growing error with N is the classic failure of a uniform-chain model, so the score will at first be poor; the model content is the alternation term.

### 3.7 Rank 7. Atomic lines: a scored row, and the Lamb n⁻³ law

**Results used.** #14119 (H, D, T, He⁺ levels: integer ladder alone 4.4e-6; plus Dirac and recoil 8.2e-7; plus leading Lamb 4.3e-10; isotope ratios at the 1e-9 level; the Lamb splitting follows n⁻³ to 0.55 % on H I and 0.65 % on D I; the Bethe logarithm's integrand in a Lerch chart); #13809 (QOU has no self-energy loop or Bethe-log analogue).

**What it gives.** A line row could be scored now, but the QOU content is only α and R∞ (already `0.024` and `0.043 ppb`); the Dirac and Lamb pieces are out of model. So it would not be a test of QOU beyond the Rydberg row. The real attack is the analytic half of #14119: derive the n⁻³ law from the integer-square ladder (cusp identity |ψ_nS(0)|² ∝ n⁻³), and then ask what object supplies the Lamb prefactor. **Tractability: low** for the prefactor; the Bethe log has no known closed form.

### 3.8 Not ranked: weak-sector premises that do not move a Q value

#14098 (EM exponent a = 1/tr_rep(Q²), one premise left), #13780 (g_A = 5/4 + k h²/[2]² ties g_A to V_ud through one k), #13757–#13762 (weak parameter b) move g_A, V_ud and τ_n, not any of the five targets. #14098's a could be tested on the Δm_np EM insertion, but #13468 shows the EM term is not additive to the R2 cell, so this is low value.

## 4. Results in the window that close routes (do not repeat)

| PR | Route | Result |
|---|---|---|
| #14088 | Form C two-loop coefficient from a finite graph | Impossible (Lean): δ = ζ(3) − Li₃(q⁻²) has no second-order germ at q = 1; needs all-orders resummation (premise H-resum). α is already below the Rb–Cs spread, so no accuracy gain is available here. |
| #13776, #13726, #13827 | E₀ from a closure unit, a q-ring log, kinematic inertia | E₀ stays one choice (U-1); owner ruled "record negative". |
| #13743 | One scale for shell closures (KR(C)) | Fails at N = 28, 50, 82, 126. |
| #13722, #13724, #13819, #13825, #13839 | SU(4) Casimir for the isospin cusp; two-coupling g | 5–7 % gain only; g not constant; no candidate. |
| #13747–#13755, #13811 | Pairing shape and scale; one A^(1/3) surface factor | Negatives except a level near dim_q(27), which rests on selecting 27. |
| #13775, #13998 | Literature-sized Coulomb for A ≥ 5; Nolen–Schiffer room | Worse; no room at the corpus radius. |
| #13422–#13426, #13543 | Nuclear arms C1–C3, ΔN = 2 shell correction | Refuted or not converged; production stays arm_4. |
| #13794, #13851 | q-rotor and q-number vibrational ladders | Wrong sign or size. |

Standard Model and structural results in the window (#14078 vertex graph, #14083 Weyl alternants, #14065 Weinberg period, #14091 continuum limits, #14071 N table, #14112 gauge vertices, #14117 variational bicomplex) do not touch a scored accuracy row. #14068 and #14122 are used above only through their counting rule.

## 5. Recommendation

Rank 1 and Rank 2 together (one preregistration, two probes) are the best use of the next thread: they use only existing engines, they attack the largest error (the strong deficit), and they give the first many-body test on a light nucleus. Rank 3 is the best attack on β-decay. Ranks 4 and 5 are smaller and carry a known selection hazard. This is a judgement, not a finding.

## Addendum (2026-12-13, 21:47Z): alpha-word transparency, from PR #14208

Relayed by the Müger-centre thread. I have not re-run it; the figures are as reported in `docs/audits/2026-12-13-muger-centre-restriction-and-alpha-transparency.md` on PR #14208.

- The bonded closed alpha word is nearly transparent: delta(alpha, alpha) = 0.001-0.009 and delta(alpha, N) = 0.022-0.056.
- The preregistered |delta| < 0.05 test fails only in the negative-lift arm, at 0.052 and 0.056.
- Spin 0 is not the mechanism (p0 = 0.816 with no lift), and the free alpha word is far from transparent.

**Attack row (binding, inter-alpha term).** This is a partial structural reason why the inter-alpha binding term is small. Next step: F1, strand sharing as an independence polynomial, whose Mayer sign wall is preregistered in #14208 and has not been run. Scope (a) until F1 or a proved invariant settles it.
