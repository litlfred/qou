The idea is to let observables be particles. The field of $b$ may create a particle $b$, multiply one that is there by $b$, absorb one, or do nothing. The correlation functions are then expectation values in the state without particles, and positivity is that of an inner product.

*The recursion.* Sort the partitions by the block of the first letter $p$. The formula for $S$ becomes a recursion: $S(p\,l)$ is the sum, over all ways to split $l$ into two subwords $l'$ and $l''$, of $\langle p\,l' \rangle_c\, S(l'')$. Together with $S = 1$ for the empty word, this fixes $S$ by induction on the length of the word.

*The space of particles.* Let $B$ be the algebra of maps $Z \to A$ that are zero outside a finite set, with pointwise product and star, and let $\mu(f) = \sum_z \nu_z\, h(f(z))$. The matrix coefficients of the irreducible corepresentations, placed at the sites, form a basis $(e_i)$ of $B$. By the Peter–Weyl relations it is orthogonal: $\mu(e_i^* e_j)$ is $0$ for $i \ne j$, and it is some $d_i \ge 0$ for $i = j$. Let $F$ be the polynomial ring over $K$ in variables $x_i$, one for each $e_i$, so that $B$ is the space of linear polynomials. For $b \in B$ define
$$
  N(b) \;=\; b \;+\; \Gamma(b) \;+\; a(b) \;+\; \mu(b) ,
$$
where the first term is multiplication by the linear polynomial $b$, $\Gamma(b)$ is the derivation with $e \mapsto b e$, and $a(b)$ is the derivation with $e \mapsto \mu(b e)$. For a word $v = b_1 \cdots b_n$ of elements of $B$ let $V(v) = N(b_1) \cdots N(b_n)\, 1$, and let $P(v)$ be the constant term of $V(v)$.

*$P$ satisfies the recursion.* On generators one checks $[a(b), \Gamma(c)] = a(bc)$ and $[a(b), c] = \mu(bc)$. So moving $a(b)$ to the right past $N(c)$ leaves $a(bc) + \mu(bc)$: the letter $c$ has been absorbed into $b$, on its right. Repeating this over the whole word gives
$$
  \bigl(a(b) + \mu(b)\bigr) V(v) \;=\; \sum \mu(b\, c_1 \cdots c_k)\, V(v'') ,
$$
the sum over all splittings of $v$ into subwords $c_1 \cdots c_k$ and $v''$. Creation and $\Gamma(b)$ do not contribute to the constant term, so the constant term of the left side is $P(b\,v)$. Put $b_i = \varphi_{u_i}(f_i)$. Then $\mu(b_1 \cdots b_k)$ is the connected function, and $S(l) = P(\varphi_{u_1}(f_1) \cdots \varphi_{u_n}(f_n))$.

*Item 1.* Give $F$ the symmetric form in which different monomials are orthogonal and $\prod_i x_i^{m_i}$ has square $\prod_i m_i!\, d_i^{m_i}$. This is non-negative, so $\langle x, x \rangle \ge 0$ for every $x$. The factorials make multiplication by $x_i$ adjoint to $d_i\, \partial_i$. By linearity, multiplication by $b$ is adjoint to $a(b^*)$. Comparing commutators with multiplication by a generator shows that $\Gamma(b)$ is adjoint to $\Gamma(b^*)$, by induction on the degree; it starts because $\Gamma(b)\,1 = 0$ and $\Gamma(b^*)\,y$ has no constant term. Also $\mu(b^*) = \mu(b)$, because the Haar state is real. So $N(b)$ is adjoint to $N(b^*)$. Since $(\varphi_u a)^* = \varphi_{u^{-1}}(a^*)$, moving the reflected letters to the other side gives $S(\Theta(l)\, l') = \langle V(l), V(l') \rangle$, and the sum in item 1 is $\langle x, x \rangle$ with $x = \sum_i c_i V(l_i)$.

*Item 2.* Let $c$ be such that $\mu(bx) = \mu(xc)$ for all $x$, and $\mu(b) = \mu(c)$. Let $N'(c)$ be the operator defined like $N(c)$, with multiplication from the right: its derivations are $e \mapsto e c$ and $e \mapsto \mu(e c)$. Left and right multiplication commute, and the derivation of each operator sends the created element of the other to the same $bc + \mu(bc)$. So $N(b)$ and $N'(c)$ commute. Since $N(c)\,1 = N'(c)\,1$, it follows that $V(v\,c) = N'(c)\, V(v)$. Its constant term is that of $N(b)\, V(v)$, by the choice of $c$, so $P(b\,v) = P(v\,c)$. The thermal identity $h(xy) = h(y\, \varphi_{q^{-2}}(x))$ of the Haar state says that $c = \varphi_{q^{-2}}(b)$ is such an element.

*Item 3.* The Reeb flow and the bijections of the sites that keep the weights are automorphisms of $B$ that preserve $\mu$. They preserve the connected functions, and so $S$.

*Item 4.* If $b c = c b = 0$ for every letter $c$ of $w$, then the derivation $D_b = \Gamma(b) + a(b)$ kills $V(w)$: it kills $1$, it commutes with each $D_c$, and it sends $c$ to $bc + \mu(bc) = 0$. Hence $N(b)\bigl(x\, V(w)\bigr) = \bigl(N(b)\, x\bigr)\, V(w)$ for every $x$. So $V(v\,w) = V(v)\, V(w)$ when this holds for all letters of $v$, and the constant term of a product is the product of the constant terms. $\square$
