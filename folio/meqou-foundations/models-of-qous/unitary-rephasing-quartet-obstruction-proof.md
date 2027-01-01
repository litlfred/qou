The quartets $Q_{ik;jl}$ contain each row and each column once with $V$ and once with $\bar V$, so they are invariant under rephasing. Any phase obstruction that survives rephasing therefore appears as a non-self-adjoint quartet. For $n \le 2$ row orthogonality forces every quartet to be self-adjoint, whereas for $n \ge 3$ the $3 \times 3$ Fourier matrix exhibits a non-self-adjoint quartet.

**Item 1.** In $Q_{ik;jl}(W)$ the factors $a_i, \bar a_i$, $a_k, \bar a_k$, $b_j, \bar b_j$, $b_l, \bar b_l$ each occur once, and their product is $1$. If the entries of $W$ are self-adjoint, every product of entries and conjugates is self-adjoint.

Let $n \le 2$ and let $V$ be unitary. If $i = k$, then $Q_{ik;jl}(V) = V_{ij}\overline{V_{ij}}\,V_{il}\overline{V_{il}}$ is self-adjoint, and similarly if $j = l$. Otherwise $j$ and $l$ exhaust all columns, and orthogonality of rows $i$ and $k$ reads $V_{ij}\overline{V_{kj}} = -V_{il}\overline{V_{kl}}$. Therefore

$$
  Q_{ik;jl}(V) \;=\; \bigl(V_{ij}\overline{V_{kj}}\bigr)\bigl(V_{kl}\overline{V_{il}}\bigr) \;=\; -\,V_{il}\overline{V_{il}}\;V_{kl}\overline{V_{kl}},
$$

which is self-adjoint.

**Item 2.** Let $F_{ij} = r\,w^{ij}$ for $0 \le i, j \le 2$. Since $w^3 = 1$, the inner product of row $i$ with the conjugate of row $k$ is $r\bar r\,(1 + w^{i-k} + w^{2(i-k)})$, which equals $3r\bar r = 1$ for $i = k$ and $0$ otherwise; thus $F$ is unitary. For $n > 3$ take the block-diagonal sum of $F$ and an identity matrix, which remains unitary. The quartet of rows $1, 2$ and columns $1, 2$ is

$$
  Q_{12;12}(F) \;=\; (r\bar r)^2\; w \cdot w^4 \cdot \overline{w^{2}} \cdot \overline{w^{2}} \;=\; (r\bar r)^2\, w^{13} \;=\; (r\bar r)^2\, w .
$$

If a rephasing had self-adjoint entries, this quartet would be self-adjoint by item 1, giving $(r\bar r)^2 w = (r \bar r)^2 w^2$. Multiplying by $9$ yields $w = w^2$, contradicting $\bar w = w^2 \ne w$.

**Item 3.** For $n \ge 3$ apply item 2 with $w = e^{2\pi i/3}$ and $r = 1/\sqrt{3}$. For $n = 0$ the claim is vacuous. Let $n \in \{1, 2\}$ and let $V$ be a complex unitary $n \times n$ matrix. For every $z \in \mathbb{C}$ there exists $u \in \mathbb{C}$ with $|u| = 1$ and $uz \in \mathbb{R}$ ($u = \bar z/|z|$ for $z \neq 0$, and $u = 1$ for $z = 0$).

Fix a row $i_0$, set $a_{i_0} = 1$, and choose unit phases $b_j$ so that $p_j := V_{i_0 j} b_j \in \mathbb{R}$ for every $j$. Row $i_0$ has unit norm, so $p_l \neq 0$ for some column $l$. This settles $n = 1$. For $n = 2$ let $i$ be the remaining row and $j$ the remaining column. Choose $a_i$ with $|a_i| = 1$ so that $y := a_i V_{ij} b_j \in \mathbb{R}$, and set $x := a_i V_{il} b_l$. Rephasing preserves row orthogonality, so $p_j\, y + p_l\, x = 0$. Taking complex conjugates gives $p_j\, y + p_l\, \bar x = 0$, whence $p_l\,(x - \bar x) = 0$. Since $p_l \neq 0$, $x$ is real, so all four entries of the rephased matrix are real. $\square$
