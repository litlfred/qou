*Let $R$ be a commutative ring and $h \in R$. On the free module with basis $1, s, t, st, ts, sts$ take the product determined by $s^2 = hs + 1$, $t^2 = ht + 1$ and $sts = tst$, written out on the basis. For $Y = c_0 + c_1 s + c_2 t + c_3\, st + c_4\, ts + c_5\, sts$:*

$$
sY = Ys \ \text{ and } \ tY = Yt \iff c_1 = c_2,\ \ c_3 = c_4,\ \ c_5 = c_1 + h\,c_3 .
$$

So the elements commuting with $s$ and $t$ form a free module of rank three with basis $1$, $s + t + sts$, $st + ts + h\,sts$. As a reading, this is the centre of $H_3$ over any commutative ring, since $s$ and $t$ generate; at $h = q - q^{-1}$, when $q + q^{-1}$ is a unit, it is spanned by $1$, $\mathrm{Sym}$ and $\mathrm{Alt}$ of [the hook-idempotent proposition](#prop:hecke-three-hook-idempotent), since $\mathrm{Sym} = 1 + q(s + t + sts) + q^2(st + ts + h\,sts)$ and $\mathrm{Alt} = 1 - q^{-1}(s + t + sts) + q^{-2}(st + ts + h\,sts)$. The Lean module gives the product by its formulas on the basis and does not reprove associativity here.
