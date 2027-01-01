---
# qou-y3bm
$schema: bean/1.0.0
title: 'OPEN DERIVATION: the E_0 tower sum 1/(1-hbar_q^2) is canonical by ruling but never derived'
status: todo
type: task
priority: normal
created_at: 2026-09-12T19:04:21Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-avg3
targets:
    - 'prop:brane-tower-q-laplacian-decay'
    - 'prop:delta-max-uniform-bound'
    - 'prop:jet-tower-convergence'
    - 'rem:energy-scale-planck'
    - 'rem:beta-decay-energy-scale'
    - 'def:frobenius-dual-h3'
---

**What is wrong.** `E₀`, the Q_β energy scale, had **two live forms** in
`computations/qbeta/`, differing by `1/(1 − ℏ_q²) = 1.00991452` (**+0.9915 %**),
with no signal at either call site:

| form | value | where |
|---|---|---|
| order-zero `m_e/(q(q−1))` | 4.18598136 MeV | most call sites, incl. the dashboard |
| tower-summed `… /(1 − ℏ_q²)` | 4.22748336 MeV | `qbeta_bar_branch_refuted_probe.py:88`, annotated *"tower-summed, as ruled"* |

**Unified 2026-09-12 on owner instruction** in
[`computations/qbeta/qbeta_e0.py`](../computations/qbeta/qbeta_e0.py):
`canonical()` = `tower_summed()`, per the 2026-09-03 full-tower ruling
(*"should make use of the full tower even though what is observable is only
order zero"*). `order_zero()` is kept, named for what it is, so historical
figures stay reproducible. The dashboard routes through it.

**🛑 WHAT REMAINS OPEN — and it is the whole bean.** That the tower sum **is**
the geometric series `Σ_{k≥0} ℏ_q^{2k} = 1/(1 − ℏ_q²)` is taken from that one
precedent's annotation. **I did not find a derivation in the corpus and did not
construct one** — inventing a series to justify a factor already in use is
exactly the laundering AGENTS.md forbids. So `tower_summed` is canonical **by
ruling** and open **by proof**.

**What would close it:** derive the tower sum from the Hecke-tower structure —
which orders in `q` contribute, why the ratio is `ℏ_q²` rather than `ℏ_q` or
`h²`, and whether it terminates (the Habiro-ring element terminates at `M = 8`,
which is *not* a geometric series, so the two pictures need reconciling). Until
then, **say "assumed" wherever `E₀`'s tower factor is quoted.**

**Scale, so this is not mistaken for the Q_β problem.** `E₀` moves the row
**0.9915 %**. The convention-D functional moves it **257×** base-to-base. Two
different orders of magnitude; fixing `E₀` does not address the gap.

**Remaining call sites to route through the module** (not done — each needs
checking that it is not deliberately order-zero):
`qbeta_admissible_functionals_bracket_probe.py:164`,
`qbeta_counit_substrate_consistency.py:86`,
`qbeta_habiro_f_from_shape_collapse.py`, `qbeta_markov_trace_steps_4_5.py`.

**A guard fired during this unification and the lesson is worth keeping.**
Routing the dashboard onto the tower `E₀` **silently reverted the whole Q_β row**
to the retired `z = 1` cell: the re-score calibrates against a witness cell
computed at *order-zero* `E₀`, so the +0.99 % shift broke the comparison and the
producer correctly refused to publish. The guard worked; the calibration was
asking the wrong question (it conflated "is my trace right?" with "which `E₀` is
canonical?"). Fixed by calibrating the trace at the `E₀` the cell used, then
publishing at the canonical `E₀` — **one check per claim**. The failure mode was
a *silent revert*, not an error.

Full analysis: `docs/audits/2026-09-12-zd-gap-anatomy-and-three-undone-migrations.md` §5(c), §6.


## 2026-09-12 — DERIVED, modulo one hypothesis now isolated in Lean. Closing.

**The series is not assumed.** Corpus-grep found two propositions nobody had
connected:

- **`prop:brane-tower-q-laplacian-decay`** writes the tower as
  `Σ_n ℏ_q^{2n}·Δ^{(n)}(ρ)`. The `ℏ_q^{2n}` is the tower's own **grading** — the
  bound in that proof is a *separate* factor `Cⁿq^{2nk}` on `Δ^{(n)}`.
- **`prop:delta-max-uniform-bound`** gives `|Δ^{(n)}| ≤ Δ_max`
  **independent of the jet level `n`**.

Together they give `1/(1−ℏ_q²)`. Formalised in
[`QOU/QBeta/TowerGeometricSum.lean`](../content/quantum-observable-universe/lean/QOU/QBeta/TowerGeometricSum.lean),
four sorry-free theorems, `lean`-direct exit 0, axioms
`[propext, Classical.choice, Quot.sound]`:

| theorem | content |
|---|---|
| `hbarQ_sq_lt_one` | ratio in `[0,1)` for `q>1` ⇒ converges (`ℏ_q² ≈ 0.0098` at the pin) |
| `towerSum_of_const` | `Δ^{(n)}` level-independent ⇒ tower is **exactly** `Δ/(1−ℏ_q²)` |
| `towerSum_le_of_uniform_bound` | uniform bound only ⇒ bounds the **magnitude**, termwise |
| `uniform_bound_not_const` | the gap as a statement, not a comment |

**The remaining hypothesis, stated precisely:** `delta_max_uniform_bound` proves
a bound uniform in `n`, **not** that `Δ^{(n)}` is *constant* in `n`. So
`E₀/(1−ℏ_q²)` is the tower **at saturation** and a magnitude bound otherwise.
That is a far smaller and sharper gap than "assumed", which is what this bean
asked for, so it closes here. **A successor bean should prove `Δ^{(n)}`
level-independence or compute its `n`-dependence** — that is new work, not this
bean's.

**Two traps recorded in the Lean file:**
1. The decay proof's ratio is `ℏ_q²·C·q²` with `C = ℏ_q/((q−q⁻¹)²L_q²)`, and
   **`L_q` is the q-deformed filament length — a free geometric scale.** It sits
   in the *bound* on `Δ^{(n)}`, not the grading, so it does not contaminate
   `towerSum_of_const`. Deriving the ratio *as* `ℏ_q²Cq²` **would** smuggle in a
   choice of `L_q` — a hidden parameter. Do not do that.
2. `computations/_deprecated/jet_level_geometric_series.py` attributes the
   `ℏ_q^{2n}` damping to `delta-max-uniform-bound`, which explicitly says its
   bound is *independent of n*. That misattribution is why the series looked
   undeserved. Its real home is the brane-tower decay.

PR #7235, commit `a56364abc24`.


## 2026-09-12 (later) — 🛑 the isolated hypothesis is FALSE. The factor pins `L_q = √ℏ_q`, a free scale.

Reopened in substance, though the bean's own task (derive-or-record) is done.
Lean: `towerSum_iterated`, `towerSum_iterated_eq_simple_iff`,
`leadingMode_lam_eq_one_iff` — sorry-free, `lean`-direct exit 0. Probe:
`qbeta_e0_tower_lq_dependence_probe.py` (6/6).

**`Δ^{(n)}` is NOT level-independent, and the corpus said so.**
`brane-tower-q-laplacian-decay-proof.md` Step 3 is an **equality**:
`|⟨e_k, Δ^{(n)} e_k⟩| = (λ_k^{(q)})^n` with `λ_k = [k]_q²ℏ_q/L_q²`. So `Δ^{(n)}` is
the **n-th iterate of the q-Laplacian**. `towerSum_of_const` is a true theorem
whose hypothesis this object does not satisfy — which is what isolating it was for.

**The true sum is `1/(1 − ℏ_q²λ_k)`**, equal to the implemented `1/(1 − ℏ_q²)`
**iff `λ_k = 1`**, which at the leading mode (`[1]_q = 1`) pins
**`L_q = √ℏ_q = 0.314772482985`**.

| `L_q` | `λ₁` | tower factor | `E₀` (MeV) | vs implemented |
|---|---|---|---|---|
| **`√ℏ_q` — implemented** | **1.0** | **1.00991452** | **4.22748336** | — |
| `1` (Kelvin `L_q = L`) | 0.09908172 | 1.00097365 | 4.19005705 | **−0.8853 %** |
| `ℏ_q` | 10.0926795 | 1.10997858 | 4.64634966 | **+9.908 %** |
| `h = q − 1/q` | 2.26699408 | 1.02276209 | 4.28126303 | **+1.272 %** |

**The choice of `L_q` is not a detail — it IS the effect**: widest departure
**9.908 %** against a total tower correction of **0.9915 %**. Convergence is fine
(threshold `L_q ≤ √(ℏ_q³) = 0.0311882`); the **value** is the question.

**🛑 So `qbeta_e0.tower_summed` carries a hidden parameter — now named.** And the
tempting move is forbidden: adopting `L_q = √ℏ_q` *because it reproduces the
current `E₀`* is selection-against-the-target, one level up from the cell-ranking
case. `qbeta_e0` is untouched.

**SUCCESSOR: an owner modelling call** — is `√ℏ_q` the right q-deformed filament
length? `L_q` is free in the corpus (`discrete-vortex-spectrum` calls it "the
q-deformed filament length"; the Kelvin derivation takes `L_q = L`, the period).
Audit doc §6c.


## 2026-11-20T14:39:28Z W13 — owner asked "if derived+proved, update compute; if not, work on it"

REOPENED (rule 13a: the open premise is unclosed). Tower E0 is canonical BY RULING (2026-09-12, 2026-11-20) but the series is conditional: towerSum_of_const assumes a level-independent residual; the decay proof gives lambda^n, equal only at lambda_1 = 1 (L_q = sqrt(hbar_q)), argued in TowerGeometricSum.lean prose only; the uniform bound is a structure field (DeltaMaxUniformBound.lean:93 projects b.per_level_bound). Still on order-zero E0: two_term_qed_isotope_and_nucleon_compute.py:166 (b_pp/pn/nn, b_sym, c_em at 415-506), qbeta/qbeta_counit_substrate_consistency.py:110. Open: prove lambda_1 = 1 or derive L_q.


W13 progress (PR #8580): the prose argument "Delta_q z^k = -[k]_q^2 z^k, no length occurs" is now a sorry-free theorem (TowerFibreLaplacian.lean, generic Field). lambda_1 = 1 reduces to ONE placement premise (P): the E0 tower residual is the iterate of the FIBRE operator, not its archimedean image [k]_q^2 hbar_q/L_q^2. Still open: (P); that E0s residual is this iterate at all (second Delta^(n) definition, free - atom binding); the uniform bound (structure field per_level_bound). Stays todo.

W13 (2026-11-20, after #8580 merged): the premise is TWO steps, not one.
1. Ratio: lambda_1 = 1. #8580 proves the fibre operator has [1]_q^2 = 1; open is placement (P), fibre iterate vs archimedean image.
2. Amplitude (newly isolated): qbeta_e0.tower_summed = Sum_{k>=0} hbar_q^{2k} * E0^(0), i.e. every level contributes E0^(0) itself (k=0 included, weight 1). prop:jet-tower-convergence instead writes m = m^(0) + Sum_{n>=1} hbar_q^{2n} Delta^(n) with Delta^(n) = m^(n)(free) - m^(n)(atom), a BINDING DIFFERENCE. E0 is a single energy scale, not a free-minus-atom difference, so "Delta^(n) for E0" has no definition in the corpus. tower_summed needs Delta^(n) * (mode amplitude) = E0^(0) for every n; that is a definition of E0^(n), not a lemma, and nothing in the corpus supplies it.
So y3bm cannot be closed by proof until E0^(n) is DEFINED. Options for the owner: (a) define E0^(n) as the level-n jet prolongation of the order-zero formula m_e/(q(q-1)) and derive its level dependence; (b) keep tower_summed canonical by ruling, scoped as such (current state); (c) revert to order-zero. Stays todo.

W13 (2026-11-20, owner chose option (a) "define + derive E0^(n)"). Measured before building:
- E0^(0) = m_e/(q(q-1)) is itself NOT derived from a categorical object. It is a dimensional ansatz in remarks only: rem:energy-scale-planck (nuclear-interactions/energy-scale-planck.md:5-15, "rest energy per Planck time") interpreting rem:beta-decay-energy-scale; Lean QOU.Interactions.QBetaEnergyScale.E0 (qbeta_energy_scale.lean:64) and hadronicScaleE0 (NucleonWeightSpaceTwoTerm.lean:682) are bare defs. So there is no categorical E0 object to jet-prolong; a "derived" E0^(n) needs E0^(0) derived first.
- m^(n) (the level-n mass the jet-tower sums differences of) is never defined anywhere.
- Inconsistency: jet-tower-uniform-delta-max.md:9 says the measured Delta^(n) decays by exactly hbar_q^2 per level, which would make the tower Sum hbar^{4n} — contradicting lambda_1 = 1.
- Existing cumulative E0^(N) = E0^(0) Sum_{k<=N} hbar^{2k} (q_beta_form_a_n1_extension.py:29-50) is the same assumption truncated.
- Sibling bean qou-mc6a (needs-owner): L_q choice moves E0 by -0.885% .. +9.9%.
Next honest step for (a): derive E0^(0) itself (from the counit / Markov trace / archimedean functor) before any level-n definition. Stays todo.

W13 (PR #8608): E0^(0) now has a structural reading, proved: E0/m_e = sum over one-generator words containing a reduction (outside GS normal forms {1,sigma}) of q^-length = c_q - q^-1. No parameter; a reading, not a categorical derivation. Negatives (scope a, proved): two-generator series diverges at q0; level grading by leading-ideal powers gives 1/(1-q^-2) ~5.31, not the tower 1/(1-hbar^2) ~1.0099 (equal only at q=2). Next: find a level grading on the reduction words with ratio hbar_q^2 = (1-q^-1)^2, or show none exists among natural gradings. Stays todo.

W13 (PR #8648): tower total IS a positive word count, E0^tower/m_e = sum_k (1-2^-k) q^-k, and 1/(1-hbar^2) = q^2 chi_q (chi_q = 1/(2q-1), the q-Lyapunov exponent). But the n=1 jet level t^2 - t^3 has a negative coefficient: jet levels are not positive word subsets. Open next: derive the exact q-independent 1/2 (two equally weighted channels per letter?) from the Hecke structure, or show the level reading needs signs. Stays todo.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-avtq`: no parent (fell into roadmap Miscellaneous). No change to this bean's scope or status.

2026-12-03 (issue #11048, PR #11050): the q-heat equation is dissipative (PR #11039), so the all-plus series has the sign that rules out. Dissipative readings A=(1+2x)/(1+x) (+0.972 %) and B=1/(1+x) (−0.972 %), Lean QOU.Nuclear.TowerDissipativeReadings. Owner card ~17:34Z: "Keep the ruled 1/(1−x)". Neither reading adopted; owner: "Keep the other Tower as back up", so A and B stay as labelled backups; the conflict is recorded, the series stays canonical by ruling and open by proof. Stays todo.

2026-12-05 (M4, PRs #11633, #11668): DERIVED given one reading of the full-tower ruling. Lean QOU/Nuclear/TowerFactorStructure.lean + TowerGeneratorUniqueness.lean (sorry-free). The corpus Frobenius dual (def:frobenius-dual-h3) gives <K^v,K> = sum c_j^2, so a jet-up step with coefficient hbar^n weighs hbar^(2n), all plus. A series has every jet level = 1 iff it inverts (1 - step) (unitTower_iff), so the only element with a full unit tower is q = 1/(1-hbar_q), and the step is forced to hbar_q (step_forced). Hence 1/(1-hbar_q^2) = q^2/(2q-1), universal (belongs to the aether parameter, not the electron word; the class mass [4]/q^3 is a degree-6 polynomial in hbar and terminates = the Habiro/terminating picture). Remaining reading: 'full tower' = every level populated with unit weight. Owner review on #11633; status left to owner.


**2026-12-13 (thread "Close neutron second-order gap via hook", PR #14133, audit docs/audits/2026-12-13-np-hook-projection.md parts 4-5).** Read the tower as levels: level n = the core on 3+n strands, T = sum w_n x^n, x = hbar_q^2.
- The Markov conditional expectation DERIVES w_n = 1, i.e. the wired 1/(1-hbar_q^2), under convention D (Markov property). So the series in this bean is the Markov answer once the level reading is granted.
- The n-p cell would need w_1 ~ 2.40 (comparison only, F_need = 1.013512). Natural counts: one-flip 4/3 (-1.01 %), Bratteli paths from (2,1) in the two-row lattice 2 (-0.355 %), [2]^n 2.011 (-0.334 %), TL dims 14/5 (+0.47 %), Hecke dims 4 (+1.73 %). 0 hits in 42 cells.
- Discriminator: only the exploratory charge-symmetric 3H/3He pair resolves a 1.5 % factor; it counts mildly against 14/5 (sum |err| 2.27 % -> 4.01 %).
- Open: a non-Markov functional on the tower whose level weight is derived, not chosen. None is adopted.


**2026-12-13 later (PR #14153).** Literature first: Habiro-type cyclotomic towers keep w_1 = 1 (level-1 factor is exactly hbar_q^2), excluded by order. Habiro 2008 eq. (6.2) level weights [n+i+1 choose 2i+1]/[n+1]: n=1 -1.825 %, n=3 +0.203 % (closest of all readings; premises underived), 0 hits.
