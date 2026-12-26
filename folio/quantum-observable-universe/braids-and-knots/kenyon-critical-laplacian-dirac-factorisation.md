Let $R$ be a commutative ring with an involution $a \mapsto a^{*}$ (a commutative $*$-ring). A *rotation system* with vertex set $V$, finite edge set $E$ and face set $F$ consists of maps $\mathrm{vert} \colon E \times \{+, -\} \to V$ and $\mathrm{lf} \colon E \times \{+, -\} \to F$ on the *darts* $(e, \pm)$ and a permutation $\sigma$ of the darts with
$$
  \mathrm{vert}(\sigma x) = \mathrm{vert}(x), \qquad \mathrm{lf}(\sigma x) = \mathrm{lf}(\bar x),
$$
where $\overline{(e, \pm)} = (e, \mp)$ is the reversed dart. Its graph $G$ has, for each edge $e$, the tail $\mathrm{vert}(e, +)$, the head $\mathrm{vert}(e, -)$, the left face $\mathrm{lf}(e, +)$ and the right face $\mathrm{lf}(e, -)$; loops and multiple edges are allowed. Its dual $G^{*}$ has vertex set $F$, and each edge $e$ runs from its left face to its right face.

Write $\varepsilon_v(e) = [\text{tail of } e = v] - [\text{head of } e = v]$ and $\varepsilon_f(e) = [\text{left face of } e = f] - [\text{right face of } e = f]$. For conductances $c \colon E \to R$ the Laplacian of $G$ is
$$
  \Delta^{c}_{G}(v, v') =
  \begin{cases}
    \sum c(e) \text{ over the edges at } v \text{ that are not loops}, & v = v', \\
    -\sum c(e) \text{ over the edges joining } v \text{ and } v', & v \ne v',
  \end{cases}
$$
and $\Delta^{c}_{G^{*}}$ is the same for $G^{*}$. For $u, t \colon E \to R$, the operator $\bar D$ has rows indexed by $E$ and columns by $V \sqcup F$, with $\bar D(e, v) = \varepsilon_v(e)\, u(e)$ and $\bar D(e, f) = \varepsilon_f(e)\, t(e)$, and
$$
  (\bar D^{*} \bar D)(b, b') = \sum_{e \in E} \bar D(e, b)^{*}\, \bar D(e, b') \qquad (b, b' \in V \sqcup F).
$$

Let $\iota \in R$ and, for each edge $e$, let $\alpha_e, s_e, s'_e \in R$ satisfy
$$
  \alpha_e^{*}\alpha_e = 1, \qquad \iota^{*}\iota = 1, \qquad s_e^{*} = s_e, \qquad s_e'^{*} = s'_e, \qquad s_e s'_e = 1 ,
$$
and put $u(e) = \alpha_e s_e$ and $t(e) = \iota\, \alpha_e s'_e$. Then for the graph of every rotation system:
$$
  \bar D^{*}\bar D(v, v') = \Delta^{s^2}_{G}(v, v'), \qquad
  \bar D^{*}\bar D(f, f') = \Delta^{s'^2}_{G^{*}}(f, f'), \qquad
  \bar D^{*}\bar D(v, f) = \bar D^{*}\bar D(f, v) = 0
$$
for all vertices $v, v'$ and faces $f, f'$. Since $s_e s'_e = 1$, the conductances $s_e^2$ and $s_e'^2$ are mutually inverse.

This is Lemma 6.1 of Kenyon \cite{kenyon2002}, together with the vanishing of the vertex–face block from its proof, generalised from isoradial planar graphs to the graph of any rotation system (in particular, any graph embedded in a closed oriented surface) and from $\mathbb{C}$ to any commutative $*$-ring. Kenyon's critical weights are $s_e^2 = \tan\theta_e$, with $\theta_e$ the rhombus half-angle of $e$, and $\iota = i$; here no square root, angle or complex number is needed.

For example, the triangular lattice on the $n \times n$ torus, with vertices $(\mathbb{Z}/n)^2$, edges from $w$ to $w + (1, 0)$, $w + (0, 1)$ and $w + (1, 1)$, and the up and down triangles as faces, satisfies the same conclusion for every $n \ge 1$: $\bar D^{*}\bar D$ is the triangular Laplacian on vertices, the Laplacian of the dual honeycomb on faces, and $0$ between them. This lattice is the $(111)$ layer of the face-centred cubic lattice: $(a, b) \mapsto a(1, -1, 0) + b(0, 1, -1)$ maps $\mathbb{Z}^2$ onto the points of $\mathbb{Z}^3$ with $x + y + z = 0$ (which have even coordinate sum), and sends the three edge directions to vectors of squared length $2$.
