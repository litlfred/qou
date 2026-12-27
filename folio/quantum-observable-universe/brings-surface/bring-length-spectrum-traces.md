*Let $\varphi = (1+\sqrt5)/2$, let $A = (-1, \varphi)_{\mathbb{Q}(\sqrt5)}$ be the quaternion algebra with $i^2 = -1$, $j^2 = \varphi$, $k = ij$, and let $\mathcal{O} = \mathbb{Z}[\varphi]\langle e, i, j, k\rangle$ with $e = (1 + i + \varphi j + \varphi k)/2$. Write $\mathrm{nrd}(a + bi + cj + dk) = a^2 + b^2 - \varphi c^2 - \varphi d^2$ for the reduced norm.*

*(T) In any commutative ring, if $2c_4^2 = 1$, $4c_5 = 1 + r$ and $r^2 = 5$, then $16$ times Takeuchi's quantity $c_2^2 + c_4^2 + c_5^2 + 2c_2c_4c_5 - 1$ at $c_2 = 0$ equals $2(r-1)$. In an ordered ring with $r^2 = 5$ and $r > 0$, $r - 1 > 0$ and $-r - 1 < 0$.*

*(C5) If $s^2 = 1$, $r^2 = 5$ and $\gamma = s + r\mu$ has $\mathrm{nrd}\,\gamma = 1$, then $\mathrm{tr}\,\gamma = 2s - 5s\,\mathrm{nrd}\,\mu$.*

*(C2) An element of $\mathcal{O}$ of reduced norm $1$ never has trace $\equiv 1 \pmod 2$.*

*(S) Let $t = m + n\varphi \in \mathbb{Z}[\varphi]$ with conjugate $t' = m + n(1-\varphi)$. If $t > 2$, $|t'| < 2$, $5 \mid n$ and $m \equiv \pm 2 \pmod 5$, then $t = 2 + 5\varphi$, or $t = 3 + 5\varphi$, or $t > 20$.*

*(W) There are norm-one elements $\gamma$ of $\mathcal{O}$, congruent to $\pm 1$ modulo $\sqrt5\,\mathcal{O}$, with traces $\mathrm{tr}\,\gamma = 2 + 5\varphi$ and $-(3 + 5\varphi)$, where $\mathrm{tr}(a + bi + cj + dk) = 2a$.*

*(P) Let $\gamma = \pm 1 + \sqrt5\,\mu$ with $\mu \in \mathcal{O}$ and $\mathrm{nrd}\,\gamma = 1$. Then $\gamma = 1$ or $\gamma = -1$, or $|\mathrm{tr}\,\gamma|$ is $2 + 5\varphi$ or $3 + 5\varphi$ or larger than $20$.*

Takeuchi showed that the triangle group $\Delta(2,4,5)$ is arithmetic [@takeuchi1977]; (T) is the algebraic half of his criterion for that group: applied at $r$ and at the conjugate $-r$, it gives the quantity opposite signs at the two real places of $\mathbb{Q}(\sqrt5)$. Clark and Voight identify its even subgroup with the norm-one group of a maximal order in $A$, and Bring's surface group with the principal congruence subgroup $\{\gamma \in \mathcal{O}^1 : \gamma \equiv \pm 1 \bmod \sqrt5\,\mathcal{O}\}$ [@clark-voight2019], in the form used in [@horie-yamauchi2025, §3]. Both groups are taken modulo $\pm 1$. This identification is cited. Statement (P) is about the group itself: it has no elements of finite order except $\pm 1$, no parabolic elements, and by (W) both of the smallest traces occur. Given that identification, the closed geodesics of Bring's surface are the axes of hyperbolic elements of this group, a geodesic whose element has trace $t$ has length $2\operatorname{arccosh}(|t|/2)$, and (P) and (W) say that the systole is $2\operatorname{arccosh}\bigl((2+5\varphi)/2\bigr)$ and the next length is $2\operatorname{arccosh}\bigl((3+5\varphi)/2\bigr)$. These are the lengths on the geometric side of Selberg's trace formula for Bring's surface; the Laplace eigenvalues on the spectral side are not determined in closed form by them.
