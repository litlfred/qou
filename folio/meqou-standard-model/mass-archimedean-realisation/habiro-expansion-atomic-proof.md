The idea is that the $q$-Pochhammer symbols form a staircase, $(u;u)_{m+1} = (u;u)_m(1 - u^{m+1})$, so an integer polynomial can be expanded in them by dividing successively by $1 - u, 1 - u^2, 1 - u^3, \ldots$ and keeping the remainder at each stage. Each division takes the remainder as the next coefficient and lowers the degree of the quotient by the degree of the divisor, so the process stops, and the degree bound on the remainders makes the coefficients unique. The general existence of a cyclotomic expansion of the cleared numerator, with no termination claim, is part 2 of the [Habiro completion](#prop:full-pole-structure-mass-trace); nothing below uses it, and the steps below prove existence, termination and the depth bound for the polynomial $p$ directly.

**Step 1: Integrality of $p(u)$**

The Markov trace on the standard Hecke basis has rational
expression in $q$ with cyclotomic denominators: each Markov
factor $z = u/(u^2+1)$ contributes $(u^2+1)^{-k}$, and the
Schur–Weyl decomposition
([Schur–Weyl](#meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition)) expresses
$\mathrm{tr}_M$ via $q$-hook products
$[k]_q = (q^k - q^{-k})/(q - q^{-1})$, also cyclotomic in $u$.
Markov–Jones integrality \cite{jones1987} Thm 3 gives
$\mathrm{tr}_M(T_w, q) \in \mathbb{Z}[u, u^{-1}] \cdot D(u)^{-1}$;
multiplying by $D(u)$ yields a Laurent polynomial in $\mathbb{Z}[u, u^{-1}]$, and multiplying further by a suitable power $u^{e}$ clears its negative powers. Write $p(u) \in \mathbb{Z}[u]$ for the resulting polynomial and $d := \deg p$.

**Step 2: Sequential cyclotomic division**

Define $p_0 := p$ and, for $m \geq 0$,

$$
  a_m(u) \;:=\; p_m(u) \bmod (1 - u^{m+1}),
  \qquad
  p_{m+1}(u) \;:=\; \frac{p_m(u) - a_m(u)}{1 - u^{m+1}}.
$$

The polynomial $1 - u^{m+1}$ is monic (up to sign), so polynomial
division in $\mathbb{Z}[u]$ produces $a_m \in \mathbb{Z}[u]$ of
degree $\leq m$ and a quotient $p_{m+1} \in \mathbb{Z}[u]$. This
gives **integrality** and the **degree bound**.

**Step 3: Termination**

If $\deg p_m \leq m$, then $a_m = p_m$ and $p_{m+1} = 0$, so the
recursion stops. If $\deg p_m > m$, then $\deg(p_m - a_m) = \deg p_m$
because $\deg a_m \leq m$, and therefore
$\deg p_{m+1} = \deg p_m - (m+1)$. Hence, as long as the recursion
runs, $\deg p_m = d - \sum_{k=0}^{m-1}(k+1) = d - \binom{m+1}{2}$,
which is strictly decreasing, and the process terminates after finitely
many steps. The last step $M = m_{\max}$ is reached with $p_M \neq 0$ (for $p \neq 0$), so $\deg p_M = d - \binom{M+1}{2} \geq 0$, which is the bound $M(M+1)/2 \leq d$ of the statement, and hence $M \leq \lceil \sqrt{2d} \rceil$.

**Step 4: Reconstruction and uniqueness**

Unrolling the recursion, $p_m = a_m + (1 - u^{m+1})\,p_{m+1}$ at each stage, so substituting each line into the one before gives
$p(u) = \sum_{m \leq m_{\max}} a_m(u)\,(u; u)_m$. For uniqueness,
suppose two such expansions differ and let $m$ be the smallest index where $a_m \neq a_m'$. Subtracting the expansions, the terms below $m$ cancel, every term above $m$ contains the factor $(u;u)_{m+1} = (u;u)_m(1 - u^{m+1})$, and cancelling the common factor $(u;u)_m$ (a nonzero element of the domain $\mathbb{Z}[u]$) shows that
$a_m - a_m'$ is divisible by $1 - u^{m+1}$, but
$\deg(a_m - a_m') \leq m < m+1 = \deg(1 - u^{m+1})$ — contradiction.

**Examples**

For the smallest atomic braids the algorithm gives:

| Braid | $\deg_u p(u)$ | # Habiro terms | $m_{\max}$ | $\sqrt{2 d}$ bound |
|:------|:-:|:-:|:-:|:-:|
| proton $(Z{=}1, N{=}0)$   | $48$  | $10$ | $9$  | $\lceil \sqrt{96} \rceil = 10$  |
| neutron $(Z{=}0, N{=}1)$  | $40$  | $9$  | $8$  | $\lceil \sqrt{80} \rceil = 9$   |
| deuteron $(Z{=}1, N{=}1)$ | $104$ | $14$ | $13$ | $\lceil \sqrt{208} \rceil = 15$ |

In these examples the number of Habiro terms is within one of the Step-3 bound,
consistent with the cyclotomic structure of $p(u)$ inherited from
Markov–Jones integrality.

These finite Habiro expansions realise the cleared atomic-braid
Markov trace $p(u)$ (not the trace itself) as **finitely-supported** elements of the Habiro ring
predicted by ([Habiro ring](#meqou-geometry-and-mass:def:habiro-ring), item 1); the
infinite-support case is reserved for the colored-Jones
Volume-Conjecture limit ([Kashaev volume density](#rem:kashaev-volume-density)). $\square$
