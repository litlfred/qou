# The two small lemmas, as text

For the owner's card. Both are already proved in the book, inside later results. Stating them earlier, on their own, removes two references that point forward. The later results stay as they are and cite the new lemma.

## Lemma 1. Normal words are a basis of the Hecke algebra

**Place:** Volume 0, *Braids and Knots*, directly before `prop:hecke-groebner-shirshov-basis`. Today the proof of that proposition takes this fact from a result on nuclei in Volume 2 (`prop:shell-closure-normal-form`, parts 1 and 2).

**Label:** `lem:hecke-normal-words-basis`

**Statement**

> *Let $K$ be a commutative ring, $q, q' \in K$ and $m \ge 0$. Let $H$ be the $K$-algebra with generators $\sigma_1, \dots, \sigma_m$, the braid relations and $\sigma_i^2 = (q - q')\,\sigma_i + q q'$. Call a word in the letters $1, \dots, m$ normal if it contains none of the following as consecutive letters:*
>
> - *a repeated letter $a\,a$;*
> - *a drop by two or more, $a\,b$ with $b + 1 < a$;*
> - *a run that descends by one, followed by its own first letter, $i\,(i-1) \cdots j\,i$ with $j < i$.*
>
> 1. *There are exactly $(m+1)!$ normal words. Sending a normal word to the product of its transpositions $s_i = (i \;\; i+1)$ is a bijection onto $S_{m+1}$.*
> 2. *The products of the $\sigma_i$ along the normal words are a basis of $H$ over $K$.*

**Proof**

> The idea is that a normal word can use its largest letter in only one way. Products of permutations are read from left to right.
>
> *Normal words are products of runs.* Look at the first place where the letter $m$ occurs in a normal word. After it, each letter must be one less than the letter before. Indeed, suppose the run has reached $\ell$ and the next letter is $c$. If $c = \ell$, a letter is repeated. If $c < \ell - 1$, there is a drop by two or more. If $c > \ell$, then $c$ already occurred in the run, and $c\,(c-1) \cdots \ell\,c$ is of the third kind. So the word is a normal word in the letters $1, \dots, m-1$, followed by a run $m\,(m-1) \cdots j$, which may be empty.
>
> Conversely, every such product is normal. A descending run contains none of the three patterns, and neither does the first part. A pattern that meets both parts would contain $m$ and begin with a smaller letter, but each pattern begins with its largest letter.
>
> *Counting.* There are $m + 1$ choices for the last run, its length being $0, 1, \dots, m$. By induction there are $(m+1)!$ normal words.
>
> *Bijection.* The run $m\,(m-1) \cdots j$ multiplies out to the cycle that moves $m + 1$ to $j$ and raises each of $j, \dots, m$ by one. The empty run is the identity. These $m + 1$ permutations send $m + 1$ to different places, so they represent the $m + 1$ cosets of $S_m$ in $S_{m+1}$, each once. By induction every permutation is the product of exactly one normal word.
>
> *Basis.* The word is reduced. A permutation of $1, \dots, m$ followed by a run of length $k$ has $k$ more inversions, so the length of a normal word equals the number of inversions of its permutation. Hence the product of the $\sigma_i$ along the normal word of $w$ is the standard basis element $T_w$, and the $T_w$ are a basis of $H$ ([the standard basis](#prop:hecke-standard-basis)). $\square$

**Source and Lean.** The words are due to Kang, Lee, Lee and Oh (`kangleeleeoh2002`). Lean: `QOU.SchurWeyl.HeckeGS.normalWords_basis_card`, the theorem that the later result already names. It proves both parts over every commutative ring.

## Lemma 2. The finite form of the triple product

**Place:** Volume 1, *Knots and Stokes Data*, directly before `prop:garoufalidis-wheeler-pochhammer-monodromy`. Today the proof of that result takes this identity from a result on masses in Volume 2 (`thm:mtower-jacobi-triple-product-rothe`, part 1, second formula).

**Label:** `lem:finite-bilateral-rothe`

**Statement**

> *Let $R$ be a commutative ring, $p \in R$ and $N \ge 0$. In the ring of Laurent polynomials $R[t, t^{-1}]$,*
> $$
>   \prod_{m=0}^{N-1} (1 - p^{m+1} t)(1 - p^m t^{-1}) = \sum_{r=0}^{2N} (-1)^{r + N}\, p^{\binom{r - N + 1}{2}} \begin{bmatrix} 2N \\ r \end{bmatrix}_p t^{\,r - N} .
> $$

The exponent $\binom{k+1}{2} = k(k+1)/2$ is a whole number $\ge 0$ for every integer $k$.

**Proof**

> The idea is that both halves of the product are one product of $2N$ factors, read from its middle.
>
> *One-sided identity.* For $a, b$ in a commutative ring and $M \ge 0$,
> $$
>   \prod_{j=0}^{M-1} (a + p^j b) = \sum_{r=0}^{M} p^{\binom r2} \begin{bmatrix} M \\ r \end{bmatrix}_p a^{M-r}\, b^r .
> $$
> This is by induction on $M$. Split off the factor $a + b$ with $j = 0$. The other $M - 1$ factors are the same product with $p\,b$ in place of $b$. The coefficients combine by the Pascal rule $\begin{bmatrix} M \\ r \end{bmatrix}_p = \begin{bmatrix} M-1 \\ r-1 \end{bmatrix}_p + p^r \begin{bmatrix} M-1 \\ r \end{bmatrix}_p$ and $\binom{r-1}{2} + (r-1) = \binom r2$.
>
> *Reading from the middle.* It is enough to prove the identity over $\mathbb{Z}[p]$ with $p$ a variable, because both sides are then carried to $R$ by a ring homomorphism. Take $M = 2N$, $a = p^N$ and $b = -p\,t$. The factors with $j = N + i$ are $p^N (1 - p^{i+1} t)$. The factors with $j = N - 1 - m$ are $p^{N-m}(p^m - t) = -p^{N-m}\,t\,(1 - p^m t^{-1})$. So the product is $(-1)^N p^{N^2 + N(N+1)/2}\, t^N$ times the left side of the lemma.
>
> The sum is $\sum_r (-1)^r p^{\binom r2 + N(2N-r) + r} \begin{bmatrix} 2N \\ r \end{bmatrix}_p t^r$. A power of $p$ is not a zero divisor here, so it can be cancelled, and
> $$
>   \tbinom r2 + N(2N - r) + r - N^2 - \tfrac{N(N+1)}{2} = \tbinom{r - N + 1}{2}
> $$
> gives the stated exponents. $\square$

**Source and Lean.** The identity is classical (`andrews1976`, `gasper-rahman-2004`). Lean: `bilateral_rothe_gw_laurent` in `JacobiTripleProduct`, in the package `MathlibContrib`.

## What changes in the two later proofs

- In the proof of `prop:hecke-groebner-shirshov-basis`, the link on "normal form in the Hecke algebra" goes to Lemma 1.
- In the proof of `prop:garoufalidis-wheeler-pochhammer-monodromy`, the link on the finite identity goes to Lemma 2. The last sentence of Step 4, which only mentions the formal power series version, keeps its link to Volume 2.
