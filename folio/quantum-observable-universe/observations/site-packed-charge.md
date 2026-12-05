**Conjecture.** In a nucleus of mass number $A$ the charge sits on the $A$ sites of the site-centred face-centred-cubic ball, with nearest-neighbour spacing $d = \tfrac{3}{2}\bar\lambda_\pi$, and each charge is spread with range $a = \bar\lambda_\pi/2$. The Coulomb energy is then a sum over distinct pairs of occupied sites, with no self-term. For mirror nuclei $(Z, Z+1)$ with isospin-averaged placement it gives

$$
\Delta E_C = \frac{2Z}{A(A-1)} \sum_{\text{site pairs}} V(r),
\qquad
V(r) = \frac{\alpha\hbar c}{r}\Bigl[1 - e^{-r/a}\bigl(1 + \tfrac{r}{2a}\bigr)\Bigr].
$$

The pair count $Z(Z-1)$ is the textbook one (Bethe–Weizsäcker; Nolen–Schiffer). The spacing $d = \tfrac{3}{2}\bar\lambda_\pi$ is the same bond length that sets the alpha touching radius, and the range $a = \bar\lambda_\pi/2$ is the two-strand range of the crossing-strand hypothesis. Neither the spacing nor the site placement is derived: both are the hypothesis.

Lean: class `SitePackedCharge` and theorems `pairProb_mul`, `mirror_disp`, `SitePackedCharge.mirror_eq_diff` in [`CoulombSiteSum.lean`](../lean/QOU/Nuclear/CoulombSiteSum.lean). The pair-count identity and the mirror difference are proved; the class has no instance.
