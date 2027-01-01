---
# qou-pzsi
$schema: bean/1.0.0
title: 'GAP: no map from a braid word to a curve on the Bring surface — the embedding-energy selection rule cannot be built without it'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-14T16:50:05Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2g4
targets:
    - 'def:crossing-energy'
    - 'def:hadron'
    - 'prop:cohomological-embedding'
    - 'lem:piece-a-corner-removal-obligation'
---



## The gap, precisely

Opened 2026-09-14 from the owner's objection on `qou-99qc`: *"The selection rule
shouldn't be minimum crossing... It may be higher energy than a non-minimal
crossing. A sibling has worked on connecting hecke energy to O'Hara energy via
brings embedding... You're minimizing not just the hecke energy but how the knot
is embedded into brings surface."*

**Why it is needed.** The gluon-dressing selection on `qou-99qc` is blocked on
its cost function. Two proxies have been measured and both fail, for one
structural reason:

- **crossing count** — `FrobeniusSelected`'s own instantiation. Ties σ₁ with
  σ₁⁻¹.
- **crossing energy** (`def:crossing-energy`) — breaks that tie (σ₁⁻¹ = −0.90092
  beats σ₁ = +1.10998) but ties all three 2-crossing candidates at `2q`.

Both are **sums over letters**, hence constant on the permutation orbit of a
letter multiset — while the closure is not. That is now a **scope-(b) structural
exclusion of the whole letter-sum class** (probe
`qbeta_embedding_energy_can_discriminate_probe.py`, 5/5, PR #7370): σ₁σ₀ and
σ₀σ₁ have the same multiset and the same writhe `+2` and close to **different
links** (traces apart by 6.78e-2 / 1.42e-2). So no functional of the multiset
alone can select here, for any `q` and any coefficients.

**And an isotopy-class energy is NOT barred** — all four 2-crossing candidates
are distinct links, so the O'Hara/Möbius **infimum** can take different values on
them. Green light for the route on discriminability grounds.

## What exists

- [`mobius_cross_energy_hopf_calibration.py`](computations/mobius_cross_energy_hopf_calibration.py)
  — a cross-energy integrator **calibrated against the proved** `E(Hopf) = 2π²`
  (Agol–Marques–Neves, arXiv:1205.0825), mpmath end to end.
- `mobius_cross_energy_borromean.py`, `mobius_borromean_topology_guard.py`.
- `QOU.MobiusEnergy` — categorical `E_cat` from the Frobenius–Hopf
  comultiplication and the q-Hodge star, with the encoded relation
  `E_cat = ¼·E_classical + const`.
- Bring machinery: period matrix, mapping-torus residue weights, zero modes.
- Beans `qou-zfs6` (Möbius invariance / FHW bound / minimiser as Lean gates) and
  `qou-dux3` (the Möbius-invariant exponent) are `completed`; `qou-6xt9`
  (ingest the knot-energy literature) is `in-progress`.

## What is missing — the gap itself

**Any map from a braid word to a curve in or on the Bring surface.** The
integrators consume hand-parametrised *named* embeddings (Hopf, Borromean);
nothing feeds them an arbitrary 9/10/11-letter Hecke word. Searched
`computations/` and `tools/` for embedding/curve/parametrisation code near
"bring", and for every consumer of
`mobius_energy|ohara_energy|E_mobius|mutualIntegrand|cross_energy`.
`embeddable_knot_operator.py` is **not** it — it is σ/π orbital-overlap
weighting with a per-system `w_perp`. **An absence on the surfaces searched, not
a proof of absence.**

## Why it is hard, not merely unbuilt

Möbius energy is a property of an **embedding** and is **not a knot invariant** —
it varies over the isotopy class, and the invariant is the **infimum** (FHW). So
"the energy of a word" needs either

1. the **minimiser** over the isotopy class (existence is the FHW theorem's
   content, and computing it is a variational problem), or
2. a **canonical embedding** — which is exactly what the Bring surface would be
   for, and is the substantive proposal.

That is the research content. It is not a wiring job.

## Caveat that must not be skipped

`QOU/MobiusEnergy.lean` carries **2 sorries**, and its own header records a
prior vacuity incident in which `classicalLimit` made `E_cat` **blind**
(`E_cat = 1 + const` for every knot) **with no `sorry` to flag it**. The
categorical↔classical leg therefore cannot bear weight unexamined — check it
before building on it.

## Next honest step

Not "build the bridge". First establish which of (1) or (2) above the Bring
surface is supposed to supply, and whether `E_cat`'s classical limit is sound
after the recorded vacuity incident. Until then the gluon dressing stays
unselected and the `qou-99qc` dashboard rows stay un-re-scored.

## 2026-09-14 (session gifted-feynman) — the caveat checked: both its reasons are wrong, and its conclusion is right for a better one

This bean's "Next honest step" names two things to establish before building.
The second — *whether `E_cat`'s classical limit is sound after the recorded
vacuity incident* — is settled here. **Both stated grounds for doubt are wrong,
and a third, worse one is proved.**

**1. "`QOU/MobiusEnergy.lean` carries 2 sorries" — FALSE. It carries ZERO.**
Measured on the merged head: `grep -cE '(^|[[:space:]])sorry([[:space:]]|$)'`
returns **0**, and the file is `lean`-direct **exit 0**
(`-DautoImplicit=false -s 65536`), so that is an elaborated fact, not a parse
artifact. The three `sorry` strings in the file are all prose — two inside the
docstring *describing* the incident, one in a §-heading.

**2. The vacuity incident is FIXED, and has been since 2026-08-30.** The field
now reads `unknot_iff : value = 4 ↔ isUnknot`, which is the Freedman–He–Wang
statement. The broken spelling was `value = 4 ↔ True`; `P ↔ True` is `P`, so it
forced `value = 4` for *every* instance and, through `classicalLimit`, made
`E_cat = 1 + const` for every knot. The file's own docstring records the repair.
So the bean's caveat is **stale**, not merely imprecise.

**3. 🛑 But there is a SECOND defect in the very same field, it is live, and it
is worse.** `CategoricalMobiusEnergy.classicalLimit` reads

    energy = (1/4) * classicalEnergy.value + classicalLimitConst

and `classicalLimitConst` is a **free field of the same structure**, occurring
once and linearly. So the field **constrains the pair `(energy,
classicalEnergy)` not at all**: for any `e` and any `c` whatever, exactly one
constant satisfies it. Proved, sorry-free, appended to the file itself:

| declaration | statement |
|---|---|
| `QOU.classicalLimitConst_eq` | `classicalLimitConst = energy − ¼·classicalEnergy.value` — determined by the other two fields |
| `QOU.classicalLimit_unconstraining` | `∃! k, e = ¼·c.value + k` for **every** `e` and **every** `c` |

`#print axioms` on both: `[propext, Classical.choice, Quot.sound]`, no `sorryAx`.

**Why it matters, in the framework's terms.** The mathematical statement the
docstring quotes — `lim_{q→1} E_cat(γ) = ¼ E(γ) + const` — means a **universal**
constant, the same for every knot. That is what carries the content. Encoded
**per instance**, the content is gone: the categorical energy and the classical
energy are related by nothing.

**It is the same class as the incident the file already records** — *"no
`sorry`, no `axiom` and no tautological conclusion, so no vacuity detector saw
it"* — one field over, and it **survived that repair**. The 2026-08-30 fix
corrected `unknot_iff` and did not look at the field consuming it.

**Not repaired, deliberately.** Making the constant universal changes what the
structure asserts; that is an authoring decision for the owner, not an agent's
fix, and §ASK THE OWNER applies. Recorded in the file and here.

**Corpus-grep before claiming:** `classicalLimitConst` appears **nowhere else**
in the corpus — not in any bean, audit, probe or other `.lean`. Not previously
recorded.

**So this bean's conclusion stands and its reasons should be replaced.** The
categorical↔classical leg still cannot bear weight — not because of sorries
(there are none) or the old blindness (fixed), but because the bridge field is
unconstraining as encoded. Open item (1) — *which of minimiser-or-canonical-
embedding the Bring surface is meant to supply* — is untouched and remains the
live research question.

---

## CORRECTION (2026-09-14) — the headline claim of this bean is WRONG

This bean, and PR #7370 which opened it, assert that the corpus has **no map
from a braid word to a curve in or on the Bring surface**. The owner said
otherwise and was right. `computations/qbeta/qbeta_cusp_lattice_geodesic_probe.py`
carries exactly that map, on the author's own steering of 2026-07-27: *"we can
associate to a braid word a geodesic (flow) on the torus for the particle/vortex
path"*. It is filed under **geodesic**; I searched for *embed / curve /
parametrise* near *bring*, and for consumers of the Möbius integrators, and the
map was one word away from every query I ran. A detector-blindness instance in
my own corpus-grep, not in a tool.

What was genuinely missing was the **geodesic → O'Hara energy** step, and that is
now built (`qbeta_bring_ohara_bridge_probe.py`, 7/7, merged #7374).

## What the built bridge gives — a NEGATIVE, and it is structural

`(m, ℓ) = (exponent sum, strand count)`. Both are letter-sum-type: the exponent
sum is a sum over letters, the strand count does not depend on the word at all.
So all four two-crossing gluon dressings share one lattice class, one geodesic
and one energy. **The O'Hara energy is innocent; the cusp-torus embedding is the
lossy step**, and it provably forgets the knot — the class is computed before the
modulus is ever consulted, so no modulus can repair it.

## Modulus sensitivity — DERIVED from Neumann–Zagier, correcting my own number

The bridge computes at `ω = e^{iπ/3}`, the shape at the **complete** structure
`u = 0`; the framework evaluates at meridian log-holonomy `∼ ln q₀ ≠ 0`, which
is the concern `qbeta_cusp_shape_drift_robustness_probe` raises. I first answered
it by drifting `ω` by hand at the `O(u) = 10.4 %` scale and reported 3.9–16.3 %
energy shifts. **That was an assumption about the drift dressed as a measurement
of it.**

`qbeta_neumann_zagier_cusp_modulus_probe.py` (8/8) derives the deformation from
NZ's own gluing equations (65)–(66) for `4₁` by series-inverting `u(v)`:

    τ(u) = 2√−3 · (1 + u²/3 + O(u⁴))

with `τ₀ = c₁ = 2√−3` and `c₃/c₁ = 1/3` **exactly**, matching NZ eq. (68) at
that slot; NZ eq. (52)'s odd-only structure is **verified on the computed
series**, not imposed, which is what forces the leading correction to be `u²`.
Cross-check worth having: `2√−3 = −2 + 4ω` **exactly**, so the NZ
meridian–longitude lattice is the index-4 sublattice of the corpus's hexagonal
`ℤ⟨1, ω⟩` (`cusp-shape-bar-parity.md`) — two independent sources, one lattice,
an exact integer relation.

Consequence: the real drift is **second order**, so the `(2,3)` energy moves
**0.163 %** (`u = ln q₀`) or **0.637 %** (`u = 2 ln q₀`), against the 4.29 % my
hand-picked `O(u)` drift gave. The bridge's figures are **robust at the
sub-percent level**, and the concern is answered without needing the
normalisation binary resolved — both branches clear it.

## What stays OPEN

The `u = ln q₀` vs `u = 2 ln q₀` meridian normalisation is the same factor of two
as bean `qou-yh67`'s NZ-½ binary (`κ_shape = √3/2` vs `κ_pot = √3/4`, the
`Φ = 2𝔙` factor), which `qou-yh67` records **cannot be settled numerically**.
Both branches are computed and **neither is adopted** — choosing the one that
lands a target is selection against the target. The factor enters `τ` squared, so
the two drifts differ by exactly 4×.

The `qou-99qc` dashboard rows stay un-re-scored and the gluon dressing stays
unselected: this bridge does not select, and nothing here proposes that it
should.

## 2026-09-14 (session gifted-feynman, 2) — THE FORK COLLAPSES: the answer is NEITHER

This bean asks which of (1) the FHW minimiser or (2) a canonical Bring embedding
supplies "the energy of a braid word", and calls it the research content.
**Measured, and neither branch survives.** Probe
`computations/qbeta/qbeta_candidate_closures_are_links_probe.py` (5/5).

### Route (1) cannot be cited: the candidates are LINKS, not knots

The closure of a braid word has one component per cycle of its underlying
permutation. Computed exactly in `S₃` (integer arithmetic; **no floats anywhere
in the probe**, inputs, intermediates or witness):

| candidate | letters | permutation | components |
|---|---|---|---|
| `nuc9` | 9 | `(0,2,1)` | **2** |
| **`nuc11_interleaved`** — LIVE SCORED | 11 | `(0,2,1)` | **2** |
| `nuc11_gen_grouped` | 11 | `(1,0,2)` | **2** |
| `…σ₁σ₀` | 11 | `(1,0,2)` | **2** |
| `…σ₀σ₁` | 11 | `(2,1,0)` | **2** |
| `…σ₁σ₁` | 11 | `(0,2,1)` | **2** |
| `…σ₀σ₀` | 11 | `(0,2,1)` | **2** |

**Not one is a knot.** FHW Theorem B, as held
(`library/arxiv-math-9301212v1/sections/sec-000-2-…md:12-14`), reads verbatim:

> Theorem B. If K is a smooth prime (not a connected sum) **knot**, then there
> exists a simple closed rectifiable γ_K of knot type K with E(γ_K) ≤ E(γ) for
> all rectifiable loops γ which are topologically ambient isotopic to K.

and the document quantifies throughout over **a single** curve `γ : S¹ → R³`
(`sec-front-matter.md:25-26`). A 2-component link satisfies neither hypothesis.
**Scope-(b); the invariant is the component count.**

**The corpus agrees from the other side.** `def:hadron`
(`content/…/knots-particles-confinement/hadron.md:3`) defines a hadron as
`K_1,…,K_n` **prime knot types** ⊕ `𝓛` a **link** — a composite of primes *and*
a link, i.e. both things Theorem B excludes, at once.

### 🛑 What is NOT claimed, and the distinction is load-bearing

This does **not** show no minimiser exists for these links. That is the
**Kusner–Sullivan CONJECTURE**, and the held text says so in terms
(`library/arxiv-1905.06064v1/sections/sec-000-1-introduction.md:85-86`):
*"Kusner and Sullivan **conjectured** that there are no minimizers in composite
knot classes, **supporting their intuition with numerical experiments** [33]."*
`[KS97]` is **not held**; FHW 1994 itself is **not held** (only the 1993 BAMS
announcement); and the held literature does not treat **links** at all. So:
Theorem B **does not apply** (proved), whether a minimiser exists anyway is
**open** — do not upgrade it.

### Route (2) is asserted nowhere

A canonical embedding of a braid word into/onto the **Bring** surface is not
proved, not conjectured, and not named as an object. Three homonyms are not it:
`prop:cohomological-embedding` is a genus/spectral admissibility **filter** for
**torus knots** and supplies no curve (and the corpus already flags the naive
geometric reading as **WRONG AS STATED**,
`docs/audits/2026-08-01-tau-knot-discussion-review.md:33`); *canonical
embedding* in the Bring audits means the algebro-geometric map of the genus-4
curve; and `qbeta_cusp_lattice_geodesic_probe` lands on the **genus-1 cusp
torus**, not Bring — its own bridge probe says *"the genus-4 Bring curve itself
is not used here"* — and is proved order-blind.

### So the question to ask is a different one

Not *which* of the two, but **whether the selection object should be a curve in
R³ at all**, given that every scored element is a 2-component link, that
`def:hadron` says so independently, and that the owner-ruled selection rule
(γγ + confinement SDP, `qou-ales`) already rejects `nuc11_interleaved` on the
`(2,1)` block. **That is an owner decision and is not taken here.** Nothing
selected, nothing re-scored.

### Two stale claims found in passing

`qou-6xt9`'s "WHAT IS ACTUALLY MISSING" lists (a) O'Hara 1991 not greppable and
(b) its DOI unverified. **Both are closed**: the paper is ingested at
`library/1-s20-0040938391900102-main/`, and `content/schema/references.ts:5602`
records the DOI verified 2026-09-13 against that full text. That bean wants an
update; not edited here, since it is another arc's.

## Option 4 enacted 2026-09-15 — the Möbius block is scoped in its own prose

The owner picked options 4 / 2 / 3 on `CategoricalMobiusEnergy.classicalLimit`
and asked for the formalize-first comparison first. The comparison established
that **option 2 (make the constant universal) is not available as the structure
is encoded** — `no_universal_classicalLimitConst` is now a sorry-free theorem,
so 2 is a request for new structure, not a value to supply. Option 4 is enacted;
option 3 (retire the field) is NOT, because retiring it would delete the affine
shape that is the block's actual content.

Enacted:

- `climax-volume-mass/mobius-energy.md` — a paragraph after the classical-limit
  display saying the additive constant is not determined by the construction,
  that every real value is realised by an additive shift preserving both Möbius
  invariance and the relation, and that a topological reading needs further
  structure fixing the additive zero of `E_cat`.
- `climax-volume-mass/mobius-energy.ts` — an `authorNotes` entry naming the
  three declarations and their axiom set.

Verification: render-QA grep battery clean (`$$` 6, inline `$` 52, braces 33/33,
`\Bigl`/`\Bigr` 3/3, no list-parser hijack, no non-ASCII inside math — the em
dashes are in prose, matching the file's existing §Archimedean paragraph);
`run-validate folio/quantum-observable-universe` against pinned platform
`df28d02` → **2 issue(s)**, both pre-existing and unrelated (a bibliography info
line, `lem:piece-a-corner-removal-obligation` without a Lean declaration).
No Lean changed in this commit.

The research target that option 2 actually names is `qou-uh5f`.


## 2026-10-10 — route 1 run: link Möbius energy of the canonical closed-braid embedding, multi-start (owner-chosen)

Owner, 2026-10-10: work the energy / O'Hara principle by **route 1**, *"Multi-start first"*, then record it. Probe: `computations/probes/ohara_link_energy/` (README there).

**Numerical evidence only.** Every value is a float64 **upper bound** from gradient flow, i.e. a local minimum. No Q_β, CODATA or mass number enters anything. Existence of minimisers is **open**: these are links, and FHW Theorem B covers prime knots only (2026-09-14 entry above).

**1. 🛑 Correction to this bean: the four 2-crossing gluon dressings close to TWO links, not four.** Checked by hand; the probe confirms it with matching Jones and Alexander polynomials. With `σ₁ = gen0` and `σ₂ = gen1`, `NUC9 = (σ₁σ₂)³·σ₁²σ₂`, and `Δ² = (σ₁σ₂)³` is central.
- `σ₁²σ₂·σ₁σ₂ = σ₁³σ₂σ₁ ~ σ₁⁴σ₂` and `σ₁²σ₂·σ₁σ₁ ~ σ₁⁴σ₂`. So **`gluon_s0_s1` ≅ `gluon_s0_s0` = `nuc11_interleaved`** (class B).
- `σ₁²σ₂σ₂σ₁ ~ σ₁³σ₂²`, and `σ₁²σ₂³ ~ σ₁³σ₂²` by conjugation with Δ. So **`gluon_s1_s0` ≅ `gluon_s1_s1`** (class A).

"All four 2-crossing candidates are distinct links" (§"The gap, precisely") holds for the corpus's **q-shift-decorated letters**, not for any geometric closure. The traces that differ there are traces of the decorated elements.

**2. Calibration.**
- Hopf: `8 + 4π² = 47.4784`; the flow gives 47.4805–47.4839, with the mutual term always ≥ 2π² and within 0.012 %.
- Trefoil: 74.42. The literature ≈74.4 is not held in `library/`, so it is unverified.
- Möbius invariance holds to 3e-13.

**3. Ranking (multi-start, pre-registered analysis).**

| pair | gap | combined error | separated? |
|---|---|---|---|
| nuc9 (234.2) < A (≈291.0) | 56.7 | 1.1 | yes |
| nuc9 < B (≈291.6) | 57.9 | 0.9 | yes |
| A < gen_grouped | 23.6 | 1.0 | yes |
| B < gen_grouped | 22.4 | 0.7 | yes |
| **A vs B** | **1.1** | **1.2** | **no** |

- Route 1's single-start A/B gap of 4.8 was an artefact: every start landed in one of B's four local minima.
- `gen_grouped` did not converge (12 different minima from 12 starts).
- The discrete flow undercounts the energy by a shape-dependent 0.4–0.8 at N=256, which limits how finely close minima can be ranked.

**4. 🛑 What this route can never do.** The flowed link energy depends only on the isotopy class, so it **cannot separate `gluon_s0_s1` from `nuc11_interleaved`**: they are the same link. If those must be told apart, no embedding energy of the closure can do it. What distinguishes them is the decoration on the letters, not the closure.

**What it does give.** An order-sensitive, parameter-free ranking that separates `nuc9` from the 11-letter dressings, and both from `gen_grouped`. It cannot currently decide between the two gluon-dressing classes.

**Not claimed.** Nothing is selected or wired, and no dashboard row is re-scored. Disclosed post-hoc method changes are listed in the probe README.

**Open next steps (none started).**
- To try to settle A vs B: flow the spectral functional directly, and put more points on the knotted component. Both are method changes and would need a new pre-registration.
- Route 2 (a Bring-surface embedding) remains undefined.
- Route 3 (`qou-uh5f`) is untouched.

## 2026-10-11 — CORRECTION: route 2 used sign-erased candidates (results_signed.md)

Route 2 and options 1 through 1d (and route 1, ohara_link_energy) took the seen candidates from the sign-erased generator list in qbeta_candidate_closures_are_links_probe. The canonical nucleon (pyhecke.atom.build_nucleon_nf) has a (σ₀σ₁⁻¹)³ core and averaged ud letters, so it is a SUM OF FOUR BRAIDS. Under route 2 every proton term has a Bring loop (L = 9.21 / 15.94 / 6.37 / 20.44), whereas the sign-erased nuc11 is parabolic with no loop. Every seen-candidate read-across from route 2 is WITHDRAWN, including 1d's "Rule A → nuc11, Rule B → class A". The fresh-positive-word results stand. γγ words (σ₀σ₁⁻¹)^k never get a Bring loop under route 2's "exactly one fixed point" rule: this is a limit of the rule (3 ∤ k: no conjugate of Γ₀(2) contains the word; 3 | k: the word is pure, so all three conjugates contain it). Scope (a). The selection rule stays OPEN.


## 2026-10-11 (PR #7695)

Neutron expansion in `signed_candidates_probe.py` was wrong (uu→dd instead of ud·ud·dd); fixed and now checked against `build_nucleon_nf_mp`. Core (σ₀σ₁⁻¹)³ and 00001100011 are the same Bring loop though not conjugate. B3: under Hecke H₃(q₀) the 2×2 quantity reduces to Wedderburn characters, x = |χ_(2,1)|/√|χ_(3)χ_(1³)|, det = −([2]_q/2)⁴ for both nucleons; under Burau t = −q₀, det = χ_(3). The normalisations disagree in type on every row; neither adopted; B4 (no energy for sums) stays default. Selection still OPEN.

## Round 69 Formalization Progress (PR #8293)
- Formalized `QOU.shiftEnergy_comp_const_and_energy` (sorry-free, 0 advisories across all 6 static vacuity audits).
- Verified at 80-dps `mpmath` (`computations/probes/scale_mobius_adjoint_reduced_trefoil_probe.py`, `scriptHash: ae187b673714`, Commit 1 `9b139cda51963d9af6817b576a80c90bb2f74d00`, Commit 2 / Witness `474ee8c61ef5b687f244b6a129aeb23ef9956372`, PR `litlfred/qou#8293`).



## 2026-11-17 sibling sweep
Route-1 sign-erasure fix is on PR #7603 / #7893 (open). Left: review and merge on owner tap; re-run the Route-1 witness after merge.
Recorded 2026-11-17 from the stale-sibling-session sweep (table: /mnt/project-files/qou-sibling-consolidation/table.md). Source session archived; work not lost.


## 2026-11-18 correction to the 2026-11-17 sweep line (session_0151ZZJxLhUX4zjeYHxiouec)
The line "Route-1 sign-erasure fix is on PR #7603 / #7893 (open)" was wrong on three counts:
- **#7603 is not a sign-erasure fix.** It is the Lean result χ_(2,1)(Δ_S) = 0 (`QBeta/DeltaSTwoRowCharacterVanishes.lean`, bean qou-cds1). It is unrelated to this bean.
- **#7893 is merged, not open** (2026-11-15). It ported #7603's Lean to main, where the file now lives. #7603 itself is still open and fully superseded.
- **No route-1 sign-erasure fix exists anywhere.** On main 313af682e, `computations/probes/ohara_link_energy/braid_topology.py` still takes "positive letters, verbatim" from `qbeta_candidate_closures_are_links_probe.py`. Only route 2 was redone on signed candidates (`bring_route2/signed_candidates_probe.py`, PR #7695).
So route 1's seen-candidate results stand withdrawn, per the 2026-10-11 correction. Redoing them on the signed nucleon runs into the same B4 problem: the signed nucleon is a sum of four braids, and nothing defines an energy for a sum. Nothing changed.

Claimed by claude/w10-continuum-ecat-intranuc-em-20261123 (Worker 18, 2026-11-23)

EOS 2026-11-23 (PR #9219, HEAD 23ab7c141ec): Proved regInvDistSq_lipschitz, regPairKernel_lipschitz, subdivision_riemann_error_bound, subdivision_dyadic_step_bound, regPairKernel_dyadic_step_bound, and ecat_regular_block_decomposition in QOU/QBeta/ContinuumECatIntraNucleonEM.lean (0 sorry, 0 custom axioms). Verified N=16..256 Richardson/Shanks convergence < 10^-12 at 80 dps, plus primitive Bring cusp-torus O'Hara geodesics (0,1) -> 0 and (2,3) -> 122.1997 (and recorded that non-primitive (0,3)=3*(0,1) is a 3-fold self-covering curve with infinite O'Hara energy).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-02 — route 1: the conjugacy finding is retracted explicitly, and the probe README now says so (#10885, PR #10886)

The 2026-10-11 and 2026-11-18 entries withdrew route 1's candidate results. One claim from my 2026-10-10 entry needs naming on its own, because it reads like topology rather than a candidate row: **"the four 2-crossing gluon dressings close to TWO links"**. That conjugacy was checked on the **positive** words. It says nothing about the corpus element, whose core is `(σ₀σ₁⁻¹)³` and whose ud letters are `½(σ+σ⁻¹)` (`pyhecke.atom.build_nucleon_nf`, checked against source). **Retracted.**

PR #10886 adds a WITHDRAWN banner to `computations/probes/ohara_link_energy/README.md` and a pointer atop both results files. The calibration and the discretisation-bias finding still stand.

**Next (owner choice, 2026-12-02):** re-run route 1 on each of the four signed braid terms for the proton and the neutron, reported **per term with no combining**, consistent with owner default B4: no energy is defined for the sum.

## 2026-12-05 — handover (session 014L5sFjSE2QEsrDNLiajn29 archiving)

- **Route 1 correction: done.** PR #10886 is merged. It added a WITHDRAWN banner to `ohara_link_energy/README.md` and pointers at the top of both results files.
- **Route 1 redo on the signed terms:** moved to its own bean, **`qou-60re`**. Its exact topology is done; its energies are unfinished. The WIP is on branch `claude/ohara-route1-signed-terms-wip-2026-12-05`.
- **Lean `χ_(2,1)(Δ_S) = 0`:** on main via #7893. PR #7603 was closed as superseded.
- **Open owner questions** (recorded on `qou-60re`): whether "no gluon" covers the γγ letters ("don't think so", tentative), and whether B4 is ever lifted for sums.


## 2026-12-07 — the homomorphism route is excluded; the lifting route is identified (https://claude.ai/code/session_01Qmmkt8v14tHunwjYgFuv7Y)

(1) Any homomorphism B3 -> Δ(2,4,5) ⊂ PSL(2,R) has cyclic image. B3 = <x, y | x^2 = y^3>. Torsion in a triangle group is conjugate to powers of the generators (orders 2, 4, 5), so there is no element of order 3; if x^2 = y^3 = 1 then y = 1. Otherwise z = x^2 = y^3 ≠ 1 commutes with x and y, and centralisers in a Fuchsian group are cyclic, so x, y lie in one cyclic group. So a braid word maps to g^{writhe}: the same scope-(b) exclusion as the letter-sum class (σ1σ0 and σ0σ1 have equal writhe). Lean support: `QOU.BringLengthSpectrum.trace_ne_one_mod_two` shows directly that the norm-one group O^1 (the even part of Δ) has no trace ±1, i.e. no element of order 3. Cited for the rest: torsion in triangle groups; cyclic centralisers in Fuchsian groups.
(2) The live route is lifting: the stabiliser K ⊂ B3 of Bring's monodromy triple under the Hurwitz action has index 720 (qou-dmkk) and lifts (Birman–Hilden for the branched cover Bring -> sphere) to Bring's mapping class group, which moves closed geodesics. Their lengths are now exact (2 arccosh(t/2), t in Z[φ], `computations/probes/bring_length_spectrum/`). A braid in K then acts on the explicit length spectrum. None of e, mu, the tau candidate is in K; their powers e^2, mu^120, tau^10 are. Not built yet.


## 2026-12-07 (later) — correction: the lifting route is degenerate too

The earlier note called the lift through the Hurwitz stabiliser "the live route". It is not. Bring's Belyi map has three branch points, and B3 = Mod(D, 3 points) acts on it only through the forgetful map to Mod(S², 3 marked points) ≅ S3, which is finite (Farb–Margalit, *A Primer on Mapping Class Groups*, Prop. 2.3). A homeomorphism of the sphere preserving the branch data lifts, up to isotopy, to an element of a finite group of mapping classes, which are realised by conformal automorphisms of Bring (extensions of S5 by deck data). Isometries preserve every geodesic length. So any braid in the stabiliser K acts on Bring's length spectrum by permuting geodesics of equal length: no length-based energy can discriminate braids this way. The computation agrees: the full twist acts trivially, and the action on Nielsen classes factors through S3 (qou-dmkk).

Status of routes: (1) homomorphisms B3 → Δ(2,4,5): cyclic image (writhe only). (2) Lifting through the Belyi cover: finite image, length-preserving. Routes that are not excluded: (3) the surface braid group B_n(Bring) / point-pushing (Birman exact sequence), where braids move points on Bring itself and do change curves; (4) a non-group encoding: a word in σ0, σ1 read in the free group F2 → Γ via two chosen hyperbolic elements, giving an exact trace 2 arccosh(|tr|/2) per word, at the cost of dropping the braid relation. Neither is built; the choice is the owner's.


## 2026-12-07 (owner tap "Surface braids on Bring") — a braid-respecting map to Bring's geodesics is built

Route chosen: Dehn twists on a one-holed torus immersed in Bring, spanned by two systoles A, B ∈ Γ (tr = 2 + 5φ, tr[A, B] = −648 − 1050φ; one pair type at C = 3000). σ0 ↦ T_a, σ1 ↦ T_b through B3 ≅ Mod(S_1^1), so the braid relation holds, and every braid word gives exact ℤ[φ] traces for the images of α, β, αβ. Separates braids of equal writhe (σ0σ1 vs σ0³σ1⁻¹). The full twist maps to (T_aT_b)³, a square root of the boundary twist; it preserves lengths. Not shown: embeddedness of the torus, canonicity of the pair. Branch `claude/bring-surface-braids`, `computations/probes/bring_surface_braids/RESULTS.md`.
Owner follow-up (09:19Z, q-geodesics respecting q-triangles): scoped in `computations/probes/bring_q_geodesics/RESULTS.md` — the (2,4,5) tiling is rigid, so q-lengths are Bonahon–Wong quantum traces on an ideal triangulation of this torus; exact q-Fricke product-to-sum checked; the torus shears solved exactly over ℚ(√5) (boundary multiplier m² − (648 + 1050φ)m + 1 = 0). Not yet: closed-surface quantum trace; braid action as quantum mutation.
- 2026-12-07 (owner, Podleś follow-up): the systole torus's Farey quantum traces satisfy cyclic U′_q(so₃) (Bullock–Przytycki); Casimir = [2]_q − (M̂ + M̂⁻¹). As Koornwinder AW(3) it has B = D₀ = D₁ = 0; within the (σ, τ)-spherical family this forces σ = τ = 0, the equatorial Podleś sphere (identification σ = 0 ↔ equator cited). Bring enters only through the Casimir value. `computations/probes/bring_podles_parameter/RESULTS.md`, branch `claude/bring-podles-skein`.
- 2026-12-07 (owner "Go"): Lean `QOU/BringsSurface/BringSystoleTorusSkein.lean` proves the three U′_q(so₃) relations, the Casimir = (h² + h⁻²) − e(2,2,2) − e(−2,−2,−2), boundary centrality, and Bring's classical Fricke value. `computations/probes/bring_skein_rep/`: irreducible N-dim representations (N = 3, 5) at roots of unity with Bring's central values; Chebyshev gives T_N(ρ(T)) = 2 + 5φ, 2 + 5φ, 12 + 20φ. Branch `claude/bring-skein-lean`.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Open as stated. Grouped under Theme G (geometry, spectra and owner calls).

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
