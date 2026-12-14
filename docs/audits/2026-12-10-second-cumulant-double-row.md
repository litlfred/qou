# Second cumulant of a Sklyanin double-row transfer matrix: no probe, targets checked (2026-12-10)

Owner request 2026-12-10: *"Check the Second Cumulant ($\mathcal{D}_\nabla^2$ / Double-Row Sklyanin $(\ln q_0)^2$): Run the explicit $O((\ln q_0)^2)$ coefficient check from $t_{\mathrm{ann}}(1 + \varepsilon)$ / $(t_P \mathcal{D}_\nabla)^2$ to see if the forward+backward Reeb reflection closes the $n$–$p$ split ($1.5 \to 2.73$) or `a_kin` ($8.025 \to 11.673$)."*
Owner card answers 2026-12-10: *"Drop this framing (Recommended)"* (record the finding in an audit doc, no probe) and *"Yes, mark resolved (Recommended)"* (the `a_kin` discrepancy in bean `qou-8d6i` is a radius convention).

Scope: the targets and the mapping were checked against the corpus first, before any preregistration (production-vs-exploratory discipline). The check stopped there. Nothing was preregistered, computed as a witness or wired. No paper block changes. CODATA values are comparison targets only.

## Literature

* Sklyanin, *Boundary conditions for integrable quantum systems*, J. Phys. A 21 (1988) 2375: the double-row transfer matrix $t(z) = \mathrm{tr}_a\, K_+(z) T_a(z) K_-(z) \hat T_a(z)$, built from solutions $K_\pm$ of the reflection equation. Its first log-derivative at the regular point gives the open XXZ Hamiltonian with boundary terms.
* de Vega and González-Ruiz, J. Phys. A 26 (1993) L519 and 27 (1994) 6129: the general diagonal and non-diagonal $K$-matrices for the six-vertex $R$-matrix. They come in continuous families, with free boundary parameters.
* Frenkel and Hernandez, *Baxter's relations and spectra of quantum integrable models*, Duke Math. J. 164 (2015): TQ relations for $U_q(\widehat{\mathfrak g})$ transfer matrices.
* What is known about the second log-derivative: $\partial_z^2 \log t(z)$ at the regular point gives the next conserved charge of the open chain. It is a derivative in the spectral parameter $z$. It is not an expansion in $\ln q$.

## Findings

**1. The 3/2 (n–p).** The scored n–p cell (`computations/derived_masses.py`, `q_beta_scored_mev` with the covariant K2 unit `computations/qbeta/qbeta_e0.py`, `covariant_np_unit`; owner rulings 2026-12-07) expands in $u = \ln q$ as

$$\frac{m_n - m_p}{m_e} = 2 + 4u + 7u^2 + \tfrac{20}{3}u^3 + O(u^4) = 2q^2\bigl(1 + \tfrac32 u^2 + O(u^3)\bigr).$$

So the "3/2" is the $u^2$ coefficient once the handedness factor $q^2$ (handedness $+2$, `2026-12-07-np-count-four.md`) is taken out. No corpus file states this number. It was derived here with sympy as a step-0 check, not as a witness. At the proton $q_0$ the cell is $1.276089$ MeV ($-1.33\%$).

**2. The ≈2.73 is a back-solve from CODATA.** It appears nowhere in the corpus. It is the $u^2$ coefficient that would make the cell hit CODATA $m_n - m_p = 1.293332510$ MeV. So it is a target, never an input. Its value depends on the cut-off:

| reading | needed $u^2$ coefficient (in $2q^2(1 + c\,u^2 + \dots)$) |
|---|---|
| exact higher orders of the cell kept | 2.758 |
| pure truncation $2q^2(1 + c\,u^2)$ | 2.493 |
| $3/2$ plus the remainder in shunt units, $(F_2 - 1)/m^2 = 1.24$ (`computations/probes/np_shunt/result.json`) | ≈ 2.74 |

