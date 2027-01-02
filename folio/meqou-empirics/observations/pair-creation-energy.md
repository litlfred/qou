The energy cost of converting an :refterm[electron]{#meqou-standard-model:electron-knot} into a :refterm[positron]{#meqou-standard-model:positron-knot} depends on
what "convert" means. The QOU framework distinguishes three energy
scales.

**Standard physics: conversion is forbidden; only pair creation is possible.**
An isolated electron cannot become a positron — :refterm[lepton number]{#meqou-standard-model:lepton-number-categorical}
conservation forbids it.  The minimum process is **pair production**:
a :refterm[photon]{#meqou-standard-model:photon} near a :refterm[nucleus]{#meqou-standard-model:stable-nucleus} creates an $e^- e^+$ pair, requiring

$$
  E_{\gamma}  \geq  2m_ec^2 =  1.022  \text{MeV}.
$$

The original electron is unchanged; a new pair appears from the
photon's energy.

**In the QOU: crossing energy of the three-crossing electron braid.**
In the primary model the electron is the three-strand braid $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the positive Hopf link $T(2,2)$ (with the two-strand left trefoil $\sigma_0^3 \in B_2$, closing to $T_{2,3}$, retained as the single-component alternative). Both presentations carry $n_c = 3$ positive crossings, so the [crossing energy](#meqou-standard-model:def:crossing-energy) is identical in either model:

$$
  \mathfrak{E}_{\mathrm{cross}}(e^-)
  =  3q
   \approx  3  q_0
  =  3.330
  \quad (\text{in Skein units}).
$$

The :refterm[positron]{#meqou-standard-model:positron-knot} is the mirror braid $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1} \in B_3$ (or $T_{2,3}^{\sigma}$ in the alternative model) with dual strand weights ([antiparticle](#meqou-standard-model:def:antiparticle)). That is its mirror picture. The picture has $3$ negative crossings, so at fixed $q$ its crossing energy is

$$
  \mathfrak{E}_{\mathrm{cross}}(e^+)
  =  -3q^{-1}
   \approx  -3 \times 0.9009
  =  -2.703
  \quad (\text{in Skein units}).
$$

On its own strands, as the dual process, the positron has the electron's crossing energy $3q$. The **crossing energy gap** between the electron and the positron's mirror picture at fixed $q$ is

$$
  \Delta \mathfrak{E}_{\mathrm{cross}}
  =  \mathfrak{E}_{\mathrm{cross}}(e^-) - \mathfrak{E}_{\mathrm{cross}}(e^+)
  =  3(q + q^{-1})
   \approx  6.033
  \quad (\text{in Skein units}).
$$

This decomposes into symmetric and antisymmetric parts:

$$
  3(q + q^{-1})
  = 
  \underbrace{3 \cdot 2 \cosh(\ln q)}_{\text{strong baseline}}
  = 
  6 \cosh(\ln q)
   \approx  6.033.
$$

**Three energy scales for "conversion".**

| Process | Energy | QOU description |
|---------|--------|-----------------|
| Pair production ($\gamma \to e^- e^+$) | $2m_e c^2 \approx 1.022$ MeV | New pair from photons; the electron word and its mirror, with dual weights, created at :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor} |
| Crossing energy gap (electron to the positron's mirror picture at fixed $q$) | $3(q + q^{-1}) \approx 6.03$ Skein units | Full reversal of all 3 crossings; maps to $\Delta E = 6\cosh(\ln q)$ |
| Complex-$q$ barrier ($\theta = 0 \to \pi$) | Topological, not energetic | Continuous rotation in pre-observable sector; no energy cost in observable sector |

**Physical interpretation of each route.**

1. **Pair production at the exceptional divisor.**  When photons
   with total energy $E \geq 2m_e$ interact at the blow-up locus, they can resolve
   into an electron--positron pair: a word and its mirror, with dual weight labels.  The energy $2m_e$ is *not* the
   crossing energy gap — it is the mass-energy of the two particles
   created, and the positron's mass equals the electron's
   ([antiparticle mass readout](#meqou-standard-model:def:antiparticle-mass-readout)).
   At fixed $q$ the electron word and the positron's mirror picture carry

   $$
     \mathfrak{E}_{\mathrm{cross}}(e^-) + \mathfrak{E}_{\mathrm{cross}}(e^+)
     =  3q - 3q^{-1}
     =  3(q - q^{-1})
      \approx  0.630
     \quad (\text{Skein units}),
   $$

   the antisymmetric part of the crossing energy.  The ratio

   $$
     \frac{q - q^{-1}}{q + q^{-1}}
     =  \tanh(\ln q)
      \approx  0.104
   $$

   measures the electromagnetic-to-strong ratio for the electron,
   consistent with $\alpha_{\mathrm{EM}} \sim 1/137$ at low energies
   (the Skein ratio is at the constituent scale, not the running
   coupling scale).

2. **Direct chirality reversal (forbidden in observable sector).**
   Reversing the crossings alone reaches the positron's word, not the positron, which also carries the dual weights; converting $e^-$ to $e^+$ is forbidden by charge and lepton-number conservation.
   Flipping all $3$ positive crossings of the electron braid $\sigma_0\sigma_1\sigma_0 \in B_3$ (closing to the positive Hopf link $T(2,2)$ with linking number $+1$, or $T_{2,3}$ in the single-component alternative) into its negative-crossing mirror $(\sigma_0\sigma_1\sigma_0)^{-1}$ (closing to the negative Hopf link, or $T_{2,3}^{\sigma}$) would require passing through a singular unlinking transition. In the observable sector ($q$ real, $\theta = 0$), no smooth ambient isotopy accomplishes this: the positive and negative closures lie in distinct oriented isotopy classes.

3. **Complex-$q$ rotation (pre-observable).**  In the
   [complex aether](#meqou-foundations:rem:complex-aether-interpretation)
   framework, the chirality operator
   $\mathcal{X}_\varphi \colon \theta \to \theta + \varphi$ rotates
   continuously from the electron to its mirror word.  This has **zero energy
   cost** in the pre-observable sector (the rotation is along a
   flat direction of the :refterm[categorical action]{#meqou-foundations:categorical-action}).  The energy cost
   appears only upon **projection to the observable sector**, where
   the continuous rotation collapses to the discrete pair-creation
   event with threshold $2m_e$.

**Summary.**
The energy to "convert" an electron to a positron is either:
- **$\infty$** (impossible within the observable sector — forbidden by
  charge and lepton number, which the weights carry; reversing the crossings
  reaches only the positron's word, which is topologically
  separated),
- **$2m_e \approx 1.022$ MeV** (create a new pair at the exceptional divisor),
  or
- **$0$** for the mirror word only (in the pre-observable complex-$q$ sector, chirality
  rotation is free but inaccessible to measurement).

The crossing energy gap $3(q + q^{-1})$ in Skein units sets the
*algebraic* distance between the electron word and its mirror at fixed $q$. Its physical
manifestation is not a single energy threshold but the decomposition
into symmetric binding ($\cosh$) and antisymmetric Coulomb ($\sinh$)
channels.
