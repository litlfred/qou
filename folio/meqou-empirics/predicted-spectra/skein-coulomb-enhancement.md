Let $(\mathbf{C}, A, \tau)$ be a Descartes universe with :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. Consider the :refterm[beta decay]{#meqou-standard-model:beta-decay-skein} $\mathcal{N}(Z, N) \to \mathcal{N}(p\!+\!1, n\!-\!1) + e^- + \nu^{\sigma}$. The emitted :refterm[electron]{#meqou-standard-model:electron-knot} $e^-$ crosses each of the $Z = p + 1$ :refterm[proton]{#meqou-standard-model:categorical-proton} strands of the daughter :refterm[nucleus]{#meqou-standard-model:stable-nucleus} as it exits the Hopf link. The $q$-deformed wedge product $\wedge_q$ ([crossing asymmetry](#meqou-standard-model:rem:skein-crossing-asymmetry)) assigns weight $q$ to each positive electron-proton crossing. This produces a coherent product that multiplies the decay rate by the **Skein-Coulomb enhancement factor**:

$$
  F_q(Z, E)
  = 
  \frac{2\pi\eta_q}{1 - e^{-2\pi\eta_q}}
$$

The $q$-deformed Sommerfeld parameter is:

$$
  \eta_q
  = 
  \alpha_{\mathrm{EM}}(q)
  \cdot \frac{Z}{\beta_e}
$$

The EM coupling projection is $\alpha_{\mathrm{EM}}(q) = q^{-1}/([9]_q \cdot [10]_q)$ ([EM coupling projection](#meqou-standard-model:prop:em-coupling-projection)). The velocity of the emitted electron is $\beta_e = v_e / c$.

**Heuristic derivation.**
Evaluate the canonical action $\mathfrak{S}_q$ ([canonical action](#meqou-foundations:prop:qou-canonical-action)) on the full outgoing state $\psi = e^- \cup \mathcal{N}(p\!+\!1, n\!-\!1)$. This decomposes as:

$$
  \mathfrak{S}_q\big|_\psi
  = 
  \mathfrak{S}_q\big|_{\mathcal{N}}
  + 
  \sum_{j=1}^{Z} \mathcal{S}_{e\text{-}p_j}
  + 
  \mathfrak{S}_q\big|_{e^-}
$$

The middle sum runs over all electron-proton crossings. Each crossing contributes a Skein weight $\mathcal{S}_{e\text{-}p_j}(q) = q$. This is a positive crossing between an electron and a proton, which carry opposite charge. The electron radial wave function picks up a phase $e^{i\delta_\ell}$ at each proton. The phase shift is:

$$
  \delta_\ell
  = 
  \arg \Gamma(\ell + 1 + i\eta_q).
$$

Form the coherent product of $Z$ such scattering amplitudes. Sum over partial waves $\ell$ and integrate over the electron energy spectrum. This yields:

$$
  |\psi_e(0)|^2_{\text{Coulomb}}
  = 
  |\psi_e(0)|^2_{\text{free}}
   \times 
  F_q(Z, E).
$$

The decay rate is directly proportional to $|\psi_e(0)|^2$, the electron wave function at the nuclear origin. Thus, $F_q$ multiplies the leading-order rate.

The last two steps import the Sommerfeld--Fermi factor of non-relativistic Coulomb scattering, with $\alpha$ replaced by $\alpha_{\mathrm{EM}}(q)$. The step from the Skein weight $q$ of each crossing to the Coulomb phase shift $\delta_\ell$ is not derived, so the factor $F_q$ is a modelling identification rather than a result.
