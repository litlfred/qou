---
# qou-8p6w
$schema: bean/1.0.0
title: Topological Mass Dilogarithm gap (tm_dilogarithm_evaluation.lean)
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-12T10:23:09Z
updated_at: 2026-12-31T22:29:04Z
parent: qou-v2om
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8308, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-12-15 — checked against main's Lean (milestone drain qou-sfms, batch A, theme card 'lean' option A)
QOU/Transcendental/LiftingDescent/tm_dilogarithm_evaluation.lean has no sorry: the chart evaluation is the hypothesis field chart_eval of TmDivisorChartInputs, and the block is a conjecture (2026-11-21). The analytic input is still open; this stays as its tracking bean. Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua

_2026-12-31T15:36:45Z_ — Claimed by the mass-tower lane of swarm qou-sw31 (session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X). Plan: literature first (non-abelian multiplicative integrals and their evaluation in a blow-up chart), then decide whether the chart evaluation can be stated and proved ring-first or stays a conjecture.

## SCOPE — what proving conj:topological-mass-dilogarithm would take (literature first)

Statement (meqou-geometry-and-mass/mass-endomorphism/topological-mass-dilogarithm.md): ‖MI∫_{E_i}(∇_A q, L∧F⁺)‖ = ∫₀^{z_i} ln_q(1+t)/t dt = −Li₂^q(−z_i). The second equality is proved (termwise integration). The first splits into three gaps:

1. **G1, the integral itself.** Source: Yekutieli, *Nonabelian multiplicative integration on surfaces* (held: library/arxiv-1007.1250v4). MI is a limit of Riemann products over tessellations, with the estimates of its §2–§4. Neither Mathlib nor the corpus defines it; all corpus "MI" uses are class fields. Formalising it is a multi-session analysis project.
2. **G2, reduction to the abelian case.** Yekutieli's inert-form result (intro, "twisted abelian multiplicative integral", MI(α, γ | σ, τ) ∈ H₀ with H₀ central) is the lemma that would collapse MI to the exponential of an ordinary integral. It applies only if the integrand on E_i takes values in the inertia (central) subalgebra. Whether (∇_A q, L∧F⁺)|_{E_i} is inert is NOT established in the corpus.
3. **G3, the chart identification.** Even granting G1 and G2, one needs that the restricted integrand, in the Briggs–Klein spectral coordinate z, equals ln_q(1+t)/t dt. Nothing in the corpus derives this; read as it stands it is a model identification, which would be a choice unless derived.

