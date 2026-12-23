The proof reads three numbers off the HOMFLY polynomial of a closed braid: the lowest power of $v$, the highest power of $v$, and the degree in $z$. Each of them is limited by the strands and crossings of the braid that is used to compute it. A positive braid with a full twist attains all three limits at once, so no other braid with the same closure can do better.

**The polynomial.** Let $z = q - q^{-1}$, and let the Hecke algebra $H_{n+1}(q)$ have generators with $\sigma_i^2 = z\,\sigma_i + 1$. Its Markov trace is fixed by $\operatorname{tr}(1) = 1$, $\operatorname{tr}(xy) = \operatorname{tr}(yx)$ and $\operatorname{tr}(x\,\sigma_n) = t \operatorname{tr}(x)$ for $x \in H_n(q)$. On $n + 1$ strands it is a polynomial of degree at most $n$ in $t$, so $\operatorname{tr}(\beta) = \sum_{k=0}^{n} p_k(\beta)\,t^k$. For a braid $\beta$ with exponent sum $e$ put

$$
P_\beta(v) = v^{e} \sum_{k=0}^{n} p_k(\beta)\, D^{\,n-k}\, v^{-k}, \qquad D = \frac{v^{-1} - v}{z}.
$$

This is the HOMFLY polynomial. It does not change under conjugation, nor when a strand is added with one crossing, so it depends only on the closure of $\beta$.

**Limit 1: powers of $v$.** Every summand $D^{\,n-k} v^{-k}$ has its powers of $v$ between $-n$ and $n$. Hence the powers of $v$ in $P_\beta$ lie between $e - n$ and $e + n$ \cite{franks1987,morton1986}.

**Limit 2: degree in $z$.** Let $w$ be a word with $c$ letters. The relation $\sigma_i^2 = z\,\sigma_i + 1$ replaces two letters by one letter and one factor $z$, or by nothing, so letters and factors $z$ together never exceed $c$. Each factor $t$ in the trace uses up one letter $\sigma_n$. Therefore $p_k(w)$ has degree at most $c - k$ in $z$. The factor $D^{\,n-k}$ has degree $-(n-k)$, and the sum is $c - n$ for every $k$. So every coefficient of $P_w$ has degree at most $c - n$ in $z$ \cite{morton1986}.

**A positive braid attains the lower end.** At $v = q^{-1}$ we have $D = 1$, so $P_\beta(q^{-1}) = q^{-e} \operatorname{tr}(\beta)$ with $t = q$. The one-dimensional representation $\sigma_i \mapsto q$ obeys the rules of the trace with $t = q$, so it is that trace, and it sends $\beta$ to $q^{e}$. Hence $P_\beta(q^{-1}) = 1$ for every braid. Now let $\beta$ be positive with $c$ letters, so $e = c$, and write $P_\beta = \sum_{i \ge c - n} a_i v^i$. By limit 2, the term $a_i q^{-i}$ has degree at most $(c - n) - i$, which is negative for $i > c - n$. The sum is $1$, which has degree $0$, so the first term has degree at least $0$: the coefficient $a_{c-n}$ is nonzero and has degree exactly $c - n$ in $z$.

**A full twist attains the upper end.** Only the summand $k = 0$ reaches the power $v^{n}$, so the coefficient of $v^{e+n}$ in $P_\beta$ is $(-z^{-1})^n\, p_0(\beta)$. The number $p_0(\beta)$ is the trace with $t = 0$. This is the symmetrising trace $\tau$, which takes the coefficient of $1$ in the standard basis $T_w$, $w \in S_{n+1}$. The half twist $\Delta$ is the basis element $T_{w_0}$ of the longest permutation $w_0$. Since $w_0^{-1} = w_0$, the number $\tau(\alpha\,\Delta\,\Delta)$ is the coefficient of $T_{w_0}$ in $\alpha\,T_{w_0}$. Every generator shortens $w_0$, so $\sigma_i T_{w_0} = z\,T_{w_0} + T_{s_i w_0}$, and products of generators with basis elements have coefficients $0$, $1$ or $z$. For $z > 0$ nothing cancels, and each letter of $\alpha$ keeps a positive multiple of $T_{w_0}$. So $p_0(\alpha\,\Delta^2) > 0$, and the coefficient of $v^{e+n}$ is nonzero.

