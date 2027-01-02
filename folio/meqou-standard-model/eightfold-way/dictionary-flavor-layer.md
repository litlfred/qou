The knot--particle dictionary of [the knots-particles
chapter](#chap:knots-particles-confinement)
maps each particle to a specific braid configuration: the charged lepton
of generation $g$ to a torus link $T(2, 2g)$ of linking number $g$, the
$W$, $Z$ and Higgs bosons to the torus links $T(2,4)$, $T(2,6)$, $T(2,8)$
(for the Higgs boson the link gives the mass; the doublet is one strand),
quarks to unknot strands in the Borromean braid, and composite hadrons to
products under $\bowtie_K$.  This chapter adds the *flavor layer*:
each dictionary entry now carries the $A_2$ quantum numbers $(I_3, Y_s)$
from the hexagonal weight lattice.

```tex
\begin{tabular}{l l c c l}
\hline
Particle & Braid & $I_3$ & $Y_s$ & Status \\
\hline
\multicolumn{5}{c}{\textit{Quarks (unknot strands in Borromean braid)}} \\
$u$ & $\sigma_i$ strand, weight $+\tfrac12$ & $+\tfrac{1}{2}$ & $+\tfrac{1}{3}$ & conditional on $N=3$ \\
$d$ & $\sigma_i$ strand, weight $-\tfrac12$ & $-\tfrac{1}{2}$ & $+\tfrac{1}{3}$ & conditional on $N=3$ \\
$s$ & $\sigma_i$ strand, weight $-\tfrac12$ (2nd gen) & $0$ & $-\tfrac{2}{3}$ & conditional on $N=3$ \\
\hline
\multicolumn{5}{c}{\textit{Mesons ($q\bar{q}$ via $\bowtie_K$)}} \\
$\pi^+$ & $u \bowtie_K \bar{d}$ & $+1$ & $0$ & octet (\S\ref{sec:meson-octet}) \\
$K^+$   & $u \bowtie_K \bar{s}$ & $+\tfrac{1}{2}$ & $+1$ & octet \\
$\eta$   & $(u\bar{u}+d\bar{d}-2s\bar{s})/\sqrt{6}$ & $0$ & $0$ & octet \\
$\eta'$  & $(u\bar{u}+d\bar{d}+s\bar{s})/\sqrt{3}$ & $0$ & $0$ & singlet \\
\hline
\multicolumn{5}{c}{\textit{Baryons ($qqq$ via Borromean $\bowtie_K$)}} \\
$p$ & Borromean $(uud)$ & $+\tfrac{1}{2}$ & $+1$ & octet (\S\ref{sec:baryon-multiplets}) \\
$n$ & Borromean $(udd)$ & $-\tfrac{1}{2}$ & $+1$ & octet \\
$\Delta^{++}$ & symmetric $(uuu)$ & $+\tfrac{3}{2}$ & $+1$ & decuplet \\
$\Omega^-$    & symmetric $(sss)$ & $0$ & $-2$ & decuplet \\
\hline
\multicolumn{5}{c}{\textit{Color charge (orthogonal to flavor)}} \\
$r, g, b$ & $G_2$ stabilizer (\S\ref{sec:color-algebra}) & --- & --- & passes the Sym$^2$ gate (complex type, proved) \\
\hline
\end{tabular}
```

**Epistemic tiers.**
The isospin $I_3$ column is *imported*: every matter quark strand
carries positive crossings, and the up/down distinction is the strand
weight, so no writhe difference produces it.  The strong hypercharge $Y_s$ column is *open*
(candidate: ribbon twist; battery: Gell-Mann--Nishijima consistency).
The quark flavor assignments are *conditional on $N = 3$*
(the central open problem of this chapter).  The color assignments
follow from the octonionic $G_2$ route but only
at the level of its discrete skeleton; the continuous group $G_2$ and its
action on $S^6$ are
[constructed](#prop:four-homogeneous-nearly-kahler-models), but the color
assignments do not use them.

**What the $(I_3, Y_s)$ columns are.**  They are
the standard $\mathrm{SU}(3)_{\mathrm{f}}$ flavour assignments, imported from the
eightfold-way classification and placed against the braid column to show
that the dictionary is *consistent* with it.  They are not outputs
of the braid construction.  This includes $I_3$ on the nucleon doublet:
the proton and the neutron have the same writhe, and $\Delta I_3 = 1$
comes from the strand weights.  Every $Y_s$ entry, and every quark
row, is either open or conditional on $N = 3$.

**Ordered :refterm[meson]{#categorical-meson} content and 3-strand clasp injectivity.**  While unordered
multiset content collides on the neutral charmed and strange mesons
$\bar D^0$ and $K^0$, keeping the antiquark-first orientation maps
$\bar D^0 = (-4, +2)$ to $(4, 2)$ and $K^0 = (+2, -4)$ to $(2, 4)$ inside
the three-strand clasp $\beta_{\mathrm{clasp}}(n_1, n_2) =
\sigma_1^{n_1}\sigma_2^{-n_2}\sigma_1\sigma_2^{-1} \in B_3$ ([the meson
mass-splitting remark](#rem:meson-mass-splitting)).  Pairing $(n_1, n_2)$
with the $(V_2, W_3^*)$-framed constituent strand charges
([the flavour-charges remark](#rem:flavor-charge-assignments)) separates
$\bar D^0$ ($((4,2), -\tfrac{2}{3}, +\tfrac{2}{3})$) from $K^0$
($((2,4), +\tfrac{1}{3}, -\tfrac{1}{3})$) and separates $K^-$
($((2,4), -\tfrac{2}{3}, -\tfrac{1}{3})$) from $K^0$, making the framed
clasp invariant injective across all five dictionary meson families
without fitted parameters.

No entry in this table is a *fit*: nothing here was tuned to
match data.  Neither is the table a derivation of the flavour
quantum numbers.  It is a consistency summary, and [the open-problems
section](#sec:eightfold-open-problems) records what it still lacks.

**Unitarity-triangle angle $\gamma$ and neutral-charm $D^0$ mixing.**
Completing the neutral-meson mixing quartet alongside $K^0$ and $B_{d,s}^0$,
the Bring $(V \to W)$ mixing matrix yields the zero-fit unitarity-triangle
angle $\gamma = 65.50^\circ$ ($-0.036\sigma$ relative to the world average)
satisfying exact tangent closure $\tan\alpha + \tan\beta + \tan\gamma =
\tan\alpha\tan\beta\tan\gamma$. In the neutral $D^0\text{--}\bar{D}^0$ charm
sector, down-type internal quark masses trigger exact quartic GIM cancellation
of short-distance mixing while locking the direct CP asymmetry difference
$\Delta A_{\mathrm{CP}} = A_{\mathrm{CP}}(K^+K^-) - A_{\mathrm{CP}}(\pi^+\pi^-)$
to a strictly negative sign.
