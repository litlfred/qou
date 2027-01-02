# The size of the quartet cell term, from rules the model already has (bean qou-h1e0)

Date 2027-01-02. After Carl's "keep deriving.  formalize and close gaps" (2027-01-02 01:19:56Z). Lean:
`QOU/Nuclear/QuartetCellTwoEnded.lean` and `QuartetClosedReadout.lean`, no `sorry`, commutative ring, no measured value.

## Question
`def:quartet-cell-term` gives each complete spin–isospin quartet the energy w₄ with 2w₄ = (4 + 2w)b: half the pair
energy of its six bonds. Is its size a choice of its own?

## Already in the corpus
- `QuartetCellShareInvariant.share_half`: the trace of the six bonds on the four-strand vacuum module is half that of
  six full bonds, at every q. `BondShareClosedStrands`: the same for one bond.
- `TwoEndedProjectorShare`: an open bond, with occupancy tr P₀ at each of two ends, has the share 2/[2]².
- `QuartetLoopHalf`: another reading, in which an end in a quartet sees e and not P₀, gives 2/[2].
No page or note put the first two together.

## Literature
The trace on the vacuum module and the Markov trace are standard for the Temperley–Lieb algebra (Temperley and Lieb
1971; Jones 1983; Kauffman 1987; all cited on `prop:bond-share-closed-strands`). Only these two traces are used. No
paper was searched for the two-ended count, which is a rule of this model.

## Result
Take three rules: (1) the occupancy at one end is the trace of the projector onto the bond channel; (2) a bond counts
both ends; (3) the bonds of a complete quartet are read on the four-strand vacuum module, all others are open.
- Each of the six bonds has occupancy ½ at an end (`closed_occupancy`), so its share is 1 at every q
  (`closed_share_one`). This is the full share of the lone quartet, obtained without the port cap.
- Closing adds Δ = 1 − 2/[2]² per bond (`cell_increment`). 2Δ ≥ 1, with equality only at q = 1
  (`half_le_increment`, `increment_eq_half_iff`).
- At the classical bulk share ½ this is exactly the equation of the cell term, 2w₄ = (4 + 2w)b (`cell_term`).

So, with the bulk share ½, the size of the cell term is not a separate choice. The bulk share is part of this: rules (1)
and (2) give an open bond the share 2/[2]², which is ½ only at q² = 1. At another q they give the cell 1 − 2/[2]² per bond. What is left is rule (3), a yes or no:
which bonds are read closed.

## The readout is unique, and the closing rule is independent
Lean: `QOU/Nuclear/QuartetClosedReadout.lean`, no `sorry`, commutative ring.
- Rule (3) reads the bonds with the trace. That is not a further choice: a linear functional on the maps of the
  four-strand vacuum module that does not change under braiding and is 1 on the identity is half of the trace, for
  every unit q (`two_mul_readout`).
- Without rule (3) itself, the premises are: a cell that is not read closed has the bulk share, and only a cell of
  weight zero may be read closed. Then a complete quartet has the bulk share or the share 1 (`share_dichotomy`), and both
  cases have a model, for every bulk share (`open_model`, `closed_model`). So rule (3) is independent of them.
- The link between the vacuum module of one two-state fibre and the four spin–isospin states is part of the premises.

## What it does not do
- It does not derive rule (3), nor that a nucleus has n_q = min(⌊Z/2⌋, ⌊N/2⌋) quartets.
- Rule (3) cannot be applied to every bond: if the bulk were closed too the gain would be 0
  (`no_cell_if_closed_everywhere`) and every bulk bond would have share 1. The reading that gets the bulk share ½ from
  closed tetrahedra (`prop:bond-share-closed-strands`, one end) and the two-ended reading are therefore alternatives.
  They must not be combined on the bulk.
- The closed-loop reading (`conj:quartet-bonds-close-loop`) gives 2/[2] where this gives 1. The two agree only at q = 1.
- It does not change a value. Production uses the cell share ½ and the bulk share ½, which is the case `cell_term`.
