Oxygen-16 ($Z = 8$, $N = 8$, $A = 16$) is the first doubly-magic :refterm[nucleus]{#stable-nucleus} beyond ${}^{4}\mathrm{He}$. Both $Z = 8$ and $N = 8$ are nuclear magic numbers, corresponding to the closure of the $1p$ shell.

**Construction**

Build the derived atom $\mathcal{A}^{\mathrm{der}}(8, 8)$ via the following four steps:

1. **48 pair productions** yield 16 quark triples.
2. **16 Borromean confinements** yield 8 proton normal forms and 8 neutron normal forms.
3. **Inductive nuclear assembly** consists of 15 inter-nucleon crossings. Each undergoes Gröbner--Shirshov reduction.
4. **8 electron Hopf links** yield the neutral ground-state $1s^2 2s^2 2p^4$ electron configuration (an open $2p$ valence shell).

**Expected operator sequence**

Under the three-regime structure ([three nuclear operator regimes](#rem:nuclear-operator-regimes)), the 15 inter-nucleon steps begin with the Regime I shell-filling braid $(\sigma_0\sigma_1)^2\sigma_0$, switch to Regime II operators $L_\pm \in \{\sigma_0\sigma_1, \sigma_1\sigma_0\}$ at the ${}^4\mathrm{He}$ magic-shell closure ($Z = N = 2$), revert to Regime III bare typed crossings $\{C_{pp}, C_{pn}, C_{nn}\}$ across the open $1p$ shell ($5 \leq A \leq 15$), and return to Regime II ($L_\pm$) at the $Z = N = 8$ closure of the $1p$ shell. As recorded in [three nuclear operator regimes](#rem:nuclear-operator-regimes), demand closure beyond ${}^4\mathrm{He}$ is not yet proved.

**Scaling**

The inductive reduction for $A = 16$ requires 15 inter-nucleon Hecke multiplications. Expanding the full unreduced braid product in $H_{48}(q)$ before reduction is intractable because the number of terms grows exponentially in the crossing count. Reducing after every multiplication keeps each intermediate inside the normal-form basis, with support bounded by $\min(6 \cdot 12^{k-1}, (3A)!)$ at step $k$ under separated supports ([inductive Gröbner--Shirshov reduction](#prop:inductive-gb-reduction)).

**Doubly magic prediction**

The periodic table demand conjecture ([periodic table demand](#rem:periodic-table-demand)) predicts that $\mathcal{A}^{\mathrm{der}}(8, 8)$ minimizes $|\mathrm{dem}|$ among all $A = 16$ isobars. Testing this requires computing $\mathcal{A}^{\mathrm{der}}(Z, 16 - Z)$ for all $0 \leq Z \leq 16$ and comparing demand magnitudes. Consistent with ${}^4\mathrm{He}$ in [periodic table demand](#rem:periodic-table-demand) (which has $|\mathrm{dem}| = 0.098 > 0$), doubly-magic stability in this model does not require $|\mathrm{dem}| = 0$ identically; determining the exact demand magnitude of $\mathcal{A}^{\mathrm{der}}(8, 8)$ remains an open computation.
