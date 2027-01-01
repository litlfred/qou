Let $R$ be a :refterm[commutative ring]{#commutative-ring}. For each $N \in \mathbb{N}$, define the Bézout degree $\mathrm{bringDegree}(N) := (N - 2)! \in \mathbb{N}$, the doubled canonical-bundle shift $\mathrm{bringAdjunctionShiftTwice}(N) := N^2 - 5N + 2 \in \mathbb{Z}$, the canonical degree $\mathrm{bringTwoGMinusTwo}(N) := \mathrm{bringDegree}(N) \cdot \lfloor \mathrm{bringAdjunctionShiftTwice}(N) / 2 \rfloor \in \mathbb{Z}$, and the adjunction-formula genus $\mathrm{bringGenus}(N) := \max\bigl(0,\, \lfloor \mathrm{bringTwoGMinusTwo}(N) / 2 \rfloor + 1\bigr) \in \mathbb{N}$ (defined directly by this formula to model the complete-intersection genus of the $S_N$-symmetric power-sum tower $B_N \subset \mathbb{P}^{N-1}$ extending :refterm[Bring's surface]{#meqou-foundations:brings-surface} at $N = 5$ \cite{bring1786,klein1884ikosaeder,hurwitz1892,hartshorne-1977,edge1978}; smoothness of $B_N$ and identification of this formula with the geometric genus are classical external inputs rather than claims proved by the arithmetic below). For these defined sequences, all six statements hold:

1. *Cleared canonical-bundle shift parity and canonical-degree identity.* For every $N \in \mathbb{N}$, the integer $\mathrm{bringAdjunctionShiftTwice}(N) = N^2 - 5N + 2$ is even, the cleared canonical-degree identity

   $$
   2\,\mathrm{bringTwoGMinusTwo}(N) = \mathrm{bringDegree}(N)\cdot \mathrm{bringAdjunctionShiftTwice}(N)
   $$

   holds in $\mathbb{Z}$, and over $R$,

   $$
   (N - 2)(N - 1) - 2N = N^2 - 5N + 2.
   $$

2. *Certified tower values for $N = 3, \dots, 9$.* The triple $\bigl(\mathrm{bringDegree}(N),\, \mathrm{bringTwoGMinusTwo}(N),\, \mathrm{bringGenus}(N)\bigr)$ equals $(1, -2, 0)$ at $N = 3$, $(2, -2, 0)$ at $N = 4$, $(6, 6, 4)$ at $N = 5$, $(24, 96, 49)$ at $N = 6$, $(120, 960, 481)$ at $N = 7$, $(720, 9360, 4681)$ at $N = 8$, and $(5040, 95760, 47881)$ at $N = 9$.

3. *Minimal-hyperbolic $N = 5$ uniqueness and super-factorial genus growth.* For every $N \ge 3$,

   $$
   0 < \mathrm{bringGenus}(N) \iff 5 \le N, \qquad 2 \le \mathrm{bringGenus}(N) \iff 5 \le N,
   $$

   and

   $$
   1 \le \mathrm{bringGenus}(N) \le 48 \iff N = 5,
   $$

   so no elliptic ($g = 1$) curve occurs in the tower and $N = 5$ is the unique hyperbolic member with genus below $49$. Moreover, for every $N \ge 5$,

   $$
   N \cdot \mathrm{bringGenus}(N) < \mathrm{bringGenus}(N + 1).
   $$

4. *Bring--Jerrard trinomial double-root elimination identity over $R$.* For every integer $N \ge 1$ and all $a, b, r_1, r_2 \in R$ satisfying $r_1^N + a r_1 + b = 0$, $r_2^N + a r_2 + b = 0$, $N r_1^{N-1} + a = 0$, and $N r_2^{N-1} + a = 0$,

   $$
   (N - 1)\, a\, (r_1 - r_2) = 0.
   $$

5. *One-dimensional hyperelliptic Riemann--Hurwitz contrast and universal Hurwitz ceiling.* For every $g \in R$, the hyperelliptic branched-cover identity $2(-2) + (2g + 2) = 2g - 2$ holds in $R$ (matching [the Riemann--Hurwitz relation](#meqou-foundations:lem:riemann-hurwitz)), while for every $N \ge 5$ the $S_N$ automorphism order satisfies the strict Hurwitz bound

   $$
   N! < 84\,\bigl(\mathrm{bringGenus}(N) - 1\bigr).
   $$

6. *Unified $S_N$ growth versus fixed $N = 5$ base dichotomy.* At $N = 5$, $2\,\mathrm{bringGenus}(5) = 8$, $3\,\mathrm{bringGenus}(5) - 3 = 9$, and $5! = 120$. For every $N \ge 6$, $2\,\mathrm{bringGenus}(N) \ge 98$ and $3\,\mathrm{bringGenus}(N) - 3 \ge 144$. Conversely, for all $c_{\mathrm{base}}, c_{F,1}, c_{F,2} \in \mathbb{N}$ with $c_{F,1} < c_{F,2}$, $c_{\mathrm{base}} + c_{F,1} < c_{\mathrm{base}} + c_{F,2}$.
