# Where does the electron mass come from? Literature, corpus map, probe (2026-12-04)

Preregistration: `docs/audits/2026-12-04-electron-mass-origin-preregistration.md`
(commits `19d47147e`, addendum `7fc1b842a`). Probe:
`computations/probes/electron_mass_origin_probe.py` (mpmath 60 dps; witness beside it).
All six predictions held. No content block, Lean file or scorecard row is changed.

## 1. How $m_e$ is actually measured (literature first)

Every determination reads the mass off a **response to a force**, as a ratio of frequencies.
Mass enters as an inertial coefficient, never as a direct observable.

| Route | Interaction | What it fixes |
|---|---|---|
| Penning trap, bound-electron g-factor in ¹²C⁵⁺ (Sturm et al., *Nature* 506, 467, 2014; Köhler et al. 2016) | Lorentz force ($\omega_c = qB/m$) and spin precession ($\omega_L$), with bound-state QED for $g$ | $A_r(e)$ to ~3×10⁻¹¹, as a ratio to the ion mass |
| Free-electron cyclotron frequency vs ¹²C⁶⁺ (Farnham et al. 1995) | Lorentz force | $A_r(e)$, older route |
| Rydberg constant from H/D spectroscopy | Coulomb binding, $R_\infty hc = \tfrac12 m_e c^2\alpha^2$ | $m_e$ in kg. CODATA *computes* $m_e = 2hR_\infty/(c\alpha^2)$, exact $h$ since 2019 |
| $h/m$ by atom interferometry (Cs, Rb recoil) | photon recoil | $\alpha$, through $h/m_{\mathrm{atom}}$ and $A_r(e)$ |
| Higgs Yukawa | $h\to e^+e^-$ | unseen: CMS 2022 $B<3.0\times10^{-4}$, $|\kappa_e|<240$ (SM $B\approx5\times10^{-9}$) |

So the user's reading is correct: the electron mass is never weighed. Its free fall has
not been measured either. It is the coefficient that turns a force into an acceleration.

## 2. Mass-generation ideas in the literature

| Idea | What it explains | What it leaves open |
|---|---|---|
| Higgs/Yukawa, $m_e = y_e v/\sqrt2$ | mass ∝ coupling, chiral symmetry breaking | $y_e \approx 2.94\times10^{-6}$ is a free input; untested for the electron (FCC-ee resonant run could reach $\kappa_e \lesssim 1.35$, arXiv:2604.24152) |
| QED self-energy (Weisskopf 1939), $\delta m = \tfrac{3\alpha}{2\pi}m\ln(\Lambda/m)$ | correction is ∝ $m$ (chiral protection) | a bare $m=0$ stays 0, so QED cannot *create* $m_e$ |
| Radiative masses (Weinberg 1972; Babu and others) | hierarchy as loop suppression | needs new particles; no accepted electron model |
| Koide (1983), $Q=2/3$ | one relation among three lepton masses (holds to ~1e-5) | no accepted dynamical origin; an absolute scale still needed |
| Zitterbewegung (Schrödinger 1930; Hestenes) | mass as the frequency $2mc^2/\hbar$ of Dirac trembling | an interpretation of $m$, not a source of it |
| Knot solitons (Faddeev–Niemi 1997); braided preons (Bilson-Thompson 2005; Chester–Arsiwalla–Kauffman 2025) | particles as topology | mass is put in by hand; no braid is the Higgs |

The prior art closest to QOU (braided fermions) does **not** derive mass either.

## 3. What the corpus says (six-path sweep)

- **Absolute $m_e$:** an input (CAL-1) everywhere, by design (`sm-params-lepton-masses`,
  `intro-sm-26-parameters`, `two-tier-scaling-pq`).
- **Electron energy unit:** `cal1_unique` forces the log chart $m_e\ln y/\ln\tau_e$ (Lean).
  $E_0 = m_e/(q(q-1))$ needs one choice, U-1 (PR 11269, owner card pending).
