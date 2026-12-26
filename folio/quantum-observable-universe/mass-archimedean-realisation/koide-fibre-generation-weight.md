Koide's relation expresses block equipartition on three strands: the quotient $Q(u) = \lVert u \rVert^2 / (\sum_i u_i)^2$ equals $2/3$ precisely when the singlet and doublet Temperley–Lieb sectors of the three-generation space carry equal weight. On a single closed braid before transcription, the ribbon-twisted Markov functional entangles the strands through the KMS density matrix $\rho_K = \tfrac{1}{[2]_q}\operatorname{diag}(q, q^{-1})$ and yields the single-triplet curve
$$
Q_{\mathrm{piv}}(q) = \frac{[2]_q^{\,2}}{3\,[2]_{q^2}} = \frac{1}{3\,\operatorname{Tr}(\rho_K^2)} \in \bigl(\tfrac13, \tfrac23\bigr],
$$
which equals $\tfrac13\bigl(1 + \operatorname{sech}(2\ln q)\bigr)$ at $q = e^\lambda$, reaches $2/3$ only at $q = 1$, and approaches the Cauchy–Schwarz floor $1/3$ of equal-mass crystal degeneracy as $\operatorname{Tr}(\rho_K^2) \to 1$. By contrast, inter-generation and multi-particle operators act after transcription $\tau : \mathbf{C} \to \mathbf{Mod}_R$, where the canonical trace on endomorphisms is the module trace $\operatorname{tr}_R$ — the same post-$\tau$ module trace that gives $\sin^2\theta_W(0) = 3/8$, $N_c = 3$, and the factor $1/\dim\tau(V) = 1/2$ in the electroweak scale.

**Proposition.** *Let $u = (\sqrt{m_e}, \sqrt{m_\mu}, \sqrt{m_\tau})$ with $\sum_i u_i \neq 0$ satisfy the Schur–Weyl sector-balance condition $\lVert 3P_{\mathrm{std}}u \rVert^2 w_{\mathrm{s}} = \lVert 3P_{\mathbf{1}}u \rVert^2 w_{\mathrm{m}}$ on $\tau(V)^{\otimes 3}$ under a cyclic linear functional on the full post-$\tau$ endomorphism algebra $\operatorname{End}_R(\tau(V)^{\otimes 3})$. Then the weighting functional is a scalar multiple of the canonical module trace $\operatorname{tr}_R$, the classical exterior-rank condition $\operatorname{rank}\Lambda^2\tau(V) = \binom{n}{2} = 1$ of [the quantum observable universe](#def:quantum-observable-universe) fixes $n = \dim\tau(V) = 2$ ([spin labels](#prop:spin-labels)), and the Koide quotient equals*
$$
Q(u) = \frac{n^2}{3(n^2 - 2)} = \frac{2}{3}
$$
*identically at every $q$.*

*Proof.* The five steps hold directly over the ground field:

1. Expanding the singlet and doublet projections gives $9\lVert u \rVert^2 w_{\mathrm{s}} = 3(\sum_i u_i)^2(w_{\mathrm{s}} + w_{\mathrm{m}})$, hence $Q(u) = (w_{\mathrm{s}} + w_{\mathrm{m}})/(3 w_{\mathrm{s}})$. Over any ordered commutative ring, $3\lVert u \rVert^2 - (\sum_i u_i)^2 = (u_0 - u_1)^2 + (u_1 - u_2)^2 + (u_2 - u_0)^2 \ge 0$, so $Q(u) \ge 1/3$ with equality if and only if $u_0 = u_1 = u_2$.
2. Every cyclic linear functional $f(AB) = f(BA)$ on the full matrix algebra $\operatorname{End}_R(\tau(V)^{\otimes 3})$ vanishes on off-diagonal commutators and agrees on diagonal matrix units, so $f = c\,\operatorname{tr}_R$. By contrast, the ribbon-twisted pivotal functional is cyclic on $\operatorname{End}_R(\tau(V)^{\otimes 3})$ only at $q^2 = 1$ (where it is the unique weight covariant under $U_q(\mathfrak{sl}_2)$), and the symmetrising Plancherel trace $\tau_0$ gives $Q = (1 + 2q^2 + 2q^4)/3$ ($5/3$ at $q = 1$).
3. For a multiplicative dimension state assigning rank $n = \dim\tau(V)$ to the fundamental object $V = V_{1/2}$, the Schur–Weyl decomposition $V^{\otimes 3} \cong V_{3/2} \oplus 2\,V_{1/2}$ gives $w_{\mathrm{s}} = n^3 - 2n$ and $w_{\mathrm{m}} = 2n$, hence
$$
Q = \frac{n^2}{3(n^2 - 2)}, \qquad \frac{n^2}{3(n^2 - 2)} = \frac{2}{3} \iff n = 2 .
$$
4. At the symmetric point $q \to 1$ where the braiding becomes the classical flip, the exterior square $\Lambda^2\tau(V)$ has rank $\binom{n}{2} = n(n-1)/2$. Matching the rank-one volume object $\mathbf{1}$ of [the quantum observable universe](#def:quantum-observable-universe) gives $\binom{n}{2} = 1 \iff n(n-1) = 2 \iff n = 2$, algebraically excluding every higher-rank non-unitary bilinear-form fibre functor ($n \ge 3$, such as $Q = 3/7$ at $n = 3$) without invoking Hilbert-space unitarity or external classification theorems. At $n = 2$, the standard bilinear form $E_{\mathrm{std}}(q) = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$ satisfies $E_{\mathrm{std}}(q)^2 = -q^{-1} I_2$ and cleared positive diagonal Gram $q\,E_{\mathrm{std}}(q)^{\mathsf{T}} E_{\mathrm{std}}(q) = \operatorname{diag}(q^{-1}, q)$ of trace $q + q^{-1}$ rationally over the ground field.
5. Substituting $n = 2$ yields $w_{\mathrm{s}} = w_{\mathrm{m}} = 4$ (and $4(q^4 + q^2 + 1)$ on the denominator-cleared $q$-deformed idempotents at arbitrary $q$), hence $Q(u) = 2/3$ identically at every $q$. $\square$

Welded to $(m_e, m_\mu)$ at the proton-pinned parameter $q_0$, the monic quadratic resolvent for $Q = 2/3$ yields $m_\tau/m_e \approx 3477.4423$, whereas the pre-$\tau$ single-triplet curve $Q_{\mathrm{piv}}(q_0) = 1/(3\,\operatorname{Tr}(\rho_K^2))$ sits $1.07\,\%$ below $2/3$.
