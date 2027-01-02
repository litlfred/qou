The Lagrangian endomorphism $\Phi \in \mathrm{End}_{\mathbf{C}}(A)$ of the :refterm[categorical action]{#meqou-foundations:categorical-action} decomposes over the irreducible representations of $H_n(q)$. This decomposition and the Frobenius self-duality $A \cong A^\vee$ determine the specific knot operators that mediate any interaction and their corresponding weights.

**Channel decomposition**

Let $\{\tau(r_i, s_i)\}_{i=1}^{6}$ be the embeddable torus knots on $\Sigma_4$ and $\gamma_1, \gamma_2 \in H_3(q)$ two incoming particle states. For $q$ not a root of unity, $H_r(q)$ is semisimple, so by Wedderburn's theorem an endomorphism $\Phi$ that commutes with the central idempotents $e_\lambda$ splits into its isotypic pieces, $\Phi = \sum_{\lambda \vdash r} \Phi_\lambda$ with $\Phi_\lambda = e_\lambda \Phi e_\lambda$. The quantum dimension $d_\lambda(q)$ enters through the trace, not through $\Phi$: the Markov trace weights block $\lambda$ by $d_\lambda(q)$ ([RJ inner product](#meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form)), so the :refterm[categorical action]{#meqou-foundations:categorical-action} of two photons reads

$$
  \mathcal{S}(\gamma_1, \gamma_2)
  =
  \mathrm{tr}\!\left(
    \Phi \cdot \gamma_1 \cdot \gamma_2
  \right)
  =
  \sum_{\lambda}
  d_\lambda(q) \cdot
  \mathrm{tr}_\lambda\!\bigl(
    \beta(\tau_\lambda) \cdot \gamma_1 \cdot \gamma_2
  \bigr).
$$

The order of the factors matters: $H_3(q)$ is not commutative, and a trace is invariant only under cyclic rotation. $\mathrm{tr}_\lambda(\gamma_1\,\beta\,\gamma_2)$ is a rotation of $\mathrm{tr}_\lambda(\beta\,\gamma_2\,\gamma_1)$, not of $\mathrm{tr}_\lambda(\beta\,\gamma_1\,\gamma_2)$, and the two differ in general. In the two-dimensional block $(2,1)$ at $q = 2$, with $\Phi = T_1$, $\gamma_1 = T_2$ and $\gamma_2 = T_1T_2$, $\mathrm{tr}(\Phi\,\gamma_1\,\gamma_2) = -1$ while $\mathrm{tr}(\gamma_1\,\Phi\,\gamma_2) = 17/4$.

Several channels contribute at once because the sum has more than one nonzero term. The labelling of each irrep $\lambda$ by a torus knot $\tau(r,s)$ through the knot eigenbasis, which produces the words $\beta(\tau_\lambda)$, is a modelling assignment and is not proved.

**Multi-channel interpretation**

For Breit--Wheeler pair production $\gamma\gamma \to e^-e^+$, the full interaction is

$$
  \mathcal{S}(\gamma_1, \gamma_2)
  =
  \underbrace{d_{\mathrm{triv}}(q) \cdot P_{\unknot}}_{\text{elastic: polarisation change}}
  +
  \underbrace{d_{\Box}(q) \cdot P_{T_{2,1}}}_{\text{single crossing}}
  +
  \underbrace{d_{\Box\Box}(q) \cdot P_{T_{2,2}}}_{\text{Hopf link}}
  +
  \underbrace{d_{\yng(2,1)}(q) \cdot P_{T_{2,3}}}_{\text{trefoil}}
  +  \cdots
$$

All channels fire simultaneously. Two incoming photons can:

* change polarisation (trivial operator, no pair created),
* exchange a Hopf link ($T_{2,2}$),
* pass through the trefoil operator $T_{2,3}$; under the three-strand electron assignment ([electron](#meqou-standard-model:def:electron-knot)) the $e^-e^+$ pair is read from the $\sigma_0\sigma_1\sigma_0$ coefficient ([Breit--Wheeler pair production](#meqou-standard-model:def:breit-wheeler-pair-production)), not from this channel,
* pass through the cinquefoil operator $T_{2,5}$, suppressed by higher crossing energy; the muon braid assignment on this channel remains open, so this is not established as a $\mu^-\mu^+$ channel.

These events occur in a single interaction. The quantum dimension $d_\lambda(q)$ weights each channel. The branching ratios depend entirely on $q$ and the incoming photon polarisation content $\varphi_0, \varphi_1$.

Experiments detect the dominant channel, which carries the largest weight. Which channel that is depends on $q$; it is decided at the comparison with measurement, by evaluating the weights at the observed value of $q$, and is not part of [knot operator selection](#meqou-standard-model:prop:knot-operator-selection). The subdominant channels contribute to radiative corrections, vacuum polarisation, and the running of coupling constants. The elastic channel ($\unknot$) is always present: photon--photon scattering without pair creation is the leading process, and pair creation is a threshold-activated subdominant channel.
