The Gröbner--Shirshov normal form $\mathcal{N}(Z, N)$ of a :refterm[nucleus]{#meqou-standard-model:stable-nucleus} in $H_A(q)$ is a formal sum over reduced braid words:

$$
  \mathcal{N}(Z, N)
  = 
  \sum_{w \in \mathrm{supp}} c_w \cdot w.
$$

Each amplitude $c_w \in \mathbb{Z}[q^{\pm 1}]$ is an exact Laurent polynomial in the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. The support $\mathrm{supp} \subset S_A$ consists of reduced words in the symmetric group.

**Content of the NF**

Each reduced word $w$ of length $\ell(w)$ represents a configuration of $\ell(w)$ simultaneously active crossings in the nuclear braid. The amplitude of this configuration is $c_w$.

The word length $\ell$ has a direct physical interpretation.

See [Table 1](#tbl:groebner-nf-computation-table1-data).

The weight distribution $W(\ell) = \sum_{|w| = \ell} |c_w|$ defines the total amplitude at each correlation level. For all computed nuclei with $A \leq 12$:

- $W(L_{\max}) \gg W(0)$. The fully correlated state carries the largest amplitude. This determines the shell binding energy via many-body correlations.
- $W(0) + W(1)$. This is the amplitude in the optimal basis $\{\mathbf{1}, \sigma_0, \ldots, \sigma_{A-2}\}$. The transfer matrix computes this directly via traced volumes $\hat{V}_i$.
- $W(\ell) / W(\ell - 1) \approx q^{c}$. The weight grows exponentially. Each Hecke reduction $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ transfers amplitude from degree $\ell$ to degrees $\ell - 1$ and $\ell - 2$. This scales by $q - q^{-1} \approx 0.209$.

**Quotient ideals reduce $A!$ to $A$**

The raw normal form contains up to $|S_A| = A!$ terms. For nuclei in the valley of stability with $N \geq Z - 1$, two quotient ideals reduce this to exactly $A$ terms. This forms the optimal Gröbner--Shirshov basis.

**$I_8$ (adjacency correlation).** A reduced word $\sigma_i \sigma_{i+1}$ of length $2$ is absorbed into the single-generator term $\sigma_{i+1}$ when the latter is present. The coefficient of $\sigma_i \sigma_{i+1}$ matches the off-diagonal entry of the transfer matrix product $M_i$ at $\sigma_i$.

Adjacency correlation represents the non-commutative coupling between neighbouring crossings. It appears as the off-diagonal entry of the $2 \times 2$ transfer matrix $T(c, d)$ acting on the Hecke state $(a \sigma + b)$. The optimal basis encodes this coupling in the ratio $c_{\sigma_i \sigma_{i+1}} / c_{\sigma_{i+1}}$, which is a function of $q$ alone.

**$I_9$ (closed shell chain collapse).** A reduced word $w \cdot \sigma_j$ is absorbed when its prefix $w$ is present. Apply this recursively from longest to shortest words. This collapses the entire normal form to the standard basis $\{\mathbf{1}, \sigma_0, \ldots, \sigma_{A-2}\}$.

Each generator $\sigma_i$ contributes a transfer matrix chain $M_i = \prod_{j > i} T_{K_i, K_j}(q)$. The extension $w \cdot \sigma_j$ represents the next step in this chain. The chain collapses to a single term $\hat{V}_i = z \cdot (M_i)_{00} + (M_i)_{10}$. This yields the Markov-traced volume.

**Necessity of $d \neq 0$ for $I_9$.** Multiply the normal form by $(c \cdot \sigma_k + d)$. This scales every existing word by $d$ and extends each word by $c \cdot \sigma_k$. For every extended word $w \cdot \sigma_k$, the prefix $w$ survives from the $d$-term. This allows $I_9$ to absorb it. This mechanism fails if $d = 0$.

For proton–proton crossings, $d = 0$. Without the prefix, $I_9$ lacks an anchor for chain stripping. The condition $d \neq 0$ holds for neutron–neutron ($d = -(q - q^{-1})$) and proton–neutron ($d = -(q - q^{-1})/2$) crossings. The valley of stability condition $N \geq Z - 1$ ensures at least one $d \neq 0$ crossing at every generator.

**The histogram is universal in $A$**

The term-count histogram $h(\ell) = \#\{w : |w| = \ell\}$ tallies reduced words at each length. This is verified for $A \leq 8$. The histogram is identical for all $(Z, N)$ at the same $A$, such as ${}^8\mathrm{Be}(4,4)$ and ${}^8\mathrm{Li}(3,5)$.

The histogram depends only on the Iwahori--Hecke algebra $H_A(q)$. It factors as a product of $q$-integers.

See [Table 2](#tbl:groebner-nf-computation-table2-data).

These are $q$-multinomial coefficients. The palindromicity of the histogram polynomial reflects the Poincaré duality of the Bruhat order on the support. This is verified up to $A \leq 7$.

**The weight distribution carries the pairing energy**

The $A$-universal histogram depends only on $A$. The weight distribution $W(\ell)$ depends on $(Z, N)$. At constant $A$:

- Even-even nuclei exhibit higher total weight. This reflects stronger coherence from nucleon pairing.
- Odd-odd nuclei exhibit lower total weight. Unpaired crossings weaken the chain anchor.

This even-odd contrast belongs to the projected normal form. On the nucleus element itself the symmetric character factors over the crossings, $\chi_{(A)} = q^{\binom{Z}{2} - \binom{N}{2}} \bigl(\tfrac{q + q^{-1}}{2}\bigr)^{ZN}$, so at $A = 6$ the ratio $\chi_{(6)}({}^6\mathrm{He}(2,4)) / \chi_{(6)}({}^6\mathrm{Li}(3,3)) = 2q^{-5}/(q + q^{-1}) \approx 0.590$ at $q_0$; it carries no pairing enhancement.

In the normal form, adjacent same-type crossings (even occupancy) trigger the Hecke product $\sigma^2 = (q - q^{-1})\sigma + 1$. The generated $\mathbf{1}$ term anchors the $I_9$ chain. Unpaired crossings (odd occupancy) produce only the $\sigma$ term. This weakens the anchor and reduces the total amplitude.

**The Pauli factor is a character ratio**

The two one-dimensional characters of $H_A(q)$ are the symmetric character $\chi_{(A)}$ ($\sigma_i \mapsto q$) and the alternating character $\chi_{(1^A)}$ ($\sigma_i \mapsto -q^{-1}$). On a normal form $\mathcal{N} = \sum_w c_w T_w$ they read $\chi_{(A)}(\mathcal{N}) = \sum_w c_w q^{\ell(w)}$ and $\chi_{(1^A)}(\mathcal{N}) = \sum_w c_w (-q^{-1})^{\ell(w)}$. The Pauli factor is their ratio,

$$
  F_{\mathrm{Pauli}}^{(A)}
  =
  \frac{\chi_{(1^A)}(\mathcal{N})}{\chi_{(A)}(\mathcal{N})} .
$$

Both characters are ring maps, so on the nucleus element, a product of one crossing factor per pair of strands, they factor over the crossings. Each factor $c\,\sigma + d$ contributes the two eigenvalues

$$
  \lambda_+ = c \cdot q + d,
  \qquad
  \lambda_- = c \cdot (-q^{-1}) + d,
$$

which are the per-generator transfer-matrix eigenvalues. The ratio $\lambda_-/\lambda_+$ is $-q^{-2}$ for a proton pair, $-q^{2}$ for a neutron pair and $-1$ for a mixed pair, so

$$
  F_{\mathrm{Pauli}}^{(A)} = (-1)^{\binom{A}{2}}\, q^{\,2\left(\binom{N}{2} - \binom{Z}{2}\right)} .
$$

The per-generator transfer matrix therefore determines the Pauli factor. What it cannot do is separate the standard irreducible representation: the enlarged $6 \times 6$ matrix $T_6(c, d) = c \cdot R(\sigma_0) + d \cdot I_6$ has the same two eigenvalues, each with multiplicity $3$, because $\sigma_0$ in the standard representation has both eigenvalues. The two-dimensional character $\chi_{(2,1)}$ is the multi-generator quantity.

For every nucleus with $Z = N$ the proton and neutron pairs cancel and $F_{\mathrm{Pauli}} = (-1)^{\binom{A}{2}}$. The values at $q_0$ are listed in [Table 3](#tbl:groebner-nf-computation-table3-data).

The exact normal forms for $A \leq 12$ use the $I_8 + I_9$ projection to keep the support bounded. That projection does not commute with the characters, so the projected polynomials $\mathrm{net}(\check{q})$ and $\mathrm{tr}_{\mathrm{alt}}(\check{q})$ in the spinor information rate $\check{q}$ ($\check{q}^2 = q$) are data of the projected element, not character values of the nucleus element.

**Streaming pattern discovery**

During inductive construction, the quotient ideals $I_8$ and $I_9$ strip terms at each strand boundary. The engine identifies the most frequent suffix patterns before stripping. This suggests candidates for new structural ideals.

For ${}^{16}\mathrm{O}$ at strand $8$, $\sigma_7 \sigma_8$ appears $52{,}230$ times. This is the $I_8$ adjacency pattern at the newest generator. The pattern $\sigma_4 \sigma_6 \sigma_7 \sigma_8$ appears $14{,}262$ times. This reveals a $4$-generator chain that skips $\sigma_5$. It represents a potential $I_{11}$ candidate.

The weight distribution $W(\ell)$ and the Pauli accumulator $\mathrm{tr}_{\mathrm{alt}}$ are preserved exactly through stripping. No physical data is lost. Compute the $A$-universal histogram $h(\ell)$ once from the minimal case $N(1, A-1)$.
