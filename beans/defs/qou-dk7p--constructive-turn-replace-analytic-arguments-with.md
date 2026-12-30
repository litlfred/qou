---
# qou-dk7p
$schema: bean/1.0.0
title: Analytic / transcendental stratification
status: in-progress
type: epic
priority: high
tags:
    - constructive
created_at: 2026-11-27T14:50:12Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-stm0
targets:
    - 'def:mass-identity'
---

Owner request (Carl/litlfred, 2026-11-27, verbatim): "open thread to review QOU to move towards constructivist, less analyics based arguments. want a bean to track anything outstanding. give discussion of where still using anlutics and options to move to algebraic"

Tracking epic for replacing analytic arguments (limits, real/complex analysis, integrals, asymptotics, Classical.choose in definitions, Float) with constructive/algebraic ones (generic rings, Q(q), Laurent/Habiro, formal power series, h-adic, Hecke/TL, combinatorics). Nothing here is a ruling; each child waits on the owner's option pick (ASK-FIRST rule 2026-09-07), except Float removal (precision exemption).

Discussion doc (options numbered item.option): https://claude.ai/artifact/HSigAfgC55NiGZeB7KgkXd
Project thread: "Move QOU toward constructive algebraic arguments".

## Baseline (measured 2026-11-27 on main 6aaf7e77b, lean tree folio/quantum-observable-universe/lean, 2143 files / 438k lines)
- files mentioning R: 1157; C: 320; Tendsto: 59; interval integral: 69; tsum/Summable/HasSum: 52; Classical.choose/Exists.choose: 26; Float: 3.
- scripts/check-base-ring.ts --sweep folio/quantum-observable-universe: 1177/1264 pass, 87 warn, 800 hits (gratuitous R/C on algebraic side of the wall).
- Paper blocks with analytic language: mass-theory 214/878, quantum-observable-universes 92/338, appendix-surreals 79/123, fluid-dynamics 63/117, brings-surface 58/201, mass-endomorphism 50/139.
BASELINE: re-measure before quoting.

## Ranked items (children)
1. Goal #1 MI-integral via continuous KZ / Drinfeld-Kohno (qou-ywyq) -> discrete or formal h-adic KZ.
2. Mass as norm, binding as log (def:mass-identity, qou-2pnv) -> value in Q(q), norm/log only at comparison.
3. 87 base-ring warnings -> drain by chapter or ratchet.
4. Hyperbolic volume by real integrals (101 files) -> Bloch-group class / exact gluing variety.
5. Dilog/Stokes/Borel asymptotics (129 files) -> Habiro ring, formal series.
6. Moment problems / q-CLT (26 files) -> combinatorial moments (Touchard-Riordan, RSK).
7. Hyperreal/surreal transfer (10 files, hypr) -> h-adic inverse limits or Q((eps)).
8. Fluid dynamics q-NS (45 files) -> fence as analytic chapter, or q-difference lattice.
9. Classical.choose in model definitions; Float in 3 files.

Related: knot-volume thread (analytic squeeze), dilog-Bloch thread (algebraic Bloch group), observer-intent thread (h-adic).



