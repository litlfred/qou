The flavour of a quark is its weight in the [nuclear isospin](#def:nuclear-isospin) $F = \mathbb{C}^2$, on which the crossing is taken to be that of the weak doublet $V$. The down line $\mathfrak{d}$ is the basis vector $e_1$, on which $K = \mathrm{diag}(q, q^{-1})$ acts by $q$, and the up line $\mathfrak{u}$ is $e_2$, on which $K$ acts by $q^{-1}$. So the :refterm[neutron]{#categorical-neutron} $\mathfrak{u}\mathfrak{d}\mathfrak{d}$ is the weight space $W_{\mathfrak{n}}$ of weight $(2,1)$ in $F^{\otimes 3}$ (two copies of $e_1$), and the :refterm[proton]{#categorical-proton} $\mathfrak{u}\mathfrak{u}\mathfrak{d}$ is the weight space $W_{\mathfrak{p}}$ of weight $(1,2)$. Both are preserved by the braiding $\sigma_1, \sigma_2$, and $K^{\otimes 3}$ acts on them by the scalars $q$ and $q^{-1}$.

For a braid word $w$ in $\sigma_1, \sigma_2$, the **per-state traced volume** of a nucleon is

$$
  \Phi_w(\mathfrak{n}) = \log\bigl\lvert \mathrm{Tr}_{W_{\mathfrak{n}}}(K^{\otimes 3} w) \bigr\rvert,
  \qquad
  \Phi_w(\mathfrak{p}) = \log\bigl\lvert \mathrm{Tr}_{W_{\mathfrak{p}}}(K^{\otimes 3} w) \bigr\rvert .
$$

The braiding acts on $W_{\mathfrak{n}}$ and $W_{\mathfrak{p}}$ by conjugate matrices, so every word has the same plain trace on the two spaces. The quantum traces therefore differ only by the scalars of $K^{\otimes 3}$, and whenever that plain trace is non-zero,

$$
  \Delta\Phi_w = \Phi_w(\mathfrak{n}) - \Phi_w(\mathfrak{p}) = 2 \log q ,
$$

the same for every word.

Assume $(\mathrm{H}_\alpha)$: a change of the per-state traced volume is converted to energy by the nuclear binding scale $\alpha = m_e \times 8G$, as $\alpha\,\lvert\Delta\Phi_w\rvert$. Under $(\mathrm{H}_\alpha)$, the **model neutron--proton mass splitting** is

$$
  \Delta m := \alpha \cdot \lvert \Delta\Phi_w \rvert = 2\alpha \log q \qquad (q \ge 1).
$$

$(\mathrm{H}_\alpha)$ is a named hypothesis and is pending; the evaluation of $\Delta m$ at $q_0$ and its comparison with the measured splitting are in [the comparison remark](#meqou-empirics:rem:neutron-proton-mass-splitting-comparison).

**Sign of the splitting.** The $\mathfrak{d}$ line carries the larger pivotal weight, $w_{\mathfrak{d}} = q > q^{-1} = w_{\mathfrak{u}}$: [beta decay](#def:beta-decay-skein) inserts a positive braid for $\beta^-$, so the $\beta^-$ lepton–quark exchange is a positive crossing, which puts $\mathfrak{d}$ and $e^-$ on the $K = q$ line of the weak doublet, and [nuclear isospin](#def:nuclear-isospin) keeps that weight on $\mathfrak{d}$. So $\Delta\Phi_w > 0$ for $q > 1$, and the neutron is heavier for $1 < q \le 23/20$. The size of the splitting is not fixed by this.
