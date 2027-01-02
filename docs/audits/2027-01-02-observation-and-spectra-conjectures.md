# Observation and spectra conjectures: what was settled (2027-01-02)

Owner card tap 2027-01-02 09:58:00Z (decision `cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy`), option "Yes, all nine pages".

| Block | Outcome | Lean |
|---|---|---|
| `thm:lamb-real-state-cut` | New. The real-state cut equals the published cut. The Dirac traces are exact computer algebra, outside Lean. | `LambRealStateCut.realStateCut_eq_litCut` |
| `conj:lamb-self-energy-real-state` | Stays a conjecture: only the physical premises. | class `RealStateCutIdentity` |
| `prop:hbar-slope-limit` | New. The limit law holds; the exact law fails at the figure-eight values 1, 5, 13. | `HbarSlope.hbar_slope_statement` |
| `conj:hbar-derivative-reading` | Stays a conjecture: only the reading as the mass relation. | class `HbarDerivativeCarrier` |
| `thm:q-plancherel-asymptotic-skeleton` | Was a conjecture. Limit shape for `q ≠ 1`; `q = 1` is cited. | `QPlancherelProcess.limit_shape` |
| `prop:seifert-gram-jacobian` | Was a conjecture. Two pairings of rank 8, and `q^8` is forced. | `SeifertGramRatio.seifert_gram_jacobian` |
| `prop:neutron-normal-form-support` | New. The case without protons, for every number of neutrons. | `NeutronSupport.neutron_normal_form_support` |
| `conj:optimal-normal-form-valley-coefficients` | Stays a conjecture with protons. | `NormalFormConjectures.NucleusPrefixClosedSupport` |
| `def:gibbs-vertex-state`, `def:weak-amplitude-weight-trace` | Were conjectures. They are choices of the model. | unchanged |
| `rem:lamb-higher-order-terms` | Was a conjecture. Published coefficients, cited. | unchanged |
| `rem:bohr-radius-categorical` | Was a conjecture. The balance is `cor:bohr-model-physical-scale`. | none |

No value on the accuracy page changes. The count of choices rises from 50 to 51: reading the weak amplitude as the weight trace is a choice beside the energy scale of the split, so the three neutron rows now name both (`WTRACE` in `scripts/selected_choices.py`, owner rule 2027-01-01 19:56Z). `h_lamb_all_orders` stays Conditional, now on `conj:lamb-self-energy-real-state` alone.

## Literature

- Lamb: Eides, Grotch and Shelyuto (2001) for the published electron factor.
- Slope: Kashaev (1997).
- q-Plancherel: Féray and Méliot (2012) for the law of large numbers of each row and the Gaussian fluctuations; Vershik–Kerov and Logan–Shepp for `q = 1`.
- Seifert: the Alexander polynomial from a Seifert matrix is classical.
- Neutron normal form: no published statement was found.

## Left open

- `conj:three-phase-balmer-cutoff` and `conj:substrate-parameter-locality` are physical hypotheses.
- `conj:borel-zagier-qou-volumes` and `conj:single-volume-irrationality` are open problems.

The former texts are in the Recycle Bin, `fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/`.
