---
# qou-88nf
$schema: bean/1.0.0
title: 'Conjecture carrier: BlowupYekutieli — fabricated trivial-zero instance, asserts nothing'
status: completed
type: task
priority: normal
created_at: 2026-08-29T19:46:36Z
updated_at: 2026-08-30T13:07:33Z
parent: qou-rq9n
---

Carrier at ConditionalClasses.lean:79; instance `blowup_yekutieli_canonical` at :113.
Field: `exists_blowup_rate : forall (T : R), 0 <= T -> exists r : R, 0 <= r /\ r <= 1 + T`.
Discharged `<0, le_refl 0, by linarith>`.

Docstring promises "the blow-up exponent is bounded above by an explicit
constant determined by the substrate scale"; the encoded bound is `1 + T`,
which involves no substrate scale, and is satisfied by r = 0 -- i.e. by NO
blow-up, the negation of the claim the class is named for.

Bound as `[BlowupYekutieli]` in **4** files (the only one of the five not at 5).
Ledger entries: 0. Parent: qou-rq9n.



## STILL OPEN 2026-08-30 — and now the ONLY vacuous carrier in the file (PR #6122)

Its three siblings were re-encoded and left the vacuous population; `CriticalExponent`
had already. This one could not be, and the reason is specific rather than effort:

**The docstring names a bound it never gives.** "An explicit constant determined by
the substrate scale" says a constant exists and not which. The encoded bound
`1 + T` involves no substrate scale at all and is satisfied by `r = 0` — by NO
blow-up, the negation of the claim the carrier is named for.

The other three were fixed by transcribing a claim their docstrings already made.
Writing a bound here would mean **choosing the constant myself**, which is the step
separating transcription from invention: `r <= f(q0)` for an `f` I picked would
look exactly like the other three fixes and be a fitted value wearing their clothes.

**What closing it needs**, so this is not re-derived: the Yekutieli blow-up rate as
an explicit function of the substrate modulus, from the source `conj:blowup-yekutieli`
points at. With that in hand the encoding is the same shape as its siblings — the
exponent as a class parameter, the field bounding it by that function, and the gate
a refutation probe showing some rate is excluded.

Stated at the declaration in ConditionalClasses.lean so a reader hits it there.



## MEASURED 2026-08-30 — the rate is NOT IN THE CORPUS, and the name is borrowed

Full write-up: `docs/audits/2026-08-30-blowup-yekutieli-has-no-source.md`.

I went looking for "the Yekutieli rate as an explicit function of the substrate
modulus", which is what I said this bean needed. **It is not there, and the
reason is structural rather than a gap in my search.**

**The corpus's Yekutieli is Amnon Yekutieli, *Central Extensions of Gerbes*
(Adv. Math. 2010) — pure algebra.** Counted over live content: "Yekutieli
lifting" 92, `YekutieliTriple` 86, "Yekutieli obstruction" 45, "Yekutieli
Stokes" 29, "Yekutieli tower" 6, "Yekutieli volume" 2. **Yekutieli blow-up
rate or exponent: 0.** Every use is the gerbe-lifting/obstruction framework or
the non-abelian Stokes theorem in the derivation chain.

**Six-path corpus-grep, all negative:** docs/audits (only this carrier's own
trail); content (`blow-up exponent` appears ONCE, in the carrier's own
docstring); computations (a volume witness, rest `_deprecated/`);
docs/coordination (one hit and it says *"Not the q-NS PDE solve (blowup
exponent) — survey research target"*, i.e. recorded as NOT DONE); library —
3 ingested docs mention Yekutieli, **none** pairs him with blow-up; beans.

**The sharper finding: its conjecture block does not exist.** The four siblings
each have one — q-aubin-lions.ts, p5-counterexample.ts, p2-critical-exponent.ts,
regularity-breakdown.ts. **Zero `.ts` blocks declare `conj:blowup-yekutieli`**,
yet the Lean cites it. That is exactly why transcription was impossible here and
worked for the other four: there was no upstream statement.

A `p3-blowup-yekutieli` block DID once exist (ch10-fluid-dynamics/,
ch6-descartes-universe/, plus a .lean) and is gone. Recovering its last
committed .md does not help — its content is the REGULARITY-BREAKDOWN argument
(smoothness as lifting, `v` smooth iff `kappa_n(v) = 0`), with no blow-up
exponent in it.

**This is the borrowed-name class** that sibling bean `qou-0avp` targets: named
after an external theory whose statement is entirely local. Scope (a), not (b) —
this says the rate is not HERE, not that none exists.

**AUTHORIAL, three options, none mine:**
1. Write the missing conjecture block stating the rate; then transcribe as with
   the other four.
2. **Rename** — if the intended content is the lifting obstruction (which is
   what the corpus's Yekutieli material IS, and what the deleted p3 block
   contained), the encoding should be against `kappa_n`, not a blow-up bound.
3. **Retire it** — one live consumer leg remains, the fourth conjunct of
   `qNS_cone_full_composition`, which is the one conjunct still satisfied by zero.

