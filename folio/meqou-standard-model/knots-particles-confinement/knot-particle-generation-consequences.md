The :refterm[fermion--boson decomposition]{#meqou-foundations:fermion-boson-decomposition} extends the generator set to the even-$n$ torus links, which represent bosons. These include the Hopf word $T(2,2)$ of the mesons, the $T(2,4)$ $W$ boson, the $T(2,6)$ $Z$ boson, and the $T(2,8)$ mass word of the Higgs boson. These are two-component links with $\gcd(2,n) = 2$, carrying integer spin.

All torus knots have zero hyperbolic volume. Thurston's trichotomy sorts every knot into torus, satellite, or hyperbolic; torus knots are their own class, and only the hyperbolic class carries a volume. Consequently, their [vacuum volume scale](#def:vacuum-volume-scale) vanishes:

$$
  \mathfrak{v}_q(T_{m,n}) = 
  \frac{\mathrm{Vol}(T_{m,n})}{\hbar_q^{2}} =  0.
$$

The vacuum volume scale is [not the mass](#prop:vacuum-volume-scale-not-mass). Mass arises through the :refterm[linking operations]{#linking-operations}: Hopf linking on the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}, color-tube threading, and Skein crossing changes.

**Presentation of the particle Skein module.**
The Skein module admits the presentation

$$
  \mathrm{Sk}_q(\mathbf{C}) = 
  \mathbb{Z}[q^{\pm 1}]\bigl\langle
    \mathcal{G},
    \mathcal{L}_{\mathrm{Hopf}},
    \ell_c
  \bigr\rangle
  \Big/
  \bigl(
    L_+ - L_- - (q - q^{-1})L_0
  \bigr),
$$

where $\mathcal{G}$ is the torus knot generator set. The quotient applies the [Skein relation](#meqou-geometry-and-mass:prop:skein-bar-antisymmetry) $L_+ - L_- = (q - q^{-1})L_0$ at every crossing. Every particle in the knot--particle dictionary is a word in this presentation.
