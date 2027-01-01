None of the statements below is part of [the proposition](#prop:koide-fibre-generation-weight) or used in its proof.

**Where the dimension weights come from.** The proposition assumes the sector weights $w_{\mathrm{s}} = c(n^3 - 2n)$ and $w_{\mathrm{m}} = c \cdot 2n$. The intended source is a multiplicative dimension state that gives the fundamental object $V = V_{1/2}$ rank $n$, read through the Schur–Weyl decomposition $V^{\otimes 3} \cong V_{3/2} \oplus 2\,V_{1/2}$. That derivation is not carried out here.

**General rank.** With these weights the balance gives $Q(u) = (w_{\mathrm{s}} + w_{\mathrm{m}})/(3w_{\mathrm{s}}) = n^2/(3(n^2 - 2))$ whenever $S$ and $w_{\mathrm{s}}$ are units, and, when $3$ and $n^2 - 2$ are units in a ring of characteristic zero, $n^2/(3(n^2 - 2)) = 2/3$ only at $n = 2$; at $n = 3$ it is $3/7$. Over an ordered ring $3\lVert u \rVert^2 - S^2 = (u_0 - u_1)^2 + (u_1 - u_2)^2 + (u_2 - u_0)^2 \ge 0$, so $Q(u) \ge 1/3$, with equality exactly when $u_0 = u_1 = u_2$.

**No $q$ in the statement.** No deformation parameter $q$ enters the hypotheses, so the conclusion $3\lVert u \rVert^2 = 2S^2$ does not depend on $q$. On the denominator-cleared $q$-deformed idempotents at general $q$ both weights are expected to become $4(q^4 + q^2 + 1)$, which would again give $2/3$; this is not proved here.

**The exterior-rank condition.** At the symmetric point $q \to 1$, where the braiding becomes the classical flip, $\Lambda^2\tau(V)$ has rank $\binom{n}{2}$, and matching the rank-one volume object $\emptystrand$ of [the quantum observable universe](#meqou-foundations:def:quantum-observable-universe) gives the rank hypothesis. Read this way, it excludes the higher-rank bilinear-form fibre functors ($n \ge 3$) without a unitarity assumption. At $n = 2$ the standard bilinear form $E_{\mathrm{std}}(q) = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$ satisfies $E_{\mathrm{std}}(q)^2 = -q^{-1} I_2$ and $q\,E_{\mathrm{std}}(q)^{\mathsf{T}} E_{\mathrm{std}}(q) = \operatorname{diag}(q^{-1}, q)$, of trace $q + q^{-1}$. These matrix facts are a direct computation.

**Other functionals.** The ribbon-twisted pivotal functional is cyclic on $\operatorname{End}_R(\tau(V)^{\otimes 3})$ only at $q^2 = 1$, and the symmetrising Plancherel trace $\tau_0$ gives $Q = (1 + 2q^2 + 2q^4)/3$ ($5/3$ at $q = 1$). Neither claim is proved here.

**The pre-transcription curve.** On a single closed braid before transcription, the ribbon-twisted Markov functional uses the KMS density matrix $\rho_K = \operatorname{diag}(q, q^{-1})/[2]_q$ and gives the single-triplet curve
$$
Q_{\mathrm{piv}}(q) = \frac{[2]_q^{\,2}}{3\,[2]_{q^2}} = \frac{1}{3\,\operatorname{Tr}(\rho_K^2)} \in \bigl(\tfrac13, \tfrac23\bigr],
$$
which equals $\tfrac13\bigl(1 + \operatorname{sech}(2\ln q)\bigr)$ at $q = e^\lambda$ and reaches $2/3$ only at $q = 1$. The same post-transcription module trace $\operatorname{tr}_R$ is the one behind $\sin^2\theta_W(0) = 3/8$, $N_c = 3$ and the factor $1/\dim\tau(V) = 1/2$ in the electroweak scale.

**Sharp single-volume-rule obstruction.** Over any ordered ring, the Koide balance $3(m_e + m_\mu + m_\tau) = 2(\sqrt{m_e} + \sqrt{m_\mu} + \sqrt{m_\tau})^2$ enforces the strict lower bound $m_\tau > 13.927824\,m_\mu$ (approaching the algebraic asymptote $(2 + \sqrt{3})^2 = 7 + 4\sqrt{3}$ as $m_e / m_\mu \to 0$). Because a single volume rule across rungs $2$ and $3$ is bounded above by $m_\tau \le 2 m_\mu$, the Koide balance lies more than a factor of $6.9639$ above any single-volume-rule hierarchy, proving sharply why the two charged-lepton mass rules cannot collapse to one volume-only law.
