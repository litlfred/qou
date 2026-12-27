Let $R$ be a commutative ring and $q \in R^\times$ such that $q^k - 1$ is a unit for every $k \ge 1$. Let $A = \mathcal{O}_q(\mathrm{SU}(2))$ over $R$, and for $n \ge 0$ let $D^n = (D^n_{ij})_{0 \le i,j \le n}$ be its corepresentation of spin $n/2$ and rank $n + 1$, which is irreducible over a field, with $\Delta D^n_{ij} = \sum_k D^n_{ik} \otimes D^n_{kj}$. For a linear functional $\varphi \colon A \to R$ let $\hat\varphi(n) \in M_{n+1}(R)$ be the matrix with entries $\varphi(D^n_{ij})$, the component of $\varphi$ on $D^n$. Then
$$
  \varphi \longmapsto \bigl(\hat\varphi(n)\bigr)_{n \ge 0}
$$
is a bijection from the functionals on $A$ onto all families of matrices, one in each $M_{n+1}(R)$. It sends the counit to the identity matrices, and it turns the convolution $\varphi \ast \psi = (\varphi \otimes \psi) \circ \Delta$ into the matrix product on each component:
$$
  \widehat{\varphi \ast \psi}(n) = \hat\varphi(n)\,\hat\psi(n) .
$$

For a compact group this is the Fourier transform on irreducible representations. For compact quantum groups the decomposition behind it is due to Woronowicz \cite{woronowicz1987}. The hypothesis on $q$ [cannot be dropped](#prop:peter-weyl-splitting-units): over $\mathbb{Z}[q, q^{-1}]$ there is no such decomposition. The trace-paired :refterm[categorical Fourier transform]{#categorical-fourier} is a different map, which [keeps only one number from each component](#prop:fourier-block-traces).
