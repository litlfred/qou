The whole shell structure comes from one $2 \times 2$ matrix. Its powers describe successive shells, and the powers of a $2 \times 2$ matrix are controlled by its characteristic polynomial. Here that polynomial is the Hecke relation itself, so its roots are the Hecke eigenvalues $q$ and $-q^{-1}$, and the three-term recurrence is the Hecke relation applied to $T^n$. Throughout we take $q > 1$, which is what separates the two eigenvalues in size. The physical reading of $\hat{V}(n,q)$ as a shell energy is conditional on the [Borromean quark conjecture](#conj:borromean-quark); the algebra below is not.

**Eigenvalues.** The [transfer matrix](#def:transfer-matrix-operator) $T = T_{\gamma e}$ has trace $h = q - q^{-1}$ and determinant $-1$, so its characteristic polynomial is $\lambda^2 - h\lambda - 1$. The discriminant is $h^2 + 4 = (q + q^{-1})^2$, a perfect square, which is why the roots are exact: $\lambda_+ = q$ and $\lambda_- = -q^{-1}$. For $q > 1$ these satisfy $|\lambda_+| > 1 > |\lambda_-|$, and they are distinct, so $T$ is diagonalisable.

**The recurrence.** By Cayley--Hamilton, $T^2 = h\,T + \mathbb{I}$. Multiplying by $T^{n-1}$ gives

$$
  T^{n+1} = h\,T^n + T^{n-1} \qquad (n \geq 1),
$$

so every entry of $T^n$ satisfies the same three-term recurrence. The traced volume $\hat{V}(n, q) = z\,(T^n)_{11} + (T^n)_{21}$ is a fixed linear combination of two entries, so it satisfies it too:

$$
  \hat{V}(n+1, q) = (q - q^{-1})\,\hat{V}(n, q) + \hat{V}(n-1, q).
$$

The initial values follow from $T^0 = \mathbb{I}$ and $T^1 = T$: $\hat{V}(0, q) = z$ and $\hat{V}(1, q) = z h + 1$. A second-order recurrence with these two values determines every $\hat{V}(n,q)$.

**Closed form and growth.** Diagonalising $T$ with eigenvectors $(\lambda_\pm, 1)$ gives $(T^n)_{11} = (\lambda_+^{n+1} - \lambda_-^{n+1})/(\lambda_+ - \lambda_-)$ and $(T^n)_{21} = (\lambda_+^n - \lambda_-^n)/(\lambda_+ - \lambda_-)$, and therefore

$$
  \hat{V}(n, q) = \frac{\alpha\,\lambda_+^n - \beta\,\lambda_-^n}{\lambda_+ - \lambda_-},
  \qquad \alpha = z\lambda_+ + 1,\quad \beta = z\lambda_- + 1.
$$

Since $|\lambda_-| < 1 < |\lambda_+|$, the second term shrinks and alternates in sign while the first grows like $q^n$. This is the sense in which the eigenvalues determine the shells: the large-$n$ behaviour is $\hat{V}(n,q) \sim \alpha\, q^n/(q + q^{-1})$, with an alternating correction of size $q^{-n}$.

**The role of $q - q^{-1}$.** The coefficient of the recurrence is the Hecke deformation $h$, the same parameter that controls [parity violation](#prop:parity-violation-skein). At $q = 1$ it vanishes, the recurrence becomes $\hat{V}(n+1) = \hat{V}(n-1)$, and the sequence has period $2$, so no shell structure survives the classical limit.

**Shell energies.** Under the conjecture, the energy of shell $n$ is $E_n = E_0\,\hat{V}(n, q)$ with $E_0$ the ground-state scale. The recurrence gives the transition energies directly:

$$
  \Delta E_{n \to n+1} = E_0\bigl[\hat{V}(n+1) - \hat{V}(n)\bigr]
  = E_0\bigl[(h - 1)\,\hat{V}(n) + \hat{V}(n-1)\bigr].
$$

By the closed form, consecutive transition energies have ratio tending to $\lambda_+ = q$. The ladder is therefore geometric. It is not the Rydberg ladder $1/n^2$: a geometric sequence $r^{n-1}$ equals $1/n^2$ for all $n \geq 1$ only if it does so at $n = 2$ and $n = 3$, which forces $r = 1/4$ and $r^2 = 1/9$ together, a contradiction. A derivation of the $1/n^2$ ladder from the aether is open. $\square$
