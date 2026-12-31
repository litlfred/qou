**Recomputed low-isotope mass table**

Following the $q$-Hecke character closure ([Partition-sum form of $\mathrm{tr}_M$](#meqou-geometry-and-mass:prop:q-hecke-seminormal-character-closure)) and the $\rho_K$ refinement, three independent production paths to the Markov trace $\mathrm{tr}_M(\mathcal{B}_K)$ at $q = q_0$ agree to the 60-digit serialization floor (relative residual $\lesssim 10^{-49}$) across the proton, neutron, deuteron, tritium, and ${}^{3}\mathrm{He}$. Both tabulated paths evaluate $z = q^3/(q^2+1)$ on the Borromean word at the proton-anchored $q_0$, certifying the character closure directly.

**Cross-check**

See [Table 1](#tbl:recomputed-low-isotope-mass-table-table1-data).

**Direct binding formulation**

The atomic-mass formula is:

$$
  \mathfrak{m}(K) = (Z m_p + N m_n) + \mathrm{Binding}(K), \qquad
  \mathrm{Binding}(K) = m_e \sum_{\lambda \vdash 3A} y_\lambda(q) \chi^\lambda(\mathcal{B}_K) \Delta_\lambda(K).
$$

This direct form is equivalent to the factorisation $\mathfrak{m}(K) = \rho_K m_e |\mathrm{tr}_M(K)|$, where $\rho_K = \rho_K^{\mathrm{LO}} + (\Sigma_\lambda y_\lambda \chi^\lambda \Delta_\lambda)/|\mathrm{tr}_M|$. In the factorisation, the leading-order term $\rho_K^{\mathrm{LO}} = (Z m_p + N m_n)/(m_e |\mathrm{tr}_M|)$ forces the $|\mathrm{tr}_M|$ factor to cancel identically against the outer multiplier, recovering the constituent mass $Z m_p + N m_n$. While $\rho_K$ packages constituent and binding masses into a single symbol, the sole physical content resides in the $\Delta_\lambda$ correction. One therefore writes the constituent sum and binding terms side by side.

**Calibrated form**

One presents the calibrated form, where $\rho_K^{\mathrm{LO}}$ consumes CODATA \cite{codata2022} $m_p$ and $m_n$ directly as separate upstream constituent inputs. Whereas $m_p/m_e$ pins $q_0$ ($\mathrm{Cal}_q$), injecting an independent empirical neutron mass $m_n$ violates the [three-calibration discipline](../../meqou-standard-model/mass-theory/three-calibration-inputs.md) by introducing an unpermitted fourth empirical input. The proton and neutron rows are tautological by construction.

See [Table 2](#tbl:recomputed-low-isotope-mass-table-table2-data).

† Proton and neutron predictions equal CODATA exactly because $m_p$ and $m_n$ are upstream inputs in this leading-order form. A $0.000\%$ relative error here represents a calibration tautology, not prediction quality.

**Full $\mathfrak{Q}_\beta$ prediction**

The framework predicts the $\beta$-decay $Q$-value using only the electron mass ($\mathrm{Cal}_e$) and the aether deformation parameter $q_0$ ($\mathrm{Cal}_q$) ([Symbolic $Q$-value of free neutron decay](../../meqou-standard-model/nuclear-interactions/neutron-qvalue-symbolic.md)). One injects no CODATA nucleon masses and does not use $\mathfrak{Q}_\beta$ as an input. Rather, $\mathfrak{Q}_\beta$ becomes an output.

Evaluating the neutron–proton difference $\Delta$ of the full-twist nucleon words via the Markov trace at $z = q_0^3/(q_0^2+1)$, with the order-zero scale $E_0 = m_e/(q_0(q_0-1))$, gives:

$$
\boxed{
\mathfrak{Q}_\beta^{\Delta} =
\bigl|\mathrm{tr}_M(\Delta)\bigr|\,E_0
\approx 0.9294 \text{ MeV}
}
$$

This yields a $+18.80\%$ residual ($+147.1$ keV) against the CODATA value of $0.7823$ MeV. No correction factor is applied, so the residual is reported directly. With the tower-summed $E_0$ the value is $0.9386$ MeV ($+19.98\%$). The scored $\mathfrak{Q}_\beta$ applies the $T^3$ weight split of the $z = q_0^3/(q_0^2+1)$ trace to the $\gamma\gamma$ base $V^3 = (\sigma_0\sigma_1^{-1})^3$, giving $\mathfrak{Q}_\beta \approx 0.3254$ MeV ($-58.40\%$) ([Symbolic $Q$-value of free neutron decay](../../meqou-standard-model/nuclear-interactions/neutron-qvalue-symbolic.md)); the $\Delta$ trace above is retained as an unscored comparison.

Each nucleon is the fifteen-crossing word of [the counit closed form](#meqou-standard-model:prop:qbeta-counit-closed-form): the Borromean core $(\sigma_0(\sigma_1 - h))^3$, the three typed quark-pair crossings, and the full twist $(\sigma_0\sigma_1)^3$, a wrap of all three strand pairs. The Markov trace of their difference is $\mathrm{tr}_M(\Delta) = \tfrac{h}{4}\bigl(2h^4 + h^2 - 2 + (h^5 - 5h^3 - 10h)z - (h^6 + 9h^4 + 14h^2 + 2)z^2\bigr)$ with $h = q_0 - q_0^{-1}$, multiplied by $E_0 = m_e/(q_0(q_0-1))$. All six normal-form coordinates of $\Delta$ contribute, the $e^-$ coordinate included.

See [Table 3](#tbl:recomputed-low-isotope-mass-table-table3-data).

**Channel decomposition**

The trace of $\Delta$ is a class function, so it splits over characters rather than over basis words: $\mathrm{tr}_M(\Delta) = y_{(3)}\chi_{(3)}(\Delta) + y_{(2,1)}\chi_{(2,1)}(\Delta)$, since $y_{(1,1,1)} = 0$. Both remaining characters are non-zero: $\chi_{(3)}(\Delta) = -q^3(q^2-1)(q^2+1)^2/4$ is the augmentation value of [the counit closed form](#meqou-standard-model:prop:qbeta-counit-closed-form), and $\chi_{(2,1)}(\Delta) = (q^2-1)(q^{12} - 2q^{10} + 2q^8 - 3q^6 + 2q^4 - 2q^2 + 1)/(2q^7)$. The symmetric channel carries ${{ qou.computations.low-isotope-np-channel-table.data.partition_rows.0.y_chi_times_E0_MeV | precision: 4 }}$ MeV and the mixed channel ${{ qou.computations.low-isotope-np-channel-table.data.partition_rows.1.y_chi_times_E0_MeV | precision: 3 }}$ MeV. For the single-wrap words, by contrast, $\chi_{(2,1)}$ of the difference vanishes ([the neutron–proton difference in characters](#meqou-standard-model:prop:deuteron-binding-dressing-proton-net)); that vanishing does not carry over to the fifteen-crossing words.

**Structural notes**

**The $\Delta$ column is the prediction target.** The mass differences ($+2.225$ MeV, $+8.482$ MeV, $+7.718$ MeV) represent the actual nuclear binding energies for the [deuteron](https://en.wikipedia.org/wiki/Deuterium), [tritium](https://en.wikipedia.org/wiki/Tritium), and [${}^{3}$He](https://en.wikipedia.org/wiki/Helium-3). Predicting these directly from the categorical structure, rather than adopting CODATA values, remains the primary objective.

**Performance summary**

See [Table 4](#tbl:recomputed-low-isotope-mass-table-table4-data).

**Pole order of the proton and the deuteron**

$$
  \mathrm{ord}^{\mathrm{pole}}_{u=0}\bigl(\mathrm{tr}_M(\mathcal{B}_p)\bigr) = 18,
  \qquad
  \mathrm{ord}^{\mathrm{pole}}_{u=0}\bigl(\mathrm{tr}_M(\beta_D)\bigr) = 46 = 12 + 20 + 14 .
$$

The proton trace is $q^{-9}$ times a quotient of polynomials with non-zero constant terms, which gives $18$ in $u$, where $q = u^2$. For two or more nucleons the trace is a product over nucleons and bonds, so the pole order is additive: $12Z + 20N + 14$ for $Z, N \ge 1$ ([per-nucleon additivity of the pole order](#meqou-standard-model:prop:per-nucleon-shift-additive-linearity)).

**Cross-references**

- [Atomic mass as Markov trace of the Gröbner–Shirshov normal form](../../meqou-standard-model/knots-particles-confinement/atomic-mass-gb-nf.md): The master mass formula $\mathfrak{m}(K) = \rho_K m_e |\mathrm{tr}_M|$.
- [Partition-sum form of $\mathrm{tr}_M$](../../meqou-geometry-and-mass/mass-endomorphism/q-hecke-seminormal-character-closure.md): Partition-sum and canonical-reducer agreement.
- [Hecke branching trace decomposition](../../meqou-geometry-and-mass/mass-endomorphism/hecke-branching-trace-decomposition.md): Operator-valued Littlewood-Richardson block formula.
- [Per-nucleon additivity of the pole order of the atom trace](../../meqou-standard-model/mass-habiro-plancherel/per-nucleon-shift-additive-linearity.md): the pole order at $u = 0$ is $12Z + 20N + 14$.
