# Tranche 5 triage: where the paper's statements assume more than their Lean proofs

- **Date:** 2026-12-31
- **Bean:** `qou-qdwi` (epic `qou-dq3c`); related: `qou-mp5s` item 2.
- **Scope:** measurement and triage only. No paper text is changed here; every prose change
  listed below needs the owner's card.
- **Fitting:** none. No measured value enters.

## 1. What was measured

`scripts/vacuum-aether-axiom-audit.py` scans statement blocks only under
`folio/quantum-observable-universe/`. Since #21664 the paper lives in the five `folio/meqou-*`
folders, so on main the audit reports **0** paper blocks. Run with the scan widened to the five
folders (no other change), it reads 5,514 statement blocks and reports:

| Finding | Blocks |
|---|---|
| "of / over a field" on what the detector reads as ring algebra | 191 |
| full observable universe named where the detector sees none of rigidity, Haar radical, adjoint, volume form | 149 |

These are pattern hits, not verdicts. This audit triages the first row by checking each block's
`lean.ref` against its Lean module. The second row is not triaged here (§4).

## 2. Triage of the 191 "field" blocks

Method: resolve each block's `lean.ref` to a module file in this repository and test the
source (comments stripped) for a field or division-ring binder, `ℝ`, `ℂ`, or a module behind the
transcendental boundary.

| Class | Blocks | Meaning |
|---|---|---|
| Lean itself uses a field or the reals | 82 | The prose matches the Lean. Any debt is on the Lean side (base-ring strangler), not a prose mismatch. |
| No `lean.ref` (remarks, prose, examples) | 43 | Nothing to compare against. |
| `lean.ref` does not resolve to a module here | 10 | Reference is stale or points outside this tree; not compared. |
| Lean module is an import shim (source now in `MathlibContrib`) | 26 | Not compared: the source is in another repository. |
| Lean module here has no field binder | 30 | Read one by one, below. |

Blind spots: a field assumption written as a hypothesis (`IsField K`) is not a binder and is
missed by the test; the test does not look at the specific theorem, only at its module.

### 2.1 The 30 locally checkable blocks, read

Most already state the result over a commutative ring and mention a field only as the special
case ("over a field this means …"). Those need no change. The table gives the phrase the detector
matched; the last column is my reading.

