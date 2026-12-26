# Fit audit of the k_R = 14 / (k_4C, k_R) = (7, 14) claims and of the F19 retirement (2026-12-24 to 12-25)

Follows `docs/audits/2026-12-18-quark-mass-premise-attacks.md` and the PR 15476 restatement (owner card 2026-12-18,
*"Fixes, citations and restatements"*: P2 at M_U = Λ_EWB, k_R a free named integer F2, status Fit). Format follows
`docs/audits/2026-12-17-stage-t2-fit-audit.md`.

**This document proposes; it changes no label, no witness, no Lean and no folio content.**

Audited at `origin/main` 671c63b76 (re-checked: the F2/F19 register rows, ledger rows 25/26 and `ACCURACY.md` are unchanged
at d23d40c18). PR #19222 audited at its head 65a02c39f.

## Scope and method

- In scope: the PRs that claim to derive k_R = 14, the (7, 14) lock, or retire F19:
  merged #18945, #18966, #19006, #19015, #19042, #19173, #19194; open #19222.
  For each, the changed files (`gh api …/pulls/N/files`) were read: the Lean module, the producer, the audit doc and the
  register diff.
- Each claim is classed (as in the Stage-T2 audit, plus three classes for Lean):
  - **S** selected: an integer chosen, or a candidate excluded, by agreement with a measured value or bound (M_Z,
    sin²θ_W, α_s, the E871 K_L → μe limit, Planck/DESI Σm_ν, Super-K τ_p, the Davidson–Ibarra floor with measured M_Z).
  - **E** empirical input: a measured number inside a model equation (other than Cal_e, Cal_q, Cal_π).
  - **H** hypothesis-carried: the Lean conclusion k = 14 (or 7) holds only under a premise field or hypothesis that already
    contains the selection.
  - **T** tautology: the hypotheses bracket the answer, e.g. M(13) < M_lo < M(14) < M_hi < M(15) ⟹ k = 14.
  - **X** structural conflict: the argument needs M_4C < M_R with a gauge SU(4)_C. That is excluded in every breaking
    chain because B−L ⊂ SU(4)_C forces M_4C ≥ M_{B−L} = M_R (fact F1 of the 2026-12-18 R4 threshold attack, recorded in
    the 2026-12-18 premise-attack audit).
  - **N** neutral: proves only k-independent facts (e.g. 4s < 1) or consumes k_R = 14 as an input.
- **Limits.** Lean was read but not rebuilt. No producer was run. One numerical check was run by hand (§3,
  D_n(q) = 1 − (q − q⁻¹)qⁿ at 30 digits). The 2026-12-18 results used here are: k_R = 14 was fit (F2), the k window was
  fit (F19), the bar involution q ↔ q⁻¹ fixes at most k mod 2, and (7, 14) is excluded under any gauge reading of M_4C.

## 1. Result

