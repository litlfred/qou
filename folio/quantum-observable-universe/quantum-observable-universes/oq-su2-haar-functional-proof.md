The proof never uses that the ordered monomials are linearly independent in $\mathcal{O}_q(\mathrm{SU}(2))$ (the PBW theorem). Everything is computed in the model module $M$ with basis $e(a,b,c)$.

*The model.* Define four $R$-linear maps of $M$ by the effect of left multiplication on ordered monomials:

- $\beta$ and $\gamma$ act by $e(a,b,c) \mapsto q^{-a} e(a,b+1,c)$ and $e(a,b,c) \mapsto q^{-a} e(a,b,c+1)$;
- $\alpha$ sends $e(a,b,c)$ to $e(a+1,b,c)$ when $a \ge 0$, and to $e(a+1,b,c) + q^{-2a-1} e(a+1,b+1,c+1)$ when $a < 0$;
- $\delta$ sends $e(a,b,c)$ to $e(a-1,b,c)$ when $a \le 0$, and to $e(a-1,b,c) + q^{1-2a} e(a-1,b+1,c+1)$ when $a > 0$.

The extra terms come from rewriting $\alpha\delta^{n}$ and $\delta\alpha^{n}$ with the determinant relations. A direct check on basis vectors shows that these four maps satisfy the seven defining relations. By the universal property of the presentation they define an algebra map $\pi \colon \mathcal{O}_q(\mathrm{SU}(2)) \to \mathrm{End}_R(M)$, and $h(x) = \Lambda(\pi(x)\,e(0,0,0))$, where $\Lambda$ reads $\lambda_b$ off $e(0,b,b)$ and kills every other basis vector.

*Part (i).* $\pi(1)e(0,0,0) = e(0,0,0)$ and $\lambda_0 = 1$, so $h(1) = 1$. Applying $\beta\gamma$ $k$ times to $e(0,0,0)$ gives $e(0,k,k)$, because $a = 0$ throughout, so $h((\beta\gamma)^k) = \lambda_k$.

*Part (ii).* Let $D_{u,v}$ be the diagonal map $e(a,b,c) \mapsto u^a v^{b-c} e(a,b,c)$. On each generator one checks $\pi(\theta_{u,v}(g))\,D_{u,v} = D_{u,v}\,\pi(g)$. The set of $x$ satisfying this identity is a subalgebra, and it contains the generators, so it is everything. Since $D_{u,v}$ fixes $e(0,0,0)$, and $\Lambda \circ D_{u,v} = \Lambda$ because $\Lambda$ only sees vectors with $a = 0$ and $b = c$, one gets $h(\theta_{u,v}x) = \Lambda(\pi(\theta_{u,v}x) D_{u,v} e(0,0,0)) = \Lambda(D_{u,v}\pi(x)e(0,0,0)) = h(x)$.

*Part (iii).* There are also four maps $r_\alpha, r_\beta, r_\gamma, r_\delta$ of $M$, describing right multiplication by the generators, and each commutes with every $\pi(y)$. Suppose a generator $g$ has a map $T$ of $M$ such that:

1. $T$ commutes with $\pi$;
2. $T\,e(0,0,0) = \pi(\sigma(g))\,e(0,0,0)$;
3. $\Lambda \circ \pi(g) = \Lambda \circ T$.

Then

$$
  h(gy) = \Lambda(\pi(g)\pi(y)e_0) = \Lambda(T\pi(y)e_0) = \Lambda(\pi(y)Te_0) = \Lambda(\pi(y)\pi(\sigma g)e_0) = h(y\,\sigma(g)).
$$

Take $T = r_\beta$ for $\beta$ and $T = r_\gamma$ for $\gamma$. Here condition 3 is immediate, because both sides vanish unless the target has $a = 0$ and $b = c$, and there they agree. Take $T = q^{-2}r_\alpha$ for $\alpha$. Condition 3 only has content on $e(-1,b,b)$, which $\pi(\alpha)$ sends to $e(0,b,b) + q\,e(0,b+1,b+1)$ and $q^{-2}r_\alpha$ sends to $q^{-2-2b}(e(0,b,b) + q^{-1}e(0,b+1,b+1))$. So condition 3 is the recursion

$$
  \lambda_b + q\,\lambda_{b+1} \;=\; q^{-2-2b}\bigl(\lambda_b + q^{-1}\lambda_{b+1}\bigr).
$$

The case of $\delta$, with $T = q^{2}r_\delta$, reduces to the same recursion. The moments satisfy it: using $[b+2]_{q^2} = 1 + q^2[b+1]_{q^2} = [b+1]_{q^2} + q^{2(b+1)}$, both sides equal $(-q)^b\,[b+1]_{q^2}^{-1}[b+2]_{q^2}^{-1}$. Finally, the set of $x$ with $h(xy) = h(y\,\sigma(x))$ for all $y$ is a subalgebra. For products, $h(x_1x_2y) = h(x_2 y\,\sigma(x_1)) = h(y\,\sigma(x_1)\sigma(x_2))$, because $\sigma$ is an algebra map. This subalgebra contains the generators, so it is everything.
