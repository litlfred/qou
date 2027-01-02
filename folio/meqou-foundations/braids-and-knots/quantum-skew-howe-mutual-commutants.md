States of several fermions with a colour and a flavour are antisymmetric in both together. [An earlier page](#prop:quantum-skew-howe-duality) splits such states by the shapes of Young diagrams, for two modules of the Hecke algebra. Here the two modules are tensor powers, and both sides carry a quantum group.

*The algebra.* Let $R$ be a commutative ring, $q \in R^\times$ and $n, m \ge 0$. Let $\Lambda_q(n, m)$ be the $R$-algebra with the generators $z_{ic}$, $1 \le i \le n$, $1 \le c \le m$, and the relations, for $i < l$ and $c < d$,
$$
  z_{ic}^2 = 0, \quad z_{ic} z_{lc} = -q\,z_{lc} z_{ic}, \quad z_{ic} z_{id} = -q\,z_{id} z_{ic}, \quad z_{ic} z_{ld} = -z_{ld} z_{ic}, \quad z_{id} z_{lc} = -z_{lc} z_{id} + (q - q^{-1})\,z_{ic} z_{ld} .
$$
It is graded, with every $z_{ic}$ of degree $1$. Let $\Lambda^k$ be the part of degree $k$.

*The two actions.* For $1 \le i < n$ let $K_i$ be the algebra map that multiplies $z_{ic}$ by $q$ and $z_{i+1,c}$ by $q^{-1}$ and fixes the other generators. Let $E_i$ and $F_i$ be the linear maps with
$$
  E_i(z_{i+1,c}) = z_{ic} , \qquad F_i(z_{ic}) = z_{i+1,c} , \qquad X(ab) = a\,X(b) + X(a)\,K_i(b) \quad \text{for } X = E_i, F_i ,
$$
which are zero on the other generators and on $1$. These are the operators of $\mathcal{U}_q(\mathfrak{sl}_n)$. The operators of $\mathcal{U}_q(\mathfrak{gl}_m)$ are defined in the same way with the second index, and with the torus elements $L_c$, which multiply $z_{ic}$ by $q$ for all $i$ and fix the other generators. All these maps preserve the degree. On a tensor product $X$ acts by $1 \otimes X + X \otimes K_i$, and $K_i$ by $K_i \otimes K_i$.

1. *At $q = 1$. Let $R \to S$ be a homomorphism of commutative rings that maps $q$ to $1$. Then $S \otimes_R \Lambda_q(n, m)$ is the exterior algebra of $S^n \otimes S^m$, with $z_{ic} \mapsto v_i \otimes w_c$ for the standard bases. The operators $E_i$, $F_i$ and those of the second index become the derivations given by the matrix units of $\mathfrak{sl}_n$ and $\mathfrak{gl}_m$.*

For parts 2 to 4 let $R$ be a field, and let $q$ be not a root of unity.

2. *For every $k$ the image of $\mathcal{U}_q(\mathfrak{sl}_n)$ in $\mathrm{End}(\Lambda^k)$ and the image of $\mathcal{U}_q(\mathfrak{gl}_m)$ are each other's commutants.*
3. *For $k \ge 1$*
$$
  \Lambda^k \;\cong\; \bigoplus_{\lambda \vdash k} V_n(\lambda) \otimes V_m(\lambda') ,
$$
*as a module over both. Here $\lambda'$ is the transposed partition, and $V_d(\mu)$ is a submodule of the $k$-th tensor power of the vector representation $R^d$ that is simple or zero. Its character is the Schur polynomial $s_\mu(x_1, \dots, x_d)$: this is the trace of $\mathrm{diag}(x_1, \dots, x_d)^{\otimes k}$ on it. It is zero exactly when $\mu$ has more than $d$ rows. The part $\Lambda^0$ is spanned by $1$.*
4. *The multiplication of the columns is an isomorphism*
$$
  \Lambda_q(n, 1)^{\otimes m} \to \Lambda_q(n, m)
$$
*of modules over $\mathcal{U}_q(\mathfrak{sl}_n)$. The elements on which each $L_c$ acts by $q^{k_c}$ are the image of $\Lambda_q(n,1)^{k_1} \otimes \dots \otimes \Lambda_q(n,1)^{k_m}$.*

The isomorphism of part 4 exists over every commutative ring. The sum in part 3 runs over the partitions of $k$ with at most $n$ rows and at most $m$ columns. The character statement is one in $R$, so in characteristic $\ell > 0$ it determines multiplicities only modulo $\ell$.

*Examples.* For $n = m = 2$ the parts $\Lambda^1$, $\Lambda^2$, $\Lambda^3$ have dimensions $4 = 2 \cdot 2$, $6 = 3 \cdot 1 + 1 \cdot 3$ and $4 = 2 \cdot 2$. For $n = 3$ colours and $m = 2$ flavours $\Lambda^3$ has dimension $20 = 8 \cdot 2 + 1 \cdot 4$: a colour octet with a flavour doublet, and a colour singlet with a flavour quartet. Of the two, only the second is free of colour.

**Earlier work.** This is Theorem 4.2.2 of Cautis, Kamnitzer and Morrison \cite{cautis-kamnitzer-morrison2014}, who work over $\mathbb{C}(q)$. They start from the quantum exterior algebra of Berenstein and Zwicknagl \cite{berenstein-zwicknagl2008}. The classical duality at $q = 1$ is Howe's.
