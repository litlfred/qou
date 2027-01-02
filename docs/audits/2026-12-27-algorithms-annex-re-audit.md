# Algorithms annex re-audit (bean qou-mba8), 2026-12-27

Read-only. Nothing in the annex changes here. Measured on `origin/main` at
`bc5eac34446`. Purpose: replace the numbers in the 2026-11-23 options brief
(branch `claude/annex-mba-consolidation-options-20261123`, `196f34d7152`), which
counted 22 blocks, before the owner is asked to choose a shape.

## Literature

This is a structural audit of our own appendix, not a mathematical claim, so no
literature search bears on it. The prior-art blocks the annex already carries
(`rem:lp-sdp-bootstrap-prior-art`; Garoufalidis–Wheeler and
Garoufalidis–Gu–Mariño blocks) were not re-checked against their sources.

## Method

`folio/quantum-observable-universe/appendix-mass-binding-algorithms/`, every
`.ts` manifest. Kind from the builder call (`export default <kind>(`); label;
`lean.ref`; `computation.script`. "Outside callers" are `.ts`/`.md` files elsewhere
in the paper that name the label as `"label"` or `#label)`; the generated
`notation/definition-index.md` is excluded (it lists every block). Lean refs were
resolved by grepping the last name component for a declaration keyword under
`lean/` and the annex's own siblings (a weak check: it shows the name exists, not
that the namespace matches).

## What the annex is now

The chapter is titled *Computational, Dual-Certificate, and Transfer-Matrix
Algorithms*. It has **130 blocks across 9 sections** (one is the chapter manifest):

| kind | count |
|---|---:|
| proof | 32 |
| proposition | 31 |
| table | 30 |
| prose | 18 |
| algorithm | 9 |
| remark | 6 |
| definition | 3 |
| theorem | 1 |

By theme (filename prefix and section):

| theme | blocks | section(s) |
|---|---:|---|
| Transfer matrices (`tm-*`, with 30 tables, worked light- and heavy-nucleus examples, Pauli witnesses) | 45 + 4 witness | 3, 4, 5, 6 |
| $5_2$ trace field, saddle sum rule, Stokes matrices, level-seven ladder | 25 | 7, 8 |
| Tetrahedron index and the $4_1$ / $5_2$ Stokes constants; Garoufalidis–Wheeler, GGM | 16 | 8, 9 |
| Finite duality: Farkas, LP and SDP weak and strong duality, Lagrangian dual, relaxed rounding, cascade termination, exact penalty | ~19 | 2 |
| Algorithms ($\mathcal{L}_0$–$\mathcal{L}_4$) | 9 | 1 |
| Intro and thread prose | ~6 | — |

So most of the annex is no longer "mass and binding algorithms". It holds three
bodies of mathematics that each read as a chapter or appendix on their own
(transfer matrices; $q$-series Stokes data of $4_1$ and $5_2$; finite duality
over ordered rings) and one compact algorithms section.

## Outside callers

Only **10 of 130** labels are cited from outside the annex:

| label | callers |
|---|---:|
| `thm:lp-duality-ordered-ring` | 12 |
| `prop:lp-weak-duality-ordered-ring` | 4 |
| `prop:ordered-ring-farkas` | 4 |
| `app:mass-binding-algorithms` (chapter) | 3 |
| `prop:lp-strong-duality` | 1 |
| `prop:fivetwo-saddle-sum-rule` | 1 |
| `alg:collision-height-sdp-certificate` | 1 |
| `alg:aether-period-mass-resolvent` | 1 |
| `def:witness-4he`, `def:witness-8be`, `def:witness-12c` | 1 each |
| `tm-notation` | 2 |

The duality block is the only part the body chapters lean on. Everything else
could move with no outside edits except the chapter-level `app:` link.

## Defects and flags found

1. ~~**One unresolved Lean ref.**~~ Withdrawn 2026-12-28: `alg:tetrahedral-simplicial-nuclear-binding`
   names `qou:QOU.QuantumNetworks.tetrahedral_simplicial_network_saturation`, which is declared in
   the content-block sibling `nuclear-interactions/tetrahedral-simplicial-network-saturation.lean`.
   The search here covered only `lean/`. See the addendum.