**Recommendation (my judgement, not a finding): option 2.** The corpus has
substantial Yekutieli *lifting* material and none about blow-up, so the name most
likely drifted from the obstruction framework onto a blow-up claim it never
described. But renaming a conjecture carrier is an authoring decision.

## 🛑 CORRECTION 2026-08-30 (bean `qou-4670`) — the block is NOT deleted, and this changes the disposition

`docs/audits/2026-08-30-blowup-yekutieli-has-no-source.md` asserted that the
`p3-blowup-yekutieli` block "did once exist ... none of which is on disk now".
**Wrong.** It moved. It is live at
`content/quantum-observable-universe/lifting-and-descent/p3-blowup-yekutieli.{ts,md,lean,qa.json}`.

How the error happened: I grepped for `conj:blowup-yekutieli` and for the old
chapter directories, found nothing, and stopped. The live block's label is
**`prop:blowup-yekutieli`** — a proposition, not a conjecture — and ten other
blocks `interprets`/`uses` it. So "0 .ts blocks declare `conj:blowup-yekutieli`"
was literally true and the inference from it ("the citation resolves to
nothing", "there was no upstream statement to transcribe") was false.

**What the live upstream carrier holds** (`QOU.FluidDynamics.BlowupYekutieli`,
`lifting-and-descent/p3-blowup-yekutieli.lean:49`):

    class BlowupYekutieli where
      obstruction : ℕ → ℕ
      smooth : Prop
      smooth_iff_all_obstructions_vanish : smooth ↔ ∀ n : ℕ, obstruction n = 0

with a derived, sorry-free `theorem blowup_yekutieli` getting the blow-up
direction by contraposition + `not_forall`. A §3b-cond non-degenerate carrier.

The local `QOU.AlgebraicSubstrate.BlowupYekutieli` is `∃ r, 0 ≤ r ∧ r ≤ 1 + T`.
These are not weakening and strengthening of one proposition; they are two
different propositions sharing a name.

**What survives:** the six-path grep and the headline finding are unaffected —
there is no Yekutieli blow-up RATE anywhere in the corpus, so no bound can be
transcribed. The borrowed-name observation (`qou-0avp`) stands.

**Recommended disposition — my judgement, not a finding.** Option 2, and it is
no longer speculative: re-encode the local class against the upstream
obstruction statement, and correct its `-- Ref:` from the non-existent
`conj:blowup-yekutieli` to the live `prop:blowup-yekutieli`. That needs no new
mathematics, no rate, and no number chosen by an agent — the statement exists,
is proved-from upstream, and is refutable.

Whether the NAME should survive is separate, is the borrowed-name question, and
is genuinely authorial. Transcribing the content does not settle it and can be
done under either name.

Not done on this branch: it is a distinct encoding change with its own consumer
updates (`blowup_yekutieli_r_exists`, `qNS_combined`, the fourth conjunct of
`qNS_cone_full_composition`), and the branch it would ride on is already
carrying the CriticalExponent de-boxing.

## CLOSED 2026-08-30 — REPLACED, not re-encoded

The carrier now states the upstream `prop:blowup-yekutieli` claim:

    class BlowupYekutieli (obstruction : ℕ → ℕ) (smooth : Prop) : Prop where
      smooth_iff_all_obstructions_vanish : smooth ↔ ∀ n : ℕ, obstruction n = 0

Transcribed verbatim from `QOU.FluidDynamics.BlowupYekutieli`; both parameters
are class parameters because `Prop` classes cannot carry data.

**This is a REPLACEMENT and the distinction matters for anyone reading old
code.** The previous field was about a blow-up *rate*
(`∀ T ≥ 0, ∃ r, 0 ≤ r ∧ r ≤ 1 + T`, satisfied by `r = 0` — by *no blow-up*).
The new one is about obstruction-class *vanishing*. Two different propositions
that shared a name, so a `[BlowupYekutieli …]` binder written before today does
not mean what one written after it means.

**What unblocked it.** The audit finding that "the rate is not in the corpus"
stands and no bound was invented. What was wrong was the companion claim that
"its conjecture block does not exist" — true of the `conj:` label, false of the
corpus. The block is live in `lifting-and-descent/` under `prop:`, with ten
blocks interpreting or using it; it had moved chapters. Once found, the
transcription needed no rate at all.

**Refutable and satisfiable**, in
`docs/audits/2026-08-30-qns-carriers-are-refutable.lean`:
`¬ BlowupYekutieli (fun _ => 0) False`; satisfiable trivially by
`(fun _ => 0, True)` and *substantively* by an obstruction nonzero at level 3
against `smooth = False` — the actual blow-up case.

Consumers updated: `blowup_yekutieli_r_exists` → `blowup_yekutieli_iff_obstruction`
(derives the blow-up characterisation by `not_forall`, mirroring upstream),
plus `qNS_combined` and `qNS_cone_full_composition`, whose fourth conjunct was
the last leg in the file still satisfied by zero. The `-- Ref:` is corrected
from the non-existent `conj:blowup-yekutieli` to `prop:blowup-yekutieli`.

**All five carriers under `qou-rq9n` are now done.**

Verified lean-direct, exit 0 / 0 errors on all four affected files.
