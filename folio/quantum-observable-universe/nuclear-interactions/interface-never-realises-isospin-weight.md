*Under the hypotheses of [the band separation](#prop:interface-band-between-isospin-weights)
(over a strictly linearly ordered field $R$, with $q + q^{-1} > 0$,
$q - z < (z - h)(q + q^{-1})$, and $z(q + q^{-1}) < z + q^{-1}$), every admissible
interface scalar $\mu = z + d$ with $-h \le d \le 0$ satisfies*

$$
  \mu \;\ne\; \mu_-
  \qquad\text{and}\qquad
  \mu \;\ne\; \mu_+ ,
$$

*where $\mu_- = (q - z)/(q + q^{-1})$ and $\mu_+ = (z + q^{-1})/(q + q^{-1})$.*

**Proof.** Dividing the two reduced inequalities by $q + q^{-1} > 0$ yields
$\mu_- = (q - z)/(q + q^{-1}) < z - h$ and $z < (z + q^{-1})/(q + q^{-1}) = \mu_+$.
Since $-h \le d \le 0$, linear arithmetic gives $z - h \le z + d \le z$, and combining
with the two endpoint bounds produces the strict chain $\mu_- < z + d < \mu_+$
([band separation](#prop:interface-band-between-isospin-weights)). Strict inequality in a
linearly ordered ring implies non-equality on each side, giving $z + d \ne \mu_-$ and
$z + d \ne \mu_+$. $\square$

Stated this way the result is the sharpest form of the obstruction: it is not that the
interface reproduces an isospin weight badly, it is that the interface never reproduces
one at all.

## Two mechanisms, disjoint ranges

The isospin mechanism selects the bound channel and the interface mechanism produces
the binding number, and it has never been shown that they are the same object. The
corollary settles that they are not. The values the interface can take form the
interval $[z-h,\, z]$; the values isospin assigns are the two points $\mu_-$ and
$\mu_+$; and the interval separates the points without containing either. Using the
$T = 0$ projector *as* the interface element is therefore not an unmotivated choice; it
is an unavailable one.

## What a repair would have to change

The obstruction was first posed as a dimension count: the bond family
$\mathrm{span}\{1, \sigma_2\}$ reaches only a $2$-plane of the four-dimensional
$V_{(2,1)}$ block. The present statement is the same obstruction read on the
observable side, where it becomes quantitative --- the two targets miss the reachable
interval by $63.22\,\%$ and $22.85\,\%$.

That reading also says what will not work. Tuning $d$ moves a point inside an interval
that does not contain the target; choosing a crossing sign selects an endpoint of the
same interval; choosing a different $q$ moves both endpoints and both targets
together, and the margins are wide enough that no admissible $q$ closes them. A repair
must change the **arena**. Two candidates remain open: enlarging $H_3(q)$ to $H_4(q)$,
which widens the reachable set from $2$ to $5$ parameters inside a nine-dimensional
block, or pairing the isospin label to the bond in some way other than identifying the
projector with the interface. Neither is carried out here, and the first carries its
own risk --- three extra parameters that are not themselves derived would convert a
clean impossibility into a fit with room to hide.
