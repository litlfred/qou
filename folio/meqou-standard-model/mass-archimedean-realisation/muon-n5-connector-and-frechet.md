Let $G$ be a group equipped with elements $\sigma_0, \sigma_1 \in G$ satisfying the three-strand Artin braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ (realized universally in the three-strand Artin braid group $B_3$ and internally in $\mathrm{Aut}\bigl((X \otimes X) \otimes X\bigr)$ for every object $X$ of every braided monoidal category $(\mathcal{C}, \otimes, \beta)$ in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe}, [Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)). Define the three-strand lepton words $\beta_e := \sigma_0\sigma_1\sigma_0$, $\beta_\mu := \sigma_0^4\sigma_1^{-1}$, and $\beta_\tau := \sigma_0^6\sigma_1^{-1}$, the elementary hyperbolic step $V := \sigma_0\sigma_1^{-1}$ \cite{manin-marcolli2002}, the figure-eight braid word $W_{4_1} := V^2 = (\sigma_0\sigma_1^{-1})^2$ \cite{kashaev1997,murakami-murakami2001}, the Borromean core word $W_{\mathrm{Bor}} := V^3 = (\sigma_0\sigma_1^{-1})^3$, and the relative transition connectors $\gamma_{\mu e} := \beta_\mu\beta_e^{-1}$ and $\gamma_{\tau\mu} := \beta_\tau\beta_\mu^{-1}$. Let $R$ be a commutative ring with first-order jet ring $R[\varepsilon]/(\varepsilon^2) = \{(x, dx) \mid x, dx \in R\}$ ($(a, da)(b, db) = (a b, a\,db + da\,b)$), let $q \in R^\times$ be an invertible :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} ([Aether Deformation Parameter](#meqou-foundations:def:aether-parameter)) such that $q - 1 \in R^\times$, and write $h := q - q^{-1} \in R$:

1. *Ring-free Artin $B_3$ conjugation from $\beta_\mu\beta_e^{-1}$ to $V$, $W_{4_1}$, and $W_{\mathrm{Bor}}$.* In $G$, the relative muon--electron connector reduces to $\gamma_{\mu e} = \sigma_0^3\sigma_1^{-1}(\sigma_0^2)^{-1}$, and conjugation by $(\sigma_0^2)^{-1}$ transports $\gamma_{\mu e}$ and its powers directly to $V$, $W_{4_1}$, and $W_{\mathrm{Bor}}$, while the tau--muon connector is the pure two-strand full twist:
$$
\begin{aligned}
(\sigma_0^2)^{-1}(\beta_\mu\beta_e^{-1})\sigma_0^2 &= V, \qquad (\sigma_0^2)^{-1}(\beta_\mu\beta_e^{-1})^2\sigma_0^2 = W_{4_1}, \\
(\sigma_0^2)^{-1}(\beta_\mu\beta_e^{-1})^3\sigma_0^2 &= W_{\mathrm{Bor}}, \qquad \beta_\tau\beta_\mu^{-1} = \sigma_0^2.
\end{aligned}
$$
2. *Division-free first-order jet Fréchet Jacobian and four-strand Markov boundary trace.* For any elements $dq, M_\mu, dM_\mu, V_{4_1}, C_p, C_p', K_{12}, dK_{12}, r_{pe}, z \in R$ satisfying the first-order jet carrier equation $\bigl((q, dq) - 1\bigr)^2(M_\mu, dM_\mu) = (q, dq)^2(V_{4_1}, 0)$, the first-order jet calibration equation $(M_\mu, dM_\mu)(C_p, C_p'\,dq) - (K_{12}, dK_{12}) = (r_{pe}, 0)$, and the four-strand canonical :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form} ([Hecke normal form in $H_n(q)$](#meqou-foundations:def:hecke-normal-form)) weight relation $z(q^2 + 1) = q^3$ \cite{jones1987,wenzl1988}, one has $M_\mu C_p = r_{pe} + K_{12}$, $h^2 + 4 = (q + q^{-1})^2$, and
$$
\begin{aligned}
q(q - 1)\,dM_\mu &= -2 M_\mu\,dq, \\
\bigl(2 C_p - q(q - 1)C_p'\bigr)\,dM_\mu &= 2\,dK_{12}, \\
(r_{pe} + K_{12})\bigl(2 C_p - q(q - 1)C_p'\bigr)(K_{12}\,dM_\mu) &= (2 K_{12} C_p)(M_\mu\,dK_{12}), \\
q^2(q^2 + 1)^3\bigl(h^5 z(z^2 - h z - 1)\bigr) &= -(q^2 - 1)^5(q^4 + q^2 + 1).
\end{aligned}
$$
