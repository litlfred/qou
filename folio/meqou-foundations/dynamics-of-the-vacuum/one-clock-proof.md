Two facts are used all the time. A meeting passes through processes on its two sides, so $M_{X,Y}$ commutes with $g \otimes h$ for all automorphisms $g$ of $X$ and $h$ of $Y$. And $t$ is natural, so $t_X$ commutes with every automorphism of $X$.

**Item 1.** The clock has the rule in question, by [the time of a pair](#prop:categorical-time-calculus): $T^{n}_{X \otimes Y} = M_{X,Y}^{n} \circ (T_X^{n} \otimes T_Y^{n})$. Divide the rule for $t$ by the rule for $T^{n}$. The meetings are the same on both sides and commute with the rest, so they cancel. What is left is $\chi_{X \otimes Y} = \chi_X \otimes \chi_Y$. Multiplying by the rule for $T^{n}$ leads back.

**Item 2.** The idea is to compare $t$ with the $k$-th power of the clock on three strands. Put $\chi = t \circ T^{-k}$.

On the pair $V \otimes V$ the map $t$ counts $a$ meetings and the clock counts $k$. So $\chi_{V \otimes V} = M_{V,V}^{a-k} \circ (\chi_V \otimes \chi_V)$. Between $V \otimes V$ and $W$ both count $k$ meetings, so by item 1 the map $\chi$ is multiplicative there. Together,
$$
  \chi_{V \otimes V \otimes W} = \bigl(M_{V,V}^{a-k} \otimes \mathrm{id}_W\bigr) \circ (\chi_V \otimes \chi_V \otimes \chi_W) .
$$
The left side is natural, so it commutes with $\mathrm{id}_V \otimes M_{V,W}$. The last factor on the right also commutes with it, since meetings pass through processes on single strands. Hence $M_{V,V}^{a-k} \otimes \mathrm{id}_W$ commutes with $\mathrm{id}_V \otimes M_{V,W}$, and by assumption $a = k$. The same argument with $V$ and $W$ exchanged gives $b = k$.

**Item 3.** Before the turns, the line makes up exactly for the scale of the strand. Squaring $v\,\mu^{y^2} = s$ and using $s^2 = \mu^{2xy}$ gives $v^{2}\mu^{2y^2} = \mu^{2xy}$. Raise this to the power $l$:
$$
  v^{2l}\mu^{2y^2 l} = \mu^{2xy\,l} .
$$
The assumption has the same right side and $v^{2a}$ in place of $v^{2l}$. Dividing the two gives $v^{2(a-l)} = 1$. If the line turned more or less often than the strand, it would make up for too much or too little. The argument for $w$ is the same with $x$ and $y$ exchanged. If no nonzero power of $v$ or $w$ is $1$, both exponents are zero, so $a = l = b$. $\square$
