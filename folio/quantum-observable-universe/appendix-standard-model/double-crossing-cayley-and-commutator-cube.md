*Let $A$ be a ring and $h, s \in A$ commuting, with $s^2 = hs + 1$.*

1. *(Involution.) $(2s - h)^2 = h^2 + 4$.*
2. *(Cayley.) $(h^2 + 4)(s^2 - 1) = h(2s - h)(s^2 + 1)$, the cleared form of $(\sigma^2 - 1)/(\sigma^2 + 1) = (h/[2])\,(2\sigma - h)/[2]$ with $[2]^2 = h^2 + 4$.*
3. *(Full rotation.) For a unit $q$ in a commutative ring, $h = q - q^{-1}$, $[2] = q + q^{-1}$: $[2]^2 - h^2 = 4$, $2h[2] = 2(q^2 - q^{-2})$, and $2^2 + (q^2 - q^{-2})^2 = (q^2 + q^{-2})^2$. The two candidate values of $|V_{ud}|^2$, $4/(q^2 + q^{-2})^2$ and $[2]^2/([2]^2 + 4h^2)$, differ, after cross-multiplication, by $-h^4(h^2 + 8)$.*
4. *(Commutator.) In an algebra over a commutative ring, if $x^2 = hx + 1$, $y^2 = hy + 1$ and $xyx = yxy$, then $C = xy - yx$ satisfies $C^3 = -(h^2 + 3)C$, and $h^2 + 3 = [3]$ for $h = q - q^{-1}$.*
5. *(No rotation generator.) An algebra with a ring map to a strictly ordered commutative ring has no $J$ with $J^2 = -1$.*

So the double crossing of a Hecke generator is a Cayley rotation with parameter $h/[2]$, and the Cabibbo clause of [the axial–Cabibbo conjecture](#conj:weak-axial-cabibbo-cayley) is the leading order of the full rotation, differing at order $h^4$. Part 5 says the Hecke algebra at real $q$ (which maps to $\mathbb R$ by $\sigma_i \mapsto q$) contains no global rotation generator, while part 4 shows $C^3 = -[3]C$ for the commutator of two adjacent crossings; reading $C/\sqrt{[3]}$ as a rotation generator on its support is a reading.
