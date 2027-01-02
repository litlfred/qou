*Let $\mathbf{C}$ be a balanced braided monoidal category with [clock](#def:categorical-time) $T^{n}$ and meeting time $M$, and let $t$ be an automorphism of the identity functor of $\mathbf{C}$.*

1. *(The clock is unique up to charges) Let $n$ be an integer, $X$ and $Y$ objects, and $\chi = t \circ T^{-n}$. Then $t_{X \otimes Y} = M_{X,Y}^{n} \circ (t_X \otimes t_Y)$ exactly when $\chi_{X \otimes Y} = \chi_X \otimes \chi_Y$.*
2. *(A force ties the numbers) Let $V$ and $W$ be objects and $a, b, k$ integers. Suppose that $t$ counts $a$ meetings of $V$ with $V$, $b$ meetings of $W$ with $W$, and $k$ meetings of each of the pairs $V \otimes V$, $W$ and $W \otimes W$, $V$. That is, $t_{V \otimes V} = M_{V,V}^{a} \circ (t_V \otimes t_V)$, and in the same way for the other three. Suppose also that $M_{V,V}^{n} \otimes \mathrm{id}_W$ commutes with $\mathrm{id}_V \otimes M_{V,W}$ only for $n = 0$, and that the same holds with $V$ and $W$ exchanged. Then $a = b = k$.*
3. *(Bound strands share one number) Let $v, w, \mu, s$ be units of a commutative ring and $x, y$ integers with*
$$
  v\,\mu^{y^2} = w\,\mu^{x^2} = s, \qquad \mu^{2xy} = s^2 .
$$
   *Let $a, b, l$ be integers with*
$$
  v^{2a}\mu^{2y^2 l} \;=\; w^{2b}\mu^{2x^2 l} \;=\; \mu^{2xy\,l} .
$$
   *Then $v^{2(a-l)} = 1$ and $w^{2(b-l)} = 1$. If no power of $v$ or of $w$ with nonzero exponent is $1$, then $a = b = l$.*

**What item 3 is about.** Let two strands $V$ and $W$ cross themselves with the scales $v$ and $w$, and let a line $L$ cross itself by $\mu$ and not see them. The first display says that $V$ and $W$ are [bound to $L$](#def:bound-to-a-line) with the charges $y$ and $x$: the charged strands have one scale $s$, and a full turn of two unlike ones is $s^2$. Now let $V$ turn $a$ times, $W$ turn $b$ times and $L$ turn $l$ times. The second display says that the charged strands are still bound after that. So *strands that are bound to a line, and stay bound, cannot have separate clocks.* That they stay bound is a demand, and it does not follow from their being bound once.

**Strands that do not see each other.** For them no number is forced. Let $\mathbf{C}$ be a product of sectors, so that every morphism respects the sectors. Then $T^{a}$ on the first sector, $T^{b}$ on the second and so on is an automorphism of the identity functor for all integers $a, b, \dots$. Strands that meet only by a [phase](#def:strand-force) leave the same freedom, since a phase commutes with everything. What makes the numbers equal is a force between the strands, in the sense of item 2, or a line to which they stay bound.

**What it means for a face weight.** Let $w$ be a [face weight](#def:face-weight) that counts one and the same number $n$ of meetings on every pair, $w_{X \otimes Y} = M_{X,Y}^{n} \circ (w_X \otimes w_Y)$. By item 1 it is on the clock with $f = -n$, up to a symmetry $\chi$ of charges. To take $\chi = 1$ is a choice.