The remainder of K2 is open in `2026-12-07-np-count-four.md` (tower series, the nucleon's classical 3, the electromagnetic part). This audit adds no candidate for it.

**3. The `a_kin` discrepancy is a radius convention.** Both numbers are corpus values of the same thing, the Fermi-gas coefficient $a_{\mathrm{kin}} = \varepsilon_F/3$, $\varepsilon_F = (9\pi/8)^{2/3}(\hbar c)^2/(2 m_N r_0^2)$ (`computations/pauli_ladder_conditional.py`):

* $11.6732$ MeV at $r_0 = r_0^{\mathrm{FCC}} = (3/(4\pi\sqrt2))^{1/3}\,\tfrac32\,\bar\lambda_\pi$ (owner tap 2026-12-04, `computations/pauli-ladder-conditional.witness.json`);
* $8.0224$ MeV at $r_0 = \bar\lambda_\pi$ (the K2 sphere, bean `qou-10v9`; the PR 11877 text says 8.025).

Since $a_{\mathrm{kin}} \propto r_0^{-2}$, their ratio is exactly

$$\frac{a_{\mathrm{kin}}(r_0^{\mathrm{FCC}})}{a_{\mathrm{kin}}(\bar\lambda_\pi)} = \Bigl(\frac{\bar\lambda_\pi}{r_0^{\mathrm{FCC}}}\Bigr)^2 = \Bigl(\frac{32\sqrt2\,\pi}{81}\Bigr)^{2/3} = 1.45508.$$

That is $11.6732/1.45508 = 8.0224$ MeV. The factor does not depend on $q$ and has no $(\ln q_0)^2$ part. A $(\ln q_0)^2$ term would need a coefficient of about 41.8 ($\ln^2 q_0 = 0.010887$) to cover a 45 % gap. The discrepancy is a choice of radius, not a missing term.

**4. The mapping does not exist in the corpus.**

* The corpus has no transfer matrix $t(z)$ with a spectral parameter, no $t_{\mathrm{ann}}$ or $t_P$, and no definition of the form $\tau_{\mathrm{shift}}^{-1} t_{\mathrm{ann}}(1+\varepsilon) = 1 + \varepsilon\,\mathcal{D}_\nabla$. The corpus *transfer matrix* (`def:transfer-matrix-operator`) is a $2\times2$ crossing matrix in $q$.
* $\mathcal{D}_\nabla$ enters the corpus through the categorical Lagrangian $\tau(\mathcal{D}_\nabla^2)$, not as a log-derivative of a transfer matrix. So "$(t_P\mathcal{D}_\nabla)^2$" and "the second cumulant of $t_{\mathrm{ann}}$" are not shown to be the same object.
* Nothing fixes how $z$ is tied to $q$ ($z = q^{?}$). A $z$-derivative at $z = 1$ gives a $(\ln q_0)^2$ coefficient only after that choice. Choosing it to hit a target would be fitting.

**5. The K-matrix is not fixed either.** `2026-12-03-typeb-boundary-pair-kernel.md` (and the earlier `computations/probes/bridge_b/h5_result.md`, `h6_result.md`) found the following for the Jimbo $\check R$. The constant reflection equation has the solutions $k$ scalar or $k = [[Q - Q^{-1}, b],[b^{-1}, 0]]$, and $Q$ is a free continuous parameter. A diagonal non-scalar $k$, including the pivotal $\mathrm{diag}(q, q^{-1})$, is not a solution. No corpus candidate fixes $Q$. The spectral-parameter families in the literature (de Vega–González-Ruiz) also carry free boundary parameters. So a double-row probe has no $K_\pm$ fixed by the construction, and picking one would be fitting.

## Outcome

* The n–p framing "$3/2 \to 2.73$" is dropped (owner card). The $3/2$ is a derived property of the scored cell. The $2.73$ is a target back-solved from CODATA, and its value depends on the cut-off.
* The `a_kin` "8.025 vs 11.673" is resolved as the $\bar\lambda_\pi$ vs $r_0^{\mathrm{FCC}}$ radius convention, with exact factor $(32\sqrt2\pi/81)^{2/3}$. It is recorded in bean `qou-8d6i`.
* A double-row probe stays undefined until the corpus has a $t(z)$, a construction that fixes $K_\pm$, and a $z \leftrightarrow q$ link. This is a negative recorded here, per the owner's rule that negatives go to audit documents and not the paper.
