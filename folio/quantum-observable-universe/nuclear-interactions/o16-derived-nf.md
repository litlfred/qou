Oxygen-16 ($Z = 8$, $N = 8$, $A = 16$) is the first doubly-magic :refterm[nucleus]{#stable-nucleus} beyond ${}^{4}\mathrm{He}$. Both $Z = 8$ and $N = 8$ are nuclear magic numbers, corresponding to the closure of the $1p$ shell.

**Construction**

Build the derived atom $\mathcal{A}^{\mathrm{der}}(8, 8)$ via the following four steps:

1. **48 pair productions** yield 16 quark triples.
2. **16 Borromean confinements** yield 8 proton normal forms and 8 neutron normal forms.
3. **Inductive nuclear assembly** consists of 15 inter-nucleon crossings. Each undergoes Gröbner--Shirshov reduction.
4. **8 electron Hopf links** yield the closed $1s^2 2s^2 2p^4$ electron configuration.

**Expected operator sequence**

By the three-regime theory, the 15 inter-nucleon operators follow the predicted pattern. At step 16, the final operator must be a Hopf link that achieves deficit closure. This closes the $1p$ neutron shell.

**Scaling**

The inductive reduction for $A = 16$ requires at most 15 Hecke multiplications. At $A = 16$, the unreduced braid word contains $\sim 10^{10}$ terms. The inductive approach reduces after every multiplication, so each intermediate stays inside the normal-form basis and its size is bounded as in [inductive Gröbner--Shirshov reduction](#prop:inductive-gb-reduction).

**Doubly magic prediction**

The periodic table deficit conjecture predicts that $\mathcal{A}^{\mathrm{der}}(8, 8)$ minimizes $|\mathrm{dem}|$ among all $A = 16$ isotopes. Testing this requires computing $\mathcal{A}^{\mathrm{der}}(Z, 16 - Z)$ for all $0 \leq Z \leq 16$ and comparing deficit magnitudes. If both the proton and neutron shells independently achieve deficit closure, the doubly-magic nucleus attains $|\mathrm{dem}| = 0$, indicating complete stability.
