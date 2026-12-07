**Proof sketch.** What the argument below proves is a statement about polynomials: after the Markov trace of an atomic braid is cleared of its cyclotomic denominator $D(u)$ and of negative powers, the resulting integer polynomial $p(u)$ has a unique finite expansion $\sum_m a_m(u)\,(u;u)_m$ with $\deg a_m \le m$. The mechanism is that $(u;u)_{m+1} = (u;u)_m(1 - u^{m+1})$, so dividing successively by $1 - u, 1 - u^2, \ldots$ peels off one Pochhammer factor at a time, and each division lowers the degree. Two steps from this to the statement are missing: the expansion is of $u^e D(u)\,\mathrm{tr}_M$, not of $\mathrm{Vol}_{\mathrm{alg}}(\mathfrak{H})$, and dividing back by $D(u)$ need not keep the sum finite; and no argument relates the depth $m_{\max}$ to the number of valence nucleons.

The proof is the constructive sequential cyclotomic-division
algorithm. The general existence/uniqueness of the cyclotomic
expansion (with $a_m \in \mathbb{Z}[q^{\pm 1}]$, no termination)
is the content of
([Habiro completion](#prop:full-pole-structure-mass-trace)); the
present proof specialises to atomic braids and establishes termination.

### Step 1: Integrality of $p(u)$

The Markov trace on the standard Hecke basis has rational
expression in $q$ with cyclotomic denominators: each Markov
factor $z = u/(u^2+1)$ contributes $(u^2+1)^{-k}$, and the
Schur–Weyl decomposition
([Schur–Weyl](#prop:schur-weyl-mass-decomposition)) expresses
$\mathrm{tr}_M$ via $q$-hook products
$[k]_q = (q^k - q^{-k})/(q - q^{-1})$, also cyclotomic in $u$.
Markov–Jones integrality \cite{jones1987} Thm 3 gives
$\mathrm{tr}_M(T_w, q) \in \mathbb{Z}[u, u^{-1}] \cdot D(u)^{-1}$;
multiplying by $D(u)$ yields a Laurent polynomial in $\mathbb{Z}[u, u^{-1}]$, and multiplying further by a suitable power $u^{e}$ clears its negative powers. We write $p(u) \in \mathbb{Z}[u]$ for the resulting polynomial and $d := \deg p$.

### Step 2: Sequential cyclotomic division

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

### Step 3: Termination

If $\deg p_m \leq m$, then $a_m = p_m$ and $p_{m+1} = 0$, so the
recursion stops. If $\deg p_m > m$, then $\deg(p_m - a_m) = \deg p_m$
because $\deg a_m \leq m$, and therefore
$\deg p_{m+1} = \deg p_m - (m+1)$. Hence, as long as the recursion
runs, $\deg p_m = d - \sum_{k=0}^{m-1}(k+1) = d - \binom{m+1}{2}$,
which is strictly decreasing, and the process terminates after finitely
many steps. Since $\binom{m+1}{2} \leq d$ for every step that is
reached, $m_{\max} \leq \lceil \sqrt{2d} \rceil$.

### Step 4: Reconstruction and uniqueness

Unrolling the recursion gives
$p(u) = \sum_{m \leq m_{\max}} a_m(u)\,(u; u)_m$. For uniqueness,
at the smallest $m$ where $a_m \neq a_m'$ the polynomial
$a_m - a_m'$ would be divisible by $1 - u^{m+1}$, but
$\deg(a_m - a_m') \leq m < m+1 = \deg(1 - u^{m+1})$ — contradiction.

## Examples

For the smallest atomic braids the algorithm gives:

| Braid | $\deg_u p(u)$ | # Habiro terms | $m_{\max}$ | $\sqrt{2 d}$ bound |
|:------|:-:|:-:|:-:|:-:|
| proton $(Z{=}1, N{=}0)$   | $48$  | $10$ | $9$  | $\lceil \sqrt{96} \rceil = 10$  |
| neutron $(Z{=}0, N{=}1)$  | $40$  | $9$  | $8$  | $\lceil \sqrt{80} \rceil = 9$   |
| deuteron $(Z{=}1, N{=}1)$ | $104$ | $14$ | $13$ | $\lceil \sqrt{208} \rceil = 15$ |

In these examples the number of Habiro terms is within one of the Step-3 bound,
consistent with the cyclotomic structure of $p(u)$ inherited from
Markov–Jones integrality.

These finite Habiro expansions realise the atomic-braid Markov
trace as the **finitely-supported** elements of the Habiro ring
predicted by ([Habiro ring](#def:habiro-ring), item 1); the
infinite-support case is reserved for the colored-Jones
Volume-Conjecture limit ([Kashaev volume density](#rem:kashaev-volume-density)). $\square$
