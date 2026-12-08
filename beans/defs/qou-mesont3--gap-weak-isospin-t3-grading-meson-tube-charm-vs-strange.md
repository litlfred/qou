---
# qou-mesont3
$schema: bean/1.0.0
title: 'GAP: weak-isospin T₃ grading of the H₃(q) meson tube (charm vs strange; refines qou-qpj9)'
status: completed
type: task
priority: normal
created_at: 2026-08-02T00:00:00Z
updated_at: 2026-09-03T15:40:10Z
---

## Refines `qou-qpj9` (meson-binding braid gate)

The meson-binding braid gate (`qou-qpj9`, J/ψ attack PR #4608) was
re-attacked on the **D meson** `c̄u` (1864.84 MeV) via the symbolic
gg→c̄c operator-selection route (owner redirection). Result: **honest
negative**, sharpened to a precise missing datum. Full analysis:
[`docs/audits/2026-08-02-meson-fluxtube-junction-reduction.md`](../docs/audits/2026-08-02-meson-fluxtube-junction-reduction.md),
PR #4614, sorry-free Lean `MesonFluxTubeReduction.lean`.

## The two obstructions found

1. **Naive Y-junction → single-tube reduction is Vol=0 (scope (b)).**
   The literal reduction takes strands 3→2; `B₂ ≅ ℤ` is abelian, so every
   2-strand closure is `T(2,k)`, Vol=0 (SnapPy-verified k=2..10, incl.
   gluon `T(2,9)`). Strand *removal* cannot build hyperbolic (Brunnian)
   structure. The framework correctly uses the 3-strand `H₃(q)` Hopf-bound
   meson instead — the "3rd strand" is the binding, not a quark.

2. **The `T(2,n)` winding dictionary is charm-degenerate (load-bearing).**
   Meson crossings = n₁+n₂ (`lepton-meson-torus-knot-dictionary.lean`,
   Lean-proved). Charm=5 ⇒ D `{5,3}` = kaon `{3,5}` (8 crossings, IDENTICAL
   multiset); charm=7 ⇒ D `{7,3}` collides with η/φ (10). `windingContent`
   is non-injective (Lean-proved). The operator-selection selects the
   generation-2 (n=5) block = the *strange* block; no charm-specific
   operator exists in the `{γ,σ₀,σ₁,L₊,L₋,e⁻}` basis. So the D-meson braid
   is NOT canonically fixed → no mass check was run (anti-fit).

## The precise missing datum

A **weak-isospin / up-down-type grading `T₃` orthogonal to the generation
winding `n`.** Charm (up-type gen-2) and strange (down-type gen-2) share
`n`; only weak isospin separates them. The up/down distinction lives in
the framework's *weak* generator `T(3,5)` (`force-knot-identification.md`),
NOT in the `T(2,n)` winding dictionary. Until the meson-binding operation
consumes a `T₃` grading (selecting the c̄ block distinctly from the s̄
block), the D-meson braid is under-determined and its mass is only
fittable.

## Next honest step

Derive (or refute) a `T₃` grading of the `H₃(q)` meson tube from the
`T(3,5)` weak-generator up↔down action (or a bar/mirror asymmetry on the
c̄ end). If it canonically fixes the asymmetric `c̄`(5̄)|light(3) braid,
THEN check once against `m_D`. Do NOT hand-pick a braid to hit 1865.

## Side finding (canonical-watcher)

Live corpus inconsistency: charm assigned **T(2,5)**
(`knot-formula-table-table2-data.md` row 11) vs **T(2,7)**
(`knot-notation-convention-table1-data.md` row 9). Resolve independently.


## 2026-08-24 — one of the two obstructions you inherit is PHANTOM; and σ may be the grading (PR #5659)

This bean inherits both obstructions from
`docs/audits/2026-08-02-meson-fluxtube-junction-reduction.md`. **Obstruction 2's
charm-ambiguity half is not real**, and the "precise missing datum" may already be
in the corpus.

**1. There is no charm T(2,5)-vs-T(2,7) corpus inconsistency.** Both tables say
T(2,5); the `(2,7)`/`7₁` is the **tau lepton** on the adjacent line, read together
with charm's label. Verified by `git log -L` (line created as (2,5)), `git log -S`
(no commit ever wrote it), and corpus grep (charm→7 nowhere). This makes your
obstruction **sharper**: with charm fixed at n=5 there is no n=7 alternative, so
`D {5,3}` is an *exact* collision with `K {3,5}`.

**2. σ separates charm from strange, and is present iff down-type (5/5 rows).**

    u = T(2,3)   d = T(2,3)^σ
    c = T(2,5)   s = T(2,5)^σ
                 b = T(2,7)^σ

`T_{m,n}^σ = T_{m,-n}`. So this bean's target — "a T₃ grading orthogonal to the
generation winding n" — may not need deriving from the weak `T(3,5)` sector at
all: a candidate is already assigned, and `windingContent` **discards** it when
projecting to `Multiset ℕ`.

**Caveat: σ is overloaded** (it also marks particle/antiparticle). Whether table
2's σ *is* T₃ or is notation reuse aligning 5/5 is precisely this bean's question
— a pattern is not a derivation. But it reframes the work from *derive a missing
grading* to *decide whether the existing one is it, and stop the dictionary
dropping it*.

Lean docstrings in `MesonFluxTubeReduction.lean` corrected on PR #5659;
`D_charm7_crossing_collides_etaPhi` kept (true arithmetic, 7+3 = 5+5) but demoted
from corpus-fact to counterfactual-robustness remark.


## Correcting my own note from earlier today — σ CANNOT be T₃ as documented

The note above says σ "may be the grading" and treats the overload as undecided.
**Too generous; corrected on a second pass** (same branch, PR #5659).

`knot-notation-convention.md` states, two consecutive sentences apart:

> "The superscript distinguishes a particle from its antiparticle via **mirror
> reflection (charge conjugation)**."
> "We denote torus knots by `T_{m,n}`, with mirror image `T_{m,n}^σ = T_{m,-n}`."

So on a knot the corpus **documents** σ = charge conjugation, and instantiates it
on leptons (electron `T(2,3)` / positron `T(2,3)^σ`). `knot-formula-table.md`
then applies the same superscript to quarks. Read with the stated meaning:

    d = ū,   s = c̄,   b = t̄

— charge −1/3 identified with charge −2/3. Cannot be intended.

**So σ cannot be the T₃ grading as documented.** One superscript, two relations,
and only the unusable one is defined. The discriminating assignment is
**undefined**, not merely unprojected by `windingContent`. The 5/5 down-type
alignment is real and suggestive; it is not a licensed grading.

**This relocates this bean's work.** Deciding which relation σ denotes on a quark
knot is a **prerequisite** for the T₃ derivation, not a step inside it. Until
that is settled, "lift `windingContent` to carry σ" has nothing well-defined to
carry.

## Separate defect found in the same block (unrecorded, flagged not fixed)

`knot-formula-table.md` gives `𝔡` two incompatible knots one sentence apart:

- `𝔡 = T_{2,3}^σ` — the **mirror trefoil** `3₁`, 3 crossings, a torus knot
- "Here `𝔡` denotes the **three-twist knot `5₂`**" — 5 crossings, a twist knot,
  **not a torus knot at all**

The block's own table 2 row lists `| Down quark | 𝔡 | T_{2,3}^σ | 1 | 3 |` —
**Crossings = 3**, agreeing with the formula and contradicting the prose.
Corpus-grepped: unrecorded; every other `5₂` in the corpus is Kashaev /
Borel-summability literature, none about the down quark.

**Deliberately not resolved.** Both this and the σ semantics are authorial calls;
picking one to make the tables self-consistent would be the silent resolution the
corpus disciplines forbid. Flagged with the evidence that decides them.


## 🛑 RETRACTED — σ IS the T₃ grading, and THIS BEAN'S TARGET IS LARGELY ALREADY BUILT

My note above ("σ CANNOT be T₃ as documented", "the discriminating assignment is
**undefined**", "settling what σ denotes is a **prerequisite** for the T₃
derivation") is **wrong**. Retracted.

`lean/QOU/ParticleInteractions/MesonOperatorSelectionT3.lean` already formalises
this bean's target:

```lean
def signedWrithe : Quark → ℤ
  | .up   => 3   | .charm   => 5   | .top    => 7
  | .down => -3  | .strange => -5  | .bottom => -7
def genWinding (q : Quark) : ℕ := (signedWrithe q).natAbs
def T3 (q : Quark) : ℚ := ((signedWrithe q).sign : ℚ) / 2
```

`T_{m,n}^σ = T_{m,-n}`, so σ **is** the writhe sign flip and `T₃` is exactly its
sign. And it is Lean-proved to do the work this bean was opened for:

- `T3_charm_ne_strange` — charm `+½`, strange `−½`
- `unsigned_D_kaon_collide` — reproduces the blocker `{5,3} = {3,5}`
- **`graded_D_kaon_distinct`** — the signed content SEPARATES D̄⁰ from the kaon
- `gradedContent_injective_on_dictionary` — injective on `{π, K, η/φ, D}`

**So the D-vs-K degeneracy this bean exists to resolve is CLOSED**, by a sibling,
before I touched it. My whole framing — "the grading is missing / undefined /
only unprojected" — was built without grepping the Lean for it, in the same
directory as the file I was auditing.

### What is actually still open

That file's own honest remainder, not mine: with the neutral kaon `K⁰ = d̄s`
admitted, the signed **multiset** still collides `D̄⁰ {−5,+3}` with `K⁰ {+3,−5}`,
because `(n, T₃)` grades by *(generation, weak-sign)* and `c̄` shares `(5,−)` with
`s` while `u` shares `(3,+)` with `d̄`. It records that a **third grade** —
flavour (charm number vs strangeness) — is what a global separation needs.
`orderedContent` is defined there as the ordered (non-multiset) refinement.

**Re-scope this bean to that third grade**, or close it in favour of whichever
bean owns `MesonOperatorSelectionT3`. Do not re-derive T₃.

### Unaffected

The two other findings from PR #5659 stand and are independent of σ:
`𝔡` is given two incompatible knots (`T_{2,3}^σ` vs "the three-twist knot `5₂`";
`lepton-meson-torus-knot-dictionary.lean:27` `pion: ū(3)+d(3)=6` settles it at 3
crossings), and `𝔎_μ` is called amphichiral when the cinquefoil `5₁` is chiral.


## Correction to my own re-scope, ~30 min later — there is NO third grade to derive

My note above re-scoped this bean to "the residual `K⁰` collision — a third grade
(charm number vs strangeness) is what a global separation needs". **That is the
docstring of `graded_D_K0_collide`, and it is superseded twenty lines further
down in the same file.** I quoted a claim without reading its neighbourhood —
the fifth instance of that error class this session, and the second in this bean.

`MesonOperatorSelectionT3.lean` proves:

```lean
theorem orderedContent_injective : Function.Injective orderedContent := by decide
```

with the docstring: *"…but the ordered content IS injective. Keeping the
quark/antiquark orientation (the 'bar' — itself topological strand-orientation
data, not a fit) separates D̄⁰ (−5,+3) from K⁰ (+3,−5). The residual collision is
an artefact of the **symmetric-multiset** content model of #4614, not of the
physics; the bar resolves it."*

Checked by hand over all five mesons — `π (−3,−3)`, `K (−3,−5)`,
`η/φ (+5,−5)`, `D̄⁰ (−5,+3)`, `K⁰ (+3,−5)` — all distinct. The multiset forgets
which constituent is the antiquark; the ordered pair does not, and that ordering
is topological (strand orientation), not fitted.

## So this bean is CLOSEABLE, and the one live gap is qou-qpj9's original one

The selection problem is fully solved in Lean: `T3_charm_ne_strange`,
`graded_D_kaon_distinct`, `gradedContent_injective_on_dictionary`, and
`orderedContent_injective` for the full five-meson set.

What remains is **not** a grading. The file states it as a primary conjecture
with **deliberately no instance** (§3b-tax):

```lean
class CanonicalHyperbolicMesonBraid (vol mass : Meson → ℚ) : Prop where
  hyperbolic              : ∀ m, 0 < vol m
  mass_positive           : ∀ m, 0 < mass m
  breaks_graded_collision : mass .Dmeson ≠ mass .K0
```

and proves the gap is real rather than assumed:

```lean
theorem mass_from_graded_content_cannot_separate (f : Multiset ℤ → ℚ) :
    (fun m => f (gradedContent m)) .Dmeson = (fun m => f (gradedContent m)) .K0
```

— **the mass datum is provably not a function of `(n,T₃)`.** The `(n,T₃)` content
is `Vol = 0` torus-carrier data; the mass needs a genuinely hyperbolic braid at
`H₃(q)`. That is Obstruction A of `qou-qpj9`, i.e. exactly where the whole
investigation started, now Lean-characterised instead of merely asserted.

**Recommend closing this bean** in favour of `qou-qpj9` (and whichever bean owns
`MesonOperatorSelectionT3`). Nothing in the T₃ direction is open. Do not
re-derive T₃, and do not chase a third flavour grade.


### Sharpening where Obstruction A actually lives (same session, precision note)

My note above says "the mass datum is **provably not a function of `(n,T₃)`**",
citing `mass_from_graded_content_cannot_separate`. That is accurate **as stated**
— that theorem quantifies over `f : Multiset ℤ → ℚ`, i.e. the *symmetric*
content. It should not be read as the stronger claim that the content cannot
carry the mass at all.

The complement matters for where to look next. `orderedContent_injective` is
proved, so **any** mass function on the five mesons factors through
`orderedContent` — trivially, an injection admits a left inverse on its image.
So there is no information-theoretic obstruction remaining at the content level:
the ordered `(−κ_antiquark, +κ_quark)` datum is already enough to *distinguish*
every meson in the set.

**Therefore Obstruction A is purely geometric, not a missing grade.** What is
absent is a *canonical, parameter-free map* from that content to a hyperbolic
braid word at `H₃(q)` — the `(n,T₃)` content is `Vol = 0` torus-carrier data
(`MesonFluxTubeReduction.twoStrand_winding_bijective`), and nothing yet derives
the braid whose volume the mass law reads.

The practical consequence: a future attempt must **not** be framed as "find the
missing invariant" (there is none missing) and must not be a search for a braid
that lands on `m_D` (that is the per-state fit the J/ψ attack already recorded as
worthless). It has to *derive* the content → braid map, then check once.

2026-09-03 (qou-bsu0): own body recommends closing in favour of qou-qpj9. Closure left to the owner.

Completed 2026-09-03 on owner decision (session qou-ggdk): own body — nothing in the T₃ direction is open; the live object is qou-qpj9 (content→hyperbolic-braid map).

Closed 2026-09-03 on owner authorisation (session qou-ggdk, PR #6519): nothing in the T3 direction is open; the live carrier is qou-qpj9.
