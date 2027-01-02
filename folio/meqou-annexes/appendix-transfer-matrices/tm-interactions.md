This appendix collects the transfer-matrix changes induced by elementary processes. An interaction changing the crossing type from $(K_1, K_2)$ to $(K_1', K_2')$ is encoded by the $\Delta$ operator:

$$
  \Delta_{K_1 K_2 \to K_1' K_2'}(q) = T_{K_1', K_2'}(q) - T_{K_1, K_2}(q)
$$

**1. The universal beta decay matrix**

The step from any nuclear crossing type to the next is always the same matrix:

$$
  \Delta_\beta(q) = T_{\mathrm{mix}}(q) - T_{nn}(q) = T_{pp}(q) - T_{\mathrm{mix}}(q) = \tfrac{1}{2}(q - q^{-1}) \mathbb{I}
$$

In explicit entries:

$$
  \Delta_\beta(q) = \begin{pmatrix} \frac{q - q^{-1}}{2} & 0 \\ 0 & \frac{q - q^{-1}}{2} \end{pmatrix}
$$

See [Table 1](#tbl:tm-interactions-table1-data). $\Delta_\beta$ is scalar, so it commutes with every transfer matrix. At $q = 1$, $\Delta_\beta = 0$ (no classical parity violation). It is universally applicable to every nucleus and converting nucleon.

**2. Reverse beta decay ($\beta^+$)**

Positron emission runs $\beta^-$ backwards, undoing the crossing-type change. Its transfer-matrix difference is the negated operator:

$$
  \Delta_{\beta^+}(q) = -\Delta_\beta(q)
$$

**3. Photon absorption**

Photon absorption multiplies the word by the [photon](#meqou-standard-model:def:photon) $\gamma(\varphi) = 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$. Its operator is left multiplication $L_\gamma$ on $H_3(q)$, not a $2 \times 2$ factor at one generator: the vertex $\sigma_0\sigma_1^{-1}$ uses two adjacent generators, so it cannot be grouped into the per-generator chain $M_i$ ([factorization caveat](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)). On the blocks of $H_3(q)$, $L_\gamma$ acts as in [the photon's action](#meqou-standard-model:rem:transfer-matrix-operator-properties).

Appending one generator $\sigma_i$ to the chain, $M_i^{(n+1)} = T_{pp}\,M_i^{(n)}$, is a different operation. Its powers solve the [transfer-matrix difference equation](#meqou-foundations:prop:transfer-matrix-difference-equation), with characteristic roots $q$ and $-q^{-1}$.

**4. Pair creation ($\gamma\gamma \to e^- e^+$)**

Pair creation is not a crossing replacement. Two photons fuse by the product $\gamma(\varphi)\,\gamma(\psi)$ in $H_3(q)$ ([Breit--Wheeler process](#meqou-standard-model:def:breit-wheeler-pair-production)). The operator is $L_{\gamma(\varphi)} L_{\gamma(\psi)}$ on $H_3(q)$. The lepton channel is the trace of the electron word $e^- = \sigma_0\sigma_1\sigma_0$ with this product on the two-dimensional block. The product makes a pair whenever it is [not a number](#meqou-standard-model:prop:pair-inactive).

The initial state carries no crossing matrix (§3), so a difference $T_{e^-e^+} - T_{\gamma\gamma}$ is not defined. The identity $T_{\mathrm{mix}} - T_{pp} = -\Delta_\beta$ still holds between crossing matrices. It compares the $e^-e^+$ crossing with a same-chirality crossing, and it is not the pair-creation operator.

**5. Double beta decay ($2\beta$)**

At a generator $\sigma_i$ affected by converting nucleons at positions $p_1$ and $p_2$:

$$
  \Delta M_i^{(2\beta)} = L_i \cdot \Delta_\beta \cdot C_i \cdot \Delta_\beta \cdot R_i + L_i \cdot \Delta_\beta \cdot R_i' + L_i' \cdot \Delta_\beta \cdot R_i
$$

where $C_i$ is the product of unchanged transfer matrices between the converting positions, and $L_i, R_i$ are the products to the left and right. The quadratic term is the nuclear matrix element.

**6. Three-strand transfer matrix with two controls (Toffoli labels)**

On $3$ strands with nucleon types $[\mathfrak{p}, \mathfrak{p}, \mathfrak{n}]$, label strands $1$ and $2$ as controls and strand $3$ as target, as in the Toffoli gate. The braid is [not a Toffoli gate](#meqou-standard-model:prop:flip-amplitude-and-part): its target flips for every pair of controls. At the Markov trace weight $z = q^3/(q^2+1)$, the target-flip amplitude is

$$
  P_{7,6}(q) = -\frac{(q-1)(q+1)(q^6+q^4+2q^2+1)}{2q(q^2+1)^2}
$$

The full $2 \times 2$ Toffoli transfer matrix $\mathbf{M}(q)$ is in [Table 2](#tbl:tm-interactions-table2-data).

**Two cautions.** The factorisation $P_{\mathrm{flip}} = c_{k_1k_2}(q)\cdot\Phi(q)$ with the universal $\Phi(q) = (q-1)(q^{3/2}+q^{1/2}-1)(q^{3/2}+q+1)/2(q+1)^2$ does not hold: $\Phi$ is not in the image of the Toffoli construction under any indexing or convention ([Toffoli transfer matrix](#meqou-standard-model:prop:toffoli-transfer-matrix)). And $\hat V_1 = z$ *does* depend on crossing type. The traced volume at $\sigma_1$ is $\hat V_1(k_1,k_2) = z(q)\,c_{k_1k_2} + d_{k_1k_2}$, which reduces to $z$ only for the crossings with $(c,d) = (1,0)$.

**7. Catalogue of all $\Delta$ operators**

See [Table 3](#tbl:tm-interactions-table3-data).