| Block | Matched phrase | Reading |
|---|---|---|
| `meqou-foundations/quantum-observable-universes/transcription-fibre-rank-two.md` | utomatically whenever $R$ is a local ring (in particular, a field) or a principal ideal domain | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-foundations/lifting-and-descent/categorical-jet-prolongation.md` | ject does not in general inherit the Frobenius–Hopf structure of $A$: over a field $k$ of characteristic zero  | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-foundations/lifting-and-descent/fibre-jet-connection.md` | nd for which $\nabla^V_{X} W = v[X, W]$ for every horizontal lift $X$ of a field on $B$ | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-geometry-and-mass/mass-endomorphism/markov-trace-weak-counit.md` | So over a field in which $q^2$ is not a primitive third | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/eightfold-way/octahedral-quartic-pencil.md` | So over a field in which $2 \neq 0$ the curve $C_t : f_ | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-annexes/appendix-standard-model/btest-weinberg-unification-scale-free.md` | nvertible (so that $4$ and $3u_{\mathrm{EM}}$ are units; for instance over a field of characteristic $0$ with  | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-annexes/appendix-standard-model/ckm-fibre-is-h1-multiplicity-plane.md` |  Over a field in which $2 \neq 0$ all of them are con | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-annexes/appendix-standard-model/hecke-sign-channel-is-fermi.md` | if $q^2 + 1$ is a unit (over a field, if $q^2 + 1 \neq 0$), a pair state $x | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-annexes/appendix-standard-model/odd-torus-character-bend-strip.md` | In a field, item 2 says $1 < \chi_5^2/(\chi_3\chi_ | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-annexes/appendix-surreals/homogeneous-lawvere-eudoxus-surreal-cuts.md` | e, Lawvere's enriched cuts \cite{lawvere1973} are classically indexed over a field of fractions, and Eudoxus a | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-empirics/predicted-spectra/dirac-square-spin-factor.md` | relations of $\mathbf{L}$ only if $\lambda(\lambda - 1)\,c\,S_k = 0$; over a field, with $c \ne 0$ and $\mathb | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-foundations/dynamics-of-the-vacuum/independent-strands.md` | For semisimple categories over a field, the criterion for two braided subcateg | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-foundations/quantum-networks-and-entanglement/electrical-network-bridge.md` |  Over a field, Baez and Fong \cite{baez-fong2018} pac | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-foundations/quantum-universes/fundamental-object.md` | It is formed in the same way over any residue field of $R$ from the image of $\tau(\eta)$ | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-geometry-and-mass/brings-surface/type-d-algebra-level-k.md` | Let $K$ be a field in which $2 \neq 0$, and let $\mathcal{ | No change. The Lean takes `IsField K` as a hypothesis; the field is used. |
| `meqou-geometry-and-mass/mass-endomorphism/hecke-radical-is-tl-kernel.md` | Over a field the condition says that the sums are no | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-geometry-and-mass/mass-endomorphism/quantum-six-j-root-of-unity.md` | ^{2r} = 1$ and $q^{2n} - 1$ is a unit for $0 < n < r$; in a field this means that $q^2$ is a primitive $r | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-geometry-and-mass/q-geometry/shape-field-is-invariant-trace-field.md` | *Let $K$ be a field of characteristic different from $2$, a | No change expected: the statement is about fields (trace fields). Not checked against the theorem. |
| `meqou-geometry-and-mass/q-geometry/van-der-put-reversat-irreducible-q-difference-modules.md` | K^{\times}$, and let $\phi$ be the automorphism $\phi(f)(z) = f(qz)$ of the field $K(\!(z)\!)$ of formal Laure | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/eightfold-way/magnetic-axial-joint-closure.md` | *Let $R$ be a field of characteristic zero, $d, r, a \in R$ | **Candidate.** Lean `both_close_iff` is over a commutative ring with `6` and `r + 1` units; the statement opens "Let R be a field of characteristic zero". |
| `meqou-standard-model/eightfold-way/nucleon-q-tensor-element.md` | otimes K + 1 \otimes E$, $\Delta F = F \otimes 1 + K^{-1} \otimes F$, over a field in which $q^2 \neq 1$, $[2] | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/eightfold-way/primitive-braid-rep-conductor-seven.md` | *Let $k$ be a field of characteristic zero, and let $\rho \ | Not checked against the theorem; left as is. |
| `meqou-standard-model/eightfold-way/strand-pair-submodules.md` | Over a field the only ideals are $0$ and $R$ | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/mass-archimedean-realisation/staircase-shell-weight.md` | *Let $K$ be a field, let $q \in K$ with $q^2 + 1 \neq 0$ be | **Candidate.** Lean `shell_expression_eq_zero` is over a commutative ring with `q² + 1` a unit; the statement opens "Let K be a field … q² + 1 ≠ 0". |
| `meqou-standard-model/mass-archimedean-realisation/state-integral-residue-holomorphic-blocks.md` |  analytic continuation, contour estimates, or division in a field | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/mass-habiro-plancherel/binding-series-one-body-order.md` | ws for example $B_n = 1/((1-q)(1-q^2)\cdots(1-q^n))$ with $R = 1 - x$ over a field | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/nuclear-interactions/casimir-polynomial-n-strands.md` | The condition on $q$ holds in a field when $q$ is not a root of unity | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/nuclear-interactions/composite-beta-shape-and-benchmark-upgrade.md` | m{surf}}(u) < 2\,L_{1,\mathrm{cl}}^{\mathrm{surf}}(u)$ (corresponding over a field of characteristic zero to $ | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/nuclear-interactions/jucys-murphy-power-sums-casimir.md` |  Over a field of characteristic zero, with $q$ not a  | Ring statement with a field remark, or the word names a different object; no change. |
| `meqou-standard-model/nuclear-interactions/tower-trace-weights-quantum-dimensions.md` | *(b) Let $R$ be a field, and let $q - q^{-1}$ and $q + q^{-1}$  | **Candidate, part (b) only.** The cited Lean `markov_weights_eq_qdim` is over a commutative ring with `q` a unit; whether part (b) rests on a different, field-level lemma was not checked. |

**Result:** three candidates for a prose change, out of 30 read. The other 27
are either already ring statements or genuinely about fields.

### 2.2 The 26 shim-backed blocks (not compared)

- `meqou-foundations/quantum-observable-universes/fibre-polynomial-growth.md`
- `meqou-foundations/quantum-observable-universes/tannaka-krein-equivalence.md`
- `meqou-foundations/braids-and-knots/hecke-simple-modules-restricted.md`
- `meqou-foundations/braids-and-knots/modular-branching-rule.md`
- `meqou-foundations/braids-and-knots/restricted-partitions-crystal.md`
- `meqou-annexes/appendix-standard-model/label-trading-one-factor.md`
- `meqou-foundations/dynamics-of-the-vacuum/exterior-states.md`
- `meqou-foundations/quantum-networks-and-entanglement/kron-groebner-elimination.md`
- `meqou-foundations/quantum-networks-and-entanglement/rank-two-fibre-jimbo-braiding.md`
- `meqou-foundations/quantum-universes/frobenius-hopf-two-coproducts.md`
- `meqou-geometry-and-mass/climax-volume-mass/knot-operator-energy-exists.md`
- `meqou-geometry-and-mass/mass-endomorphism/explicit-central-idempotent-cross-checks.md`
- `meqou-geometry-and-mass/mass-endomorphism/explicit-central-idempotent.md`
- `meqou-geometry-and-mass/mass-endomorphism/full-twist-block-support.md`
- `meqou-geometry-and-mass/mass-endomorphism/hecke-baer-star-generic.md`
- `meqou-geometry-and-mass/mass-endomorphism/spectral-sequence-collapse.md`
- `meqou-standard-model/eightfold-way/su2-level-four-conformal-embedding.md`
- `meqou-standard-model/knots-particles-confinement/cemetery-group.md`
- `meqou-standard-model/knots-particles-confinement/shell-schur-weyl-self-duality.md`
- `meqou-standard-model/mass-archimedean-realisation/reeb-linking-cwf-normalization.md`
- `meqou-standard-model/mass-archimedean-realisation/zeta8-witness-level2-su2.md`
- `meqou-standard-model/mass-habiro-plancherel/bar-even-ladder-variable.md`
- `meqou-standard-model/mass-habiro-plancherel/bring-residue-resolvent.md`
- `meqou-standard-model/mass-habiro-plancherel/crystal-r-matrix-sub-lemma.md`
- `meqou-standard-model/mass-habiro-plancherel/specht-module-recognition.md`
- `meqou-standard-model/nuclear-interactions/uqsu4-casimir-from-full-twist.md`

## 3. What this says about the audit

- The detector's 191 is an upper bound that is mostly not debt: of the 30 blocks that could be
  read against local Lean, 3 are real mismatches.
- The audit should scan the five `meqou-*` folders (`qou-mp5s` item 2). Doing that makes its
  `--check` report paper-side findings again; the baseline keys still use the old folder name and
  need remapping in the same change.
- The "field" pattern should not fire on "(in particular, a field)", "over a field this means",
  "trace field", "shape field", "field of fractions", "residue field". That is a detector change,
  not a paper change.

## 4. Not done here

- The 149 "full observable universe" blocks. Since #15420 the unbundled interfaces exist
  (`T2QuVsQouAxiomUnbundling`), and the Lean-side count fell from 157 to 7, but whether a prose
  statement "Let (C, A, τ) be a quantum observable universe" should be weakened is a per-block
  mathematical judgement about which axioms the proof uses. Proposed as the next batch.
- The upfront hypothesis-stratum summary for Chapters 2–3 (V0 braided category, V1 vacuum ring
  `(k, δ)`, V2 aether ring, the two axiom layers, post-τ). The axiom names changed on 2026-12-29
  (Noether N0–N2, Wigner W0–W3; "a quantum universe has two axioms, Time and Frame"), so the
  summary has to be written against those, and it is paper text: it needs the owner's card.
- The 26 shim-backed and 10 unresolved blocks.

## 5. Literature

No mathematical claim is made here; the audit compares statements with their formalisations. For
the practice of stating results at the weakest hypothesis, see N. Bourbaki, *Algèbre commutative*,
Ch. II (localisation: unit hypotheses in place of fields), and the Mathlib contribution guide's
"generality" convention, which the base-ring strangler follows.
