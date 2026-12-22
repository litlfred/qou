# corpus-grepper — memory traps

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## TRAP — grep the claim SHAPE, not only the topic

Four conflations reached durable artifacts in one session (2026-08-15), each
having survived a topic-grep. Read the declaration's **type**, and check:

1. **One proposition, or a family?** (`kappa_vanishes : ℕ → Prop` is indexed.)
2. **Pointwise, or the universal closure?** (`v ↔ ∀P, Pred P` is trivial.)
3. **Shared type, or shared instance?** (two legs at different values.)
4. **Set-level premise, truth-value conclusion?** (independent claims.)

Also check the **binder generality** — it decides scope. Worked 2026-08-30:
`b3_eq_zero_ofBondFunctional (f : R → R) (μ : Fin 4 → Fin 4 → R)` quantifies
over *every* bond functional and allows *bond-dependent* weights, so it excludes
a whole assembly class, not one ansatz — but `Fin 4` fixes `A = 4`, so "for all
`A`" is not what was proved.

Criterion `da-arity-conflation` in
`.claude/skills/local/devils-advocate-watcher.md` carries the worked
examples and why a machine checker cannot do this.

## TRAP — `beans create` is not idempotent
Exact-title check before every create; an unguarded re-run made 14,688
duplicates and corrupted a later corpus-grep. Detail: `library-and-staleness-traps.md`.

## TRAP — an inherited "X is unavailable" is HALF a measurement

2026-09-03: the corpus said *"the ptolemy DB is firewalled; only `4_1`/`5_2`/
`3_1` ship Magma fixtures"*. I carried both halves into a PR body, a bean and a
report. **Firewall: real** (403 on CONNECT, re-verified two ways). **Fixture
list: wrong** — the wheel ships **seven** manifolds; nobody had run `ls`.

**The shape: a claim bundling an ENVIRONMENT fact (a host is blocked) with a
CORPUS fact (what we hold locally).** The environment half ages slowly and is
usually right; the local half is cheap to check and is the one that is wrong.
Enumerate the local surface yourself before repeating either half.

## TRAP — in an UPSTREAM library, grep the statement SHAPE, not the data structure

2026-09-04, `qou-kwoa`. I needed "determinant of a block-diagonal matrix with
blocks of *differing* sizes", grepped Mathlib for `det` ∩ `blockDiagonal'`, got
nothing, and wrote into a PR body that this was a **named Mathlib gap** blocking
the work — with a cost estimate ("~60 lines of permutation combinatorics, and
the dependent version is harder").

Both greppable facts were TRUE: `Matrix.det_blockDiagonal` really is uniform-size
only, and there really is no `det_blockDiagonal'`. **The capability was present
under a different name** — `Matrix.BlockTriangular.det_fintype`
(`LinearAlgebra/Matrix/Block.lean`) gives `M.det = ∏ k, (M.toSquareBlock b k).det`
for fibres of arbitrary, differing size, and a block-*diagonal* matrix is
block-triangular for every `b`. The assembly was 210 lines, not a tranche.

**The shape: I searched for the NAME OF MY DATA STRUCTURE, and the library
indexes by the HYPOTHESIS THAT MAKES THE THEOREM TRUE.** `blockDiagonal'` is
how *I* would build the object; `BlockTriangular` is the weakest condition under
which the conclusion holds, so that is what upstream states it for. Mathlib
generalises aggressively, so the lemma you want is routinely filed under a
*weaker* hypothesis than the one you have.

**Do this instead**: grep the *conclusion* (`det.*∏`, `∏.*det`) and enumerate
the `theorem`/`lemma` heads of the whole plausible file before concluding
absence — `grep -n '^\(theorem\|lemma\|protected theorem\)' <file>` is one
command and would have caught this. This is §"grep the claim SHAPE" applied
outward: same discipline, and an upstream library is where it bites hardest,
because a missing-capability verdict there turns into a scope decision.

**Independent second instance, SAME DAY, different domain.** Sibling PR #6609
(`session_01Prc52Z5Sct7AdeXT2TPq6J`) is titled *"the blocker I recorded was one I
could have read my way past"*: a true caution — *"don't guess the LP's `(A,b,c)`
packing from a producer"* — had been over-generalised into a prohibition, when
the packing is stated plainly at `lp_dual_solver.py:995`. *"Reading it took one
`sed`."*

So the shape is **wider than greps**, and this is the version to carry:
**a blocker recorded from an INFERENCE rather than from the direct read that
would settle it.** Mine inferred absence from a name-shaped grep; theirs
inferred a prohibition from an adjacent caution. Both cost a *scope decision* —
the expensive kind of wrong, because a phantom blocker silently re-plans the
work — and both were one command away. Before recording any blocker: name the
single file or command that would settle it, and run it.

## TRAP — your own two halves disagreeing is a BUG, not a refutation

Testing `tr_M|_(q=1) = 2^(c-n)` for the classical binding floor I got
`c_free = 6` from a cycle count and `tr_M(W_free) = 1/4` from Richardson —
and `1/4 = 2^(c-6)` forces `c = 4`. I published that disagreement as a
refutation of the formula rather than a bug in the count (it was the count:
the permutation is `(0 1)(3 4)`, 4 cycles). The mechanism was the corpus's
own **derived** one, in a probe, a sorry-free Lean file, and the bean I was
appending to. Check a refutation against every other number **in your own
probe** before you write it down. `qou-zrx2`.

**Second instance, three days apart, a different session** (`qou-brng`,
`0be7d66fad`): a Lean exclusion re-proved that `qou-edt7` had landed four
days earlier and proved more generally, plus a "surviving escape" ratio that
was the corpus's own `w(2)/w(1)` with the obvious mechanism already refuted
there. Their generalisation is the one to carry: **a "next direction" line in
a bean or PR body is a novelty claim and needs the checklist exactly as much
as an "open" declaration does** — and run it BEFORE merging, not after.

## TRAP — a text heuristic cannot decide a question about MEANING

Measured 2026-09-04, three detectors read candidate-by-candidate: commit
subjects for "is this done?" **2/12**; bean titles for "duplicates?" **bad both
ways** (it missed the pair it was built for); Lean docstrings for "does the body
compute what the doc claims?" **1/8**. All three were first estimated 3-6x too
optimistic **by their author**, always by reading subjects instead of bodies.

Every FP class is SEMANTIC — a quoted or negated verb on a REOPENING, a
deliberately parked bean, a title template, a doc stating an INTERMEDIATE value.
No regex reaches them.

**Choose what to OPEN with such a tool; never conclude. Read every candidate
before quoting a rate. Never ship a detector whose false positives are CORRECT
artifacts** — sharper than the rate. What works: ask WHEN not what; test the
ANSWER not the source; ask `git log -L`. Tables and all FP classes:
[`detector-precision-measured.md`](detector-precision-measured.md).
