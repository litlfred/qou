Let $V \in \mathbf{C}$ be the standard representation (dimension
$n = \dim V_{\mathrm{std}}$).  The top exterior power $\Lambda^{n} V$
is the 1-dimensional trivial module, $\Lambda^{n} V \cong \mathbf{1}$,
with isomorphism $\epsilon \colon \Lambda^{n} V \to \mathbf{1}$ given
by the $q$-deformed determinant (the :refterm[quantum volume]{#quantum-volume} form)
\cite{kassel1995}.  By $G$-invariance of the determinant,

$$
  \epsilon \circ \Lambda^{n}(g_{V})
  \;=\;
  g_{\mathbf{1}} \circ \epsilon
  \;=\; \epsilon
  \quad \text{for all } g \in \mathrm{Aut}^{\otimes}(\tau),
$$

which is axiom~(4).

The Lean theorem `exists_axiom_4_volume` proves the classical case over any
commutative ring: on $V = R^2$ the volume form
$\epsilon(v, w) = v_0 w_1 - v_1 w_0$ is alternating, takes the value $1$ on
the standard basis, and satisfies
$\epsilon(gv, gw) = \det(g)\,\epsilon(v, w)$, so every $g \in \mathrm{SL}_2(R)$
preserves it. The $q$-deformed determinant and its invariance under the
coaction of $\mathcal{O}_q(\mathrm{SL}(2))$ are cited from \cite{kassel1995}. $\square$
