*Let $R$ be a commutative ring and let $\mathbf{C}$ be an $R$-linear :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} with $R$-bilinear tensor product. Let $Y$, $X$ and $B$ be objects, and let $M_{Y,X}$ be the double braiding, in which $Y$ passes once around $X$. Let $f_1, \dots, f_n \colon X \to X$ be any morphisms, and put $h = f_n \circ \dots \circ f_1$.*

1. *The inside slides out. Each turn commutes with each $\mathrm{id}_Y \otimes f_j$. So the processes $f_j$ with a turn after each of them are all processes first, then all turns:*
$$
  M_{Y,X} (\mathrm{id}_Y \otimes f_n) \cdots M_{Y,X} (\mathrm{id}_Y \otimes f_1) = M_{Y,X}^{\,n}\, (\mathrm{id}_Y \otimes h) .
$$
2. *A body whose inside comes to a number. Let $i \colon B \to X$ and $p \colon X \to B$ satisfy $p \circ h \circ i = c \cdot \mathrm{id}_B$ with $c \in R$. Then the left side of item 1, entered by $\mathrm{id}_Y \otimes i$ and left by $\mathrm{id}_Y \otimes p$, is $c\, M_{Y,B}^{\,n}$. Without the turns it is $c \cdot \mathrm{id}_{Y \otimes B}$, with the same $c$. For a finite sum of such insides with weights $w_k \in R$, numbers $c_k$ and the same $n$, both hold with $\sum_k w_k c_k$ in place of $c$.*
3. *A probe that reads a number. Let $g \colon X \to X$ commute with every $f_j$, and let $g \circ i = a \cdot i$ with $a \in R$. Then $n$ readings of $g$, one after each $f_j$, give $a^n\, (h \circ i)$. Nothing is assumed about $h$. This item holds in every $R$-linear category.*

The statement is about a probe around all of $X$. A probe around a part of $X$ can see the inside.
