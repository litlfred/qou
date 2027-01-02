We use the model and the first half of the proof of [the formula for torus knots](#prf:rosso-jones-hecke-canonical-bilinear-form). We use its part (iii) up to the comparison of $T_{m+1}$ with $T_m$. It does not use that $r$ and $s$ are coprime. Its identities have coefficients in $\mathbb{Z}[q, q^{-1}]$, so they hold for every unit $q$. For coprime $r$ and $s$ most traces of the weighted rotations are $0$. Here we compute all of them.

**What we take over.** Let $H_r$ be the Hecke algebra over $R$ that is defined by the relations of the $\sigma_i$. It maps to the given algebra, and we write $\mathrm{tr}$ also for the functional on $H_r$ that we get. Let $W$ be the free module with two basis vectors, $0$ and $1$. The algebra $H_r$ acts on $W^{\otimes r}$, which has the words of length $r$ in the letters $0$ and $1$ as a basis. Let $T_m(x)$ be the trace of $x$ on the span of the words with $m$ ones. Then
$$
  [2]^{\,r}\; \mathrm{tr}(x) = \sum_{m=0}^{r} q^{2m - r}\; T_m(x) . \tag{1}
$$
Indeed, $H_{k+1}$ is spanned by $H_k$ and $H_k\,\sigma_k\,H_k$, so the conditions on $\mathrm{tr}$ determine it. The right side, divided by $[2]^{\,r}$, satisfies them too. There are two weighted rotations. Both move the last letter of a word to the front. Let the word have $j$ ones. Then $\rho$ multiplies it by $q^{\,r-j-1}$ if the last letter is $0$, and by $q^{\,j-3}$ if it is $1$. The rotation $\rho'$ multiplies it by $q^{\,r-j-3}$ and by $q^{\,j-1}$. Let $\tau_j = T_j(\rho^s)$ and $\tau'_j = T_j(\rho'^s)$. The result of the first half is $T_{m+1}(\gamma^s) - \tau_{m+1} = T_m(\gamma^s) - \tau'_m$ for $0 \le m < r$, and $T_0(\gamma^s) = \tau_0$. So
$$
  T_m(\gamma^s) = \sum_{j=0}^{m} \tau_j - \sum_{j=0}^{m-1} \tau'_j . \tag{2}
$$

**The traces of the rotations.** Only the words that are fixed by the rotation through $s$ places contribute to $\tau_j$. These are the words with period $d = \gcd(r, s)$, that is, a word of length $d$ repeated $e$ times. If the word of length $d$ has $k$ ones, then $j = k e$. There are $\binom{d}{k}$ such words. So $\tau_j = \tau'_j = 0$ if $e$ does not divide $j$.

Let $j = ke$. In the $s = d f$ steps of $\rho^s$ the last letters run through $f$ periods of the word. So the last letter is $1$ in $fk$ steps and $0$ in $f(d - k)$ steps. Hence
$$
  \tau_{ke} = \binom{d}{k}\; q^{\,f\,((d-k)(r - ke - 1) + k (ke - 3))} = \binom{d}{k}\; q^{\,f A_k} .
$$
In the same way $\tau'_{ke} = \binom{d}{k}\, q^{\,f\,((d-k)(r - ke - 3) + k(ke - 1))}$. Since $r - ke = (d - k)\,e$, this is the formula for $\tau$ with $d - k$ in place of $k$. So
$$
  \tau'_j = \tau_{r-j} \qquad \text{for } 0 \le j \le r . \tag{3}
$$

**The sum.** We put (2) in (1) and collect the terms with $\tau_j$. By (3) each $\tau_j$ occurs in the first sum of (2) for $m \ge j$, and in the second sum for $m > r - j$. So its coefficient is
$$
  \sum_{m=j}^{r} q^{2m-r} - \sum_{m=r-j+1}^{r} q^{2m-r} = [\,r + 1 - 2j\,] . \tag{4}
$$
Indeed, for $2j \le r$ this is $\sum_{m=j}^{r-j} q^{2m-r}$, which has $r + 1 - 2j$ terms, symmetric around the exponent $0$. For $2j = r + 1$ it is $0$. For $2j > r + 1$ it is $-\sum_{m=r-j+1}^{j-1} q^{2m-r} = -[\,2j - r - 1\,]$. With $j = ke$ we get
$$
  [2]^{\,r}\; \mathrm{tr}(\gamma^s) = \sum_{j=0}^{r} [\,r + 1 - 2j\,]\; \tau_j = \sum_{k=0}^{d} \binom{d}{k}\; [\,r + 1 - 2ke\,]\; q^{\,f A_k} .
$$

**The Jones polynomial.** Let $V(\beta) = [2]^{\,r-1}\, q^{-2w}\, \mathrm{tr}(\beta)$ for a braid $\beta$ on $r$ strands, where $w$ is the sum of the exponents. This does not change under conjugation. It does not change if we add the strand $r + 1$ and multiply by $\sigma_r$, because $[2]\, q^{-2}\, q^3 / (q^2 + 1) = 1$. For $\sigma_r^{-1} = \sigma_r - (q - q^{-1})$ the trace is multiplied by $q^3/(q^2+1) - q + q^{-1} = q^{-2}/[2]$, so it does not change either. Hence $V$ is an invariant of the closure, by Markov's theorem, and it is $1$ at the unknot. Let $V_+$, $V_-$ and $V_0$ be the values for links that differ at one crossing, which is positive, negative or smoothed. The relation $\sigma_i - \sigma_i^{-1} = q - q^{-1}$ gives $q^2\, V_+ - q^{-2}\, V_- = (q - q^{-1})\, V_0$. With $t^{1/2} = -q^{-1}$ this is the relation $t^{-1} V_+ - t\, V_- = (t^{1/2} - t^{-1/2})\, V_0$ of the Jones polynomial. The braid $\gamma^s$ has $s (r - 1)$ crossings.

**The remarks.** Let $j = ke \le r/2$. The contents of the partition $(r - j,\, j)$ have the sum $c = \tfrac12 (r - j)(r - j - 1) + \tfrac12 j (j - 3)$. Since $r - j = (d - k)\,e$ and $s/r = f/e$, we get $2 c\,s/r = f A_k$. This expression for $c$ does not change if we replace $j$ by $r + 1 - j$. So for $2j > r + 1$ the exponent is the one of the partition $(j - 1,\, r + 1 - j)$. At $q = 1$ we have $\sum_k \binom{d}{k} (r + 1 - 2ke) = 2^d (r + 1) - 2e \cdot d\,2^{d-1} = 2^d$.

For $e = 1$ the exponents are $A_k = r(r-1) - 2k(r - k + 1)$, and they do not change under $k \mapsto r + 1 - k$. The term with $k > (r+1)/2$ is then the term with $k' = r + 1 - k$, where $1 \le k' \le r/2$, with the coefficient $-\binom{r}{k'-1}$ in place of $\binom{r}{k'}$. For $2k = r + 1$ the term is $0$. This gives the sum for the full twists. For $r = 2$ it is $[3]\,q^{2f} + q^{-2f}$, and for $r = 3$ it is $[4]\,q^{6f} + 2\,[2]$. For $r = 4$, $d = 2$ we have $A_0 = 6$, $A_1 = 0$ and $A_2 = 2$. $\square$
