The algebraic factor arises from the Hecke representation theory
of $H_3(q)$.  On the standard $(2,1)$ irreducible representation,
$\sigma_1$ acts diagonally in the Hoefsmit seminormal basis with
eigenvalues $q$ and $-q^{-1}$
(cf. [Hoefsmit binding amplitude $b^2 = [3]_q/[2]_q^2$](../braids-and-knots/hoefsmit-binding-amplitude.md)).
The character of $\sigma_1^n$ for odd $n$ is therefore

$$
  \chi^{(2,1)}(\sigma_1^n)
  = q^n + (-q^{-1})^n
  = q^n - q^{-n}
  = h \cdot [n]_q.
$$

The topological factor uses the Seifert fibration of the torus knot
complements.  The Seifert Euler number of $T(2,n)$ is
$e = 1 - \tfrac{1}{2} - \tfrac{1}{n}$, giving volumes

$$
  V_S(T(2,3)) = \frac{\pi}{3}, \qquad
  V_S(T(2,5)) = \frac{3\pi}{5}, \qquad
  \frac{V_S(T(2,5))}{V_S(T(2,3))} = \frac{9}{5}.
$$

The squaring exponent $n_q = 2$ reflects the :refterm[meson]{#categorical-meson}'s two-body composite
structure: each quark constituent contributes one factor of the Seifert
volume ratio to the geometric part of the mass formula.

Combining: $\chi^{(2,1)}(\sigma_1^5) \times (9/5)^2 = h\,[5]_q \times \tfrac{81}{25} = \tfrac{81}{25}\,(q^5 - q^{-5})$.

## What is proved vs. the remaining gap

The argument separates the **two algebraic identities** (proved)
from the **physical / empirical content** of the mass-ratio
claim (not a theorem). This makes precise what remains "to be
proved" downstream.

| content | status |
|---|---|
| $\chi^{(2,1)}(\sigma_1^n)=q^n+(-q^{-1})^n=q^n-q^{-n}$ for odd $n$ | **proved** |
| $V_S(T(2,5))/V_S(T(2,3))=9/5$ | **proved** (needs char $\neq 2,3,5$) |
| the exponent record $n_q=2$ | **recorded** (true by definition) |
| the assembled formula $\chi^{(2,1)}(\sigma_1^5)\cdot(9/5)^2$ | **definition** |

**The gap (not proved, and intentionally so):**

1. **The exponent $n_q=2$** has a *physical rationale* (two-quark
   composite) and is **not derived** from the aether. Recording the
   value $n_q = 2$ does not select it.
2. **The identification with the measured ratio** is not an equality
   proved here; only the two underlying identities are proved
   ([comparison with measurement](#rem:meson-kaon-pion-hecke-seifert-comparison-exponent)).

**Base-ring note.** The identities are stated over a generic field
(no archimedean $\mathbb{R}$ dependence). The character identity is
unconditional; the Seifert-ratio identity carries explicit $2,3,5\neq 0$
hypotheses — the invertibility the rational identity genuinely needs,
vacuous in any characteristic-0 specialisation. $\square$
