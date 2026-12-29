The charged lepton tower $T_{2,n}$ for $n = 3, 5, 7$ describes the $e^-, \mu^-, \tau^-$ generations. It possesses a closed-form normal form in $H_2(q) \subset H_3(q)$. A Morgan–Voyce continuant recurrence defines this form.

**Statement**

Let $h = q - q^{-1}$ be the Hecke parameter. Let $T_{2,n} = \sigma_0^n$ be the $(2, n)$-torus knot braid in $B_2$. The Gröbner–Shirshov normal form in $H_2(q)$ is:

$$
  \mathrm{NF}(\sigma_0^n)
  = 
  a_n \cdot \mathbf{1}
  + 
  b_n \cdot \sigma_0
$$

The sequences $\{a_n\}$ and $\{b_n\}$ satisfy:

$$
  a_{n+1} = b_n,
  \qquad
  b_{n+1} = h  b_n + b_{n-1},
  \qquad
  b_0 = 0,   b_1 = 1.
$$

The second relation is the Fibonacci-polynomial (continuant) recurrence. This three-term recurrence features a positive sign on $b_{n-1}$. It contrasts with the Chebyshev polynomials of the second kind $U_n(\cos\varTheta)$, which follow $b_{n+1} = 2\cos\varTheta \cdot b_n - b_{n-1}$.

The two characters of $H_2(q)$, $\chi_{(2)}(\sigma_0) = q$ and $\chi_{(1,1)}(\sigma_0) = -q^{-1}$, read the normal form off as

$$
  a_n + q\, b_n = q^n,
  \qquad
  a_n - q^{-1} b_n = (-q^{-1})^n.
$$

These follow from the recurrence because $q$ and $-q^{-1}$ are the two roots of $s^2 = h s + 1$. The Markov trace of the closure is $\mathrm{tr}_M(T_{2,n}) = a_n + z\, b_n = y_{(2)}\, q^n + y_{(1,1)} (-q^{-1})^n$, where $z = y_{(2)} q - y_{(1,1)} q^{-1}$ and $y_{(2)} + y_{(1,1)} = 1$.

**Historical note.** At $h = 1$ the numbers $b_n$ are the Fibonacci numbers. They were described in India by Virahanka, between about 600 and 800, and by Hemachandra, about 1150, before Fibonacci wrote about them in 1202 \cite{singh1985}.
