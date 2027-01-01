Let $R$ be a strictly linearly ordered commutative ring equipped with invertible aether units $q, q_{\mathrm{Inv}} \in R$ satisfying $1 < q$ and $q \cdot q_{\mathrm{Inv}} = 1$. Under the local symmetry factorization $G_{\mathrm{QOU}}^{\mathrm{local}} = (S_3 \times S_2) \times W(A_3) \times \mathbb{Z}_2^{\mathrm{bar}}$ acting on $K^5 = W \oplus V$ ($\dim W = 3$, $\dim V = 2$), the simplicial tetrahedral group $W(A_3) \cong S_4$, and the bar involution $q \leftrightarrow q_{\mathrm{Inv}}$, the $35$-class active catalog $\mathcal{O}_{\mathrm{QOU}}^{\mathrm{active}}$ (Rows 1--35) and open low-energy neutral sector (Row 36) of [the operator-exhaustion comparison theorem](#thm:qou-operator-exhaustion-vs-physics-sm) satisfy three structural laws:

1. *$G_{\mathrm{QOU}}^{\mathrm{local}}$ Künneth--Levi multi-index bijection.* Across the twelve exterior bidegrees $(p, r) \in \{0, 1, 2, 3\} \times \{0, 1, 2\}$ of $\Lambda^p W \otimes \Lambda^r V \subset \Lambda K^5$:
   - the even-sum condition $p + r \equiv 0 \pmod 2$ selects six Weyl kinetic bidegrees $\psi[p, r]$ for $(p, r) \in \{(1, 1), (2, 0), (2, 2), (3, 1), (0, 2), (0, 0)\}$ (Rows 5--10, [even-strand generation](#prop:even-strand-generation));
   - non-trivial Levi gauge-factor incidences $J[k; p, r]$ for $k \in \{3, 2, 1\}$ ($p \in \{1, 2\}$ for $\mathrm{SU}(3)_{\mathrm{c}}$, $r = 1$ for $\mathrm{SU}(2)_L$, and $2p \neq 3r$ for $\mathrm{U}(1)_Y$) have cardinalities $3$, $2$, and $5$, summing to $3 + 2 + 5 = 10$ vertices (Rows 11--20);
   - even-sum $\mathrm{SU}(2)_L$-singlet targets $Y[p_R, r_R]$ with $r_R \in \{0, 2\}$ have cardinality $4$ (Rows 24--27), so together with the $4$ Yang--Mills/Pontryagin classes ($\mathrm{YM}[1], \mathrm{YM}[2], \mathrm{YM}[3], \mathrm{YM}[3,\theta]$, Rows 1--4) and $3$ symmetric $(3)$-idempotent Higgs classes ($H[(3); 0], H[(3); 2], H[(3); 4]$, Rows 21--23), the flat single-doublet $d \le 4$ count satisfies $4 + 6 + 10 + 3 + 4 = 27$;
   - extending by the eight active beyond-Standard-Model indices $H[(2,1); 0]$, $H[(2,1); \mathrm{mix}]$, $K[2; (0,0)]$, $K[2; (3,2)]$, $K[3; A_3]$, $D[2, +; A_3]$, $D[1, +; h_q]$, and $D[1, -; \hbar_q]$ (Rows 28--35, [full-tower incompleteness](#prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27)) yields an injective $35$-element multi-index assignment disjoint from the neutral kernel index $Z[\ker G_{\mathrm{SM}}]$ (Row 36).

2. *Rank-$4$ $2 \times 2$ transfer-matrix completeness, non-abelian Tellegen gyrator generation, Kron--Schur elimination, and balanced writhe.* For every two-port step operator $M = (m_{11}, m_{12}, m_{21}, m_{22}) \in R^4$, define the unfolded propagation backbone $U(M) := m_{22}$, the $2\times$-cleared reversible Kirchhoff strand-hop conductance $H_{\mathrm{sym}}(M) := m_{12} + m_{21}$, the Hecke skein-fold impedance excess $Z_{\mathrm{skein}}(M) := m_{11} - m_{22}$, and the $2\times$-cleared non-reciprocal Tellegen gyrator skew $G_{\mathrm{skew}}(M) := m_{12} - m_{21}$ ([transfer-matrix identities](#meqou-foundations:prop:hecke-transfer-matrix-identities); [Kirchhoff--Tellegen light binding](#meqou-standard-model:prop:kirchhoff-tellegen-ckm-light-binding)):
   - every $M \in R^4$ reconstructs uniquely via

$$
  (2 m_{11},\; 2 m_{12},\; 2 m_{21},\; 2 m_{22})
  \;=\;
  \bigl(2\,U(M) + 2\,Z_{\mathrm{skein}}(M),\; H_{\mathrm{sym}}(M) + G_{\mathrm{skew}}(M),\; H_{\mathrm{sym}}(M) - G_{\mathrm{skew}}(M),\; 2\,U(M)\bigr),
$$

so equality of $(U, H_{\mathrm{sym}}, Z_{\mathrm{skein}}, G_{\mathrm{skew}})$ implies $M = N$ in $R^4$, leaving zero fifth transfer-matrix channel;
   - the canonical single-crossing transfer matrix $T(h_q, c, d) := (c h_q + d, c, c, d)$ with $h_q := q - q_{\mathrm{Inv}}$ satisfies $(U, H_{\mathrm{sym}}, Z_{\mathrm{skein}}, G_{\mathrm{skew}})(T(h_q, c, d)) = (d, 2c, c h_q, 0)$ and $T(h_q, 1, 0)\cdot T(h_q, 1, -h_q) = (1, 0, 0, 1)$;
   - multiplying two symmetric $2 \times 2$ steps $M_1 = (a_1, c_1, c_1, d_1)$ and $M_2 = (a_2, c_2, c_2, d_2)$ yields

$$
  G_{\mathrm{skew}}(M_1 M_2) \;=\; (a_1 - d_1) c_2 \;-\; c_1 (a_2 - d_2),
$$

so the fourth (Tellegen gyrator) channel is populated whenever consecutive steps carry non-proportional skein impedance ([two-port transfer-channel calculus](#prop:two-port-transfer-channel-calculus), Item 1);
   - cleared one-vertex [star--mesh elimination](#meqou-foundations:prop:kron-reduction) $S_{\mathrm{Kron}}(D_{\mathrm{int}}, A_0, b_L, b_R) := D_{\mathrm{int}} A_0 - b_L b_R$ shifts the boundary coupling by $S_{\mathrm{Kron}}(D_{\mathrm{int}}, A_0, b_L, b_R) - D_{\mathrm{int}} A_0 = -b_L b_R$, leaves it unchanged ($S_{\mathrm{Kron}}(D_{\mathrm{int}}, A_0, 0, 0) = D_{\mathrm{int}} A_0$) when $b_L = b_R = 0$, and induces two-port skew $u_2 v_1 - u_1 v_2$ under chiral three-to-two port elimination; on the amphicheiral figure-eight crossing sequence $\varepsilon(4_1) = (1, -1, 1, -1)$, net gauge writhe $\sum_i \varepsilon_i = 0$ vanishes while total unsigned crossing complexity $\sum_i \lvert\varepsilon_i\rvert = 4 > 0$ is strictly positive. The reading of these channels as operator rows is [the row--channel dictionary](#rem:gqou-row-channel-dictionary).

3. *Unification of Madelung quantum pressure, chiral quantum pressure, quantum-pressure gradient, and $q$-tetrahedral packing energy.* Set $\hbar_q := 1 - q_{\mathrm{Inv}}$ (:refterm[chiral quantum pressure]{#chiral-quantum-pressure}, Row 35), $\overline{\hbar_q} := 1 - q$, $Q_{\mathrm{bulk}}(q) := 2 - (q + q_{\mathrm{Inv}})$ ([discrete quantum pressure](#meqou-geometry-and-mass:prop:discrete-quantum-pressure) \cite{madelung1927,bohm1952}), $h_q := q - q_{\mathrm{Inv}}$ (:refterm[quantum-pressure gradient]{#quantum-pressure-gradient} factor, Row 34), and $S_{\mathrm{cell}}(q) := (q - 1)^2 q_{\mathrm{Inv}}^3$ (:refterm[$q$-tetrahedral packing energy]{#q-tetrahedral-packing-energy}, Row 33). Then in $R$:

$$
  \hbar_q\,\overline{\hbar_q} \;=\; Q_{\mathrm{bulk}}(q) \;=\; -q\,\hbar_q^2,
  \qquad
  q\cdot 1 + q_{\mathrm{Inv}}(-1) \;=\; h_q \;=\; (q + 1)\hbar_q,
  \qquad
  -Q_{\mathrm{bulk}}(q)\,q_{\mathrm{Inv}}^2 \;=\; S_{\mathrm{cell}}(q),
$$

with second logarithmic derivative $q\cdot 1 - q_{\mathrm{Inv}}(-1) = q + q_{\mathrm{Inv}}$, the integer identity $2(-2) + 4 = 0$ for the exponents of the cleared uniaxial cometric (the cancellation of linear drift over the tetrahedral cell itself is Item 1 of [the tetrahedral proposition](#meqou-foundations:prop:tetrahedral-drift-sweedler-euler), and the Euler identities hold as a derivation of $R[q, q^{-1}]$ by its Item 3), and strict sign hierarchy $Q_{\mathrm{bulk}}(q) < 0$, $0 < \hbar_q$, $\overline{\hbar_q} < 0$, $0 < h_q$, and $0 < S_{\mathrm{cell}}(q)$.
