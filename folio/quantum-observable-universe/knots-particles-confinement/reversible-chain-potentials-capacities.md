*Let $R$ be a commutative ring with a linear order, $\Gamma$ a finite set, and $P =
(P_{xy})$ a $\Gamma \times \Gamma$ matrix over $R$ that is reversible for weights $\mu :
\Gamma \to R$ with every $\mu(x) > 0$: $\mu(x) P_{xy} = \mu(y) P_{yx}$. Write $(Pg)(x) =
\sum_y P_{xy}\, g(y)$. Let $J \subseteq \Gamma$ and $x, m \in \Gamma$. Let $h :
\Gamma \to R$ be a potential of $\{x\}$ against $J$, that is $h(x) = 1$, $h = 0$ on $J$
and $h = Ph$ off $\{x\} \cup J$, and let $f$ be a potential of $\{m\}$ against $J$. Then*
$$
  \mu(x)\,\bigl(1 - (Ph)(x)\bigr)\, f(x) \;=\; \mu(m)\,\bigl(1 - (Pf)(m)\bigr)\, h(m) .
$$
For an irreducible stochastic matrix over $\mathbb R$, $h(y)$ is the probability from $y$
of reaching $x$ before $J$, and $e_J(x) = 1 - (Ph)(x)$ is the probability from $x$ of
reaching $J$ before returning to $x$. The identity then reads $\mu(x)\, e_J(x)\,
\mathbb P^x[m \text{ before } J] = \mu(m)\, e_J(m)\, \mathbb P^m[x \text{ before } J]$,
the symmetry behind the capacity estimates of Bovier, Eckhoff, Gayrard and Klein
\cite{bovier-eckhoff-gayrard-klein2002}; equivalently, it is the symmetry
$\mu(x)G_J(x,m) = \mu(m)G_J(m,x)$ of the Green function killed on $J$ (reciprocity for
electrical networks, in the dictionary of \cite{doyle-snell1984}).
