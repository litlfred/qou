Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} (with Haar-observable trace pairing on $A$ and rigid strand duals) equipped with a finite basis $\{b_i\}$ of an algebra of endomorphisms of $A$ (for example the standard basis of a Hecke algebra $H_n(q)$) such that every structure constant $b_i b_j = \sum_k c_{ij}^k b_k$ and every trace $\mathrm{tr}(b_i)$ is a Laurent polynomial, or a quotient of Laurent polynomials, in $q$. For $\Phi = \sum_i x_i b_i$ with coefficients $x_i$ of the same kind and $\mathrm{tr}(\Phi) \neq 0$, the :defterm[dequantised action]{#dequantised-action} of $\Phi$ is

$$
  \mathfrak{S}^{\mathrm{trop}}(\Phi) = \deg_q \mathfrak{S}(\Phi) = \deg_q \mathrm{tr}(\Phi),
$$

the $q$-degree of the [categorical action](#def:categorical-action), where the degree of a quotient is the degree of the numerator minus that of the denominator. In particular every braid word, with or without inverse letters, has a dequantised action as soon as its trace is not zero.

Call $\Phi$ *positive* if every structure constant, every $\mathrm{tr}(b_i)$ and every nonzero $x_i$ has positive leading coefficient. A positive braid word is positive in this sense; a word with inverse letters need not be. For positive $\Phi$ the degree of a sum is the maximum of the degrees and that of a product is their sum, so the dequantised action is the largest degree of a closed path in the basis ([max-plus reading](#rem:dequantised-action-max-plus)). For a word with inverse letters top terms can cancel, and the dequantised action is defined but is not a best path; [the photon vertex](#meqou-standard-model:thm:photon-vertex-least-action) is an example, with action $-2$.
