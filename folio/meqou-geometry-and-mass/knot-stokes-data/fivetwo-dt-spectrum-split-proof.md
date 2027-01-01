A $\tau$-symmetric reading cannot tell a pair from its swap, by definition. So it can recover the ordered pair only if the swap does nothing, that is only if the two entries are equal. The proof therefore reduces to one inequality between two integers, and the bar grading restates that inequality as the nonvanishing of an odd part.

**The input.** The two integers are read off the leading ($q \to 0$) Stokes matrices of the $5_2$ Stokes sandwich of Garoufalidis, Gu and Mariño \cite{garoufalidis-gu-marino2023peacock},

$$
S^{+}(0) = \begin{pmatrix} 1 & 4 & 0 \\ 0 & 1 & 0 \\ -3 & -9 & 1 \end{pmatrix},
\qquad
S^{-}(0) = \begin{pmatrix} 1 & 0 & 3 \\ -4 & 1 & -3 \\ 0 & 0 & 1 \end{pmatrix},
$$

so $\mathrm{dt}^{+} = S^{+}(0)_{01} = 4$ and $\mathrm{dt}^{-} = S^{-}(0)_{02} = 3$. These two matrices are taken as given, and every step below is a finite statement about integers.

**Step 1: a symmetric reading takes the same value on the pair and its swap.** The involution acts by $\tau(a, b) = (b, a)$, and applying it twice returns the pair. If $g(a,b) = g(b,a)$ for all integers $a, b$, then in particular $g(\mathrm{dt}^{+}, \mathrm{dt}^{-}) = g(\mathrm{dt}^{-}, \mathrm{dt}^{+})$. This is the first half of the statement, and it is the hypothesis on $g$ evaluated at one point.

**Step 2: the swap moves the $5_2$ pair.** The difference is $\mathrm{dt}^{+} - \mathrm{dt}^{-} = 4 - 3 = 1 \neq 0$, so $(4, 3) \neq (3, 4)$. This is the second half of the statement.

**Step 3: together they rule out recovery.** Suppose some function $h$ recovered the ordered pair from the scalar, $h\bigl(g(p)\bigr) = p$ for every pair $p$. Applying $h$ to the equality of Step 1 gives $p = \tau p$ for $p = (4, 3)$, which Step 2 forbids. So no $\tau$-symmetric $g$, however it is built, determines which of the two constants sits in $S^{+}$ and which in $S^{-}$. The argument quantifies over all $g$; it uses nothing about $g$ except its symmetry.

**Step 4: the same fact as a bar grading.** Split a pair into its even and odd parts, $e = a + b$ and $o = a - b$. The involution fixes $e$ and negates $o$, and the pair is recovered from the two parts by $2a = e + o$ and $2b = e - o$, so the grading loses no information. A pair and its swap share $e$ and have opposite $o$; a symmetric reading sees only what the two have in common, and so it discards exactly the sign of $o$. For $5_2$ the grading is $(e, o) = (7, 1)$. "No symmetric scalar serves the datum" and "the odd part is nonzero" are therefore the same condition, which is the sense in which the DT count is a bar-graded object (compare [the bar-odd arithmetic home](#rem:fivetwo-bar-odd-arithmetic-home)).

**Step 5: the four readings are distinct, and the contrast with $4_1$.** The even sum, the two members and the odd difference are $7$, $4$, $3$ and $1$, which are pairwise different integers. For the figure-eight knot the leading Stokes block carries the single constant $3$ in both chiral positions, so its pair is $(3,3)$, its odd part is $0$, the swap fixes it, and a symmetric scalar loses nothing. Chirality is what separates the readings for $5_2$. $\blacksquare$

The argument is exact integer arithmetic on the two leading matrices. It does not use the higher-order coefficients of $S^{\pm}(q)$, and the identification of these matrices with the Stokes data of the resummed $5_2$ series rests on the cited source.