## 2026-11-29 — batches S2 (#10286) and S2d (#10291) merged
S2b (#10292) still open; transcendental-boundary-baseline.json lists 316 modules. Items 1-9 still wait on owner options.

## 2026-11-30 — M_tower findings for the strangler (owner: "add to strangulation epic for cat R the findings... part of divided powers")
Owner, verbatim: *"categoical R is ***not*** real #'s"*, *"just comm ring"*. "cat R" = the ground commutative ring R of the transcription functor (an R-point of Spec ℤ[q^{±1}, (q−1)^{-1}, (q²+1)^{-1}], `QouUniversalInput R`, see appendix-formalisation-notes/commring-constructivist-trust-boundary), NOT ℝ and not Lawvere cuts. Cuts are only the evaluation layer.

Identities that hold over CommRing R (retarget onto QouUniversalInput R in progress, F8, branch claude/f8-commring-retarget; source: merged f8_lawvere_spectra.lean, #10519/#10524):
- Tower wraps E(σ₂xσ₂^{±1}) on H₂: eigenvectors 1, σ₁ − z; eigenvalues {1+hz, hz} and {1, 0} — elements of R, needing only (q²+1)^{-1}.
- (2,1) Hecke matrices have entries in ℤ[q^{±1}]; γγ letter V = σ₁σ₂⁻¹: tr V = −(1+h²), det 1, tr²−4 = (h²−1)(h²+3) — polynomials in h = q − q⁻¹.
- Eigenvalue as generator (owner: "restate like w/ q-divided powers"): λ = root of the MONIC X² + (1+h²)X + 1 (AdjoinRoot over R); λ-integers [n]_λ ∈ ℤ[h²] (Chebyshev recursion), so λ-divided powers xⁿ/[n]_λ! live in the divided-power (Hurwitz) ring; h_λ = λ − λ⁻¹ with h_λ² = t² − 4 ∈ R is the analogue of h; Kenyon's weight i·tan θ = (λ²−1)/(λ²+1) = h_λ/t — no square root, no field.
- Tower polylog as divided powers (F13, claude/mtower-f13-pfg, f13_pfg.lean): pexp E(x) = ∏_m(1+xq^{−1−2m}) = Σ_n (x/h)ⁿ/[n]_{q²}! (braided divided-power exponential, Rothe); E(qx)/E(x/q) = 1 + x; f = h·log E; the formal group of f is Ĝm pulled back along φ = E − 1 (Lean fgl_iff_pexp_mul, pexp_mul_iff_gm). Coefficients bar-invariant (c11 = 1/[2], c21 = −1/([2]²[3]), …).
- Colour measure Σ_k [k+1]/[2]^k = [2]² (F10g/F11c): a geometric-series identity, restatable as an identity of rational functions in R (now stated as HasSum — candidate for the strangler).
- Formal neighbourhood of q = 1: in ℚ((h)) (and ℚ(ω)[[h]]) V is a deformed 3-cycle, V³ = 1 + O(h²); tan θ ∈ ℚ(√3)[[h]] (F8 F1–F4).

Evaluation layer only (order facts, after R → K):
- Unit modulus ⟺ h² ≤ 1 ⟺ φ⁻¹ ≤ q ≤ φ (h_sq_le_one_iff_golden); certified at q₀ by rational probes.
- tan θ as a located cut by bisection: needs K ARCHIMEDEAN, not Coev (in a non-Archimedean order the squeeze fails).
- Coev push (owner, 2026-11-30, "do as recommend to push coev"): every [Coev E] use → explicit rate (a), finite resolution WithinResolution ε at σ_exp/100 (b), or a named exact-identity conjecture (c). F8, branch claude/coev-push-2026-11-30.

Transcendental-boundary items surfaced today (stay outside R): Faddeev's noncompact dilog / dual-nome corrections e^{−π²/ln q} (F3c, F10f), Kenyon/BdTR edge terms (Lobachevsky, elliptic) — all appear as evaluations of the R-valued pexp at complex fugacity.

## 2026-11-30 22:05Z — F8 declarations (PRs #10527 CommRing retarget, #10525 Coev push; both green, awaiting the owner's merge go)
- CommRing layer, QOU.MTower.F8.CommRingSpectra (#10527 @ 72ba04b71): wrap_plus, wrap_minus, zD, hecke₁, hecke₂, braid, S2_mul_inv, V_det, V_trace, V_cayley, disc_h, four_sub_disc, lam_sq, lam_mul_mu, hlam_sq, lamIntPoly, lamInt_spec, cayley_cleared, lamInt_balanced (λⁿ[n+1]_λ = qInt(λ²)(n+1): λ-divided powers are the corpus QDividedPowerFamily at q = λ², with no division by [n]_λ!), lamInt_two (λ = 1 fibre = classical HurwitzSeries). Cost of tan θ as an element: exactly Φ₁₂(q)⁻¹ (owner choice, not added).
- Coev push (#10525 @ 469a376ec, 5 modules + 20 dependants green): Cut.WithinResolution.abs_sub_le, convergesTo_of_located, braidObservable_withinResolution_of_located, braidObservable_unique_of_located, braidObservable_abs_sub_le, ewNvProton_cut_certified (conjunct 3 now finite-resolution). No theorem takes [Coev E]; Coev remains only as the hook for named exact-identity conjectures.

Progress update (post-merge, 2026-12-01): Strangler baseline cut in half from 303 -> 282 (#10725) -> 258 (#10735) -> 235 (#10736) -> 211 (#10738) -> 186 (#10740) -> 175 (#10739, c613e247981f) -> 150 (#10741, 3dfa11f37745; new 77 -> 75, gone 0).

Progress update (post-merge, 2026-12-01): PR #10742 (ab2c2ce13b27) closed qou-5ufw (3,544-line [CommRing k] / TruncQ N Sl2HeckeAndMassTrace.lean, 0 [Coev], + ChenMultiplicativeIntegralBridge split shrinking baseline 150 -> 149).

Progress update (post-merge, 2026-12-01): Batch W2c landed in PR #10743 (78887122bafe), shrinking transcendental-boundary baseline by -25 from 149 -> 124 (including ArchimedeanTraceBridge.lean; new 75, gone 0).

Progress update (post-merge, 2026-12-01): Batch W3b landed in PR #10746 (28b5327d8635), completing 100% of QOU/BraidsAndKnots/ (26 -> 0) and shrinking transcendental-boundary baseline from 124 -> 100 (plus -2 NEW 75 -> 73, outside boundary: 173, gone 0).

Progress update (post-merge, 2026-12-01): Batch W3e landed in PR #10747 (1f7da74faec9), sweeping QOU/MassTheory/ (10->0), QCalculus/PhiB* (8->0), and BraidKnotOctonion/ (5->0), shrinking baseline 100 -> 77 (outside boundary: 150, new 73, gone 0) and cutting community_to_qou cut_edges 14 -> 7.

Handover update (2026-12-01T19:46:51Z, Merge Steward S05 post-quota-reset @ origin/main 187c06657f8a): Transcendental-boundary baseline stands at 77 (outside boundary: 150, new 73, gone 0; cut_edges=7). Landed PR #10755 (187c06657f8a) syncing ACCURACY.md witness hash to unblock site rebuild; standing ready for Batch W3d (#10748), Batch W3c, Batch W3f, pexp/MTower, #10780, #10799, #10809, and H4Octet.

Progress update (post-merge, 2026-12-01T19:55:07Z): Batch W3d landed in PR #10748 (be7c96d621a8), completing QOU/Nuclear/ (18->0), QOU/Confinement/ (5->0), and ToricConicOpt/ (2->0), shrinking transcendental-boundary baseline from 77 -> 52 (outside boundary: 125, new 73, gone 0; cut_edges=7).

Handover update (2026-12-01T20:04:20Z): Landed PR #10780 (5f87e0666085, RTL.Pairs -> Diagrams); strangler baseline steady at 52 (outside boundary: 125, new 73, gone 0; cut_edges=7).

Progress update (post-merge, 2026-12-01T20:22:32Z): Batch S3 landed in PR #10810 (51f588bb0b1b — divided-power R-matrix 5-term pentagon, formal polylog/pexp ColourFidelity bridge, HabiroAdicCutAndHahnTransseriesError, QCltTouchardRiordanMarkovTower), dropping -20 outside-boundary files (125 -> 105: baseline 52 -> 50, NEW 73 -> 55 across MTower 16->1 & QCalculus/BraidKnot 3->0, gone 0).

Progress update (post-merge, 2026-12-01T20:35:50Z): Batch W3c landed in PR #10811 (19f5af417ee2), completing 100% of MathlibExt/* (27 -> 0 remaining) and shrinking transcendental-boundary baseline by -27 from 50 -> 23 (outside boundary: 78, new 55, gone 0).


- **2026-12-01T20:43Z (`merge-steward`):** Landed **`PR #10812`** (`Batch W3f`, `dba88c46bfa9` -> `52c79192a1c2` -> **`fc9a93a32f82f26c38053b4747c849adb5ab8ea6`**). Reconciled `QOU.lean` + set-intersected `docs/audits/transcendental-boundary-baseline.json` (`23 ∩ 27 = 0` -> `"modules": {}`), completing **100% elimination of all 377 baseline entries (`baseline: 0`)**! Remaining outside-boundary count: `55` post-Nov-28 `NEW` modules (`gone 0`, `cut_edges: 7`).


- **2026-12-02T01:55Z (`merge-steward`):** Landed **`PR #10829`** (Wave 4b constructive strata & divided-power `[CommRing R]` sweep: **`-9` `NEW` outside-boundary drops `55 -> 46`** across `BringH1Standard`, `KIndependenceNearOne`, `GGMFigureEightWronskian`, `GaroufalidisWheeler*`, `MassStatesDownstream`, `SuqStates`, `KhesinHelicity*`, `KoideQVersionReal` + `7x-12x` divided-power Python substrate speedup, `1c0eedd2e3e1` -> **`47e33a5e3bb6eb01ee1b58effd3a7022ebe0d307`**, `merge`, `run-validate.ts` & `merge:guard 10829` `PASS`).


- **2026-12-02T02:09Z (`merge-steward`):** Landed **`PR #10830`** (`qou-6rl2` `completed`: `MathlibExt/Electrical/ConstructiveStrataClassification.lean` + Networks §6 `sec:constructive-strata-electrical-networks` + `MathlibExt/*` **`8 -> 0`** sweep driving outside-boundary `NEW` **`46 -> 38`** (`-8` drops), `3e8d885757e7` -> **`864ff2754ed927c4b31cb3291b569a58c3764109`**, `rebase`, `run-validate.ts`, `.jsonld` delta, `QOUBlocks: 923` & `merge:guard 10830` `PASS`).


- **2026-12-02T05:42Z (`merge-steward`):** Landed **`PR #10832`** (`S04`, `4a445a3f4d1b` -> **`869c505eb67fdef475dc571fdd69e68b6dddb8f7`**, `merge`): completed `DP-2` (`qou-a2ea`, `GmFormalExp.lean` `[CommRing A]`) & `DP-3` (`qou-vipn`, `ToddDilogExpansion.lean` `[CommRing R]` + `dyadicToddInt`), wired `divided_powers.py` + `mu_p_sigma235_borel_resummation_probe.py` + 90-dps `divided-power-todd-exact-recurrence-probe.witness.json`, and completed Wave 4a `QOU/Observations` `18 -> 0` sweep (outside-boundary `38 -> 20`).


- **2026-12-02T06:08Z (`merge-steward`):** Landed **`PR #10838`** (`S13`, `5ea01347243e` -> **`6238c8c1e3656ebf20381dd3856ace8ef35f0e62`**, `merge`): completed `DP-6` (`qou-yn6b`, Formal Borel Divided-Power Basis) and Wave 4d `QOU/MassTheory` `11 -> 0` sweep (driving total outside-boundary `20 -> 9` across the entire repo!).


- **2026-12-02T06:26Z (`merge-steward`):** Completed (100% Transcendental-Boundary Elimination (`380 -> 0` outside-boundary modules across all `5,118` Lean files, `baseline = 0`)) and verified `transcendental-boundary-audit.py --check` == `0` (`outside boundary: 0, baseline: 0`) on `origin/main` via **`PR #10840`** (`d6d34a44ca19` -> **`d5a0d80856d8e2d1bd7ece09b821ccbdb3a2c4de`**, `rebase`).

Milestone consolidation (2026-12-02T10:49:17Z): moved from top-level `type: milestone` to `type: epic` under unified constructive/analytic/divided-power milestone `qou-ifwe`, and reopened to `status: in-progress` while its 15 open constructive/algebraic child tasks remain active.

2026-12-03 (session_0151ZZJx): owner ruled 'whole corpus divided powers until post archimedean ... it should be caught'. divided-power-survey.py now has --check, a ratchet over scripts/divided-power-survey-baseline.json (21 files, hit counts); exit 1 on a new file or grown count; wired into scripts/check-sidecars.sh. PR #11001 (a9dee5acb). Drain = these 21 files.

## 2026-12-05 — divided-power ratchet drained 20 -> 0 (PR #11783, issue #11782, thread "Strangle the analytic and transcendental epic")
Owner ruling 2026-12-03 ("whole corpus divided powers until post archimedean"). scripts/divided-power-survey-baseline.json is now {} and --check is green, so any NEW pre-archimedean factorial division fails the gate. 11 files got a denominator-free n!-multiplied lemma (lean-direct, sorry-free) and are kept as Q-comparison bridges; 5 already had a same-file dpow/Hurwitz twin; 3 are finite Plancherel ratios or ordered-field bounds; Sl2HeckeAndMassTrace is a proof-internal unfolding of expTrunc (= dpExpTrunc). Each exclusion names its twin. Reviewer may move any entry back. Remaining dk7p children: most wait on owner option picks (134z, gvuu, qcip, 38vi); q-CLT (e1uf) is held by PR #11728.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
