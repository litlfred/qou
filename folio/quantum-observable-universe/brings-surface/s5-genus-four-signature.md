*In the setting of [the least-genus bound](#prop:s5-free-hypermap-least-genus-four), suppose the hypermap has genus exactly $4$. Then there is a list $V$ of elements of $S_5$ such that*

*(i) the product of $V$ is $1$, and $V$ generates $S_5$;*

*(ii) the orders of the elements of $V$ are $2, 4, 5$, each once, in some order;*

*(iii) for every $g \ne 1$ in $S_5$,*

$$
  2 - \sum_{x \in V} \mathrm{fix}_x(g) \;=\; 2\,\psi(g),
$$

*where $\mathrm{fix}_x(g) = \#\{h \in S_5 : h^{-1} g h \in \langle x\rangle\} / \mathrm{ord}(x)$ and $\psi(g) = \mathrm{sgn}(g)\,(\#\mathrm{Fix}(g) - 1)$, with $\mathrm{Fix}(g) \subseteq \{1, \dots, 5\}$;*

*(iv) $\sum_{g \in S_5} \psi(g)^2 = 120$.*

The list $V$ consists of the non-trivial local monodromies around the branch points of the planar quotient, so (i) and (ii) say that the quotient has signature $(0; 2, 4, 5)$. This is the signature of Bring's surface in Kimura's classification of group actions in genus $4$ [@kimura2003], obtained here as a consequence of the genus rather than assumed. The number $\mathrm{fix}_x(g)$ counts the cells over the branch point with monodromy $x$ that $g$ fixes, so the left side of (iii) is a cellular Lefschetz count. The function $\psi$ is the character of $W \otimes \mathrm{sgn}$, with $W$ the $4$-dimensional standard representation, and (iv) says it is irreducible. Read through the Chevalley–Weil formula [@chevalley-weil1934], (iii) is the statement that $S_5$ acts on the $8$-dimensional $H^1$ of such a surface by twice this character; identifying the Lefschetz count with that trace is not part of the statement.
