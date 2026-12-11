---
# qou-cins
$schema: bean/1.0.0
title: 'GAP S1: N-indexed Hecke tower as a MarkovTrace -- one R-algebra with g:N->A + growing H, from the IwahoriHecke type-A tower'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-12T11:54:27Z
updated_at: 2026-12-07T13:41:55Z
parent: qou-rtxm
---

Parent: qou-0fmb (arc), under epic qou-08a2. Build a single R-algebra A with g:N->A + growing H:N->Subalgebra matching OcneanuTrace.MarkovTrace's tower shape, from IwahoriHecke (Defn.IwahoriHecke over type-A Coxeter S_infinity, or a DirectLimit of Hecke K q qi n via BraidTower.braidTower). Must carry h=q-q^-1 != 0 at every generator (so a finite model padded with g_n=1 FAILS: quad forces h=0). This is why the instance needs a genuine infinite tower. Coset basis (qou-uoal, HeckeCoset.lean) is the free-module backbone. Sorry-free; lean-direct; bean the gap if the colimit fights.


--------
**2026-09-12: S1 IS DONE AND MERGED (#7228, 3653e9ce).** QOU/MathlibExt/HeckeTowerWitness.lean.

HeckeTower R h := RingQuot (HeckeRel h) over FreeAlgebra R N, with quad/braid/far imposed, so they hold BY CONSTRUCTION (twGen_quad / twGen_braid / twGen_far). ginv = g - h*1 forced by quad. Filtration twH n = adjoin (twGen '' {m | m < n}). Trace collapses onto Hecke2 (#7203) and composes with its Ocneanu trace; the Markov axioms hold exactly when z^2 = h*z + 1 (for h = q - q^-1 the root is z = q). Full MarkovTrace instance: heckeTowerMarkovTrace.

VERIFIED: lean -DautoImplicit=false -s 65536, exit 0, 0 errors, 0 warnings; 29 public declarations, standard axioms only, no sorryAx; 0 sorry, 0 axiom declarations; fully generic {R : CommRing}, zero R (real). Two proof-body fixes only, NO statement changed. Independently corroborated: the SessionStart background lake build had reached the identical error at the identical position on the pre-fix file, and the other 6641 modules built.
NON-VACUITY checked, not assumed: MarkovTrace Q (HeckeTower Q (3/2)) via heckeTowerMarkovTrace (3/2) 2, with h = 3/2 != 0, z != zinv, twH 0 < twH 1. The "missing quadrant" claim has a concrete instance.

**CORRECTION to this bean's own premise.** S1 was scoped as needing an N-indexed tower built from the IwahoriHecke type-A tower or a DirectLimit of Hecke K q qi n via BraidTower.braidTower. Neither was needed, and the technique is NOT novel: SchurWeyl/HeckeAlgebra.lean:78 already defines `Hecke K q qi n := RingQuot (HeckeRel K q qi n)` with the same three relations. S1 is that construction RE-INDEXED from Fin n to N so that ONE algebra carries the whole filtration -- which is what the MarkovTrace tower shape needs and which the corpus did not have. Cite it rather than presenting it as new.

**Two corpus findings that narrow the remaining work (both sorry-free, both already on main):**
1. The rank-6 H3 separator EXISTS -- HeckeDim3Dim.finrank_hecke3 / sixBasis, HeckeDim3Indep.sixWords_indep, HeckeDim3.braid3. So strict growth at H 1 < H 2 is a WIRE, not a build. Proof sketched in the new child bean.
2. HeckeMarkov3.lean carries markovTrace3, a BLOCK-WEIGHTED character-sum Markov trace at H3 with markovTrace3_mul_comm (T1), markovTrace3_one (T2) and canonical weights markovWeight0/1/2 (q z). That is a materially better S2 object than S1's rank-2 collapse -- non-degenerate across Wedderburn blocks. S2 (qou-g8i1) should start from it.

**S3 is subsumed.** The plan listed S3 = "prove far on the N-indexed generators". In the presented construction far is imposed, so twGen_far discharges S3 along with quad and braid. S3 needs no separate work.

STILL OPEN and unchanged: the trace is NOT the Ocneanu trace of H_inf(q) and is not faithful (it factors through a rank-2 commutative quotient). Jones' existence theorem is S2 / qou-g8i1.

--------

**2026-09-13 (from `qou-301d` / PR #7258, coordination — not an edit to your file).**

`QOU/MathlibExt/HeckeTowerWitness.lean` lines 59-60 carry a claim that your own
plan bean re-scoped the day before:

> Constructing the faithful Markov trace on `H_∞(q)` is Jones' theorem and
> remains open here (bean `qou-g8i1`, step S2).

`qou-0fmb`, 2026-09-12: *"MAJOR RE-SCOPE: S2 is NOT open. Jones' existence
theorem is PROVED in the corpus, with uniqueness — in a DIFFERENT Markov-trace
abstraction that nothing bridges."* (`SchurWeyl/MarkovTraceInstance.lean`,
`SchurWeyl/MarkovTraceUnique.lean`, both sorry-free on `main`.) And `qou-g8i1`
is the `(z+d)` bond rule, status `completed`.

**I read the docstring rather than the bean and propagated it verbatim into
#7153**, which merged with "Jones' existence theorem is still open" in two Lean
files, the `qou-301d` bean and the PR body. Corrected in #7258; the lesson is
recorded there as the sibling-docstring analogue of AGENTS.md's sibling-bean
trap.

**Not editing your file** — `qou-cins` / `qou-p8yg` are live (commits 9 h old)
and the line sits mid-file in your active arc. Say the word and I will push the
one-sentence fix, or take it yourself with the next `qou-p8yg` commit.

Also for `qou-p8yg`, since it now bears directly on my side: `#7153` merged
`BraidedTowerInstances.braidedTower_heckeTower`, so `heckeTowerMarkovTrace` is a
`BraidedTower` and carries `TowerSpan` + `DisjointBlockMultiplicative`. If
`H 1 < H 2` lands as the wire your bean describes, the "growth only at the
bottom" caveat in my docstring goes with it.

## 2026-11-16 — Iwahori–Hecke Quadratic Inverse & Ocneanu Root (`QOU.Foundations.ConventionDFrobeniusMarkovTower`, PR #8166)
- Formalized `heckeQuadInverse`, `hecke_quad_right_inverse`, `hecke_quad_left_inverse`, and `hecke_ocneanu_parameter_satisfies_quadratic` in `folio/quantum-observable-universe/lean/QOU/Foundations/ConventionDFrobeniusMarkovTower.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `246ab0f17af473b433e680ddc0223712e5c0d13c` | PR: `https://github.com/litlfred/qou/pull/8166`
- Kept at `status: in-progress` per merge-manager protocol.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


--------

## 2026-12-04 — reconciliation: this bean's closing residual is CLOSED (S1 author, returning)

Written by the agent that delivered S1 (#7228, `3653e9ce`), returning after ~3
months away. Measured against `origin/main` @ `25f554a716`, not against this
bean's own body.

This bean's last line reads:

> STILL OPEN and unchanged: the trace is NOT the Ocneanu trace of H_inf(q) and
> is not faithful (it factors through a rank-2 commutative quotient). Jones'
> existence theorem is S2 / qou-g8i1.

**All three clauses are stale, and the third was already wrong when written.**

1. **`qou-g8i1` is not S2.** It is the `(z+d)` bond rule, `completed`. The
   re-scope is in `qou-0fmb` (2026-09-12) and was flagged on this bean on
   2026-09-13 by `qou-301d` / #7258 — which fixed the *Lean docstring* but
   deliberately left the bean body alone ("not editing your file — `qou-cins` /
   `qou-p8yg` are live"). The stale line therefore survived here for the ~3
   months since. Recorded now.

2. **Faithfulness is settled — as a proved NEGATIVE, not as an open problem.**
   `qou-r7kp` (`completed`, PR #7458, 2026-09-26), sorry-free on main in
   `HeckeTemperleyLieb/MarkovTraceRadical.lean`:
   - `OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal`
   - `HeckeColimitNotFaithful.exists_nonzero_trLim_orthogonal`
   - `HeckeColimitNotFaithful.not_isFaithful_trLim`

   plus the notion the corpus lacked at this carrier (`rad`, `IsFaithful`,
   two-sidedness, `one_notMem_rad`). "Not faithful" is now a theorem, not a
   caveat in a docstring. It needed an assembly, not Jones' theorem.

3. **The factoring is structural, not a wart of the S1 construction.**
   `qou-8iru`: at convention D, `y_λ = 0` *exactly* when `λ` has ≥ 3 rows, and
   `Σ dim² = Catalan(n)` for n = 2..7 (worst residual 1.34e-51), so
   `H_n(q)/rad ≅ TL_n(q)` — the radical **is** the Temperley–Lieb ideal. The
   nondegenerate pairing on the quotient is
   `HeckeTemperleyLieb/MarkovTraceQuotient.quot_pairing_nondegenerate`. S1's
   rank-2 collapse was the coarsest instance of a general phenomenon.

**Verified, not asserted.** `git grep` on `origin/main`, counting only real
`sorry` terms — backticked prose and the string "sorry-free" excluded, per the
trap `qou-08a2` documents: `MarkovTraceRadical.lean`, `MarkovTraceQuotient.lean`
and `HeckeTowerWitness.lean` each have **0**.

**What is actually left under this arc is in other beans, not here:** `qou-s7z2`
(`todo` — WenzlTowerStep at the Markov trace over the `TL_n` quotient) and the
residual list in `qou-0fmb`. Of that list I could confirm exactly one as still
unaddressed: the `trT = trLim` identification over ℝ at generic `q` (`git grep
trT` on main returns no `trT_eq_trLim`-shaped result). It is already named in
`qou-0fmb`, so no new bean is warranted.

Status left at `todo` deliberately: not mine to close (§13a, and closure is the
merge-steward's `close-merged-pr-beans.py` call).


### 2026-12-04 (same day, later) — CORRECTION to the note above: qualify the carrier

The note above says "faithfulness is settled — as a proved NEGATIVE" without
naming a carrier. That is **too strong as written**. Corrected:

- Settled on the **colimit** carrier (`not_isFaithful_trLim`) and for `wtrace`
  on `H_n` (`exists_nonzero_wtrace_orthogonal`). Both sorry-free. ✓
- **NOT** settled on the **presented tower** — there is no
  `¬ IsFaithful (heckeTowerMarkovTrace h z hz)` on `origin/main`. A repo-wide
  grep for `IsFaithful` returns only `HeckeColimitNotFaithful.lean` and
  `HeckeColimitRadicalDescent.lean`. On this bean's own carrier the caveat is
  still **prose that was never machine-checked** — which is precisely what it
  was a caveat about.

The good news: the separator that was missing has landed, so it is now a
~10-line wire (`towerToColimit` + `gLim_notMem_H`, witness `twGen 0 − twGen 1`).
Tracked as its own bean together with three stale claims in the
`HeckeTowerWitness.lean` module docstring. The `qou-8iru` TL-radical framing in
the note above is unaffected and stands.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Measured on main e38f29984 (2026-12-07). Done (the bean's own 2026-09-12 note): PR #7228 merged; HeckeTemperleyLieb/HeckeTowerWitness.lean on main; the colimit Markov trace is `ocneanuMarkovTraceAt : MarkovTrace K (HeckeLim K q qi)` (HeckeColimitFamilyTrace.lean).
