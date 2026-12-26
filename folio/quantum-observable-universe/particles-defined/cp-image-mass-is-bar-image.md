*Let $R$ be a commutative ring and $q, q^{-1} \in R$ with $q q^{-1} = 1$. For a three-strand braid word $\beta$ with $p$ positive and $n$ negative letters let $\bar\beta$ be its mirror ($\sigma_i^{\varepsilon} \mapsto \sigma_i^{-\varepsilon}$, letters kept in order), let $K = \operatorname{diag}(q, q^{-1})$, and let*
$$
m_q(\beta) \;=\; q^{-2p} q^{2n} \operatorname{tr}\bigl(K^{\otimes 3} \rho_q(\beta)\bigr)
$$
*be the framing-corrected [mass](#def:mass-identity). The CP image of $\beta$ is the mirror word read with the dual weights $K^{-1}$ and its own framing correction: $m^{CP}_q(\beta) = q^{-2n} q^{2p} \operatorname{tr}\bigl((K^{-1})^{\otimes 3} \rho_q(\bar\beta)\bigr)$. For a function of $(q, q^{-1})$, its bar image exchanges $q$ and $q^{-1}$.*

1. *(Mirror.) With no hypothesis on $q$ (reading $\rho_q(\sigma_i^{-1})$ as the literal inverse-crossing matrix), $\operatorname{tr}(K_q^{\otimes 3}\rho_q(\bar\beta)) = \operatorname{tr}(K_{q^{-1}}^{\otimes 3}\rho_{q^{-1}}(\beta))$.*
2. *(CP image.) $m^{CP}_q(\beta) = m_{q^{-1}}(\beta)$. Hence $m^{CP}_q(\beta) = m_q(\beta)$ if and only if $m_q(\beta)$ is bar invariant.*
3. *(Electron.) For the electron $\sigma_0\sigma_1\sigma_0$, $m^{CP}_q = q^6 m_q$, with $\operatorname{tr}(K^{\otimes 3}\rho_q) = q^6 + q^4 + q^2 + 1$. Over a domain with $q^6 \ne 1$ and nonzero electron mass, the CP image of the electron does not have the electron's mass.*
4. *(Muon.) For $\sigma_0^4\sigma_1^{-1}$, $q^{12} m_q = (q^2 + 1)(q^8 + q^4 - q^2 + 1)$ and $m^{CP}_q = q^2(q^2 + 1)(q^8 - q^6 + q^4 + 1)$; these closed forms are proved.*

Read off the closed forms of part 4 (not formalised), the muon ratio is not a power of $q$, so no framing normalisation $c^{\text{writhe}}$ removes the mismatch. So, with the [antiparticle](#def:antiparticle) taken as the CP image at a fixed $q$, "every antiparticle has its particle's mass" is not a theorem: it is the bar invariance of the mass, which fails for the electron (part 3), and the muon values show the same for $\sigma_0^4\sigma_1^{-1}$. Equality holds when the antiparticle is read at $q^{-1}$, which is the content of [the antiparticle mass readout](#def:antiparticle-mass-readout). The dual weights alone change nothing (the dual-weight trace identity), so the CP image reads exactly like the mirror.
