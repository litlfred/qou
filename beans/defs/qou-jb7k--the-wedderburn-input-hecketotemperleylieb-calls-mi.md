---
# qou-jb7k
$schema: bean/1.0.0
title: The Wedderburn input HeckeToTemperleyLieb calls missing now EXISTS — but in a different Hecke carrier (qou-img9), so the TL ideal equality is engineering, not mathematics
status: completed
type: task
priority: normal
created_at: 2026-09-27T07:42:40Z
updated_at: 2026-11-27T17:20:00Z
parent: qou-0cyu
---

Measured 2026-09-27 while looking for the next step after
finrank_traceQuot_eq_catalan (PR #7470). Nothing here is blocked on an owner
decision; it is a measurement that saves the next agent a wrong turn, and it
reframes what is left from MATHEMATICS to ENGINEERING.

## The mathematical input HeckeToTemperleyLieb says it lacks now EXISTS

`QOU/MathlibExt/HeckeToTemperleyLieb.lean` states the arc's open item and prices
its two halves:

  > **Open.** <U_i U_j U_i - v^2 U_i> = traceRadical tr_M ...
  > `subset` is a computation: the trace kills each relator. `superset` says the
  > trace sees *everything* outside the ideal, which is semisimplicity of
  > TL_n(delta) at the relevant delta -- exactly the Wedderburn input this
  > construction was built to avoid needing. The corpus has the positivity half
  > of that (TemperleyLiebTower.yw_pos, terms_zero_of_weighted_sum_zero) and
  > **does not have the block decomposition it would be applied to**. That is
  > genuine mathematics, and it is the whole of what is left.

**It has the block decomposition now.** PR #7470:

  traceQuotEquiv : H_n(q)/rad(wtrace) ~= prod_{l(lam)<=2} M_{f^lam}(R)   general n
  finrank_traceQuot_eq_catalan : (finrank R (H_n/rad) : Z) = catalan (n+1)  general n

both sorry-free. So the sentence above is STALE in its pricing: the Wedderburn
input it calls "genuine mathematics, and the whole of what is left" is supplied.

## But the two do not meet, and the reason is the CARRIER

  - #7470's results are about `QOU.SchurWeyl.Hecke R q q^-1 n`.
  - HeckeToTemperleyLieb's `tlKernel` is a TwoSidedIdeal of
    `HeckeAlgebra R (v^2) M` = `RingQuot (Rel R q M)`
    (MathlibExt/IwahoriHeckeAlgebra.lean:114).

Different RingQuots of different relations. Bridging them is bean **qou-img9**,
and `QOU/IwahoriHecke/CoxeterCarrierEquiv.lean:73` records that qou-img9
"recommends retiring rather than repairing" one of the presentations. So this is
not a lemma away; it is a presentation-consolidation decision.

`QOU/SchurWeyl/HeckeSemisimpleGeneral.lean:69-77` already warns about exactly this
pair and says do not cross them.

## And the relator has NEVER been written in the SchurWeyl carrier

Measured: `grep -rn "U_i U_j U_i\|tlRelator\|TLRel" QOU/SchurWeyl/ QOU/QBeta/`
returns **two hits, both docstrings written in PR #7470 itself**
(WtraceRadicalSemisimple:49, TraceQuotCatalan:33). There is no `U`, no relator, and
no TL-quotient construction in the carrier where the Wedderburn results live.

## So the two honest routes, neither short

**(A) Express the relator in the SchurWeyl carrier and prove it lands in
ker(twoRowProduct).** This needs no bridge and would give the `subset` half
there, hence

    catalan (n+1) <= dim TL_n(delta)      at general n

-- i.e. the LINEAR-INDEPENDENCE half of the planar diagram basis, for free from
the Hecke side, which inverts the usual difficulty (spanning is normally the easy
half). Cost: define `U i := sigma i + 1` in the SchurWeyl carrier and show
`seminormalRep lam (U_i U_j U_i - v^2 U_i) = 0` for every at-most-two-row `lam`.
That is a computation in the Hoefsmit/seminormal matrices and is NOT obviously
short; the classical reason is that the relator is essentially the 3-strand
antisymmetriser, and no antisymmetriser machinery exists in this carrier either.

**(B) Do the carrier bridge (qou-img9).** Would connect #7470 directly to
HeckeToTemperleyLieb's open item and close the `superset` half with the
decomposition already in hand. But qou-img9's own note recommends retiring a
presentation rather than proving an equivalence, so this is a
consolidation decision and not a proof task.

## What NOT to do

Do not read finrank_traceQuot_eq_catalan as progress on the ideal equality. It is
a DIMENSION. The content block hecke-radical-is-temperley-lieb's "a count of
blocks and a count of dimensions are not an isomorphism of algebras" remains TRUE.
What the dimension result removes is the dimension OBSTRUCTION, not the ideal
question.

And do not "fix" HeckeToTemperleyLieb's stale pricing sentence by deleting it --
its `subset`/`superset` split is correct and useful. What is stale is only "does
not have the block decomposition it would be applied to", and the accurate
replacement has to name the carrier, or it will send the next reader to a result
that does not apply.


## 2026-09-27 — THE CARRIER MISMATCH IS CLOSED. It was one matrix lemma; the bridge already existed.

Commit d10ce21d97 on claude/two-row-count-eq-dimhlf-2026-09-27 (PR #7481).
Bean stays open (rule 13a) — its SUBJECT changes, see the bottom.

I had framed this bean as "blocked on a carrier mismatch, opening with a
retire-or-bridge decision". Measured, that was wrong twice.

### WRONG 1 — the bridge was already built, sorry-free

`QOU.IwahoriHecke.CoxeterCarrier.skeinCoxeterEquiv`:

    QOU.SchurWeyl.Hecke K q q^-1 n  ≃ₐ[K]  HeckeAlgebra K (q^2) (AMat n)

needing only `[Field K]` and `q ≠ 0`. That is EXACTLY tlKernel's carrier
`TwoSidedIdeal (HeckeAlgebra R (v^2) M)` at `v := q`, `M := AMat n`. Its own docstring
states the left algebra is "the one carrying the proved-unique Ocneanu trace
(QOU.SchurWeyl.MarkovTraceInstance.wtrace)" — it was built for this purpose, bean
qou-0fmb. Axiom-checked: [propext, Classical.choice, Quot.sound], no sorryAx.

### WRONG 2 — I attributed a retirement recommendation to the wrong object

I cited `CoxeterCarrierEquiv.lean:73` as evidence the corpus prefers retiring this
carrier. That line is about the **Set.univ-indexed `QOU.IwahoriHecke.Defn.IwahoriHecke`**
(bean qou-img9), NOT about tlKernel's carrier — which that very file builds an
equivalence FOR. So the corpus is REPAIRING that carrier, and I used the sentence as
evidence for the opposite. The claim reached PR #7481's body and chat; both corrected.

### What was genuinely missing — and it is the whole gap

`HeckeToTemperleyLieb` states everything over `IsTypeADiagram M Adj`, and inhabits that
hypothesis only at its OWN type-A matrix `coxeterFin`, never at `AMat`. They are equal:

    coxeterFin i j = if i = j then 1 else if adjFin i j then 3 else 2
    AMat n i j     = if i = j then 1 else if (j:N)+1 = i \/ (i:N)+1 = j then 3 else 2

the same disjunction with its disjuncts swapped, since
`adjFin i j := i.val + 1 = j.val \/ j.val + 1 = i.val`. One `funext; split_ifs;
rfl/tauto`.

### Landed — QOU/IwahoriHecke/TLCarrierBridge.lean

    coxeterFin_eq_AMat    the matrix equality
    isTypeADiagram_AMat   the existing witness, transported along it
    skeinToTL             heckeToTL composed with skeinCoxeterEquiv
    tlKernelPulled        tlKernel as TwoSidedIdeal (QOU.SchurWeyl.Hecke K q q^-1 n)

`tlKernelPulled` has the SAME TYPE as `traceRadicalIdeal (wtrace ...)`. That it
typechecks IS the content: the two ideals are now comparable and the equality is
STATABLE. The deliverable is a type, not a proof. Generic over `[Field K]`; `wtrace`
appears only in prose, so no R enters (check-sidecars: "no R, generic OK").

Verified: RC=0, 0 errors, **0 warnings**; all three new decls plus skeinCoxeterEquiv
[propext, Classical.choice, Quot.sound], sorryAx 0.

### 🛑 WHAT IS STILL OPEN — the bean's subject is now MATHEMATICS, not engineering

1. **The ideal equality itself**: is `tlKernelPulled = traceRadicalIdeal (wtrace ...)`,
   i.e. do the TL relators generate the WHOLE Markov-trace radical? Untouched. Nothing
   in the new file asserts it and no vacuous theorem stands in for it. This is what
   would upgrade `finrank_traceQuot_eq_catalan` (a DIMENSION) to an actual isomorphism
   with TL_n(delta).
2. **That `tlKernel` is generated BY the relators** — `HeckeToTemperleyLieb`'s own
   docstring separates this from `heckeTLEquiv` and does not state it.
3. **Tower compatibility**, which `CoxeterCarrierEquiv` explicitly disclaims: it is one
   equivalence per fixed `n` and is NOT shown to commute with the level inclusions. Any
   argument transporting a tower-level statement across the bridge needs that first.

So: no owner decision is pending on this bean any more. There is nothing to retire and
nothing to bridge — item 1 is a mathematics problem and is the live frontier.


## 2026-09-27 (later) — the SUBSET half is now ONE statement, not a vague target

Commit c42263ad9b (PR #7481). Documentation in TLCarrierBridge.lean; no new theorem.

Earlier today I wrote in that file that the subset half is "the concrete one -- the
corpus has tlRelator_mem_ker but no theorem placing the relators in rad(wtrace)".
True, and much weaker than what is actually available.

`rad(wtrace)` is CHARACTERISED, at general n, sorry-free:
`WtraceRadicalTwoRow.mem_rad_iff_twoRow_blocks_vanish` --

    (forall b, wtrace q hq0 hq2 n (x * b) = 0)
      <-> forall (d : YoungDiagram) (hd : d.cells.card = n + 1), d.rowLen 2 = 0 ->
            seminormalRep q hq0 hq2 n hd x = 0

rad(wtrace) is EXACTLY the three-row part. Convention D is what makes it true: the
Ocneanu weight of a three-row shape vanishes at z = q^3/(q^2+1), so those blocks are
invisible to the form and impose no condition.

Substituting it, the subset half becomes a single representation-theoretic claim with
no ideals or radicals in it at all:

  for every shape d with d.rowLen 2 = 0, the seminormal representation kills the
  Temperley-Lieb relator

i.e. the classical fact that the at-most-two-row irreducibles of H_n(q) factor through
the TL quotient -- equivalently that the three-strand antisymmetriser acts as zero on
a shape iff that shape has at most two rows.

### 🛑 The near-miss, named so it is not mistaken for the result

`QBeta.TemperleyLiebTower.conventionD_kills_antisymmetriser` is about the Markov
WEIGHTS: it derives y_13 = 0 from the convention-D pin. It says NOTHING about how the
antisymmetriser acts in a representation. Weight-level vanishing and
representation-level vanishing are different claims and only the first is proved. An
agent grepping "antisymmetriser" lands on it and can easily read it as the target.

NOT attempted here. It needs the Hoefsmit/seminormal matrices on two-row shapes and
is a real piece of work, not a composition of things already present -- unlike every
other step this arc has closed today.

Bean stays open (rule 13a). Its three open items are unchanged; item 1 is now this
one sharp statement rather than a vague direction.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-0cyu`: old parent `qou-weeq` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.

## 2026-11-27 — ⊆ half settled, with a convention correction (PR #9482, merged 17f16a0d22)

`BraidKnotOctonion/TLKernelConvention.lean`, sorry-free (axioms `propext`, `Classical.choice`, `Quot.sound`); full 155-module cone rebuilt from main with `lean-direct-cone.sh -B`, ok=155.

- **The plain inclusion is FALSE.** `tlKernelPulled_not_le_rad`: at n = 2 the pulled-back relator lies in `tlKernelPulled` and not in `rad(wtrace)`. `skeinCoxeterEquiv` sends σᵢ ↦ q⁻¹Tᵢ, so Uᵢ = Tᵢ + 1 lives on the q (same-row) eigenspace; on the one-row block (3) the relator is (q²+1)(q⁴+q²+1) ≠ 0. So the relator kills ≤2-**column** blocks while `rad(wtrace)` is cut out by ≤2-**row** blocks.
- **The twisted inclusion HOLDS at every n.** `theta_mem_rad`: θ(tlKernelPulled) ⊆ rad(wtrace) over ℝ, q ≠ 0 not a root of unity, θ: σᵢ ↦ (q − q⁻¹) − σᵢ = −σᵢ⁻¹ (an involution, `theta_theta`). Core `eq_zero_of_twoRow`: on a ≤2-row shape the joint −q⁻¹ eigenspace of adjacent seminormal generators is zero (pigeonhole on rows of k, k+1, k+2 plus one admissible swap). Passed to the kernel through `heckeTLEquiv`.
- **Still open:** the reverse inclusion rad(wtrace) ⊆ θ(tlKernelPulled). Tracked on `qou-tlrv`. This bean stays open (rule 13a: the ideal equality is an open conjecture).

## 2026-11-27 — ideal equality closed (PR #9488, see `qou-tlrv`)

tlKernelPulled = θ(rad(wtrace)) exactly. The question in this bean's title is answered. Left open for the owner to close.

## 2026-11-27 — completed (owner chose the recommended option)

Closed: tlKernelPulled = θ(rad(wtrace)) is a theorem on main (`TLKernelEquality.mem_tlKernelPulled_iff`, #9488), with the untwisted inclusion refuted (`TLKernelConvention.tlKernelPulled_not_le_rad`, #9482).

