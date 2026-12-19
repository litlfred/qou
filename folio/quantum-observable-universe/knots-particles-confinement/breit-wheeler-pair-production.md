The :defterm[Breit--Wheeler process]{#breit-wheeler-pair-production} models categorical pair production, $\gamma\gamma \to e^- e^+$. Two [photons](#def:photon) fuse by the product in the Iwahori--Hecke algebra $H_3(q)$:

$$
  \gamma(\varphi) \cdot \gamma(\psi),
  \qquad
  \gamma(\varphi) = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}.
$$

The :refterm[positron]{#positron-knot} is the mirror word of the :refterm[electron]{#electron-knot} with the dual strand weights ([antiparticle](#def:antiparticle)):

$$
  e^- = (\sigma_0\sigma_1\sigma_0;\ \lambda), \qquad
  e^+ = (\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1};\ -\lambda),
$$

with closures the positive and the negative Hopf link.

The lepton channel of the product is its coefficient on $\sigma_0\sigma_1\sigma_0$, which is $\varphi_{01}\psi_0 + \varphi_1\psi_{01}$: it needs the vertex term $\sigma_0\sigma_1^{-1}$ of one photon and a single-crossing term of the other. A single crossing $\sigma_i$ is a term of a photon, not a photon, and two bare photons fuse to $\gamma(0)\gamma(0) = \mathbf{1}$.

The product lives in $H_3(q)$, which carries no strand weights. The coefficient $\varphi_{01}\psi_0 + \varphi_1\psi_{01}$ is the amplitude of the electron's word. The positron's word $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ is not a standard normal-form basis element of $H_3(q)$. It is the top element of the mirror basis $\{\mathbf 1, \sigma_0^{-1}, \sigma_1^{-1}, \sigma_0^{-1}\sigma_1^{-1}, \sigma_1^{-1}\sigma_0^{-1}, \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}\}$, the crossing reversal of the standard basis, and in that basis its coefficient in the product is

$$
  A_{e^+}(\varphi, \psi) = \varphi_{01}\psi_0 + \varphi_1\psi_{01} = A_{e^-}(\varphi, \psi).
$$

The reason is that the mirror basis is unitriangular over the standard basis: each crossing-reversed word is its standard word plus a combination of shorter ones \cite{kazhdan-lusztig1979}, and $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1} = \sigma_0\sigma_1\sigma_0 - h(\sigma_0\sigma_1 + \sigma_1\sigma_0) + h^2(\sigma_0 + \sigma_1) - h(1 + h^2)\mathbf 1$ with $h = q - q^{-1}$. So the coordinate on the positron's word in the mirror basis and the coordinate on the electron's word in the standard basis are one linear functional on $H_3(q)$, and the product supplies the two words with equal amplitude. The Hecke product cannot distinguish the lepton channel from the antilepton channel. Which strand carries $\lambda$ and which $-\lambda$ is weight data outside the Hecke product, and charge conservation in $\gamma\gamma \to e^-e^+$ is the weight statement $\lambda + (-\lambda) = 0$.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the :refterm[aether deformation parameter]{#aether-parameter} $q_0$. The underlying categorical identities hold over an abstract coefficient ring. Only their archimedean realisation is specialised.
