Let $\mathbf{C}$ be a monoidal category linear over a commutative ring $R$, with $R$-bilinear tensor product and unit $\varnothing$, the empty strand. A *family of strands* is a class $S$ of objects that contains a dual of each of its members. For a strand $V$ in a braided category the family is $\{V, V^*\}$. Write $\langle S \rangle$ for all objects obtained from $\varnothing$ and the members of $S$ by tensor products, finite sums and direct summands. For $S = \{V, V^*\}$ this is the [sector](#def:strand-sector) $\langle V \rangle$.

Two families $S$ and $T$ are :defterm[independent]{#independent-strands} when for every tensor product $X$ of members of $S$ and every tensor product $Y$ of members of $T$, composition
$$
  \mathrm{Hom}(X, \varnothing) \otimes_R \mathrm{Hom}(\varnothing, Y) \;\longrightarrow\; \mathrm{Hom}(X, Y), \qquad f \otimes g \longmapsto g \circ f
$$
is bijective. In words: the only way to turn something made of $S$ into something made of $T$ is to go to nothing and start again, and there is one way to write it like that, up to sums.

The case $X = Y = \varnothing$ says that multiplication $\mathrm{End}(\varnothing) \otimes_R \mathrm{End}(\varnothing) \to \mathrm{End}(\varnothing)$ is bijective. This holds when $R = \mathrm{End}(\varnothing)$, which is the intended case.

Several families $S_1, \dots, S_n$ are independent when, for each $i < n$, the families $S_1, \dots, S_i$ taken together are independent of $S_{i+1}$. Strands are *independent* when their families are. The definition asks nothing of the strands themselves: a line, which stands for a charge, is allowed.

For semisimple categories over a field, the question when two parts of a braided category that share only the unit split off from each other goes back to Müger \cite{mueger2003-modular} and to Drinfeld, Gelaki, Nikshych and Ostrik \cite{dgno2010}.
