# Which data can mark the CKM coupling line (bean qou-juqp)

Date 2026-12-19. Thread "Find what fixes the CKM CP sign", Lead 11 of
`/mnt/project-files/derivation-gap-ranking-2026-12-19/ranking.md`. Probe:
`computations/probes/ckm_coupling_line_stabiliser_probe.py` (exact, 4/4).

## Question

`conj:ckm-three-plus-one-lines` needs one of the four C5 eigenlines of
`H^{1,0}(Bring)` to be the coupling line. The block already proves that
nothing invariant under `N_{S5}(C5) = F20` can mark one, because `F20`
acts on the lines through `(Z/5)^x`, simply transitively
(`zmod5_units_simply_transitive`). This audit asks the next question:
which symmetry breaking that the model already uses is enough.

## Principle

A marking rule that is equivariant under a kept symmetry group `H` exists
only if `H ∩ N(C5)` fixes the marked line. This is the residual-symmetry
principle of flavour model building (Lam; for A5 with CP see Di Iura,
Hagedorn, Meloni, arXiv:1503.04140). Literature checked first: the
library holds no Bring-specific treatment; the principle itself is prior
art, the table below is the new computation.

## Result (exact, every C5 and every split)

| kept symmetry `H` | `H ∩ N(C5)` acts on the lines by | can it mark one line? |
|---|---|---|
| `S5` | all units 1, 2, 3, 4 | no (known) |
| `A5` (odd permutations broken) | ±1 | no: leaves a pair `{d, −d}` |
| `S4` (4+1 split of the five points) | all units | no |
| `S3 × S2` (3+2 split: colour triple, unordered weak pair) | ±1 | no: leaves a pair `{d, −d}` |
| `S3 × 1` (colour triple, weak strands labelled up/down) | trivial | yes |

So the 3+2 split behaves exactly like the orientation-type bit the block
already names: it halves the choice to a pair. The element doing the
damage is a double transposition, a colour transposition times the swap
of the two weak strands, which normalises C5 and acts by −1. Labelling
the weak strands (isospin up versus down) removes it, and nothing less
from this list does.

## A candidate rule, not derived

With the weak strands labelled `u`, `d` and C5 given, exactly one element
`g ∈ C5` sends `u` to `d`. Its eigenlines on `H^{1,0}` carry the four
primitive fifth roots of unity, one each. "The line on which `g` acts by
`ζ^k`" is an equivariant rule for each `k ∈ (Z/5)^x`, so the data mark a
line once `k` is fixed. Two facts make the remaining `k` harmless or
meaningful:

- all four `k` give the same texture up to the symmetry of the curve
  (`zmod5_unit_scaling_adj`, already proved);
- `k ↦ −k` sends `d` to `−d`, which is also what swapping the weak strands
  (`g ↦ g⁻¹`) and reversing the orientation (`ζ ↦ ζ̄`) do. Swap and
  reversal together fix the line, matching the invariance of
  `κ = sign(J_CKM)·sign(Y)` under the orientation reversal stated in
  `conj:ckm-hodge-dual-coupling`.

Choosing `k` is a choice, and so is labelling the strands. This is a
scope (a) finding: it locates the minimal extra datum (isospin labelling),
it does not derive the premise.

## Honest record

The prediction in the probe docstring was written after a first scratch
run in `/tmp` the same session, so this is not a strict preregistration.
The numbers are exact and reproducible.

## Owner question

Whether to add this as a remark under `conj:ckm-three-plus-one-lines`,
with a Lean statement for one representative (C5, split) pair (one orbit
of size 60 under S5, so one representative suffices), is put to the owner
on a card. Nothing in the paper changes until then.
