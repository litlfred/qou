**Conditional on [Quarks as Borromean-linked unknots over the exceptional divisor](#meqou-standard-model:def:borromean-quark).**
The **eigenvalues** of the photon-electron transfer matrix $T_{\gamma e}(q)$ determine the orbital shell structure of an atom. Shell $n$ corresponds to the $n$-th power $T_{\gamma e}^n$. The shell energies satisfy a **Chebyshev recurrence** in $q$.

**The characteristic polynomial**

The photon-electron transfer matrix ([transfer matrix operator](#meqou-standard-model:def:transfer-matrix-operator)) is $T_{\gamma e} = T_{pp}$:

$$
  T_{\gamma e}(q) = 
  \begin{pmatrix}
    q - q^{-1} & 1 \\
    1 & 0
  \end{pmatrix}
$$

Its **characteristic polynomial** is:

$$
  \det(T_{\gamma e} - \lambda \mathbb{I})
  = 
  \lambda^2 - (q - q^{-1})\lambda - 1
  =  0
$$

This yields the eigenvalues:

$$
  \lambda_{\pm}(q)
  = 
  \frac{(q - q^{-1}) \pm \sqrt{(q - q^{-1})^2 + 4}}{2}
$$

The discriminant is a perfect square,
$(q-q^{-1})^2 + 4 = q^2 + 2 + q^{-2} = (q+q^{-1})^2$, so
$\sqrt{h^2+4} = [2]_q$, the Temperley–Lieb loop parameter, and the
eigenvalues are exact:

$$
  \lambda_\pm = \frac{h \pm [2]_q}{2}
  = \frac{(q-q^{-1}) \pm (q+q^{-1})}{2},
  \qquad
  \lambda_+ = q, \qquad \lambda_- = -q^{-1}.
$$

These are the Hecke generator's eigenvalues: $\lambda^2 = h\lambda + 1$,
i.e. $(\lambda-q)(\lambda+q^{-1}) = 0$, which identifies this operator as
$\sigma_i$.

**At the aether deformation parameter $q_0$:**

$$
  q - q^{-1} \approx 0.2091, \quad
  [2]_q \approx 2.010897, \quad
  \lambda_+ \approx 1.109979, \quad
  \lambda_- \approx -0.900918 .
$$

**Shell $n$ from the $n$-th power**

Shell $n$ of an atom is the $n$-th power of the transfer matrix at the electron-nucleus junction. Each further power multiplies in one more junction matrix, which is the matrix of one more crossing in the braid word, so it changes the closure: for two strands the closures $T(2, n)$ run through the unknot, the Hopf link, the trefoil and so on. It is not a Reidemeister I move, which adds a curl without changing the link and contributes only a framing scalar, not a factor of the transfer matrix. (In the two-strand torus-knot model the closure is the trefoil; for the three-strand [electron](#meqou-standard-model:def:electron-knot) $\sigma_0\sigma_1\sigma_0$ it is the Hopf link.)

Diagonalize $T_{\gamma e} = S \Lambda S^{-1}$:

$$
  T_{\gamma e}^n
  = 
  S
  \begin{pmatrix}
    \lambda_+^n & 0 \\
    0 & \lambda_-^n
  \end{pmatrix}
  S^{-1}
$$

The eigenvector matrix is:

$$
  S = 
  \begin{pmatrix}
    \lambda_+ & \lambda_- \\
    1 & 1
  \end{pmatrix}
$$

The entries of $T_{\gamma e}^n$ are:

$$
  (T^n)_{11}
  = 
  \frac{\lambda_+^{n+1} - \lambda_-^{n+1}}{\lambda_+ - \lambda_-},
  \qquad
  (T^n)_{21}
  = 
  \frac{\lambda_+^n - \lambda_-^n}{\lambda_+ - \lambda_-}
$$

These are Fibonacci-type polynomials in $h = q - q^{-1}$, that is, **Chebyshev polynomials of the second kind** at the imaginary argument $\tfrac{i}{2}(q - q^{-1})$ up to a power of $i$:

$$
  (T^n)_{21} = i^{-(n-1)}\, U_{n-1}\!\left(\tfrac{i(q - q^{-1})}{2}\right)
$$

**The traced volume at shell $n$**

The Markov-traced volume at shell $n$ is:

$$
  \hat{V}(n, q)
  = 
  z \cdot (T^n)_{11} + (T^n)_{21}
  = 
  \frac{(z\lambda_+ + 1)\lambda_+^n - (z\lambda_- + 1)\lambda_-^n}
       {\lambda_+ - \lambda_-}
$$

where $z = q^{3}/(q^{2}+1)$ is the Markov parameter. This is the first-row readout of $T^n$. Because $T$ is symmetric and its second row is $(1, 0)$, it equals the [second-row Markov readout](#meqou-standard-model:prop:skein-polynomial-transfer-matrix) of $T^{n+1}$: $z\,(T^n)_{11} + (T^n)_{21} = z\,(T^{n+1})_{21} + (T^{n+1})_{22}$. So $\hat{V}(n, q)$ is the traced volume of a chain of $n+1$ crossings of type $\mathfrak{p}\mathfrak{p}$.

Define:

$$
  \alpha =  z\lambda_+ + 1, \qquad
  \beta =  z\lambda_- + 1
$$

This gives:

$$
  \hat{V}(n, q) = 
  \frac{\alpha \cdot \lambda_+^n - \beta \cdot \lambda_-^n}
       {\lambda_+ - \lambda_-}
$$

In terms of the number of crossings $m = n + 1$, the same closed form reads $\bigl(\alpha\,\lambda_+^{m-1} - \beta\,\lambda_-^{m-1}\bigr)/(\lambda_+ - \lambda_-)$.

Since $|\lambda_+| > 1 > |\lambda_-|$, the dominant term for large $n$ becomes:

$$
  \hat{V}(n, q)  \sim 
  \frac{\alpha}{\lambda_+ - \lambda_-} \cdot \lambda_+^n
  \qquad (n \gg 1)
$$

The sub-dominant term $\beta \cdot \lambda_-^n = \beta \cdot (-1)^n / \lambda_+^n$ provides an **alternating correction** that decays exponentially.

**The Chebyshev recurrence**

The traced volumes satisfy the three-term recurrence:

$$
  \boxed{
    \hat{V}(n+1, q)
    = 
    (q - q^{-1}) \cdot \hat{V}(n, q)
    + 
    \hat{V}(n-1, q)
  }
$$

The initial conditions are $\hat{V}(0, q) = z$ (from $T^0 = \mathbb{I}$; the traced volume of one crossing) and $\hat{V}(1, q) = z(q - q^{-1}) + 1$ (from $T^1$; the traced volume of two crossings).
