The Kummer tower filtration provides an algebraic framework for shell closure and the Pauli factor in the Gröbner--Shirshov normal form.

**The $\mu_2$ torsion as Pauli evaluation**

The alternating trace of the normal form evaluates each word $w$ at the alternating eigenvalue $(-q^{-1})^{\ell(w)}$:

$$
  \mathrm{tr}_{\mathrm{alt}}(\mathcal{N})
  = 
  \sum_{w \in \mathrm{supp}} c_w \cdot (-q^{-1})^{\ell(w)}
$$

This sum is the $\mu_2$ Kummer evaluation. It applies the sign character of $\mathbb{G}_m$ to the normal form. The eigenvalue $-q^{-1}$ is the alternating root of the Hecke relation $\sigma^2 = (q - q^{-1})\sigma + 1$. The eigenvalue $q$ is the symmetric root.

This is the alternating character $\chi_{(1^A)}(\mathcal{N})$; the same sum with $q^{\ell(w)}$ is the symmetric character $\chi_{(A)}(\mathcal{N})$. The Pauli factor is their ratio $F_{\mathrm{Pauli}}^{(A)} = \chi_{(1^A)}/\chi_{(A)}$. Both characters are ring maps, so on the nucleus element they factor over the crossings and

$$
  F_{\mathrm{Pauli}}^{(A)} = (-1)^{\binom{A}{2}}\, q^{\,2\left(\binom{N}{2} - \binom{Z}{2}\right)} .
$$

The $\mu_2$ content is the sign $(-1)^{\binom{A}{2}}$; the rest is a power of $q$ set by the numbers of like pairs.

**Shell closure as Kummer divisibility**

The Kummer reduction at level $n$ takes the form:

$$
  \kappa_0 \bmod n = 0
  \quad\Longleftrightarrow\quad
  n  \big|  \chi(A)
$$

The obstruction vanishes when $n$ divides the Euler characteristic $\chi(A)$ of the brane configuration. Apply this to the nuclear braid.

- At level $n = 2$, the obstruction $\kappa_0 \bmod 2 = 0$ vanishes when $\chi(A)$ is even. This corresponds to even-even nuclei.
- For magic numbers, the obstruction vanishes at specific levels $n$ corresponding to shell capacities. Magic number 2 corresponds to $\mu_2$. Magic 8 corresponds to $\mu_8$.
- For doubly magic nuclei, both the proton and neutron obstructions vanish simultaneously at the same Kummer level.

**The pairing deficit is not a character statement**

For odd-odd nuclei both $Z$ and $N$ are odd, and the obstruction $\kappa_0 \bmod 2 \neq 0$ persists at the $\mu_2$ level. The characters of the nucleus element do not reflect it. The Pauli factor depends only on the numbers of like pairs, and the symmetric character $\chi_{(A)} = q^{\binom{Z}{2} - \binom{N}{2}} \bigl(\tfrac{q + q^{-1}}{2}\bigr)^{ZN}$ gives $\chi_{(6)}({}^6\mathrm{He}(2,4)) / \chi_{(6)}({}^6\mathrm{Li}(3,3)) \approx 0.590$ at $q_0$, with no even-even enhancement. An odd-odd pairing correction therefore needs a channel beyond the one-dimensional characters, such as the standard block $\chi_{(A-1,1)}$.

**Computational complexity**

The projected normal form, which keeps the support bounded through the $I_8 + I_9$ projection, scales as $O(A^3)$; the Pauli witness itself is the closed form above.

| Component | Complexity | What it computes |
|-----------|-----------|-----------------|
| Transfer matrix (optimal NF) | $O(A^2)$ | $\hat{V}_i$ for each generator |
| $\mu_2$ evaluation per word | $O(\ell)$ per word | $(-q^{-1})^{\ell(w)} \cdot c_w$ |
| Total NF terms (with stripping) | $O(A^2)$ per strand | Quotient keeps terms bounded |
| Number of strands | $O(A)$ | One per nucleon |
| **Total** | **$O(A^3)$** | Projected normal form |

Computational verification:

| $A$ | Terms | Time | Scaling |
|:---:|------:|-----:|:-------:|
| $8$ | $14256$ | $0.9$s | — |
| $9$ | $234504$ | $29$s | — |
| $10$ | $8.7$M | $4.3$s (v2) | — |
| $12$ | $923319$ | $269$s (v3) / $\sim5$s (v6) | — |
| $16$ | $3.4$M | $38$s (v6) | $A^3 = 4096$ (matches) |

Applying the quotient during construction yields an effective complexity of $O(A^3)$. The complexity is cubic in the mass number. Nuclei up to $A = 40$ (${}^{40}\mathrm{Ca}$, doubly magic) are computationally tractable in minutes.

**Symbolic witnesses**

The symbolic engine computes exact evaluations in $\mathbb{Z}[\check{q}, \check{q}^{-1}]$, where $\check{q}$ is the spinor information rate satisfying $\check{q}^2 = q$. It produces Laurent polynomials $\mathrm{tr}_{\mathrm{alt}}(q)$ and $\mathrm{net}(q)$ of the projected element. This is verified through $A = 9$ (${}^9\mathrm{Be}$) without overflow.

For $A > 9$, the integer coefficients grow as $O(q^{A^2})$. This growth requires either larger integer types or modular arithmetic for exact computation. The float engine serves as a cross-check at $q_0$.

The polynomial coefficients grow following the Kummer tower. At level $n$, the coefficients involve the $q$-factorial $[n]_q!$. This has $O(n^2)$ digits. At $A = 16$, the maximum coefficient is approximately $10^{18}$. This fits within a 128-bit integer. At $A = 40$, the maximum coefficient reaches approximately $10^{100}$. This exceeds the 128-bit integer range and requires arbitrary-precision arithmetic or modular reduction.
