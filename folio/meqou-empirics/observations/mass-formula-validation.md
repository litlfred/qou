The atomic mass formula recombines CODATA \cite{codata2022} nucleon masses and AME2020 \cite{ame2020} binding energies tautologically.

**The ruler: $m_e$ as external scaling parameter**

Converting dimensionless mass ratios into physical units requires one external input: $m_e \approx 0.511$ MeV. This fixes the absolute energy scale.

The hadronic scale is $E_0 = m_e/(q_0(q_0 - 1)) \approx 4.186$ MeV. The neutron $Q$-value is $\mathfrak{Q}_\beta = |\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \times E_0 \approx 0.4447$ MeV, the convention-D Markov trace of the neutron–proton difference; it falls $43\%$ short of the measured $0.7823$ MeV, and the gap is open.

**Genuine predictions of the aether deformation parameter $q$**

The derivation chain yields:

- **Mass ratios**: $m_\mu/m_e = 206.768$, :refterm[selected]{#meqou-annexes:estimate-status-selected}, by the choice in the [lepton relation](#def:muon-lepton-relation).
- **$Q$-values**: mass differences predicting higher-order spectral components.
- **Half-life ratios**: $\log_q(ft)$ values.

**Mass predictions**:

See [Table 1](#tbl:mass-formula-validation-table1-data).

Mean $|\Delta/M| = 0.010\%$ across 15 isotopes.

**Operator dressing**:

See [Table 2](#tbl:mass-formula-validation-table2-data).

**$Q$-values**:

See [Table 3](#tbl:mass-formula-validation-table3-data).

**Genuine predictions summary**:

See [Table 4](#tbl:mass-formula-validation-table4-data).

MAE is $4.4\%$ across all benchmarks.

**What $\Delta/M$ measures, and what it does not**

A mass residual $\Delta$ is often quoted against the **atomic mass**, which is not a quantity
this framework predicts: absolute mass is $m_e$ times a dimensionless ratio,
and $m_e$ fixes the MeV scale by fiat as $\mathrm{Cal}_e$, so a MeV figure carries no
content beyond the ratio. Normalising a residual by it therefore divides a
binding-scale error by a nucleon-scale mass, and the ratio is small for that
reason rather than because the prediction is close.

Against the **binding energy** $B$, the extensive quantity the framework
does predict, the residuals read:

| Atom | $\Delta$ (MeV) | $\Delta/M$ | $B_{\mathrm{AME}}$ (MeV) | $|\Delta|/B$ |
|:-----|---------------:|-----------:|-------------------------:|-------------:|
| ${}^4$He | $+0.079$ | $0.002\%$ | $28.296$ | $0.28\%$ |
| ${}^6$Li | $+2.191$ | $0.039\%$ | $31.995$ | $6.85\%$ |
| ${}^7$Li | $+1.740$ | $0.027\%$ | $39.245$ | $4.43\%$ |
| ${}^9$Be | $+1.234$ | $0.015\%$ | $58.165$ | $2.12\%$ |
| ${}^{10}$B | $+0.648$ | $0.007\%$ | $64.751$ | $1.00\%$ |
| ${}^{12}$C | $+0.618$ | $0.006\%$ | $92.162$ | $0.67\%$ |

So ${}^6$Li, at $|\Delta/M| = 0.039\%$, is $6.85\%$ of the binding it is
meant to reproduce; the two normalisations differ by a factor of $176$. A small
$|\Delta/M|$ is a statement about the choice of denominator at least as much
as about the accuracy of the formula.

${}^1$H is not an accuracy result at all. Hydrogen is a free
nucleon: it has no binding energy, and Table 1 classifies it as such. Its
agreement to $10^{-6}\%$ is the $m_e$ scale returning the value that was put
in.

**Q-value table**

See [Table 6](#tbl:mass-formula-validation-table6-data).

**Hecke-engine certificate validation**

Exact Gröbner--Shirshov certificates are computed for 47 isotopes. Each certificate contains $\mathrm{net}(q_0)$ and $\mathrm{tr\_alt}(q_0)$ of the projected normal form. The fields encode combinatorial crossing structure, not direct mass.

**Certificate fields and the $6 \times 6$ transfer matrix**

The Pauli factor is not a certificate field. It is the ratio $\chi_{(1^A)}/\chi_{(A)}$ of the two one-dimensional characters, which factor over the crossings of the nucleus element, so $F_\mathrm{Pauli} = (-1)^{\binom{A}{2}} q^{2(\binom{N}{2} - \binom{Z}{2})}$ without any normal form. The $6 \times 6$ transfer matrix of $H_3(q)$ carries all three irreps; only the standard block $\chi_{(2,1)}$ needs more than the per-crossing eigenvalues.

**Nucleon NF structure and binding receptivity**

Negative coefficients indicate a deficit.

**Proton**:

See [Table 7](#tbl:mass-formula-validation-table7-data).

**Neutron**:

See [Table 8](#tbl:mass-formula-validation-table8-data).

Both nucleons demand identity and trefoil content. The neutron demands Hopf link content.

**The open problem: $B/A$ from $q$**

Deriving $B/A$ directly from the certificate polynomial $P(q_0)$ remains open. Current approaches include evaluating the nuclear Skein volume integral, spectral decomposition, identifying a binding operator from normal form receptivity, and exploring certificate polynomial roots.

**Isotope coverage**

See [Table 9](#tbl:mass-formula-validation-table9-data).

The Hecke engine scales as $O(A^2)$. Cobalt ($A = 60$) marks the current boundary.

**A global mass-table comparison below $1.50\;\mathrm{MeV}$ (comparison only, not derived)**

A comparison probe applies a Strutinsky renormalization to the collective rotational--vibrational zero-point energy across the full $2{,}542$-nuclide AME2020 mass table. It is not derived from QOU: its shell table uses a Strutinsky smoothing of order $4$ and width $\tfrac65\hbar\omega_0$, which QOU does not derive, so no derivation may cite it. It is also not zero fit: its zero-point baseline is a mean over nuclei with $A$ from $50$ to $270$, which overlaps the $A \ge 50$ nuclei it is scored on. With those inputs the one-dimensional renormalized variant reaches $1.4782\;\mathrm{MeV}$ global RMS ($8.81\;\mathrm{ppm}$ atomic-mass residual), and the two-dimensional variant reaches $1.4746\;\mathrm{MeV}$ global RMS ($0.0972\%$ median binding error, $8.47\;\mathrm{ppm}$ atomic-mass residual) while preserving bit-exact $0.0\;\mathrm{MeV}$ strong-force mirror symmetry. The remaining actinide band ($A = 201\text{--}270$) retains a $1.87\text{--}1.96\;\mathrm{MeV}$ residual and stays explicitly open.
