Let the crossings of $N$ strands act on the $N$-th tensor power of a space with $n$ basis vectors. Which combinations of braids act as zero? If $n \ge N$, only zero does. If $n < N$, one element gives all of them: the quantum antisymmetriser of $n + 1$ strands. This holds over every commutative ring and for every unit $q$, also for roots of unity.

*The action.* Let $R$ be a commutative ring and $q \in R^\times$. Let $H_N$ be the Hecke algebra over $R$ on $N \ge 1$ strands, with generators $\sigma_1, \dots, \sigma_{N-1}$, the braid relations and $\sigma_i - \sigma_i^{-1} = q - q^{-1}$. Let $V = R^n$, $n \ge 1$, have the basis $e_1, \dots, e_n$. The generator $\sigma_i$ acts on the factors $i$ and $i+1$ of $V^{\otimes N}$ by
$$
  \sigma\,(e_a \otimes e_b) = \begin{cases}
    q\; e_a \otimes e_a & a = b , \\
    e_b \otimes e_a & a > b , \\
    e_b \otimes e_a + (q - q^{-1})\; e_a \otimes e_b & a < b .
  \end{cases}
$$
Let $\rho_n : H_N \to \mathrm{End}(V^{\otimes N})$ be this representation.

*The elements.* For a permutation $w$ with a reduced word $s_{i_1} \cdots s_{i_l}$ let $T_w = \sigma_{i_1} \cdots \sigma_{i_l}$ and $\ell(w) = l$. For $n < N$ let
$$
  Y_{n+1} = \sum_{w \in \mathfrak{S}_{n+1}} (-q^{-1})^{\ell(w)}\,T_w ,
$$
where $\mathfrak{S}_{n+1}$ permutes the first $n + 1$ strands. For a partition $\lambda$ of $N$ let $\mathfrak{t}^\lambda$ be the tableau with the numbers $1, \dots, N$ along the rows, let $\mathfrak{S}_\lambda$ be the group of the permutations that preserve its rows, and let $y_\lambda = \sum_{w \in \mathfrak{S}_\lambda} (-q^{-1})^{\ell(w)}\,T_w$. For a standard tableau $\mathfrak{s}$ of the shape $\lambda$ let $d(\mathfrak{s})$ be the permutation that maps the entry of $\mathfrak{t}^\lambda$ in each box to the entry of $\mathfrak{s}$. Put
$$
  m_{\mathfrak{s} \mathfrak{t}} = T_{d(\mathfrak{s})}\; y_\lambda\; T_{d(\mathfrak{t})^{-1}} .
$$
Up to units these are the elements of [Murphy's basis](#prop:murphy-basis) of $H_N$, for the generators $-q^{-1} \sigma_i$ and the parameter $q^{-2}$.

1. *If $n \ge N$, then $\rho_n$ is injective. If $n < N$, then the kernel of $\rho_n$ is the two-sided ideal that $Y_{n+1}$ generates.*
2. *The $m_{\mathfrak{s} \mathfrak{t}}$ of the shapes with more than $n$ columns are an $R$-basis of the kernel. The $\rho_n(m_{\mathfrak{s} \mathfrak{t}})$ of the shapes with at most $n$ columns are an $R$-basis of the image.*

So the rank of the image is $\sum_\lambda f_\lambda^2$ over the partitions $\lambda$ of $N$ with $\lambda_1 \le n$, where $f_\lambda$ is the number of standard tableaux. It depends neither on $R$ nor on $q$. The elements $m_{\mathfrak{s} \mathfrak{t}}$ are defined over $\mathbb{Z}[q, q^{-1}]$, and part 2 holds over every ring. So a homomorphism $R \to S$ carries the kernel and the image over $R$ to those over $S$, for example when $q$ becomes a root of unity.

*Examples.* Let $N \ge 2$. For $n = 1$ we have $Y_2 = 1 - q^{-1} \sigma_1$, and the image is $R$. For $n = N - 1$ the kernel has rank $1$ and is spanned by $Y_N$. For $n = 2$ the image is the Temperley–Lieb algebra with the loop value $q + q^{-1}$, where $q - \sigma_i$ is the cup and cap in the places $i$, $i + 1$, and its rank is a Catalan number. For $n = 2$ and $N = 4$ the ranks of the image and the kernel are $14$ and $10$.

**Earlier work.** The action is Jimbo's \cite{jimbo1986}. Over $\mathbb{Z}[q, q^{-1}]$ both parts are a theorem of Härterich \cite{harterich1999}. We did not read his article. We know the theorem from Bowman, Enyang and Goodman \cite[Theorems A.2 and A.5]{bowman-enyang-goodman2018}, who state it over this ring with a short proof. The proof here works over every commutative ring. We do not know if it is written down elsewhere in this form. With the opposite order of the basis of $V$ the formulas look different, but the content is the same. If the action is twisted by $\sigma_i \mapsto -\sigma_i^{-1}$, the symmetriser takes the place of the antisymmetriser.
