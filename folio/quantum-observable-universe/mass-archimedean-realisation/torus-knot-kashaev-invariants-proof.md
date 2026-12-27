**Proof.** At $q = e^{2\pi i/N}$ both sides of Morton's formula vanish, so the value $K_N$ is hidden behind a quotient $0/0$. It becomes visible as the boundary value of a partial theta series: a theta series whose terms carry a weight $n$ but are summed only over $n > 0$, which breaks its modularity. The transformation $\tau \mapsto -1/\tau$ still holds for such a series up to an error given by an integral. The transformed series contributes the finite sum $F_N$, and the integral contributes $R_N$.

*Item 1.* This is the theorem of Murakami and Murakami \cite{murakami-murakami2001}, which is proved in Lean together with this one: at $q = e^{2\pi i/N}$ Kashaev's enhanced Yang–Baxter operator is a twist of the one that defines $J_N$, and the twist does not change the number by which the partly closed braid acts.

*A series with the value $K_N$ at its boundary.* Let $\chi$ be the even function on the integers with period $2st$ that is $-\tfrac12$ at $n \equiv \pm(st - s - t)$, $\tfrac12$ at $n \equiv \pm(st + s - t)$ and $0$ elsewhere, and put

$$
  \Theta_\chi(\tau) = \sum_{n \ge 1} n\,\chi(n)\, e^{2\pi i n^2 \tau}, \qquad \operatorname{Im} \tau > 0 .
$$

The exponents in Morton's formula are squares of the integers $n$ in these residue classes, divided by $4st$ and shifted by $c$. Dividing the formula by $q^N - 1$ gives a sum over $n < 2stN$ in which each $n$ is weighted linearly. This is also what the boundary value of $\Theta_\chi$ at a rational point is, because $n \mapsto \chi(n) e^{2\pi i n^2/(4stN)}$ is periodic with mean zero. The result is

$$
  \lim_{\tau \to 1/(4stN)} \Theta_\chi(\tau) = e^{2\pi i c/N}\, K_N ,
$$

the limit being taken along the vertical line. The same computation at $0$, with colour $1$, gives $\lim_{\tau \to 0} \Theta_\chi(\tau) = J_1 = 1$.

*The transformation.* The theta series $\sum_n \chi(n) e^{2\pi i n^2\tau}$ is modular of weight $\tfrac12$. Write $\theta(z)$ for it. Then $\Theta_\chi(\tau)$ is a constant times the sum of the integrals of $\theta(z)(\tau - z)^{-3/2}$ along two rays from $0$, one on each side of $\tau$. Let $\tau$ tend to a rational $r \neq 0$ and turn both rays into the vertical one. One of them has to cross $r$ on the way, and the modular transformation of $\theta$ evaluates the difference. With $M = 2st$ this gives, for every rational $r \ne 0$ at which $\Theta_\chi$ has a boundary value,

$$
  \Theta_\chi(r) \;=\; A(r) \;-\; \frac{1}{2\sqrt2\, M^2}\Bigl(\frac{1}{ir}\Bigr)^{3/2}\, \Theta_{\hat\chi}\Bigl(\frac{-1}{4M^2 r}\Bigr),
  \qquad \hat\chi(k) = \sum_{m=0}^{M-1} \chi(m) \cos\frac{2\pi m k}{M} .
$$

Both theta values are boundary values, and $A(r)$ is a constant times the integral of $\theta(z)(r - z)^{-3/2}$ along the vertical ray from $0$. The ray does not move with $r$, so $A$ is continuous at $r = 0$ from the right, with value $\lim_{\tau \to 0} \Theta_\chi(\tau) = 1$. Now take $r = 1/(4stN)$, so that $-1/(4M^2r) = -N/(4st)$, and put $R_N = A(1/(4stN))$. Then $R_N \to 1$.

*The dual value is a finite sum.* The addition formulas give $\hat\chi(k) = 2(-1)^k \sin(\pi k/s)\sin(\pi k/t)$. The function $G(k) = \hat\chi(k)\, e^{-2\pi i N k^2/(4st)}$ is even with period $2st$ and $G(0) = 0$. Its mean is zero, since otherwise $\Theta_{\hat\chi}$ would not have a finite limit at $-N/(4st)$. For such a function the sum $\sum k\,G(k)\,e^{-2\pi k^2 y}$ tends, as $y \to 0$, to the zeta value

$$
  -\frac{M}{2} \sum_{k=0}^{M-1} G(k)\, B_2\!\Bigl(\frac kM\Bigr) \;=\; -2st\, F_N .
$$

Collecting the powers of $N$ and $st$ and the phase $(-i)^{3/2} = e^{-3\pi i/4}$ gives item 2.

*Items 3 and 4.* Replacing $N$ by $N + 4st$ does not change $e^{-\pi i N k^2/(2st)}$, so $F_N$ takes finitely many values. It is therefore bounded, and item 2 gives the upper bound in item 3. For the lower bound there are two cases. If $F_N = 0$, then $|K_N| = |R_N|$, which is near $1$. If $F_N \neq 0$, then $|F_N|$ is at least the smallest nonzero value, and the second term of item 2 grows like $N^{3/2}$ while $R_N$ stays bounded. In both cases $|K_N| \ge \tfrac12$ for large $N$. Taking logarithms, $\log\tfrac12 \le \log|K_N| \le \log A + \tfrac32 \log N$, and dividing by $N$ gives item 4. $\square$
