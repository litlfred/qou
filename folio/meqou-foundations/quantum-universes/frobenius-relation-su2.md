The [Frobenius relation](#prop:frobenius-relation) is checked here for functions on a group, with $A = \mathcal{O}(\mathrm{SU}(2))$ as the guiding case. For a finite group the pairing is perfect and the check is exact; for $\mathrm{SU}(2)$ the dual comultiplication takes values in distributions, and the same formulas hold for them.

**Setup.** $A$ carries pointwise multiplication $\mu(f \otimes g) = f \cdot g$. The comultiplication $\Delta_\mu$ dual to $\mu$ under the Haar [Frobenius pairing](#def:frobenius-pairing) $\int f g = \int_{\mathrm{SU}(2)} f g$ is the *diagonal* comultiplication, characterised by

$$
\int_{\mathrm{SU}(2)^2} \Delta_\mu(f)(x, y)\, g(x)\, h(y) \;=\; \int_{\mathrm{SU}(2)} f\, g\, h .
$$

Equivalently $\Delta_\mu(f)(x, y) = f(x)\,\delta_{x = y}$, where $\delta_{x = y}$ is the unit mass on the diagonal for the normalised integral (on a finite group, $|G|$ when $x = y$ and $0$ otherwise): it is supported on the diagonal — a distribution for the continuous group, a genuine element of $A \otimes A$ for any finite group. Note that $\Delta_\mu$ is **not** the Hopf group-comultiplication $f \mapsto f(xy)$; that map is a bialgebra structure, not the Frobenius comultiplication dual to $\mu$.

**Concrete verification.** Evaluate both sides of $(\mu \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \Delta_\mu) = \Delta_\mu \circ \mu$ on $f, h \in A$.

- **Left side.** $(\mathrm{id} \otimes \Delta_\mu)(f \otimes h)(x, y, z) = f(x)\, h(y)\, \delta_{y = z}$. Applying $\mu \otimes \mathrm{id}$ multiplies the first two tensor factors ($x = y$), giving $(f \cdot h)(x)\, \delta_{x = z}$.
- **Right side.** $\Delta_\mu(\mu(f \otimes h))(x, z) = \Delta_\mu(f \cdot h)(x, z) = (f \cdot h)(x)\, \delta_{x = z}$.

Both sides equal $(f \cdot h)(x)\, \delta_{x = z}$, so the Frobenius relation holds.

**Interpretation.** The diagonal comultiplication records a function together with the constraint that its two output copies coincide. Multiplying two functions and then duplicating along the diagonal gives the same diagonal-supported element as duplicating one factor first and then multiplying. This is the compatibility of $\mu$ with the pairing-dual $\Delta_\mu$ that makes $A$ a Frobenius algebra, with $\Delta_\mu$ valued in distributions when the group is infinite.
