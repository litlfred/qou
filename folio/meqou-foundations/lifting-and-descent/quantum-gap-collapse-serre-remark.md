[Theorem](#thm:quantum-gap-collapse) records four degenerations under the classical limit functor $\mathcal{L}$. This remark describes the canonical ring
$$
R = \bigoplus_{k \ge 0} H^0(\mathcal{B}_{\mathrm{cl}}, \omega^{\otimes k})
$$
of the classical Bring's curve $\mathcal{B}_{\mathrm{cl}}$ and its duality. [The proposition on the classical limit and the canonical ring](#prop:aether-classical-limit-canonical-ring) compares $R$ with the classical limit of the aether algebra.

*The ring.* Bring's curve is a smooth non-hyperelliptic curve of genus $4$, and its canonical model is the complete intersection of a quadric $Q$ and a cubic $F$ in $\mathbb{P}^3$ \cite{edge1978}. For the ring this says $R = S/(Q, F)$ with $S = k[x_0, x_1, x_2, x_3]$, and it is proved in [the proposition on the canonical ring and Serre duality](#prop:bring-canonical-ring-serre-duality), over every commutative ring $k$ in which $10$ is invertible. So the canonical ring is generated in degree $1$, as Max Noether's theorem gives for every non-hyperelliptic curve \cite{noether-m1880} \cite{hartshorne-1977, arbarello-cornalba-griffiths-harris1985}. Since $Q, F$ is a regular sequence, the Koszul resolution
$$
0 \to S(-5) \to S(-2) \oplus S(-3) \to S \to R \to 0
$$
counts the graded pieces: $\dim R_0 = 1$, $\dim R_1 = 4 = g$, and $\dim R_k = 6k - 3$ for $k \ge 2$. The last value is $(2k-1)(g-1)$, the Riemann–Roch value of $h^0(\omega^{\otimes k})$ on a curve of genus $4$, so the count and the curve agree. The Hilbert series is $(1 + 2t + 2t^2 + t^3)/(1-t)^2$, and its palindromic numerator is the numerical form of the Gorenstein property of a complete intersection.

*The duality.* For the section ring of $L = \omega$, the graded canonical module is $\omega_R = \bigoplus_{n} H^0(\mathcal{B}_{\mathrm{cl}}, \omega \otimes \omega^{\otimes n}) = R(1)$, cited \cite{goto-watanabe-1978}. The shift $1$ is the $a$-invariant $2 + 3 - 4$ of the complete intersection. Degree by degree, $\omega_R \cong R(1)$ is Serre duality $H^1(\mathcal{B}_{\mathrm{cl}}, L) \cong H^0(\mathcal{B}_{\mathrm{cl}}, \omega \otimes L^{-1})^\vee$ for $L = \omega^{\otimes k}$ and every integer $k$. This too is proved in the proposition, with the residue as the pairing.

*Where the pieces are proved.* The proposition on the classical limit proves that $R = k[x_0, \dots, x_4]/(e_1, e_2, e_3)$ is free of rank six over $k[x_3, x_4]$, with a basis in degrees $0, 1, 1, 2, 2, 3$, and that $\omega_R \cong R(1)$, over any commutative ring $k$. This gives the Hilbert series above and its palindromic numerator directly. The identification of $R$ with the ring of sections of the powers of $\omega$, and Serre duality for these powers, are the content of [the proposition on the canonical ring and Serre duality](#prop:bring-canonical-ring-serre-duality).
