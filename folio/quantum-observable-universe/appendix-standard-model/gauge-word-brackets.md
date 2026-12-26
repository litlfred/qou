*Let $R$ be a commutative ring, $A$ an $R$-algebra, $h \in R$, and let $s, t \in A$ satisfy $s^2 = h s + 1$ and $t^2 = h t + 1$. Define $f_0 = 0$, $f_1 = 1$, $f_{n+2} = h f_{n+1} + f_n$ (so $f_k = (q^k - (-q^{-1})^k)/(q + q^{-1})$ when $h = q - q^{-1}$).*

1. *$s^{n+1} = f_{n+1}\, s + f_n$ for every $n \ge 0$.*
2. *$[s^{m+1}, t^{n+1}] = f_{m+1} f_{n+1}\, [s, t]$ for all $m, n \ge 0$.*
3. *If $\tau : A \to R$ respects subtraction and is cyclic, $\tau(xy) = \tau(yx)$, and $z$ commutes with $x$, then $\tau(z[x, y]) = 0$. In particular $\tau(s^6 [s^4, y]) = 0$ for every $y$.*
4. *For every $\tau$ with $\tau(cx) = c\,\tau(x)$ for $c \in R$, and every $x$, $\tau(x[s^4, t^4]) = f_4^2\, \tau(x[s, t])$.*
5. *(Chirality sandwiches.) If moreover $q q^{-1} = 1$ and $h = q - q^{-1}$, put $\Pi_L = s + q^{-1}$ and $\Pi_R = q - s$. Then $\Pi_R \Pi_L = 0$, and for every $X \in A$ the sandwich $Y = \Pi_L X \Pi_R$ satisfies $Y^2 = 0$ and $sY - Ys = (q + q^{-1})\,Y$.*

Under the reading in which a gauge word acts on other words by its bracket and the triple vertex of $X, Y, Z$ is $\tau(X[Y, Z])$ for a cyclic trace $\tau$ (with the corpus words $W = \sigma^4$, $Z = \sigma^6$ on one pair), part 2 says every bracket of single-pair gauge words on adjacent pairs is a multiple of the one generator bracket $[\sigma_0, \sigma_1]$, part 3 says a $Z$ word placed on the pair already used by a $W$ gives no $WWZ$ vertex for any cyclic trace, and part 4 reduces the $WW\gamma$ vertex to the generator triple. Part 5 says the sandwiches are nilpotent eigenvectors of $\operatorname{ad} s$ with eigenvalue $[2]_q$, the charged root directions for the Cartan element $s$. The reading itself is an ansatz, not a theorem about particles.
