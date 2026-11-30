*Let $q > 1$, $h = q - q^{-1}$ and $[n]_q = (q^n - q^{-n})/(q - q^{-1})$.*

1. *For $n \ge 1$,*
$$
  \frac{1}{n\,[n]_q} = \frac{h}{n}\sum_{m \ge 0} q^{-(2m+1)n}.
$$
2. *The radial weights $q^{-(2m+1)}$, $m \ge 0$, sum to $1/h$.*
3. *The convention-D Markov parameter satisfies $z = q - 1/[2]_q = q^3/(q^2+1)$.*

Summing (1) over $n$ first gives the product form

$$
  -\mathrm{Li}_2^q(-x) = h \sum_{m \ge 0} \ln\bigl(1 + x\,q^{-(2m+1)}\bigr),
$$

so $-\mathrm{Li}_2^q(-x)$ is $h$ times the logarithm of a $q$-exponential. By (2), $h$ is the reciprocal of the total radial weight, and the product form is a weighted average of $\ln(1 + x q^{-(2m+1)})$ over the radial levels. The value of $z$ in (3) is the point where the Markov weights are the $U_q(\mathfrak{sl}_2)$ quantum dimensions (quantum Schur–Weyl duality \cite{jimbo1986}).
