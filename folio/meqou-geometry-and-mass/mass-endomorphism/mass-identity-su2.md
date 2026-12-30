One computes the [mass](#def:mass-identity) of a function on $G = \mathrm{SU}(2)$, at the base of the [brane tower for SU(2)](#meqou-foundations:ex:recursive-brane-tower-su2).

**Setup.** Let $A = \mathcal{O}(\mathrm{SU}(2))$ with the functional $\int_A f = \int_{\mathrm{SU}(2)} f\, d\mu$, where $\mu$ is the normalised Haar measure, and with the comultiplication $\Delta(f)(x, y) = f(xy)$. After the fibre functor, a cycle $\varrho \colon \emptystrand \to A$ is a function on the group. In $\mathrm{Rep}(\mathrm{SU}(2))$ with the conjugation action it is a class function, which covers the characters below. The computation holds for every function.

**The mass integrand.** The endomorphism $\Psi = (\int_A \otimes \mathrm{id}) \circ \Delta$ averages over left translations. By invariance of the Haar measure,
$$
  \Psi(\varrho)(y) = \int_{\mathrm{SU}(2)} \varrho(xy)\, d\mu(x) = \int_{\mathrm{SU}(2)} \varrho\, d\mu,
$$
so $\Psi(\varrho)$ is the constant function whose value is the mean of $\varrho$.

**The mass.** Applying $\int_A$ once more changes nothing, because $\mu$ has total mass $1$:
$$
  \mathfrak{m}(\varrho) = \textstyle\int_A \circ\, \Psi \circ \varrho = \displaystyle\int_{\mathrm{SU}(2)} \varrho\, d\mu .
$$
The mass of a function is its average over the group.

**Characters.** For the character $\chi_j$ of the spin-$j$ representation, the average is the dimension of the space of invariant vectors of $V_j$:
$$
  \mathfrak{m}(\chi_j) = \int_{\mathrm{SU}(2)} \chi_j\, d\mu = \delta_{j, 0} .
$$
The trivial representation has mass $1$, and every other irreducible representation, the fundamental one included, has mass $0$. The mass is linear, so the mass of the character of any continuous finite-dimensional representation $V$ is the multiplicity of the trivial representation in $V$. For example $V_{1/2} \otimes V_{1/2} \cong V_0 \oplus V_1$ gives $\mathfrak{m}(\chi_{1/2}^2) = 1$. More generally $\mathfrak{m}(\chi_j \chi_k) = \delta_{j,k}$.
