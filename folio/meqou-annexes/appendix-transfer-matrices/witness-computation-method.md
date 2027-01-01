An inductive Gröbner–Shirshov reduction is the natural vehicle for the Pauli witnesses. It runs entirely in exact Laurent arithmetic over $\mathbb{Z}[\check{q}, \check{q}^{-1}]$, preventing floating-point error accumulation during algebraic reduction, and grows the braid one strand at a time in lockstep with the mass-number induction in $H_A(q)$.

**Crossing convention**

All computations use the unimodular $(1, -h_{\mathrm{A}})$ crossing convention, writing $h_{\mathrm{A}} = q - q^{-1}$ for the Hecke relation's discriminant:

| Crossing type | $(c, d)$ | Source |
|:---:|:---:|:---|
| $\mathfrak{p}\mathfrak{p}$ (proton–proton) | $(1, 0)$ | positive crossing $\sigma$ |
| $\mathfrak{n}\mathfrak{n}$ (neutron–neutron) | $(1, -h_{\mathrm{A}})$ | negative crossing $\sigma^{-1} = \sigma - (q - q^{-1})$ |
| $\mathfrak{p}\mathfrak{n}$ (mixed) | $(1, -h_{\mathrm{A}}/2)$ | one crossing $\sigma^{\pm 1}$, trace-averaged weight $\tfrac{1}{2}(\sigma + \sigma^{-1})$ |

This yields $\det T_{nn} = -1$ (unimodular), consistent with the Iwahori–Hecke inverse relation.

**Inductive construction**

The engine builds the normal form strand by strand, from $A = 2$ up to the target mass number. At each step $A \to A + 1$:

1. **Extend**: multiply the current normal form by the transfer matrix entry $(c \cdot \sigma_{A-1} + d)$, where $c$ and $d$ are the crossing coefficients from the table above.
2. **Reduce**: apply the Iwahori–Hecke relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ to eliminate all non-reduced words.
3. **Strip $I_8$** (the adjacency-correlation ideal): absorb adjacency correlations $\sigma_i \sigma_{i+1}$ into single-generator terms.
4. **Strip $I_9$** (the closed-shell-chain ideal): collapse closed shell chains by absorbing $w \cdot \sigma_j$ into its prefix $w$ when both are present.
5. **Accumulate**: evaluate the two one-dimensional characters on the kept terms, $\chi_{(1^A)} = \sum_w c_w \cdot (-q^{-1})^{\ell(w)}$ and $\chi_{(A)} = \sum_w c_w \cdot q^{\ell(w)}$.

Steps 3 and 4 are a choice. They keep the support bounded and avoid the $A!$ dimension growth of $H_A(q)$, but they are not quotients by ideals on which the characters vanish: $\chi_{(A)}(\sigma_i\sigma_{i+1}) = q^2$, while the single-generator term that absorbs it has $\chi_{(A)} = q$. The values $\sum_w c_w q^{\ell(w)}$ of the projected normal form therefore differ from the character values of the nucleus element. Without the projection the characters factor over the crossings, and the :refterm[Pauli witness]{#witness-4he} takes the closed form $(-1)^{\binom{A}{2}} q^{2(\binom{N}{2} - \binom{Z}{2})}$, which needs no reduction at all.

**Arithmetic**

Intermediate computations use exact Laurent polynomials in $\mathbb{Z}[\check{q}, \check{q}^{-1}]$, where $\check{q}$ is the spinor information rate satisfying $\check{q}^2 = q$. No real-number specialization enters until final evaluation at $q_0$. The denominator $2^{p_n}$ (from the averaged $\mathfrak{p}\mathfrak{n}$ crossing) is tracked separately and cancels in the Pauli ratio $F_{\mathrm{Pauli}} = \chi_{(1^A)} / \chi_{(A)}$.

**Scalability**

For $A \leq 12$, the symbolic Laurent polynomial reduction completes directly. For medium and heavy nuclei ($A \geq 13$), factored $2 \times 2$ monotone transfer-matrix evaluation at $q_0$ is carried out in arbitrary-precision arithmetic ($\ge 80$ decimal digits, zero IEEE-754 binary64 rounding), avoiding exponential polynomial expansion while preserving full numerical precision.