**Comparison.** Choose $q = -\tfrac12$. Then $z = \tfrac32$ is positive, and the degree in $z$ can be measured by the power of $2$ in the denominator: $q$ and $z$ have degree $1$, $q^{-1}$ and $z^{-1}$ have degree $-1$, and $1$ does not have degree $-1$. Both arguments above hold for these numbers. Let $\beta = \alpha\,\Delta^2$ be positive with $c$ letters on $n + 1$ strands, and let $w'$ be a word with $c'$ letters and exponent sum $e'$ on $n' + 1$ strands with the same closure. Then $P_{w'} = P_\beta$ contains the powers $v^{c-n}$ and $v^{c+n}$, so limit 1 gives

$$
e' - n' \le c - n, \qquad c + n \le e' + n',
$$

and therefore $n \le n'$. The coefficient of $v^{c-n}$ has degree exactly $c - n$, so limit 2 gives $c - n \le c' - n'$. Adding the two inequalities gives $c \le c'$.

**Torus links.** Let $\delta_n = \sigma_0\sigma_1\cdots\sigma_{n-1}$. The braid relations give $\sigma_{j+1}\,\delta_n = \delta_n\,\sigma_j$. Moving the last letter of each factor to the right with this rule gives $\delta_n^{\,k} = \delta_{n-1}^{\,k}\,\sigma_{n-1}\sigma_{n-2}\cdots\sigma_{n-k}$ for $k \le n$, and so

$$
\delta_n^{\,n+1} = \delta_{n-1}^{\,n}\cdot(\sigma_{n-1}\cdots\sigma_0)(\sigma_0\cdots\sigma_{n-1}).
$$

The same recursion defines the full twist $\Delta^2$ on $n + 1$ strands, so $\delta_n^{\,n+1} = \Delta^2$. For $k \ge n + 1$ the braid $\delta_n^{\,k} = \delta_n^{\,k-n-1}\Delta^2$ is positive and contains the full twist, and it has $nk$ letters. For $n = 2$ and $k = 5$ these are $3$ strands and $10$ crossings.

**Why reduction in the Hecke algebra does not lower the count.** In $H_3(q)$, of dimension $|S_3| = 6$, the word $(\sigma_0\sigma_1)^5$ reduces to a combination of the six standard basis elements $T_w$, each of length at most $3$. This reduction rewrites the image of the braid in an algebra, and the Markov trace of the result is the Jones polynomial of $T_{3,5}$. It does not produce a diagram of the knot with fewer crossings: the ten generators of the braid word are the ten crossings of a closed braid that has the fewest possible. The algebra evaluates the ten crossings and leaves their number unchanged.

**From the knot to the readings of the remark.** Each of its claims adds one identification.

1. Claim 1 uses two: that the process $\gamma\gamma \to \nu\nu^{\sigma}$ is realised by a diagram of $T_{3,5}$, and that each crossing of the realising diagram takes one Planck step. Given both, the process needs at least as many steps as $T_{3,5}$ has crossings, which is $10$ \cite{murasugi1996}.
2. Claim 2 uses the classification of the torus-knot generators on Bring's surface in [the unmapped torus knots](#rem:unmapped-torus-knots): it asks that no other admissible knot can connect the photon sector to the neutrino sector. The crossing numbers of the alternatives are then compared with $10$.
3. Claim 3 uses the further identification that every $\gamma$–$\nu$ interaction passes through charged intermediaries and hence through the mediator of claim 2. The photon $1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$ couples through the antisymmetric part of the crossing energy, which vanishes on objects of charge $0$ such as the neutrino; under this identification the cheapest route is the one through $T_{3,5}$, and its cost is the crossing number above.

The proposition is the statement about closed braids. The claims of the remark hold conditionally on the modelling identifications listed for each. $\square$
