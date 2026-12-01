# Symmetry energy: what the two derivation routes give (no fitted constant)

> **Recorded negative (owner, 2026-12-01: "Record negative"):** the symmetry energy is **not derivable in the adopted M(W)**. The scored β line keeps the ruled full twist, flagged "ruled, not derived". An authorNote on `prop:beta-stability` says so. Open fronts: the whole-nucleus state (option 1) and functionals beyond M(W) (option 3, scoped below).

Owner, 2026-12-01 (#10765): *"Keep + flag (Rec.)"*, then *"need derivation"*. Lead task: derive the symmetry energy with no fitted constant through two routes:
- Route 1: the block multiplicity −2T²/N of qou-o8lo, entering M(W) = Σ_k τ(P_k)[f(x_k) − f(1)];
- Route 2: non-γγ words (qou-qve5).

Each route is compared with the classical value only **after** it is worked out.

Formalised first: `QOU/Nuclear/SymmetryEnergyShape.lean`. Probe: `computations/probes/symmetry_energy/symmetry_energy_routes_probe.py`, witness `symmetry-energy-routes.witness.json`, mpmath, q0-stamped.

## What is proved (Lean)

| lemma | statement | consequence |
|---|---|---|
| `complete_graph_sym_coeff` | All-pairs binding with b_pp = b_nn = b has (N−Z)² coefficient exactly (b − b_pn)/4 | A cluster-decomposed binding with A-independent bond energies gives (N−Z)² with **no 1/A** (like the full twist). On a chain the dependence is at most linear in \|N−Z\| (1 ≤ n_pn ≤ 2·min(Z,N)) |
| `normalised_ratio_scale_invariant` | φ(1)φ(W†W)/φ(W)² is invariant under φ → cφ | The sector weight count C(N,k) is the normaliser of the T_z-sector state, so it **cancels** from R̂_k. The multiplicity can enter M(W) only through *which* blocks the state averages over, never as an additive ln C(N,k) |
| `braid_channel_needed_writhe` | κe/(N(N−1)) ≥ c/A ⇔ e ≥ 3c(3A−1)/κ (N = 3A) | The writhe a braid word would need to reach a given symmetry coefficient |

**Prior corpus (not restated):**
- `IsospinWeightMultiplicity`: the weight count is Gaussian in T_z, with variance ∝ N.
- `IsospinCountLogShape` (route F, `docs/audits/2026-11-29-nucleus-routes-formalised.md`): two-sided bounds on ln(count), which has the shape −(N−Z)²/(6A)·(1 + O(\|N−Z\|/A)). It names the energy map as the hypothesis class `FlavourCountEnergy`, with no corpus instance, and leaves open (**[S]**) whether any trace functional realises it.
- `IsospinTwistWrithe` (#9747).

**New here:** `normalised_ratio_scale_invariant` answers that [S] item for the adopted M(W). It does **not** realise it additively, because the count is the normaliser of the sector state and cancels from R̂_k. The (2/3)·T²/A below is that file's −(N−Z)²/(6A) in T notation. The bond identities assume characteristic 0 (`[CharZero K]`); they are false in characteristic 2.

## Route 1: block multiplicity

- **Inside the adopted M(W): 0.** R̂_k is a ratio in a normalised state, and the count is the normaliser. In the adopted form the binding is piece-local (B = Σ over bond pieces; production audit 2026-11-30). So any change of state acts piece by piece, and the isospin dependence it can produce is pairwise: by the lemma above, no (N−Z)²/A.
- **It cannot be applied per piece without a new choice.** A bond piece is bond(0) on strands 0–2 with the next nucleon on strands 1–3. Its strands mix two nucleons, so the piece has no well-defined T_z weight.
- **The only corpus energy map is ASSUMED.** B += α ln(count), with α = 8G·m_e = 3.744 MeV, the ruled log-law unit. With the proved Gaussian it gives **(2α/3)·T²/A = 2.496 T²/A MeV**. That is 1/36.9 of the classical value. The energy map is not derived, which is the open item qou-o8lo already names.

## Route 2: non-γγ words (braid channel)

The coefficient is κe/(N(N−1)), with κ = 0.7814 MeV. For any bond signs on chain words it is ≤ 2κ/(9A) = 0.174/A, which is 1/530 of the classical value. To reach the classical value a word needs writhe e ≥ 3c(3A−1)/κ ≈ **1.05·10³ per nucleon**:
- A = 56: needed 5.9·10⁴, chain maximum 55;
- A = 208: needed 2.2·10⁵, chain maximum 207.

A γγ nucleon has 6 letters and writhe 0. No corpus word comes close, so **the braid channel cannot supply the symmetry energy at the ruled energy scale**, whatever the word.

## Comparison (only after the derivation)

The classical coefficient is 4a_sym/A per T², with a_sym ≈ 23 MeV, a fitted Weizsäcker constant: about 92/A. It is used only for the ratios above and is never fed back.

| route | per T²/A (MeV) | status | classical / route |
|---|---|---|---|
| 1, inside M(W) | 0 | derived (Lean) | — |
| 1, log-count map | 2.496 | energy map ASSUMED | 36.9 |
| 2, braid channel (any word signs, chain) | ≤ 0.174 | derived bound | ≥ 530 |
| full twist (scored, ruled) | κ·T(T+1) with κ = 0.78, i.e. ≈ 0.78·A per T²/A | ruled, not derived | — (no 1/A) |

## What would be needed (owner's call)

A (N−Z)²/A term needs either a **whole-nucleus state** or a **1/A-normalised all-pairs coupling** (the lemma above).
- A whole-nucleus state means leaving cluster decomposition. #10573 proved the no-go for ⁴He with ²H *under* cluster decomposition.
- A 1/A-normalised all-pairs coupling is a mean-field normalisation, which the corpus does not derive.

Even with a whole-nucleus state, the count cancels in the normalised ratio. The T dependence would have to come from the block characters χ_T(W) of the whole-nucleus word, which is not computed here (3A strands, and the weight assignment per strand is a choice).

## Option 3 (scoped, not run): energy functionals beyond M(W) for the isospin count

Owner, 2026-12-01: *"New functional"*. Scope only. Each candidate is listed with what it would **derive** and what it would **choose**. Nothing is run or adopted before the owner rules.

| # | functional | what it derives | what it must choose |
|---|---|---|---|
| F1 | **Unnormalised sector trace (log-partition):** E = −u·ln φ_un(W on the T_z sector) | The count enters additively as ln C(N,k), so the −(N−Z)²/(6A) shape of `IsospinCountLogShape` follows with no further assumption | (a) Drop the normalisation φ(1) = 1, which conflicts with the F12k state axiom. (b) The energy per nat, u. The tower's own h·Q_β(n) gives 1/844 of classical; the log-law α gives 1/37. About 138 MeV per nat would match, but that is a numerical coincidence near m_π and is **not derived** |
| F2 | **Relative entropy of the sector state against the Markov state:** D(ψ_{T_z} ‖ τ) = −ln(sector weight) | Built from two states the corpus already classifies (F12k). The sector weight is C(N,k)q^{N−2k}/[2]^N (`markov_sector_sum`). The even part gives the T² shape; the odd part q^{2T_z} gives a term **linear in T_z**, which is charge-asymmetric (`markov_sector_mirror`) | The energy per nat, u (same as F1). Whether an information quantity is an energy at all (a new principle) |
| F3 | **Whole-nucleus M(W) in the weight-space state** (option 1, **completed — see §F3 & §K_A below**) | A T dependence through block selection only. The count cancels (`normalised_ratio_scale_invariant`), so there is no ln C term | The strand weights u = +1, d = −1 (named). Slot 1 only, or a lift of the weights to slot k. Leaving cluster decomposition (#10573) |
| F4 | **Jucys–Murphy / Casimir ground state:** the lowest block compatible with T_z, energy from the content sum c(λ) = T(T+1) + N(N−4)/4 | T(T+1) exactly (the Casimir) | A normalisation. Unnormalised it is the full twist (no 1/A); per letter of the Murphy product (÷N(N−1)) it is Θ(1/A²); and **÷N** would give T(T+1)/A, which has the classical shape but is a choice that needs a derivation |

**Recommendation for the scope.** F2 is the only candidate built entirely from states the corpus already has. Its one open choice is the energy-per-nat unit, the same unit question that is already open for the mass tower. F4's ÷N normalisation is the cleanest route to the T²/A shape, but it is currently a choice. F1 conflicts with a state axiom.

## Completed measurement: F3 whole-nucleus weight-space state at $A \le 4$ (Front F7)

Probe: `computations/probes/symmetry_energy/whole_nucleus_weight_state_probe.py`, witness `computations/probes/symmetry_energy/whole-nucleus-weight-state.witness.json` (90-dps `mpmath` quantum-6j recoupling at fundamental slot $k = 1$, cross-checked to $< 10^{-88}$ against `pyhecke_native` two-row Hecke characters $\chi^{(n-m,m)}$; zero fitted constants; scored unit $Q_\beta(n) = 0.78234\text{ MeV}$).

### Isobar sweep on chain $P_A$ ($\beta_1 = 0$, $Z = 0\dots A$)

In Cell G ($V^3$ Borromean $\gamma\gamma$ nucleons, where $p$ and $n$ share the identical 3-strand word so the Markov control has strictly zero $Z$-dependence), restricting the trace to the $T_z = (Z - N)/2$ weight space ($w_J = \mathbf{1}_{J \ge |Z-N|,\; J \equiv Z-N \pmod 2}$) produces a **genuine, charge-symmetric, maximum-at-$Z=N$ binding preference** — but **$\sim 1.2 \times 10^5$ times smaller** than the classical Weizsäcker scale in absolute MeV:

| $A$ | Cell | Markov $B_1$ (MeV, all $Z$) | Weight $B_1(T_{\min})$ (MeV) | $B_1(Z) - B_1(T_{\min})$ across $Z = 0\dots A$ (MeV) |
|---|---|---|---|---|
| 2 | G | $+0.00163319$ | $+0.00106058$ ($Z=1$) | $Z=0,2:\; -0.00022474$; $Z=1:\; 0$ |
| 3 | G | $+0.00325152$ | $+0.00212859$ ($Z=1,2$) | $Z=0,3:\; -0.00048152$; $Z=1,2:\; 0$ |
| 4 | G | $+0.00485503$ | $+0.00324567$ ($Z=2$) | $Z=0,4:\; -0.00081065$; $Z=1,3:\; -0.00018948$; $Z=2:\; 0$ |
| 2 | P | $-0.3951 \dots -0.3253$ | $-0.55791878$ ($Z=1$) | $Z=0:\; -0.01514$; $Z=1:\; 0$; $Z=2:\; +0.02474$ (asymmetric) |
| 3 | P | $-0.8802 \dots -0.7509$ | $-1.1401824$ ($Z=1$) | $Z=0:\; -0.02748$; $Z=1:\; 0$; $Z=2:\; +0.02506$; $Z=3:\; +0.04536$ |
| 4 | P | $-1.3826 \dots -1.2030$ | $-1.7141331$ ($Z=2$) | $Z=0:\; -0.05256$; $Z=1:\; -0.02612$; $Z=2:\; 0$; $Z=3:\; +0.02592$; $Z=4:\; +0.05088$ |

- **Cell G shape vs scale:** At $A = 4$, the ratio $[B_1(Z=2) - B_1(Z=0)] / [B_1(Z=2) - B_1(Z=1)] = 0.00081065 / 0.00018948 = 4.278 \approx 2^2$, confirming near-quadratic $T_z^2$ curvature from block selection alone. In MeV, however, $0.0001895\text{ MeV}$ at $|T_z| = 1, A = 4$ is $1 / (1.21 \times 10^5)$ of the classical $4 a_{\mathrm{sym}} T^2 / A \approx 23\text{ MeV}$ comparison value.
- **Cell P verdict:** Whole-nucleus slot-1 binding is repulsive ($B_1 < 0$) across all $(A, Z)$ and its $Z$-dependence is monotone linear in $Z - N$ rather than parabolic in $(N - Z)^2$. **Option F3 does not rescue the symmetry energy in the adopted $M(W)$.**

## Completed measurement: non-abelian $SU_q(2)$ quantum loop routing on $K_3$ ($\beta_1 = 1$) & 12-strand $K_4$ ($\beta_1 = 3$, ${}^4\mathrm{He}$) — Bean `qou-94jv`

Child Bean D (`qou-94jv`, parent epic `qou-ijm3`) tests whether non-abelian $SU_q(2)$ skein loop holonomy on complete all-pairs graphs $K_3$ ($\beta_1 = 1$, 3 bonds) and $K_4$ ($\beta_1 = 3$, 6 bonds on 12-strand ${}^4\mathrm{He}$, across all 4 pre-registered formation routes of `he4_all_pairs_formation_probe.py`) overcomes the classical Rayleigh–Schur-complement Kirchhoff concavity no-go (`QOU.MassTheory.MTower.Cushion`: one-port $D(3)/D(2) \le 2$, $D(4)/D(2) \le 3$; two-port $D_B(3)/D_B(2) \le 1.5$, $D_B(4)/D_B(2) \le 2$).

| Nuclide | Graph ($\beta_1$ loops, edges) | Cell | Route / variant | $B_1(A)/B_1({}^2\mathrm{H})$ (Markov) | $B_1(A)/B_1({}^2\mathrm{H})$ ($T_z$ weight) | Weight $B_1$ (MeV) | Comparison (`AME2020` / Kirchhoff) |
|---|---|---|---|---|---|---|---|
| ${}^2\mathrm{H}$ | $K_2$ ($\beta_1=0$, 1) | G | single pair | $1$ | $1$ | $+0.00103351$ | `AME2020`: $2.2246\text{ MeV}$ ($\equiv 1$) |
| ${}^3\mathrm{H}, {}^3\mathrm{He}$ | $P_3$ ($\beta_1=0$, 2) | G | adjacent chain | $1.99090$ | $2.00775$ | $+0.00207501$ | Kirchhoff 1-port $\le 2.0$; 2-port $\le 1.5$ |
| ${}^3\mathrm{H}, {}^3\mathrm{He}$ | $K_3$ ($\beta_1=1$, 3) | G | all pairs (`over`) | **$3.15735$** | **$3.68548$** | $+0.00380894$ | `AME2020`: ${}^3\mathrm{H}/d = 3.81279$, ${}^3\mathrm{He}/d = 3.46946$ (mean $3.64112$) |
| ${}^3\mathrm{H}, {}^3\mathrm{He}$ | $K_3$ ($\beta_1=1$, 3) | G | all pairs (`under`) | **$3.16134$** | **$3.65868$** | $+0.00378124$ | super-pairwise ($>3$ edges) & $>2.0$ Kirchhoff |
| ${}^4\mathrm{He}$ | $P_4$ ($\beta_1=0$, 3) | G | adjacent chain | $2.97272$ | $3.06364$ | $+0.00316626$ | Kirchhoff 1-port $\le 3.0$; 2-port $\le 2.0$ |
| ${}^4\mathrm{He}$ | $K_4$ ($\beta_1=3$, 6) | G | `D+D pairing a` (`over` / `under`) | **$6.63549$ / $6.63714$** | **$8.31339$ / $8.21359$** | $+0.00859188$ / $+0.00848873$ | `AME2020`: ${}^4\mathrm{He}/d = 12.71963$ |
| ${}^4\mathrm{He}$ | $K_4$ ($\beta_1=3$, 6) | G | `D+D pairing b` (`over` / `under`) | **$6.63426$ / $6.63382$** | **$8.30773$ / $8.21391$** | $+0.00858603$ / $+0.00848906$ | $+38.5\%$ (`over`) / $+36.9\%$ (`under`) above 6 edges |
| ${}^4\mathrm{He}$ | $K_4$ ($\beta_1=3$, 6) | G | `3H+p` (`over` / `under`) | **$6.62948$ / $6.64493$** | **$8.30636$ / $8.22366$** | $+0.00858461$ / $+0.00849914$ | $2.77\times$ Kirchhoff 1-port ($\le 3$); $4.15\times$ 2-port ($\le 2$) |
| ${}^4\mathrm{He}$ | $K_4$ ($\beta_1=3$, 6) | G | `3He+n` (`over` / `under`) | **$6.62804$ / $6.64748$** | **$8.30491$ / $8.22675$** | $+0.00858311$ / $+0.00850233$ | $65.4\%$ of `AME2020` $12.7196$ ($-34.6\%$ shortfall) |
| ${}^4\mathrm{He}$ | $P_4$ vs $K_4$ | P | chain vs all 4 routes | $3.60535$ vs $3.60528$ | $3.07343$ vs $3.07340$ | $-1.71410$ (unbound) | $\hat R_1 \approx 497\text{–}1015 \gg 1$: $M_1(W) \approx -f(1)$ saturated |

### Three structural conclusions (comparison values never fed back)

1. **Kirchhoff concavity (`Cushion.lean`) AND pairwise edge additivity are broken on loopy skein graphs ($\beta_1 > 0$) in Cell G.** On trees ($P_3, P_4$, $\beta_1 = 0$), Cell G Markov ratios ($1.9909 < 2$, $2.9727 < 3$) obey classical sub-additive concavity. Closing the $\beta_1(K_3) = 1$ and $\beta_1(K_4) = 3$ non-abelian $SU_q(2)$ loops produces coherent super-pairwise binding (`loop_excess > 0`): $3.16$ (Markov) and **$3.66\text{–}3.69$** ($T_z$ weight) at $A = 3$, and $6.63\text{–}6.65$ (Markov) and **$8.21\text{–}8.31$** ($T_z$ weight) at $A = 4$, nearly invariant ($< 0.3\%$ spread) across all 4 topological formation routes (`D+D a`, `D+D b`, `3H+p`, `3He+n`).
2. **Comparison with `AME2020` ratios (post-derivation only):** At $A = 3$, the parameter-free Cell G weight-state ratio $3.6855$ (`over`) / $3.6587$ (`under`) sits inside the experimental mirror interval $[3.4695, 3.8128]$ (within $+1.2\%$ / $+0.5\%$ of the `AME2020` doublet mean $3.6411$). At $A = 4$, $K_4$ ($\beta_1 = 3$) + $T_z = 0$ weight selection climbs to **$8.31$ (`over`) / $8.22$ (`under`)** — $2.77\times$ the Kirchhoff one-port ceiling $3.0$ and $+38.5\%$ above the 6-edge sum $6.0$, **yet still $34.6\%$ short of `AME2020` $B({}^4\mathrm{He})/B(d) = 12.7196$** at fundamental slot $k = 1$.
3. **Why Cell P fails and Cell G remains $3\times 10^3$ too small in MeV:** In Cell P, $\hat R_1(W_A) \approx 497\text{–}1015 \gg 1$ pushes $f(1/\hat R_1) \to 0$, saturating $M_1(W_A) \approx -f(1)$ so binding is negative and blind to extra bonds ($K_4 \approx P_4$ to 5 digits). In Cell G, $\hat R_1 \approx 1.009\text{–}1.034$ stays in the unsaturated linear regime where loop holonomy acts coherently, but its absolute slot-1 energy in unit $Q_\beta(n)$ is $\sim 8.6\text{ keV}$ at ${}^4\mathrm{He}$ ($1 / 3290$ of `AME2020` $28.30\text{ MeV}$). Higher colour slots $k \ge 2$ on $K_4$ or a derived non-perturbative scale unit remain open.
