*Let $q > 1$, and write $[2]_q = q + q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2}$. Link $A$ nucleons in a chosen order, and let $\hat{V}_i$ be the traced volumes and $P = \prod_i \hat{V}_i$ the Skein polynomial of the [transfer-operator product](#prop:skein-polynomial-transfer-matrix). Suppose that $p$ protons and $n$ neutrons come after nucleon $i$ in the order.*

**(1)** *If nucleon $i$ is a proton, then*

$$
  [2]_q^2\,\hat{V}_i = \Bigl(\tfrac{[2]_q}{2}\Bigr)^{n}\Bigl([3]_q\,q^{p} + (-1)^{p+n} q^{-p}\Bigr),
$$

*and if it is a neutron, then*

$$
  [2]_q^2\,\hat{V}_i = \Bigl(\tfrac{[2]_q}{2}\Bigr)^{p}\Bigl([3]_q\,q^{-n} + (-1)^{p+n} q^{n}\Bigr).
$$

**(2)** *The traced volume of a proton is always positive. The traced volume of a neutron is positive exactly when $[3]_q + (-1)^{p+n} q^{2n} > 0$. So it can be negative or zero only when an odd number of nucleons comes after it.*

**(3)** *$P > 0$ for any number of protons without neutrons, and for the alternating order (proton, neutron, proton, neutron, …) with any even number of nucleons. For the alternating order with $A = 2m + 1$ nucleons, $P$ is a positive factor times*

$$
  \prod_{n=0}^{m-1} \bigl([3]_q - q^{2n}\bigr).
$$

**(4)** *In the alternating order $P > 0$ for every $A \leq 6$. For $A = 7$, $P > 0$ exactly when $q^4 < q^2 + 1 + q^{-2}$.*

At $A = 7$ the sign changes where $x = q^2$ is the real root of $x^3 = x^2 + x + 1$. Part 3 shows that positivity of $P$ alone does not bound the number of nucleons: for every $q > 1$ there are configurations with $P > 0$ and $A$ as large as one likes.
