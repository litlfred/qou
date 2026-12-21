Write $\mathrm{Li}_2^q(x) = \sum_{n \ge 1} x^n/(n\,[n]_q)$, so that $-\mathrm{Li}_2^q(-x) = \sum_{n \ge 1} (-1)^{n+1} x^n/(n\,[n]_q)$ is the series that [the quantum dilogarithm conjecture](#conj:quantum-dilogarithm) evaluates termwise. Item (1) of [the $q$-base proposition](#prop:mtower-q-base) expands each coefficient as a sum over the radial nodes $q^{-(2m+1)}$. Summing over $n$ first then gives the product form

$$
  -\mathrm{Li}_2^q(-x) = h \sum_{m \ge 0} \ln\bigl(1 + x\,q^{-(2m+1)}\bigr), \qquad |x| < q,
$$

so on that disc $-\mathrm{Li}_2^q(-x)$ is $h$ times the logarithm of a $q$-exponential. The range $|x| < q$ is what makes the exchange of the two sums legitimate. For fixed $m$ the inner sum $\sum_{n} |x|^n q^{-(2m+1)n}/n$ equals $-\ln(1 - u_m)$ with $u_m = |x|\,q^{-(2m+1)} \le |x|/q < 1$, and $-\ln(1 - u_m) \le u_m/(1 - u_m) \le u_m/(1 - |x|/q)$. Summing over $m$ with item (2) bounds the whole double series of absolute values by $|x|/\bigl(h\,(1 - |x|/q)\bigr)$, so it converges absolutely and the order of summation may be exchanged. Summing the inner series over $n$ for fixed $m$ gives $\ln(1 + x\,q^{-(2m+1)})$ because $|x\,q^{-(2m+1)}| < 1$. This argument is not formalised; the proposition itself states only the coefficientwise identity (1).

By item (2), $h$ is the reciprocal of the total radial weight. The value of $z$ in item (3) is the point where the Markov weights are the $U_q(\mathfrak{sl}_2)$ quantum dimensions (quantum Schur–Weyl duality \cite{jimbo1986}).
