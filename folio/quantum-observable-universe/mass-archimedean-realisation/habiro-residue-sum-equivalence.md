*Let $T_w \in H_n(q)$ be a closed braid word, let $u = q^{1/2}$, and let
$f_w(u) = \mathrm{tr}_M(T_w)\big|_{q = u^2} \in \mathbb{Q}(u)$ be its Markov
trace at $z = q^3/(q^2+1)$. Then $f_w = \widetilde N / D$ with
$\widetilde N \in \mathbb{Z}[u]$ and $D(u) = u^{e}(u^4+1)^{n-1}$ for some $e \ge 0$, and
$\widetilde N$ has two exact rewritings:*

1. *the **cyclotomic (Habiro) expansion** $\widetilde N = \sum_{m<M} a_m(u)\,(u;u)_m$,
   a finite sum with $a_m \in \mathbb{Z}[u]$ and $\deg a_m \le m$, the image of
   $\widetilde N$ in the :refterm[Habiro ring]{#habiro-ring} under the embedding
   $\mathbb{Z}[u] \hookrightarrow \widehat{\mathbb{Z}[u]}$ of the
   [Habiro completion](#prop:full-pole-structure-mass-trace); and*

2. *the **partial-fraction (Mittag-Leffler) decomposition**
   $f_w = P(u) + A(u)\,u^{-e} + B(u)/(u^4+1)^{n-1}$ with $P, A, B \in \mathbb{Z}[u]$,
   $\deg A < e$, $\deg B < 4(n-1)$: the entire part, the principal part at $u = 0$, and the
   cyclotomic part of the [residue spectral sum](#prop:gb-residue-spectral-sum).*

*For every $q_0 > 0$, with $u_0 = q_0^{1/2}$, the two values agree:*

$$
  \frac{\sum_{m<M} a_m(u_0)\,(u_0;u_0)_m}{D(u_0)}
  \;=\; f_w(u_0) \;=\;
  P(u_0) + \frac{A(u_0)}{u_0^{e}} + \frac{B(u_0)}{(u_0^4+1)^{n-1}} .
$$

The identification of the cyclotomic part with the stratum residues of the
Gröbner--Shirshov residue spectral sum in its formal reading, where they carry the
quantum dilogarithm $\Phi_q$ and a formal Cauchy kernel, is not part of this
proposition. At $q_0 = 0$ neither side is defined.

Through the
[archimedean realization functor](#def:archimedean-realization-functor),
which on the image of $\mathbb{Z}[u]$ is evaluation, this equality equates the
cyclotomic-coefficient expansion on the Habiro side with the Mittag-Leffler polar
decomposition into entire, origin-polar and cyclotomic parts on the residue-sum side.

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
$\widetilde N$ and changes nothing); they are not used as a premise, and
the :refterm[proton]{#categorical-proton} instance is recorded separately as
[Archimedean agreement (proton instance)](#conj:gs-archimedean-agreement-residue).
