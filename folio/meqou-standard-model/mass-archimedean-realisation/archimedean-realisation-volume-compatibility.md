One would like to read the hyperbolic volume of a knot as the archimedean value of an algebraic object in the
Habiro ring. For the figure-eight knot this works, in two steps.

- *Algebraic.* The Nahm equation of the Habiro summand gives the class $2[\zeta_6]$ in the Bloch group of
  $\mathbb{Q}(\sqrt{-3})$. This is [proved](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class).
- *Archimedean.* The regulator, the Bloch–Wigner function $D$, sends this class to
  $2D(e^{i\pi/3}) = \mathrm{Vol}(4_1)$.

For a general braid $\beta$ there is no such statement here. It would need a class $\mu(\beta)$ constructed from the
braid, and a Habiro-ring value $V_0(\beta)$ whose :refterm[archimedean
realization]{#archimedean-realization-functor} $-\mathrm{Li}_2(-V_0(\beta))$ could be compared with the volume of
the closure. Neither is constructed. Without a construction the equality is empty: $-\mathrm{Li}_2(-x)$ takes
every value in $[0,\infty)$ for $x \ge 0$, so some $V_0$ always fits.

The precise open question in this direction is the [volume conjecture](#conj:kashaev-volume-conjecture) of Kashaev
and of Murakami and Murakami \cite{kashaev1997,murakami-murakami2001}, which compares the volume with the growth of
the coloured Jones polynomial at roots of unity.
