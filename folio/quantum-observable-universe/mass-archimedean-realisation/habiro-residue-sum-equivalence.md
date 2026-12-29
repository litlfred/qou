*For each light atomic braid $T_w$ (the proton, neutron, deuteron, triton and helium-3), the Markov trace at $z = q^3/(q^2+1)$ has the two exact expansions of the [cyclotomic and partial-fraction proposition](#prop:markov-trace-habiro-mittag-leffler): the cyclotomic (Habiro) expansion, the image in the :refterm[Habiro ring]{#habiro-ring} of the [Habiro completion](#prop:full-pole-structure-mass-trace), and the partial-fraction split of the [residue spectral sum](#prop:gb-residue-spectral-sum). At every $q_0 > 0$ the two give the same value.*

Through the [archimedean realization functor](#def:archimedean-realization-functor), which on the image of $\mathbb{Z}[u]$ is evaluation, this equates the Habiro side with the residue side. The identification of the cyclotomic part with the stratum residues of the residue spectral sum in its formal reading is not part of this proposition.

**Numerical cross-validation.** Under the level-$2$ Wenzl Markov parameter
$z_0 = q_0^3 / (q_0^2 + 1)$ evaluated at the calibrated
:refterm[aether deformation parameter]{#aether-parameter} $q_0$ ($u_0 = q_0^{1/2}$),
three independent evaluations of $\mathrm{tr}_M(T_w, q_0)$ --- the Habiro
cyclotomic series, the exact $\mathbb{Q}(u)$ Mittag-Leffler polar residue
decomposition, and the direct Hoefsmit seminormal matrix trace --- agree
across all $85$ recorded decimal places on all five light atomic braids
($105$-digit working precision):

| Atom | Habiro cyclotomic series | Mittag-Leffler polar sum | Hoefsmit--Wenzl trace | $\max\,|\mathrm{rel\ diff}|$ |
|:-----|:------------------------:|:------------------------:|:---------------------:|:----------------------------:|
| $\mathfrak{p}$ (:refterm[proton]{#categorical-proton}, $A=1$)  | $0.629328402203$ | $0.629328402203$ | $0.629328402203$ | $2.60\!\times\!10^{-105}$ |
| $\mathfrak{n}$ (:refterm[neutron]{#categorical-neutron}, $A=1$) | $0.475133517156$ | $0.475133517156$ | $0.475133517156$ | $3.21\!\times\!10^{-105}$ |
| $\mathrm{D}$ (deuteron, $A=2$)                                  | $0.151968339204$ | $0.151968339204$ | $0.151968339204$ | $2.33\!\times\!10^{-102}$ |
| $\mathrm{T}$ (triton, $A=3$)                                    | $0.029144042361$ | $0.029144042361$ | $0.029144042361$ | $3.72\!\times\!10^{-100}$ |
| $^3\mathrm{He}$ (helium-3, $A=3$)                               | $0.058596253654$ | $0.058596253654$ | $0.058596253654$ | $1.81\!\times\!10^{-99}$  |

For the :refterm[neutron]{#categorical-neutron} the $u$-plane denominator
$D_{\mathfrak{n}}(u) = 4u^{18}$ carries no cyclotomic root-of-unity factor,
so its cyclotomic principal part vanishes identically, whereas for the
:refterm[proton]{#categorical-proton} the factor $(u^4 + 1)^2$ in
$D_{\mathfrak{p}}(u) = 4u^{18}(u^4 + 1)^2$, whose roots lie at $q = u^2 = \pm i$, contributes
$-0.749652466379$ at $u = u_0$.  These evaluations are a numerical cross-check of the identity stated above (the
witness normalises the denominator with an extra integer factor $c = 4$, which rescales
$\widetilde N$ and changes nothing); they are not used as a premise.
