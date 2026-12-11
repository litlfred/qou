*Let $T_w \in H_n(q)$ be a closed braid word, let $u = q^{1/2}$, and let
$f_w(u) = \mathrm{tr}_M(T_w)\big|_{q = u^2} \in \mathbb{Q}(u)$ be its Markov
trace at $z = q^3/(q^2+1)$, written as $f_w = \widetilde N / D$ with
$\widetilde N \in \mathbb{Z}[u]$ and $D(u) = c\,u^{e}(u^4+1)^{n-1}$, $c$ a
nonzero integer. The cleared numerator $\widetilde N$ lies in the
:refterm[Habiro ring]{#habiro-ring} $\widehat{\mathbb{Z}[q]}$. For every
$q_0 > 0$, with $u_0 = q_0^{1/2}$, the two formulations of $\mathrm{tr}_M$
arising in this chapter agree on the archimedean realization*

$$
  \widehat{\mathbb{Z}[q]} \;\xrightarrow{\;\rho_\infty\;}\; \mathbb{R},
$$

*namely:*

1. *the **polynomial-ring** value
   $\sum_m a_m(u_0)\,(u_0;u_0)_m / D(u_0)$, computed from the cyclotomic
   expansion $\widetilde N = \sum_m a_m(u)\,(u;u)_m$ of the
   [Habiro completion](#conj:full-pole-structure-mass-trace), and*

2. *the **residue spectral sum** in its Mittag-Leffler form: the value at
   $u_0$ of the partial-fraction decomposition of $f_w$ into its entire part,
   its principal part at $u = 0$, and its principal parts at the roots of
   $u^4 + 1$, the cyclotomic-root residues of the
   [Gröbner--Shirshov residue spectral sum](#conj:gb-residue-spectral-sum).*

*Both values equal $f_w(u_0)$.*

The identification of these Mittag-Leffler principal parts with the stratum
residues of the Gröbner--Shirshov residue spectral sum in its formal reading,
where they carry the quantum dilogarithm $\Phi_q$ and a formal Cauchy kernel,
is not part of this proposition. At $q_0 = 0$ neither side is defined.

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