No mass-as-volume premise: the statement is a q-dilogarithm, consistent with #21133.
Recommendation (lead's judgement): keep the block a conjecture; record G1–G3 as its tracking decomposition; do NOT start the G1 formalisation unless the owner wants that project. G2 and G3 are the mathematically informative gaps and should be attacked before G1.

## 2026-12-31T15:42:02Z — OWNER CARD (relayed by swarm manager #2)

Verbatim: *"A Gaps G2 + G3 first (Recommended)"* ("Decide whether the integrand is central and the chart form derivable; block stays a conjecture."). Applied: G2 and G3 only; no G1 formalisation; the block stays a conjecture and this bean stays open.

## 2026-12-31T15:56:50Z — G2/G3 result (draft PR #22228, audit docs/audits/2026-12-31-qou-8p6w-g2-g3.md)

- **G2: UNDERDEFINED, and as the corpus stands it cuts AGAINST the conjecture.** Both crossed modules the corpus names for the mass integral, (G,G,Ad,id) (mass-identity-C.md:13) and the scalar (G_n, O_M^×, a↦a·1) (lem:ccg-crossed-module-structure), have injective feedback, so h₀ = 0. Worse: E_i ≅ ℙ¹ is closed, so Yekutieli's 2-D Stokes theorem gives Φ(MI) = 1, hence MI ∈ ker Φ = {1} and every seminorm gives summand 0 ≠ −Li₂^q(−z_i). A non-zero summand needs one of: a crossed module with non-trivial central ker Φ; non-vanishing fake curvature at the blow-up centre; or an integral over a disc with boundary instead of closed E_i. Lean (lean-direct, v4.35, Mathlib cache, standard axioms): inert_eq_zero_of_injective, eq_one_of_feedback_eq_one, seminorm_eq_zero_of_feedback_eq_one, feedback_ne_one_of_seminorm_ne_zero (source in audit §5; to be placed in MathlibContrib next to CrossedModuleSurfaceHolonomy).
- **G3: UNDERDEFINED; only an identification can close it.** No block maps E_i to the Briggs–Klein chart (w₁, w₂ on Bring's surface); z_i is opaque in Lean; the radial density ln_q(1+t)/t is never computed from (∇_A q, L∧F⁺). Choosing it to reproduce −Li₂^q would be fitting to the target.
- **Side finding:** lem:topological-mass-transient-localisation places E_i ≅ ℙ¹ inside the 2-disc D_i ⊂ Σ, impossible as an embedding (invariance of domain). Separate bean opened.
- **Next:** owner card on which crossed module governs MI∫_{E_i} (audit §6). Bean stays open; block stays a conjecture.

## RESULT — crossed-module exploration (owner: "explore... see what works and fits with rest of corpus"; #22228 commit 252c0d1f2e, audit §7)

Common facts: F1 the corpus already fixes INN(G_q) via quantum flatness (vanishing fake curvature); F2 an integrand pulled back from M gives MI = 1 on E_i (or any disc in it) whatever the crossed module, so a non-zero summand needs a singular or vertical integrand, which the corpus lacks; F3 hypothesis (c) forces a distributional transient part, outside Yekutieli's smooth MI; F4 any non-zero summand adds a geometric term, in tension with owner ruling 2026-12-27 "the mass is the braid trace with no geometric factor".
Verdicts (not ranked by matching −Li₂^q): A0 INN/scalar dead for a non-zero summand; B1 shifted band dead; B3 finite bands dead for continuous z_i; C non-vanishing fake curvature conflicts with quantum flatness and the instanton derivation (dead). Live but each needs new choices or a restatement: B2 central extension (3 new choices; conflicts with INN and the Killing norm, which vanishes on the centre; no z_i); D disc inside E_i (fixes domain; z_i = radius in the affine coordinate); D′ base disc D_i ⊂ Σ (most consistent; removes qou-q4ol; z_i = residue/monodromy at p_i; changes the statement, needs a singular integrand). E (E_i as state-bundle fibre) only repairs the domain. Lean not run (no v4.35 Lie/topology oleans in the cache).

## RESULT — Bring's surface (owner: "explore on brings surface canocnial triangulations... V on central pentagon, others are in ED that go around holes"; ED = exceptional divisor; #22228 commit c949ef50b8, audit §8)

Projection: the degree-3 map π₃ : B → ℙ¹ of the figures (B ⊂ ℙ¹×ℙ¹ bidegree (3,3)), branched over the 12 icosahedron corners; target sphere is projective (Lean PodlesFamilyBring: no Podleś sphere at q ≠ 1). Two canonical triangulations (24 vertices, 90 edges, 60 triangles, A₅-invariant, swapped by odd permutations). "Central pentagon" in figure code is a two-sheet pentagon; the corpus says which pentagon carries V³ is a choice.
Key derived facts: no exceptional divisor in the corpus goes round a handle (divisors are points, the six S_c, B, ruling lines, S_p); the handle-winding loops are lifts in B of loops round branch points. Brane-tower conjecture brane-boundary-exceptional-object holds at level 1 for S = span(ω) (adjoint, simple) but fails for larger S (infinite-rank kernels); its ℙ¹ is the Killing-null conic. No block joins π₃ and the tower; a chain exists only at q = 1 under that conjecture + reading ℂ⁴ as 2×2 matrices, and then E_i is the BASE of π₃. Per domain (INN, vanishing fake curvature): pentagon face — integrand undefined on B, value = boundary holonomy, new choices; handle cycle — integrand undefined, a path-ordered holonomy not a 2-D integral, new choices; whole closed B — reduced value 1 (Schreiber–Waldorf), no A₅-invariant marking; exceptional spheres — MI = 1. F2: if B sits over E_i, any integrand pulled back from M is 1 on all of B. Side flag: mass-identity-C's "value does not depend on Σ" holds for spanning discs only. Nothing adopted; Lean not run (no v4.35 Lie/topology oleans).

## OWNER CARD TAPS 2026-12-31 ~17:36Z (relayed by swarm manager #2)
1. On "No domain in the paper makes the tower-edge mass integral non-trivial … What next?": verbatim *"B Restate as loop holonomy"* ("Closest to your picture; needs new choices (loop, base point, trace) and is in tension with the 27 Dec mass ruling."), not the recommended option; chosen knowing the tension. Applied, staged: (a) a DRAFT PR restating conj:topological-mass-dilogarithm as the trace of a handle holonomy on B (kind stays conjecture; Lean first, over a commutative ring where possible, as holonomy along an explicit word in the lifts under π₃ of the loops round the branch points); (b) each needed choice (loop or class, base point, trace, connection on B) classified as forced, removed or free, with the free ones sent for cards and none picked; (c) no loop chosen or ranked by matching −Li₂^q(−x), and any computed value preregistered; (d) the block states the tension with the 12-27 ruling and links qou-t6pk.
2. On "Fix two statements found too broad …?": verbatim *"A Fix both in one PR (Recommended)"* ("Wording narrowed to what holds; no number moves."). Applied: one PR restricting S in brane-boundary-exceptional-object and limiting Σ-independence in mass-identity-C to spanning discs.
Order: Q10 compute fix, then 2, then 1.

## 2026-12-31 ~17:45Z: owner idea, correction, and tap (relayed by swarm manager #2)
- Owner idea, verbatim: "reading brings first two projective coordinates as space, and the otehr coordinates include time (reeb) and the other sectors... there is a projection there, no?  a blowup of the "space" coorindate to brings surface?"
- Owner, verbatim: "alrady some work done on this....." Prior work on main: docs/audits/2026-12-27-bring-base-divisor-directions.md (qou-geoc/geol/geok/geop/geor), bring-branch-point-sim, prop:color-pair-s5-factorization, the 2026-09-03 monodromy audit, qou-6082. Cite these; do not redo them.
- Ruling 2026-12-28: x0, x1 are named "pair coordinates".
- Tap, verbatim: "A Explore as a reading (Recommended)" ("The paper keeps 'pair coordinates'; the session works out what the space reading gives and reports. Nothing adopted.")
- Narrowed ask, handed to the restatement draft:
  (i) C(B)/S_3 ≅ C² and the 6-fold cover of links over the Hopf fibration (−6 = 6·(−1));
  (ii) degree-6 map → spinor (x0:x1) → S_p via DirectionSphere, and which reading that needs;
  (iii) what (i) and (ii) fix in the loop-holonomy restatement.

## 2026-12-31 ~22:00Z: owner taps (relayed by swarm manager #2)
- #22247 → "A Land (Recommended)". The owner's first reaction, verbatim: "i am confused... this is not the production mass, but a conjecture mass, and it is very wrong?" (Yes: this is conj:knot-mass-formula-unified's own calculation.)
- Formula → "A Correct and state the miss (Recommended)" ("Stays a conjecture; the three statements are corrected and the factor-of-100 miss is written next to it. You approve the wording first."). Draft PR on branch claude/knot-mass-formula-state-the-miss-2026-12-31. It is not merged before the owner approves the wording on a card.
- Mass integral → "A Pause it (Recommended)" ("Record what was found. The session keeps working on the Bring projection itself, separate from mass."). This supersedes "B Restate as loop holonomy". The block is left as on main. The restatement findings (statement, choices table, qou-t6pk tension) go to §9 of PR #22228. The Bring pair-coordinate colour projection continues as geometry only, on its own draft PR, under the space reading where needed.
- Status: the restatement is PAUSED. The bean stays in-progress because the conjecture is still open.

## 2026-12-31 ~22:05Z: pause replaced (relayed)
- Owner, verbatim: "anything recovertable on mass integral?  is it close to right?" Tap: "A Draft the replacement (Recommended)" ("def:mass-identity-C is reworded to use the proved loop integral; the dilogarithm conjecture is separated from it. No number moves. You approve the exact text."). Then: "and test dilogarithm clue".
- Job 1 (draft PR, claude/mass-identity-c-kz-loop-draft-2026-12-31): reword def:mass-identity-C to the traced KZ loop integral, built on prop:mass-identity-kz-every-coupling.
- Job 2 (draft PR, claude/dilogarithm-kz-coefficient-test-2026-12-31): preregistered test of the clue that −Li₂(−z) is the depth-two KZ (P¹∖{0,−1,∞}) iterated-integral coefficient, and whether it survives the closed trace.
- Order: overclaims PR, job 1, job 2, Bring geometry.

## 2026-12-31 ~22:30Z: paused restatement recorded, Bring geometry drafted
- #22228 §9 (commit 6e82014fc5): drafted statement, choices table (free: cover, loop class, χ, connection A, z, how z enters A, the power of Δ²; forced or removed: the split up to symmetry, the base point, the sheet, the crossed module, G_q), and the qou-t6pk tension. The Lean appears as a listing only. The block is unchanged.
- #22253 (draft, geometry): ColourCubicPairCoordinates.lean (lean-direct exit 0); (i) e = −6 via pull-back of the Hopf bundle (a restatement of the known factor); (ii) the S_p step needs the ℍ reading plus a free complex structure and does not keep A₅; (iii) structural only, no loop class forced.

## 2026-12-31 ~22:40Z: stage B ("work the uniified mass formula confjuecture"); draft PR #22260
- Lean ExtensiveSlotFunctional.lean (no sorry): a slot functional bounded on, and extensive on, the values of a multiplicative chart is constant there. So M2 (bounded f) cannot be extensive on whole words; its additivity is only piece-locality. def:mass-tower-colour-fidelity uses two composite rules (multiply charts / add masses) that cannot both hold.
- Classification (Aczél, not formalised): (i)–(iv) force f − f(1) = λ log, so the qualifying forms are λ Σ λ_k log y_k with multiplicative Markov-invariant charts. Free choices: the charts and λ.
- M2 is not a function of the coloured traces alone (it also uses the multiplicity traces t_J). Neither M2 nor log|M1| is the mass under the 27–28 Dec rulings.
- Cards sent to swarm manager #2: rename M2; pursue the log class; pick one composite rule.

## 2026-12-31 ~23:00Z: owner "for mass tower, can we pruse all A B C"; routes on #22260 (head 13147e06ee)
- A, log: PASS h-adic; conditional at real q (3₁ J₂ zero at q≈1.46557; positive at q₀). Sign carried as a separate ℤ/2 invariant.
- B, Koszul (Huynh–Lê): reduces to A on knots. The Verma link holds at the level of the module (f is the fermionic log-character of M(−1), the Koszul partner of their 1/det). The relation of the traces is OPEN: it needs the paper's E_N, and arxiv.org is blocked here.
- C, torsion: PASS classically (Alexander chart); OPEN q-deformed.
- All three agree in the MMR limit (−log Δ). M2 equals none of them.
- Free choices sent for a card.

## 2026-12-31 ~23:10Z: job 1 draft #22264 (head e97c5f2049)
- def:mass-identity-C is rewritten as the traced KZ loop integral (from prop:mass-identity-kz-every-coupling). The gauge-field surface integral is not recovered.
- conj:topological-mass-dilogarithm is reframed as a statement about the MI norm over E_i, not the mass. Second equality proved; first equality open. Caveat sent: under the corpus crossed module MI = 1 (G2, #22228).
- KG edge removals need consent. Recommendation: make the block a remark (judgement).

- **2026-12-31T22:29:04Z (coordinator) candidate correct statement; owner: "try to find correct".** At q = 1, −Li₂(−z) = ∫∫_{0<s<t<z} ds/(1+s) dt/t: a surface integral over the simplex (a disc with boundary), not over the closed E_i. Crossed module: the central extension Heis → ℝ², inertia ℝ ≠ 0; pair α = e₀ dt/t + e₁ ds/(1+s), β central. Checked exactly: the simplex identity through z^25; the q-version (symmetric Jackson of ds/(1+s), then ordinary dt/t) equals −Li₂^q(−z) through z^15. NOT proved: the fit with Yekutieli's hypotheses (cut-off at t = 0, sign). Not a mass, not (∇_A q, L∧F⁺); z is a free endpoint. Assigned to the mass-tower session; exact before/after goes to an owner card.

## 2026-12-31 ~23:40Z: owner cards A, B, C ("for mass tower, can we pruse all A B C")
- A rename + C sum rule: draft #22271 (head 0c2ceea33c). No number moves (verified at the producer). The stretch-principle restatement needs the owner's OK.
- B log-of-coloured-traces: draft #22276 (head 0a583a6ecc). Aczél in Lean (eq_mul_log). Links normalised by [j+1]^c. Trefoil zeros at even N (exact, N ≤ 14). Converges at q₀: 3₁ ≈ −0.1749362, 4₁ ≈ +0.7985659; proved for 4₁. Free choices sent.
- #22260 (stage B) merged.

## 2026-12-31 ~23:55Z: owner "try to find correct" (topological-mass-dilogarithm); draft #22277 (head 4d93aa9cd4)
- Correct form: in INN(Heisenberg), with α = e₀dt/t + e₁ds/(1+s) and β forced by fake curvature, MI over the simplex {0<s<t<z} = exp(Li₂(−z)e₀₁) (Hain 1994). Lean core HeisenbergIteratedIntegral. The q-version (one integration made Jackson, either order) holds as exact series identities. Not over E_i, not a mass.
- Proposed card: retire the conjecture and add prop:dilogarithm-heisenberg-simplex-integral. The conjecture stays open in its current label until the owner decides, so the bean stays in-progress.
- Taps: #22264 approved, and "Remark"; conj:knot-mass-formula-unified → Recycle Bin (the vacuum session retires it).

## 2026-12-31 ~23:59Z: merges and heads
- #22271 (binding cost + sum rule) MERGED.
- #22264 ready, head 67ba4f6d86: rem:mass-identity-C (a remark, approved), coupling shift renamed ν. Left for a later card: the c clash in the proposition, the old lean.ref, and the volume-index-i count.
- K₀-lift naming and the two "rest masses" pages were sent as a question for a card.

## 2027-01-01 ~00:00Z: dilogarithm test #22259 (head e7c0e25e9f), preregistered
- T2a PASS: −Li₂(−z) is the e₀e₁ (commutator) coefficient of 3-point KZ transport.
- T2b: it does NOT survive the closed trace (trace independent of z; Tr(K^⊗3[Ω₁₂,Ω₂₃]) = 0; associator constants cancel through κ⁴).
- T3a PASS (mixed Jackson/ordinary). T3b FAIL (ordinary KZ cannot give Li₂^q). T4: z is an identification.
- Owner tap "A Replace it": replacement draft in progress (retire the conjecture; add prop:dilogarithm-heisenberg-simplex-integral).
- #22276 and #22277 marked ready; heads sent.

## 2027-01-01 ~00:20Z: replacement draft #22300 (head 7f6569b17e) for the owner card "A Replace it"
- conj:topological-mass-dilogarithm and its sketch retired to fsh-guts (reason: G2). prop:dilogarithm-heisenberg-simplex-integral, its proof and the q-version remark added, with tiers labelled. Six pages repaired. KG PASS.
- Gap: Hain 1994 locator.
- The owner reads the exact text before merge. Once it merges, this bean's original conjecture is resolved by replacement. Status stays in-progress until it lands, and the Lean formalisation of the analytic part remains open.

## 2027-01-01 ~00:40Z: #22264 merged; #22300 ready (head 2c077cd536)
- Owner approved #22300 ("A Approve"). Main merged in; #22264's reworded conjecture copy retired as a second bin entry (fsh-guts 108920c80f). Owner-rulings row added. Hain locator: bean qou-h9l4.
- Owner "A Rename, show me the text" for the K₀ lift and "rest masses": draft in progress.
- When #22300 lands, the original conjecture is resolved by replacement. Remaining in this bean: Lean formalisation of the analytic part of the Heisenberg proposition (Riemann sums, Fubini, Yekutieli Stokes); qou-q4ol and qou-t6pk stay open.

## 2027-01-01 ~00:45Z: #22300 MERGED
- conj:topological-mass-dilogarithm is retired (both copies in fsh-guts). prop:dilogarithm-heisenberg-simplex-integral and rem:dilogarithm-heisenberg-q-version are on main.
- Still open in this bean, so not closed: the Lean formalisation of the analytic part (Riemann sums → integral, Fubini, Yekutieli Stokes on the cut-off simplex, tangential limit); children qou-q4ol, qou-t6pk and qou-h9l4 (Hain locator). Whether to close or re-scope this bean is the owner's call.

## 2027-01-01 ~03:10Z: rename draft #22325 (head 1e1c95756f)
- K₀ lift and the "rest mass" pages reworded to binding cost (5 pages, labels kept). The proton-identity proposition's items 1–3 still hold (the Lean already uses U|𝓜|). Its conclusion "a second mass functional" only worked under the mass reading and is replaced.
- Card sent: approve / demote to remark / retire. About 13 further pages are flagged for a later card.

## 2027-01-01T14:25Z: analytic core in Lean, draft PR #22463 (head d6a7b130f8)
QOU.LiftingDescent.DilogSimplexIntegral.iterated_integral_eq_tsum: for 0<z<1, ∫₀ᶻ(1/t)∫₀ᵗ ds/(1+s) dt = ∑(−1)ⁿzⁿ⁺¹/(n+1)² (= −Li₂(−z)); lean-direct exit 0, axioms propext/Classical.choice/Quot.sound, re-checked by the parent. Still open here: Fubini form over the simplex, Yekutieli 2D Stokes, tangential base point limit. Stays in-progress.

## 2027-01-01T14:45Z: Fubini form added to #22463 (head c9bbcaf405)
setIntegral_simplex_eq_tsum (set integral over {0<s<t<z} of 1/((1+s)t) = ∑(−1)ⁿzⁿ⁺¹/(n+1)², 0<z<1) and integrableOn_simplex (all z). lean-direct exit 0, standard axioms, re-checked by the parent; KG PASS. Still open: Yekutieli 2D Stokes on the cut-off simplex, the tangential base point limit, identification with Mathlib's dilogarithm (none in Mathlib). Stays in-progress.

## 2027-01-01T18:25Z: #22463 MERGED
Analytic core (iterated_integral_eq_tsum) and Fubini form (setIntegral_simplex_eq_tsum) of prop:dilogarithm-heisenberg-simplex-integral are on main. Still open: Yekutieli 2D Stokes, tangential base point limit (parked pending owner on litlfred/mathlib4 read access). Stays in-progress.