- **Ratios:** $m_\mu/m_e$ is the CAL-2 proxy (+211 ppb at the proton pin). $m_\tau/m_e$ is the
  Koide resolvent welded to $(m_e,m_\mu)$. The scorecard says Derived. The 2026-12-01 audit
  says conditional on the fibre trace. **Resolved (2026-12-04, second pass):** not a live
  disagreement. The 2026-12-01 audit predates the same-day owner rulings Q1-A + Q1-B (two-layer
  readout, `fibreTrace = tr_R` on post-τ generation operators; owner-rulings row 557) and the
  Canonical Mathematical Object ruling. Those rulings are cited in the `authorNotes` of
  `prop:koide-fibre-generation-weight` (2026-12-01), which promotes the row to Derived. The
  dated audit is a historical record and is left unchanged.
- **Higgs:** field read as $4_1$ (remark), boson as $T(2,8)=\sigma_0^8$ (conjecture chain).
  No electron–Higgs vertex and no $y_e$ anywhere. The electron's Hopf link is the excluded
  trivial endpoint of the torus-link triplet.
- **Not in the corpus:** zitterbewegung, electron radius, a self-energy origin of $m_e$.
- **Library gap:** no Koide paper is held, though four are cited. Full-text ingestion is
  blocked in this sandbox (arxiv.org is refused by the network policy). Three open-access
  papers were read through the web reader and added to the bibliography instead:
  \cite{koide2005challenge}, \cite{koide2018flasy}, \cite{sumino2009family}. All three
  derive the Koide quotient from the VEV of a 3×3 family scalar (U(3) nonet, or Z₄×S₃
  triplets), with `√m_i ∝ ⟨Φ⟩_ii`. In all three, the relation fixes ratios only, and the
  absolute scale comes from free potential parameters. That agrees with m_e = CAL-1 here.
  Koide 2018 also gives the second relation `κ = √(m_e m_μ m_τ)/(Σ√m_i)³ = 1/486` and notes
  that the near-exactness at pole masses needs Sumino's family-gauge cancellation of the QED
  running.

## 4. Probe results

| | Prediction | Result |
|---|---|---|
| P1 | $y_e^{\mathrm{QOU}} = \sqrt2/((m_p/m_e)N_v)$ on the conditional Bring–Schwinger $v$ | $2.935028400\times10^{-6}$, **+29.371 ppb** vs tree-level SM. Held. A **Reading** and a dependent row: it is $-1\times$ the $v$ error. The corpus has no vertex that would make it a Yukawa |
| P2 | corpus electron weights over the algebraic Planck mass $m_P^{\mathrm{alg}}=(q-1)^2/q^{3/2}$ | ratios 11.8 to 10 818; measured $m_e/M_{\mathrm{Pl}} = 4.19\times10^{-23}$; gap ≥ **23.45 orders**. Held. Scope (a): no current object reaches the hierarchy. The algebraic units are not identified with physical ones, so this is a diagnostic |
| P3 | size a derivation would need | **51.53 e-folds**, or $q_0^{-493.84}$. Not an integer; no search made |
| P4 | $\tau_e(q_0)$ | 0.691166. Held |
| P5 | calibrate on $R_\infty$ instead: $m_e^{\mathrm{rev}} = 2R_\infty hc/\alpha_{\mathrm{QOU}}^2$ | **−0.730 ppb** (Form B), **−0.044 ppb** (Form C). Held. Same test of $\alpha$ as the $R_\infty$ row |
| P6 | localisation coefficient the electron must have | $\tau_e = 1/(2q^2W_e)$; for $W_e = q(q-1)$: 3.32444 |

## 5. Running the argument the other way

**Not circular, but not a derivation.** Taking $R_\infty$ (a spectral frequency, known to
1e-12) as the one dimensional input instead of $m_e$ is a legitimate change of calibration.
Every corpus quantity is dimensionless, so one dimensional input always remains. Swapping it
moves no information: P5 is the $\alpha$ test again.

