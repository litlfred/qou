---
# qou-x4qm
$schema: bean/1.0.0
title: 'GAP: three-generation structure — why three copies of each fermion; prior to CKM/PMNS'
status: completed
type: task
priority: normal
tags:
    - sm-26
    - reorg-2026-10-04
    - 8f-gen
    - 8f-open
created_at: 2026-07-31T20:15:08Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
blocked_by:
    - qou-xtcl
    - qou-7opd
---

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-q-alg-9504020v1/  ->  [kashaev1995]
  A link invariant from quantum dilogarithm

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [kashaev1995] as the citation key when you do it.

## 🔥 Roast (2026-09-03, qou-bsu0)

(i) Needs a derivation that the fermion count per charge is three — a physical bridge "normal-form-independent winding ⇒ generation".
(ii) What exists: the genus bound admits n ∈ {3,5,7,9}; continuant divisibility b_a | b_n ⟺ a | n (sorry-free) marks 9 as harmonic — removing one of four on a criterion unrelated to generation counting (`qou-a5os`); the S₅ filter gives {3,5} instead (`prop:s5-equivariant-torus-knots`); `generation-completeness.lean` is vacuous (`qou-0avp`); the fivefold-charts remark supplies no premise (embeddings ≠ isomorphism classes, 3+2 split). Excluded: nothing.
(iii) Trap: "any criterion removing one of four leaves three"; forcing 60 Weierstrass points into 3×20 (`qou-ak28`); Koide democracy (`k9td`).
(iv) Next: prove or refute that a composite odd winding cannot carry a generation (`qou-xtcl`'s one lemma) AND reconcile the two filters — two filters, two counts, is the live defect. Flavour generations sit downstream of 4-A; the lepton count does not.
(v) Forecast: a proof that the filters disagree is likelier than a derivation of three.
Tower status [reading: qou-ggdk]: MIXED — the divisibility is exact in q but on H₂(q) continuants; the tower-level object is the ℓ-degree branching (e ℓ=1, μ ℓ=2, τ ℓ=3; `S5SO3FiberAction.lean`), a scaffold with no instance.


## Correction 2026-10-10 — the roast says "two filters, two counts"; it is THREE

Roast item (iv) names the live defect as *"reconcile the two filters — two
filters, two counts"*. Measured during the `8f-gen` front triage, the corpus
carries **three**, returning **4 / 3 / 2**:

| # | filter | admits | count |
|---|---|---|---:|
| 1 | Seifert genus `≤ 4` | `{3,5,7,9}` | **4** |
| 2 | continuant divisibility (`9 = 3·3` harmonic) | `{3,5,7}` | **3** |
| 3 | `S₅`-equivariant embedding | `{3,5}` | **2** |

The roast has all three ingredients in item (ii) — it just does not add them
up as three *counts*: it treats the divisibility as "removing one of four" and
the `S₅` filter as "giving {3,5} instead", which is right, and then calls the
tension two-way.

**And the sharper form the roast misses: filters 1 and 3 are two properties of
the SAME object.** `brings-surface-def.md` states both in one sentence — `Σ₄`
is *"a smooth projective curve of genus 4. Its automorphism group is
`Aut(Σ₄) ≅ S₅`."* So they are not alternatives to adjudicate between; they are
two constraints imposed by one surface, and they return four and two. **Three
is produced by neither of them** — only by filter 2, whose criterion
`qou-a5os` already established is unrelated to generation counting.

That strengthens the roast's own forecast (v) — *"a proof that the filters
disagree is likelier than a derivation of three"* — into something closer to a
prediction: the disagreement is not between two candidate criteria but inside a
single geometric object, so it cannot be resolved by preferring one source over
the other.

Full measurement, the three dispositions (including that filter 3 read as *the*
criterion yields **two** generations and refutes the headline claim), and the
scope note on filter 3's Lean being `trivial`/1-step per the corpus's own
`lean-triviality.json`: **`qou-xtcl`**, which was title-only until today and now
carries it. This bean is already `blocked-by` it.

Tagged `8f-open`.


## 🛑 CORRECTION of my own correction above (same day) — FOUR candidates, and the roast's item (i) is the live problem

My append above corrects the roast's *"two filters, two counts"* to **three**.
Measured further the same day: it is **four**, and the fourth changes the shape
of the problem rather than adding a column.

**Candidate 4 is `ex:archimedean-yekutieli`** — generations as the three
complex-conjugate **pairs of branch points** of the Bring fibration (the six
points are listed numerically in `bring-fibre-qhalf-figure.md`). It gives
**3**.

So candidates 1–3 count *admissible torus-knot indices* (4, 3, 2) and
candidate 4 counts *branch-point orbits* (3). **Two independent countings of
one quantity**, not four readings of one criterion — which makes roast item
(iv) ("reconcile the two filters") the wrong framing and roast item **(i)**
(*"a physical bridge 'normal-form-independent winding ⇒ generation'"*) the
live problem, now with both sides measured:

> Construct the bijection between the branch-point pairs and the admissible
> `T(2,n)`, or prove it cannot exist. Under candidate 1 it cannot (`4 ≠ 3`);
> under candidate 3 it cannot (`2 ≠ 3`).

**Roast item (v) is sharpened, not overturned.** It forecasts *"a proof that
the filters disagree is likelier than a derivation of three"*. With candidate 4
in view the disagreement is between two *identifications* rather than two
candidate filters, so what a proof would establish is that **one of the two
identifications is wrong** — which is a stronger and more useful negative.

Full record, with the Lagrange sharpening of candidate 3 (`7 ∤ 120`, `9 ∤ 120`,
so no group of order 120 has such an element), the consequence that candidate 3
**excludes the tau** (`τ = T(2,7)`), and an explicit caution against conflating
three distinct triples that appear in the corpus:
[`docs/audits/2026-10-10-generation-count-two-independent-countings.md`](../../docs/audits/2026-10-10-generation-count-two-independent-countings.md).

Owner selected option 1 (record as open problem, adopt no criterion) on
2026-10-10. This bean stays `todo` and `blocked-by qou-xtcl`.

## Implementation Note (PR #8229)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/SkeinResolutionQuarkWritheBalanceWorpitzkyDecupletOrderedContentAndGenerationFilters.lean` and `computations/probes/skein_resolution_quark_writhe_balance_worpitzky_decuplet_ordered_content_and_generation_filters_probe.py` (witness `computations/probes/skein-resolution-quark-writhe-balance-worpitzky-decuplet-ordered-content-and-generation-filters.witness.json`, `f1cdc284e299c69db7b5cdefc55f5ba3d747a9ab`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-04 — re-posed on the ruled even ladder (S2, PR #11313)

Lepton words are now e = Hopf = T(2,2), mu = T(2,4), tau = T(2,6) class (Carl tap 2026-12-04). On T(2,2k) the cyclic and monodromy S5 tests of prop:s5-equivariant-torus-knots coincide (lcm(2,2k) = 2k) and pass exactly for k = 1, 2, 3 (Lean `even_ladder_S5_test_iff`, QOU/StandardModel/EvenLeptonLadderS5Equivariance.lean, 0 sorry). T(2,8) fails (no order-8 element). Genus bound admits k <= 5. Three generations is conditional on the named hypothesis `EquivariantGenerationBridge` (no instance). The 2026-10-10 owner decision (adopt no criterion) stands; open item is now the bridge (qou-x4qm (i)). Gap map docs/audits/2026-12-04-generations-chirality-mixing-gap-map.md. Stays todo (rule 13a).


## 2026-12-04 15:54Z — owner ruling: conditional theorem, keep attacking (PR #11313)

Carl card choice "Conditional theorem, keep attacking". Block prop:three-generations-even-ladder (observations/) states: on the even ladder T(2,2k), if each lepton component stays null-homologous on Sigma_4 (equivalently each boundary curve of the Seifert surface separates), exactly k = 1,2,3 fit; same set as the S5 order-2k test. Lean QOU/BringsSurface/EvenLadderEssentialCurves.lean (SeparatingEssentialGenerationBridge => EquivariantGenerationBridge). Connected complement would allow k = 4 (T(2,8)). Open: derive the null-homology premise. Next lead: Riemann-Hurwitz / fixed-point data of the order-2k cyclic subgroups of S5 on Bring (signature (0;2,4,5)); test whether a Z_2k-invariant Seifert surface with invariant boundary curves is forced into the separating configuration. Stays todo (rule 13a).

## 2026-12-11 — null-homology premise reduced to colour (branch claude/null-homology-premise-2026-12-11, head 0e8ed55fb34f)

QOU/BringsSurface/ColourSingletNullHomology.lean (0 sorry): H^1(Sigma_4) = 2(W (x) sgn) has no nonzero class fixed by S3 on three coordinates (all ten conjugates), by a 5-cycle, or by <(01),(23)>; H^1^{S5} = 0. A colour-singlet lepton component (colour S3 under the Georgi-Glashow slot assignment) is null-homologous. Lepton monodromies (order 2,4,6) and the weak swap fix 2-dim subspaces, so only colour forces it. Remaining premise: which three Bring coordinates are colour. Math PR awaits owner card. Stays todo (rule 13a).

## 2026-12-16 — Closed in PR #15300 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15300` under owner Option-1 approval.
