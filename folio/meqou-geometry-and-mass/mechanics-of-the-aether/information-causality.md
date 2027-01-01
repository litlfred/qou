This remark places the :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} (QOU) within information-theoretic physics. The energy $\mathfrak{E} = \mathfrak{m}\,c_q^2$ ([mass--energy equivalence](#meqou-foundations:prop:mass-energy)) and the derived :refterm[speed of light]{#meqou-foundations:information-speed-of-light} $c_q = 1/(q-1)$ connect the QOU to established information bounds.

**1. The light cone is the Lieb--Robinson cone.**
The causal boundary arises from the $q$-connection decomposition $A_q = q^{-1}A + \hbar_q\iota_\xi A\varTheta$. The boundary at $|Z| = c_q$ in the contact affine coordinate ([contact affine chart](#meqou-foundations:def:contact-affine-chart)) is the locus where horizontal spatial diffusion matches vertical Reeb advance. Outside this cone, the Lieb--Robinson bound enforces exponential suppression of correlations. Causality follows directly from the ratio of spatial to temporal information flow.

**2. The speed of light varies with $q$.**
The speed of light $c_q = 1/(q-1)$ depends on the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}. At the Big Bang ($q \to \infty$), $c \to 0$. As the universe classicalises ($q \to 1$), $c \to \infty$. At the present epoch $q = q_0$, $c \approx 9.093$ in Reeb units.

**3. The Margolus--Levitin bound and $c_q$.**
The Margolus--Levitin theorem of Norman Margolus and Lev B. Levitin \cite{margolus1998} bounds the orthogonal-state transition rate by $2\mathfrak{E}/\pi\hbar$ \cite{lloyd2000}. The energy is $\mathfrak{E} = \mathfrak{m}\,c_q^2 = \mathfrak{m}/(q-1)^2$ and the operation count is $n_R(q) = 1/\hbar_q$. The bound is:

$$
  n_R(q)  \leq  \frac{2\mathfrak{m}}{\pi\hbar_q(q-1)^2}.
$$

The Reeb dynamics saturates this bound up to the factor $2/\pi$.

**4. Bremermann's limit and :refterm[information bandwidth]{#information-bandwidth}.**
Bremermann's limit states that a system processes at most $mc^2/h$ bits per second (cf. Seth Lloyd's mass-energy ceilings on physical computation \cite{lloyd2000}). The bandwidth is:

$$
  \mathfrak{B}(q)
  =  \frac{q\eta_q}{(q-1)^2}
  \quad \text{($q$-bits per Planck time)}.
$$

At $q = q_0$, $\mathcal{B} \approx 82$ $q$-bits per :refterm[Planck time]{#planck-time}.

**5. Pawlowski's information causality.**
Information causality \cite{pawlowski2009} restricts the accessible information Bob gains from Alice. In the QOU, the Lieb--Robinson bound ensures exponential decay outside the $|Z| = c_q$ cone.

**6. The Bekenstein bound and fibre entropy.**
The Bekenstein bound of Jacob D. Bekenstein \cite{bekenstein1981} limits the entropy to $S \leq 2\pi RE / \hbar c$. The QOU fibre entropy is bounded by $\eta_q$ per operation:

$$
  S_{\mathrm{fibre}}  \leq  \eta_q
  =  \frac{2q - 1}{q^3}.
$$

**7. Summary.**
Every classical information and computation bound above \cite{margolus1998,lloyd2000,pawlowski2009,bekenstein1981} descends from two :refterm[aether]{#meqou-annexes:aether} quantities: the causal cone $|Z| = c_q$ with $c_q = 1/(q-1)$, and the per-operation fibre-entropy ceiling $\eta_q = (2q - 1)/q^3$. The cone fixes the Lieb--Robinson / information-causality light cone and the $q$-dependent speed of light; the entropy ceiling caps the Margolus--Levitin operation rate, the Bremermann bandwidth $\mathfrak{B}(q)$, and the Bekenstein entropy. Causality, processing rate, and entropy are thus one $q$-parametrised family.