2. **A convention-C lemma as an algorithm's Lean ref.**
   `alg:q-beta-chirality-jet-evaluation` cites
   `QOU.QBeta.decayLadder_zC_threeRow_ne_zero`, the lemma that the
   convention-C decay ladder is incompatible with the mass channel. Whether the
   algorithm is stated under C or is citing the exclusion on purpose needs a read.
3. **30 Lean refs carry `validation: "not_checked"`.**
4. **Two prose blocks hold long decimals** (`fivetwo-trace-field-arithmetic.md`,
   `tm-worked-examples.md`); not checked for pin or convention.

Checked and clean: no `float64` / `numpy` / `scipy` / `cvxpy` wording in any
`.md`; no "Yang–Baxter confluence for $n \ge 4$" claim; no `sorry` in the four
sibling `.lean` files; every `computation.script` path exists. The two
bibliography errors the November brief found (`ram1991`, `hoefsmit1974`) are
fixed on main (DOIs `10.1007/BF01243921`, `10.14288/1.0080112`).

## What this means for the shape decision

The November brief's four shapes were priced on 22 blocks and are not usable as
written. On today's numbers the natural shapes are:

- **Keep one appendix**, retitled and reordered by theme (no moves).
- **Split by theme** into: finite duality (the 12-caller block, which also reads
  as general optimisation infrastructure); transfer matrices (45 + 4 blocks, its
  own appendix again); $q$-series Stokes data of $4_1$ / $5_2$ (≈ 41 blocks,
  a natural neighbour of `appendix-knot-periodic-table`); and a compact
  algorithms annex of the 9 `alg:` blocks.
- **Fold the duality theory into a body chapter** and split the rest.

No shape moves a number. The four defects above can be fixed under any shape.

## Addendum: owner choice and flag follow-up (2026-12-27 18:19Z)

Owner card: **"Split into four appendices."** Done in the same PR. Annex B keeps the 9 algorithm
blocks plus `alg:collision-height-sdp-certificate` (moved out of the Stokes section, since it is an
algorithm), the intro and the prior-art remark. The other three are new annexes:
- H `appendix-knot-stokes-data`, 48 blocks;
- I `appendix-finite-duality`, 20 blocks;
- J `appendix-transfer-matrices`, 50 blocks.

Letters A–G are kept, so no existing "Annex E Stage 4"-style reference moves. The three new annexes
travel with Volume II, like their source. Block attestations moved with their blocks. Seven of them
already had an older copy at `appendix-transfer-matrices/` from before an earlier merge. In each
case the moved copy was equal to the older one or a superset of it, so the moved copy replaced it
and no entry was lost.

The flags:
1. `alg:tetrahedral-simplicial-nuclear-binding` → `QOU.QuantumNetworks.tetrahedral_simplicial_network_saturation`:
   **resolves; this flag was wrong** (corrected 2026-12-28). Both the block
   `prop:tetrahedral-simplicial-network-saturation`
   (`nuclear-interactions/tetrahedral-simplicial-network-saturation.ts`) and the declaration exist.
   The declaration is in the block's content-block sibling
   `nuclear-interactions/tetrahedral-simplicial-network-saturation.lean`, not in the library tree
   `lean/QOU/`, and the re-audit searched only the library tree. The earlier text said that no such
   block exists either; that was also wrong. `gen-volume-indices.ts --unresolved` does not list this
   ref, and `definition-index.md` already links it. No change is needed. What else this error
   reached: the addendum note on PR 20828 and the thread's report. No content block, bean or Lean
   file repeated it.
2. `alg:q-beta-chirality-jet-evaluation` citing `decayLadder_zC_threeRow_ne_zero`: **intentional**.
   The block's own text says three-row vanishing on `TL_3(q₀)` precludes transferring the legacy
   (convention-C) coefficients, and that is exactly what the lemma proves. No change.
3. 30 refs `validation: "not_checked"`: unchanged. Clearing them needs a lean-direct run per ref.
4. Long decimals: **correct**. `z(q₀) ≈ 0.612688` is the convention-D Markov weight at the proton
   pin (0.6126880371…). The 5₂ field roots `0.78492 ± 1.30714 i`, `0.43016` are the roots of
   `x³ − 2x² + 3x − 1`, discriminant −23. No change.
