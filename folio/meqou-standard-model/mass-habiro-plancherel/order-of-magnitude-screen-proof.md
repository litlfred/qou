**Item 1.** Multiply $\lambda\le\lambda'$ by $|x|\ge0$ and by $t\ge0$. Reflexivity: $t\le\lambda t$ for $\lambda\ge1$, $t\ge0$. The predicate depends on $x$ only through $|x|$, and with $|t|=t$ the two conjuncts swap under $t\leftrightarrow|x|$. Transitivity: $a\le\lambda b\le\lambda\mu|c|$ and $|c|\le\mu b\le\mu\lambda a$. Products: multiply the inequalities, all factors being nonnegative.

**Item 2.** If $x=x^\ast$, item 1 lifts $\mathrm{Scr}_\mu(t,x^\ast)$ to $\mathrm{Scr}_\lambda(t,x)$.

**Item 3.** For $y=|a|$ with $2y\le1$: $1+a\ge1-y\ge y\ge0$, $1+a\le1+2y$, and $(1+2y)(1+a)\ge(1+2y)(1-y)=1+y(1-2y)\ge1$. So $\mathrm{Scr}_{1+2y}(1,1+a)$, and the product rule of item 1 gives the finite product, the empty product being $\mathrm{Scr}_1(1,1)$.

**Item 4.** $0\le z^m\le1$, so $Bz^m\le B<t$.

**Item 5.** $z^m\le z^n$ for $m\ge n$, so $t\le\lambda Bz^m$ would give $t\le\lambda Bz^n<t$. In the Archimedean case put $\delta=1-z>0$. By induction $z^n(1+n\delta)\le1$, because $z\,(1+(n+1)\delta)=1+n\delta-(n+1)\delta^2$. Choose $n$ with $n\,t\delta\ge\lambda B$. If $\lambda Bz^n\ge t$, then $t(1+n\delta)\le\lambda Bz^n(1+n\delta)\le\lambda B\le n\,t\delta$, which contradicts $t>0$. So $\lambda Bz^n<t$.

**Item 6.** $|x-t|\le\lambda t$ is $x-t\le\lambda t$ and $t-x\le\lambda t$; the second holds automatically for $x\ge0$, $\lambda\ge1$. For the counterexample, $|-19|=19\le20$ and $2\le190$, so $\mathrm{Scr}_{10}(2,-19)$ holds, while $|-19-2|=21>20$.

No item needs a division, so all of them hold over any linearly ordered commutative ring; the eventual statement in item 5 additionally needs the ring to be Archimedean.

The passage from item 3 to an infinite ladder is [the infinite-ladder proposition](#prop:infinite-ladder-screen). $\blacksquare$
