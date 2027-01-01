# The pieces, for V, W and L

January 1, 2027. Part A is the new chapter of Volume II. Part B says which existing text it can shorten. Item 3 of Part B is not done. The others are done. Part C says which selected choices each piece touches. Links with no volume name point to Volume II.

## A. The text

The text is now the chapter `folio/meqou-standard-model/sm-pieces/`. Section numbers below are its sections.

## B. What this shortens in Volume II

1. **Carriers.** The count "pair $= 1 +$ carrier" is explained in five places: [forces](#prose:sm-fc-forces), [weak carriers](#prose:sm-wk-carriers), [colour](#prose:sm-qcd-colour), [gluon](#def:gluon) and [the octet](#prop:meson-octet-decomposition). Done: [forces](#prose:sm-fc-forces), the first of the guides, explains it, and the guides to colour and the weak force link there. The gluon page keeps its own formula, because it is a definition and comes earlier.
2. **The octet.** Its items 1 and 3 already hold for every number of states $n$, as its own scope note says. Done: it is stated for $n$, in the text and in Lean, with $n = 3$ as the example. Two more pages in the same chapter were already stated for $n$: [the neutral combinations](#prop:singlet-criterion) and [two strands with $n$ colours](#prop:strand-pair-submodules).
3. **The grid.** [The states](#prose:sm-og-states) and [the charges](#prose:sm-og-hypercharge) of one generation follow from sections 4 and 8.
4. **Measured values.** In the three guides to light, colour and the weak force, about 1,970 of 4,840 words are comparisons with experiment or predictions. They break up the explanation. Done: they are now the chapter [Standard Model Comparisons](#meqou-empirics:chap:standard-model-comparisons) of Volume III.
5. **Five places that no longer agree with the axioms.**
   - [Hypercharge](#prose:sm-og-hypercharge) says that the assignment of charges "is an assumption". Since S1, [it is a result](#prop:sm-charge).
   - [Light, in this paper](#prose:sm-qed-this-paper) says that an antiparticle is the mirror word with dual weights. [The definition](#def:antiparticle) says that it is the dual word, and that the mirror word is only its picture at $q^{-1}$.
   - [Weak force, in this paper](#prose:sm-wk-this-paper) says that handedness is a property of how strands cross. [The result](#prop:sm-handedness) takes it from the even half of the exterior states.
   - The same page and [forces, in this paper](#prose:sm-fc-this-paper) derive the two states of $V$ from "observability and chirality". They now follow [from its degree](#meqou-foundations:prop:fundamental-strand-degree), and S0 assumes the degree.
   - [The octet](#prop:meson-octet-decomposition) calls the number three an open problem. For colour it is settled by S0. It is open only for flavour.

## C. Which selected choices each piece touches

The list is kept by the thread "Derive the selected choices". **No piece removes a choice.** What the pieces give is the reason why some choices cannot come from the strands.

| Choice | Piece | What the piece says |
|---|---|---|
| Undressed muon mass; lepton equipartition; the pair (3, 4); neutrino mixing; neutrino mass ratio | 8 | The three generations are equal copies. A value made only from $V$, $W$, $L$ and the charges cannot tell them apart. Each of these choices needs a rule that reads the generation, and no piece has one. |
| Undressed muon mass | 10 | It uses the volume of the figure-eight knot, which no strand supplies. |
| Light-quark electromagnetic parameter | 7 | For the line, the action depends on the charge only, so it is the same for $s$ and $d$. This supports the premise that gives the value 1. It does not prove it, because the photon is not the line itself. |
| Right-handed scale, exponent 14 | 2, 8 | The right-handed neutrino is the vacuum for all three strands, and every piece gives 1 on it. So no piece can give its scale. |
| Strong coupling | 7 | Three colours and eight gluons come from S0. The anchor and the three light flavours do not. |
| Bond share as a projector trace | 7 | The projector onto the vacuum part exists and is the only one. That a bond energy is its trace stays a choice. |

I found no link from any piece to the other choices: the nuclear length, the smoothing, the pairing, the shell, the placement, the deformation, the Coulomb cell, the charm and bottom window, the framing in the quark mixing and the ones picked as nearest to the measurement.

**One assumption that was not on the list.** Volume II uses one $q$ for the weak and the colour strand. When this note was written, S0 did not say so. Since the owner taps of 20:56 and 21:28 UTC it does: $V$ and $W$ are [coherent](#meqou-foundations:def:coherent-strands) (`docs/audits/2027-01-01-one-q-for-v-and-w.md`).

## D. What was checked

- The turns in section 2 are new in this generality: [one page](#prop:uqsl3-colour-ribbon-twist) has the case of $W$. The argument is four lines. Put $\zeta = T_Y\,(r/q)^{k-1}$. On $\Lambda^i Y$ every crossing is $-r q^{-1}$, so the turn is $T_Y^i\,(r/q)^{i(i-1)} = \zeta^i\,(q/r)^{i(k-i)}$. Since $\Lambda^k Y$ is the vacuum, $\zeta^k = 1$. Since $\Lambda^{k-1} Y \cong Y^*$ has the turn of $Y$, $\zeta^{k-2} = 1$. So $\zeta^2 = 1$, and $\zeta = 1$ if $k$ is odd. This uses that the only endomorphisms of $Y$ are scalars, which act faithfully. There is no Lean for it.
- For $k = 2$ and $k = 3$ the turns were also checked with the standard crossing, in exact fractions at one value of $q$. With $q = t^3$ the value $a$ is $t^8$, as on that page.
- For the line: $L \otimes L^*$ is the vacuum, so $\theta^2 \lambda^{-1} = 1$.
- The other statements are instances of the linked pages and were not proved again.
