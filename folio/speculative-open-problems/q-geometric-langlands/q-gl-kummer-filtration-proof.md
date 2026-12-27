*Part 1.* The function $F(w) = f(e^{2\pi i w})$ is entire and has no zeros, so $F = e^H$ with $H$ entire. Since $F(w+1) = F(w)$, the function $H(w+1) - H(w)$ takes values in $2\pi i\mathbb{Z}$, and by continuity it is a constant $2\pi i k$. Then $H(w) - 2\pi i k w$ has period $1$, so it is $h(e^{2\pi i w})$ for a holomorphic $h$ on $\mathbb{C}^\times$. If $z^k = e^{h(z)}$, the same comparison at $w$ and $w + 1$ gives $k = 0$, which proves uniqueness.

*Part 2.* The degree adds under multiplication. A gauge transformation multiplies $f$ by $g(qz)/g(z)$, which has degree $0$, because $(qz)^l/z^l$ is a constant. So a system equivalent to $b^n$ has degree $n$ times that of $b$. Conversely, if $k = nj$, then $f$ is the $n$-th power of $z^j e^{h(z)/n}$.

*Part 3* follows from part 2 applied to the system $z^n$.
