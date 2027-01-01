The whole shell structure comes from one $2 \times 2$ matrix. Its powers describe successive shells, and the powers of a $2 \times 2$ matrix are controlled by its characteristic polynomial. Here that polynomial is the Hecke relation itself, so its roots are the Hecke eigenvalues $q$ and $-q^{-1}$, and the three-term recurrence is the Hecke relation applied to $T^n$. Throughout, $q > 1$, which is what separates the two eigenvalues in size. The physical reading of $\hat{V}(n,q)$ as a shell energy is conditional on the [Borromean quark model](#meqou-standard-model:def:borromean-quark); the algebra below is not.

**Eigenvalues.** The [transfer matrix](#meqou-standard-model:def:transfer-matrix-operator) $T = T_{\gamma e}$ has trace $h = q - q^{-1}$ and determinant $-1$, so its characteristic polynomial is $\lambda^2 - h\lambda - 1$. The discriminant is $h^2 + 4 = (q + q^{-1})^2$, a perfect square, which is why the roots are exact: $\lambda_+ = q$ and $\lambda_- = -q^{-1}$. For $q > 1$ these satisfy $|\lambda_+| > 1 > |\lambda_-|$, and they are distinct, so $T$ is diagonalisable.

**The recurrence.** By Cayley--Hamilton, $T^2 = h\,T + \mathbb{I}$. Multiplying by $T^{n-1}$ gives

$$
  T^{n+1} = h\,T^n + T^{n-1} \qquad (n \geq 1),
$$

so every entry of $T^n$ satisfies the same three-term recurrence. The traced volume $\hat{V}(n, q) = z\,(T^n)_{11} + (T^n)_{21}$ is a fixed linear combination of two entries, so it satisfies it too:

$$
  \hat{V}(n+1, q) = (q - q^{-1})\,\hat{V}(n, q) + \hat{V}(n-1, q).
$$

The initial values follow from $T^0 = \mathbb{I}$ and $T^1 = T$: $\hat{V}(0, q) = z$ and $\hat{V}(1, q) = z h + 1$. (Since $T$ is symmetric with second row $(1, 0)$, $(0,1)\,T^{n+1} = (1,0)\,T^n$, so $\hat{V}(n,q)$ is also the second-row Markov readout $z\,(T^{n+1})_{21} + (T^{n+1})_{22}$ of $n+1$ crossings; the recurrence is the same under this shift.) A second-order recurrence with these two values determines every $\hat{V}(n,q)$.

**Closed form and growth.** Diagonalising $T$ with eigenvectors $(\lambda_\pm, 1)$ gives $(T^n)_{11} = (\lambda_+^{n+1} - \lambda_-^{n+1})/(\lambda_+ - \lambda_-)$ and $(T^n)_{21} = (\lambda_+^n - \lambda_-^n)/(\lambda_+ - \lambda_-)$, and therefore

$$
  \hat{V}(n, q) = \frac{\alpha\,\lambda_+^n - \beta\,\lambda_-^n}{\lambda_+ - \lambda_-},
  \qquad \alpha = z\lambda_+ + 1,\quad \beta = z\lambda_- + 1.
$$

Since $|\lambda_-| < 1 < |\lambda_+|$, the second term shrinks and alternates in sign while the first grows like $q^n$. This is the sense in which the eigenvalues determine the shells: the large-$n$ behaviour is $\hat{V}(n,q) \sim \alpha\, q^n/(q + q^{-1})$, with an alternating correction of size $q^{-n}$.

**The role of $q - q^{-1}$.** The coefficient of the recurrence is the Hecke deformation $h$, the same parameter that controls [parity violation](#meqou-standard-model:prop:parity-violation-skein). At $q = 1$ it vanishes, the recurrence becomes $\hat{V}(n+1) = \hat{V}(n-1)$, and the sequence has period $2$, so no shell structure survives the classical limit.

**Shell energies.** Under the conjecture, the energy of shell $n$ is $E_n = E_0\,\hat{V}(n, q)$ with $E_0$ the ground-state scale. The recurrence gives the transition energies directly:

$$
  \Delta E_{n \to n+1} = E_0\bigl[\hat{V}(n+1) - \hat{V}(n)\bigr]
  = E_0\bigl[(h - 1)\,\hat{V}(n) + \hat{V}(n-1)\bigr].
$$

By the closed form, $\Delta E_{n \to n+1} = E_0\bigl[\alpha(q-1)\,q^n + \beta(1+q^{-1})(-q^{-1})^n\bigr]/(q+q^{-1})$, and since $\alpha = zq + 1 > 0$, the ratio of consecutive transition energies tends to $\lambda_+ = q > 1$. The ladder is therefore asymptotically geometric. It is not the Rydberg ladder: the levels $1/n^2$ and their differences have consecutive ratios tending to $1$, while here the ratio tends to $q$. A derivation of the $1/n^2$ ladder from the aether is open. $\square$
