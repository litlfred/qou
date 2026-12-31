The entire $S_N$ power-sum curve tower is controlled by a single cleared integer identity $4\,\mathrm{bringGenus}(N) = (N - 2)!(N^2 - 5N + 2) + 4$ for $N \ge 5$, derived from parity of the canonical-bundle shift $N^2 - 5N + 2$. Once that identity is established, super-factorial growth forces every $N \ge 6$ above genus $49$, isolating $N = 5$ ($g = 4$) as the unique hyperbolic member below $49$, while eliminating $r_i^{N-1}$ between a Bring--Jerrard trinomial and its derivative over $R$ proves unique double-root smoothness without denominators.

For Item 1, writing $N = 2k$ gives $N^2 - 5N + 2 = 2(2k^2 - 5k + 1)$ and writing $N = 2k + 1$ gives $N^2 - 5N + 2 = 2(2k^2 - 3k - 1)$, so $\mathrm{bringAdjunctionShiftTwice}(N) = 2m$ is even for every $N \in \mathbb{N}$. Integer division by $2$ then recovers $m$ without remainder, giving $2\,\mathrm{bringTwoGMinusTwo}(N) = (N - 2)!\cdot 2m = \mathrm{bringDegree}(N)\cdot \mathrm{bringAdjunctionShiftTwice}(N)$. Expanding $(N - 2)(N - 1) - 2N = N^2 - 5N + 2$ in the :refterm[commutative ring]{#commutative-ring} $R$ completes Item 1.

For Item 2, direct finite arithmetic evaluation of $(N - 2)!$, $N^2 - 5N + 2$, and the integer quotients at $N = 3, 4, 5, 6, 7, 8, 9$ yields the seven triples $(1, -2, 0)$, $(2, -2, 0)$, $(6, 6, 4)$, $(24, 96, 49)$, $(120, 960, 481)$, $(720, 9360, 4681)$, and $(5040, 95760, 47881)$.

For Item 3, whenever $N \ge 5$, both $N^2 - 5N + 2 = 2m$ (with $m \ge 1$) and $(N - 2)! = 2q$ (since $2 \le N - 2$) are even and positive, so $\mathrm{bringTwoGMinusTwo}(N) = 2qm$, $\mathrm{bringGenus}(N) = qm + 1$, and multiplying by $4$ gives $4\,\mathrm{bringGenus}(N) = (N - 2)!(N^2 - 5N + 2) + 4$. Applying this identity at $N$ and $N + 1$ using $(N - 1)! = (N - 1)(N - 2)!$ yields

$$
4\bigl(\mathrm{bringGenus}(N + 1) - N\,\mathrm{bringGenus}(N)\bigr) = (N - 2)!(N^2 - N + 2) - 4(N - 1).
$$

For $N \ge 5$, $(N - 2)! \ge 6$ and $N^2 - N + 2 \ge 2N$, so the right-hand side is at least $12N - 4(N - 1) = 8N + 4 > 0$, proving $N\,\mathrm{bringGenus}(N) < \mathrm{bringGenus}(N + 1)$. By induction starting from $\mathrm{bringGenus}(6) = 49$, every $N \ge 6$ satisfies $\mathrm{bringGenus}(N) \ge 49$, while $\mathrm{bringGenus}(5) = 4$ and $\mathrm{bringGenus}(3) = \mathrm{bringGenus}(4) = 0$. Checking $N \in \{3, 4\}$ against $N = 5$ and $N \ge 6$ establishes all three equivalences $0 < \mathrm{bringGenus}(N) \iff 5 \le N$, $2 \le \mathrm{bringGenus}(N) \iff 5 \le N$, and $1 \le \mathrm{bringGenus}(N) \le 48 \iff N = 5$.

For Item 4, since $N \ge 1$, writing $r_i^N = r_i \cdot r_i^{N-1}$ in $R$ and taking the linear combination $N(r_i^N + a r_i + b) - r_i(N r_i^{N-1} + a) = 0$ cancels $N r_i^N$ and leaves $(N - 1) a r_i + N b = 0$ for both $i = 1, 2$. Subtracting the equation for $r_2$ from that for $r_1$ eliminates $N b$ and yields $(N - 1) a (r_1 - r_2) = 0$.

For Item 5, expanding $2(-2) + (2g + 2) = 2g - 2$ holds identically in $R$. For $N \ge 5$, multiplying $4(\mathrm{bringGenus}(N) - 1) = (N - 2)!(N^2 - 5N + 2)$ by $21$ gives $84(\mathrm{bringGenus}(N) - 1) = 21(N - 2)!(N^2 - 5N + 2)$, whereas $N! = N(N - 1)(N - 2)!$. Their difference equals $(N - 2)!\bigl(21(N^2 - 5N + 2) - N(N - 1)\bigr) = (N - 2)!(20N^2 - 104N + 42)$, which is strictly positive for all $N \ge 5$ (at $N = 5$, $20 \cdot 25 - 520 + 42 = 22 > 0$, with positive derivative for $N \ge 5$). Hence $N! < 84(\mathrm{bringGenus}(N) - 1)$.

For Item 6, direct evaluation at $N = 5$ gives $2 \cdot 4 = 8$, $3 \cdot 4 - 3 = 9$, and $5! = 120$. For $N \ge 6$, the bound $\mathrm{bringGenus}(N) \ge 49$ from Item 3 implies $2\,\mathrm{bringGenus}(N) \ge 98$ and $3\,\mathrm{bringGenus}(N) - 3 \ge 144$. Finally, adding $c_{\mathrm{base}}$ to $c_{F,1} < c_{F,2}$ preserves strict inequality in $\mathbb{N}$.
