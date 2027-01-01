*In the quadratic trace ring $\mathbb{Q}[\sqrt{3}]$, define the dimensionless Reidemeister-torsion expansion unit $\widehat{u} = \frac{2}{9}\sqrt{3}$ (corresponding to $u = \frac{2\pi}{3\sqrt{3}}$, so $\widehat{u}^2 = 4/27$ \cite{dimofte-garoufalidis-2013,garoufalidis-zagier2023}). Then:*

1. **Exact rational cumulant factorization and one-loop split.** *For every $1 \le k \le 9$, the normalized figure-eight saddle cumulant $\widehat{\omega}_k$ of [the three-tier saddle theorem](#thm:all-orders-saddle-knot-cuts) factors as $\widehat{\omega}_k = z_k\,\widehat{u}^k$ with positive rational coefficients*
   $$
     (z_1, \dots, z_9) \;=\;
     \left(
       \frac{11}{24},\; \frac{1}{2},\; \frac{1081}{720},\; \frac{49}{8},\; \frac{110011}{3360},\;
       \frac{51973}{240},\; \frac{32729683}{19200},\; \frac{69709147}{4480},\; \frac{860118209659}{5322240}
     \right),
   $$
   *where $z_1 = 11/24$ decomposes as $(-3/4 + 5/6) + (3/2 - 3/8 - 3/4) = 2/24 + 9/24$.*
2. **The $24^k$ denominator law and even-rung factorial integrality.** *Across $1 \le k \le 9$, the reduced denominators of $24^k z_k$ are $(1, 1, 5, 1, 35, 5, 25, 35, 385)$, every one coprime to $6$ (supported only on Bernoulli primes $5, 7, 11$). On the four even rungs $2m \in \{2, 4, 6, 8\}$, $(2m)!\,z_{2m}$ are the positive integers $(1, 147, 155919, 627382323)$.*
3. **Exponential--cumulant bridge.** *Exponentiating $\exp\!\bigl(\sum_{k=1}^9 z_k (24 v)^k\bigr) = \sum_{k=0}^9 \frac{A_k}{B_k}\frac{v^k}{k!}$ via $c_0 = 1$, $c_k = \sum_{j=1}^k j!\binom{k-1}{j-1}(24^j z_j)\,c_{k-j}$ yields in lowest terms the Garoufalidis sequences \cite{garoufalidis2018,zagier2010,bettin-drappeau2019}*
   $$
     (A_0, \dots, A_6) = (1, 11, 697, 724351, 278392949, 244284791741, 1140363907117019),
   $$
   $$
     (A_7, A_8, A_9) = (212114205337147471, 367362844229968131557, 44921192873529779078383921),
   $$
   $$
     (B_0, \dots, B_9) = (1, 1, 1, 5, 5, 7, 35, 5, 5, 275),
   $$
   *with the second-cumulant equivalence $A_2/B_2 = 697 \iff 697 - 11^2 = 24^2 \iff z_2 = 1/2$.*

**Scope.** The asymptotic loop coefficients of $4_1$ and their integer rescaling are due to Zagier \cite{zagier2010}, Dimofte and Garoufalidis \cite{dimofte-garoufalidis-2013}, Garoufalidis \cite{garoufalidis2018}, and Garoufalidis and Zagier \cite{garoufalidis-zagier2023}. What is established here is the exact arithmetic verification in $\mathbb{Q}[\sqrt{3}]$ and $\mathbb{Q}$ through $k = 9$. These arithmetic identities hold at finite truncation order $1 \le k \le 9$; proving $\gcd(\mathrm{den}(24^k z_k), 6) = 1$ or $(2m)!\,z_{2m} \in \mathbb{Z}$ uniformly for all $k \ge 1$ is an all-orders $p$-adic integrality question beyond finite cumulant evaluation.
