*Part 1.* The idea, following Garoufalidis and Wheeler \cite{garoufalidis-wheeler-modular}, is to replace the modularity relation, which mixes $U$ and $V$, by an equality of two cocycles, one built from $U$ alone and one from $V$ alone. Two cocycles that agree on generators agree everywhere.

For a cocycle $D$ and $U \colon P \to H$ put $\Omega_U(\gamma, p) = (U|_D \gamma)(p)\, U(p)^{-1} = U(\gamma p)\, D(\gamma, p)\, U(p)^{-1}$.

First, the modularity relation for $\gamma$ is equivalent to $\Omega_U(\gamma, \cdot) = \Omega_V(\gamma, \cdot)$, where $\Omega_U$ uses $D_U$ and $\Omega_V$ uses $D_V$. Written out, the relation says
$$
  V(p)^{-1} U(p) = D_V(\gamma, p)^{-1}\, V(\gamma p)^{-1}\, U(\gamma p)\, D_U(\gamma, p).
$$
Multiplying on the left by $V(\gamma p)\, D_V(\gamma, p)$ and on the right by $U(p)^{-1}$ turns it into $V(\gamma p)\, D_V(\gamma, p)\, V(p)^{-1} = U(\gamma p)\, D_U(\gamma, p)\, U(p)^{-1}$, that is $\Omega_V(\gamma, p) = \Omega_U(\gamma, p)$. Both multiplications are by invertible elements, so the two statements are equivalent.

Second, $\Omega_U$ is a cocycle whenever $D$ is. Inserting $U(\gamma' p)^{-1} U(\gamma' p)$ and using the cocycle law of $D$,
$$
  \Omega_U(\gamma\gamma', p) = U(\gamma\gamma' p)\, D(\gamma, \gamma' p)\, D(\gamma', p)\, U(p)^{-1} = \Omega_U(\gamma, \gamma' p)\, \Omega_U(\gamma', p).
$$

Third, two cocycles $\Omega, \Omega'$ with the same values on a generating set are equal. The set of $\gamma$ with $\Omega(\gamma, \cdot) = \Omega'(\gamma, \cdot)$ is a subgroup. It contains $1$, because the cocycle law for $1 \cdot 1$ gives $\Omega(1, p) = \Omega(1, p)^2$, so $\Omega(1, p) = 1$ in the group $H$, and likewise for $\Omega'$. It is closed under products by the cocycle law itself. It is closed under inverses because the law for $\gamma\gamma^{-1}$ gives $\Omega(\gamma^{-1}, p) = \Omega(\gamma, \gamma^{-1} p)^{-1}$. A subgroup containing a generating set is the whole group.

Putting the three steps together: the relation for each generator gives $\Omega_U = \Omega_V$ there, hence everywhere, hence the relation for every $\gamma$. For $\mathrm{SL}(2, \mathbb{Z})$ it remains to use that $S$ and $T$ generate it.

*Part 2.* The argument builds $\gamma$ from $1$ by two kinds of moves, left multiplication by a power of $T$ and left multiplication by $S^{\pm 1}$, and carries the property "$\Omega(\gamma, \cdot)$ agrees on $\mathrm{dom}$ with a map regular on $\mathrm{cut}(\gamma)$" along the moves.

Powers of $T$ change nothing. The cocycle law for $T \cdot 1$ and $\Omega(T, \cdot) = 1$ give $\Omega(1, x) = 1$ on $\mathrm{dom}$. Induction on $k$ in both directions, using that $\mathrm{dom}$ is stable, gives $\Omega(T^{k}, x) = 1$. Hence
$$
  \Omega(T^{k}\gamma, x) = \Omega(T^{k}, \gamma x)\, \Omega(\gamma, x) = \Omega(\gamma, x).
$$
So a map representing $\Omega(\gamma, \cdot)$ also represents $\Omega(T^{k}\gamma, \cdot)$, and it is regular on $\mathrm{cut}(T^{k}\gamma)$ because that set lies in $\mathrm{cut}(\gamma)$.

The two generators $S^{\pm 1}$ are represented by regular maps. For $S$ this is $F$. For $S^{-1}$, the cocycle law for $S S^{-1} = 1$ gives $\Omega(S, S^{-1}x)\, \Omega(S^{-1}, x) = 1$, that is $F(S^{-1}x)\, \Omega(S^{-1}, x) = 1$. Multiplying on the left by $F^{\ast}(S^{-1}x)$ and using $F^{\ast}F = 1$ gives $\Omega(S^{-1}, x) = F^{\ast}(S^{-1}x)$. The map $x \mapsto F^{\ast}(S^{-1}x)$ is regular on $\mathrm{cut}(S^{-1})$ because $S^{-1}$ maps that set into $\mathrm{cut}(S)$. Only the left inverse $F^{\ast}$ is used, which is why $A$ may be a monoid.

A step $\gamma \mapsto \alpha\gamma$ with $\alpha = S^{\varepsilon}$ preserves the property. If $H_\gamma$ represents $\Omega(\gamma, \cdot)$ and $K$ represents $\Omega(\alpha, \cdot)$, the cocycle law shows that $x \mapsto K(\gamma x)\, H_\gamma(x)$ represents $\Omega(\alpha\gamma, \cdot)$; this uses that $\gamma x \in \mathrm{dom}$ for $x \in \mathrm{dom}$, since the domain is stable under the action. On $\mathrm{cut}(\alpha\gamma)$ it is regular: by the second hypothesis such an $x$ lies in $\mathrm{cut}(\gamma)$ with $\gamma x \in \mathrm{cut}(\alpha)$, and the closure properties of regularity apply.

It remains to see that every $\gamma = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$ whose lower row is not $(0, -1)$ is reached from $1$ by such moves, with the sign conditions of the second hypothesis. The proof is induction on $|c|$. If $c = 0$, then $d = 1$, so $\gamma = T^{b}$. If $c \ne 0$, choose $k$ with $T^{k}\gamma = \delta$ having upper left entry $-r$, $0 \le r < |c|$. This is division with remainder, since $T^{k}$ adds $k$ times the lower row to the upper row. Let $\varepsilon$ be the sign of $c$. Left multiplication by $S^{\varepsilon}$ replaces the lower row by $\varepsilon$ times the upper row, so $\beta = S^{-\varepsilon}\delta$ has lower left entry $\varepsilon r$. Its absolute value is $r < |c|$, and $\delta = S^{\varepsilon}\beta$ with $\varepsilon \cdot \varepsilon r \ge 0$ and $\varepsilon c > 0$, as the step requires. If $r = 0$, the determinant gives $-\delta_{01} c = 1$, so $c = \varepsilon$ and $\delta_{01} = -\varepsilon$, and the lower right entry of $\beta$ is $-\varepsilon\, \delta_{01} = 1$. So $\beta$ again avoids the lower row $(0, -1)$, and induction applies to it. Then $\delta = S^{\varepsilon}\beta$ follows by one step, and $\gamma = T^{-k}\delta$ by a power of $T$. This is the negative continued fraction expansion of $a/c$, written as a recursion.
