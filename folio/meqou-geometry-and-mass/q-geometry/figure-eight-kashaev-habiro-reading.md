*Let $N \ge 1$ and $\zeta_N = e^{2\pi i/N}$. Let
$F_{4_1} = \sum_{k \ge 0} (q;q)_k\,(q^{-1};q^{-1})_k$ be the figure-eight element of the
[Habiro ring](#def:habiro-ring), whose variable $q = v^2$ is the square of the strand parameter $v$ (the $q$ of [the Borromean coloured Jones formula](#thm:borromean-n-dim-jones), with $[2] = v + v^{-1}$), and define $\langle 4_1 \rangle_N$ as the real part of its
value at $\zeta_N$. Then*

$$
\langle 4_1 \rangle_N \;=\; \sum_{k=0}^{N-1} \;\prod_{j=1}^{k} \bigl(2 - 2\cos(2\pi j/N)\bigr),
$$

*every term of the sum is non-negative, and $\langle 4_1 \rangle_N \ge 1$. In particular
$\langle 4_1 \rangle_N > 0$, so $\log \langle 4_1 \rangle_N$ is defined and non-negative.*

*Proof.* At a primitive $N$-th :refterm[root of unity]{#meqou-annexes:root-of-unity} the Habiro series terminates, because
$(\zeta_N;\zeta_N)_k = 0$ for $k \ge N$. Each factor of a surviving term is

$$
(1 - \zeta_N^{-j})(1 - \zeta_N^{\,j}) \;=\; 2 - (\zeta_N^{\,j} + \zeta_N^{-j}) \;=\; 2 - 2\cos(2\pi j/N),
$$

which gives the displayed sum, and the value is real. Each factor is non-negative since
$\cos \le 1$. The $k = 0$ term is the empty product $1$, and the other terms are
non-negative, so the sum is at least $1$. $\square$

The only analytic input is $\zeta_N^{\,j} + \zeta_N^{-j} = 2\cos(2\pi j/N)$. Truncation at
$\zeta_N$, bar invariance and the expansion at $q = 1 + h$ are statements about the Habiro
element and need no embedding into $\mathbb{C}$. The same file fixes the exact volume constant
$\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ used as the limit in
[the volume conjecture for $4_1$](#thm:figure-eight-borromean-volume-conjecture).

The normalised coloured Jones :refterm[polynomial]{#meqou-annexes:polynomial} of $4_1$ at $\zeta_N$ is $\langle 4_1 \rangle_N$: this is the case $p = -1$ of
[the formula for twist knots](#thm:coloured-jones-twist-knots), written in the strand parameter, at $v = e^{\pi i/N}$ (so $q = v^2 = \zeta_N$), where
$\{k\} = v^k - v^{-k}$ and $\{N+j\}\{N-j\} = -\{j\}^2 = 2 - 2\cos(2\pi j/N)$. That Kashaev's invariant has the same value is
Kashaev's formula \cite{kashaev1997} and the theorem of Murakami and Murakami
\cite{murakami-murakami2001}.
