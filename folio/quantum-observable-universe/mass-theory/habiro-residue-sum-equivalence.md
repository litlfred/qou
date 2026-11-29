*Let $T_w \in H_n(q)$ be a closed braid word and let
$\mathrm{tr}_M(T_w, q)$ denote its Markov trace, viewed in the
:refterm[Habiro ring]{#habiro-ring} $\widehat{\mathbb{Z}[q]}$.  The two
formulations of $\mathrm{tr}_M$ arising in this chapter agree on the
archimedean realization*

$$
  \widehat{\mathbb{Z}[q]} \;\xrightarrow{\;\rho_\infty\;}\; \mathbb{R}
$$

*whenever both correspond to the same braid word $T_w$, namely:*

1. *the **polynomial-ring** value, computed from any
   [Habiro completion](#prop:full-pole-structure-mass-trace) instance
   $\mathcal{H}$ as $\mathrm{eval}_{u_0}(\mathcal{H}.\mathrm{trace})$
   with $u_0 = q_0^{1/2}$, and*

2. *the **residue spectral sum**, computed from any
   [Gröbner--Shirshov residue spectral sum](#prop:gb-residue-spectral-sum)
   instance $\mathcal{R}$ as $\mathcal{R}.\mathrm{mass}$,*

*coincide as two representations of the same element
$\mathrm{tr}_M(T_w) \in \widehat{\mathbb{Z}[q]}$.*

Through the
[archimedean realization functor](#def:archimedean-realization-functor),
this equality equates the cyclotomic-coefficient expansion
$\sum_m a_m(u_0) \cdot (u_0;u_0)_m / D(u_0)$ on the Habiro side with the
Mittag-Leffler polar decomposition into entire, origin-polar, and
cyclotomic-root principal parts on the residue-sum side.

**Numerical cross-validation.** Under the level-$2$ Wenzl Markov parameter
$z_D = q_0^3 / (q_0^2 + 1)$ evaluated at the calibrated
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
$D_{\mathfrak{p}}(u) = 4u^{18}(u^4 + 1)^2$ contributes $-0.749652466379$ at
$q = -1$.  These evaluations provide numerical evidence for the identity
stated above rather than a formal proof; they are not used as a premise, and
the :refterm[proton]{#categorical-proton} instance is recorded separately as
[Archimedean agreement (proton instance)](#conj:gs-archimedean-agreement-residue).
