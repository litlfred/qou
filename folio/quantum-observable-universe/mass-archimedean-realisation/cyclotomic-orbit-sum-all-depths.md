*Let $R$ be an integral domain containing $\mathbb{Q}$, let $N \ge 2$, and let $\zeta \in R$ be a primitive $N$-th root of unity. Call an $R$-linear map $E$ from sequences $f \colon \mathbb{N} \to R$ to $R$ an **$N$-dilation-invariant linear evaluation** if $E(f) = E(\tilde f)$ whenever $f(0) = 0$, where $\tilde f(m) = f(m/N)$ for $N \mid m$ and $\tilde f(m) = 0$ otherwise. For $n \ge 2$ put*

$$
  c_n(\xi, m) =
  \begin{cases}
    \tfrac12\bigl(\xi^{m} + \xi^{-m}\bigr) & \text{$n$ odd}, \\[2pt]
    \tfrac12\bigl(\xi^{m} - \xi^{-m}\bigr) & \text{$n$ even},
  \end{cases}
  \qquad
  G_n(\xi) = E\bigl(m \mapsto c_n(\xi, m)\, m^{-n}\bigr),
  \qquad
  Z(n) = E\bigl(m \mapsto m^{-n}\bigr),
$$

*with both sequences set to $0$ at $m = 0$. Then for every such $N$, every $N$-dilation-invariant linear evaluation $E$ and every depth $n \geq 2$,*

$$
  \sum_{k = 1}^{N - 1} G_n\bigl(\zeta^{k}\bigr)
  \;=\;
  \begin{cases}
    \bigl(N^{1 - n} - 1\bigr)\, Z(n) & \text{$n$ odd}, \\[4pt]
    0 & \text{$n$ even}.
  \end{cases}
$$

The classical form, $\sum_{k=1}^{N-1} \mathrm{Cl}_n(2\pi k/N) = (N^{1-n} - 1)\,\zeta(n)$ for $n$ odd and $0$ for $n$ even, is the case $R = \mathbb{C}$, $\zeta = e^{2\pi i/N}$, with $E$ the sum of the absolutely convergent series (for even $n$ the kernel is $i \sin$, so $G_n = i\,\mathrm{Cl}_n$); that specialisation to the real series is the step the narrative proof supplies.
