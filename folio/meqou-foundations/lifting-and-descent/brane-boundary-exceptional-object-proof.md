An invariant subspace of the coadjoint module is the annihilator of an ideal of the Lie algebra, so $S$ is simple exactly when the Lie algebra has no ideal except $0$ and itself. The question is therefore which Lie algebras occur at each level.

*Level one.* Let $W \neq 0$ be an ideal of $\mathfrak{sl}_2$, with the basis $h, e, f$ and $[h, e] = 2e$, $[h, f] = -2f$, $[e, f] = h$. Take $v = xh + ye + wf$ in $W$ with a coefficient that is not zero. Applying $\mathrm{ad}\,e$ twice sends $v$ to $-2we$, so $we \in W$, because $2$ is invertible. Applying it once sends $v$ to $wh - 2xe$. From $we$ one reaches $wh$ with $\mathrm{ad}\,f$, hence $xe \in W$. Now $\mathrm{ad}\,f$ takes $xe$ to $-xh$ and $wh$ to $2wf$, so $xh$ and $wf$ lie in $W$, and subtracting them from $v$ leaves $ye \in W$. One of $x, y, w$ is not zero, so $e \in W$. Then $h = -[f, e]$ and $f = \tfrac12 [f, h]$ lie in $W$ as well, and $W$ is everything.

If $2 = 0$, then $[h, e] = [h, f] = 0$, and the line spanned by $h$ is a proper ideal.

*Higher levels.* At level $n \ge 2$ the group is an iterated tangent group $TG'$, whose Lie algebra is $\mathfrak{g}' \oplus \mathfrak{g}'$ with $[(x, \xi), (y, \eta)] = ([x, y], [x, \eta] + [\xi, y])$. The vectors $(0, \xi)$ tangent to the fibres form an ideal. It is neither $0$ nor everything as soon as $\mathfrak{g}' \neq 0$, so $S$ is not simple. $\square$
