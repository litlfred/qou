*Let $(\mathfrak{d}^+, \mathfrak{d}^-) = (4, 3)$ be the ordered
pair of certified $q\to0$ Stokes constants of the chiral knot
$5_2$ (the $(96)$/$(97)$ factorization constants of $S^+(0)$, $S^-(0)$; both
integer \cite[§3.2, eqs.~(96)--(98)]{garoufalidis-gu-marino2023peacock}; see also \cite[§5.3, eqs.~(100a)--(100b)]{garoufalidis-gu-marino2021}). Under the chirality involution $\tau$, given by the $q\mapsto q^{-1}$
mirror swap $(\mathfrak{d}^+,\mathfrak{d}^-)\mapsto(\mathfrak{d}^-,\mathfrak{d}^+)$,
the pair carries a faithful $\mathbb{Z}/2$ grading into a bar-even and a bar-odd
part,*

$$
  \mathrm{even} = \mathfrak{d}^+ + \mathfrak{d}^- = 7 \quad(\tau\text{-fixed}),
  \qquad
  \mathrm{odd} = \mathfrak{d}^+ - \mathfrak{d}^- = 1 \quad(\tau\text{-negated}),
$$

*with faithful reconstruction $2\mathfrak{d}^\pm = \mathrm{even} \pm
\mathrm{odd}$. The bar-odd part is nonzero, so no $\tau$-symmetric scalar recovers
the ordered datum; for the amphichiral $4_1$ the bar-odd part vanishes and the
spectrum degenerates to a single constant.*

This provides the algebraic base step of the categorical bar-eigenspace programme for the
figure-eight monodromy datum $A_\omega$. The
[scalar exclusion](#conj:stokes-dt-bps-bridge) (that no single-valued Wedderburn
Euler characteristic, recursion order, block count, or A-polynomial $L$-degree
equals the $5_2$ DT datum) is a *negative* statement. The bar-eigenspace
decomposition converts it into a *positive* one: the DT count is not a number but
a $\mathbb{Z}/2$-graded (bar-even $\oplus$ bar-odd) object, of which a scalar is
the $\tau$-trivial shadow. "No scalar serves the datum" is equivalent to "the bar-odd
part is nonzero", which holds for the chiral $5_2$ ($=1$) and fails for the amphichiral
$4_1$ ($=0$).

The grading is the $q\mapsto q^{-1}$ :refterm[bar-involution]{#meqou-foundations:bar-involution} that runs through the
even/odd programme; the chirality-refined, set-valued count forced by the exclusion is
therefore the categorification of that involution's eigenspaces, rather than a generic
cohomological-Hall computation.

This proposition gives a *structural characterization* of the putative closed-sector BPS spectrum, not a construction of it. Conditional on the [DT/BPS bridge](#conj:stokes-dt-bps-bridge), reading the certified eq.-(98) constants as Donaldson--Thomas invariants places every active charge on a distinct Borel ray. The Davison--Meinhardt plethystic logarithm is therefore trivial, giving $\dim \mathrm{BPS}_d = |\Omega_d|$ with no superpotential and no motivic $q$-correction; the resulting spectrum is *abelian*, which explains why $A_\omega$ and the Stokes tower are integers rather than Poincaré polynomials.

This does **not** build the closed-sector quiver-with-potential $(Q,W)$ (which remains open), does not compute a cohomology from a category, and does not
derive $A_\omega$: the count is *imported* (conditional on the bridge above), and
what this characterization adds is only that its BPS realization would carry no hidden motivic
multiplicity. The Hecke-to-BPS bridge (M3) that would *derive* rather than *import*
the count stays open; this proposition fixes only the structural target. The onward identification of $A_\omega$ with the
bar-odd decay leak $S$ has no literature support and is not derivable; it is not
carried here.
