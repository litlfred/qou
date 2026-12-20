Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with a finite basis $\{b_i\}$ of an algebra of endomorphisms of $A$ (for example the standard basis of a Hecke algebra $H_n(q)$) such that every structure constant $b_i b_j = \sum_k c_{ij}^k b_k$ and every trace $\mathrm{tr}(b_i)$ is a Laurent polynomial, or a quotient of Laurent polynomials, in $q$ with positive leading coefficient. For $\Phi = \sum_i x_i b_i$ with every nonzero $x_i$ of the same kind, the :defterm[dequantised action]{#dequantised-action} of $\Phi$ is

$$
  \mathfrak{S}^{\mathrm{trop}}(\Phi) = \deg_q \mathfrak{S}(\Phi) = \deg_q \mathrm{tr}(\Phi),
$$

the $q$-degree of the [categorical action](#def:categorical-action), where the degree of a quotient is the degree of the numerator minus that of the denominator.

By [the max-plus lemma](#lem:degree-max-plus-homomorphism), expanding $\mathrm{tr}(\Phi)$ through the structure constants writes it as a sum over closed paths in the basis, and its degree is the largest degree of a path: products of structure constants add degrees, and sums take the maximum. Changing the base of the enrichment along $\deg_q$ therefore turns composition into max-plus matrix multiplication, which optimises over the intermediate basis element, and turns the categorical trace into the best closed path. Such categories, enriched in $(\mathbb{N}, \max, +)$ or with the order reversed in $([0, \infty], \geq, +)$, are Lawvere's generalised metric spaces \cite{lawvere1973}; taking the degree of a sum is Viro's dequantisation \cite{viro2001}. Baez and Fong's black-boxing of circuits, in which the principle of minimum power becomes composition, is an instance of the same move \cite{baez-fong2018}.

The positivity of leading coefficients is what makes the degree respect sums. Without it, top terms can cancel and the degree of a sum can fall below every summand.
