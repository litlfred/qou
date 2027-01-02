# Draft text: a confined body seen from outside

2027-01-02. Work item qou-vwl3. **Answered 2027-01-02:** the owner said "Yes, nucleon as remark (Recommended)". The blocks are now [the proposition](../../folio/meqou-foundations/quantum-observable-universes/confined-body-from-outside.md), [its proof](../../folio/meqou-foundations/quantum-observable-universes/confined-body-from-outside-proof.md) and [the remark](../../folio/meqou-foundations/quantum-observable-universes/confined-body-nucleon.md). There the processes are called $f_j$, since $T$ is the time. The text below is the draft as it was.

It puts the result of [the note on a confined body](2027-01-02-a-confined-body-from-outside.md) into a proposition for the book. The Lean is on main: [`ConfinedFromOutside.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/ConfinedFromOutside.lean).

## Where

Foundations volume, chapter *Quantum observable universes*, section *Observation curvature and the observer coend colimit*, directly after the remark [*Observations are read out through closed diagrams*](../../folio/meqou-foundations/quantum-observable-universes/observation-closure-reading.md).

*Why there and not in the chapter on measurement:* the statement needs only the braiding. That section defines what an observation is, and its closure remark says why one reads from outside. The chapter on measurement deals with sorting steps and their cost.

- New blocks: `prop:confined-body-from-outside` with its proof. Kind: proposition, proved. No new definition.
- Lean: `body_from_outside` for the proposition, with the other names in the proof.
- **Before:** nothing. **After:** the two texts below, and one sentence in the section intro: "A probe that goes around a whole body does not see [what happens inside it](#prop:confined-body-from-outside)."
- Open pull request [#22861](https://github.com/litlfred/qou/pull/22861) edits the closure remark. The new blocks do not touch that file.

## The proposition

**Title:** A probe around a whole body does not see its inside

> Let $R$ be a commutative ring and $\mathbf{C}$ an $R$-linear braided monoidal category with $R$-bilinear tensor product. Let $Y$, $X$, $B$ be objects, and let $M_{Y,X}$ be the double braiding, in which $Y$ passes once around $X$. Let $T_1, \dots, T_n \colon X \to X$ be any morphisms, and put $S = T_n \circ \dots \circ T_1$.
>
> 1. *The inside slides out.* Each turn commutes with each $\mathrm{id}_Y \otimes T_j$. So the processes $T_j$ with a turn after each of them are all processes first, then all turns:
> $$
>   M_{Y,X} (\mathrm{id}_Y \otimes T_n) \cdots M_{Y,X} (\mathrm{id}_Y \otimes T_1) = M_{Y,X}^{\,n}\, (\mathrm{id}_Y \otimes S) .
> $$
> 2. *A body whose inside comes to a number.* Let $i \colon B \to X$ and $p \colon X \to B$ satisfy $p \circ S \circ i = c \cdot \mathrm{id}_B$ with $c \in R$. Then the left side of item 1, entered by $\mathrm{id}_Y \otimes i$ and left by $\mathrm{id}_Y \otimes p$, is $c\, M_{Y,B}^{\,n}$. Without the turns it is $c \cdot \mathrm{id}_{Y \otimes B}$, with the same $c$. For a finite sum of such insides with weights $w_k \in R$, numbers $c_k$ and the same $n$, both hold with $\sum_k w_k c_k$ in place of $c$.
> 3. *A probe that reads a number.* Let $g \colon X \to X$ commute with every $T_j$, and let $g \circ i = a \cdot i$ with $a \in R$. Then $n$ readings of $g$, one after each $T_j$, give $a^n\, (S \circ i)$. Nothing is assumed about $S$. This item holds in every $R$-linear category.
>
> **Where it applies.** Read $X$ as the strands of a nucleon after the vacuum has chosen a direction in $V$, and $g$ as the symmetry that multiplies a state of electric charge $Q$ by $s^Q$. This symmetry exists only after the choice. So item 3 is used in the category of states after the choice, and not in $\mathbf{C}$. Suppose that the processes inside the nucleon conserve electric charge, that is, they commute with $g$. Then by item 3 the charge of the nucleon is read without knowing its inside. *That a charged particle going around the nucleon reads only this charge is a further assumption:* at long distance only the part of the turn that belongs to this symmetry is left, with one strength for all bodies, and the nucleon is neutral in colour.
>
> The statement is about a probe around all of $X$. A probe around a part of $X$ can see the inside.

## The proof

> The probe is a loop around the whole bundle of strands. Whatever the strands do inside the loop can be slid along them past it.
>
> *Item 1.* The braiding is natural: a process on $X$ can be done before or after $Y$ crosses $X$. A turn is two crossings, so it commutes with $\mathrm{id}_Y \otimes T_j$. Move the turns past the processes one at a time. What is left is all processes, then $n$ turns.
>
> *Item 2.* By item 1 the diagram is $\mathrm{id}_Y \otimes i$, then $\mathrm{id}_Y \otimes S$, then $n$ turns around $X$, then $\mathrm{id}_Y \otimes p$. The turn is natural for $p$ too, so the way out can be taken first, and the turns then go around $B$. This leaves $\mathrm{id}_Y \otimes (p \circ S \circ i) = c \cdot \mathrm{id}_{Y \otimes B}$, then $n$ turns around $B$. Without the turns only the first factor is left. Both expressions are linear in $c$, so a weighted sum gives $\sum_k w_k c_k$ in both.
>
> *Item 3.* Since $g$ commutes with $T_1$, the morphism $T_1 \circ i$ again satisfies $g \circ (T_1 \circ i) = a \cdot (T_1 \circ i)$. So the first reading gives a factor $a$, and the same argument applies to the next one. After $n$ readings the factor is $a^n$. $\square$

## Statement against Lean

| Text | Lean | Difference |
|---|---|---|
| item 1 | `turn_passes_inside`, `history_eq` | none |
| item 2, one inside | `body_from_outside` | Lean also allows anything before and after |
| item 2, sum | `sum_over_insides` | the same |
| item 3 | `electric_from_outside` | Lean also allows any way out, and uses a category of its own |
| "a probe around a part can see the inside" | `part_twice` | an example, two places |

## What the text leaves out on purpose

- It does not say that a nucleon's inside comes to a number. The book does not prove that, and item 3 does not need it.
- It does not say that this is why the sum for 1/α is finite. It is not.
- It names no photon. The symmetry $g$ is not the photon.

## Questions for the card

1. May the proposition and its proof go into the book at this place? *(Recommended: yes.)*
2. Shall the paragraph "Where it applies" stand in the proposition, or in a remark after it? *(Recommended: a remark, because it is a reading and not part of the theorem.)*
