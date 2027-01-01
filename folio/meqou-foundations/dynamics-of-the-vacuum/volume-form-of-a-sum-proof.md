A partial of $\Omega$ takes strands off its two ends. The proof follows what is left of $\omega$ and of $\eta$ when that happens. The sign of $-c$ plays no role until the end: if $c$ slides through $\omega$ and $\eta$, then $-c$ does so up to the units $(-1)^k$ and $(-1)^l$, and its inverses are those of $c$ with the opposite sign.

**Item 1.** For a tensor $F \in M^{\otimes i} \otimes N^{\otimes j}$ write $I(F)$ for the sum of its interleavings, so $\Omega = I(\omega \otimes \eta)$. It can be built from the left. Either the first factor is the first factor of $F$ in $M$, or it is the first factor of $F$ in $N$, which has then been carried to the left through all of $M^{\otimes i}$. In the second case the last crossing is with the first factor of $M^{\otimes i}$. This is the crossing rule at the first two places, and the rule further right follows by induction on the length. If no factor is carried, $F$ itself remains, and no step changes the degree.

**Item 4.** The same recursion runs backwards. A tensor that obeys the crossing rule is known at the word that starts with a factor of $N$ once it is known at the words where that factor stands further right. By induction on the length, $t = I(F)$, where $F$ consists of the sorted components of $t$. Here $F = a\,(\omega \otimes \eta)$, and $I$ is linear.

**The crossing slides through partials.** *If $u$ is a mixed partial of $\omega$, then carrying $n$ through $u$ gives a sum of terms $n' \otimes u'$ in which every $u'$ is a combination of mixed partials of $\omega$ of the same length.* For $u = \omega$ this is the assumption. Suppose it holds for $t$, and let $u_m$ be the partials of $t$ in its first factor. Carrying $n$ through $t$ crosses the other factors first and the first factor last. So the partials of the result in its first factor of $M$ are combinations of the results for the $u_m$, with the coefficients of $c$. Since $c$ is invertible, the results for the $u_m$ are in turn combinations of partials of elements of the span, and so lie in the span. For partials in the last factor, $n$ meets that factor first. The coefficients are then those of $c$ with $M$ turned around, which is invertible too. For $m$ carried through the partials of $\eta$ the two ends change places: partials in the last factor use that $c$ is invertible, and partials in the first factor use $c$ with $N$ turned around.

**Every partial of $\Omega$ is an interleaving of partials.** Let $u$ and $v$ be mixed partials of $\omega$ and $\eta$. Take one factor off an end of $I(u \otimes v)$.

- A factor of $M$ at the left end is the first factor of $u$. This leaves $I(u' \otimes v)$, with $u'$ a partial of $u$.
- A factor of $N$ at the left end is the first factor of $v$ after passing through $u$. This leaves a sum of terms $I(u'' \otimes v')$, with $v'$ a partial of $v$ and $u''$ in the span of the partials of $\omega$ of the same length as $u$.
- At the right end the roles are exchanged.

By induction, every partial of $\Omega$ of length $m$ is a combination of $I(u \otimes v)$ with $u$ and $v$ mixed partials of $\omega$ and $\eta$ whose lengths add up to $m$.

**Item 2.** Let $m = 2$. There are three cases.

- *Lengths $2$ and $0$.* Then $v$ is a constant, and $I(u \otimes v)$ is a multiple of $u$, a law of $\omega$.
- *Lengths $0$ and $2$.* This gives the laws of $\eta$.
- *Lengths $1$ and $1$.* Then $I(m \otimes n) = m \otimes n - c(m \otimes n)$.

So the laws of $\Omega$ lie in the span of the three kinds. For the converse, each kind has to be reached.

- *The crossing law.* Take all but one factor of $N$ off the left end of $\Omega$ while all of $\omega$ is still there. By the sliding assumption each such step leaves $\omega$ as it was, up to a unit. Then take factors of $M$ off the left end, all but one. This gives $I(u \otimes v)$ for all partials $u$ and $v$ of length one taken from the first factors, up to units. By assumption these $u$ span $M$ and these $v$ span $N$.
- *The laws of $\eta$.* Take factors of $N$ off the left end in the same way, and then off the right end, where nothing has to be crossed. Then take off all of $\omega$ from the left. What is left is any law of $\eta$ times a coefficient of $\omega$. These coefficients generate the unit ideal: one more partial of an element of $M$ that belongs to a basis is $1$.
- *The laws of $\omega$.* Exchange the roles and the two ends. Factors of $M$ come off the right end while all of $\eta$ is still there.

**Item 3.** A map satisfies a span of laws exactly when it satisfies the generators. The value of $m \otimes n - c(m \otimes n)$ at $z$ is the difference of the two sides of the equation.

**Item 5.** Carrying $n$ through $\omega$ uses $k$ crossings. So with $s\,c$ in place of $c$, the result $n \otimes \omega$ is multiplied by $s^k$, and $s^k \omega = \omega$. A scalar that kills $\omega$ kills its partials, hence $M$, so it is zero. Therefore $s^k = 1$, and in the same way $s^l = 1$. Since $k$ and $l$ are coprime, $s = 1$.

**Item 6.** The exchange carries a factor through any tensor without changing either. It is its own inverse, and turned around it is again an exchange. $\square$
