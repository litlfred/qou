The quartets $Q_{ik;jl}$ contain each row and each column once with $V$ and once with $\bar V$, so they do not see the phases. A phase that survives rephasing therefore shows up as a quartet that is not real. For two generations orthogonality of the rows forbids this, and for three the Fourier matrix has such a quartet.

**Item 1.** In $Q_{ik;jl}(W)$ the factors $a_i, \bar a_i$, $a_k, \bar a_k$, $b_j, \bar b_j$, $b_l, \bar b_l$ each occur once, and their product is $1$. If the entries of $W$ are real, a product of entries and their conjugates is real.

Let $n \le 2$ and let $V$ be unitary. If $i = k$, then $Q_{ik;jl}(V) = V_{ij}\overline{V_{ij}}\,V_{il}\overline{V_{il}}$ is real, and in the same way if $j = l$. Otherwise $j$ and $l$ are all the columns, and orthogonality of the rows $i$ and $k$ reads $V_{ij}\overline{V_{kj}} = -V_{il}\overline{V_{kl}}$. Therefore

$$
  Q_{ik;jl}(V) \;=\; \bigl(V_{ij}\overline{V_{kj}}\bigr)\bigl(V_{kl}\overline{V_{il}}\bigr) \;=\; -\,V_{il}\overline{V_{il}}\;V_{kl}\overline{V_{kl}},
$$

which is real.

**Item 2.** Let $F_{ij} = r\,w^{ij}$ for $0 \le i, j \le 2$. Since $w^3 = 1$, the product of row $i$ with the conjugate of row $k$ is $r\bar r\,(1 + w^{i-k} + w^{2(i-k)})$. This is $3r\bar r = 1$ for $i = k$ and $0$ otherwise, so $F$ is unitary. For $n > 3$ take the block matrix of $F$ and an identity matrix, which is unitary too. The quartet of rows $1, 2$ and columns $1, 2$ is

$$
  Q_{12;12}(F) \;=\; (r\bar r)^2\; w \cdot w^4 \cdot \overline{w^{2}} \cdot \overline{w^{2}} \;=\; (r\bar r)^2\, w^{13} \;=\; (r\bar r)^2\, w .
$$

If a rephasing had real entries, this quartet would be real by item 1, so $(r\bar r)^2 w = (r \bar r)^2 w^2$. Multiplying by $9$ gives $w = w^2$, against the assumption.

**Item 3.** For $n \ge 3$ apply item 2 with $w = e^{2\pi i/3}$ and $r = 1/\sqrt3$. For $n = 0$ there is nothing to show. Let $n$ be $1$ or $2$ and let $V$ be unitary. For every complex $z$ there is $u$ with $|u| = 1$ and $uz$ real: $u = \bar z/|z|$ if $z \neq 0$, and $u = 1$ otherwise.

Fix a row $i_0$, put $a_{i_0} = 1$, and choose the $b_j$ so that $p_j := V_{i_0 j} b_j$ is real for every $j$. The row has norm $1$, so $p_l \neq 0$ for some column $l$. This settles $n = 1$. For $n = 2$ let $i$ be the other row and $j$ the other column. Choose $a_i$ so that $y := a_i V_{ij} b_j$ is real, and put $x := a_i V_{il} b_l$. Rephasing keeps the rows orthogonal, so $p_j\, y + p_l\, x = 0$. Its conjugate is $p_j\, y + p_l\, \bar x = 0$, because $p_j$, $p_l$ and $y$ are real. Hence $p_l\,(x - \bar x) = 0$, and $x$ is real because $p_l \neq 0$. All four entries are real. $\square$

The argument for item 3 works for unitary matrices over every integral domain with involution in which each element becomes real after multiplication by some $u$ with $u \bar u = 1$.
