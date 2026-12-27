The specialisation $q = 1$ deletes no part of the mass tower. The weight spectrum of $\mathrm{End}_{\mathbf{C}}(A_n)$ remains semisimple. Every Plancherel weight $w_\lambda(q) = [n]_q! \,/\, H_q(\lambda)^2$ is strictly positive at $q = 1$ (the classical measure $d_\lambda^2/n!$). The symmetric point loses resolution in two graded ways, collected into a stratification.

**Channel identity.** By channel collapse, the three channel assignments between three-strand blocks $\sigma$, $\sigma^{-1}$, $(\sigma + \sigma^{-1})/2$ coincide at $q = 1$. The distinctions carrying chirality and pairing data are invisible at the symmetric point.

**Accidental degeneracy.** At $n = 6$, the weight tower has six distinct levels for $q \neq 1$ but five at $q = 1$. The conjugate pair $\{(5,1), (2,1^4)\}$ and the pair $\{(3,3), (2,2,2)\}$ land on the common classical value $25/720$. The deformation resolves an accidental coincidence of the symmetric group ($d_{(5,1)} = d_{(3,3)} = 5$) that the classical point cannot see. The splitting reopens at second order. For every $q$ it is

$$
  w_{(3,3)}(q) - w_{(5,1)}(q)
  \;=\; \frac{h^2\,[5]_q}{[2]_q^2\,[3]_q\,[6]_q}, \qquad h = q - q^{-1},
$$

which is bar-invariant, as $w_\lambda(q) = w_\lambda(q^{-1})$ requires, and positive for every $q > 0$ other than $q = 1$. At $q = 1 + \varepsilon$ its leading term is $\tfrac{5}{18}\varepsilon^2$. The identity comes from the hook products $[4][3]^2[2]^2$ and $[6][4][3][2]$ of the two shapes and $[6]^2 - [2]^2[3]^2 = h^2[2][3]^2[4]$.

**The stratification.** Collecting these rates with the gap orders of the linear-vanishing identity gives a uniform picture of the infinitesimal neighbourhood $q = 1 + \varepsilon$:

| order | surviving / reopening structure |
|---|---|
| $\varepsilon^0$ | semisimple tower; classical Plancherel weights; vacuum level |
| $\varepsilon^1$ | physically normalised mass gap $\tfrac{1}{2}q(q-1)(q+1)$; Dirac–Reeb coupling $(1 - q^{-1})$ |
| $\varepsilon^2$ | degeneracy resolution (the $n = 6$ channel splitting between two three-strand blocks, coefficient $5/18$) |
| $\varepsilon^3$ | categorical gap bound $\tfrac{1}{2}(q - q^{-1})(q-1)^2$ |

Every structure survives the limit surreally, as a positive infinitesimal of definite order, while only the standard parts of the gap quantities vanish. The classical point is not an impoverished theory but an unresolved one. This is verified numerically to fifty digits.
