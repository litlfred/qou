A self-dual strand carries [an action of the Birman–Murakami–Wenzl algebra](#prop:birman-murakami-wenzl-relations-on-a-self-dual-strand). Here we take the vector strand of the quantum orthogonal and symplectic groups, and compare its action with other actions of the same algebra. Let the cups and caps be non-degenerate in the other action, in the sense of (1) below, and let there be enough strands. Then every relation that holds in the other action also holds in this one.

*The algebra.* Let $K$ be a commutative ring, and $z, \delta \in K$, $r \in K^\times$. For $n \ge 2$ the algebra $\mathrm{BMW}_n$ has the generators $t_i$ and $e_i$, $1 \le i \le n-1$. Its relations are those on [the page just cited](#prop:birman-murakami-wenzl-relations-on-a-self-dual-strand), with $t_i$ for $\beta_i$. Among them are $t_i^2 = 1 + z\,t_i - z r\,e_i$, $t_i e_i = r\,e_i$ and $e_i^2 = \delta\,e_i$. Let $\mathrm{BMW}_p \to \mathrm{BMW}_n$, $p \le n$, be the map to the first $p$ strands, and call its image $S_p$. For $p = 1$ let $S_1 = K$.

*The vector representation.* Let $s \in K^\times$, $q = s^2$, $N \ge 0$, and let $v_1, \dots, v_N$ be the basis of $K^N$. Put $i' = N + 1 - i$. There are two cases, and in each we give units $d_i$.

- $\mathfrak{so}(N)$: $d_i = s^{N-2i}$ for $i < i'$, $d_i = 1$ for $i = i'$, and $d_i = s^{N-2i+2}$ for $i > i'$. Here $r = q^{1-N}$.
- $\mathfrak{sp}(N)$, with $N$ even: $d_i = s^{N-2i+2}$ for $i < i'$ and $d_i = -s^{N-2i}$ for $i > i'$. Here $r = -q^{-1-N}$.

Let $z = q - q^{-1}$. On $K^N \otimes K^N$ let
$$
  E(v_a \otimes v_b) = [b = a']\; d_a^{-1} \sum_{i} d_i\; v_{i'} \otimes v_i ,
$$
and let $T$ be the R-matrix of Faddeev, Reshetikhin and Takhtajan \cite{faddeev-reshetikhin-takhtajan1988}. If $b \neq a'$, it is the same as [the one of $\mathfrak{gl}(N)$](#prop:quantum-schur-weyl-duality): $T(v_a \otimes v_a) = q\,v_a \otimes v_a$ for $b = a$, and for $b \ne a$
$$
  T(v_a \otimes v_b) = v_b \otimes v_a + [a < b]\,z\; v_a \otimes v_b ,
$$
and for $b = a'$
$$
  T(v_a \otimes v_{a'}) = \mu_a\, v_{a'} \otimes v_a + [a < a']\,z\; v_a \otimes v_{a'} - z \sum_{i > a} d_i\,d_a^{-1}\; v_{i'} \otimes v_i ,
$$
where $\mu_a = 1$ if $a = a'$ and $\mu_a = q^{-1}$ otherwise. The bracket $[\,\cdot\,]$ is $1$ if the condition holds and $0$ if not.

*Then $t_i \mapsto T$ and $e_i \mapsto E$ on the factors $i$, $i+1$ define a representation $\rho$ of $\mathrm{BMW}_n$ on $(K^N)^{\otimes n}$, with $\delta = \sum_i d_i\,d_{i'}^{-1}$. The operators $\rho(t_i)$ and $\rho(e_i)$ commute with the quantum group, that is, with the operators $x^{(n)}_{ab}$, $x^{(n)}_{ba}$ and $h_{ab}^{\otimes n}$ below for all simple pairs $(a, b)$.*

*The quantum group.* For $\mathfrak{so}(N)$ the simple pairs are the $(a, a+1)$ with $a + 1 \le (a+1)'$ and, for $N = 2m \ge 4$, also $(m-1, m+1)$. For $\mathfrak{sp}(N)$ they are the $(a, a+1)$ with $a < a'$. Let $h_{ab}$ be diagonal, with $h_{ab}\,v_a = s\,v_a$, $h_{ab}\,v_b = s^{-1} v_b$, $h_{ab}\,v_{a'} = s^{-1} v_{a'}$, $h_{ab}\,v_{b'} = s\,v_{b'}$, where the factors are multiplied if two of these vectors are equal, and $h_{ab}\,v_i = v_i$ for the others. Let $x_{ab}$ map $v_a$ to $v_b$ and, if $b \ne a'$, subtract from this the map $v_{b'} \mapsto v_{a'}$. All other basis vectors go to zero, and $x_{ba}$ is defined in the same way with $a$ and $b$ exchanged. On $n$ factors let
$$
  x^{(n)} = \sum_{j=1}^{n} h_{ab}^{\otimes (j-1)} \otimes x \otimes (h_{ab}^{-1})^{\otimes (n-j)} , \qquad x = x_{ab} \ \text{or}\ x_{ba} .
$$
For $\mathfrak{so}(1)$ and $\mathfrak{so}(2)$ there are no simple pairs, and the statement is empty.

Now let $K$ be a linearly ordered commutative ring, for example $\mathbb{R}$ or a subring of it. Let $p \ge 1$ and $n \ge 2p + 1$. Let $\theta : \mathrm{BMW}_n \to A$ be any homomorphism of $K$-algebras, with the same parameters $z, r, \delta$, such that
$$
  c \cdot \theta(e_1 e_3 \cdots e_{2p-1}) = 0 \ \text{ for } c \in K \quad \text{implies} \quad c = 0 . \tag{1}
$$

1. *If $x \in S_p$ and $\theta(x) = 0$, then $\rho(x) = 0$.*
2. *Let $A$ be an algebra over a commutative $K$-algebra $L$ that is free of finite rank as a $K$-module, and let (1) hold for all $c \in L$. If $x_1, \dots, x_g \in S_p$ and the $\rho(x_i)$ are linearly independent over $K$, then the $\theta(x_i)$ are linearly independent over $L$.*
3. *Let $L$ be as in part 2. Then part 1 also holds over $L$: for the algebra $\mathrm{BMW}_n$ over $L$ and its representation $\rho$, with $s \in K^\times$, and for a homomorphism $\theta$ of $L$-algebras with (1) for all $c \in L$. For example, $K = \mathbb{R}$ and $L = \mathbb{C}$.*

There is no bound on $N$, and $q$ may be the square of any unit of $K$, also $q = 1$. The algebra need not be semisimple. For $N \ge 1$ the representation $\rho$ itself satisfies (1). So among all $\theta$ with (1) it has the largest kernel on $p$ strands. Condition (1) is needed: $t_i \mapsto q$, $e_i \mapsto 0$ defines a homomorphism $\theta$ to $K$, in which $e_1$ is zero, but $\rho(e_1) \ne 0$.

*Example.* For $\mathfrak{so}(1)$ we have $r = 1$ and $\delta = 1$, and $\rho$ maps all $t_i$ and $e_i$ to $1$. So part 1 says: if a polynomial in the $t_i$ and $e_i$ with $i < p$ vanishes in some $\theta$ with (1), then the sum of its coefficients is zero.

**Earlier work.** The representation $\rho$ is the one of \cite{turaev1988} and \cite{wenzl1990}. Generators of its kernel are known: Hu and Xiao found one for the symplectic group \cite{hu-xiao2010}, and Lehrer and Zhang showed over $\mathbb{C}(q)$ that one idempotent generates it, for the quantum orthogonal and symplectic groups \cite{lehrer-zhang2015}. The statement here does not describe the kernel, it only compares it with others. The argument, a positive form and a closure of all strands, is a standard one for link polynomials. We do not know a reference for the statement in this form.
