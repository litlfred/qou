The :refterm[fermion--boson decomposition]{#fermion-boson-decomposition} extends the generator set to the even-$n$ torus links, which represent bosons. These include the $T(2,2)$ gluon, the $T(2,4)$ $W$ boson, the $T(2,6)$ $Z$ boson, and the $T(2,8)$ Higgs doublet, whose bar-even part $A_+$ is the Higgs boson $h$. These are two-component links with $\gcd(2,n) = 2$, carrying integer spin.

All torus knots have zero hyperbolic volume. Thurston's trichotomy sorts every knot into torus, satellite, or hyperbolic; torus knots are their own class, and only the hyperbolic class carries a volume. Consequently, their bare mass under the topological mass formula vanishes:

$$
  \mathfrak{m}_{\mathrm{bare}}(T_{m,n}) = 
  \frac{\mathrm{Vol}(T_{m,n})}{\hbar_q^{2}} =  0.
$$

Mass arises entirely through the :refterm[linking operations]{#linking-operations}: Hopf linking on the :refterm[exceptional divisor]{#exceptional-divisor}, color-tube threading, and Skein crossing changes.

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

where $\mathcal{G}$ is the torus knot generator set. The quotient applies the $a = 1$ specialisation of the HOMFLY-PT Skein relation (the Conway relation with $z = q - q^{-1}$) at every crossing. Every particle in the knot--particle dictionary is a word in this presentation.
