*Let $Y$ be a strand whose crossing with itself has two eigenvalues, $\beta^2 = (a - b)\,\beta + ab$ with $a, b \in R$. For a [Hecke strand](#def:hecke-strand) with parameters $r$ and $q$ (so $\beta = r\,g$ with eigenvalues $rq$ and $-rq^{-1}$), this is $a = rq$ and $b = rq^{-1}$. Take [exterior powers](#def:strand-degree) with the scalar $c = -b$. Put $\langle j \rangle = a^{j-1} + a^{j-2} b + \dots + b^{j-1}$, which is $r^{j-1}[j]_q$ for a Hecke strand, and let $\langle 1 \rangle, \dots, \langle k \rangle$ be units. Then:*

1. *There are morphisms $p_j \colon Y^{\otimes j} \to Y^{\otimes j}$ for $j \le k$, with $p_1 = \mathrm{id}$ and*
$$
  \langle j+1 \rangle\, p_{j+1} = a^j\, P_j - \langle j \rangle\, P_j\, \beta_1\, P_j , \qquad P_j = \mathrm{id}_Y \otimes p_j ,
$$
   *where $\beta_1$ is the first crossing. Every crossing of neighbours multiplies $p_j$ by $-b$ on either side, and $f \circ p_j = f$ for every antisymmetric $f$. So $p_j$ is the projection to $\Lambda^j Y$.*
2. *Let $\Lambda^k Y \cong \varnothing$, and let $\omega \colon Y^{\otimes k} \to \varnothing$ be the volume form. Then there is a morphism $\omega^* \colon \varnothing \to Y^{\otimes k}$ with $\omega\, \omega^* = \mathrm{id}_{\varnothing}$ and $\omega^* \omega = p_k$, and it is antisymmetric.*
3. *If also every antisymmetric morphism on $Y^{\otimes (k+1)}$ is zero, then the volume form closes one crossing to a number:*
$$
  \langle k \rangle\, (\mathrm{id}_Y \otimes \omega)\, \beta_1\, (\mathrm{id}_Y \otimes \omega^*) = a^k\, \mathrm{id}_Y .
$$

So for such a strand the coform is not a separate datum: the volume form determines it. No basis and no rank is used.
