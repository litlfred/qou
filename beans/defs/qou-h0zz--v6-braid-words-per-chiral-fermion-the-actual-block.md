---
# qou-h0zz
$schema: bean/1.0.0
title: 'V6: braid words per chiral fermion -- the actual blocker for T(t)'
status: completed
type: task
priority: normal
tags:
    - 8f-gen
    - reorg-2026-10-04
    - 8f-open
created_at: 2026-08-10T18:34:14Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
---

sm-open-problems.md names this itself: hypercharge Y open, 'framework braid words
per chiral fermion STILL MISSING'.

This is the real blocker, upstream of everything else on the T(t) front. Without a
braid word per chiral fermion there is nothing to read t off, so T(t) is a free
label BY CONSTRUCTION -- which is exactly why the published battery returns a
tautology (TwistBatteryVacuity.lean: the battery collapses to sum(t) = 3Q, and
4 = 1x2x2x1 is multiset counting).

WHAT EXISTS: braid words for the HADRON sector --
  gluon unit        sigma_0 sigma_1^-1      (writhe 0)
  Borromean baryon  B_3 = (sigma_0 sigma_1^-1)^3  (writhe 0)
  Hopf link L_H     from the L+/L- terms
  lepton carriers   e- = T(2,3) trefoil, nu = unknot (KNOT types, not braid words)
WHAT IS MISSING: a braid word per CHIRAL fermion (u_L, d_L, e_L, nu_L and the RH
singlets). The lepton rows are given as knot types only, and chirality is not
represented at all.

NOTE the chirality problem is now sharp (LeptonNumberCarrierChirality.lean): the
carrier cannot be an unframed knot type, so 'e- = trefoil' is not enough -- a
braid word (or framed object) is required for the mirror to act freely.
BLOCKED-BY: V5 (which framing) determines what t even means.


RESULT 2026-08-10 — the braid words are NOT missing; the corpus already fixes them.

chi=-6 constraint: 'T(2,n) with odd n<=7 exhaust the fermion spectrum; electron
T(2,3), neutrino T(2,1)'. And T(2,n) IS the closure of sigma_1^n in B_2. So:
  nu_e = sigma_1^1   (w=+1)      nubar_e = sigma_1^-1 (w=-1)
  e-   = sigma_1^3   (w=+3)      e+      = sigma_1^-3 (w=-3)
  gen2 = T(2,5) = sigma_1^5      gen3 = T(2,7) = sigma_1^7
  baryon B_3 = (sigma_0 sigma_1^-1)^3 (w=0);  gluon unit (w=0)

This RESOLVES the chirality obstruction (LeptonNumberCarrierChirality.lean):
nu and nubar are DIFFERENT BRAID WORDS (w=+1 vs -1) though both close to the
unknot. The mirror acts freely at braid level exactly as predicted.

CANDIDATE FOUND: L(beta) = sign(writhe(beta)), parameter-free, matches 6/6
corpus rows (both leptons, both antileptons, baryon, gluon unit). Consequence:
Y = B - L closes all four LH rows (u,d = 1/3; nu,e = -1).
computations/chiral_fermion_braid_words_probe.py

NOT A CLOSURE -- three caveats:
 1. sign() is a CHOICE of function, not derived from the framework.
 2. The QUARK braid word is still NOT in the corpus; w=0 is ASSUMED (motivated by
    the gluon unit being writhe-balanced). Every quark row rests on it.
 3. Chirality L vs R is still unrepresented -- no distinct word for u_L vs u_R.

KEY CONSEQUENCE for the writhe-independence tension: L = sign(w) is
writhe-DEPENDENT, and that is FINE. Y = B - L still does not factor through w
because B varies at fixed w. So the 'second invariant independent of the writhe'
is B (mu-bar_123), NOT L. The apparent L-needs-framing vs Y-needs-independence
collision dissolves: L needs the BRAID WORD (which carries writhe), not a free
framing datum.


---

## 🛑 SCOPE CORRECTION — the LEPTON half of this is already derived, sorry-free, and verified (2026-10-10)

This bean's title calls braid words per chiral fermion *"the actual blocker for
T(t)"*. That is **half true as of 2026-08-17** and the other half is on a
**`scrapped`** bean, which is why it keeps being reported as wholly open — I did
exactly that in four places today before reading it.

**The carrier is `htw2`** (`beans/defs/htw2--gap-per-chiral-fermion-framed-braid-words-for-strand-twist-total.md`,
294 lines, status **`scrapped`** as a duplicate of `qou-kebu` in the 2026-10-04
reorg). Its *content* was never retracted — only the work item was closed — and
the §path-6 rule about reading `scrapped` beans is exactly what finds it.

### What is DERIVED (not enumerated), verified on `main` `3c0351a40da` today

