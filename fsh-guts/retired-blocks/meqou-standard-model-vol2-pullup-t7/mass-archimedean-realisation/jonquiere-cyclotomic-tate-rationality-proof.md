The two polylogarithms on the left are the two halves of one Fourier series: the terms of positive frequency give $\mathrm{Li}_n(z)$ and those of negative frequency give $\mathrm{Li}_n(z^{-1})$. That series is the Fourier series of a Bernoulli polynomial. On the unit circle $1/z$ is the complex conjugate of $z$, so the left side is twice the real or the imaginary part, depending on the parity of $n$; at a root of unity the Bernoulli argument is the rational number $1/K$, which makes the right side a rational multiple of $\pi^n$.

**Step 1 (Fourier series of $B_n$).** For $k \neq 0$ let
$c_k(n) = \int_0^1 B_n(x)\,e^{-2\pi i k x}\,dx$. The Bernoulli polynomials satisfy $B_n' = n B_{n-1}$ and $\int_0^1 B_n = 0$ for $n \geq 1$, so $B_n(1) = B_n(0)$ for $n \geq 2$, while $B_1(1) - B_1(0) = 1$. Integration by parts gives

$$
  c_k(1) = -\frac{1}{2\pi i k}, \qquad
  c_k(n) = \frac{n}{2\pi i k}\,c_k(n-1) \quad (n \geq 2),
  \qquad\text{hence}\qquad
  c_k(n) = -\frac{n!}{(2\pi i k)^n}.
$$

For $n \geq 2$ these coefficients are absolutely summable, and $B_n$ on $[0,1]$ is a continuous function with equal values at the two ends, so it is the sum of its Fourier series:

$$
  \sum_{k \neq 0} \frac{e^{2\pi i k x}}{k^n} \;=\; -\frac{(2\pi i)^n}{n!}\,B_n(x),
  \qquad 0 \leq x \leq 1 .
$$

**Step 2 (the two halves, at $x = 1/K$).** Put $z = e^{2\pi i x}$. The terms with $k \geq 1$ add up to $\mathrm{Li}_n(z)$. The terms with $k = -m$, $m \geq 1$, add up to $(-1)^n\,\mathrm{Li}_n(z^{-1})$, because $(-m)^{-n} = (-1)^n m^{-n}$. This is Jonquière's inversion relation on the unit circle \cite{lewin1981}. At $x = 1/K$ the point $z$ is $\zeta_K = e^{2\pi i/K}$, and

$$
  \mathrm{Li}_n(\zeta_K) - (-1)^{n - 1}\,\mathrm{Li}_n(\zeta_K^{-1})
  \;=\;
  -\frac{(2\pi i)^n}{n!}\,B_n(1/K).
$$

**Step 3 (extract real / imaginary part on unit circle).** Since
$\zeta_K^{-1} = \overline{\zeta_K}$, $\mathrm{Li}_n(\zeta_K^{-1}) =
\overline{\mathrm{Li}_n(\zeta_K)}$.

- *$n$ odd:* $(-1)^{n - 1} = 1$.  LHS $= \mathrm{Li}_n(\zeta_K) -
  \overline{\mathrm{Li}_n(\zeta_K)} = 2 i\,\mathrm{Im}\,\mathrm{Li}_n(\zeta_K)$.
- *$n$ even:* $(-1)^{n - 1} = -1$.  LHS $= \mathrm{Li}_n(\zeta_K) +
  \overline{\mathrm{Li}_n(\zeta_K)} = 2\,\mathrm{Re}\,\mathrm{Li}_n(\zeta_K)$.

Therefore:

$$
  \mathrm{Im}\,\mathrm{Li}_n(\zeta_K) \;=\; -\frac{(2\pi i)^n}{2 i \cdot n!}\,B_n(1/K), \qquad n \text{ odd},
$$
$$
  \mathrm{Re}\,\mathrm{Li}_n(\zeta_K) \;=\; -\frac{(2\pi i)^n}{2 \cdot n!}\,B_n(1/K), \qquad n \text{ even}.
$$

Since $B_n$ has rational coefficients, $B_n(1/K)$ is rational, and both expressions are rational multiples of $\pi^n$, that is, Tate-rational.

**Verification at low depths**

**$n = 2$ (even, Re part):** $B_2(x) = x^2 - x + 1/6$.

$$
  \mathrm{Re}\,\mathrm{Li}_2(\zeta_K)
  \;=\; -\frac{(2\pi i)^2}{4}\,B_2(1/K)
  \;=\; \pi^2 \left(\tfrac{1}{K^2} - \tfrac{1}{K} + \tfrac{1}{6}\right).
$$

At $K = 2$: $\pi^2(1/4 - 1/2 + 1/6) = -\pi^2/12$ $= \mathrm{Re}\,\mathrm{Li}_2(-1)$.

**$n = 3$ (odd, Im part):** $B_3(x) = x^3 - 3x^2/2 + x/2$.

Then $B_3(1/K) = (K-1)(K-2)/(2K^3)$, so

$$
  \mathrm{Im}\,\mathrm{Li}_3(\zeta_K)
  \;=\; -\frac{(2\pi i)^3}{2 i \cdot 3!}\,B_3(1/K)
  \;=\; \frac{2\pi^3}{3}\,B_3(1/K)
  \;=\; \frac{(K-1)(K-2)\pi^3}{3 K^3}.
$$

This special case recovers
[Trilogarithm imaginary part at $\zeta_n$: closed form $(n - 1)(n - 2)\pi^3 / (3 n^3)$ for every root of unity](#prop:cyclotomic-trilog-imaginary-closed-form).

**$n = 4$ (even, Re part):** $B_4(x) = x^4 - 2x^3 + x^2 - 1/30$.

$$
  \mathrm{Re}\,\mathrm{Li}_4(\zeta_K)
  \;=\; -\frac{(2\pi)^4}{2 \cdot 4!}\,B_4(1/K)
  \;=\; -\frac{\pi^4}{3}\,B_4(1/K).
$$

**$n = 5$ (odd, Im part):** $B_5(x) = x^5 - 5x^4/2 + 5x^3/3 - x/6$.

$$
  \mathrm{Im}\,\mathrm{Li}_5(\zeta_K)
  \;=\; -\frac{(2\pi)^5}{2 \cdot 5!}\,B_5(1/K)
  \;=\; -\frac{2 \pi^5}{15}\,B_5(1/K).
$$

$\square$
