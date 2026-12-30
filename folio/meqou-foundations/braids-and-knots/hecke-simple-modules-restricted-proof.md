The idea is to compute the form on $S^\lambda$ with words. There $x_\lambda$ becomes one explicit vector $\zeta$, and the form becomes a sum over words that can be split letter by letter.

**The action on words.** Let $W$ be the $R$-module of functions $u$ on the words of length $n$ in the letters $0, 1, 2, \ldots$ The algebra $H_n$ acts on $W$: at a word with the letters $a, b$ in positions $i, i+1$,

$$
(T_i u)(ab) = \begin{cases} -u(aa) & a = b,\\ (q-1)\,u(ab) + u(ba) & a < b,\\ q\,u(ba) & a > b. \end{cases}
$$

The relations are checked on two and three neighbouring letters. The $T_i$ are self-adjoint for the form $\langle u, v\rangle = \sum_w g(w)\,u(w)\,v(w)$, where $g(w)$ is $q$ to the number of pairs $j < k$ with $w_j \leq w_k$. So $\langle hu, v\rangle = \langle u, h^* v\rangle$.

Cut a word into blocks of lengths $\lambda_1, \lambda_2, \ldots$, its rows. Let $w_\lambda$ be the word with the rows $\lambda_1 - 1, \ldots, 1, 0$; $\lambda_2 - 1, \ldots, 1, 0$; and so on. Let $\zeta$ be the function that is $1$ at the words whose $j$-th row is a rearrangement of $0, \ldots, \lambda_j - 1$ for every $j$, and $0$ at the others.

**The form on $S^\lambda$ is the form on words.** Let $\delta$ be the function that is $1$ at $w_\lambda$ and $0$ elsewhere. For $v$ in the row stabiliser, $T_v\delta$ is $1$ at one rearranged word and $0$ elsewhere, because each step of a reduced word exchanges two letters of a row that still stand in descending order. The sum over $v$ gives $x_\lambda\delta = \zeta$.

If $i, i+1$ lie in one row of $\mu$, pairing $v$ with $v s_i$ gives $x_\mu = (1 + T_i)\,y$ for some $y$. A function $(1 + T_i)u$ is symmetric in the letters at $i, i+1$, and it is $0$ when they are equal. This holds in every ring, also when $1 + q$ is a zero divisor. So $x_\mu u$ is $0$ at every word that has a repeated letter in a row of $\mu$. Now let $w$ be a rearrangement of $w_\lambda$ in which each row of $\mu$ has distinct letters. The first row of $\mu$ has at most $\lambda_1$ letters, since only $\lambda_1$ letters occur. If it has exactly $\lambda_1$, remove it and repeat the argument with $\lambda_2, \lambda_3, \ldots$ So $\mu$ is not lexicographically larger than $\lambda$. Hence $H^{>\lambda}$ kills the rearrangements of $w_\lambda$. Apply $x_\lambda h x_\lambda \equiv \kappa\, x_\lambda$ to $\delta$ and evaluate at $w_\lambda$, where $\zeta$ is $1$:

$$
g(w_\lambda)\,\kappa = g(w_\lambda)\,(x_\lambda h\zeta)(w_\lambda) = \langle x_\lambda h \zeta, \delta\rangle = \langle h\zeta, x_\lambda\delta\rangle = \langle h\zeta, \zeta\rangle .
$$

Since $g(w_\lambda)$ is a power of $q$, the values of the form on $S^\lambda$ are the elements $\langle h\zeta, \zeta\rangle$, up to this unit.

**Item 1.** For a letter $b$ let $E_b$ and $F_b$ be the operators on $W$ that replace one letter $b+1$ by $b$, respectively one letter $b$ by $b+1$, summed over the places with suitable signs and powers of $q$. They commute with $H_n$ and are adjoint to each other. They come from the quantum group that commutes with the Hecke algebra on words.

Let $c = \lambda_{i+1}$ and $c + m \leq \lambda_i$. Each row then contains all of the letters $c, \ldots, c+m-1$ or none of them. For $b, b+1$ among them, $E_b\zeta = 0 = F_b\zeta$: in a row that contains both letters, the replacement produces the same word with a repeated letter from two places, with opposite signs. Hence $u = h\zeta$ satisfies $F_b u = 0$ too.

Split $\langle u, \zeta\rangle$ by the first letter of the word. Let $B_b$ be the part with first letter $b$. The equations $E_b\zeta = 0$ and $F_b u = 0$ and the adjunction give $B_b = q\,B_{b+1}$. So the parts for the $m$ letters add up to $(1 + q + \cdots + q^{m-1})\,B_{c+m-1} = [m]\,B_{c+m-1} = 0$. For any other first letter, remove it: the shorter functions satisfy the same equations, and induction on the length applies. The induction ends at words with none of the $m$ letters, where $u$ is $0$, since $u$ is supported on the rearrangements of $w_\lambda$. So $\langle h\zeta, \zeta\rangle = 0$ for all $h$.

**Item 2.** Move the last $\lambda_{j+1}$ letters of each row $j$ to the right, past the letters of the later rows, so that they form rows of lengths $\lambda_2, \lambda_3, \ldots$ after a front of $\lambda_1$ letters. This is a product $h_1$ of generators. By the braid relations $h_1\zeta$ is again of the form $(1 + T_i)y$ inside each new row, so it is symmetric there and $0$ at repeated letters.

