---
# qou-b5h9
$schema: bean/1.0.0
title: '8_11 Kashaev volume conjecture: pure KVC question (the triton role was ruled out 2026-09-05)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-25T19:18:13Z
updated_at: 2026-12-28T20:29:23Z
parent: qou-r9ih
---

## ANSWERED 2026-08-25 — partly. See docs/audits/2026-08-25-is-8-11-kvc-attackable.md

NUMERICALLY YES, today. Colored Jones DOES exist in the repo - kashaev_link_statesum.py
(planar state sum + tensor network) is general over any PD code at roots of unity, and it
reproduces fig-8's closed form exactly and runs on 8_11. Cost is N^6 and 8_11 is only
~1.8x Whitehead at equal N (treewidth-bounded 2-bridge); N=61 ~ 10 min. Precision is NOT
the bottleneck - complex128 has ~14 digits of headroom.

THE BLOCKER IS THE CONVENTION, NOT COMPUTE. deficit_face_of returns None (non-unique) for
8_11; 1200 (strand-pair, outer-face) choices give 1184 distinct values at N=7, spanning
[5.205, 15.623]. And 19 of 1200 land within 5% of Vol=8.2863 BY CHANCE, 1 within 2%. So
scanning conventions against the volume is numerology. Needs an independent reference:
generalize norm_weightblock from 3 strands to arbitrary m (the one concrete build item).

PROVABLY NO. Ohtsuki-Yokota's homotopy step is 'quite non-trivial' and they state it FAILS
at 7_2 - an obstruction one crossing lower. Takata's 8-crossing paper is 'in preparation'
and whether 8_11 is in it is UNVERIFIED. And the repo's own squeeze method needs a
positive sum: 4_1 has one (proved), Whitehead does not (3556 Lean lines, two programmes,
both open on exactly that gap), 8_11 has none.

QOU BARELY NEEDS IT. The 3H->8_11 assignment is the same conj:canonical-knot-id-sdp shown
to be AME-driven census fitting, so a volume justification is CIRCULAR. Eleven consumers
use Vol(8_11) as a number, independently certified by SnapPy.

Bug caught: kashaev_link_statesum._solve_mod inverts via Fermat pow(a,N-2,N), valid ONLY
for prime N. Composite N are silently wrong.

---

## 2026-08-30 — the Fermat bug is REAL but LATENT; fixed so it stays that way

