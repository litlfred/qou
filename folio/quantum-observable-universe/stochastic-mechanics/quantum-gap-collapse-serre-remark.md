[Theorem](#thm:quantum-gap-collapse) records four degenerations under the classical limit functor $\mathcal{L}$. A fifth statement is expected but pending: $\mathcal{L}$ should send the aether algebra $A_q$ to the canonical ring
$$
A_1 = R = \bigoplus_{k \ge 0} H^0(\mathcal{B}_{\mathrm{cl}}, \omega^{\otimes k})
$$
of the classical Bring's curve $\mathcal{B}_{\mathrm{cl}}$, and the self-duality $A_q \simeq \omega_{A_q}^\bullet$ should descend to the Gorenstein duality $\omega_R \cong R(1)$.

*The target.* Bring's curve is a smooth non-hyperelliptic curve of genus $4$, and its canonical model is the complete intersection of a quadric $Q$ and a cubic $F$ in $\mathbb{P}^3$, cited \cite{edge1978, hartshorne-1977}. A complete intersection is projectively normal, so $R = S/(Q, F)$ with $S = k[x_0, x_1, x_2, x_3]$: the canonical ring is generated in degree $1$, as Noether's theorem gives for every non-hyperelliptic curve. Since $Q, F$ is a regular sequence, the Koszul resolution
$$
0 \to S(-5) \to S(-2) \oplus S(-3) \to S \to R \to 0
$$
counts the graded pieces: $\dim R_0 = 1$, $\dim R_1 = 4 = g$, and $\dim R_k = 6k - 3$ for $k \ge 2$. The last value is $(2k-1)(g-1)$, the Riemann–Roch value of $h^0(\omega^{\otimes k})$ on a curve of genus $4$, so the count and the curve agree. The Hilbert series is $(1 + 2t + 2t^2 + t^3)/(1-t)^2$, and its palindromic numerator is the numerical form of the Gorenstein property of a complete intersection.

*The duality.* For the section ring of $L = \omega$, the graded canonical module is $\omega_R = \bigoplus_{n} H^0(\mathcal{B}_{\mathrm{cl}}, \omega \otimes \omega^{\otimes n}) = R(1)$, cited \cite{goto-watanabe-1978}; Lean statement pending. The shift $1$ is the $a$-invariant $2 + 3 - 4$ of the complete intersection. Degree by degree, $\omega_R \cong R(1)$ is Serre duality $H^1(\mathcal{B}_{\mathrm{cl}}, L) \cong H^0(\mathcal{B}_{\mathrm{cl}}, \omega \otimes L^{-1})^\vee$ for $L = \omega^{\otimes k}$, cited \cite{hartshorne-1977}; Lean statement pending.

*What is pending.* The descent itself: the dualising complex $\omega_{A_q}^\bullet$ should specialise at $q = 1$ to $\omega_R$, so that the self-duality of $A_q$ becomes $\omega_R \cong R(1)$. The dimension count above is checked in Lean by `bring_canonical_ring_hilbert_function`, with `bring_canonical_ring_riemann_roch` for the genus-$4$ match and `bring_canonical_ring_h_vector` for the palindromic numerator; the exactness of the Koszul resolution and the canonical model are cited.