Which words matter? Pair $h_1\zeta$ with a function supported on the rearrangements that occur for $\lambda' = (\lambda_2, \lambda_3, \ldots)$. In such a word the rows after the front have distinct letters. The sum of all letters is then at least that of $w_{\lambda'}$, with equality only if the $j$-th of these rows is a rearrangement of $0, \ldots, \lambda_{j+1} - 1$. Since the sum is fixed, only these words count, and by symmetry it is enough to look at $w_{\lambda'}$ itself. There a letter $x$ that crosses the block $b-1, \ldots, 0$ contributes the unit $-q^x$ if $x < b$ and $q^b$ if $x \geq b$. No other terms survive, because each of them has a repeated letter in a row. So at a word with front $f$ followed by $w_{\lambda'}$, the value of $h_1\zeta$ is a fixed unit times $\varphi(f)$. Here $\varphi(f) = 1$ if $f$ is a rearrangement of $\lambda_2, \ldots, \lambda_1 - 1$, followed by a rearrangement of $\lambda_3, \ldots, \lambda_2 - 1$, and so on, and $\varphi(f) = 0$ otherwise.

Let $h'$ be the product already found for $\lambda'$, acting on the rows after the front, and put $h = h'h_1$. The sum over the front separates, and

$$
\langle h\zeta, \zeta\rangle = (\text{unit}) \cdot \prod_{j} [\lambda_j - \lambda_{j+1}]! \cdot \langle h'\zeta', \zeta'\rangle , \qquad [z]! = [1][2]\cdots[z],
$$

because the sum of $g$ over the rearrangements of $z$ distinct letters is $[z]!$. By induction on the number of rows the value is a unit when the $[m]$ with $m \leq \lambda_j - \lambda_{j+1}$ are units.

**Item 3.** Let $R$ be a field. By items 1 and 2, $D^\lambda \neq 0$ exactly when $\lambda$ is restricted for $q$. If a submodule $M$ of $S^\lambda$ contains $x$ with $\langle y, x\rangle \neq 0$ for some $y = b x_\lambda$, then for each $a$ the element $a x_\lambda b^*$ sends $x$ to $\langle y, x\rangle\, a x_\lambda$, so $M = S^\lambda$. Hence every proper submodule lies in the radical, and $D^\lambda$ is simple or zero.

If $D^\lambda \cong D^\mu \neq 0$ and $\lambda$ is lexicographically larger than $\mu$, then $x_\lambda$ lies in $H^{>\mu}$ and kills $D^\mu$. But a suitable $a x_\lambda b^*$ fixes a non-zero vector of $D^\lambda$. So $\lambda = \mu$.

Let $L$ be a simple module, and take $\lambda$ lexicographically largest with $x_\lambda L \neq 0$. One exists because the Murphy basis spans $1$. Pick $v$ with $x_\lambda v \neq 0$. Since $L$ is simple, $v = a x_\lambda v$ for some $a$. Then $x_\lambda v = x_\lambda a x_\lambda v = \kappa\, x_\lambda v$ with $\kappa$ a value of the form, so $\kappa \neq 0$. The map $h x_\lambda \mapsto h x_\lambda v$ sends $S^\lambda$ onto $L$, its kernel is a maximal submodule, and this is $\operatorname{rad} S^\lambda$. So $L \cong D^\lambda$.

**Item 4.** Let $L$ be a simple $H_n(R, q)$-module and $\mathfrak{m}$ the ideal of the scalars that kill $L$. By [the standard basis](#prop:hecke-standard-basis), $H_n$ is finitely generated over $R$, and so is $L$. If $r \in R$ is not in $\mathfrak{m}$, then $rL$ is a non-zero submodule, so $rL = L$, and Nakayama's lemma, also named after Krull and Azumaya \cite{azumaya1951}, gives $t \in \mathfrak{m}$ with $t - 1 \in rR$. So $\mathfrak{m} + rR = R$, and $\mathfrak{m}$ is maximal. The kernel of $H_n(R, q) \to H_n(R/\mathfrak{m}, q)$ is $\mathfrak{m}H_n$, again by the standard basis, and it kills $L$. So $L$ is a simple module over $H_n(R/\mathfrak{m}, q)$, and item 3 gives $\lambda$. Conversely $D^\lambda$ over $R/\mathfrak{m}$ stays simple over $H_n(R, q)$, because the map between the algebras is onto. The module determines $\mathfrak{m}$ as the scalars that kill it, and then $\lambda$ by item 3.

**The number $e$.** The least $m$ with $[m] = 0$ is found from $(q - 1)[m] = q^m - 1$. In a field with $q \
eq 1$ this says that $[m] = 0$ exactly when $q^m = 1$, so the least $m \geq 1$ is the order of $q$. For $q = 1$ one has $[m] = m$, and the least $m$ is the characteristic. The partitions of $4$ are $(4)$, $(3,1)$, $(2,2)$, $(2,1,1)$ and $(1^4)$; only in the last two is every difference $\lambda_i - \lambda_{i+1}$ below $2$, where $\lambda_i = 0$ after the last part. $\blacksquare$
