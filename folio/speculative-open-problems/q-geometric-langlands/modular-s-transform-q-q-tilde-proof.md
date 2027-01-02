Write $e(\tau) = e^{2\pi i\tau}$. Then $|e(\tau)| = e^{-2\pi\,\mathrm{Im}\,\tau}$ and $e(\tau + 1) = e(\tau)$.

*Item 1.* The points $\tau = i$ and $\tau = i + 1$ have the same $q$. Their transforms are $i$ and $(-1+i)/2$, with imaginary parts $1$ and $1/2$, so $|\tilde q|$ differs. This excludes $f$. For the second claim, $\mathrm{Im}(-1/\tau) = \mathrm{Im}\,\tau/|\tau|^2 > 0$, so $|\tilde q| < 1 < |q^{-1}|$.

*Item 3.* Put $g(w) = G(e(w))$, which is meromorphic at $w = 0$. Apply the law at $\tau + n$ for natural numbers $n$. The right side contains the same $H(q)$ each time, so
$$
  \Bigl|g\Bigl(\frac{-1}{\tau + n}\Bigr)\Bigr| = |\tau + n|^k\, |H(q)| .
$$
If $g$ vanishes near $0$ outside $0$, this gives $H(q) = 0$ for every $\tau$. Otherwise $g(w) = w^m u(w)$ near $0$, for $w \neq 0$, with $m$ an integer, $u$ analytic and $u(0) \neq 0$. Then
$$
  |\tau + n|^{k + m}\, |H(q)| \to |u(0)| \neq 0 \qquad (n \to \infty).
$$
If $H$ is not zero at some $\tau$, this forces $k + m = 0$, and then $|H(q)| = |u(0)|$ for every $\tau$. Insert this in the law at $-1/w$. For $\mathrm{Im}\,w > 0$ it gives $|g(w)| = |w|^{-k}\, |u(0)|$. The left side has period $1$. At $w = i$ and $w = i + 1$ the right side is $|u(0)|$ and $2^{-k/2}\,|u(0)|$, so $k = 0$.

*Item 2.* A Laurent polynomial is analytic at $1$, so item 3 applies with $G = P$ and $H = Q$. Either $Q$ vanishes on the punctured disc, which is an infinite set, and $Q = 0$. Or $k = 0$ and $|Q|$ is constant there, and by the maximum principle $Q$ is constant. The law at $-1/\tau$ reads $P(q) = c(-1/\tau)\, Q(\tilde q)$. So $|P|$ is constant as well, with the same value, and $P$ is constant by the same argument.

*Item 4.* Put $\sigma = \tau/(\tau + 1) = -1/(\tau + 1) + 1$. Since $-1/\sigma = -1/\tau - 1$, the values of $f$ at $-1/\sigma$ and at $-1/\tau$ agree. Use the law at $\sigma$, at $\tau + 1$ and at $\tau$, and divide by $f(q) \neq 0$:
$$
  (-i\sigma)^k\, (-i(\tau + 1))^k = (-i\tau)^k .
$$
The three numbers $-i\sigma$, $-i(\tau+1)$, $-i\tau$ have positive real part, and the product of the first two is $-i \cdot (-i\tau)$. Comparing arguments gives
$$
  \log(-i\sigma) + \log(-i(\tau + 1)) = \log(-i\tau) - \frac{\pi i}{2}
$$
for the principal logarithm. Hence $e^{-\pi i k/2} = 1$, so $k$ is a multiple of $4$.

*Item 5.* The law is Poisson summation. Also $\vartheta(i) \neq 0$, because $|\vartheta(i) - 1| \le 2e^{-\pi}/(1 - e^{-\pi}) < 1$. If $\vartheta$ were a function of $q$, item 4 with $k = 1/2$ would make $1/2$ a multiple of $4$. $\square$
