The torus knots embeddable on $\Sigma_4$ form a **complete, self-dual basis** for the regular representation of the Iwahori--Hecke algebra $H_n(q)$. The $Q$-value of :refterm[beta decay]{#meqou-standard-model:beta-decay-skein} is the spectral decomposition of the decay operator in this basis. The decomposition is **exact and finite**. It terminates at degree $2$ because the embeddability bound on $\Sigma_4$ kills all higher jets.

**The six embeddable torus knots on $\Sigma_4$**

See [Table 1](#tbl:spectral-decomposition-qvalue-table1-data).

Degree-$1$ knots are already encoded in $\mathcal{Q}_{\mathrm{bare}}$ through distinct vertex weights ($\mathfrak{p} {}^i\!\oplus_j \mathfrak{p}$, $\mathfrak{n} {}^i\!\oplus_j \mathfrak{n}$, $\mathfrak{p} {}^i\!\oplus_j \mathfrak{n}$ — inter-particle Hopf links with crossing indices $i, j$), so $F = 1$ for shells $1$–$4$. The active correction comes from degree-$2$ knots only.

**Jet bundle structure**

The knot operators form a **jet bundle over the exceptional divisor chain** of $\Sigma_g$. The jet index is the Gröbner--Shirshov class (the degree in the degree tower) of each torus knot.

See [Table 2](#tbl:spectral-decomposition-qvalue-table2-data).

The jet decomposition is exact and finite. This finiteness arises not from truncation, but from the finite dimensionality of the regular representation of $H_n(q)$ on $\Sigma_g$. Completeness follows from the self-duality $\tau(r,s) \leftrightarrow \tau(s,r)$ and the Rosso–Jones expansion. Every irrep of $H_n(q)$ is recoverable from the torus knot invariants. Consequently, the knots form a complete orthogonal basis under the Markov trace inner product.

**Geometric interpretation**

Each factor in $Q$ reads geometrically:

See [Table 3](#tbl:spectral-decomposition-qvalue-table3-data).

The ratio $\hbar_q / \ln q = 0.9496$ is the **discretisation correction**. The exceptional divisors are $q$-spaced (discrete), not $e$-spaced (continuous).

**Shell correction proportions**

The product $\prod F(\tau, N)$ reduces to two categorically defined proportions for shells $\geq 5$ ($N > 28$):

**Degree-2 shell factor** ($F_{\mathrm{deg2}}$).
For shells at degree $2$ in the torus knot tower, the two embeddable degree-$2$ knots $\tau(2,9)$ and $\tau(3,4)$ contribute a **Rosso--Jones weighted average**:

$$
  F_{\mathrm{deg2}}
  = \frac{
      J(\tau(2,9)) \cdot \mathrm{tr}_M(\tau(2,9) \cdot \Delta_\beta)
    + J(\tau(3,4)) \cdot \mathrm{tr}_M(\tau(3,4) \cdot \Delta_\beta)
    }{
      \bigl(J(\tau(2,9)) + J(\tau(3,4))\bigr)
      \cdot \mathrm{tr}_M(\Delta_\beta)
    }
  \approx 3.6844,
$$

where $J(\tau(r,s)) = \sum_{\lambda \vdash r} d_\lambda(q) \cdot \omega_\lambda^s$ is the Rosso--Jones invariant (the quantum-dimension weighted trace of the full twist on each irrep of $H_r(q)$), and $\Delta_\beta = T_{\mathrm{mix}} - T_{nn}$ is the beta-decay difference operator. The Rosso--Jones weights are the [canonical inner product on $R(H_r(q))$](#meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form). Schur orthogonality forces this structure; they assign each degree-$2$ knot its Rosso--Jones invariant $J(\tau)$ with zero fitting freedom.

At $q = q_0$, with the $\mathfrak{sl}_2$ quantum dimensions $d_\lambda(q) = \prod_{\square}[2+c(\square)]_q/[h(\square)]_q$ (so $d_{(1^3)} = 0$), $J(\tau(2,9)) \approx 7.3936$ and $J(\tau(3,4)) \approx 16.3851$, giving $\tau(3,4)$ approximately $2.216\times$ the weight of $\tau(2,9)$. With these weights and the Markov traces at $z = q^3/(q^2+1)$ — $\mathrm{tr}_M(\tau(2,9)\cdot\Delta_\beta) \approx 0.89764$, $\mathrm{tr}_M(\tau(3,4)\cdot\Delta_\beta) \approx 0.91725$, and $\mathrm{tr}_M(\Delta_\beta) \approx 0.24730$ (for $\Delta_\beta = \sigma_0\sigma_1^{-1}$) — the displayed ratio evaluates to $F_{\mathrm{deg2}} \approx 3.6844 > 1$, so it acts as an amplification rather than a suppression.

**Kummer tower decomposition.**
The two degree-$2$ knots correspond to the prime factorisation of the Euler characteristic $|\chi(A)| = 6 = 2 \times 3$ through the Kummer tower filtration ([Kummer filtration](#meqou-foundations:rem:kummer-filtration-obstruction)):

- $\tau(3,4)$ has $s = 4 = 2^2$. This is the **$\mu_2$ branch** of the Kummer tower (even/odd parity).
- $\tau(2,9)$ has $s = 9 = 3^2$. This is the **$\mu_3$ branch** (threefold symmetry).

The Chinese Remainder Theorem decomposition $\mathbb{Z}/6\mathbb{Z} \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z}$ produces exactly these two independent components. The theorem goes back to a problem of Sun Zi, and Qin Jiushao gave a general method in 1247 \cite{shen1988}. The Rosso--Jones weights are the quantum dimensions of the corresponding Kummer components. $J(\tau(3,4)) > J(\tau(2,9))$ because the $\mu_2$ component (parity) possesses a larger quantum dimension in the degree-$2$ representation ring than the $\mu_3$ component (threefold symmetry).

**Pauli exclusion factor** ($F_{\mathrm{Pauli}}$).
For magic-number neutron shells ($N \in \{2, 8, 20, 28, 50, 82, 126\}$), the filled shell projects onto the alternating irrep $(1^3)$ via the Young symmetrizer $e_{(1^3)}$:

$$
  F_{\mathrm{Pauli}}
  = \frac{|\mathrm{tr}_{\mathrm{alt}}(\Delta_\beta)|}
         {|\mathrm{tr}(\Delta_\beta)|}
  = \frac{|\lambda_{\mathrm{alt}}|}{|\lambda_{\mathrm{sym}}|},
$$

where $\mathrm{tr}_{\mathrm{alt}}$ evaluates each Hecke word $w$ with eigenvalue $(-q^{-1})^{\ell(w)}$ (alternating channel) and $\mathrm{tr}$ uses $q^{\ell(w)}$ (symmetric channel). This evaluates the ratio of alternating to symmetric eigenvalues of $\Delta_\beta$ in the $6 \times 6$ regular representation of $H_3(q)$. These character evaluations do not involve the Markov parameter. For $\Delta_\beta = \sigma_0\sigma_1^{-1}$ both characters equal $1$, so this character ratio equals $1$, whereas the Markov-trace Pauli quotient in part (iii) of the corollary vanishes identically at $z = q^3/(q^2+1)$ because $y_{(1^3)} = 0$.

**Combined formula.**
For a $\beta^-$ decay with the converting neutron in shell degree $d$ and neutron occupation parity $p$:

$$
  Q
  = \mathcal{Q}_{\mathrm{bare}}
    \times F_{\mathrm{deg2}}^{[d \geq 2]}
    \times F_{\mathrm{Pauli}}^{[N \in \mathrm{magic}]},
$$

where $[\cdot]$ is the Iverson bracket. At $z = q^3/(q^2+1)$, $F_{\mathrm{deg2}} \approx 3.6844$ and the Markov-trace Pauli factor vanishes on filled shells (such as ${}^{137}\mathrm{Cs}$ with $N = 82$).

**Benchmark $Q$-values at $z = q^3/(q^2+1)$**

The bare term and the combined formula, evaluated at the proton-anchored $q_0$ with $z = q^3/(q^2+1)$, the normalisation $|\log_q(P_{\mathrm{dau}}/P_{\mathrm{par}})|\cdot\hbar_q\cdot m_e/3$ of the corollary, and nucleons ordered protons first. This order is an assumption: no canonical order has been derived, and the bare term depends on it, by up to a factor of about $20$ among the $13$ orders tested. The factor $F_{\mathrm{deg2}} \approx 3.6844$ is applied for converting-neutron shells $\geq 5$; for ${}^{137}\mathrm{Cs}$ at $N = 82$, the Markov-trace Pauli factor gives $0$. ${}^{3}\mathrm{H}$ ($N = 2$) and ${}^{14}\mathrm{C}$ ($N = 8$) also fill a shell, but lie in shells $1$–$4$, where $F = 1$; read literally, part (iii) of the corollary would give $Q = 0$ for them as well.

| Decay | $N$ | Shell | $\mathcal{Q}_{\mathrm{bare}}$ (MeV) | Error | Combined $Q$ (MeV) | Error | $Q_{\mathrm{exp}}$ (MeV) |
|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| ${}^{3}\mathrm{H}$ | $2$ | $1$ | $\approx 0.04553$ | $+144.7\%$ | $\approx 0.04553$ | $+144.7\%$ | $0.01861$ |
| ${}^{14}\mathrm{C}$ | $8$ | $2$ | $\approx 0.30174$ | $+92.8\%$ | $\approx 0.30174$ | $+92.8\%$ | $0.15648$ |
| ${}^{60}\mathrm{Co}$ | $33$ | $5$ | $\approx 0.16081$ | $-94.3\%$ | $\approx 0.59248$ | $-79.0\%$ | $2.8228$ |
| ${}^{90}\mathrm{Sr}$ | $52$ | $6$ | $\approx 0.08928$ | $-83.6\%$ | $\approx 0.32895$ | $-39.7\%$ | $0.54590$ |
| ${}^{137}\mathrm{Cs}$ | $82$ | $6$ | $\approx 0.29727$ | $-74.7\%$ | $0$ | $-100\%$ | $1.1756$ |
| ${}^{210}\mathrm{Bi}$ | $127$ | $8$ | $\approx 0.44652$ | $-61.6\%$ | $\approx 1.64516$ | $+41.5\%$ | $1.16270$ |

Every $Q_{\mathrm{exp}}$ is the ground-to-ground value (AME2020 \cite{ame2020tables} for ${}^{60}\mathrm{Co}$ and ${}^{137}\mathrm{Cs}$), since a mass difference with no excited states predicts nothing else. The bare term misses by $62$–$145\%$ and the combined formula by $40$–$145\%$; no entry is close. This table is therefore an unscored baseline. The scored ground-state $Q$ for the six emitters is the [three-dimensional binding difference](#meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta) $Q = Q_{\beta^-}(n) + \Delta B_{\mathrm{sym}} + \Delta B_{\mathrm{pair}} + \Delta B_{\mathrm{shell}} - \Delta E_C$ ([observation](#rem:qvalue-observation)), which has a median error of $\approx {{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.summary.median_abs_rel_err_3D_sylvester_watson_vs_gs_pct | precision: 3 }}\%$. It gives ${}^{60}\mathrm{Co}$ at $\approx {{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.benchmarks.60Co.Q_3D_sylvester_wigner_watson_gs_MeV | precision: 3 }}$ MeV and ${}^{210}\mathrm{Bi}$ at $\approx {{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.benchmarks.210Bi.Q_3D_sylvester_wigner_watson_gs_MeV | precision: 3 }}$ MeV, while ${}^{14}\mathrm{C}$ and ${}^{90}\mathrm{Sr}$ stay far off.

**Comparison with measured $Q$-values (negative result)**

The decomposition does not track measured $Q$-values, and it is not used to score them. Over $1018$ $\beta^-$ decays the bare term is anticorrelated with experiment: the Spearman rank correlation of $\mathcal{Q}_{\mathrm{bare}}$ with $Q_{\mathrm{exp}}$ is $\approx -0.375$. Its miss follows the Coulomb variable $Z^2/A^{1/3}$ (rank correlation $\approx -0.894$) more closely than it follows the mass number (rank correlation $\approx -0.464$), so the term carries no Coulomb or symmetry energy. These figures come from a preregistered probe (`computations/probes/qvalue_skein_flatness/`). The corollary stands as a statement about the skein polynomial; as a predictor of $Q$-values it is a negative result. The same computation reproduces Table 1 and the values of $J$ and $F_{\mathrm{deg2}}$ above.

**Error structure**

Let $\varepsilon = \delta q / q \approx 1.2 \times 10^{-8}$ (CODATA \cite{codata2022}). The parametric error is $O(\varepsilon)$, which is negligible. The structural errors are $O(1)$ relative to $\varepsilon$: at $z = q^3/(q^2+1)$ they are $62$–$145\%$ for $\mathcal{Q}_{\mathrm{bare}}$ and $40$–$145\%$ for the combined formula (table above), arising from nucleon ordering in $\mathcal{Q}_{\mathrm{bare}}$, degree-$2$ Rosso--Jones weighting over two knots, degree-tower truncation, and the vanishing of the $(1^3)$ Pauli branch. Whether the decomposition is complete is a separate claim; these residuals do not test it.
