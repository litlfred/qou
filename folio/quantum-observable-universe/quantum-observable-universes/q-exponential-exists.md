Let $R$ be a commutative ring and $q \in R$ a unit, with symmetric Jackson integers $[n]_q = q^{n-1} + q^{n-3} + \cdots + q^{1-n}$, factorials $[n]_q! = [n]_q [n-1]_q \cdots [1]_q$, and $q$-binomials $\binom{a+b}{a}_q$ given by the $q$-Pascal rule. On the power series ring $R[[x]]$ let $D_q x^{n+1} = [n+1]_q\, x^n$ be the Jackson derivative, $\epsilon(f) = f(0)$ the counit, and $\Delta_q(x^n) = \sum_{k} \binom{n}{k}_q\, x^k \otimes x^{n-k}$ the $q$-shuffle coproduct. Suppose every $[n]_q$, $n \geq 1$, is a unit in $R$, and put

$$
  \exp_q = \sum_{n \geq 0} \frac{x^n}{[n]_q!} \in R[[x]] .
$$

Then

1. $D_q \exp_q = \exp_q$ and $\epsilon(\exp_q) = 1$;
2. $\exp_q$ is grouplike, $\Delta_q(\exp_q) = \exp_q \otimes \exp_q$: for all $a, b \geq 0$ the coefficient of $x^a \otimes x^b$ on the left, $\binom{a+b}{a}_q / [a+b]_q!$, equals the coefficient on the right, $1/([a]_q!\,[b]_q!)$;
3. $\exp_q$ is the only $f \in R[[x]]$ with $D_q f = f$ and $\epsilon(f) = 1$.

**Remark.** The following is not part of the proved statement. In a general $q$-shuffle Hopf algebra $\mathcal{H}_q$, the [$q$-exponential](#def:q-exponential) is the grouplike fixed by $D_q$ with counit $1$; uniqueness there is the [conditional uniqueness](#prop:q-exponential-unique), which rests on flow rigidity. The hypothesis that every $[n]_q$ is a unit is what the base ring must supply: over a field $K$ the identity $(q^2 - 1)\,q^{n-1}[n]_q = q^{2n} - 1$ shows that, when $q^2 \neq 1$, the first $[n]_q$ to vanish is at $n = N$, the multiplicative order of $q^2$ (if it is finite), while for $q = \pm 1$ one has $[n]_q = (\pm 1)^{n-1} n$, which first vanishes at $n = N = \operatorname{char} K$ (if it is positive). So over $\mathbb{C}$ the hypothesis holds exactly when $q = \pm 1$ or $q$ is not a root of unity, and over $\mathbb{F}_p$ it always fails, at $N = p$ when $q = \pm 1$ and at the order of $q^2$ otherwise; there only the series truncated at $x^N = 0$ is available.
