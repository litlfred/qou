The two maps are a quarter-turn and an inversion of the punctured plane, and a rotation together with a reflection-like map that reverses it is the standard picture of a dihedral group. Checking the defining relations and tracing the orbit of $\varphi$ shows that no relation beyond the dihedral ones holds, which makes the action faithful.

**The relations.** The map $\sigma(q) = iq$ satisfies $\sigma^4(q) = i^4 q = q$, and $\sigma^k \neq \mathrm{id}$ for $k = 1, 2, 3$, so $\sigma$ has order $4$. The map $\tau(q) = q^{-1}$ is an involution. Their composite is $\sigma\tau(q) = i/q$, and applying it twice gives $i/(i/q) = q$, so $(\sigma\tau)^2 = \mathrm{id}$. These are the defining relations of $D_4$, so $\sigma$ and $\tau$ define an action of $D_4$ on $\mathbb{C}^\times$. The relation $(\sigma\tau)^2 = 1$ is equivalent to $\tau\sigma\tau = \sigma^{-1}$, as the computation in the statement confirms.

**Faithfulness and the golden octet.** The rotations $\sigma^k$ move $\varphi$ to $\varphi, i\varphi, -\varphi, -i\varphi$, and composing with $\tau$ gives the reciprocals $1/\varphi, -i/\varphi, -1/\varphi, i/\varphi$. These eight numbers are distinct because $\varphi \neq \pm 1$ and $\varphi$ is real. So the orbit of $\varphi$ has eight points. The group acting is a quotient of $D_4$, of order at most $8$, and an orbit of size $8$ forces the acting group to have order $8$. Hence the action is faithful, it is free on the orbit of $\varphi$, and that orbit is the golden octet $G_8$. Its real points are the [golden quartet](#prop:golden-quartet-galois) $\{\pm\varphi, \pm 1/\varphi\}$, and its imaginary points are their quarter-turns.

**The octic.** The golden quartet is the root set of $P(z) = z^4 - 3z^2 + 1$. The quarter-turn sends a root $z$ to $iz$, and $P(z/i) = z^4 + 3z^2 + 1$, so the rotated quartet is the root set of that quartic. The product is a difference of squares,

$$
  (z^4 - 3z^2 + 1)(z^4 + 3z^2 + 1) = (z^4 + 1)^2 - (3z^2)^2 = z^8 - 7z^4 + 1,
$$

whose eight roots are $G_8$.

**The real subgroup.** The elements of $D_4$ that map the real axis to itself are those built from $\sigma^2(q) = -q$ and $\tau$. They form $\langle \sigma^2, \tau \rangle \cong \mathbb{Z}/2 \times \mathbb{Z}/2$, and its orbit through $\varphi$ is the real quartet. The remaining elements of $D_4$ carry it onto the imaginary axis.

**Which points have smaller orbits.** A rotation $\sigma^k$ with $k \neq 0$ fixes no point of $\mathbb{C}^\times$. The element $\sigma^k\tau$ sends $q$ to $i^k/q$, so it fixes $q$ exactly when $q^2 = i^k$, that is, when $q$ is an eighth root of unity. So the action is free away from the eighth roots of unity, where every orbit has eight points like $G_8$. The eighth roots of unity split into two orbits of size $4$: the fourth roots of unity $\{\pm 1, \pm i\}$, where $1$ is fixed by $\tau$, and the primitive eighth roots $\{\zeta_8, \zeta_8^3, \zeta_8^5, \zeta_8^7\}$ with $\zeta_8 = e^{i\pi/4}$, where $\zeta_8$ is fixed by $\sigma\tau$ because $i/\zeta_8 = \zeta_8$. $\square$
