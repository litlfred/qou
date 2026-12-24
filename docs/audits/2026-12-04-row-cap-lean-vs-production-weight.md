# The row-cap theorem and the production weight quantify over different `w`

**Status: OPEN, scope (a).** Measured on `origin/main` `001b11413d5`, 2026-12-04.
Carried over from PR #7229 (closed-superseded; salvaged to `main` as
`d80e1bc172b`). This note exists because the finding previously lived only in a
PR comment, a PR body and a bean body — and all three are now unreachable: the
PR is closed and the bean was salvaged into `beans/defs/`, a directory that is
not present on `main`.

## The two statements

**Lean** — `folio/quantum-observable-universe/mass-theory/mass-coefficient-shadow-price.lean`,
`MassCoefficientShadowPrice.weight_ne_zero_of_shadow_price_ne_zero`, whose own
docstring reads:

> Contrapositive, which is how a search uses it: a block that prices anything at
> all must have a nonzero canonical weight — so **under convention D it must have
> at most two rows**.

It quantifies over the class field `c.w` — the canonical, convention-D
(two-row-truncated) weight.

**Production** — `computations/hecke_core_legacy.py :: lp_shadow_price`:

```
y_lambda = w_lambda / d_lambda  -  1/[k]_q!        w_lambda = d_q(lambda)^2 / [k]_q!
```

`wedderburn_weight` is the **un-truncated** q-Wedderburn weight: it carries no
`z`, so it is neither convention C nor D, and it is nonzero for blocks of any
row count.

## What that costs, measured

Structural count over `k = 2..K_PARTITION_MAX = 11` (main's own constant), by
integer hook-length arithmetic — no mpmath, so it is reproducible in a bare
container:

| | count |
|---|---|
| partitions in the YSN-bearing set | 193 |
| one-dimensional (`d == 1`) — main returns exact `mpf(0)` | 20 |
| `ell(lambda) >= 3` | 153 |
| **`ell >= 3` AND `d > 1` — still priced** | **144** |

So the production accumulator prices 144 blocks that the Lean theorem's
contrapositive says cannot price anything, because the two results are about
different weights. Only one of the two is the canonical convention.

**Do not quote the figure 147 for this.** That was the 2026-09-12 measurement,
and it was high by exactly 3. The difference is `(1^6)`, `(1^7)`, `(1^9)`:
one-dimensional blocks that then carried a ~1-ulp float64 residue and so counted
as "nonzero weight". Bean `qou-f2pf` has since been fixed at the identity —
`lp_shadow_price` returns exact `mpf(0)` for every `d == 1` block — which
removed those three. The two findings were coupled; closing one corrected the
other's count.

## What this is NOT

**Scope (a), not (b).** No invariant is cited here that forbids either weight.
This is a measured inconsistency between two live artifacts at one commit; it is
not a refutation of either, and it does not establish which side should move.

It is also **not** a claim that any published binding number is wrong. The
probe's own docstring records that, per the 2026-11-15 gamma-gamma ruling, the
`atom_braid_word_3A` letters are superseded for binding numbers, so the
accumulator's `value` output is not a prediction at present. The inconsistency
is in the code and the Lean, not necessarily in a reader-facing figure.

## What would settle it

1. Decide which `w` is canonical for the binding channel. If the convention-D
   truncation governs it, `lp_shadow_price` is off-convention for 144 of 193
   blocks and the accumulator needs re-deriving (this is `qou-cds1`-shaped — the
   `c_k` ladder has the same un-re-derived-under-D problem).
2. If the un-truncated q-Wedderburn weight is the right object for *this*
   channel, then the Lean theorem's docstring over-reaches in saying "a block
   that prices anything" without naming which pricing functional it means, and
   the fix is at the docstring and the class field's gloss.

Either way the first step is a one-line owner determination, not a compute run.

## Provenance

Found 2026-09-12 while verifying a sibling's convention-C claim against
`binding_energy`'s own import cone; recorded then in PR #7229 §3d and in the
`qou-sv7h` bean body. Re-measured and reconciled 2026-12-04.
