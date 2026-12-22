The [three-plus-one lines premise](ckm-three-plus-one-lines.md) needs one of the four $C_5$ eigenlines of $H^{1,0}(B)$ to be the coupling line. An element $g$ of the normaliser $N_{S_5}(C_5)$ conjugates the face rotation $c$ to a power, $g c g^{-1} = c^k$ with $k \in (\mathbb{Z}/5)^\times$, and it moves the line of charge $d$ to the line of charge $kd$. So a rule that keeps a symmetry group $H$ can single out one line only if every element of $H \cap N_{S_5}(C_5)$ acts with $k = 1$. This is the residual-symmetry principle of flavour model building \cite{diiura-hagedorn-meloni2015}. Checking it for the symmetries the model already uses gives the following table.

| symmetry kept | $k$ realised on the lines | one line marked? |
|---|---|---|
| $S_5$ | $1, 2, 3, 4$ | no |
| $A_5$ | $\pm 1$ | no, a pair $\{d, -d\}$ remains |
| $S_4$ (a $4+1$ split of the five strands) | $1, 2, 3, 4$ | no |
| $S_3 \times S_2$ (three colour strands, an unordered weak pair) | $\pm 1$ | no, a pair $\{d, -d\}$ remains |
| $S_3 \times 1$ (three colour strands, weak strands labelled) | $1$ | yes |

The key step is that a permutation of the five strands which conjugates $c$ to $c^k$ is affine: numbering the strands so that $c(x) = x + 1$, it is $x \mapsto g(0) + kx$. The two weak-strand rows then reduce to a finite check. An affine map that preserves the colour triple has slope $\pm 1$, and slope $-1$ is realised by a double transposition, a colour transposition times the swap of the weak strands. An affine map that fixes both weak strands has slope $1$.

So splitting the strands into colour and weak, by itself, does no better than an orientation bit: it leaves the pair $\{d, -d\}$. Labelling the two weak strands, isospin up versus down, is the smallest datum on the list that marks a line. The map $d \mapsto -d$ is also what swapping the weak strands and reversing the orientation each do, so the two together leave the line fixed. This agrees with the invariance of $\kappa = \operatorname{sign}(J)\operatorname{sign}(Y)$ under orientation reversal in [the Hodge-dual coupling premise](ckm-hodge-dual-coupling.md). The table locates the missing datum. It does not derive which line is marked: labelling the strands and naming the line it picks are still choices.