The bug this bean recorded ("`_solve_mod` inverts via Fermat `pow(a,N-2,N)`,
valid ONLY for prime N. Composite N are silently wrong") is real, and worse in
detail than recorded — but it has **never corrupted a published number**, and
the reason is structural rather than lucky.

### Why it is worse than stated

At N = 9, `pow(a, 7, 9)` does not merely lose accuracy. φ(9) = 6, so for every
unit `a^7 = a^(6+1) = a` — the "inverse" returned **is the pivot itself**. And
the pivot test accepted any entry nonzero mod N, so a zero divisor (3 or 6
mod 9) could be selected, where `pow` returns **0** and the row is silently
annihilated. Measured on 2×2 systems, composite N = 9 and N = 15 returned
vectors that do not satisfy their own system, and returned them without
complaint (no `None`).

### Why it never bit

Instrumenting the pivots this module actually encounters, across N = 3…15 on
the Whitehead face system: **every pivot is 1 or N−1**. Both are self-inverse,
so Fermat's wrong formula coincides with the right answer. That is structural —
the (3.3)-(3.4) matrix is a 0/1 face-incidence matrix and elimination on it
keeps pivots at ±1.

Recomputing `whitehead_state_sum` at N = 3, 5, 7, 9, 11, 15 with a
provably-correct extended-Euclid solver reproduces the current values
**exactly**. So the N = 9 and N = 11 figures are NOT corrupted, and no
downstream claim moves. This bean's "composite N are silently wrong" should be
read as *would be, in general* — not *were*.

### Fixed

`_solve_mod` now inverts by extended Euclid (correct for any modulus), pivots
only on units, and **raises** rather than continuing if a column offers only
non-unit pivots — the case needing Howell/Smith normal form. A future diagram
whose incidence structure produces a non-unit pivot now fails loudly instead of
returning a plausible wrong answer. Numerically neutral today; the point is that
it stays correct when the input class widens, which is exactly what an 8₁₁
attack would do.

### Separate discrepancy, flagged not chased

The module docstring claims the b(8,3) sum "matches EXACTLY at N=3,5,7,9,11
(27.495, 165.383, 774.957, 3415.876, 14452.890)". Recomputed here:
27.495, 165.383, 774.956, **3415.862**, **14452.775**. The N=9 and N=11 figures
disagree in the 5th–6th significant digit, and identically before and after the
solver fix, so this is not caused by it. Either the docstring quotes a different
variant (b(8,3) sum vs TN evaluator) or one of the two is stale. Worth an hour
from whoever owns that comparison; it is cited as evidence the state sum is
correct, so a mismatch there is load-bearing.

## ROAST of my own "framing" answer (2026-08-30)

Asked whether the saddle structure is "somehow framing data", I answered:

> "Framing enters colored Jones as an overall q-power, so it shifts the phase
> (the CS/imaginary part), not the volume. It is therefore a common twist
> across saddles, not what indexes them."

The first half is textbook-correct and the second half is right — saddles are
indexed by boundary-parabolic PSL(2,ℂ) representations, not by framing. But the
answer was **falsely reassuring**, in a way that matters for this bean.

**I called the 8₁₁ blocker "framing-like" and then applied a theorem about
framing to it.** They are not the same object:

* **Framing proper** is a `q`-power / `e^{iπ…}` factor of modulus 1 at a root of
  unity. It moves the phase. It cannot move `|⟨K⟩_N|`, hence cannot move the
  volume. True.
* **The 8₁₁ blocker** is the `deficit_face` / `outer_face` choice in
  `kashaev_link_statesum`. Measured in this bean: 1200 (strand-pair, outer-face)
  choices give **1184 distinct values spanning [5.205, 15.623]** at N = 7. That
  is a **modulus** spread of a factor of three. It is a gauge/normalisation
  ambiguity in the state sum, not a framing factor.

So the sentence "framing only moves the phase" is true and irrelevant here, and
putting it next to the 8₁₁ obstruction implied the obstruction was harmless in
the same way. It is the opposite: the thing that is unpinned moves exactly the
quantity the volume conjecture is about.

Second, smaller: "shifts the phase" understates framing. The Chern–Simons
invariant is only well-defined **modulo** a framing-dependent constant, so if
`Im V` is ever used as data (it is — `fivetwo_stokes_matrix_zq` carries
`V(σ₁) = Vol(5₂) + i·CS(5₂)`), the normalisation has to be pinned before the
imaginary part means anything. Saying "it's just a phase" hides that.

**Corrected statement.** Framing is a phase and does not index the saddles.
The 8₁₁ obstruction is *not* framing — it is an unpinned diagram/gauge
convention in the state sum that changes the modulus by a factor of three, and
is therefore squarely on the volume side. The owner's instinct that
"framing-type data" is where the trouble lives was right; my reply pointed at
the wrong invariant and made the situation sound settled.

## 2026-08-30 — 8₁₁ IS two-bridge (8, 27), and 17 of the corpus's 19 knots are

Measured with SnapPy `Manifold(k).is_two_bridge()`:

| knot | 2-bridge | role |
|---|---|---|
| 4₁ | (2, 5) | muon anchor — VC proven in-repo |
| 5₂ | (−2, 7) | VC proven (Ohtsuki) |
| 6₁ / 6₂ / 6₃ | (−2,9) / (3,11) / (5,13) | VC proven (Ohtsuki–Yokota); 6₂ is the ²H closure |
| 7₂ / 7₃ / 7₄ | (2,11) / (−3,13) / (−4,15) | Tier-1 PSLQ basis |
| 8₃ / 8₉ / **8₁₁** / 8₁₂ | (4,17) / (7,25) / **(8, 27)** / (12,29) | τ candidates; **8₁₁ is the ³H closure** |
| 8₁₇, 8₁₈ | **no** | τ candidates |
| 10₁₇ / 10₃₃ / 10₃₇ / 10₄₃ / 10₄₅ | (9,41) / (18,65) / (23,53) / (27,73) / (34,89) | τ candidates |

**Why this matters now.** The owner has supplied Ohtsuki, *On the Kashaev
invariant and the twisted Reidemeister torsion of **two-bridge** knots*
(Geometry & Topology 19 (2015) 853–952) — `library/download-1/Download (1).pdf`. If its
main theorem is an **unconditional** statement for all two-bridge knots, it
reaches 8₁₁ directly, and this bean's load-bearing open VC instance closes.
Every 10-crossing τ candidate would close with it.

That is a large *if*, and the title argues against it: "twisted Reidemeister
torsion" suggests the **subleading (1-loop) term**, which is normally studied
*given* the asymptotic expansion rather than establishing it. The companion
upload Garoufalidis–Yoon, *1-loop equals torsion for two-bridge knots* (2024,
`library/arxiv-2411.03801v2/2411.03801v2.pdf`) points the same way. So the likely reading is that
these refine the expansion rather than prove the volume conjecture — but that
is a prediction, and the papers are being read now rather than guessed at.

**What is settled regardless:** 8₁₁'s two-bridge-ness is not the obstruction.
Whatever blocks it is the strength of the available theorem, not the knot's
position in the classification. And 8₁₇/8₁₈ are outside the two-bridge class
entirely, so no two-bridge result will ever reach them — worth knowing before
the τ search settles on a candidate.

## 2026-08-30 — both papers read. The prediction held: 8₁₁ stays open.

The *if* above is resolved, and against the hopeful reading. Neither paper is a
volume-conjecture result, and neither closes 8₁₁.

**Ohtsuki & Takata** (note **both** authors — the ingest's `structure.json`
`authors_raw` named only Ohtsuki and has been corrected; `docinfo.Author` in
the same file had both). Theorem 1.1, verbatim from
`library/download-1/`:

> Let K be any two-bridge knot, and let D be an appropriate parameterized
> diagram of K. Then ω₂(D) = ± τ(K)/(2√−1), where τ(K) is the twisted
> Reidemeister torsion …

`ω₂(D)` is *defined* (their Def. 4.4) as a modification of the Hessian of the
potential function — a quantity of the diagram, defined with no reference to
asymptotics. So Theorem 1.1 is an unconditional identity between two
diagram/representation-theoretic quantities, and it does reach 8₁₁: **8₁₁ =
b(27,10)**, hyperbolic, α = 27 < 50, and not one of the five exceptional
α/β classes their computer search lists (27/5, 33/5, 39/7, 45/7, 45/19 — the
class of 10 mod 27 is {8,10,17,19}, disjoint from the class of 5). Verified
independently in-sandbox: `RationalTangle(27,10).numerator_closure()` is
`is_isometric_to` the SnapPy `8_11` exterior, volume 8.2863168178…

**But that is a statement about ω, not about ζ.** The bridge from `ω₂(D)` to
the actual asymptotic prefactor is their Prop. 4.9, gated on **Assumption 4.8**
— "we assume that a knot diagram D satisfies the above mentioned assumptions
of the Poisson summation formula and the saddle point method" — verified in the
literature only for hyperbolic knots up to 7 crossings, via [17;18;20]. Their
own introduction says the theorem confirms the ω conjecture *"assuming"* those
assumptions. The phrase "volume conjecture" occurs twice in 100 pages, both in
the historical survey. **The paper never claims to prove it for anything.**

**Garoufalidis–Yoon** is the same shape: Theorem 1.1 is the single sentence
"The 1-loop equals torsion conjecture holds for hyperbolic 2-bridge knots",
proved unconditionally by explicit algebra over the trace field. It contains no
Chern–Simons content, no complex volume, no ζ — exhaustive grep over 24 pages
returns two hits for "Chern", one motivational and one bibliographic.

So the two links have different status, and conflating them is the trap:

| link | status |
|---|---|
| ω_Hessian ↔ adjoint torsion ↔ 1-loop τ_DG | **theorem**, unconditional, all hyperbolic 2-bridge knots |
| ω_Hessian ↔ the ω in ⟨K⟩_N = e^{Nζ}N^{3/2}ω(1+O(1/N)) | theorem for ≤ 7 crossings; **conditional** otherwise |

For 5₂ both are theorems. For 8₁₁ only the first is. **Citing either paper as
closing 8₁₁ would be an overstatement of exactly the kind the discipline
forbids.** Same for 10₄₃ = b(73,27), which is two-bridge but has α = 73 > 50,
outside their search (their Remark D.14 still covers its geometric root).

**A second trap, worth naming loudly because the headline invites it.** *FAMED
by computer: proving the Andersen–Kashaev volume conjecture for 42,000 knots*
(arXiv:2512.17437) proves its conjecture for all knots with ≤ 12 crossings,
which nominally includes 8₁₁. It is the **Andersen–Kashaev** VC for the
Teichmüller TQFT, not the coloured Jones at `e^{2πi/N}`. `references.bib`
already carries this scope warning for a neighbouring Chen–Yang result; it
needs to be stated *at* the 8₁₁ row, or a future agent will close 8₁₁ wrongly
off the headline.

**Two side-findings that do land.** (a) Garoufalidis–Yoon's worked 6₁ example
validates `computations/one_loop_torsion.py` against published digits — the
corpus computes τ_DG(6₁) = −0.487465163217 + 1.73804539712i against their
printed 0.487465 + 1.738045i, 6/6 digits, ±. (b) τ_DG and τ_OT are
**reciprocals** (|τ_DG|·|τ_OT| = 1 to 11 digits), so the corpus's
`c_σ = 2^{−1/2}|τ_DG|^{−1/2}` is exactly Ohtsuki–Takata's |ω²(D)| = |τ_OT|/2.
The modulus half of the `c_σ` law is therefore a theorem for all hyperbolic
two-bridge knots in the Hessian reading — 8₁₁ included, predicting
|ω_Hessian(8₁₁)| = 0.238296403552 unconditionally. Whether that number is the
Kashaev asymptotic prefactor for 8₁₁ is the part that stays open.

**Status: unchanged. 8₁₁ remains the corpus's load-bearing open VC instance.**



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-30 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-17 — Round 53 formalization & probe witness (PR #8245, status: in-progress)

- [x] PR #8245 (`dea5885f0b662330ff1d63757512b50427bbc370`): formalized `fermat_mod_nine_returns_pivot_on_units_and_zero_on_divisors`, `fermat_fails_on_non_pm_one_units_mod_nine_and_fifteen`, and `boundary_unit_self_inverse_identity` in `QOU/QBeta/CompositeModulusFermatAndFiveTwoChiralityFrame.lean` (`0 sorry`, `0 axiom`, `0 vacuity`), proving why composite Fermat inversion fails at `N = 9, 15` on non-`+/-1` units while coinciding with extended-Euclid on `+/-1` Whitehead face-incidence pivots.
- [ ] Awaiting Merge Manager integration and owner review (kept `in-progress` per no-unilateral-closure policy).

## Round 71 Progress (`litlfred/qou#8246`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/StrandNormalizationChiralityAndMagnusBridgeBrick.lean` (`eight_eleven_two_bridge_treewidth_and_strand_normalization_scaling`)
- **Summary**: Proved planar strand-normalization recurrence `N_3 = w0^2 != 0` for `w0 != 0` and the `8_{11} = S(27, 10)` two-bridge continued-fraction identity `27 / 10 = 2 + 1 / (1 + 1 / (2 + 1 / 3))`.
- **80-dps Probe & Witness**: `computations/probes/strand_normalization_chirality_and_magnus_bridge_brick_probe.py` -> `computations/probes/strand-normalization-chirality-and-magnus-bridge-brick.witness.json` (`scriptCommitSha: bf27f37259a48fea2b98340ccf2912cea35c83cc`, PR head `641d009e3ad3b5a36bfab308cf07ceb158eb2c62`)
- **PR**: https://github.com/litlfred/qou/pull/8246 (`status: in-progress` pending merge)

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8246 (`QOU/QBeta/StrandNormalizationChiralityAndMagnusBridgeBrick.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8246 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability review (wave-2, owner instruction to review older beans against current rulings)

Title restated; old title: 'OPEN: 8_11 (triton knot-ID) KVC is not in Murakami 3.3 - Ohtsuki machinery stops at 6 crossings, this is a paper'

**Restated: the physics motivation is obsolete; the mathematics is not.** This bean was opened for 8_11 as the triton's knot. That assignment is `ATOM_ASSIGN` in `computations/mass_table_ppb.py` (3H -> 8_11, census-assigned), which the owner ruled out on 2026-09-05 ("NO knot-selection routes allowed", `docs/audits/2026-09-05-binding-route-consolidation-no-knot-selection.md`: choosing a census knot whose volume matches B_AME is fitting by selection). The bean itself already said so (2026-08-25: "QOU BARELY NEEDS IT ... circular"). What survives is a pure question: the Kashaev volume conjecture for 8_11, with the convention problem (1184 distinct values over 1200 strand/face choices at N = 7) and the generalisation of `norm_weightblock` beyond 3 strands. No current ruling (strand colour, b = −qX, convention D, photon norm 1, block-level U(1)_em) touches it. It no longer has a QOU consumer, so it belongs with the volume-conjecture work at low priority. The PR #8246 note above does not discharge it.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**RESCOPE.** triton = 8_11 is census selection, ruled out 2026-09-05 (no knot-selection); restated to the pure 8_11 KVC question, no QOU consumer.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-27 15:47Z claimed
Claimed by 'Prove volume additivity over blocks'. Scope:
- the hyperbolic structure and the volume of the complement of 8₁₁ (the 2-bridge word RLRRLL, folded layers);
- the exact statement of the volume conjecture, with both sides defined.
The limit itself is an open research problem and stays recorded as open.



## 2026-12-27 16:51Z
litlfred/qou#20884 is in the merge queue. The link complement for 2-bridge words, 8₁₁ included, comes next in its own PR. The volume conjecture for 8₁₁ stays open.



## 2026-12-27 18:25Z
litlfred/qou#20884 and litlfred/qou#20904 are merged. The complement of 8₁₁ and its hyperbolic volume are proved in Lean, and the volume conjecture for 8₁₁ is stated with both sides defined. The limit is open research, so the bean stays open for it. Claim released.



## 2026-12-28 18:54Z claimed: the limit
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE), after the table refresh. The limit is open research; the attempt is a saddle-point analysis of the state integral, in the style of Ohtsuki.

Claimed by thread 'Clear stalled milestone items, part 1' 2026-12-28: literature check and what can be proved. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-28 (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): stopping point for the volume conjecture of 8_11. No proof found in the literature up to December 2026. The proof for 5_2 (branch claude/volume-conjecture-connected-sums-five-two, volume_conjecture_fiveTwo_diagram) shows that a positive sum is not needed. For 8_11 it stops at the first step: there is no explicit q-factorial sum for the coloured Jones polynomials of the diagram (8_11 = 27/10 is not a twist knot), so no phase function. Needed, in order: (1) such a formula over a commutative ring, (2) reduction at a root of unity to few variables, (3) a saddle point estimate in that many variables. Table of steps: docs/audits/2026-08-25-is-8-11-kvc-attackable.md section 7. The bean stays open.
