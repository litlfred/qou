> *General Volume 0 foundation:* The model-independent statement holds in general as [#meqou-foundations:prop:ordered-hecke-word-transfer-factorisation](#meqou-foundations:prop:ordered-hecke-word-transfer-factorisation); here we record its Standard Model nuclear-sector specialisation.

For a nuclear word in ordered form, with the generators in increasing order and each in one contiguous block $a_i\sigma_i + b_i$, the canonical trace factorises over the generators, so its logarithm decomposes as a sum of generator volumes. Without the ordering the factorisation fails in general: the word $\sigma_0\sigma_1\sigma_0$ returns to $\sigma_0$ after $\sigma_1$, and $\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = hz^2 + z \neq z^3$, with $h = q - q^{-1}$. A :refterm[transfer matrix]{#transfer-matrix-operator} product computes each generator's volume.

At each generator $\sigma_i$, nucleon $i$ crosses with subsequent nucleons. These crossings act on $\sigma_i$ and reduce via the Hecke relation to a linear combination:

$$
  \prod_{j=i+1}^{A-1} C_{ij}(\sigma_i)
  = 
  a_i  \sigma_i + b_i
$$

The coefficients $(a_i, b_i)$ satisfy a recurrence, defining a $2 \times 2$ transfer matrix $T_j$ at each crossing.

**Generator volume profile**

The Markov-traced volume at generator $\sigma_i$ is $\hat{V}_i = z \cdot a_i + b_i$. For a word in ordered form the canonical trace is the product $\prod_i \hat{V}_i$.

**Step count**

The transfer matrix product at $\sigma_i$ is $M_i = \prod_{j=i+1}^{A-1} T_j$, one step per crossing. The total step count across all generators matches the number of nucleon pairs, $\binom{A}{2}$.
