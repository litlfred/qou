**Stage 1: Constituent atoms**

- Carbon: $\mathcal{A}_C \in H_{18}(q)$, valence 4
- Hydrogen $H_k$: $\mathcal{A}_{H_k} \in H_2(q)$, valence 1, for $k = 1, 2, 3, 4$

**Stage 2: Molecular assembly in $H_{26}(q)$**

Total strands: $18 + 4 \times 2 = 26$. Each of carbon's 4 valence electrons is shared with one hydrogen, forming 4 single C--H bonds. Each bond contributes 2 attractive $\sigma^{-1}$ crossings.

**Stage 3: Iterative construction**

1. Start with $\mathcal{A}_C$ in NF.
2. Assemble $H_1$: embed in $H_{20}(q)$, apply inter-atomic crossings, apply 1 covalent bond operator (2 attractive crossings), reduce to NF.
3. Assemble $H_2$: embed in $H_{22}(q)$, reduce to NF.
4. Assemble $H_3$: embed in $H_{24}(q)$, reduce to NF.
5. Assemble $H_4$: embed in $H_{26}(q)$, reduce to NF.

The construction order ($H_1$ first, then $H_2$, etc.) does not affect the final NF (confluence). It affects intermediate complexity. The LP dual optimises the assembly ordering to minimise intermediate word count. Confluence concerns one fixed assembly word. If each bond word is re-selected as the bonds form, the selected word, and with it the final normal form, can depend on the order.

**General-tower $d$-simplex $sp^d$ hybridization and unconditional $3\mathrm{D}$ fullerene $12$-pentagon lock (top-down geometric exhaustion).** Extending molecular valence geometry across spatial dimensions $d = 1, \dots, 6$ places tetrahedral $sp^3$ bonding inside a universal simplex ladder. For $d + 1$ unit bond vectors with equal pairwise cosine $c$, the norm identity $\|\sum u_a\|^2 = (d + 1)(1 + d c)$ proves that $A_d^*$ simplex balance holds if and only if $\cos\theta_d = -1/d$, compressing the ideal bond angle monotonically from $180^\circ$ ($d = 1$, $sp$) and $120^\circ$ ($d = 2$, $sp^2$) through the $d = 3$ tetrahedral angle $109.47122^\circ$ ($sp^3$) down to $104.47751^\circ$ ($d = 4$), $101.53696^\circ$ ($d = 5$), and $99.59407^\circ$ ($d = 6$), while Coulson orthogonality $1 + \lambda^2\cos\theta_d = 0$ fixes the $s$-character at $1/(d + 1)$. For closed trivalent carbon cages in $d = 3$, Euler's polyhedral theorem proves unconditionally over $\mathbb{N}$ that every $(f_5, f_6)$ fullerene obeys $f_5 = 12$ with $V = 2 f_6 + 20$, $E = 3 f_6 + 30$, and $F = f_6 + 12$ (governing $\mathrm{C}_{20}, \mathrm{C}_{60}, \mathrm{C}_{70}, \mathrm{C}_{80}$, and generalized to $3 f_3 + 2 f_4 + f_5 - f_7 = 12$), alongside the rich regular-polytope census of $5$ Platonic solids ($d = 3$) and $6$ regular $4$-polytopes ($d = 4$) before Schl\"afli's collapse to just $3$ regular polytopes for all $d \ge 5$. At $d = 3$, Bent's lone-pair rule ($s_{\mathrm{LP}} > 1/4 \implies s_b < 1/4 \implies -1/3 < \cos\theta_b < 0$) connects directly to QOU's Row-$2$ hydride angles ($\mathrm{CH}_4\;109.471^\circ$, $\mathrm{NH}_3\;106.653^\circ$ at $-0.016\%$, $\mathrm{H}_2\mathrm{O}\;104.437^\circ$ at $-0.039\%$).
