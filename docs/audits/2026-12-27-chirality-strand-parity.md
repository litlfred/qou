# Why the left line has a doublet and the right line a singlet

**Condition.** Every result here assumes that weak isospin acts on every strand. litlfred, 27 December, sees no reason for that in general. `2026-12-27-isospin-under-insertion.md` drops the assumption: the parity rule then counts only the strands that are acted on.

Bean `qou-wkcd`. It continues `docs/audits/2026-11-15-weak-chirality-doublet-singlet.md`. The left line is the owner's: the eigenline of the positive crossing with |eigenvalue| > 1.

**Answer.** There are two candidates for the `su(2)`.

1. **It acts on every strand.** Then a doublet has an odd number of strands and a singlet an even number, on either line. A left doublet and a right singlet never have the same number of strands. The step between them adds an odd number.
2. **It acts on the multiplicity of a line.** Then a doublet on the left line only is possible for exactly one number of strands, four. This `su(2)` is not weak isospin.

So the open question for four or more strands has the answer: yes for four, no for every other number.

Lean: `folio/quantum-observable-universe/lean/QOU/Confinement/ChiralityStrandParity.lean`, with integers and general rings. No measured value, no paper text changed.

## 1. What was already on main

- `FlavourDoubletFourStrands.lean` builds the doublet on the left line for four strands, in the shape `(3,1)`.
- A correction of 2026-11-15 in the bean: that doublet is not neutron and proton. Braid words commute with the `su(2)` on the strands, so they never change `T³`.
- `RightHandedSingletChannel.lean`: the right line of two strands is a singlet. By the owner's ruling of 2026-11-21 it is read as the right-handed field, made of matter and Higgs.
- A probe found that five strands and more have an `su(2)` on the right line as well. It checked up to 16 strands and used exact counts, without a Lean proof.

## 2. The `su(2)` on every strand

Each strand has `2T³ = ±1`. So `2T³` of a state and the number of strands are both even or both odd (`weight_parity`). A doublet contains `2T³ = 1`, so its number of strands is odd (`doublet_strands_odd`). A singlet has `0`, so its number is even (`singlet_strands_even`). This does not depend on `q` or on the line.

**Consequence.** One fixed number of strands can never carry both. A vertex from the left doublet to the right singlet must add an odd number of strands (`doublet_singlet_differ`). The smallest case is one more strand that is a doublet itself. This is the shape of the ruling of 2026-11-21: matter has one strand, and the right-handed field has two, matter and Higgs. The ruling is not derived by this, but the odd number of extra strands is.

**What stays open.** The parity does not say which line is the singlet. For two strands that is known: the right line is the singlet and the left line is the triplet. So the doublet is not on the left line of the same crossing. It is a single strand, and there the line of a crossing is not defined.

## 3. The `su(2)` on the multiplicities

On two-row shapes the multiplicities are counted by walks. The left line starts with the steps up, up and the right line with up, down. This rests on Young's seminormal basis, which is cited and not proved here. Shapes with three rows or more are left out, since convention D gives them weight zero.

- A left multiplicity of two or more, with every right multiplicity at most one, happens only for `n = 4` (`one_sided_iff`, for every `n ≥ 2`).
- For `n = 4` the numbers are `1, 2, 1` on the left and `0, 1, 1` on the right (`four_strands`).
- The reason on the right needs no counting. In any ring with the Temperley–Lieb relations on four strands, the operators of the right line are `(a + b e₃) e₁`, and they commute (`corner_form`, `right_corner_comm`). So no `su(2)` acts there. In general the right line of `n` strands sees only `n - 2` strands.

## 4. The two other open points

**D-W2, the long-braid limit.** Repeat the full twist. It acts on a shape by `q` to twice its content sum, which is cited. The one-row shape has the largest value (`content_lt`), so for `q > 1` only that shape survives. There the left multiplicity is one and the right one is zero (`left_top`). So the limit does pick the left line, but it also removes the doublet. For `n ≥ 2` strands the surviving state has isospin `n/2`, which is not a doublet either. **The limit cannot be the mechanism.** This is for powers of the full twist.

**D-W3, a second singlet space.** For the multiplicity `su(2)` no new space is needed: on four strands the right line is already made of singlets. For the `su(2)` on the strands a second space is needed, by section 2, and it must have an even number of strands.

## 5. Limits

- That weak isospin is the `su(2)` on every strand is the reading of the corpus. It is not derived.
- The two-strand reading of the right-handed field stays a ruling.
- No paper text needs a correction. If litlfred wants it, section 2 can become a short proposition.

## 6. Literature

The parity rule is the classical fact that the centre `-1` of `SU(2)` acts on `n` doublets by `(-1)^n`. The right-line statement is the known isomorphism of `e₁ TL_n e₁` with `TL_(n-2)`, up to scaling. Both are stated from memory. I did no new search. The 2026-11-15 note compares the models in the literature, and none of them derives which side is coupled.
