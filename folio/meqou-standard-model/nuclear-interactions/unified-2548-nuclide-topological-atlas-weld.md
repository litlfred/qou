Let $R$ be a strict linearly ordered commutative ring, let $B_{\mathrm{sub}}, B_{K_4}, B_{\mathrm{multi}} : \mathbb{N} \to \mathbb{N} \to R$ and $B_e : \mathbb{N} \to R$ be arbitrary maps, let $Z_a, N_a \in \mathbb{N}$ satisfy $2 \le Z_a$, $2 \le N_a$, and $6 \le Z_a + N_a$, let $B_{{}^4\mathrm{He}}, V_{\mathrm{coul}}, B_{{}^8\mathrm{Be}}, \Delta B_{\mathrm{val}}, \Delta E_{\mathrm{Pauli}} \in R$ satisfy $0 < B_{{}^4\mathrm{He}}$, $0 < V_{\mathrm{coul}} < 2 B_{{}^4\mathrm{He}}$, and $B_{{}^8\mathrm{Be}} = 2 B_{{}^4\mathrm{He}} - V_{\mathrm{coul}}$, and let $Q_n, B_{{}^3\mathrm{H}}, \Delta E_C \in R$ and $Z_b, N_b \in \mathbb{N}$ satisfy $1 \le Z_b$, $1 \le N_b$, $3 \le Z_b + N_b$, $B_{\mathrm{sub}}(1, 2) = B_{{}^3\mathrm{H}}$, $B_{\mathrm{sub}}(2, 1) = B_{{}^3\mathrm{H}} - \Delta E_C$, and $\Delta E_C < Q_n + (B_e(2) - B_e(1))$ ([simplicial $K_4$ cavity and four-row Jucys--Murphy regime-boundary proposition](#prop:simplicial-jm4-topological-regime-boundary), [few-body $\alpha$-cluster and halo geometry proposition](#prop:alpha-cluster-dumbbell-and-halo-geometry)):

1. *Exhaustive three-regime simplicial interior-cell partition of $A \ge 2$ and unique $(0s)^4$ $K_4$ Pauli closure.* For $Z, N \in \mathbb{N}$ with mass number $A := Z + N \ge 2$, let $24 T(K_A) := A(A - 1)(A - 2)(A - 3)$ denote twenty-four times the $3$-simplex count of the complete $A$-vertex skeleton $K_A$, let $S_{K_4}(A) := 24 T(K_A)\cdot \max(0,\, 24 T(K_A) - 24)$ denote the cleared ordered tetrahedral-pair index, and define the interior-cell regime classifier $\Psi : \mathbb{N} \times \mathbb{N} \to \{\mathsf{SubTet},\, \mathsf{SingleK4},\, \mathsf{MultiSimplex}\}$ by assigning $\mathsf{SubTet}$ when $24 T(K_A) = 0$, $\mathsf{SingleK4}$ when $24 T(K_A) = 24$, and $\mathsf{MultiSimplex}$ otherwise. Then for every $(Z, N)$ with $2 \le Z + N$:
   $$
     \Psi(Z, N) = \mathsf{SubTet} \iff Z + N \in \{2, 3\}, \qquad
     \Psi(Z, N) = \mathsf{SingleK4} \iff Z + N = 4, \qquad
     \Psi(Z, N) = \mathsf{MultiSimplex} \iff 5 \le Z + N,
   $$
   together with $S_{K_4}(4) = 0$ (a single interior $3$-cell with zero shared inter-tetrahedral faces) and, whenever $Z + N = 4$, the $(0s)^4$ Kramers spin-quartet uniqueness equivalence $(Z \le 2 \land N \le 2) \iff (Z = 2 \land N = 2)$.

2. *Cross-boundary light-cluster $Q_\alpha$ well-typedness and regime dispatch.* Define the unified piecewise binding map $B_{\mathrm{uni}}(Z, N) \in R$ equal to $B_{\mathrm{sub}}(Z, N)$ on $\mathsf{SubTet}$, $B_{K_4}(Z, N)$ on $\mathsf{SingleK4}$, and $B_{\mathrm{multi}}(Z, N)$ on $\mathsf{MultiSimplex}$, and define the internal four-nucleon $\alpha$-release operator $Q_\alpha^{\mathrm{uni}}(B; Z, N) := B(Z - 2, N - 2) + B(2, 2) - B(Z, N) \in R$ ([self-consistent radial-star $Q_\alpha^\star$ and prolate WKB theorem](#thm:radial-star-self-consistent-qalpha-and-prolate-wkb)). Then $2 \le (Z_a - 2) + (N_a - 2)$ and $((Z_a - 2) + (N_a - 2)) + 4 = Z_a + N_a$, so daughter indices $(Z_a - 2, N_a - 2)$ remain inside $A \ge 2$, and $Q_\alpha^{\mathrm{uni}}(B_{\mathrm{uni}}; \cdot, \cdot)$ dispatches cleanly across the light-cluster peel boundary:
   $$
   \begin{aligned}
     Z_a + N_a \in \{6, 7\} &\implies Q_\alpha^{\mathrm{uni}}(B_{\mathrm{uni}}; Z_a, N_a) = B_{\mathrm{sub}}(Z_a - 2, N_a - 2) + B_{K_4}(2, 2) - B_{\mathrm{multi}}(Z_a, N_a), \\
     Q_\alpha^{\mathrm{uni}}(B_{\mathrm{uni}}; 4, 4) &= 2 B_{K_4}(2, 2) - B_{\mathrm{multi}}(4, 4), \\
     9 \le Z_a + N_a &\implies Q_\alpha^{\mathrm{uni}}(B_{\mathrm{uni}}; Z_a, N_a) = B_{\mathrm{multi}}(Z_a - 2, N_a - 2) + B_{K_4}(2, 2) - B_{\mathrm{multi}}(Z_a, N_a).
   \end{aligned}
   $$

3. *${}^8\mathrm{Be} \to {}^4\mathrm{He} + {}^4\mathrm{He}$ unbound resonance sign and $A = 5$ single-nucleon drip-line instability criterion.* Under the zero-hinge touching-two-tetrahedra balance $B_{{}^8\mathrm{Be}} = 2 B_{{}^4\mathrm{He}} - V_{\mathrm{coul}}$ with $0 < V_{\mathrm{coul}} < 2 B_{{}^4\mathrm{He}}$, consistent with the two-alpha cluster structure of ${}^8\mathrm{Be}$ \cite{ikeda-takigawa-horiuchi1968,saito1969}, both ${}^4\mathrm{He}$ and ${}^8\mathrm{Be}$ have strictly positive total binding while two-cluster breakup is strictly exothermic, and adding one $0p$-shell nucleon of attraction $\Delta B_{\mathrm{val}}$ and Pauli promotion cost $\Delta E_{\mathrm{Pauli}}$ yields negative single-nucleon separation energy if and only if Pauli promotion exceeds valence attraction:
   $$
     0 < B_{{}^4\mathrm{He}}, \qquad
     0 < B_{{}^8\mathrm{Be}}, \qquad
     2 B_{{}^4\mathrm{He}} - B_{{}^8\mathrm{Be}} = V_{\mathrm{coul}} > 0, \qquad
     \bigl((B_{{}^4\mathrm{He}} + \Delta B_{\mathrm{val}} - \Delta E_{\mathrm{Pauli}}) - B_{{}^4\mathrm{He}} < 0 \iff \Delta B_{\mathrm{val}} < \Delta E_{\mathrm{Pauli}}\bigr).
   $$

4. *Isobaric $Q_{\beta^-}$ regime conservation across all $A \ge 3$ and ${}^3\mathrm{H} \to {}^3\mathrm{He}$ mirror exothermicity.* Define the neutral-atom $\beta^-$ release operator $Q_{\beta^-}^{\mathrm{uni}}(Q_n, B, B_e; Z, N) := Q_n + (B(Z + 1, N - 1) - B(Z, N)) + (B_e(Z + 1) - B_e(Z)) \in R$ ([Euclidean Cottingham neutron--proton splitting proposition](#prop:cottingham-np-split), [energy balance of a $\beta$ decay](#def:Q-value-transition)); for $Q_n$ cf. \cite{cottingham1963}. Along every $\beta^-$ transition $(Z_b, N_b) \to (Z_b + 1, N_b - 1)$ with $1 \le Z_b$, $1 \le N_b$, and $3 \le Z_b + N_b$, mass number and both topological classifiers $\Psi$ and $\Phi$ are conserved identically, while the $A = 3$ mirror transition $(1, 2) \to (2, 1)$ evaluates entirely inside $\mathsf{SubTet}$ and is strictly exothermic:
   $$
     (Z_b + 1) + (N_b - 1) = Z_b + N_b, \qquad
     \Psi(Z_b + 1, N_b - 1) = \Psi(Z_b, N_b), \qquad
     \Phi(Z_b + 1, N_b - 1) = \Phi(Z_b, N_b),
   $$
   $$
     Q_{\beta^-}^{\mathrm{uni}}(Q_n, B_{\mathrm{uni}}, B_e; 1, 2) = Q_n - \Delta E_C + (B_e(2) - B_e(1)) > 0.
   $$
