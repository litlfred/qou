**Proof.** The proposition is a dictionary: it assigns each generation an odd
label $n$ and each meson the sum of its two quarks' labels. What has to be
checked is that the labels are well defined, that the meson column is the
stated sums, and that the meson word has the stated Hecke data. The physical
identification of the rows (electron, muon, tau; pion, kaon, $\phi$) is part
of the dictionary and is not derived.

*Lepton labels.* The electron word $\sigma_0\sigma_1\sigma_0 \in B_3$ has three
letters, so its label is $3$. For the muon and tau no three-strand word is
given, and the labels are read in the two-strand tower, where the closure of
$\sigma_1^{2k+1}$ is the torus knot $T(2, 2k+1)$ with $2k+1$ crossings; $k = 2, 3$
give $5$ and $7$. The labels therefore run $3, 5, 7$ in steps of $2$, and they
are the same whichever reading is used for the electron, because the trefoil
$T(2,3)$ also has three crossings.

*Quark and meson labels.* A quark carries the label of its lepton partner:
$3$ for $u, d$ and $5$ for $s$. These are generation labels, not crossings of
the quark strand, which carries one letter. A meson $q_1\bar q_2$ gets
$n_1 + n_2$: $\pi = \bar u d$ gives $6$, $K = \bar u s$ gives $8$, and
$\phi = s\bar s$ gives $10$. Because both indices advance by $2$, the meson
column is aligned with the rows while mixing generations: only the first row
is a same-generation pair, $K$ mixes the first two, and $\phi$ is a
second-generation pair in the third row, as the statement says.

*Meson word.* The meson's binding is the Hopf class $\sigma_0^{\pm 2} \in B_2$.
In $H_2(q)$ the Hecke relation $\sigma_0^2 = h\sigma_0 + \mathbf 1$, with
$h = q - q^{-1}$, gives $\sigma_0^{-1} = \sigma_0 - h$ and so
$\sigma_0^{-2} = \sigma_0^2 - 2h\sigma_0 + h^2 = (1 + h^2)\mathbf 1 - h\sigma_0$.
On the symmetric block $(2)$, $\sigma_0$ acts by $q$, and on $(1,1)$ by
$-q^{-1}$, so $\sigma_0^{\pm 2}$ acts by $q^{\pm 2}$ and $q^{\mp 2}$. The closure
of $\sigma_0^{\pm 2}$ is the Hopf link, whose complement is not hyperbolic, so
the volume normalisation assigns the meson no mass, and the pion mass is
the calibration CAL-3. $\square$
