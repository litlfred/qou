The :refterm[proton]{#categorical-proton} definition establishes the $\mathcal{B}_3(\mathfrak{u},\mathfrak{u},\mathfrak{d})$ baryon. One derives its normal form, mass, :refterm[Coulomb charge]{#coulomb-charge}, and computational backing.

**Step 1: Borromean braid NF.**
The inverse relation $\sigma_1^{-1} = \sigma_1 - h_{\mathrm{A}} \mathbf{1}$ yields $\mathcal{B}_3 = (\sigma_0(\sigma_1 - h_{\mathrm{A}}))^3$. Expanding and reducing within $H_3(q)$ gives $\mathrm{net}(\mathcal{B}_3) = +1.0000$. The terms $L_\pm$ manifest the gluon field.

**Step 2: Typed crossings.**
Quark flavor rigidly specifies the crossing eigenvalue. The $\mathfrak{u}$-$\mathfrak{u}$ crossing preserves the eigenvalue $+q$. The $\mathfrak{d}$-type crossings impose a full $-h_{\mathrm{A}}$ shift. Mixed $\mathfrak{u}$-$\mathfrak{d}$ crossings incur a half-shift $-\tfrac{1}{2}h_{\mathrm{A}}$.

**Scope of the LP stability constraint.** Under the Markov-recursion evaluation $\mathrm{tr}_M(e^-) = h z^2 + z$ (rather than the retired ansatz $\mathrm{tr}_M(e^-) = z^3$), the bare nine-crossing element $\mathcal{B}_3 \times \Delta_3(\mathfrak{u}\mathfrak{u}\mathfrak{d})$ has $\mathrm{tr}_M = +0.544 > 0$, and every intermediate step of the typed build also maintains positive trace. Consequently, the bare nucleon already lies inside the Frobenius-positive feasible set without requiring a gluon $L_- = \sigma_1\sigma_0$ to repair a sign violation; whether the gluon stabilizer is forced by an independent variational constraint remains open.

What survives unchanged is the *scope* of the enumeration. The integer LP dual enumerates all feasible gluon combinations and selects the configuration minimizing $|\mathrm{tr}_M|$. That enumeration ranges over every non-trivial braid word inside the crossing cap, not over $L_\pm$ alone. The :refterm[electron]{#electron-knot} word $e^- = \sigma_0\sigma_1\sigma_0$ is inside the range and is admissible; it is not selected because it loses the minimisation, not because anything forbids it.

**Step 3: Proton NF.**
Applying typed crossings and gluon stabilisation yields $\mathrm{net}(\mathfrak{p}) = +1.0065$. The dominant term is $e^- \approx +1.022$. The Hopf gluon link actively redistributes normal-form weight from $\sigma_1$ into the $e^-$ channel.

**Mass.**
The proton mass derives from the muon-anchored Hecke energy of the Borromean braid:

$$
  \mathfrak{m}_{\mathfrak{p}} =
  2\,\bigl(\mathfrak{m}_\mu F_{\mathrm{Bor}} - 6\, m_e\bigr) +
  \text{Skein corrections},
  \qquad
  \mathfrak{m}_\mu = m_e\,\frac{\mathrm{Vol}(4_1)}{\hbar_q^2},
  \quad
  F_{\mathrm{Bor}} = \lvert\mathrm{tr}_M(\beta_{\mathrm{Bor}})\rvert\,\frac{[3]_q!}{q^3}.
$$

The hyperbolic-volume dependence enters through the muon anchor $\mathrm{Vol}(4_1)$, dressed by the dimensionless Borromean factor $F_{\mathrm{Bor}}$. The muon factor $m_e\,\mathrm{Vol}(4_1)/\hbar_q^2$ is the CAL-2 calibration relation, not a derived mass. Under the current lepton words (owner ruling 2026-11-28) the muon is the closure of $\sigma_0^4\sigma_1^{-1}$, the torus link $T(2,4)$, and $4_1$ is the neutral word; no result in this paper derives the relation.

The Skein corrections isolate the crossing asymmetry between the $\mathfrak{u}$ and $\mathfrak{d}$ components. The pair Skein formula dictates $\mathfrak{m}_{\mathfrak{p}} = \mathcal{S}_{\mathfrak{u}\mathfrak{u}}(q) + 2\mathcal{S}_{\mathfrak{u}\mathfrak{d}}(q)$.

**Gluon content and colour symmetry.** The Borromean braid $\mathcal{B}_3$ natively carries Hopf link content; this constitutes the intrinsic gluon field binding the components. The $S_3$ permutation symmetry of the color tubes guarantees the invariant structure across all color assignments.