**What it does say: where mass sits in the model.** In the scale balance
$\mathcal E(s) = K/s^2 - \kappa/s$ of `prop:rydberg-scale-balance`, the corpus derives the
$1/n^2$ ladder. It takes two inputs: the balance shape, and the degree −2 coefficient
$\tau(L^2+M^2+1)$. For hydrogen, $\kappa=\alpha\hbar c$ and $\tau=\hbar^2/(2m_e)$, so the
spectrum measures $\kappa^2/\tau$. **The electron mass is the inverse of the localisation
stiffness $\tau$.** That is an inertial definition, the same kind as the Penning trap's.

**A derivation target with no data in it.** Two corpus objects carry the electron's mass:
- its rest weight $W_e = m_e c_q^2$ (for $E_0$, the U-1 choice $q(q-1)$);
- its localisation coefficient $\tau_e$ (now an input of the scale balance).

With $\hbar_q c_q = 1/q$ (exact), hydrogen consistency requires
$$\tau_e\,W_e = \frac{1}{2q^2}.$$
Then $E_1/W_e = \alpha^2/2$ holds identically, whatever $W_e$ is. If both $\tau_e$ and $W_e$
were derived from the electron word $\sigma_0\sigma_1\sigma_0$, this product would be a
**non-circular test in $\mathbb{Q}(q)$** with no empirical input.

It would also give `qou-2k68` (inertial mass has no independent definition) a third route.
The bean's routes so far:
- clock kinetic coefficient: excluded;
- boost covariance: rigid in $q$;
- **new:** the localisation (degree −2) coefficient of the scale balance.

**What the reverse argument cannot do.** It cannot fix the absolute scale, and it cannot
explain $m_e/M_{\mathrm{Pl}}$ or $m_e/v$. Those need a mechanism worth about 51.5 e-folds
(P3), and nothing in the corpus produces one.

## 5a. Lean requirements on the electron weight (2026-12-04, second pass)