| PR | claim | Lean proves k_R = 14 (or 7) from structure? | measured value used to choose? | verdict |
|---|---|---|---|---|
| #18945 (F19 ↔ F2) | the geometric mean M_4C² = M_Z M_R locks k_4C = 7 to k_R = 14; E871 excludes k_4C = 6 | **No.** Thm 2.3 *assumes* M_4C s⁷ = M_Z and M_R s¹⁴ = M_Z and proves M_4C² = M_Z M_R, which holds for every (k, 2k). Thm 2.4 (256 s⁴ < 1) is k-free | **Yes**: k_4C = 6 is excluded against the E871 bound (S) | **H + T + S + X** |
| #18966 (retire F19) | F19 retired into F2 on the strength of #18945 | none (register edit) | inherits the E871 exclusion | **retirement unsupported** (see §2.2) |
| #19015 (F2/F6 Sweedler lock) | E871 floor plus the "Higgs-stability / custodial-LR" corridor pin (7, 14) uniquely | **No.** Thm 6 takes M(13) < M_lo < M(14) < M_hi < M(15) and M(6) < M_E871 < M(7) as hypotheses (T) | **Yes.** The corridor M_R^(1110) is solved from PDG α_em, sin²θ_W and α_s (probe l.329–337), and k_R is the rung with the smallest \|log M(k) − log M_R^(1110)\| (l.356–361) | **S + E + T**: this is the original F2 fit against sin²θ_W, restated |
| #19173 (Stage-T2 N70 + F19 ceiling) | (7, 14) "uniquely forced", "zero phenomenological fit"; F2 upgraded from Fit to Open | **Conditionally.** `f2_n70_even_rung_ceiling_k4c_le_7` (0 < D_{2k}(q) ⟺ k ≤ 7 on 1.106 ≤ q ≤ 1.11) is a correct theorem. (7, 14) follows only under `F2BringEvenCeilingMaximalPremise`, whose fields `even_lock : kR = 2*k4C` and `maximal_even` carry the selection (H) | Lean: no. Register row and producer: **yes**, "unique integer rung clearing N70, E871, Planck and DESI" plus the 0.0066 dex corridor (S) | **H + X**, with S in the register text. The status upgrade is not supported |
| #19194 (2-loop F2/F4/F6) | 2-loop unification at M_R^(14) | consumes k_R = 14 as input; F2 still listed open | PDG couplings in the running (E, outside F2) | **N** for F2 |
| #19042 (capstone) | conjunct "F2: 4s < 1, 256 s⁴ < 1" | k-free bounds only | its synthesis table keeps F2 as "Fit (uniquely trapped)" | **N** (its label is honest) |
| #19006 (F-table frontier) | "> 4× per-rung separation" | k-free bound only | its audit says "keep Fit until derived without M_R / sin²θ_W" | **N** (its label is honest) |
| #19222 (open: "exhaustive k_R = 1..20 uniqueness") | k_R = 14 unique among 1..20 | **No.** The "pure-substrate" leg is `(even k) ∧ 0 < D_k ∧ 12 < k ⟺ k = 14`. The capstone premise `F2LRRungAndScaleIdPremise` carries `hEven` and `hAbove12` (H). The "parity-free" leg `13 < k < 15 ⟺ k = 14` is a tautology (T) | **Yes.** `12 < k` comes from the Davidson–Ibarra floor with a measured M_Z/M_DI bracket, plus Planck. k = 15 is cut by Super-K. "Unique α_s straddle at k_R = 14" uses PDG α_s (0.1124 < **0.1180** < 0.1243). The Landau and desert cutoffs use measured u_EM, u₂ (S, E) | **S + H + T**. Do not merge under the current title (see §4) |

**Bottom line.** No audited PR derives k_R = 14 or k_4C = 7 from structure alone. Every route to the integer uses at least
one of the following three inputs.

1. **Evenness k_R = 2k_4C.** This is the Pati–Salam geometric mean, the lock the 12-18 restatement withdrew. It puts
   M_4C below M_R, which no gauge reading allows (X). Without that lock, the bar involution gives evenness only if the
   bar-character of the threshold operator is declared, and it is not declared.
2. **A measured window or bound.** These are E871, Planck/DESI, Super-K, Davidson–Ibarra with measured M_Z, α_s, and the
   PDG-coupling corridor.
3. **A maximality or termination premise.** It is stated as a premise and its motivation is item 2.

The status word for F2 stays **Fit**. F19's content (the [6, 8] window and k_4C = 7) was not removed by #18945/#18966.
It was moved into F2's text, and ledger row 26 still cites it as "named choice F19".

## 2. Findings

### 2.1 The N70 ceiling selects 15, not 14, unless F19 evenness is assumed (#19173, #19222)

