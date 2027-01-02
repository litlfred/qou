**Definition.** The **proton word** $\mathfrak{p}$ and the **neutron word** $\mathfrak{n}$ are the elements of $H_3(q)$ built in three steps: three photon pairs produce three quark–antiquark pairs, one quark is taken from each pair, and the three quarks are confined by the Borromean braid $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$:

$$
  \mathfrak{p}
  =
  \mathcal{B}_3
  \cdot C(\mathfrak{u},\mathfrak{u};\sigma_0)
  \cdot C(\mathfrak{u},\mathfrak{d};\sigma_0)
  \cdot C(\mathfrak{u},\mathfrak{d};\sigma_1),
  \qquad
  \mathfrak{n}
  =
  \mathcal{B}_3
  \cdot C(\mathfrak{u},\mathfrak{d};\sigma_0)
  \cdot C(\mathfrak{u},\mathfrak{d};\sigma_0)
  \cdot C(\mathfrak{d},\mathfrak{d};\sigma_1).
$$

With $h = q - q^{-1}$, the letter $C(\cdot,\cdot;\sigma_i)$ is $\sigma_i$ for two up quarks, $\sigma_i - h$ for two down quarks, and $\sigma_i - h/2$ for a mixed pair. The quark flavours are input: the construction does not select them. It models the :refterm[proton]{#categorical-proton} and the :refterm[neutron]{#categorical-neutron}.

**The 4-term photon**

Each photon carries the full color content:

$$
  \gamma_k
  =
  \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}
$$

where $\varphi_{01}\sigma_0\sigma_1^{-1} = \varphi_{01}(L_+ - h\sigma_0)$ is the chiral pair-production vertex. When $\varphi_{01} \neq 0$, the electron-word ($e^-$) channel opens directly in the $\gamma\gamma$ product.

**Three pair productions**

Three independent $\gamma\gamma$ collisions produce three quark--antiquark pairs. Each collision NF contains six terms. The quark is the crossing content. The antiquark is the mirror crossing.

**Confinement**

One quark is selected from each pair, and the three are confined by $\mathcal{B}_3$. This choice is part of the definition. That $\mathcal{B}_3$ is the confinement operator of least action is expected and not proved.

**Proton and neutron in characters**

Each nucleon normal form is read through the class functions of $H_3(q)$, $\mathrm{tr}_M = \sum_{\lambda \vdash 3} y_\lambda \chi_\lambda$, with the Markov weights at $z_D = q^3/(q^2+1)$, where $y_{(1^3)} = 0$. The two one-dimensional characters are ring maps, $\chi_{(3)}(\sigma_i) = q$ and $\chi_{(1^3)}(\sigma_i) = -q^{-1}$, and both send $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ to $1$. Hence

$$
  \chi_{(3)}(\mathfrak{p}) = \tfrac{q}{4}\,(q + q^{-1})^2,
  \qquad
  \chi_{(3)}(\mathfrak{n}) = \tfrac{q^{-1}}{4}\,(q + q^{-1})^2,
$$

and $\chi_{(1^3)}(\mathfrak{n}) = -\chi_{(3)}(\mathfrak{p})$, $\chi_{(1^3)}(\mathfrak{p}) = -\chi_{(3)}(\mathfrak{n})$. The symmetric characters of the two nucleons differ by exactly $q^{-2}$. At the proton $q_0$ the values are those of [the proton table](#tbl:four-term-pair-nucleon-table2-data) and [the neutron table](#tbl:four-term-pair-nucleon-table3-data); the Markov traces are $\mathrm{tr}_M(\mathfrak{p}) \approx 0.544$ and $\mathrm{tr}_M(\mathfrak{n}) \approx 0.415$. [The two-dimensional character](#prop:nucleon-word-two-dim-character) also has a product form, with

$$
  \frac{\chi_{(2,1)}(\mathfrak{p})}{\chi_{(2,1)}(\mathfrak{n})} = \frac{q^2 + q^{-2}}{(q + q^{-1})^2}
$$

wherever $\chi_{(2,1)}(\mathfrak{n})$ and $q + q^{-1}$ are invertible.

**Confinement universality**

With the quark flavours supplied as input, the nucleon NF does not depend on the photon coefficients, because the confinement word contains none of them. Sweeping $\varphi_{01}$ from $0$ to $0.2$ therefore leaves the proton and neutron NFs unchanged by construction; the sweep is a consistency check of the construction, not a test of a physical decoupling.
