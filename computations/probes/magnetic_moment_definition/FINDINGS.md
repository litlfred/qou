# Magnetic moments in QOU: what exists, a definition, and which accuracy rows it touches

2026-12-03. Pre-registration: `PREREGISTRATION.md` (commit `6809deacd`, pushed before
the probe ran). Producer: `magnetic_moment_definition_probe.py`; output `result.txt`.
Lean: `QOU/StandardModel/NucleonMagneticMoment.lean`.

## 1. What the corpus has (searched: folio/, ACCURACY.md, computations/, docs/, Lean)

- **No definition.** No content block, Lean declaration or ACCURACY row defines a
  magnetic moment, a g-factor or g-2, for leptons or nucleons.
- **One unkept promise.** `observations/precision-tests-intro.md` item 3 says the
  section evaluates "the electron-muon anomalous magnetic moment ... at q_0". No block
  delivers it. `lepton-discrepancies.md` is a qualitative remark only.
- **Classical inputs only.** `|mu_p/mu_n| = 3/2` appears as a classical SU(6) number in
  two probes. PR #10937 (Test 3) computes `mu_p/mu_n` on the q-CG proton state.

## 2. A mathematical definition (what is derived, what is conjecture)

**Definition (constituent magnetic moment).** On a spin-flavour state `v` of the
nucleon (H_3(q) acting by the mirror diagonal braid action, PR #10937), spin
projection `m_s = +1/2` (the standard `mu = <j,j|mu_z|j,j>`), let
`M = sum_i e_i sigma_z^(i)` with `e_i = 1/6 + tau_3^(i)/2`. Then `mu(v) = <v,Mv>/<v,v>`
in units of a constituent magneton.

With `S = <sum sigma_z> = 1` (exact, `Delta(H)` eigenvalue) and
`G = <sum sigma_z tau_3>`:

    mu_p = 1/6 + G/2,   mu_n = 1/6 - G/2,   mu_p/mu_n = (1 + 3G)/(1 - 3G).

The axial coupling reads the same `G`: `g_A = G * [3]_q/[2]_q^2`.

Status of each part:

| part | status |
|---|---|
| algebra above (ratio, inverse, joint-closure criterion) | **proved**, sorry-free, generic field (`ratio_eq`, `G_of_ratio`, `both_close_iff`) |
| the state `v` | derived from the mirror-invariance postulate (PR #10937 Test 1) |
| `M` is a rank-1 q-tensor operator | **conjecture**: the undeformed operator is not (PR #10937 Test 2a) |
| one `G` read by both magnetic and axial channels | **conjecture**, class `SharedSpinIsospinElement`, no instance |
| absolute scale (constituent magneton `m_p/m_q`) | **open**; absolute mass is excised, and no QOU ratio `m_p/m_q` exists |
| lepton `g` and `g - 2` | **no definition**. It would need the linear response of the lepton trace to the magnetic component of the photon `1 + phi_0 sigma_0 + phi_1 sigma_1 + phi_01 sigma_0 sigma_1^{-1}`; not attempted |

## 3. Results (all pre-registered predictions held)

| `G` | source | `mu_p/mu_n` | vs CODATA `-1.459898` | `g_A` | vs PDG `1.2754` |
|---|---|---|---|---|---|
| 5/3 | classical | -1.5 | 2.75 % too large | 1.25450 | -1.64 % |
| 3 - 4/[3]_q | q-CG spin-up (#10904) | -1.49292 | 2.26 % too large | 1.26891 | -0.51 % |
| 1.694429 | closes `g_A` | -1.48980 | 2.05 % too large | 1.2754 | 0 |
| 1.782930 | closes the ratio | -1.459898 | 0 | 1.34202 | +5.22 % |

**The two rows need different `G`, 5.22 % apart.** By `both_close_iff` one `G` closes
both only if `g_A = d (r - 1)/(3(r + 1))`; at the measured `r` that gives 1.342, not
1.2754. So under the shared-element conjecture, the magnetic ratio and `g_A` cannot
both be matched. This is a scope-(a) negative: it is about this one-body operator with
one shared `G`, not about magnetic moments in QOU in general. The missing ingredient
must act differently in the two channels (in the standard picture: quark anomalous
moments, unequal constituent masses, meson cloud).

Absolute `mu_p` with the classical `m_q = m_p/3` is `3 mu_N` (+7.4 %); QOU has no
derived `m_p/m_q`, so nothing is scored.

Lepton `a_e`: at leading order `delta a_e/a_e = delta alpha/alpha`. Form B alpha moves
`a_e` by +0.365 ppb (about 3.3 times the 0.11 ppb experimental error), Form C by
+0.024 ppb. Both are dependent on the alpha rows, and CODATA alpha is itself mostly
extracted from `a_e`, so this is not an independent test.

## 4. Which ACCURACY rows this could close or test

| row | effect | depends on |
|---|---|---|
| new row `mu_p/mu_n` | can be **added** (dimensionless). Best value on record misses by 2.05 to 2.75 % | `G`, so the q-CG state (#10904/#10937) and the shared-element conjecture |
| `g_A^(0)` (Table 3.4a, -1.64 %) | **cannot be closed** by a magnetic definition; it gives an **independent test** of `G`, which fails at 5.2 % | `g_A`; #10904's spin-up -0.51 % is a negative result for the doublet average (-2.48 %) |
| `tau_n` (+5.85 %) | indirect, through `g_A` only | same |
| `m_n`, `Delta m_np` | none directly. A magnetic term enters the EM self-energy at higher order only | n/p doublet break (open) |
| `mu_n` alone, `mu_d`, isospin-breaking in `mu_p/mu_n` | **blocked**: needs the absolute magneton scale and the n/p break | n/p doublet; absolute scale |
| `alpha^{-1}` Form B/C | `a_e` would be a **dependent** row (same error as alpha) | alpha rows |
| lepton `a_mu` | **blocked**: hadronic vacuum polarisation has no QOU derivation | — |

## 5. Recommendation (my judgement)

Do not wire anything into ACCURACY.md yet. The useful object is the joint-closure
criterion: any future axial operator (the rank-(1,1) projection proposed in #10937)
should be scored against `g_A` **and** `mu_p/mu_n` together, because a fix that closes
only one of them is a selection between channels.

## 6. What could be resolved (follow-up, 2026-12-03)

**Shared G: settled, negatively, for any operator.** `both_close_iff` is a statement
about the targets, not about the operator. With the axial depletion `d = [3]_q/[2]_q^2`
fixed, one shared `G` closes both rows only if `g_A = d (r - 1)/(3(r + 1))`, which is
1.342 at the measured ratio against 1.2754 measured. So no choice of operator (including
the rank-(1,1) projection proposed in #10937) can close both while the two channels read
the same `G` with this `d`. Consequence for the Conditional ratio row: its conjecture,
taken together with the `g_A` row, already disagrees with data at 5.2 %. A closure needs
a channel-specific factor: the magnetic isovector part would have to carry
`d_M / d_A = 1.05223` relative to the axial one. That number is recorded, not searched
for: matching it to a q-expression after the fact would be selection.

**Magneton scale: open.** Reading the absolute moments through the spin-up q-CG `G`
requires `m_p/m_q = 2.76636` from `mu_p` and `2.82894` from `mu_n`. These differ (that is
the ratio miss again), and neither is derived: the corpus has no constituent strand mass.
The classical `m_q = m_p/3` gives `mu_p = 3 mu_N` (+7.4 %).

**Lepton g: no definition from existing structure.** The alpha sector's one-loop term
`alpha H (1 - h^2 alpha)`, `H = [2]_q/(8 pi)`, is a vacuum-polarisation-type term, not a
vertex correction. A lepton g needs the response of the lepton trace to the magnetic
component of the photon, which is new mathematics. Not attempted without the author's go.

## 7. Follow-up A: rank-projected operators (pre-registered, `PREREGISTRATION_A_rank_projection.md`)

Producer `rank_projected_moment_probe.py`, output `result_A.txt` (mpmath 50 dps, proton
pin). Both the isoscalar spin sum and the isovector operator are replaced by their
rank-one components under the q-adjoint action (Casimir Lagrange projector; idempotence
error 3.4e-49; `q = 1` sanity gives `S' = 1`, `G' = 5/3` as predicted).

| arm | `S'` | `G'` | `mu_p/mu_n` | vs CODATA | `g_A = G' d` | vs PDG |
|---|---|---|---|---|---|---|
| primary (isospin at `q`) | 0.896036 | 1.326661 | -1.581097 | magnitude +8.30 % | 0.998581 | -21.7 % |
| secondary (isospin at `1/q`, reported only) | 0.896036 | 1.606659 | -1.456702 | magnitude -0.22 % | 1.209335 | -5.18 % |
| needed for joint closure | 0.95040 | 1.69443 | -1.459898 | 0 | 1.2754 | 0 |

Outcome against the predictions:

1. `q = 1` identity: held.
2. `S' != 1`: held, but the size was wrong. I predicted about 1 %; it is 10.4 % below 1,
   and overshoots the needed 0.95040.
3. No closure in either arm: held. Neither arm meets both rows.
4. m_s dependence: the projected spin sum is **not odd** under spin flip (`S'` = 0.896 up,
   -1.104 down; the sum is -0.208, not 0). So the rank-one projection of `Delta(H)` is not
   the spin-odd magnetic operator one wants; the projection mixes in an m_s-even piece.

**The secondary-arm ratio (-0.22 %) is a post-hoc near-match and is not selected.** The
pre-registration fixed the primary arm; the secondary was reported only. Its `g_A` misses
by 5.2 %, so even that arm does not close both rows. Scope (a): this projection, alone,
does not supply the channel factor `d_M/d_A = 1.05223`.

## 8. Follow-up B: constituent strand mass `m_p/m_q`

Searched `folio/`, `docs/audits/`, `computations/`, Lean. **No derived value exists.**
The only per-quark masses in the corpus are the literals `dressed_mass_up = 311.10` and
`dressed_mass_down = 312.39` MeV in `HadronicMass.lean`, recorded as hard-coded, not
derived, in `docs/audits/2026-05-17-mu-u-mu-d-clarification-and-ell-1-investigation.md`.
They sit at about `m_N/3`, i.e. the classical constituent picture. Absolute mass is
excised (owner ruling 2026-08-11), so the only admissible object is the dimensionless
`m_p/m_q`, and nothing derives it. Reading `mu_p` with the up literal would give
`m_p/m_u = 3.016` and `mu_p ≈ 3.045 mu_N` (+9.0 %); this is **not scored**, because the
literal is a fit. The magneton scale stays open.

## 9. Follow-up C: lepton response to the photon (definition only)

Lean `QOU/StandardModel/LeptonPhotonResponse.lean` (lean-direct exit 0, axioms
`propext`, `Quot.sound`). For any `R`-linear trace `tr` on an `R`-algebra and a word `e`
(intended: the electron `σ₀σ₁σ₀`), with the photon
`γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`:

- `response_expand`: `tr(e γ(φ)) = tr e + φ₀ tr(eσ₀) + φ₁ tr(eσ₁) + φ₀₁ tr(e σ₀σ₁⁻¹)`.
- `response_vertex_only`: the `φ₀₁` coefficient is the vertex amplitude `tr(e σ₀σ₁⁻¹)`.
- `vertexAmplitude_mul_sigma1`: right-multiplying by `σ₁` turns the vertex amplitude
  into the `σ₀` amplitude.

**What is not done.** Calling `tr(e σ₀σ₁⁻¹)` "magnetic" and reading a `g` from it needs
a normalising charge channel (`tr(eσ₀)`, `tr(eσ₁)` or `tr e`), and the choice of trace
(the convention-D Markov trace is the corpus default). Choosing the channel so that `g`
lands near 2 would be selection against the target, so no channel is chosen and no
number is computed. No conjecture class is added: a class whose only content is the
choice of normaliser would assert nothing.

## 10. Follow-up C: the whole tower (pre-registered, `PREREGISTRATION_C_whole_tower.md`, commit `a19a9bcbe`)

Producer `tower_moment_probe.py`, output `result_C.txt`, witness `tower-moment.witness.json`.
Exact over ℚ (`q^{1/2} = 21/20`). For every elementary `Y ∈ End(V^{⊗3})` and `x ∈ {E, F, K}`:
`ad^{(n)}_x(Y ⊗ 1) = ad^{(3)}_x(Y) ⊗ 1`, 192/192 at n = 4 and 192/192 at n = 5.

All three predictions held:

1. The identity holds exactly. So `span{Y ⊗ 1}` is a submodule isomorphic to `End(V^{⊗3})`,
   the adjoint Casimir restricts to the three-strand one, and the rank-one part of `Y ⊗ 1` is
   `P1(Y) ⊗ 1`.
2. Hence `S'`, `G'`, μ_p/μ_n and g_A are the probe-A values at n = 4 and 5, for any normalised
   spectator state. The misses do not move.
3. The 5.2 % shared-G gap is unchanged; by `both_close_iff` no operator with a shared `G` and
   `d = [3]_q/[2]_q²` (independent of n) can resolve it.

**Negative (scope a).** Adding spectator strands changes nothing for one-body operators on the
nucleon's strands. The level-dependence found in PR #10977 belongs to the Hecke centre, not to
the `U_q(sl₂)` rank projection. A tower effect on the moments needs an operator that acts on
more than the nucleon's own three strands one at a time, i.e. a two-body (exchange) term or a
nucleon state spread over more strands; neither is defined in the corpus.

## 11. Follow-up D: a two-body term from braid covariance (pre-registered, commit `841146ffb`)

Producer `two_body_moment_probe.py`, output `result_D.txt`, witness `two-body-moment.witness.json`;
21/21 exact checks at `q^{1/2} = 21/20`. The mirror action `T_i = Ř_i ⊗ Ř_i⁻¹` is symmetric and
fixes the proton. For every word of length ≤ 2 in `T₁^{±1}, T₂^{±1}`, conjugating the isoscalar and
isovector magnetic operators leaves their proton expectations exactly unchanged (`ΔS = ΔG = 0`),
although the pair-of-strands pieces `T M T⁻¹ − M` are nonzero operators.

Prediction held: since `p` sits in the trivial (one-dimensional) isotypic part of a
transpose-closed algebra, the covariant projection `E(M)` has `<p|E(M)|p> = <p|M|p>` for every `M`.

**Negative (scope a).** Braid covariance does not supply an exchange current: the only two-body
term the corpus fixes without a new constant has zero effect on the proton (and, by the same
argument, the neutron). μ_p/μ_n, g_A and the 5.2 % gap do not move. A two-body magnetic term that
does move them must be a new operator with its own strength, which would need a derivation; none
is attempted here.

## 12. Follow-up E: chiral three-strand covariance (pre-registered, commit `b61d926fe`)

Question (owner: "If we're expecting chiral then expect three strand"): the mirror action of
test D fixes p, so it cannot move anything. The same-chirality action
`T'_i = Ř_i^{spin} ⊗ Ř_i^{iso}` (i = 1, 2, three strands) does not fix p. Assignment fixed
in advance: the axial row takes the chiral projection `E'(G)` (V − A), the magnetic row keeps
the mirror one (`E(G) = G`). Probe `chiral_three_strand_probe.py`, `result_E.txt`,
`chiral-three-strand.witness.json`, 16/16 structure checks.

| | value at q0 |
|---|---|
| S' (chiral) | 1 exactly (prediction 1 holds) |
| G_M (mirror) | 1.6858127 (= G, as in D) |
| G_A' (chiral) | 0.7905418 |
| G_M / G_A' | 2.1325 (needed 1.05223) |
| g_A = G_A'·[3]/[2]² | 0.59504 (−53.3 %) |
| secondary, both chiral: μ_p/μ_n | −2.4581 (−68.4 %) |

Prediction 2 fails, and in an instructive way. The shift is not an O((q − 1)²) effect: the
commutant on the weight (+1,+1) space drops from dimension 14 at q = 1 to 7 at every q ≠ 1,
and the chiral G tends to **7/9**, not 5/3, as q → 1 (0.7777777778 at q^{1/2} = 1 + 10⁻⁶,
post-hoc diagnostic). At q = 1 exactly the chiral and mirror actions coincide and G = 5/3.
So the chiral projection has no classical limit: it is a different operator, not a deformation
of the constituent one, and it removes more than half of G.

Verdict (scope a): the chiral three-strand projection does not close the shared-G gap. With
the preregistered assignment it overshoots (ratio 2.13 against 1.052) and takes g_A to −53 %;
both-chiral breaks μ_p/μ_n. No coefficient was introduced and no second construction tried.
A chiral two-body term with a classical limit would need an interpolation between the mirror
and chiral actions, and its weight would be a new parameter.

## 13. Follow-up F: mixing forced by the braid relations (pre-registered, commit `c1404ebdb`, issue #10993)

Probe `braid_mixing_probe.py`, `result_F.txt`, `braid-mixing.witness.json`; exact at q = 1 and
q^{1/2} = 21/20; 34/34 checks; every preregistered prediction held.

### 13.1 What the braid algebra does and does not mix

| | spin-only `Ř⊗1` | iso-only `1⊗Ř` | mirror `Ř⊗Ř⁻¹` | chiral `Ř⊗Ř` |
|---|---|---|---|---|
| commutes with isoscalar `M_S` | yes | yes | yes | yes |
| commutes with isovector `M_V` (q = 1) | no | no | yes | yes |
| commutes with isovector `M_V` (q ≠ 1) | no | no | no | no |
| moves p to Δ or to mixed (3/2,1/2) states | no | no | no | no |
| `<p\|[X, M_V]\|p>` | 0 | 0 | 0 | 0 |
| p an eigenvector in the multiplicity space | no | no | **yes** | no |
| `<p\|[X,[X,M_V]]\|p>` at q^{1/2}=21/20, X = generator 1, 2 | 2.16628, 3.20059 | 2.16628, 3.20059 | 0, 0 | 0.08277, 0.12229 |

1. **Magnetic vs axial.** On three strands the axial operator `Σσ_zτ_3` and the isovector
   magnetic operator are the *same matrix*. The braid relations cannot mix two operators that
   are already equal. They cannot separate them either, because every braid action acts on
   both in the same way. This is why one G is shared, and why the 5.2 % gap (`both_close_iff`)
   cannot be closed by any braid-covariant dressing.
2. **Isoscalar vs isovector.** `M_S` commutes with every braid action (Ř commutes with Δ(K)), so
   the isoscalar moment is untouched. Only the isovector part `M_V` is ever moved.
3. **No N–Δ mixing.** Every braid operator keeps the quantum Schur–Weyl labels (j_spin, j_iso),
   so no braid word gives the proton a Δ (3/2, 3/2) or mixed (3/2, 1/2) component. `M_V` itself
   does connect p to Δ: the N→Δ transition element is `4√2/3` at q = 1 and 1.86190 at
   q^{1/2} = 21/20.
4. **No first-order exchange term.** Ř and `M_V` are real symmetric matrices, so `[X, M_V]` is
   antisymmetric and has zero expectation on p, for every X.
5. **The only mixing** the braid algebra does produce is inside the four-dimensional nucleon
   multiplicity space spanned by `χ_S⊗χ_S, χ_S⊗χ_A, χ_A⊗χ_S, χ_A⊗χ_A`. The mirror action
   leaves p as an eigenvector (test D). The other three actions rotate p towards
   `χ_S⊗χ_S − χ_A⊗χ_A` and the off-diagonal states. Second-order terms are nonzero, but each
   needs a coefficient (an energy or time scale) that QOU does not define.

(The second chiral second-order entry prints in an odd closed form because `nsimplify` found a
spurious radical. The decimal is 0.122290330904751; the exact rational is in the witness
computation.)

### 13.2 What standard physics says (stated qualitatively; no measured value used)

- **Non-relativistic constituent model.** `μ_p/μ_n = −3/2` and `g_A = 5/3` from the same
  one-body spin–flavour operator. This is the classical limit of the QOU construction.
- **Relativistic (lower-component) corrections.** The magnetic moment comes from the vector
  current `γ^μ`, g_A from the axial current `γ^μγ_5`. They agree only in the non-relativistic
  limit. Quark motion reduces g_A by a factor `1 − (4/3)·w` (w = lower-component weight, bag
  and relativistic quark models). The magnetic moments get a different, radius-dependent
  factor. This is the textbook reason one shared G fails, and it is the same structure as
  `both_close_iff`.
- **Pion cloud / meson-exchange currents.** Pion loops around the nucleon and two-body
  currents between quarks shift the isovector moment and g_A by different amounts. The
  isoscalar moment is much less affected.
- **Δ(1232) admixture.** A free nucleon cannot mix with Δ: different total spin. The Δ enters
  as intermediate states (N→Δ transition currents) and, in nuclei, as Δ–hole excitations.
- **Quenching of g_A in nuclei.** Gamow–Teller strengths in nuclei come out lower than the
  free-nucleon value. The causes are two-body axial currents, Δ–hole polarization and
  many-body correlations. This is a many-nucleon effect, not a free-nucleon one.

### 13.3 Dictionary connection (PR #10957)

| physical interaction | QOU counterpart | status |
|---|---|---|
| one-body constituent moment / axial charge | `M_V = Σσ_zτ_3`, rows of #10951 | defined (shared G) |
| pn exchange operator `P_τ` | the crossing Ř itself | derived (dictionary) |
| two-body exchange currents | `[H, M_V]`, with H a nucleon Hamiltonian built from crossings | **not defined**: first order vanishes on p (13.1.4); second order needs H and its coefficient |
| pion-cloud / meson-exchange current | none distinct from the above | not defined |
| N→Δ transition current | `<Δ\|M_V\|p>` ≠ 0, computed here | defined as a matrix element; no Δ in the proton state (13.1.3) |
| relativistic vector vs axial split | would need an operator that distinguishes `γ^μ` from `γ^μγ_5`, i.e. separates the magnetic and axial channels. The chiral/mirror split (test E) was the only braid candidate and it fails (no classical limit) | **not defined** |
| g_A quenching in nuclei | A-nucleon tower with two-body axial currents | not defined |

**Where the author's consent is needed.** Either of these would be a new definition:
(a) a nucleon Hamiltonian made of crossings, with its coefficient, which would give the
exchange-current terms of 13.1.5; (b) a vector/axial distinction on strands, which is the
QOU counterpart of the relativistic lower components. Of all the interactions above, only
(b) can separate the magnetic row from the axial row, so only (b) can address the 5.2 % gap.
## 14. Test G: edge changes of the dictionary (`PREREGISTRATION_G_axial_edge.md`)

Producer `axial_edge_probe.py`, output `result_G.txt`, witness `axial-edge.witness.json`
(exact sympy, q = 1 and q^{1/2} = 21/20). **27/27 checks pass; the predicted negative held.**

- The axial operator `Σσ_zτ_3` and the isovector magnetic operator `M_V` are the same matrix.
- Each edge change C1–C5 of #10957, applied to the first crossing of the chiral and mirror
  nucleon actions, moves `⟨A⟩` and `⟨M_V⟩` on `p` by exactly the same amount. (C5 is not
  invertible and is used as a compression `X O X`, so its shift is large; it is still equal.)
- Single-crossing mirror-odd part = `(h/2)·I`; joint spin⊗isospin odd part =
  `(h/2)(1⊗Ř + Ř⁻¹⊗1)`, both exact. On `p` the joint odd part has expectation **0** at both q.

So no edge change and no mirror grading separates the g_A row from the magnetic ratio on three
strands. This is a scope-(a) negative about the three-strand one-body operators.

## 15. Provisional definitions H (`PREREGISTRATION_H_provisional_channel_split.md`)

Producer `channel_split_probe.py`, output `result_H.txt`, witness `channel-split.witness.json`
(proton pin, 50 digits; and q = 1). Lean: `QOU/StandardModel/NucleonExchangeCurrent.lean`
(lean-direct exit 0, `-DautoImplicit=false`, no `sorry`). All three predictions held.

Labelled alternatives:

| label | definition | status |
|---|---|---|
| P1a | V = mirror-even, A = mirror-odd | excluded (test G: odd part is 0 on `p`) |
| P1b | A through the chiral action, V through the mirror action | excluded (test E: `g_A` −53 %) |
| P1c | axial = `G·d`, vector = `G` (already in the corpus) | stands; no free parameter; leaves the 5.2 % gap |
| P2a | magnetic only: `M_V + κ W`, `W = Σ_{i≠j}σ_z^iτ_3^j` | **not independent**: on `p`, `⟨W⟩ = 1 − ⟨M_V⟩` (−0.68581 at q₀), so it is a rescaling; needs κ = −0.12839 |
| P2b | magnetic only: `M_V + κ E`, `E = ½Σ[X,[X,M_V]]` over the chiral crossings | `⟨E⟩ = 0.117387` at q₀ (0 at q = 1), isoscalar part 0; needs **κ = 0.750093** |

**κ is a free parameter.** The derivation attempt failed: none of the four candidates fixed in
advance (`h²/4`, `h/2`, `1 − d`, `(q−1)²`) is within 1 % (closest for P2b: `1 − d`, −67 %).

Post-hoc observation, labelled as such: the required P2b value 0.750093 is 0.012 % from `3/4`
and 0.35 % from `d = [3]_q/[2]_q^2 = 0.752702`. Neither was in the fixed list. Matching a
number after seeing it is selection against the target, so neither is adopted, and the row is
not wired. A κ would count only if it came from a derivation of the crossing Hamiltonian's
strength made without the target.

What would close the rows: P2b with a **derived** κ ≈ 0.750 closes `μ_p/μ_n`; `g_A` keeps its
own −0.51 % (P2 does not touch the axial channel).

**Precision correction (2026-12-03, §15).** `channel_split_probe.py` built the proton-pin
matrices from a 55-digit `sp.Float`, and the sympy simplification lost precision at the 17th
digit (`⟨M_V⟩` read 1.68581271451670726172 against the exact 1.68581271451670726681 from
`3 − 4/[3]_q`). It now builds over the exact surd `sqrt(Rational(Q_50_DIGIT_STR))`. Every value
quoted in §15 is unchanged to the digits quoted; the witness's trailing digits were wrong.
`κ_req` is 0.7500932688768238069 (was …238219).

## 16. Derivation attempt I for κ (`PREREGISTRATION_I_kappa_derivation.md`)

Producer `kappa_derivation_probe.py`, output `result_I.txt`, witness
`kappa-derivation.witness.json` (exact surd at the proton pin, 60 digits; and q = 1). 6/6.
Premise Π1 (labelled): the vector current is conserved, so the crossing forces an exchange
current in the magnetic channel only; the axial channel gets none.

**The preregistered route fails, as predicted.** The second-order Baker–Campbell–Hausdorff term
of the crossing's own logarithm, `E_L = ½Σ[L,[L,M_V]]`, `L = log(Ř⊗Ř)`, is dominated by the
`iπ` of the eigenvalue `−1/q`: `⟨E_L⟩ = −26.3189 = −8π²/3` already at q = 1 (prediction 1) and
`−26.106 ∓ 3.484i` at q₀, 297 times too large and of the wrong sign (prediction 2). The branch
sign changes only the imaginary part.

**A quantity reported in the preregistration, and a reading of it made after seeing it.** The
all-orders conjugation by each chiral crossing, `Σ⟨p|X M_V X⁻¹ − M_V|p⟩`, is branch-free and
equals 0.11738669057996615717 at q₀, the same value as P2b's `⟨E⟩` to every digit computed
(observed, not proved). It is 0 at q = 1, so the undeformed nucleon keeps −3/2. Read as κ = 1
(one full crossing, no free number), it gives `G_M = 1.80320`, `μ_p/μ_n = −1.45356`, which is
**0.43 %** smaller in magnitude than CODATA (the q-CG baseline is 2.26 % larger). κ = 1 is
33 % above the κ_req = 0.7501 that would close the row exactly.

Status: κ = 1 is a **reading, not a derivation**. "Dress the magnetic operator by one full
crossing" was not the preregistered rule (the BCH second order was), and premise Π1 is a
physics premise with no QOU proof. The `g_A` row is untouched (−0.51 %). Nothing is wired.
What would make it a derivation: a QOU statement that the conserved (vector) current must be
conjugated by exactly one crossing per strand pair while the axial current is not.

## 17. Crossing-rule attempt J (`PREREGISTRATION_J_crossing_rule.md`)

Producer `crossing_rule_probe.py`, output `result_J.txt`, witness `crossing-rule.witness.json`
(exact surd at the proton pin, 60 digits; and q = 1). 5/6: prediction 2 failed, recorded.
Premise (labelled): each channel's operator is dressed by the vertex of its own gauge boson.

**Axial half: holds, from existing results.** With the weak vertex taken as the chirality
grading `J = (s + s⁻¹)/[2]_q` (one-sided weak vertex audit, sorry-free Lean), dressing by
`J ⊗ J` on each crossing moves `⟨M_V⟩` by exactly 0 at q = 1 and at q₀. So **if** the weak
vertex is `J`, the axial current gets no crossing dressing. The "if" is not proved: the audit
shows `J` is the only non-letter one-sided flip, not that it is the W vertex.

**Vector half: fails.** With the photon's magnetic vertex `σ₀σ₁⁻¹ = Ř₁Ř₂⁻¹`:

| placement | shift at q = 1 | shift at q₀ | `μ_p/μ_n` |
|---|---|---|---|
| isospin only | −2 | −2 | breaks the classical limit (prediction 2 failed) |
| spin only | −2 | −2 | same |
| spin and isospin (chiral) | 0 | 0.224807 | −1.42267, **2.55 %** small in magnitude |

The one-factor placements move the q = 1 nucleon off −3/2, so they are excluded. The chiral
placement keeps the classical limit but overshoots: its shift is 2.55× the needed 0.08805
and 1.92× the one-full-crossing reading of §16 (which gave −0.43 %).

Status: the crossing rule is **not proved**. One half (axial untouched) follows from the weak
vertex being `J`, which is itself an open identification. The other half (vector dressed by
exactly one crossing) has no derivation; the photon's own vertex gives a different, worse
number. Nothing is wired.

## 18. The crossing rule: what is proved (Lean, 2026-12-23)

`QOU/StandardModel/CrossingDressing.lean`, over an arbitrary commutative ring, sorry-free. No
measured value enters; no number moves.

- **The equality seen in §16 is a theorem.** `X + X⁻¹` acts on the proton state as the scalar
  `q² + q⁻²`, for either crossing. This forces `⟨[X,[X,M]]⟩` to be the sum of the shifts of `⟨M⟩`
  by the two opposite crossings, for every operator `M`. On `M_V` the two shifts are equal, so
  P2b's `⟨E⟩` with κ = 1 is the full crossing, with no term of higher order.
- **Closed form.** `⟨M_V⟩ = 3 − 4/[3]`. The first crossing adds `4h²q⁻²/[3]`, the second
  `4h²q²/[3]`, so both together add `4h²(q² + q⁻²)/[3]`, which is 0.11739 at the proton pin, as in
  §16, and 0 at q = 1.
- **The rule itself does not follow from the operators.** The axial and the isovector magnetic
  operators of the three strands are proportional. Every linear dressing therefore moves both in the
  same proportion, so none can move the magnetic one and leave the axial one in place. The rule
  "dress the vector current once, the axial current not at all" must be put in as a property of the
  current. This closes every route that starts from a dressing of the three-strand one-body operator,
  including the vertices of §17.

What is left open: two operators that differ before dressing, for instance through a two-body or a
time component. That is a change of the definition of the currents, not a proof of the rule.
