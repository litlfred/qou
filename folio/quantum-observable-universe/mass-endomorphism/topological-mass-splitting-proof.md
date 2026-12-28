The new part $I$ moves every basis element to higher degree, so it never contributes to a diagonal entry. Everything a trace can read is therefore the descended part. A nondegenerate form, in contrast, cannot vanish on a nonzero ideal, so the mass must read the new part.

**Item 1.** We have $\varrho = r(\varrho) + \sum_i \varrho_i$. Multiply by $u$ and apply $J$, which is additive.

**The diagonal entries.** Let $x \in B$ and write $x = r(x) + \omega$ with $\omega \in I$. The product $\omega\,e_s$ is a combination of basis elements of degree larger than that of $e_s$, so its coefficient at $e_s$ is zero. The product $r(x)\,e_s$ has coefficient $r(x)$ there. Hence $x_{ss} = r(x)$ for every $s$.

The degree hypothesis holds in the two cases. In $\mathrm{Sym}_A(\Omega)$ an element of $I$ has no constant term, so it raises the degree of every monomial. In $A \oplus \Omega$ with $\Omega^2 = 0$, give $1$ degree $0$ and the basis of $\Omega$ degree $1$. An element of $I = \Omega$ kills $\Omega$, and it sends $1$ to itself, which has no component along $1$.

**Item 2.** Choose $\omega \neq 0$ in $I$. Since $J$ is nondegenerate, there is $b \in B$ with $J(\omega b) \neq 0$. Put $\varrho = u^{-1}\omega b$, which lies in $I$ because $I$ is an ideal. Then $J(u\varrho) = J(\omega b) \neq 0$. All diagonal entries of $u\varrho$ equal $r(u\varrho) = 0$.

**Item 3.** Each diagonal entry of $x$ is $r(x)$, so $T_i(x) = |F_i|\,T(r(x))$. All the $\varphi(T_i(x))$ are therefore multiples of the single value $\varphi(T(r(x)))$ by integers that are not negative. Such multiples have the same sign, and their absolute values add. $\square$