File: [`QOU/Observations/ElectronInertiaBalance.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/ElectronInertiaBalance.lean).
Checked with `lean -DautoImplicit=false -s 65536` against the restored cache: exit 0, and
`#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound` (no `sorryAx`).
No empirical number appears. Here `L` is the localisation coefficient of the scale balance
(`L = ħ²/(2m)` in hydrogen). It was written `τ` in §5; renamed to avoid the E₀ thread's
`τ_e`, which is the electron trace.

| Result | Statement | What it narrows |
|---|---|---|
| `ratio_of_inertia` | `L = (ħc)²/(2W)` gives ground level `−α²W/2` | the Rydberg ratio holds for every `W` |
| `inertia_of_ratio` | the ratio forces `L·W = (ħc)²/2` | `L` and `W` are one target, not two |
| `requirement_corpus_units` | with `ħ_q c_q = 1/q`: `L·W = 1/(2q²)` | the single equation a derivation must meet |
| `u1_excludes_regular_loc` | U-1, `W = q(q−1)`: no `L` regular at `q = 1` meets it | scope (b); invariant: the zero of `W` at `q = 1` |
| `u1_excludes_markovD_loc` | U-1: no `L` with denominator `q^a(q²+1)^b` | no single Markov trace at `z_D` can be `L` |
| `t5_excludes_regular_loc` | T5, `W = h z_D² = q⁵(q−1)(q+1)/(q²+1)²`: same exclusion | every `W` carrying `(q−1)` forces a pole in `L` |
| `locU2_mul_W`, `locU2_at_one` | U-2, `W = tr_D(e)`: `L = (q²+1)²/(2q⁵(q⁴+1))`, `L(1) = 1` | U-2 is the only candidate with a regular `L` |
| `u2_excludes_markovD_loc` | U-2: no `L` with denominator `q^a(q²+1)^b` | `L` needs a `1/(q⁴+1)` factor no single `z_D` trace has |

What remains to derive:

1. Either `W` with a `(q − 1)` factor (U-1, T5, anything forced by Q_β's T4) together with an `L`
   that has a pole at `q = 1`, or a `W` regular at `q = 1` such as U-2.
2. For U-2, an object in the corpus whose value is `(q²+1)²/(2q⁵(q⁴+1))`. It is not a single
   Markov trace at `z_D`; a ratio of traces, or a `q²`-integer `[2]_{q²} = q² + q⁻²`, is needed.
3. Nothing here picks `W_e`. The choice of `W_e` stays the owner's decision (PR #11276).

## 5b. Trying to derive L from the electron word (post hoc, exact)

Owner asked to "try" after §5a. The corpus states the degree −2 coefficient as an input
(`prop:rydberg-scale-balance`, "What is still an input"), so no existing block fixes `L`.
Scan: [`electron_localisation_trace_scan.py`](../../computations/probes/electron_localisation_trace_scan.py),
exact over `Q(q)`, not preregistered.

- It rebuilds `tr_D(e) = q³(q⁴+1)/(q²+1)²` from the H₃ seminormal rep, as a check. Ocneanu weights at
  `z_D`: `y₍₃₎ = (q⁴+1)/(q²+1)²`, `y₍₂,₁₎ = q²/(q²+1)²`, `y₍₁³₎ = 0`.
- `χ₍₂,₁₎` vanishes on the half twist `e`, so `tr_D(e) = q³ y₍₃₎`. The electron's weight sits
  entirely in the symmetric channel.
- No single trace `tr_D(e^k)` with `k ∈ {±1, ±2, ±3}` equals the required `L` for U-1, U-2
  or T5: **0 hits out of 18 cells**. Scope (a): this concerns single traces of powers only.
- For U-2 the required `L` is `1/(2q⁵ y₍₃₎)`. That is the inverse of the symmetric-channel
  weight (Lean `locU2_eq_inv_symWeight`). It names the `1/(q⁴+1)` factor, but it is
  `L = 1/(2q²W)` restated, not an independent derivation.

**Verdict.** The words give no independent route to `L`. Deriving it needs a new principle
for the degree −2 coefficient, meaning a kinetic or stiffness functional on the electron
word, which the corpus does not have today. This is the same gap as bean `qou-2k68`
(inertial mass has no independent definition).

## 5c. Kinetic functional try: Temperley–Lieb magnon (exact)

Probe: [`electron_kinetic_magnon_probe.py`](../../computations/probes/electron_kinetic_magnon_probe.py).
The standard lattice reading of `ħ²/(2m)` is the `k²` coefficient of one excitation's dispersion.
For `H = Σ e_i` (the TL generator, `e² = [2] e`), one magnon has
`E(k) = q + q⁻¹ − 2 cos k`, with gap `(q−1)²/q` and `k²` coefficient `L_lat = 1`.

- `L_lat = 1` is independent of `q`. The requirement then needs `W = 1/(2q²)`, which is none of
  U-1, U-2 or T5.
- The magnon's own gap `W = (q−1)²/q` gives `2q²·L·W = 2q(q−1)²`, not 1.
- Matching would also need two extra choices: the lattice energy unit and the spacing in
  corpus units. Scope (a): the TL one-magnon functional alone does not meet the requirement.

## 6. Proposed next steps (not started; owner's call)

1. Formalize-first: state $\tau_e W_e = 1/(2q^2)$ as a Lean conjecture class on the scale
   balance, then try to derive $\tau_e$ from the electron word (`qou-2k68` route 3).
2. Resolve the $m_\tau/m_e$ label disagreement (scorecard vs the 2026-12-01 audit).
3. Light-ingest the four cited Koide papers into `library/`.

Sources: CMS arXiv:2208.00265; arXiv:2604.24152; ATLAS PRL 135 (2025) 231802; Sturm et al.
*Nature* 506 (2014) 467; CODATA 2022 arXiv:2409.03787; Chester–Arsiwalla–Kauffman
arXiv:2501.03260; Bilson-Thompson hep-ph/0503213.
