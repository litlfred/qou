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
| F3 | **Whole-nucleus M(W) in the weight-space state** (option 1, running) | A T dependence through block selection only. The count cancels (`normalised_ratio_scale_invariant`), so there is no ln C term | The strand weights u = +1, d = −1 (named). Slot 1 only, or a lift of the weights to slot k. Leaving cluster decomposition (#10573) |
| F4 | **Jucys–Murphy / Casimir ground state:** the lowest block compatible with T_z, energy from the content sum c(λ) = T(T+1) + N(N−4)/4 | T(T+1) exactly (the Casimir) | A normalisation. Unnormalised it is the full twist (no 1/A); per letter of the Murphy product (÷N(N−1)) it is Θ(1/A²); and **÷N** would give T(T+1)/A, which has the classical shape but is a choice that needs a derivation |

**Recommendation for the scope.** F2 is the only candidate built entirely from states the corpus already has. Its one open choice is the energy-per-nat unit, the same unit question that is already open for the mass tower. F4's ÷N normalisation is the cleanest route to the T²/A shape, but it is currently a choice. F1 conflicts with a state axiom.