N70's own register row (line 12, item iii) states the ceiling as D_n(q) > 0 ⟺ n ≤ 15, with n_max(q₀) = 15. #19222's Lean
proves the same: `(∀ k, 0 < bringDen q qi k ↔ k ≤ 15)` on 1.109978 ≤ q ≤ 1.109979. The value 14 appears only after
intersecting with "k even" (and, in #19222, "k > 12"). Hand check (mpmath, 30 digits, q₀ = 1.10997858275):

| n | D_n(q₀) | D_n(1.106) | D_n(1.110) | root of D_n |
|---|---|---|---|---|
| 14 | +0.09910 | +0.17286 | +0.09869 | q = 1.1149357 |
| 15 | **+2.18 × 10⁻⁵** | +0.08518 | −0.00045 | **q = 1.1099796** |
| 16 | −0.10995 | −0.01179 | −0.11050 | q = 1.1055011 |

So:
- (a) "Maximal pole-safe rung" with no parity input gives **15**, a member of the original F2 menu {Markov², 12, 14, 15}.
  The choice between 14 and 15 is made entirely by the F19 evenness lock.
- (b) The odd ceiling itself sits on a knife edge. The D₁₅ root lies 1.0 × 10⁻⁶ above the proton-pinned q₀. That is
  why #19222 needs a bracket only 10⁻⁶ wide, and why N70's row uses the upper end 1109979/10⁶. A structural ceiling should not
  depend on the sixth decimal of a calibrated q₀. This is not a fit, but it should be stated.
- (c) The identification of the seesaw exponent (a power of u⁻¹ = (q² − 1)⁻¹ in M_R = M_Z u^(−k_R)) with the Bring
  resolvent index n (a power of q in D_n; in N70, n = α_shift(p, k) of a torus knot) is **not** in any Lean file. Both
  #19173's register text and its producer (`f2_honest_conditional_premise`) say so. Calling the result a "pure-substrate
  theorem" or "zero phenomenological fit" overstates it. The Lean theorem is about D_n. The physics claim is the
  unproved identification, plus evenness, plus maximality.
- (d) The maximality premise (stop at the largest pole-safe even rung rather than an interior one) has no derivation. The
  producer motivates it by "every lower even rung k_4C ≤ 6 is excluded by both E871 and Planck/DESI"
  (`f2_f6_bring_ceiling_and_doublet_seesaw_probe.py` l.663–665). That is choice by measurement (S).

### 2.2 F19 retirement rests on an excluded lock and a measured bound (#18945, #18966)

- `f2_f19_sweedler_geometric_mean_and_f16_lock` (NTableWave4F16F6F2F19N63Closures.lean l.286–308) takes k_4C = 7 and
  k_R = 14 as hypotheses. It selects neither. The identity M(k)² = M_Z M(2k) holds for all k (T4 2026-12-18 already noted
  this for `Row31SweedlerRungPremise`).
- `f19_e871_k6_amplification_gt_256` proves 256 s⁴ < 1 for 1 < q ≤ 1.112. That is true, but it excludes k_4C = 6 only when
  compared with the E871 limit (S).
- **Internal inconsistency (X).** The E871 argument needs the Pati–Salam vector leptoquark, i.e. gauge SU(4)_C broken at
  M_4C. With gauge SU(4)_C, M_4C ≥ M_{B−L} = M_R (B−L is a Cartan generator of SU(4)_C), so M_4C = √(M_Z M_R) < M_R is
  excluded. Without gauge SU(4)_C (the Clebsch-only reading), there is no leptoquark and E871 says nothing about k_4C.
  Either way the retirement argument fails.
- The retired F19 row now says "the bottom–tau equality remains imposed at M_U = Λ_EWB" **and** "the Pati–Salam geometric
  mean M_4C² = M_Z M_R uniquely locks 2k_4C = k_R = 14". Ledger row 26 says "(no separate Pati–Salam stage below M_R)" and
  still shows the window as "named choice F19". Main contradicts itself.
- The owner ruling cited for the retirement (2026-12-24, *"Close what you can."*) is a general instruction. It records no
  decision on the gauge reading of M_4C.

### 2.3 #19015 and #19222 re-run the sin²θ_W / α_s fit

- #19015 `f2_f6_unique_integer_rung_pair_7_14` (Lean l.325–331): the corridor hypotheses already bracket rung 14 (T). In the
  producer, the corridor M_R^(1110) is the one-loop LR unification solved from PDG α_em(M_Z) = 127.951,
  sin²θ_W = 0.23122 and α_s = 0.1180 (l.329–339). `double_window_unique_ok` requires |gap₁₄| < |gap₁₃| and |gap₁₅|
  (l.354–361): choice by the miss. The doc table (l.56) says "UNIQUE nearest rung". This is the same selection the
  2026-12-13 F2 row recorded ("picked … because it puts sin²θ_W at 0.23114"), moved from sin²θ_W to the couplings it is
  computed from.
- #19222: `f2_twoloop_reciprocal_bracketing_law` is a correct monotonicity lemma. The claim "satisfied uniquely at
  k_R = 14" uses the measured α_s as the selector. The producer's row filter (l.542–573) keeps rungs that clear
  Davidson–Ibarra (measured M_Z), Super-K and the sub-Planck test, then ranks by the α_s straddle. The Lean capstone's
  `hAbove12 : 12 < kR` is the DI/Planck floor written in as a premise.

### 2.4 Was the PR 15476 restatement overwritten on main?

| location | 15476 text (892684c1bf, 2026-12-18) | now on main | by |
|---|---|---|---|
| ledger row 25 | k_R = 14 "the free named integer F2"; window k ∈ [6, 8], no arm selected | **kept** | — |
| ledger row 26 | y_b = y_τ at M_U = Λ_EWB, "no separate Pati–Salam stage below M_R"; window "named choice F19" | **kept** (now cites a retired choice) | — |
| register F2 text | "k_R is a free named integer: no structural fact … fixes it beyond, at most, its parity" | **removed**. Replaced by the double-window/corridor "uniquely traps (7, 14)" text (still Fit), then by the "maximal even pole-safe rung" text | b8482a0e4a (2026-12-25 02:56, "Batch #4"); ffcd0c6547 (11:21, "folding #19173 into #19172") |
| register F2 status | Fit (selected against sin²θ_W and a cosmological bound) | **Open** ("upgraded from ad-hoc Fit") | ffcd0c6547. No owner ruling on F2 found in `owner-rulings.md` |
| register F19 text | "…not at a Pati–Salam scale below M_R, which would contradict the B − L running above M_R; the window k ∈ [6, 8] is kept only as a displayed bracket" | **removed**. Replaced by the geometric-mean lock; status Retired | 29c913f48f (#18966) |
| `ACCURACY.md` | F2, F19 "both Fit" (l.553, 554, 613, 875, 880) | **kept**. But l.427 now says F2 is "upgraded to pure-substrate N70+F19 Maximal Even Pole-Safe Rung Theorem" | Consolidation commits |
| Lean `Row31SweedlerRungPremise.patisalam_k7` | flagged for change | still present (ChargedCurrentVertexFermionRowsAndBsmScales.lean l.619) | — |

So the restatement survives in the ledger and in most of `ACCURACY.md`. The named-choice register was overwritten on both
rows, and that leaves main inconsistent.

## 3. Findings re-checked by hand on main

| finding | where | confirmed |
|---|---|---|
| `even_lock : kR = 2 * k4C` and `maximal_even` are premise fields; (7, 14) is proved only ⟺ the premise | `lean/QOU/StandardModel/F2F6BringCeilingAndDoubletSeesaw.lean` l.376–405 | yes |
| D₁₅(q₀) = +2.18 × 10⁻⁵ > 0 (odd ceiling is 15) and the D₁₅ root is at q = 1.1099796 | mpmath recomputation; N70 row, `intro-named-choices.md` l.12 | yes |
| E871, Planck and DESI decide the lower rungs in the F2 scan | `computations/standard_model/f2_f6_bring_ceiling_and_doublet_seesaw_probe.py` l.586–641, 663–665 | yes |
| corridor solved from PDG couplings; nearest rung chosen | `computations/standard_model/f1_f4_f2_f6_custodial_and_sweedler_attack_probe.py` l.329–361 | yes |
| Thm 2.3 assumes both exponents | `lean/QOU/StandardModel/NTableWave4F16F6F2F19N63Closures.lean` l.286–308 | yes |
| `hEven`, `hAbove12` in `F2LRRungAndScaleIdPremise`; parity-free leg `13 < k ∧ k < 15 ↔ k = 14` | PR #19222 `F2LRRungUniquenessAndScaleIdBridge.lean` l.266–279, 613–630 | yes |
| #19222 producer filters rungs by DI, Super-K and PDG α_s | PR #19222 `f2_lr_rung_uniqueness_and_scale_id_probe.py` l.402–411, 542–573 | yes |
| #19006 and #19042 prove only k-free step bounds | `FTableMasterFrontierBridge.lean` l.285–300, 576; `AllElevenHardRootAndFrontierAttacksCapstone.lean` l.404–405, 588 | yes |

## 4. What is proposed

For the owner to decide. Labels and text only.

1. **F2 status back to Fit.** Restore the 15476 sentence ("k_R is a free named integer: no structural fact fixes it beyond,
   at most, its parity"). Keep #19173's theorem in the row as a conditional result: *"If the seesaw exponent is identified
   with the N70 resolvent index, k_R is even, and the tower stops at its largest pole-safe rung, then k_R = 14. Without the
   parity premise the largest pole-safe rung is 15."* Move E871, Planck, DESI, Super-K, Davidson–Ibarra and the
   0.0066 dex corridor out of the uniqueness sentence into a separately headed comparison clause.
2. **F19: un-retire, or retire properly.** Either (a) reinstate F19 as Fit with the 15476 text; or (b) take option A of
   the 12-18 attack: M_4C := M_U, so there is no independent quark–lepton threshold; the [6, 8] display is marked "window
   fitted (formerly F19)" under F2; the geometric-mean lock and the E871 exclusion are deleted. Either way the register
   must not keep the geometric-mean lock, because ledger row 26 contradicts it.
3. **Ledger row 26.** If F19 stays retired, replace "(named choice F19)" with "(window fitted; see F2)".
4. **`ACCURACY.md` l.427.** Align it with l.553/554 (F2 Fit).
5. **Docstrings (Lean comments only, no proof change).** In `F2F6BringCeilingAndDoubletSeesaw.lean`, replace "UNIQUE
   MAXIMAL … with zero phenomenological fitting" and "zero phenomenological inputs!" with "under
   `F2BringEvenCeilingMaximalPremise`". Do the same for the producer's `f2_unconditionally_proved` strings, and note that
   the `even_lock` field is the Pati–Salam geometric mean that the 2026-12-18 restatement withdrew.
6. **#19222 (open), before merge:** retitle it to "conditional k_R = 14 under F19 parity and a k > 12 floor". State in the
   module header that `hEven` and `hAbove12` are premises, and that `hAbove12` comes from measured bounds. Move the α_s
   straddle, Super-K and DI rows to a comparison block. Drop the parity-free leg (13 < k < 15), which is a tautology.
   Part B (no integer k_U solves 109 L_IR + 44 L_UV = 109 t_F at k_R = 14) can stand as a negative result.
7. **Optional derivation target (no claim made).** A structural route to k_R would need: (i) a declared bar-character for
   the M_R operator, which fixes parity only; (ii) a proved map from the u⁻¹-ladder exponent to the N70 index; (iii) a
   termination principle that does not appeal to bounds. None is on main.

## 5. Verdict per PR

- **#18945**: H + T + S + X. The geometric-mean theorem assumes both exponents, and the k_4C = 6 exclusion is the E871 limit.
- **#18966**: retirement unsupported. It moved F19's fitted content into F2 and deleted the 15476 restatement.
- **#19015**: S + E + T. k_R = 14 is the nearest rung to a corridor computed from PDG couplings.
- **#19173**: H + X (S in the register text). Correct D_n theorem; (7, 14) only under a premise that encodes evenness and maximality.
- **#19194**: N (k_R = 14 consumed as input).
- **#19042**: N (honest Fit label).
- **#19006**: N (honest Fit label).
- **#19222**: S + H + T. Not an exhaustive uniqueness proof. Retitle and relabel before merge.

## Comparison

No measured value is used in this audit's reasoning. Measured numbers are quoted above only where an audited PR uses
them, to show where they enter.
