**Homogeneity of the chain**

Induction along the 19-link derivation chain. At each step:

* **Base.** The categorical action $\mathfrak{S} = \mathrm{tr}(\Phi)$
  is a $\mathbb{Q}(q)$-valued endomorphism trace
  ([categorical-action](#meqou-foundations:def:categorical-action)) — dimensionless,
  living in $H^1$.
* **Frobenius pairing.** Preserves $\mathbb{Q}(q)$-rationality
  ([frobenius-pairing](#meqou-foundations:def:frobenius-pairing)); identifies
  $A \cong A^\vee$ in $H^0 \oplus H^1$.
* **Mass identity.** Introduces the *Frobenius norm* $\|\cdot\|$
  on $A$ ([mass-identity](#meqou-geometry-and-mass:def:mass-identity)) — the norm is
  itself a $\mathbb{Q}(q)$-valued Markov-trace expression in
  $H^0$, not an Archimedean absolute value. The single $H^0$
  insertion is multiplied by $m_e$ at the reporting step.
* **Hecke :refterm[descent]{#meqou-foundations:descent}.** $\Phi_{\mathrm{mass}}(\beta) \in H_n(q)$ is a
  $\mathbb{Q}(q)$-element of the Hecke algebra
  ([hecke-mass-element](#meqou-standard-model:def:hecke-mass-element)).
* **Markov trace.** $\mathrm{tr}_M : H_n(q) \to \mathbb{Q}(q)$
  ([jones-markov-trace](#meqou-foundations:thm:jones-markov-trace)).
* **Tower.** The mass-tower formula
  ([mass-endomorphism-tower](#meqou-standard-model:ident:mass-endomorphism-tower)) is
  built from Markov-trace expressions and rational coefficients in $z$,
  which are in $\mathbb{Q}(q)$, and from the terms
  $-\mathrm{Li}_2^q(-|V|)$, where $V$ is a Markov-trace expression. Such a
  term is an infinite series in $|V|$ with coefficients in $\mathbb{Q}(q)$.
  It is dimensionless, but it need not be in $\mathbb{Q}(q)$.
* **Meson sector.** The orthogonal $\mathrm{Vol}(\mathrm{Hopf}) = 0$
  class supplies the single meson scale $m_\pi$, independent of
  $(m_e, q_0)$ (the Hopf-link complement has zero hyperbolic volume).
  $\mathfrak{Q}_\beta$, the $\mathrm{Cal}_q$ proxy, is reproduced from $m_e$ and the
  already-pinned $q_0$ only as a calibration cross-check ([calibration inputs](#meqou-standard-model:rem:calibration-inputs)). That cross-check uses only fixed scales,
  so the :refterm[descent]{#meqou-foundations:descent} obstruction
  class
  ([motivic perpetual obstruction theorem](#meqou-foundations:thm:motivic-perpetual-obstruction))
  is normalised by the already-fixed scales, not by a fourth input.

The dimensional factors $m_e$ and $m_\pi$ enter only at the final
reporting step
([tower-binding-energy](#meqou-standard-model:rem:tower-binding-energy)),
multiplying the dimensionless tower expression to give a value in
energy units. The composite functional is therefore
$\mathfrak{m}(X) = m_e^a m_\pi^c \cdot Q_X(q_0)$ with
$a, c \in \mathbb{Z}_{\geq 0}$ and $Q_X(q_0)$ dimensionless. If $X$ has no
tower terms, then $Q_X \in \mathbb{Q}(q)$.

The discipline is a **structural assumption**, not a derived result: its
content is the mass-factorisation hypothesis of the three-calibration
discipline. What the walk above shows is
that the assumption is **consistent with** the chain as far as the chain is
realised.
The chain does not pass through hyperbolic volumes at the tower step:
[the first terms of the tower are not volumes](#meqou-standard-model:prop:short-smoothings-volume-zero).
Every step that *is* realised is homogeneous: it is $m_e^a m_\pi^c$ times a
dimensionless function of $q_0$.
