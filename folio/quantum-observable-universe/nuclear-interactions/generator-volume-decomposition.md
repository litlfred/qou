For a nuclear word in ordered form, with the generators in increasing order and each in one contiguous block $a_i\sigma_i + b_i$, the canonical trace factorises over the generators, so its logarithm decomposes as a sum of generator volumes. Without the ordering the factorisation fails in general: the word $\sigma_0\sigma_1\sigma_0$ returns to $\sigma_0$ after $\sigma_1$, and $\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = hz^2 + z \neq z^3$, with $h = q - q^{-1}$. A :refterm[transfer matrix]{#transfer-matrix-operator} product computes each generator's volume. These terms organize as a jet expansion in the nucleon count.

At each generator $\sigma_i$, nucleon $i$ crosses with subsequent nucleons. These crossings act on $\sigma_i$ and reduce via the Hecke relation to a linear combination:

$$
  \prod_{j=i+1}^{A-1} C_{ij}(\sigma_i)
  = 
  a_i  \sigma_i + b_i
$$

The coefficients $(a_i, b_i)$ satisfy a recurrence, defining a $2 \times 2$ transfer matrix $T_j$ at each crossing.

## Jet expansion in the nucleon count

The transfer matrix product $M_i = \prod_{j=i+1}^{A-1} T_j$ admits a jet expansion. Each order corresponds to a color degree. The total step count across all generators matches the number of nucleon pairs, $\binom{A}{2}$.

## Beta decay as the 1-jet variation

Single beta decay changes one nucleon type. The trace variation represents the 1-jet of the volume functional in the nucleon-type variable.

## Double beta decay as the 2-jet variation

Double beta decay changes two nucleons simultaneously. The trace variation includes a 2-jet cross-term encoding the correlation between the converting nucleons.

For neutrinoless double beta decay, the 2-jet cross-term adopts a different structure, corresponding to a single unknot threading both crossing changes.

## The jet bundle structure

The generator volumes form a section of a jet bundle over the nuclear configuration space. The base is the space of nucleon-type assignments.

## Generator volume profile

The Markov-traced volume at generator $\sigma_i$ is $\hat{V}_i = z \cdot a_i + b_i$. For a word in ordered form the canonical trace is the product $\prod_i \hat{V}_i$.

## The volume of the ideal

The Gröbner--Shirshov ideal absorbs the difference between the unreduced weight and the reduced weight. The total ideal volume measures the portion of the naive crossing count absorbed by double-crossing resolutions.

## Connection to the Reeb decomposition

The color degree at each generator corresponds to the vertical degree of the Reeb flow. The jet expansion provides the Taylor series of the transfer matrix product along the Reeb flow direction.
