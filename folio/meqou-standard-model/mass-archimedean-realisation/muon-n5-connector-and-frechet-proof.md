*Item 1.* Taking inverses on both sides of $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ in $G$ gives $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1} = \sigma_1^{-1}\sigma_0^{-1}\sigma_1^{-1}$. Since $\beta_e^{-1} = (\sigma_0\sigma_1\sigma_0)^{-1} = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, substituting into $\gamma_{\mu e} = \beta_\mu\beta_e^{-1}$ yields
$$
\gamma_{\mu e} = \sigma_0^4\sigma_1^{-1}(\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}) = \sigma_0^4(\sigma_1^{-1}\sigma_0^{-1}\sigma_1^{-1})\sigma_0^{-1} = \sigma_0^4(\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1})\sigma_0^{-1} = \sigma_0^3\sigma_1^{-1}(\sigma_0^2)^{-1}.
$$
Conjugating by $(\sigma_0^2)^{-1}$ cancels two factors of $\sigma_0$ on the left and $(\sigma_0^2)^{-1}\sigma_0^2 = 1$ on the right:
$$
(\sigma_0^2)^{-1}\gamma_{\mu e}\sigma_0^2 = (\sigma_0^2)^{-1}\sigma_0^3\sigma_1^{-1}(\sigma_0^2)^{-1}\sigma_0^2 = \sigma_0\sigma_1^{-1} = V.
$$
By induction on $n \in \mathbb{N}$, $(\sigma_0^2)^{-1}\gamma_{\mu e}^{n+1}\sigma_0^2 = \bigl((\sigma_0^2)^{-1}\gamma_{\mu e}^n\sigma_0^2\bigr)\bigl((\sigma_0^2)^{-1}\gamma_{\mu e}\sigma_0^2\bigr) = V^n\cdot V = V^{n+1}$, giving $(\sigma_0^2)^{-1}\gamma_{\mu e}^2\sigma_0^2 = V^2 = W_{4_1}$ at $n = 2$ and $(\sigma_0^2)^{-1}\gamma_{\mu e}^3\sigma_0^2 = V^3 = W_{\mathrm{Bor}}$ at $n = 3$. Finally, associativity factors $\beta_\mu = \sigma_0^3(\sigma_0\sigma_1^{-1}) = \sigma_0^3 V$, and the tau word is the muon word with two more crossings on the first pair of strands, $\beta_\tau = \sigma_0^6\sigma_1^{-1} = \sigma_0^2\beta_\mu$, so $\gamma_{\tau\mu} = \beta_\tau\beta_\mu^{-1} = \sigma_0^2$: the step from the muon to the tau adds one full twist of two strands and no photon vertex.

*Item 2.* Expanding $\bigl((q, dq) - 1\bigr)^2(M_\mu, dM_\mu) = (q, dq)^2(V_{4_1}, 0)$ in $R[\varepsilon]/(\varepsilon^2)$ equates the base components to $(q - 1)^2 M_\mu = q^2 V_{4_1}$ and the tangent components to
$$
(q - 1)^2\,dM_\mu + 2(q - 1)M_\mu\,dq = 2 q V_{4_1}\,dq.
$$
Multiplying the tangent identity by $q$ and replacing $q^2 V_{4_1}$ with $(q - 1)^2 M_\mu$ gives
$$
q(q - 1)^2\,dM_\mu + 2 q(q - 1)M_\mu\,dq = 2(q - 1)^2 M_\mu\,dq,
$$
which rearranges to $(q - 1)\bigl(q(q - 1)\,dM_\mu + 2 M_\mu\,dq\bigr) = 0$. Multiplying on the left by $(q - 1)^{-1} \in R^\times$ yields $q(q - 1)\,dM_\mu = -2 M_\mu\,dq$. Next, expanding $(M_\mu, dM_\mu)(C_p, C_p'\,dq) - (K_{12}, dK_{12}) = (r_{pe}, 0)$ gives $M_\mu C_p = r_{pe} + K_{12}$ on the base component and $C_p\,dM_\mu + M_\mu C_p'\,dq = dK_{12}$ on the tangent component. Multiplying the tangent equation by $2$ and substituting $2 M_\mu\,dq = -q(q - 1)\,dM_\mu$ eliminates $dq$ to give
$$
\bigl(2 C_p - q(q - 1)C_p'\bigr)\,dM_\mu = 2\,dK_{12},
$$
and multiplying both sides by $(r_{pe} + K_{12})K_{12}$ while substituting $r_{pe} + K_{12} = M_\mu C_p$ on the right produces $(r_{pe} + K_{12})\bigl(2 C_p - q(q - 1)C_p'\bigr)(K_{12}\,dM_\mu) = (2 K_{12} C_p)(M_\mu\,dK_{12})$. Because $q\cdot q^{-1} = 1$, expanding $(q - q^{-1})^2 + 4 = q^2 + 2 + q^{-2} = (q + q^{-1})^2$ gives $h^2 + 4 = (q + q^{-1})^2$ and $q h = q^2 - 1$. Finally, when $z(q^2 + 1) = q^3$, multiplying $z^2 - h z - 1$ by $(q^2 + 1)^2$ yields
$$
\bigl(z(q^2 + 1)\bigr)^2 - h(q^2 + 1)\bigl(z(q^2 + 1)\bigr) - (q^2 + 1)^2 = q^6 - (q h)q^2(q^2 + 1) - (q^2 + 1)^2 = -(q^4 + q^2 + 1),
$$
so multiplying $h^5 z(z^2 - h z - 1)$ by $q^2(q^2 + 1)^3$ produces $-(q h)^5(q^4 + q^2 + 1) = -(q^2 - 1)^5(q^4 + q^2 + 1)$.
