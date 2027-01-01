Write $\zeta = \zeta_K = e^{2\pi i/K}$ and let $\chi$ be a non-trivial character mod the prime $K$. The whole argument rests on one finite fact: the function $a \mapsto \chi(a)$ on $\mathbb{Z}/K$ has Fourier coefficients that are multiples of the single Gauss sum $G(\chi)$.

*The finite step.* For $m$ prime to $K$, the map $a \mapsto b = am$ permutes the non-zero residues, and $\chi(a) = \chi(b)\,\overline{\chi}(m)$, so
$$
  \sum_{a = 1}^{K - 1} \chi(a)\,\zeta^{am} \;=\; \overline{\chi}(m) \sum_{b = 1}^{K - 1} \chi(b)\,\zeta^{b} \;=\; \overline{\chi}(m)\,G(\chi).
$$
For $K \mid m$ every $\zeta^{am}$ is $1$ and the sum is $\sum_a \chi(a) = 0$, because $\chi$ is non-trivial; since $\overline{\chi}(m) = 0$ there too, the formula $\sum_a \chi(a)\zeta^{am} = \overline{\chi}(m)\,G(\chi)$ holds for every $m \geq 1$.

*Summing against $m^{-n}$.* For $n \geq 2$ the series $\mathrm{Li}_n(\zeta^a) = \sum_{m \geq 1} \zeta^{am}/m^n$ converge absolutely, so the finite sum over $a$ can be taken inside the sum over $m$:
$$
  \sum_{a = 1}^{K - 1} \chi(a)\,\mathrm{Li}_n(\zeta^a)
  \;=\; \sum_{m \geq 1} \frac{1}{m^n} \sum_{a} \chi(a)\,\zeta^{am}
  \;=\; G(\chi) \sum_{m \geq 1} \frac{\overline{\chi}(m)}{m^n}
  \;=\; G(\chi)\,L(\overline{\chi}, n).
$$

*The parity split.* Write $\mathrm{Li}_n(\zeta^a) = C_n(a) + i\,S_n(a)$ with $C_n(a) = \sum_m \cos(2\pi am/K)/m^n$ and $S_n(a) = \sum_m \sin(2\pi am/K)/m^n$. Replacing $a$ by $K - a$ fixes $C_n$ and changes the sign of $S_n$, while it multiplies $\chi(a)$ by $\chi(-1)$. So if $\chi$ is even, $\sum_a \chi(a) S_n(a) = 0$, and if $\chi$ is odd, $\sum_a \chi(a) C_n(a) = 0$. For odd $n$ the Clausen function is $C_n$ and the matching characters are even: the left side above is $\sum_a \chi(a)\mathrm{Cl}_n(2\pi a/K)$, which gives the displayed formula with $\varepsilon_n = 1$. For even $n$ the Clausen function is $S_n$ and the matching characters are odd: the left side is $i\sum_a \chi(a)\mathrm{Cl}_n(2\pi a/K)$, which gives the formula with $\varepsilon_n = i$. For a character of the other parity the same symmetry makes $\sum_a \chi(a)\mathrm{Cl}_n(2\pi a/K)$ vanish, which is why such characters do not appear.

*Inversion.* The trivial character contributes $\sum_{a = 1}^{K - 1}\mathrm{Li}_n(\zeta^a) = \sum_m m^{-n}\bigl(\sum_{a = 0}^{K - 1}\zeta^{am} - 1\bigr) = K \cdot K^{-n}\zeta(n) - \zeta(n) = (K^{1 - n} - 1)\,\zeta(n)$, a real number; its real part is the cosine sum (odd $n$) and its imaginary part, the sine sum (even $n$), is $0$. Character orthogonality, $\sum_\chi \overline{\chi}(a)\chi(b) = (K - 1)\,\delta_{ab}$ for $a, b$ prime to $K$, then recovers each value from its character sums:
$$
  \mathrm{Cl}_n(2\pi a/K) \;=\; \frac{1}{K - 1}\sum_{\chi} \overline{\chi}(a) \sum_{b} \chi(b)\,\mathrm{Cl}_n(2\pi b/K),
$$
and inserting the three cases (trivial $\chi$; non-trivial $\chi$ of matching parity, where the inner sum is $G(\chi)L(\overline{\chi}, n)/\varepsilon_n$; the other parity, where it is $0$) gives the inversion formula. Both directions have coefficients in $F_{K,n} = \mathbb{Q}(\zeta_{K(K-1)}, \varepsilon_n)$. The character values are $(K-1)$-th roots of unity, so $G(\chi) = \sum_a \chi(a)\zeta_K^a$ lies in $\mathbb{Q}(\zeta_K, \zeta_{K-1})$, which is $\mathbb{Q}(\zeta_{K(K-1)})$ because $K$ and $K - 1$ are coprime; $G(\chi)$ is non-zero (indeed $|G(\chi)|^2 = K$), so $\varepsilon_n/G(\chi)$ and $G(\chi)/\varepsilon_n$ both lie in $F_{K,n}$, as do $1/(K-1)$ and $K^{1-n} - 1 \neq 0$. Hence each family is an $F_{K,n}$-linear combination of the other and the two span the same $F_{K,n}$-linear space. The smaller field $\mathbb{Q}(\zeta_K)$ does not suffice in general: for the quartic character $\chi$ mod $5$ with $\chi(2) = i$, the automorphism of $\mathbb{Q}(\zeta_{20})$ that fixes $\zeta_5$ and sends $i \mapsto -i$ sends $G(\chi)$ to $G(\overline{\chi}) \neq G(\chi)$, so $G(\chi) \notin \mathbb{Q}(\zeta_5)$; and for even $n$ the constant $\varepsilon_n = i$ is needed, since at $K = 3$, $n = 2$ the coefficient $\varepsilon_2/G(\chi) = 1/\sqrt{3}$ does not lie in $\mathbb{Q}(\zeta_6) = \mathbb{Q}(\sqrt{-3})$.

*The $K = 5$ instance.* The quadratic character $\left(\tfrac{\cdot}{5}\right)$ is real and even with $G = \sqrt{5}$, and since $\mathrm{Cl}_3$ is a cosine sum, $\mathrm{Cl}_3(2\pi a/5) = \mathrm{Cl}_3(2\pi(5 - a)/5)$. The character sum is therefore $2\bigl(\mathrm{Cl}_3(2\pi/5) - \mathrm{Cl}_3(4\pi/5)\bigr) = \sqrt{5}\,L\bigl(\left(\tfrac{\cdot}{5}\right), 3\bigr)$.

*The $\beta(3)$ corollary.* [General Jonquière Tate-rationality](#meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality) at $(n, K) = (3, 4)$ gives $\mathrm{Im}\,\mathrm{Li}_3(\zeta_4) = (K - 1)(K - 2)\pi^3/(3K^3) = 3 \cdot 2 \cdot \pi^3/(3 \cdot 64) = \pi^3/32$. Since $\zeta_4 = i$, the sine $\sin(m\pi/2)$ is $0$ at even $m$ and $(-1)^k$ at $m = 2k + 1$, so $\mathrm{Im}\,\mathrm{Li}_3(i) = \sum_{k \geq 0} (-1)^k/(2k + 1)^3 = L(\chi_4, 3) = \beta(3)$.
