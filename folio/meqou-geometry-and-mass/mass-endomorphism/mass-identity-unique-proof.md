The mass

$$
  \mathfrak{m}(\varrho)
  \;=\;
  \textstyle\int_A \circ\, \bigl( (\int_A \otimes \mathrm{id}) \circ \Delta \bigr) \circ \varrho
$$

uses the Frobenius form twice: once inside the integrand $\Psi = (\int_A \otimes \mathrm{id}) \circ \Delta$, and once in the outer evaluation. The point is that the inner use is insensitive to rescaling, because the comultiplication rescales the opposite way, so only the outer evaluation sees $c$.

Replace $\int_A$ by $c\int_A$ with $c \in R$ a unit. The comultiplication induced by a Frobenius form is $\Delta(x) = \sum_i x e_i \otimes e^i$, where $\{e_i\}$ is a basis and $\{e^i\}$ the dual basis for the pairing $\langle x, y\rangle = \int_A xy$. Scaling the pairing by $c$ scales the dual basis by $c^{-1}$, so the new comultiplication is $c^{-1}\Delta$. In the integrand the two factors cancel: $(c\int_A \otimes \mathrm{id}) \circ c^{-1}\Delta = \Psi$. The cycle $\varrho$ is fixed by hypothesis, so $\Psi \circ \varrho$ is unchanged, and the outer evaluation multiplies the result by $c$. Hence $\mathfrak{m}_{(1)}(\varrho) = c \cdot \mathfrak{m}_{(2)}(\varrho)$ as an identity in $R$. (If $\Delta$ were held fixed instead of being induced by the form, $\Psi$ would scale by $c$ and the mass by $c^2$; the statement uses the induced comultiplication.)

By the [uniqueness of the Frobenius pairing](#meqou-foundations:prop:frobenius-pairing-unique), any two Frobenius forms on $A$ differ by such a unit $c$, and the comultiplication is determined by the form. So once the normalisation of $\int_A$ is fixed, every input of the formula is fixed and $\mathfrak{m}$ is unique. Finally, the absolute value enters only after a ring homomorphism $\varphi$ evaluates the mass for comparison with measurement; there $|\cdot|$ is multiplicative, and applying it to $\varphi(\mathfrak{m}_{(1)}) = \varphi(c)\,\varphi(\mathfrak{m}_{(2)})$ gives the stated scaling law. $\square$
