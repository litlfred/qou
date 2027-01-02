Let $X$ and $Y$ be strands, and let $c, c' \in R$ be the scalars of their [exterior powers](#def:strand-degree). An $n$-fold product of $X$ and $Y$ is a word $w$ of length $n$ in the two letters. A family of morphisms $f_w \colon w \to Z$, indexed by all words $w$ of length $n$, is *antisymmetric* when, for every adjacent pair in every word,

- crossing $X$ with $X$ multiplies $f_w$ by $c$, and crossing $Y$ with $Y$ multiplies it by $c'$;
- $f_{\dots Y X \dots} = f_{\dots X Y \dots} \circ \beta_{Y,X}$: a strand $Y$ to the left of a strand $X$ is carried past it by the braiding, always in this fixed direction.

The :defterm[exterior states of the sum]{#exterior-states-of-a-sum} $X \oplus Y$ at level $n$ are the universal such family, with target $\Lambda^n(X \oplus Y)$, extending the single-strand :refterm[exterior states]{#exterior-states}.

Two distinct scalars are needed because strands of different :refterm[degree]{#strand-degree} carry, in general, different self-crossing eigenvalues. The direct sum $X \oplus Y$ itself need not exist in $\mathbf{C}$; the words of length $n$ stand in for the summands of $(X \oplus Y)^{\otimes n}$.
