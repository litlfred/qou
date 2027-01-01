*The [symbolic $Q$-value](#prop:neutron-qvalue-symbolic) evaluated at $q = q_0$ and compared with measurement.* The order-zero energy scale $m_e/(q_0(q_0-1))$ is $0.98\%$ smaller than the tower-summed $E_0$.

**Numerical evaluation**

At $q_0 \approx 1.110$ and $m_e \approx 0.511$ MeV:

$$
  \mathfrak{Q}_\beta
  \approx
  0.4491 \text{ MeV}
  \qquad
  (\text{CODATA: } 0.7823 \text{ MeV},
  \quad -42.59\%).
$$

The $-333.2$ keV miss is reported as it stands. With the order-zero $E_0$ the same trace gives $0.4447$ MeV ($-43.16\%$). The $z = q^3/(q^2+1)$ $c_k$ ladder that would correct this base is not yet derived, and a cosine phase cannot close it, because $\cos\alpha \le 1$ while the base needs a factor above $1$ ([cos-resummation](#prop:q-beta-cos-resummation)).

The value recorded in the main comparison table is not this one. The scored $\mathfrak{Q}_\beta$ applies the $T^3$ weight split of the $z = q^3/(q^2+1)$ trace to the $\gamma\gamma$ base $V^3 = (\sigma_0\sigma_1^{-1})^3$:

$$
  \mathfrak{Q}_\beta^{\mathrm{scored}}
  =
  \bigl|\varepsilon_{\mathrm{flavour}}(V^3)\bigr|\,E_0
  =
  \frac{(q_0^2-1)\,\lvert P(q_0)\rvert}{q_0^4\,(q_0^2+1)^3}\,E_0
  \approx 0.3254 \text{ MeV}
  \qquad (-58.40\%),
$$

with $P(q) = q^{12} - 3q^{10} + 3q^8 - 5q^6 + 3q^4 - 3q^2 + 1$. The $\Delta$ value $0.4491$ MeV above is kept as an unscored comparison. Read as $\mathfrak{Q}_\beta$, the scored value gives $\mathfrak{m}_n - \mathfrak{m}_p = \mathfrak{Q}_\beta + m_e \approx 0.8364$ MeV ($-35.3\%$).

The decay functional is the [sector mass](#def:sector-labelled-mass) of the neutron sector minus that of the proton sector (named choice N33). For it, conjecture C1, that the decay functional is the $T^3$ weight-space trace, is a theorem. Equivalently, the weak vertex enters the pivotal quantum trace over the nucleon charge sector $W_{\mathfrak{p}} \oplus W_{\mathfrak{n}}$ as the isospin commutator $[E, F] = (K - K^{-1})/(q - q^{-1})$. The scored value stays conditional on C2 (both nucleon elements are $V^3$) and C3 (the scale). Then

$$
  \varepsilon_{\mathrm{flavour}}(V^3)
  = \frac{h\,\chi(V^3)}{[2]_q^3},
$$

where $\chi(V^3)$ is the trace of $V^3$ on $W_{\mathfrak{p}}$, equal to its trace on $W_{\mathfrak{n}}$. All flavour content of the scored functional is the factor $h/[2]_q^3$.

**The pivot does not commute with the weak vertex (comparison)**

The pivot of the pivotal quantum trace is $K = \mathrm{diag}(q, q^{-1})$ on each strand, and the $\beta^-$ vertex is the lowering operator $F$. They do not commute:

$$
  K F K^{-1} = q^{-2} F,
  \qquad
  K E K^{-1} = q^{2} E,
$$

so the $\beta^+$ relation is the bar image ($q \leftrightarrow q^{-1}$) of the $\beta^-$ one. A static cell that reads the two nucleon weights without moving the pivot past the vertex leaves out the factor $q^{-2}$. The same cell counts each of the three strands as $2$, the trace of the identity, where the pivotal trace of $K \otimes K \otimes K$ is $[2]_q^3$. Restoring both multiplies the static cell by

$$
  c(q) = q^{-2}\Bigl(\frac{[2]_q}{2}\Bigr)^{3} \approx 0.82499 \quad (q = q_0).
$$

Applied to the per-state cell $0.9483442$ MeV this gives $\mathfrak{Q}_\beta \approx 0.7823772$ MeV ($+0.0056\%$ against $0.7823336$ MeV) and $\mathfrak{m}_n - \mathfrak{m}_p \approx 1.2933762$ MeV ($+0.0034\%$). Applied to the weight-space log splitting $2E_0 \ln q \approx 0.9484638$ MeV it gives $0.7824759$ MeV ($+0.018\%$). The two static cells differ by $1.3 \times 10^{-4}$ and neither is yet derived as the decay functional, so these are comparisons, not predictions. The side is fixed by the label ruling: $d$ sits on the $K = q$ line, so $\beta^-$ ($d \to u$) is $F$, not $E$. In the pivotal functional $X \mapsto \mathrm{tr}(KX)$ the factor is a twisted-trace (KMS) property, $\mathrm{tr}(K F X) = q^{-2}\,\mathrm{tr}(K X F)$: the vertex read before and after the state differ by $q^{-2}$, and $\beta^+$ carries $q^{2}$. Because the factor reverses under $q \leftrightarrow q^{-1}$ it belongs to the transition, not to either static sector mass. With the static splitting $\Delta = 2E_0 \ln q$ the factor reads $q^{-2} = e^{-\Delta/E_0}$, a detailed-balance weight at scale $E_0$; this reading is a remark, not a step of the comparison. Which ordering is the forward decay is a premise of the comparison.
