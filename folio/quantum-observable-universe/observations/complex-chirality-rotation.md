Let $q = |q|e^{i\theta}$ be a complex :refterm[aether deformation parameter]{#aether-parameter} with $|q| > 1$ and $\theta \in (-\pi, \pi]$ ([complex aether interpretation](#rem:complex-aether-interpretation)).

In the pre-observable sector (before the dagger positive-definiteness axiom), the phase $\theta$ controls the distinction between a word and its mirror, which is the word of its [antiparticle](#def:antiparticle), so $\theta$ separates a particle from its antiparticle up to the strand weights:

1. **Crossing energy phase.** For a torus knot $T_{p,k}$ with [crossing energy](#def:crossing-energy) $\mathcal{S}_c(T_{p,k}; q)$, the complex extension is:

   $$
     \mathcal{S}_c(T_{p,k}; |q|e^{i\theta})
     = 
     \mathcal{S}_c(T_{p,k}; |q|)e^{in_c\theta},
   $$

   where $n_c$ is the crossing number. The mirror $T_{p,k}^{\sigma}$ carries crossing number $-n_c$, so $\mathcal{S}_c(T_{p,k}^{\sigma}) = \mathcal{S}_c(T_{p,k}; |q|)e^{-in_c\theta}$.

2. **Chirality interpolation.** The chirality operator $\mathcal{X}_\varphi \colon \theta \mapsto \theta + \varphi$ acts on the phase of $q$:
   - $\varphi = 0$: Identity action.
   - $\varphi = \pi / n_c$: The crossing energies of a word and its mirror equalize in magnitude and oppose in phase.
   - $\varphi = \pi$: Full chirality reversal ($q \mapsto |q|e^{i(\theta + \pi)}$).
   
   The discrete flip of the :refterm[electron]{#electron-knot} word to its mirror, the word of the positron ([chirality remark](#rem:chirality-trefoil-electron-positron)), is the endpoint $\varphi = \pi$ of this rotation.

3. **CPT as $\mathbb{Z}_2$ quotient.** The observable sector ($\theta = 0$) detects only the $\mathbb{Z}_2$ quotient of this $\mathrm{U}(1)$ action. The residue of continuous chirality rotation is the mirror, which is parity; charge conjugation C acts on strand weights and is not reached by the rotation. Parity P and time reversal T descend from pre-observable continuous operations. The CPT theorem means the total rotation $\mathcal{X}_\pi \circ P \circ T$ is a symmetry of the categorical action ([categorical action](#def:categorical-action)).

**Experimental discriminant.** Any pre-observable phase $\theta$ surviving in the observable sector appears as a CP-violating phase in crossing-energy ratios. For the electron and its mirror:

$$
  \delta_{\mathrm{CP}}
  = 
  \frac{|\mathcal{S}_c(T_{2,3})| - |\mathcal{S}_c(T_{2,3}^{\sigma})|}{|\mathcal{S}_c(T_{2,3})| + |\mathcal{S}_c(T_{2,3}^{\sigma})|}
   \sim 
  \mathcal{O}(\theta^2).
$$

This vanishes to first order. The word of the :refterm[positron]{#positron-knot} is the mirror of the electron's, so the ratio above compares the electron with the positron; their equal masses are the [antiparticle mass readout](#def:antiparticle-mass-readout), :refterm[N32]{#named-choice-n32}. It contributes at second order to hadronic CP violation, where multiple crossing numbers interact.
