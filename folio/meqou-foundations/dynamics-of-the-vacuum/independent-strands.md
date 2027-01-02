Let $\mathbf{C}$ be a :refterm[monoidal category]{#meqou-annexes:monoidal-category} linear over a commutative ring $R$, with $R$-bilinear tensor product and unit $\varnothing$, the empty strand. A *family of strands* is a class $S$ of objects that contains a [dual](#def:rigid-monoidal-category) of each of its members. For a strand $V$ in a braided category, the associated family is $\{V, V^*\}$. Write $\langle S \rangle$ for the full subcategory of all objects obtained from $\varnothing$ and the members of $S$ by tensor products, finite direct sums, and direct summands. For $S = \{V, V^*\}$, this is the [sector](#def:strand-sector) $\langle V \rangle$.

Two families $S$ and $T$ are :defterm[independent]{#independent-strands} when, for every tensor product $X$ of members of $S$ and every tensor product $Y$ of members of $T$, composition
$$
  \mathrm{Hom}(X, \varnothing) \otimes_R \mathrm{Hom}(\varnothing, Y) \;\longrightarrow\; \mathrm{Hom}(X, Y), \qquad f \otimes g \longmapsto g \circ f
$$
is bijective. Equivalently, every morphism from an $S$-composite to a $T$-composite factors through the vacuum $\varnothing$, uniquely up to $R$-linear combination.

The case $X = Y = \varnothing$ states that multiplication $\mathrm{End}(\varnothing) \otimes_R \mathrm{End}(\varnothing) \to \mathrm{End}(\varnothing)$ is bijective, which holds automatically when $R = \mathrm{End}(\varnothing)$ is the [vacuum ring](#cor:vacuum-ring).

Several families $S_1, \dots, S_n$ are independent when, for each $i < n$, the union $S_1 \cup \dots \cup S_i$ is independent of $S_{i+1}$. Strands are *independent* when their families are. Unlike [independent sectors](#def:strand-sector), this condition is a Hom-factorisation hypothesis and imposes nothing on the strands themselves: in particular, a [line](#def:strand-degree), representing an abelian charge, is permitted.

Here the Hom-factorisation criterion is formulated over an arbitrary commutative ring $R$ without semisimplicity; its classical semisimple precursor goes back to Müger \cite{mueger2003-modular} and Drinfeld, Gelaki, Nikshych, and Ostrik \cite{dgno2010}.
