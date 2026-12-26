Let $q \in \mathbb{C}$, and write $[n]_q = 1 + q + \cdots + q^{n-1}$, $[n]_q! = [1]_q \cdots [n]_q$ and
$(q;q)_\infty = \prod_{k \geq 1} (1 - q^k)$. When no $[n]_q$ with $n \geq 1$ is zero, that is when $q$ is not a root of unity
other than $1$, let $\rho(q) \in [0, \infty]$ be the radius of convergence of
$\exp_q(x) = \sum_{n \geq 0} x^n / [n]_q!$.

1. *If $\lvert q \rvert > 1$, then $\rho(q) = \infty$, and $\exp_q$ has order $0$: for every $\varepsilon > 0$ there is $C$ with*
   $$
     \sum_{n \geq 0} \Bigl\lvert \frac{x^n}{[n]_q!} \Bigr\rvert \;\leq\; C\, e^{\lvert x \rvert^{\varepsilon}}
     \qquad (x \in \mathbb{C}).
   $$
2. *If $\lvert q \rvert < 1$, then $\rho(q) = \lvert 1 - q \rvert^{-1}$. Moreover $(q;q)_\infty \neq 0$ and
   $(1-q)^n\, [n]_q! = (q;q)_\infty + O(q^n)$.*
3. *If $\lvert q \rvert = 1$ and $q$ is not a root of unity, then*
   $$
     \rho(q) \;=\; \frac{1}{\lvert 1 - q \rvert}\; \liminf_{n \to \infty}\, \lvert 1 - q^n \rvert^{1/n}
     \;\leq\; \frac{1}{\lvert 1 - q \rvert} .
   $$
4. *Let $q = e^{2\pi i \theta}$. If $\theta$ is Diophantine, that is if there are $c > 0$ and $\tau$ with
   $\lvert n\theta - m \rvert \geq c\, n^{-\tau}$ for all integers $n \geq 1$ and $m$, then
   $\rho(q) = \lvert 1 - q \rvert^{-1}$. On the other hand, the irrational $\theta$ with $\rho(q) = 0$ are dense in
   $\mathbb{R}$.*
5. *For $q \neq 0$, $[n]_q! = q^{\binom n2}\, [n]_{q^{-1}}!$. For real $q \to \infty$, $[n]_q! \sim q^{\binom n2}$ for each $n$.
   At $q = 1$, $[n]_1! = n!$ and $\exp_1 = \exp$.*

So on the unit circle convergence depends on how well $\theta$ is approximated by rational numbers, not only on whether
it is irrational.
