Let $K$ be a commutative ring, $q \in K$ with $\hbar_q = 1 - q^{-1}$ a unit, and $m_e \in K$. Let $F$ be a nontrivial commutative ring with an element $\zeta$ satisfying $\zeta^2 - \zeta + 1 = 0$, so that $2[\zeta]$ is the [Bloch class of the figure-eight complement](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class) in the Bloch group $B(F)$. Let $E$ be a commutative $K$-algebra, with $K$ acting through $K \to E$, and $\iota \colon P(F) \to E$ an additive map from the pre-Bloch group. Say that $\mu \in E$ satisfies the **pre-archimedean lepton relation** when

$$
  \hbar_q^2 \, \mu = m_e \, \iota\bigl(2[\zeta]\bigr) \quad \text{in } E .
$$

1. *Readout.* If $\mu$ satisfies the pre-archimedean relation and $r \colon E \to K$ is additive with $r(k x) = k\, r(x)$ for $k \in K$, then $r(\mu)$ and $m_e$ satisfy the [lepton relation](#meqou-empirics:def:muon-lepton-relation) with volume $v = r(\iota(2[\zeta]))$: $r(\mu) = m_e\, v\, \hbar_q^{-2}$.
2. *Nothing is lost.* For $E = K$, an element $m_\mu \in K$ satisfies the lepton relation with $v = \iota(2[\zeta])$ exactly when it satisfies the pre-archimedean relation.
3. *Consistency.* For every $\zeta$ with $\zeta^2 - \zeta + 1 = 0$ and every $\iota$, the element $\mu = \hbar_q^{-2} m_e\, \iota(2[\zeta])$ satisfies the pre-archimedean relation.

With $F = \mathbb{C}$, $\zeta = e^{i\pi/3}$, $E = K = \mathbb{R}$ and $\iota$ the Bloch–Wigner regulator $D$, the volume is $D(2[\zeta]) = 2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(4_1)$ \cite{neumann-zagier1985}, and item 1 gives back the lepton relation as it is stated. So the period $\mathrm{Vol}(4_1)$ enters the muon relation only through one archimedean readout, applied last; before it, the relation is an identity between a ring element and a Bloch class. The proposition does not prove the relation: that the muon carries the Bloch class of its connector, with the factor $\hbar_q^{-2}$, is a choice of the model.
