*Let $R$ be a commutative ring and $e_0, e_1, e_2, \dots \in R$. Let $E(n) = \sum_{j=0}^{n-1} e_{\lfloor j/2 \rfloor}$ be the energy of $n$ nucleons of one species that fill the levels $e_0, e_1, \dots$ in this order, two in each level.*

*(a) For $0 \le k \le n$,*
$$
  E(n+k) + E(n-k) - 2E(n) = \sum_{j=0}^{k-1} \bigl(e_{\lfloor (n+j)/2 \rfloor} - e_{\lfloor (n-1-j)/2 \rfloor}\bigr) .
$$
*If $R$ is an ordered ring and $e_0 \le e_1 \le \cdots$, this is never negative.*

*(b) For every $m \ge 0$,*
$$
  E(2m+1) - 2E(2m+2) + E(2m+3) = e_{m+1} - e_m, \qquad E(2m) - 2E(2m+1) + E(2m+2) = 0 .
$$

*(c) Let $P \in R[x]$ be a polynomial of degree less than $m$ and $p \in R$. If $P(Z) = p\,(-1)^Z$ for all integers $Z \ge 0$, then $2^m p = 0$.*

In (a) there are $n$ nucleons of each species at the start, and $k$ of them change species, so $N - Z = 2k$. The cost of the neutron excess has a sign as soon as the levels are ordered. For equal steps $e_j = jd$ and even $n$ and $k$ it is $dk^2/2 = d(N-Z)^2/8$, the shift used in [the conjecture on the spacing of the levels](#conj:pauli-ladder-fermi-spacing). Part (b) says that filling levels gives an odd–even term at even numbers only, and that its size is the step between two levels (the usual three-point filter is half of this). An observed term at odd numbers needs another source, for example [pairing](#prop:quasi-spin-pairing-gap). Part (c) is the other side. Its proof uses only $Z = 0, 1, \dots, m$. So over a ring without $2$-torsion, an energy that is a polynomial of degree less than $m \le A$ in the proton number along an isobar contains no odd–even term $p\,(-1)^Z$ with $p \ne 0$. The rounding $\lfloor j/2 \rfloor$ is what produces one. For $e_j = j$,
$$
  E(n) = \tfrac14 n(n-2) + \tfrac18\bigl(1 - (-1)^n\bigr) .
$$
