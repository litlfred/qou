The Markov trace of the nucleon difference is a dimensionless rational function of $q$. Under convention D it is $\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p}) = -h(q^4+1)/(2q(q^2+1))$ ([the neutron–proton difference in characters](#prop:deuteron-binding-dressing-proton-net)). To connect it to observed energies, an energy scale $\mathfrak{E}_0$ (in MeV) is needed such that:

$$
  |\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \times \mathfrak{E}_0
  = 
  Q_{\beta}
  = 
  \mathfrak{m}_{\mathfrak{n}} - \mathfrak{m}_{\mathfrak{p}} - \mathfrak{m}_{e}
   \approx  0.7823 \text{MeV}.
$$

The framework records two candidate backup forms of $\mathfrak{E}_0$ built from $\mathrm{Cal}_e$ ($m_e$) and $\mathrm{Cal}_q$ ($q_0$) with no fourth empirical input: an order-zero ($N = 0$) form and a tower-summed form differing by the factor $1/(1 - \hbar_q^2) = q_0^2/(2q_0 - 1) \approx 1.0099$. Under Convention U-1 ([energy scale $E_0$ and the Planck time](#rem:energy-scale-planck)), the primary unit is the electron Hopf-link rewrite-share unit $m_e / f(q_0)$ with $f(q) = q^2(q^2 - 1)/(q^4 + 1) = q(q - 1)\,u(q)$, and $\mathfrak{E}_0^{(N=0)}$ is its $u \to 1$ backup; neither form is derived from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ alone without choosing the electron weight $e_E(q)$.

**Candidate backup forms (typed crossings)**

At $q_0$: $\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p}) \approx -0.106236$.

**Candidate backup energy scale — order-zero ($N = 0$) form, $\mathfrak{E}_0^{(N=0)}$.**
The order-zero backup to the Convention U-1 class unit $m_e / f(q_0)$ combines $m_e$ ($\mathrm{Cal}_e$) and $q_0$ ($\mathrm{Cal}_q$) with no fourth calibration:

$$
  \mathfrak{E}_0^{(N=0)}
  :=
  \frac{m_e}{q_0(q_0 - 1)}
  \approx  4.186 \text{MeV}.
$$

Read heuristically as $m_e c_q^2 / t_P$, this is the $q$-Planck reading examined in [energy scale $E_0$ and the Planck time](#rem:energy-scale-planck).

**Candidate backup energy scale — tower-summed form, $\mathfrak{E}_0^{\text{full}}$.**
Multiplying by the ruled full-tower factor $1/(1 - \hbar_q^2)$ (whose geometric-series derivation remains open) gives:

$$
  \mathfrak{E}_0^{\text{full}}
  :=
  \frac{\mathfrak{E}_0^{(N=0)}}{1 - \hbar_q^2}
  \approx  4.228 \text{MeV}.
$$

**Calibration cross-check, $\mathfrak{E}_0^{(\text{cal})}$.**
Extract the same scale from CODATA \cite{codata2022}:

$$
  \mathfrak{E}_0^{(\text{cal})}
  =
  \frac{Q_{\beta}}{|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})|}
   \approx  7.364 \text{MeV}.
$$

**Open finding.** With $\mathfrak{E}_0^{(N=0)}$ the trace gives $Q_\beta \approx 0.4447$ MeV, and with $\mathfrak{E}_0^{\text{full}}$ it gives $0.4491$ MeV, against $0.7823$ MeV. The calibrated scale $7.364$ MeV is $1.76$ times either candidate. No candidate built from $\mathrm{Cal}_e$ and $\mathrm{Cal}_q$ closes this factor.

**Channel decomposition**

The Markov trace splits over the characters of $H_3(q)$:
$\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p}) = y_{(3)}\,\chi_{(3)}(\mathfrak{n} - \mathfrak{p}) + y_{(2,1)}\,\chi_{(2,1)}(\mathfrak{n} - \mathfrak{p})$, with $y_{(1,1,1)} = 0$ under convention D. Since $\chi_{(2,1)}(\mathfrak{n}) = \chi_{(2,1)}(\mathfrak{p})$, the mixed channel contributes nothing, and the whole $Q$-value sits in the symmetric channel: $\chi_{(3)}(\mathfrak{n} - \mathfrak{p}) = -(h/q)\,\chi_{(3)}(\mathfrak{p})$. A split of the decay energy by individual basis words is not used, because the basis coefficients depend on how the nucleon element is written and the trace does not.

**Physical interpretation**

Beta decay $\mathfrak{n} \to \mathfrak{p} + e^- + \bar\nu_e$ is read in the symmetric channel alone. There the neutron differs from the proton by the factor $1 - h/q$ on the trivial character, so the energy released is proportional to $h$ and vanishes in the classical limit $q \to 1$.
