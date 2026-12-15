Let $K$ be a commutative ring, $q \in K$ with $\hbar_q = 1 - q^{-1}$ a unit, and $m_e, F \in K$; here $F$ stands for the value of the [Borromean observable](#def:f-bor-borromean-observable) and is a parameter. Let $\mathbb{F}$ be a nontrivial commutative ring with an element $\zeta$ satisfying $\zeta^2 - \zeta + 1 = 0$, so that $2[\zeta]$ is the [Bloch class of the figure-eight complement](#prop:pre-archimedean-figure-eight-bloch-class) and $4[\zeta] = 2 \cdot 2[\zeta]$ lies in the Bloch group $B(\mathbb{F})$. Let $E$ be a commutative $K$-algebra and $\iota \colon P(\mathbb{F}) \to E$ an additive map from the pre-Bloch group. Say that $\pi \in E$ satisfies the **pre-archimedean proton identity** when

$$
  \hbar_q^2 \, \pi = m_e \bigl( F\, \iota(4[\zeta]) - 12\, \hbar_q^2 \bigr) \quad \text{in } E .
$$

1. *Readout.* If $\pi$ satisfies the pre-archimedean identity and $r \colon E \to K$ is additive with $r(k x) = k\, r(x)$ for $k \in K$ and $r(1) = 1$, then $r(\pi) = m_e\, v\, F\, \hbar_q^{-2} - 12\, m_e$ with $v = r(\iota(4[\zeta]))$.
2. *Nothing is lost.* For $E = K$, an element $\pi \in K$ satisfies $\pi = m_e\, v\, F\, \hbar_q^{-2} - 12\, m_e$ with $v = \iota(4[\zeta])$ exactly when it satisfies the pre-archimedean identity.
3. *Two pins.* If $\mu \in E$ satisfies the [pre-archimedean lepton relation](#prop:muon-lepton-relation-pre-archimedean) with the same $\zeta$ and $\iota$, then $\pi$ satisfies the pre-archimedean identity exactly when $\pi = 2F\mu - 12\, m_e$.
4. *Consistency.* For every $\zeta$ with $\zeta^2 - \zeta + 1 = 0$, every $\iota$ and every $F$, the element $\pi = 2F\mu - 12\, m_e$ with $\mu = \hbar_q^{-2} m_e\, \iota(2[\zeta])$ satisfies the pre-archimedean identity.

The class $4[\zeta]$ is the class of the mapping torus $M_V$ of the letter $V = \sigma_1\sigma_2^{-1}$: the regular shape $\zeta$ solves all eight gluing equations of its four-tetrahedron triangulation \cite{thurston1978}. With $\mathbb{F} = \mathbb{C}$, $\zeta = e^{i\pi/3}$, $E = K = \mathbb{R}$ and $\iota$ the Bloch–Wigner regulator $D$, the volume is $D(4[\zeta]) = 4\,\mathrm{Cl}_2(\pi/3) = 2\,\mathrm{Vol}(4_1)$ \cite{neumann-zagier1985}, and item 1 gives back the [proton identity](#conj:proton-borromean-assembly) with $F = F_{\mathrm{Bor}}(q)$. So the factor $2$ and the period $\mathrm{Vol}(4_1)$ enter the identity only through one class and one archimedean readout, applied last. The constant $12$ is read by $r(1) = 1$, as itself.

The proposition does not prove the identity. Three things remain hypotheses: that the proton carries this class with the factor $\hbar_q^{-2}$, which item 3 reduces to the muon's hypothesis; the factor $F_{\mathrm{Bor}}$ with its normaliser $q^{-3}$ and sign; and the constant $12$, a [fitted input](#rem:calibration-inputs).
