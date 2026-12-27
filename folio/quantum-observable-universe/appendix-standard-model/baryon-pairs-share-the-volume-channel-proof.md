*Common eigenvector* (`common_eigen`). If $g_0 x = a x$ and $g_1 x = b x$, applying both sides of the braid relation to $x$ gives $a^2 b\,x = a b^2\,x$, i.e. $ab(a - b)\,x = 0$.

*Part 1* (`mixed_channel_torsion`). With $a = -q^{-1}$, $b = q$: $ab = -1$ is a unit, so $(a - b)x = -(q + q^{-1})x = 0$.

*Part 2* (`eigen_val_cases`, `outer_pair`, `baryon_pairs_forced`). By the common-eigenvector identity with $a = -q^{-1}$ and torsion-freeness, $q^{-1}b(q^{-1} + b) = 0$ in $R$. The Hecke relation applied to $x$ gives $b(b - (q - q^{-1})) = 1$, again by torsion-freeness, so $b$ is a unit. Cancelling the units $q^{-1}$ and $b$ leaves $b = -q^{-1}$. (No case split on $b$ is needed, and $R$ need not be a domain.) With $g_0 x = g_1 x = a x$ and $a$ a unit, $g_1' x = a^{-1}x$, hence $(g_1 g_0 g_1')x = a\,x$.
