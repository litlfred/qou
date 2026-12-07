**Scope.** This proof assumes [the Borromean quark conjecture](#conj:borromean-quark), which supplies the two single-wrap net coefficients $\mathrm{net}(p) = 1 - \tfrac h2$ and $\mathrm{net}(n) = 1 - \tfrac{3h}{2} + \tfrac{h^2}{2}$, and it takes the $Q$-value in the form $\mathfrak{Q}_\beta = |\mathrm{net}(n) - \mathrm{net}(p)|\,\mathfrak{E}_0$ with $\mathfrak{E}_0 = m_e/(q(q-1))$, as in the statement. Both are inputs, not results proved here. Granted them, the identity is exact; it holds for every value of $\Delta\mathrm{tr}$ and says nothing about whether the dressed functional matches the deuteron's binding energy.

The idea is that the neutron and proton net coefficients differ by a multiple of the proton coefficient itself: $\mathrm{net}(n) - \mathrm{net}(p) = -h\,\mathrm{net}(p)$. The $Q$-value is built from that difference, so it is $h$ times the proton coefficient times the energy scale. The binding dressing is the proton coefficient times the same energy scale. The two therefore differ by exactly one factor of $h$, and dividing by $h$ turns one into the other.

**Step 1: the net difference factors through $\mathrm{net}(p)$.** Subtracting the two coefficients,
$$
\mathrm{net}(n) - \mathrm{net}(p) = \Bigl(1 - \tfrac{3h}{2} + \tfrac{h^2}{2}\Bigr) - \Bigl(1 - \tfrac h2\Bigr) = -h + \tfrac{h^2}{2} = -h\Bigl(1 - \tfrac h2\Bigr) = -h\,\mathrm{net}(p).
$$
This is a polynomial identity in $h$: it uses no division and no sign information, so it holds over any commutative ring containing $h$. It is the structural core of the proposition: the change in net coefficient from proton to neutron is proportional to the proton's own coefficient.

**Step 2: removing the absolute value.** The $Q$-value uses $|\mathrm{net}(n) - \mathrm{net}(p)|$, so we need the sign of $-h\,\mathrm{net}(p)$. In the aether regime $q > 1$ we have $0 < h < 2$. Then $h > 0$, and $\mathrm{net}(p) = 1 - \tfrac h2 > 0$ because $h < 2$. Hence $-h\,\mathrm{net}(p) < 0$ and
$$
|\mathrm{net}(n) - \mathrm{net}(p)| = h\,\mathrm{net}(p).
$$
This is the one place where the order on the real numbers is used; without $0 < h < 2$ the absolute value could not be resolved and the statement would need a sign.

**Step 3: the $Q$-value.** Substituting Step 2 into the $Q$-value gives
$$
\mathfrak{Q}_\beta = \mathfrak{E}_0\,h\,\mathrm{net}(p).
$$
This agrees with the closed form $\mathfrak{Q}_\beta = m_e(2-h)h/(2q(q-1))$ of [the symbolic $Q$-value](#prop:neutron-qvalue-symbolic), since $h\,\mathrm{net}(p) = h(2-h)/2$.

**Step 4: the binding dressing.** Since $h > 0$ we may divide Step 3 by $h$, getting $\mathfrak{E}_0\,\mathrm{net}(p) = \mathfrak{Q}_\beta/h$. Here $\mathfrak{E}_0$ is well defined because $q > 1$ makes $q(q-1) \neq 0$. Multiplying by an arbitrary $\Delta\mathrm{tr}$ gives
$$
\mathfrak{E}_0\cdot\mathrm{net}(p)\cdot\Delta\mathrm{tr} = \mathfrak{Q}_\beta\cdot\frac{\Delta\mathrm{tr}}{h},
$$
which is the claim. The dressing factor $1 - \tfrac h2$ in the deuteron functional is therefore not a new parameter. It is the proton coefficient that already appears in the $Q$-value.

**Bar parity.** The [bar involution](#def:bar-involution) $q \mapsto q^{-1}$ sends $h$ to $-h$. So $\mathrm{net}(p) = 1 - \tfrac h2$ goes to $1 + \tfrac h2$ and has no definite parity, and the two sides of the identity are related by the odd factor $h$, not split into even and odd parts. ∎
