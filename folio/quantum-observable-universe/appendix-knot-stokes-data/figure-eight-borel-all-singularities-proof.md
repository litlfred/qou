**Idea.** The proof of [the first singularity](#thm:figure-eight-borel-singularity) uses three functions $L$, $U$, $D$ on three sectors around $\tau = 0$. There the difference $L - U$ on the imaginary axis was only bounded. Now we compute it exactly. It is a power series in $\tilde q$ whose coefficients multiply two values of $L$. Each term of the series is a shifted copy of one Laplace integral, and the shift is the position of a singularity.

The notation is that of the earlier proof: $\tau = b^2$, $q = e^{2\pi i\tau}$, $\tilde q = e^{-2\pi i/\tau}$, and
$$
  L(\tau) = J_0(\sqrt{-\tau})\, e^{-V/(2\pi\tau)}, \qquad U(\tau) = i\,(J_0 + J_{-1})(\sqrt{\tau})\, e^{-V/(2\pi\tau)} .
$$

**Step 1: the exact relation on the imaginary axis**

For $\operatorname{Re} b, \operatorname{Im} b > 0$ the values $J_0(b)$, $J_{-1}(b)$ and $J_0(-ib)$ are all combinations of the same two functions of $q$, by the residue formula. For $J_0(-ib)$ one first uses the symmetry $J(b^{-1}) = J(b)$. The coefficients are series in $\tilde q$. Two functions span a space of dimension two, so there is a linear relation
$$
  J_0(-ib) = S^{+}_{11}(\tilde q)\; i\,(J_0 + J_{-1})(b) - S^{+}_{21}(\tilde q)\; i\,J_0(b) .
$$
To find its coefficients one solves a $2 \times 2$ system. Its determinant is that of two consecutive rows of solutions of the $q$-difference equation, normalised to $1$, so no denominator appears. The two coefficients are the products of $q$-series that define the first column of $S^{+}$.

Put $\tau = it$ with $t > 0$. Then $J_0(b)\, e^{-V/(2\pi\tau)} = e^{iV/(\pi t)} L(-it)$, and the relation becomes
$$
  L(it) = S^{+}_{11}(\tilde q)\, U(it) - i\, S^{+}_{21}(\tilde q)\, e^{iV/(\pi t)} L(-it), \qquad \tilde q = e^{-2\pi/t} .
$$

**Step 2: the difference as a series**

Solve for $U$ and subtract:
$$
  L(it) - U(it) = \Bigl( 1 - \frac{1}{S^{+}_{11}} \Bigr) L(it) - i\, \frac{S^{+}_{21}}{S^{+}_{11}}\, e^{iV/(\pi t)} L(-it)
  = \sum_{n \ge 1} e^{-2\pi n/t} \Bigl( p_n\, L(it) + i\, s_n\, e^{iV/(\pi t)} L(-it) \Bigr) .
$$
The integers $p_n$, $s_n$ are defined by formal power series. We must know that these series converge for small $\tilde q$ and that their sums are the functions above. For $|\tilde q| \le \tfrac18$ the terms of $G^0$ and $G^1$ have absolutely convergent expansions, and the sum over $n$ of their absolute values converges, because the $n$-th term starts at order $\tilde q^{\,n(n-1)/2}$. So the order of summation may be exchanged. The inverse of $S^{+}_{11}$ converges on a smaller disc, since its constant term is $1$. The coefficients are integers because $S^{+}$ has integer coefficients and only $1$ is inverted. The first ones follow by multiplying series modulo $q^4$, where
$$
  S^{+}_{11} = 1 - 8q - 9q^2 + 18q^3 + \cdots, \qquad S^{+}_{21} = -9q - 3q^2 + 39q^3 + \cdots .
$$

After $N$ terms the remainder is at most $C_\varepsilon\, e^{(\varepsilon - 2\pi(N+1))/t}$ for every $\varepsilon > 0$. The factor $e^{\varepsilon/t}$ absorbs the growth of $L$, which is at most a power of $1/t$.

**Step 3: one function on the slit plane**

Define, for $\operatorname{Re}\delta > 0$ and a small $r > 0$,
$$
  \Phi(\delta) = \int_0^{r} L(-t)\, e^{-\delta/t}\, \frac{dt}{t^2} .
$$
This is an integral along the negative real axis. The function $L$ is holomorphic on the whole left half plane near $0$, up to and including the imaginary axis. So the ray may be turned by a quarter turn, to $i\mathbb{R}_+$ or to $-i\mathbb{R}_+$. The integral over $i\mathbb{R}_+$ converges for $\operatorname{Im}\delta < 0$ and the one over $-i\mathbb{R}_+$ for $\operatorname{Im}\delta > 0$. By Cauchy's theorem each differs from $\Phi$ by an integral over an arc away from $0$, which is an entire function. The three domains together are $\mathbb{C} \smallsetminus (-\infty, 0]$, so $\Phi$ extends to this set, and up to entire functions
$$
\begin{aligned}
  \int_0^r L(it)\, e^{-i\delta/t}\, \frac{dt}{t^2} &= -i\, \Phi(\delta) && (\operatorname{Im}\delta < 0), \\
  \int_0^r L(-it)\, e^{i\delta/t}\, \frac{dt}{t^2} &= i\, \Phi(\delta) && (\operatorname{Im}\delta > 0).
\end{aligned}
$$
For $\operatorname{Re}\delta > 0$ the behaviour near $\delta = 0$ was found in the earlier proof: it is $c_0/\delta + B(\delta)\log\delta$ plus a holomorphic function. Both sides are holomorphic on the slit disc, which is connected, so the identity holds there. This is part 1.

**Step 4: the Borel transform**

The Borel transform is $1/(2\pi i)$ times a sum of integrals over the rays between the sectors and over arcs. The arcs give entire functions. The negative imaginary axis gives a function that is holomorphic for $\operatorname{Im}\zeta > -3$, since the difference there is $O(e^{-3/t})$. Two integrals are left:
$$
  \int_0^r (U - D)(t)\, e^{\zeta/t}\, \frac{dt}{t^2}
  \qquad\text{and}\qquad
  -i \int_0^r (L - U)(it)\, e^{-i\zeta/t}\, \frac{dt}{t^2} .
$$

*The first integral.* Here $U - D = 3i\, e^{-V/(\pi t)} L(-t)$, so the integral is $3i\,\Phi(V/\pi - \zeta)$.

*The second integral.* Insert the series of Step 2. The factor $e^{-2\pi n/t}$ changes $\zeta$ to $\zeta - 2\pi i n$ in the exponent, and $e^{iV/(\pi t)}$ changes it further to $\zeta - V/\pi - 2\pi i n$. By Step 3 the $n$-th term is
$$
  -i \Bigl( p_n \cdot (-i)\, \Phi(\zeta - 2\pi i n) + i\, s_n \cdot i\, \Phi\bigl(\tfrac{V}{\pi} + 2\pi i n - \zeta\bigr) \Bigr)
  = -p_n\, \Phi(\zeta - 2\pi i n) + i\, s_n\, \Phi\bigl(\tfrac{V}{\pi} + 2\pi i n - \zeta\bigr) ,
$$
up to an entire function. The remainder after $N$ terms gives an integral that converges for $\operatorname{Im}\zeta < 2\pi(N+1)$ and is holomorphic there.

Divide by $2\pi i$. The factors become $3/(2\pi)$, $i\, p_n/(2\pi)$ and $s_n/(2\pi)$. This is part 2.

**Step 5: the symmetry**

For $t > 0$ the number $J_0(\sqrt t\,)$ is real, by conjugation of the integral. So $\overline{c_n}$ are also the coefficients of an asymptotic series of $J_0(\sqrt t\,)\, e^{V/(2\pi t)}$. A function has only one asymptotic series, hence $\overline{c_n} = c_n$, and part 3 follows.
$\blacksquare$
