The idea is to slide an operator on two strands past a third strand, once over it and once under it. The difference of the two moves is a relation on three strands, and closing one of them leaves an equation for the operator.

Write $\beta$ for the crossing of $Y$ with itself, $x = rq$, $y = -rq^{-1}$ and $t = x + y = r(q - q^{-1})$. So $\beta^2 = t\beta + r^2$ and $r^2 \beta^{-1} = \beta - t$. Close a strand as in the [dimension formula](#prop:strand-dimension-duality), so that the loop with one crossing gives $\mathrm{id}_Y$ and the loop without a crossing gives $\delta = r^{-1} q^{-k} [k]$.

*Item 1.* Bending one strand down and another one up is an $R$-linear bijection from $\mathrm{End}(Y \otimes Y)$ to $\mathrm{Hom}(Y^* \otimes Y, Y \otimes Y^*)$. Followed by a crossing, it is a bijection to $\mathrm{End}(Y \otimes Y^*)$. It sends $\beta$ to the identity, and it sends $\mathrm{id}$ to the operator $e$ that closes the pair and opens it again. The loop value $\delta$ is a unit, so $Y \otimes Y^*$ is the sum of $\varnothing$ and an object $A$, and a crossing identifies $A$ with $G_Y$. A state of $Y \otimes Y^*$ is an endomorphism of $Y$ with one strand bent, so it is a multiple of the opening. In the same way a morphism $Y \otimes Y^* \to \varnothing$ is a multiple of the closing. Hence every endomorphism of $Y \otimes Y^*$ keeps the two summands apart and is a scalar on $\varnothing$. So the endomorphisms of $A$ are the scalars exactly when every endomorphism of $Y \otimes Y^*$ is a combination of $\mathrm{id}$ and $e$. By the bijection this says that every endomorphism of $Y \otimes Y$ is a combination of $\beta$ and $\mathrm{id}$.

*Item 2.* Let $f$ be an endomorphism of $Y \otimes Y$. Write $f_1 = f \otimes \mathrm{id}$ and $f_2 = \mathrm{id} \otimes f$ on three strands, and $\beta_1$, $\beta_2$ in the same way. The crossing is natural, so $f$ slides past the third strand on either side:
$$
  \beta_1 \beta_2 f_1 = f_2 \beta_1 \beta_2, \qquad \beta_1^{-1} \beta_2^{-1} f_1 = f_2 \beta_1^{-1} \beta_2^{-1} .
$$
Multiply the second equation by $r^4$, put in $r^2 \beta_i^{-1} = \beta_i - t$, and subtract it from the first. The products $\beta_1 \beta_2$ cancel, and what is left is
$$
  t\,(\beta_1 + \beta_2 - t)\, f_1 = t\, f_2\, (\beta_1 + \beta_2 - t) .
$$
The factor $t$ can be cancelled. Now close the first strand. The closed operators $f$ and $\beta f$ are endomorphisms of $Y$, so they are scalars $p$ and $m$, and
$$
  (m - tp) + p\,\beta \;=\; f\,(1 - t\delta + \delta \beta) .
$$
The operator $1 - t\delta + \delta\beta$ is $1 - \delta y$ where $\beta$ is $x$, and $1 - \delta x$ where $\beta$ is $y$. Multiplied by $1 - \delta\beta$ it gives the scalar $(1 - \delta x)(1 - \delta y)$. The two factors are
$$
  1 - \delta x = 1 - q^{1-k}[k] = -q^{-k}[k-1], \qquad 1 - \delta y = 1 + q^{-1-k}[k] = q^{-k}[k+1] ,
$$
and both are units. So $f$ is a combination of $\mathrm{id}$ and $\beta$.

*Item 3.* The difference $x - y = r[2]$ is a unit. A combination of $\mathrm{id}$ and $\beta$ keeps the two parts and is a scalar on each. An endomorphism of one part, or a morphism from one part to the other, extends by zero to an endomorphism of $Y \otimes Y$. So the first is a scalar and the second is zero.

*Item 4.* Let $J$ take the strand $Y$ once around $k$ further copies of $Y$. The [volume form](#def:strand-degree) $\pi \colon Y^{\otimes k} \to \varnothing$ carries $J$ to the identity: $(\mathrm{id}_Y \otimes \pi)\, J = \mathrm{id}_Y \otimes \pi$, and this morphism is not zero. On the other hand $r^{-2k} J$ is a Jucys–Murphy element of the Hecke algebra on $k + 1$ strands. It satisfies a polynomial equation whose roots are powers $q^{2m}$ with $|m| \le k$. Hence $r^{2k} q^{2m} = 1$ for one of these $m$. If $q$ were a root of $1$, then $r$ would be one as well, and so would the two eigenvalues $x \ne y$. Then a full turn of $Y$ around itself would have [finite order](#prop:elementary-strand-force), and $Y$ would not be elementary. So $q$ is not a root of $1$. Then $q - q^{-1}$ and all $[n]$ with $n \ge 1$ are different from zero, and in a field they are units. If $r$ and $q$ lie in a larger field, the argument is made there, and the conditions on $\delta$, $x$ and $y$ hold already in $R$. $\square$
