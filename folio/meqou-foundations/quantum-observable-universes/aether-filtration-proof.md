The levels are defined with the ordinary product, which has a simple basis. The comodule structure and the transmuted product use only the coproduct, the antipode and the $r$-form, and these do not raise the level.

**The entries of a tensor power.** Let $n \geq 0$, and let $C = (C_{vw})$ be the matrix of coefficients of $V^{\otimes n}$, with rows and columns indexed by $\{0,1\}^n$. Its entries are the products $u_{v_1 w_1} \cdots u_{v_n w_n}$, that is, all the products of exactly $n$ generators. So $F_n$ is spanned by the entries of the matrices of $V^{\otimes k}$ with $k \leq n$. The coproduct of an entry is $\Delta(C_{vw}) = \sum_x C_{vx} \otimes C_{xw}$, which involves only entries of the same matrix.

**Item 1.** The adjoint coaction of an entry is
$$
  C_{vw} \longmapsto \sum_{x, y} C_{xy} \otimes S(C_{vx})\, C_{yw} ,
$$
and its first factors lie in $F_n$. So $F_n$ is a subcomodule.

The ordered monomials $\alpha^k \beta^l \gamma^m$ and $\delta^{k} \beta^l \gamma^m$ form a basis of $\mathcal{O}_q(\mathrm{SU}(2))$, and those of degree at most $n$ span $F_n$: the commutation relations and the determinant equation rewrite a product of $n$ generators in ordered monomials and never raise the degree. The degree of $\alpha^k \beta^l \gamma^m$ and of $\delta^k \beta^l \gamma^m$ is $k + l + m$. There are finitely many of them, and the projection onto their span shows that $F_n$ is a direct summand of $A$. So $F_n$ is finitely generated and projective, and it has a left and a right dual by the [construction of duals in the comodule universe](#thm:comodule-universe). Every element of $A$ is a finite combination of ordered monomials, so it lies in $F_n$ when $n$ is at least the largest degree that occurs.

**Item 2.** This holds for every map $f \colon X \to Y$ between objects with duals. The dual map $f^{\vee} \colon Y^{\vee} \to X^{\vee}$ is defined by inserting the coevaluation of $X$, applying $f$ and evaluating on $Y$. By the snake identity, evaluating $f^{\vee}(\phi)$ on $x$ gives $\phi(f(x))$, and $(g f)^{\vee} = f^{\vee} g^{\vee}$. Apply this to the inclusions of the levels. No choice of duals enters.

**Item 3.** Let $C$ be the matrix of $V^{\otimes k}$ with $k \leq m$, and $D$ that of $V^{\otimes l}$ with $l \leq n$. Written out in the entries, the transmuted product is a linear combination
$$
  C_{vw} \mathbin{\underline{\cdot}} D_{v'w'} = \sum_{x, y, x', y'} \lambda_{x y x' y'}\; C_{xy}\, D_{x'y'}, \qquad \lambda_{x y x' y'} \in R,
$$
where the coefficients are products of two values of the $r$-form. Each $C_{xy}\, D_{x'y'}$ is a product of $k + l \leq m + n$ generators, so the sum lies in $F_{m+n}$. The restricted map is a map of comodules because the transmuted product is one and $F_{m+n}$ is a subcomodule.

For the ordinary product, a product of at most $m + n$ generators splits after the first $m$ of them into a product of at most $m$ and a product of at most $n$ generators.

**Item 4.** The four generators and $1$ are different elements of the monomial basis, so $B \cap F_0 = 0$. The determinant relation $1 = u_{00}\, u_{11} - q\, u_{01}\, u_{10}$ writes $1$ through products of two generators. In terms of spin, $B$ is the spin-$\tfrac12$ part and $F_0$ the spin-$0$ part of $F_1$. The coproduct keeps the two apart, and the product of level $1$ with itself, which lands in level $2$, connects them.

**Item 5.** In the [proof for the comodule universe](#thm:comodule-universe) the pairing is written as $h(a \mathbin{\underline{\cdot}} b) = h(W(a)\, b)$ with the ordinary product on the right, where $W$ has a left inverse $W'$. Both operators pair outer coproduct factors with the $r$-form and keep the middle factor, so they map $F_n$ to itself. On the finitely generated module $F_n$ the map $W'$ is surjective, hence injective, so $W$ is bijective there. The pairing $(a, b) \mapsto h(ab)$ is perfect on $F_n$, because $F_n$ is the Peter–Weyl truncation at spin $n/2$ ([axiom W1](#lem:qou-exists-axiom-1)). So the pairing of the transmuted product is perfect too. $\square$