A framed braid word **does** exist for the leptons, from the corpus's own
`knot-particle-dictionary.md:4` (*"Fermions (n odd) are KNOTS (1 component) …
Quarks are Borromean-linked unknots"*):

    beta_nu = sigma1 sigma2  in B_3,  framing t = (0,0,0)

its closure is the unknot — one component, transitive permutation — so
component-constancy forces a **constant** framing and the pinned total fixes the
value.

| decl | file | gives |
|---|---|---|
| `lepton_framing_determined` | `ComponentFraming.lean` | transitive π + total 3Q ⟹ `t ≡ Q` |
| `nu_framing_is_zero` | same | `Q = 0` ⟹ ν = `{0,0,0}` |
| `nu_distinct_multiset_excluded` | same | a knot closure cannot carry an injective framing ⟹ `{-1,0,1}` **refuted**, and this needs no total at all |
| `e_framing_is_neg_one` | same | e = `{-1,-1,-1}`, derived |
| `d_multiset_forced` | `SignCoherentTwist.lean` | range + total −1 + coherence ⟹ `{-1,0,0}` |
| `coherent_iff_all_same_sign` | same | coherent ⟺ all ≥ 0 or all ≤ 0 |
| `cancel_preserves_total` | same | the reduction step fixes the total |

**Verified rather than taken on trust**, since a bean is not a primary source:
`lean -DautoImplicit=false -s 65536` on both files → **rc=0, 0 diagnostic
lines** (status captured directly, not through a pipe); `ComponentFraming.lean`
304 lines, `SignCoherentTwist.lean` 226 lines, and **0 `sorry` / 0 `axiom` /
0 `native_decide`** in each. All 7 declarations above resolve by name.

**And sign-coherence is no longer an import.** `htw2`'s own later section
upgrades it: because the twist axiom forces `θ_V = q^{1/2}·id_V` on the defining
representation, `θ_V ⊗ θ_V⁻¹ = id` **as morphisms**, so a `(+1,−1)` strand pair
is *ribbon-invisible* and cancelling it rewrites the same state rather than
choosing a different one. The two survivors sign-coherence excludes are the
**un-reduced spellings** of the two it keeps (`d {-1,-1,1} → {-1,0,0}`,
`ν {-1,0,1} → {0,0,0}`). So the residual went **1·2·2·1 → 1·1·1·1**.

### What is STILL OPEN — and this is what this bean should carry

1. **The TOTAL twist is pinned by the SM target**, `T = 3Q`, not computed. `htw2`
   item 1 says so explicitly and nothing above changes it. Deriving `Q(f)` for an
   individual chiral fermion is the real open object; the framework's derived
   `Q = w/2` is a **hadron-level** result and assigns no writhe to a single
   chiral fermion.
2. **The quark side is CONSISTENT, not derived.** Identity-π on the 3-component
   Borromean braid *leaves* `{0,1,1}` available — a transitive π would have
   killed it — which is a real cross-check that passes, and is not a derivation.
3. **Chirality is untouched** — that is `qou-wqto`, and no braid word
   distinguishes `u_L` from `u_R`.
4. **The `1/3` normalisation** (`Q_twist = T/3`) is still the Bilson-Thompson
   helon precedent, not derived.
5. `conj:sm-hypercharge-invariant` stays **open**, and per rule 13a nothing here
   closes it.

### The reusable lesson, because it is the epic's own rule unapplied

The epic `qou-8lxd` records: *"before working a bean, read the beans it cites AND
the beans that cite it."* I wrote that rule after measuring that 5 of 13 bodies
across two fronts were stale against a sibling bean — and then recommended
`htw2` as "the root blocker, highest leverage" **without opening it**, four times,
on the strength of its title. A `scrapped` bean with 294 lines of verified
sorry-free Lean is the sharpest form of that trap: the status says "ignore me"
and the body holds the answer.


---

## The quark side, measured: `u` is forced WITHOUT the interpretive step — and coherence is load-bearing at only two of the four fermions (2026-10-11)

Working item (c) of this bean's open set — derive the quark framing the way the
lepton one was derived. The result is a **negative about where the framework
does work**, and it is more useful than the derivation would have been.

### What the corpus did not have

Corpus-grepped before writing anything: `u_multiset_forced`, any
positive-total mirror of `no_positive_of_negative_total`, and any bean mentioning
a forced `u` multiset are **all absent** — 0 hits across `folio/**/*.lean`
(excluding `.lake`) and 0 across `beans/defs/`. So this is new Lean, not a
re-derivation.

### Measured, by exhaustive enumeration over `{-1,0,1}³` (exact integers)

| `T` | multisets, no coherence | with coherence | any mixed-sign assignment reaches `T`? |
|---:|---|---|---|
| −3 (**e**) | `(-1,-1,-1)` | same | no |
| −2 | `(-1,-1,0)` | same | no |
| −1 (**d**) | `(-1,-1,1)`, `(-1,0,0)` | `(-1,0,0)` | **yes** |
| 0 (**ν**) | `(-1,0,1)`, `(0,0,0)` | `(0,0,0)` | **yes** |
| +1 | `(-1,1,1)`, `(0,0,1)` | `(0,0,1)` | **yes** |
| +2 (**u**) | `(0,1,1)` | same | no |
| +3 | `(1,1,1)` | same | no |

**Sign-coherence — the one interpretive step in this whole arc — is load-bearing
only at `T ∈ {−1, 0, +1}`.** Of the four first-generation fermions, exactly two
sit in that window: `d` (`T = −1`) and `ν` (`T = 0`). **`u` (`T = +2`) and `e`
(`T = −3`) are forced by range and total alone.** The arc's earlier write-up
credits all four to coherence-or-component-constancy; that over-attributes two
of them.

### Lean added (additive — no existing declaration touched)

In `QOU/StandardModel/SignCoherentTwist.lean`:

| decl | hypotheses | gives |
|---|---|---|
| `u_multiset_forced` | `hrange`, `hsum = 2` — **no `SignCoherent`** | `u = {0,1,1}` in one of three orderings |
| `no_mixed_sign_at_total_two` | `hrange`, `hsum = 2` | `∀ i, 0 ≤ t i` — the alternative coherence would exclude does not exist |
| `coherent_of_total_two` | `hrange`, `hsum = 2` | `SignCoherent t` — at `T = 2` coherence is a **consequence**, not an assumption |
| `no_negative_of_positive_total` | `hsum > 0`, `hcoh` | the mirror of `no_positive_of_negative_total`, for the general positive case |

Contrast with the existing `d_multiset_forced`, which **does** take
`SignCoherent` and provably needs it (`d_mixed_sign_not_coherent`).

### The finding, stated as a negative

**For `u` the framework's component structure does no work.** Leptons differ in
kind: there "a closure is a knot" ⟹ transitive π ⟹ constant framing *forces*
the answer (`ComponentFraming.lepton_framing_determined`). For quarks the
Borromean identity-π makes component-constancy **vacuous**, and what determines
the multiset is integer arithmetic on a range the framework did not derive.

So an agent looking for a framework mechanism that picks `u`'s multiset is
looking for something `hrange` and `hsum` have already settled. This closes
item (c) as a question — not by deriving it, but by showing there is nothing
there to derive.

### What this does NOT change — do not read it as progress on the conjecture

- **The TOTAL is still pinned by the SM target**, `T = 3Q`. Item 1 of this bean
  is untouched, `Q(f)` for a single chiral fermion is still underived, and the
  framework's `Q = w/2` is still hadron-level.
- **`hrange` — entries in `{-1,0,1}` — is itself an input**, not derived here.
  If the range were wider, `T = 2` would not be unique, so the `u` result is
  conditional on it exactly as everything else in this arc is.
- **Chirality is untouched** (`qou-wqto`): no braid word separates `u_L` from
  `u_R`, and nothing above addresses it.
- **The `1/3` normalisation** is still the Bilson-Thompson helon precedent.
- `conj:sm-hypercharge-invariant` stays **open**. Per rule 13a nothing is closed.

### The corpus already had the CONVERSE, and the two run in opposite directions

`ComponentFraming.u_multiset_forces_nontransitive` (line 147) proves
**multiset ⟹ braid**: `{0,1,1}` is non-constant, so a transitive π would kill
it, hence `u`'s closure must be non-transitive — multi-component, consistent
with Borromean. That is the cross-check this arc records as "passing".

`u_multiset_forced` is the **other direction**: **range + total ⟹ multiset**.
Neither implies the other, and having both is what makes the accounting
complete — the braid constrains the multiset's *shape* (non-constant), and the
arithmetic pins the multiset *exactly*. What neither supplies is the total.

Declaration names verified against the live files rather than carried from the
predecessor bean: `ComponentFraming.lean` lines 97-300 (14 declarations,
including `lepton_framing_determined` : 246, `nu_framing_is_zero` : 261,
`nu_distinct_multiset_excluded` : 276, `e_framing_is_neg_one` : 287,
`u_multiset_available_at_identity` : 300).

Main's last 200 commits touched **nothing** under
`folio/quantum-observable-universe/lean/QOU/StandardModel/`, so this is not
racing a sibling.

### Verification record, including the red run

The first `lean`-direct run of these four was **rc=1, RED** — one error, in
`coherent_of_total_two`:

    error: omega could not prove the goal: a possible counterexample may
    satisfy  c <= -1,  -1 <= b <= 1,  -1 <= a <= 1,  1 <= a + b <= 3
    where a := t 1, b := t 2, c := t i

The *claim* was fine; the **proof** was wrong — and **my first diagnosis of it
was also wrong**, which is the part worth recording.

I read the error as being in `coherent_of_total_two` and blamed a
pattern-`intro` on a `Prop`-valued `def`. Rewriting that proof changed nothing:
the second run returned the **identical** error. Line 300 is not in
`coherent_of_total_two` at all (that starts at 303) — it is the closing `omega`
of **`no_mixed_sign_at_total_two`**, which begins at 293.

The actual bug: that theorem concludes `∀ i, 0 ≤ t i`, over an **arbitrary**
`i : Fin 3`, while I supplied only `hrange 0`, `hrange 1`, `hrange 2`. So omega
had no constraint on `t i` and the counterexample it printed says exactly that
(`c := t i`, `c ≤ -1`, with only `t 1` and `t 2` bounded). I had copied the
hypothesis pattern from `d_multiset_forced`, whose conclusion is about `t 0`,
`t 1`, `t 2` *specifically* — where three `have`s are sufficient. Fixed with
`intro i` + `fin_cases i <;> omega`.

Two reusable lessons, the second more expensive than the first:

1. **A `∀ i` conclusion over `Fin n` needs case analysis, not three `have`s.**
   The sufficient-for-a-concrete-index pattern looks identical and is not.
2. **Read the error's line number against the declaration boundaries before
   theorising.** I attributed an error to the declaration *after* the one that
   raised it, rewrote a correct proof, and spent a second four-minute
   verification confirming nothing. Lean reports the first error only, so a
   later declaration's status was never in evidence either way.


---

## Lean GREEN on the fourth run — three declarations, one dropped (2026-10-11)

`folio/quantum-observable-universe/lean/QOU/StandardModel/SignCoherentTwist.lean`,
`lean -DautoImplicit=false -s 65536`, exit status captured directly:

    rc=0   0 diagnostic lines   0 sorry   0 axiom   0 native_decide   0 ': True'

| decl | hypotheses | gives |
|---|---|---|
| `u_multiset_forced` | `hrange`, `hsum = 2` — **no `SignCoherent`** | `u = {0,1,1}` in one of three orderings |
| `no_mixed_sign_at_total_two` | `hrange`, `hsum = 2` | `0 ≤ t 0 ∧ 0 ≤ t 1 ∧ 0 ≤ t 2` |
| `no_negative_of_positive_total` | `hsum > 0`, `hcoh` | mirror of `no_positive_of_negative_total`, general positive case |

Contrast the existing `d_multiset_forced`, which **does** take `SignCoherent`
and provably needs it (`d_mixed_sign_not_coherent`).

### `coherent_of_total_two` — DROPPED, and why that is the honest disposition

`SignCoherent t` at total `2` is **true** and follows from
`no_mixed_sign_at_total_two`. Stating it needs `0 ≤ t j` at the existential's
**arbitrary** index, i.e. the `∀ i, 0 ≤ t i` form, and that form is not cheaply
available: `fin_cases i` leaves goals mentioning `t ((fun i => i) ⟨0, ⋯⟩)`, a
beta-redex `omega` will not identify with the `t 0` of `hrange 0`. The proof
fails on `Fin` normalisation, not on mathematics.

Per the three honest dispositions (prove / state-with-`sorry`+`-- Ref:` / drop),
**drop** was correct here because nothing consumes it and the finding does not
rest on it. A docstring in its place records the obstruction so the next agent
does not rediscover it.

### Four rounds, three of them my own error — the reusable part

| run | result | what I believed | what was true |
|---|---|---|---|
| 1 | `rc=1`, 1 error `:300` | the error was in `coherent_of_total_two` | **wrong declaration** — `:300` is the closing `omega` of `no_mixed_sign_at_total_two` (begins `:293`); `coherent_of_total_two` begins `:303` |
| 2 | `rc=1`, **identical** | fixed by rewriting that proof | confirmed nothing; four minutes spent rewriting a proof that was never the problem |
| 3 | `rc=1`, 2 errors `:301` | real bug: `∀ i` over an arbitrary index supplied with only `hrange 0/1/2` | correct, and the fix exposed a *second* layer — the `fin_cases` beta-redex |
| 4 | `rc=0` | — | restated concretely + dropped the corollary |

Three lessons, in order of how much they cost:

1. **Check the error's line number against the declaration boundaries before
   theorising.** Lean reports the **first** error only, so a later
   declaration's status is not in evidence either way — I read silence about
   `coherent_of_total_two` as information about it.
2. **A `∀ i` conclusion over `Fin n` needs case analysis, not three `have`s.**
   The sufficient-for-concrete-indices pattern (`d_multiset_forced`) looks
   identical and is not. I copied it across that boundary.
3. **`fin_cases` is not the end of it.** It discharges the quantifier and
   leaves terms `omega` cannot match. On `Fin 3`, prefer stating the concrete
   conjunction, which is what every consumer wants anyway.

### A grep gate this file would have failed forever

After the drop, `grep -c '\bsorry\b'` on this file returned **1** — matching my
own docstring sentence *"Dropped rather than left as a `sorry`"*. No real
`sorry` existed: the match sat inside a `/-! … -/` block, and `rc=0` with
**zero** diagnostic lines is independent proof, since Lean warns
`declaration uses 'sorry'` for every real one.

This is the trap the corpus already records elsewhere — *"every `sorry` match
in them is a docstring saying 'no `sorry`'"*. Reworded to *"left unproved"* so a
word-grep gate reads 0, rather than leaving a permanent false positive for
whoever runs one next. Re-verified after the reword: the edit is inside a
module docstring and cannot change elaboration, but it was re-run rather than
assumed.


---

## 🛑 CORRECTION to this bean's own open-set list: "chirality is untouched" is WRONG (2026-10-11)

The appends above list, among what stays open:

> **Chirality is untouched** (`qou-wqto`): no braid word separates `u_L` from
> `u_R`, and nothing above addresses it.

That is `qou-wqto`'s **title**, which is stale against `qou-wqto`'s **body**.
Measured: the grading is **constructed** (V10, 2026-08-16,
`ChiralityGradingConstruction.lean`, `rc=0`, 16 declarations) and reproduces the
corpus's own chirality bit pointwise on all eight gen-1 states; Type-B folding
is **excluded** from supplying the involution (V11,
`TypeBFoldingChiralityObstruction.lean`, `rc=0`), because V10 needs the
involution fixed-point free while the folding conjecture fixes stable matter by
construction.

What is actually open on `qou-wqto` is narrower: **the geometric identification
of the Reeb involution on the physical state space** (CR geometry), whose only
corpus statement is a one-paragraph content block that asserts it.

**This is the same error as the `htw2` correction above, one bean over** — and I
made it in the same append that recorded the `htw2` lesson. The common cause is
reading a title out of a bean **listing**, where no body is visible; it is not
about `scrapped` status, since `htw2` is scrapped and `wqto` is `todo` and both
failed identically. Full record on `qou-wqto`.

Nothing else in this bean's open set changes: the total is still pinned by
`T = 3Q`, `hrange` is still an input, the `1/3` normalisation is still the helon
precedent, and `conj:sm-hypercharge-invariant` stays open.

## Progress (2026-11-16, PR #8200)
- [x] Formalized `writheSignLeptonNumber`, `scaledLeftHypercharge`, `carrier_writhe_sign_and_hypercharge_cancellation`, and `writheSignLeptonNumber_neg` in `folio/quantum-observable-universe/lean/QOU/Eightfold/TauAnchoredRatioChiralBraidWritheAndSpectralCubicPowerSums.lean` + 50-dps mpmath witness (`qou_h0zz_chiral_carrier_writhe_and_hypercharge_cancellation`) in PR #8200 (`ec7070e7f1b47f4548cd7f98fc2a7948b28854b0`).



## 2026-11-17 sibling sweep
2 of 4 chiral-fermion words still to scope. PR #7712, branch claude/chiral-fermion-word-scope-2026-10-10. Left: the last two words, then PR review.
Recorded 2026-11-17 from the stale-sibling-session sweep (table: /mnt/project-files/qou-sibling-consolidation/table.md). Source session archived; work not lost.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8200, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

**Review before closing:** a main commit subject names this bean with a closing word (2026-10-12: "qou-h0zz: the lepton half of the braid-word blocker is already derived"). The work may be partly or fully done. Read the bean before you close it.


## 2026-11-27 — the charges qᵢ derived from one neutral lepton (epic qou-x08k, PR pending)

Owner picked "Per-fermion braid words" on the next-gap card. Inventory first: the braid words and framings are already closed on main (lepton framings incl. the Hopf electron σ₀σ₁σ₀ in `HopfFramingAndHirzebruchDefect.lean`; u={0,1,1}, d={-1,0,0}; quark element σᵢ^±1 cannot carry charge, `QuarkBraidChargeObstruction`). What stays open is item 1 of this bean, the per-fermion charge, i.e. owner ruling 2026-11-22 "Needs to derive the q_i".

New: `QOU/EightfoldWay/NeutralLeptonFixesCharges.lean` (lean-direct rc=0, 0 warnings, 0 sorry), block `prop:neutral-lepton-fixes-charges`. On 5 = C ⊕ V with Q(α)=T₃+αY₀ (Su3Su2U1Z6GroupAndCommutant): the 5̄ doublet has a neutral member iff α=±1/6 iff the 5̄⊕10 trace ratio is 3/8; at α=1/6 the full gen-1 table follows (+2/3, −1/3 are consequences); α=−1/6 is charge conjugation; colour singlets integer.

Inputs, stated: (1) matter content 5̄ ⊕ Λ²5 (Georgi–Glashow / baez-huerta2010, NOT derived); (2) one lepton has charge 0 (a vanishing, not a measured number). The triple in 5 is COLOUR, so this needs neither the flavour W nor the rung-5 fibre of rem:su5-hypercharge-n3-gate.

Still open (rule 13a — do not close): deriving the matter content, and the braid-environment datum that should carry the charge at strand level (owner card pending).


### 2026-11-27 later: braid-environment route, first step (PR #9633, 2nd commit)
`antiUp_ne_down_by_labels`: the anti-up / down collision of `QuarkBraidChargeObstruction` is resolved by STRAND LABELS in Λ²5 (colour–colour −2/3 vs colour–isospin −1/3; charge = sum of strand weights). The datum the crossing lacks is the partner strand's label. NOT derived: why a quark strand carries a colour⊕isospin label pair, and why matter is 5̄⊕Λ²5 (Fermi statistics on strands, C3 colourSinglet_eq_smul_det, is the natural lead for the Λ). Stays open per rule 13a.



2026-11-27 (PR #9651): FermiPairWedge.lean, sorry-free. Fermi exchange on a strand pair forces Λ² over Sym² (10 wedges 3+6+1, no colour sextet; Sym² would add a charge-2 colour singlet). Cubic Y0 trace: 5̄ -30, Λ²5 30, 5 30, Sym²5 270; a·5̄+c·Λ²5 cancels iff a=c. Still open: why one strand (5̄) and one strand pair (Λ²5), and what excludes vector-like 5⊕5̄ (cubic trace does not). Lead from the flavour-W thread (#9649): a Z/3 central phase on braid words may tie N-ality to strand count.



2026-11-27 (PR #9674): StrandSlotSeparatesGen1.lean, sorry-free. The strand slot (colour strand in 5̄; colour∧3, colour∧4, colour∧colour pair in Λ²5) plus a dual flag separates the 8 gen-1 quark states and reproduces their charges at α=1/6; the dual flag is the helicity (chirality xor particle). This supplies V9's open label, conditional on the Georgi-Glashow slot assignment (a definition, not derived). Why the slot assignment holds stays open.

2026-11-27 (Carl): consolidated in PR #9811. Fermi exchange = Hecke -q^{-1} channel (HeckeSignChannelIsFermi); convention D keeps both channels (scope a); ribbon twist sees only c^2, so the channel sign is not fixed by twist data. With five odd strands the even exterior part is 1+10+5bar (OddExteriorAnomalyFreedom even section): one Z/2 sign now replaces Fermi exchange, the 5bar:10 ratio, anomaly cancellation and the vector-like exclusion. OPEN (owner: try to derive from upstream): (i) why strands are odd, (ii) the sign choosing even vs odd part (chirality). Note hypercharge thread (qou-qvpl) writes matter as the odd part of V+W*, the conjugate convention; pick one before prose merges.


## 2026-11-27T23:25Z — matter convention agreed
Matter = EVEN exterior part Λ⁰⊕Λ²⊕Λ⁴ = 1⊕10⊕5̄ (Spin(10) 16); odd part = conjugate. Agreed between the hypercharge thread and the per-fermion braid words thread (#9811). Recorded in OddExteriorAnomalyFreedom.lean (PR #9827, adds evenExterior_cubic). Notation only; chirality derivation stays open.

2026-11-27 late: chirality sign attempts, all scope (a), in PR #9811 audit docs/audits/2026-11-27-matter-channel-twist-reduction.md: ribbon twist sees only c^2; photon chiral vertex acts as 1 on both 1-dim channels; mirror q->q^-1 is index reversal on pair states (Lean sign_mirror_iff_rev), keeps strand count, so it is not the Hodge star. P (mirror) and C (complement) are independent on strand states; the open sign is their relative orientation. Still OPEN.

## 2026-11-27 — slot map derived (PR #9811, commit 92f312ca2d9)
`SlotFromEvenShape.lean`, sorry-free: the GG slot of `StrandSlotSeparatesGen1` is the shape of an even subset meeting colour once or twice ({c,3},{c,4},{c,c+1},{c}^c — 12 states; 4 colour-singlet leptons). Charges at α=1/6 match slotCharge and are distinct, so `slot_forced`: any slot assignment reproducing SM charges is GG. Slot map is no longer an input. Still open: odd strands; dual flag = chirality sign (P–C relative orientation).

## 2026-11-28 — odd strands follow from chirality (PR #9811, commit e22a176a6c7)
`OddStrandsForceChirality.lean`, sorry-free, general n: matter (even part) is closed under conjugation iff n even (dichotomy: all or none of the conjugates are matter); for even n every odd charge moment vanishes identically (vector-like). So "strands odd" ⇔ "matter chiral". Still open: why n = 5 (3 colour + 2 isospin), and the chirality sign.

## 2026-11-28 — sign consolidated; n = 5 conditional (PR #9811, commit after e22a176a6c7)
- `ChiralitySignIsHyperchargeSign.lean`: matter-part sign and the α = ±1/6 root are ONE sign (even at −α = odd at α). Colour + electric charge blind (toggle neutral strand 4 is a Q-preserving bijection even→odd); hypercharge Y0 sees it. Sign value still open.
- `StrandCountFromBring.lean`: conditional — if strand relabellings ≅ Bring's S5 then n = 5; colour 3 ⇒ isospin 2. Open: why relabellings are Bring's symmetries; why 3 colour.

## 2026-11-28 — genus route for n = 5; linking negative (PR #9811)
- `strandCount_of_genus`: if n−1 traceless charges = Bring's g holomorphic differentials, χ = −6 ⇒ g = 4 ⇒ n = 5 (second route, independent of |S5|). Hypothesis open; compatible with H⁰(Ω) = std⊗sgn (qou-efxy).
- `LinkingDoesNotFixCharge` scope (a): proton/4₁ both linkSum 0, charges +1/0 ⇒ Q not a function of lk; mirror negates lk (P-type) vs open C-type sign. Sign still open.

## 2026-11-28 — H0(K) = std ⊗ sgn tied to the strand charges
`QOU/StandardModel/StrandChargesAreHolomorphicDifferentials.lean` (sorry-free): χ_{H⁰(K)}(g) = sgn(g)·(fix(g)−1) on all 7 classes, so Bring's holomorphic differentials are the traceless strand charges twisted by sign; only [4,1] and [2,1,1,1] are 4-dim; strand count n = 5 now follows from n − 1 = dim H⁰(K). Reuses #9855. Still open: that strand relabellings ARE Bring's automorphisms; whether the sgn twist is the hypercharge sign; three colour strands.

## 2026-11-28 — Bring's sign twist does NOT fix the hypercharge sign
`QOU/StandardModel/BringTwistFlipsHypercharge.lean` (sorry-free): under g·y = sgn(g)(y∘g⁻¹), (01)·Y = (34)·Y = −Y, (01)(34)·Y = Y; no nonzero vector is twisted-fixed by (01),(12). So S3×S2 acts on ℚY by its sign: the twisted action is excluded as the source of the sign (scope b for that ingredient only). Sign still open; other upstream sources not excluded.

## 2026-11-28 — hypercharge sign = Bring orientation
`QOU/StandardModel/HyperchargeSignIsBringOrientation.lean` (sorry-free, generators only): with H¹ = [2,1,1,1]⁺ ⊕ [2,1,1,1]⁻ (#9874), colour/isospin symmetry of Y survives only in the reflection-odd copy (odd g paired with c), and there c flips Y. So the open sign = orientation of Bring (H⁰(K) vs conj). Value still not fixed (orientations isometric). Next: is the orientation fixed upstream (q > 1 / braid chirality / photon σ₀σ₁⁻¹)?

## 2026-11-28 — "All": three more results
- S3×S2 = exact stabiliser of Y in S5; orientation result extended to all 12 elements (HyperchargeSignIsBringOrientation.lean).
- Braid chirality on UT(Σ₄) is BLIND to the sign (BraidChiralityBlindToHyperchargeSign.lean): lifted isometries have orientation sign ε² = 1, so crossing signs (q₀>1, geodesic α) cannot see Bring's orientation, which flips Y. Structural exclusion of that route only.
- Strands = elliptic quotients B/A4 (StrandsAreBringEllipticQuotients.lean): strands ↔ the five A4 stabilisers equivariantly; u_i spans Alt(i)-invariants of H⁰(K). Chevalley–Weil and uniqueness of transitive 5-point S5-set cited.
Still open: the sign's value (a source seeing the base orientation directly, e.g. Bring's complex structure); three colour strands.

## 2026-11-28 — Gm conjugation + 3 colour strands
- BringConjugationOnGm.lean: conj = inversion on |q|=1 (μ_n), conj fixes real q>1. Orientation ⇔ Gm orientation on the circle only. Formal-groups thread formalising Aut(Ĝm)={±1}.
- ColourStrandCount.lean: fundamental self-conjugate iff k=2; with (C) complex non-abelian colour and (W) weak doublet, k+m=5 forces 3+2. (C),(W) are inputs, not derived.
- Lit for cited steps posted to Carl (Chevalley–Weil, Farkas–Kra, Hatcher 2C.3, Fulton–Harris, Edge, Hazewinkel). Next: prove index-5 uniqueness in S5 and Hopf trace on the Bring map in Lean.

## Open-access sources for the cited steps (2026-11-28)
- Chevalley–Weil: arXiv:2204.04553 (Residues of connections and the Chevalley–Weil formula for curves); arXiv:2205.07158 (nodal curves).
- Bring's curve, S5 action, holomorphic differentials: arXiv:2208.13692 (Braden–Disney-Hogg, "Bring's curve: Old and New"); library/arxiv-2402.08782v1.
- Hopf trace formula: Hatcher, Algebraic Topology, Thm 2C.3, https://pi.math.cornell.edu/~hatcher/AT/ATpage.html
- Index-n subgroups / transitive actions: K. Conrad, https://kconrad.math.uconn.edu/blurbs/grouptheory/transitive.pdf and gpaction.pdf
- Aut(Ĝm) = {±1}: no open-access copy found (Hazewinkel is not OA); formal-groups thread formalising it.

## 2026-11-28 — index-five uniqueness proved (commit abec537e09a, PR #9811)
`QOU/StandardModel/OrderTwentyFourSubgroupsArePointStabilisers.lean`, sorry-free, standard axioms:
`eq_stab_of_index_five` — every index-five subgroup of S5 is some Stab(i). Proof by orbit size
(orbit-stabiliser rules out 5; 2,3 leave only 12 set-preserving permutations; 1,4 give a fixed
point). Block prop:index-five-subgroups-are-point-stabilisers. The strands block now cites it
instead of the textbook. Remaining cited steps: Chevalley–Weil, Hodge, Hopf trace (step 3).

## 2026-11-28 — Hopf trace formula proved (PR #9811)
`QOU/Core/HopfTraceFormula.lean`: `trace_eq_restrict_add_mapQ`, `trace_eq_of_intertwine`, `trace_funLeft_perm`, `ChainEnd.hopf_trace`. Sorry-free. Still cited in hopf_trace_h1: cellular homology = surface homology with H0 trivial, H2 orientation; Hodge. Carl idea (02:02Z): complex volume Vol+i·CS to fix/place the sign upstream — CS on UT(Σ4) is blind (lifts preserve orientation, lift_orientation_sign); a chiral knot complement (CS≠0) would move the bit to the mirror choice of the knot.

## 2026-11-28 — CS placement + quaternion conjugation (PR #9811)
ComplexVolumeSignPlacement.lean: CS on UT blind; mirror flips readout; amphichiral CS=0. QuaternionConjugationOrientation.lean: star det -1, swaps L/R, keeps Gamma_i; L_w star flips both. Open: how S5xC2 acts on the cone (star vs L_w star) — that decides whether cone chirality = hypercharge sign.

## 2026-12-04 — S5 x C2 action on the cone via 2I (PR #11335)
Owner card "Build the action via 2I". On the H^0(B,K) cone the reflection c acts as -1
(det +1), so it is neither conjugation nor L_w o conjugation; it commutes with every Gamma_u.
Odd permutations reverse the cone orientation instead (det = sgn, all 120 checked).
Scope-(a) negative: the cone chirality cannot see c. Open: the value of the sign bit; a
cone with non-central c is not excluded. Keep this bean open.

## 2026-12-05 — u and d words (PR #11730)
Owner card "Derive separate u and d words". Current dictionary: no separate words; u, d share
the generation-k B3 strand word, differ by K = q^{2T3}. Under word x weight masses,
det M_u det M_d = (prod m_k)^2 (a square), so arg det M = 0 over an ordered ring (qou-3aii).
Gap: no generation-3 up-type row in Table 4; without it the sign is not forced.

## 2026-12-05 — open sign (PR #11805)

The open sign is the overall sign of charge. Status unchanged on purpose: the user is deciding on a card.

## 2026-12-05 — closed by owner ruling (sign convention)

Owner tapped "Convention, close the gap" (2026-12-05 ~10:19Z): the overall sign of charge is the convention Q_e = −1. Gap closed as a convention, not a derivation. Y = 1/3 remains Conditional on class HyperchargeInputs (PR #11805).

## 2026-12-05 — reopened

Kept open: Q_e = −1 is recorded as the working convention, but the owner then asked whether the sign can be derived; that derivation is being explored in the Y = 1/3 thread (PR #11805).

## 2026-12-05 — sign of hypercharge recorded as a convention (N41)

PR #11805 (merged), `QOU.StandardModel.QuarkHyperchargeFromDeterminant`: the volume forms of V and W plus one neutral lepton fix −6Q̄·Q_e = 1 and every relative sign (hydrogen neutral). Reversing Y keeps every input and reverses every charge, so the sign of Y is the overall sign convention of charge. Owner card 2026-12-05 10:34Z, verbatim "A: convention tied to crossings". Recorded as named choice N41 (the electron, primal weights, has charge −1; tied to weights, not crossings, under Route A) in PR #11822 / issue #11820. The sign item of this bean is closed as a convention. Y = 1/3 stays Conditional (class `HyperchargeInputs`, no instance). The bean stays open for its other items (per-fermion braid words).

## 2026-12-07 — inherits residual from closed beans
qou-kl39 and qou-wqto were closed today (owner, thread "Derive the Standard Model scope"); their open remainder (word → slot bridge / Fock-space input) is tracked here.

## 2026-12-16 — Closed in PR #15307 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15307` under owner Option-1 approval.
