We establish some terminology for and equivalent definitions of a smooth connected finite dimensional formal group over a commutative ground ring $k$.

**Definition 4.1.4.**

**4.1.4.1** Let $X$ be a formal scheme over $k$, so that $X = \mathrm{Spf}(A)$ for some profinite $k$-algebra $A$; then we refer to $A$ as the *ring of formal functions* of $X$ and denote it by $k[[X]] := A$.

**4.1.4.2** We say that a formal scheme $X$ is a *finite dimensional formal variety of dimension $n$* over $k$ if we may identify $k[[X]] = k[[x_1,\dots,x_n]]$ as a ring of formal power series in $n$ indeterminates $\{x_i\}_{i=1}^n$. That is to say $X$ is $k$-isomorphic to the completion of affine $n$-space $\mathbb{A}^n$ over $k$ at the point $(x_1,\dots,x_n)$.

**4.1.4.3** Let $\mathcal{C}$ be a category with finite products $\times$ and a terminal object $T$. We say that a quadruple $(G, m, \mathrm{inv}, e)$ is a *group object* if $G$ is an object of $\mathcal{C}$ and if the morphisms multiplication $\mu\colon A\times A\to A$, unit $e\colon T\to A$, inverse or antipode $\mathrm{inv}\colon G\to G$ satisfy the associativity, unit and inverse diagrams:

```tex
\[
\begin{aligned}
&\mu\circ(\mu\times\mathrm{id}_G) = \mu\circ(\mathrm{id}_G\times\mu)\colon G\times G\times G\to G, \\
&\mu\circ(e\times\mathrm{id}_G) = \mathrm{pr}_2\colon T\times G\to G,\qquad \mu\circ(\mathrm{id}_G\times e) = \mathrm{pr}_1\colon G\times T\to G,\\
&m\circ(\mathrm{id}_G\times\mathrm{inv})\circ\Delta_G = e\circ{!} = m\circ(\mathrm{inv}\times\mathrm{id}_G)\circ\Delta_G\colon G\to G.
\end{aligned}
\]
```

Here $\mathrm{id}_G\colon G\to G$ is the identity map (and $\Delta_G$ the diagonal, ${!}\colon G\to T$). There is an obvious notion of a morphism of group objects.

**4.1.4.4** A (finite-dimensional smooth connected) formal group $G$ over $k$ is a group object in the category of formal varieties over $k$.

The equivalence of these ([Definition 4.1.2](#def:formal-group) and 4.1.4.4) may be found in, for example, \cite{lazard1975}.

> **Erratum E4.4.** In 4.1.4.3 the multiplication and unit are printed as $\mu\colon A\times A\to A$ and $e\colon T\to A$; the object is $G$ (as in the quadruple and in the diagrams), and the quadruple names the multiplication $m$ while the list names it $\mu$. In 4.1.4.2 "the completion of $\mathbb{A}^n$ at the point $(x_1,\dots,x_n)$" means at the origin, the point where all $x_i$ vanish. The thesis's commutative diagrams are given here as equations (the editor's transcription). The cross-reference "(Def. 4)" is to this definition, 4.1.4.4. The section assumes $k$ is a field and this paragraph says "commutative ground ring"; both are as printed.
