# Red team E — archimedean evaluation at q₀, Q_β, E₀, log binding law, mass formula, q₀ pin, dashboard constants

Auditor: subagent rt-E, 2026-12-04. Read-only: no repo file edited, nothing committed.
Tree: `/home/user/qou`, working copy (not a git checkout here, so no commit sha can be quoted).
Lean status below comes from `grep -w sorry` on the named file and a check that the theorem
name exists. No lean-direct run was done (**unverified** at the compiler level).

Literature: the `ln` form is the classical Cauchy functional equation (continuous additive ⇒
`c·log`, Aczél). The Markov trace at `z` is Jones–Ocneanu; held in `library/` as
`arxiv-0911.4494v2`. I found no literature counterpart for `E₀ = m_e·c_q²·ℏ_q`, and no
"q-Planck" source in `library/INDEX.md`.

Scored chain (dashboard `computations/per_observable_100x_status.py` →
`per-observable-100x-status.witness.json`, q0Anchor proton):

`q₀` (proton identity) → `z_D = q³/(q²+1)` → `ε_flavour(V³) = (q²−1)P(q)/(q⁴(q²+1)³)` →
`× E₀_tower = m_e/(q(q−1))/(1−ℏ_q²)` → `Q_β = 0.325434 MeV` (−58.40 %), zero c_k rungs →
`m_n = m_p + Q_β + m_e`, then `Δ_pn`.

## (1) Item table

| # | Item | Classification | Evidence | What would close it | In a day? |
|---|---|---|---|---|---|
| 1 | `m_e` (MeV unit) | CALIBRATION (CAL-1) | `qou_substrate.constants.M_E_MEV`. The value passes through `float` and then `mpf(str(...))` in `qbeta_e0._inputs` and `_m_mu_pred_at`. The decimal round-trips exactly today, but the path breaks the NO-FLOAT64 rule; `M_E_MEV_STR` exists and is not used. | Read `M_E_MEV_STR`. | Yes |
| 2 | q₀ pin: `m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12`, `F_Bor = \|tr_M(β_Bor)\|·[3]_q!/q³` | RULED-NOT-DERIVED (the identity) + CALIBRATION (the CODATA m_p/m_e number) | `constants._solve_q_proton_f64` and `q_at`. ACCURACY.md: "carries the integer 12 and the factor 2 as structural readings, not derivations (#8967, #8809)". Owner 2026-11-28: "working proton pin… muon (on hold, until rederivation)". | Derive the factor 2, the `−12` and the `[3]_q!/q³` normalisation, or label q₀ as pinned through an asserted identity. | No |
| 3 | CAL-2 identity: AGENTS says CAL-2 is 𝔇_β with proxy m_μ/m_e; ACCURACY says "calibration input 2 = m_p/m_e" | ASSERTED (inconsistent bookkeeping) | ACCURACY §intro vs AGENTS cheat-sheet. The proton pin is not "the same datum, more precise". It runs through a different formula (item 2), so its structure enters q₀. | Owner ruling on which datum CAL-2 is in compute. | Yes (a card) |
| 4 | `m_μ/m_e = Vol(4₁)/ℏ_q²`, `ℏ_q = 1 − q⁻¹` | RULED-NOT-DERIVED | ACCURACY: "ruled a calibration (#9952)"; the dashboard scores it as a "validation" prediction (970.2×). The same relation is called a calibration in one place and a prediction in the other. Pin on hold. | Derive ρ(4₁)=1 and the `1/ℏ_q²` mass formula, or stop scoring it. | No |
| 5 | `Vol(4₁) = 2·Cl₂(π/3)` | DERIVED (exact constant) | `vol_4_1_at(70)`, mpmath. | — | — |
| 6 | `z_D = q³/(q²+1)` | RULED-NOT-DERIVED, with a sorry-free admissibility lemma | Owner 2026-09-08 (D7). `ConventionDAdmissibleRoots.lean` (0 sorry) shows z_D and z=q are the admissible roots. It does not choose between them. | — (the choice between z_D and q is the ruling) | — |
| 7 | Element `V³ = (σ₀σ₁⁻¹)³` for both nucleons | CONDITIONAL (C2, a class) + SELECTION | `NucleonElementsAreGammaGammaBase` has no instance. Selection is "unique ≤10 crossings", a Python enumeration and not a proof (ruling 2026-11-21). Reading-3 PSD is provisional. | A Lean uniqueness proof, unbounded. | No |
| 8 | `ε` = T³ weight split, global `[2]³` normalisation (C1) | CONDITIONAL (C1 class, no instance) | `DecayFunctionalIsWeightTrace`. `epsFlavour_V3_eq` is sorry-free (the closed form is exact). ACCURACY puts the ×2.404 gap "in the C1 trace normalisation". | Derive the functional. | No |
| 9 | `Q_β = \|ε\|·E₀` (C3, linear map) | CONDITIONAL, near-degenerate | `class DecayEnergyScale (E₀ Qβ ε) where qbeta_eq : Qβ = \|ε\|*E₀`. The class field is the conclusion; `qbeta_eq_of_conjectures` only rewrites, the §3b-cond item-5 pattern. The class also leaves E₀ free, so E₀'s value is not in Lean at all. It contradicts the owner's working conjecture of 2026-11-21: "Q_beta I don't think is a linear map". | Split C3 into hypotheses, or record the contradiction. | Recording it: yes |
| 10 | `E₀ = m_e·c_q²·ℏ_q = m_e/(q(q−1))` | ASSUMED (presented as DERIVED) | Lives only in `rem:energy-scale-planck`, a remark with no Lean. Owner 2026-11-22: "E₀ … is one candidate scale … not yet derived as that map". Yet the remark says "derived" and `qbeta_e0_is_derived_probe.py` says "E_0 is NOT a calibration — it is derived". | A Lean or symbolic derivation of the 𝔈→MeV map from CAL-1/2/3. | No |
| 11 | Tower factor `1/(1−ℏ_q²)` (+0.9915 %) | RULED-NOT-DERIVED | `qbeta_e0.TOWER_FACTOR_DOC` says it was taken from one probe's annotation "as ruled". Bean `qou-y3bm` (todo). Owner 2026-12-03 "Keep the ruled 1/(1−x)" despite a conflict with the dissipative q-heat sign (#11039). | Derive the series (`qou-y3bm`). | No |
| 12 | `ln` in `B = E₀·ln(tr_free/tr_atom)` | DERIVED given a hypothesis | `LogFormUniqueness.eq_mul_log_of_mul_add` (0 sorry). Additivity over products of traces is a hypothesis, and the theorem leaves `c` free. | — | — |
| 13 | Scale `c` of every log-of-trace energy | RULED-NOT-DERIVED, internally inconsistent | Binding uses `c = E₀_tower` (owner 2026-11-25, "A ruled tower"). The 9-strand Q_β uses `c = m_e/(−ln τ_e)` (`cal1_unique`, wired 2026-11-27 and 2026-12-03). That is 0.3305·E₀, so the same scorecard uses two different per-nat units. `cal1_unique` itself assumes `Φ(τ_e) = m_e` (`hcal`) and that σ₁σ₂σ₁ is the electron. | Owner ruling: one log unit. | Yes (a card) |
| 14 | Two-term Lagrangian trace | RULED-NOT-DERIVED (zero effect) | Owner chose "covariant all-pairs connected" from five options. On V³ it adds exactly 0 (`deltaT_allPairs_connected_eq_zero`, 0 sorry), so the "two-term" score equals the one-term score. The raw all-pairs option would give −0.0565 MeV. | — | — |
| 15 | c_k ladder | TRUNCATED at N=0 (zero rungs); ladder shape ASSUMED | No D-frame ladder exists (`qou-cds1`, `qou-pdix`, `qou-iagg`, all todo). The C-cache still emits `float(...)` ppb fields (unscored). | `qou-cds1` | No |
| 16 | "F_required ≈ 2.40 > 1 ⇒ ladder cannot close" | DERIVED only inside the ansatz (scope a) | `LadderFactorBound.ladder_lt_of_rungs` assumes the form `cos(α−u/2)(1−u²)·Π` with each rung in (0,1]. A positive c_k, or a different N2 form (`N2_factor` is a bare def), is not excluded. | State the scope wherever the "excluded" claim is quoted. | Yes |
| 17 | `u = b·ℏ_q²`, `b` | ASSERTED (C-frame) | `qbeta_ck_cache.py:83-84`. | — | — |
| 18 | Weyl-balanced row `Λ = 8·G_q^sinh·m_e` (−988 ppm) | SELECTION, labelled Conditional | `class WeylBalancedFiniteQDilogScale … scale_eq : Λ = 8 * Gq_sinh * me`: the class is the formula itself. The 8 is the same "8G" the backup row says was "selected among corpus scales… no principle forces it" (#10846). The normalisation arm was picked among three. | Relabel Selected. | Yes |
| 19 | Colour-fidelity binding unit = measured `Q_β(n)` | CALIBRATION (CAL-2 modulus) | Owner 2026-11-30. Admissible, but Q_β is then an input in one row and a scored prediction in another. | Note the circularity. | Yes |
| 20 | Dashboard literals | Mostly prose. Two real ones: `_M_MU_MEV_ERR = mpf("0.0000023")` is hand-typed, and `_M_MU_MEV = M_E_MEV * M_MU_OVER_M_E` is a float64 product (comparison target only). | `per_observable_100x_status.py:84-85` | Read both from the CODATA table as strings. | Yes |
| 21 | Q_β row labels | Mislabel | `role: "derived (CAL-1+CAL-2)"`. The source text opens with "Q_N2 from qbeta-ck-cache (deepest DERIVED-tier rung). c_2 = -1 PROVED", which is stale: c₂ is "structural, not proved" per AGENTS, and the scored value is not Q_N2. The text later says CONDITIONAL. | Fix the role and the preamble. | Yes |
| 22 | Output precision | TRUNCATED, justified | 70 dps compute, 60 dps output; `compute_truncation_ppb 3.07e-51`. | — | — |

## (2) Three most serious gaps, ranked

1. **E₀ has no derivation, and three places call it derived.** E₀ enters every MeV figure in
   this segment: Q_β, m_n, Δ_pn and all log-law bindings.
   - The form `m_e c_q² ℏ_q` is a remark-level reading. The owner ruled on 2026-11-22 that it
     is not derived.
   - The tower factor is open by proof (`qou-y3bm`).
   - C3 leaves E₀ free.
   - On top of that, the corpus uses two inconsistent per-nat units for log energies: E₀ for
     binding, `m_e/(−ln τ_e)` for the 9-strand Q_β.
2. **The q₀ pin depends on an asserted identity.** The factor 2, the `−12` and the
   `F_Bor = |tr_M|·[3]_q!/q³` are not CAL-1/2/3. They are structure inside the calibration
   equation, so every row inherits unproved content through q₀ while being labelled
   "calibration". The CAL-2 definition (AGENTS) and the compute anchor (ACCURACY) disagree.
3. **Conjecture classes carry their own conclusions.**
   - C3 (`Qβ = |ε|·E₀`) and `WeylBalancedFiniteQDilogScale` (`Λ = 8·G·m_e`) are single-field
     classes whose field is the scored formula.
   - The Weyl-balanced row (−988 ppm) is shown as Conditional. It reuses the 8× scale that the
     neighbouring row labels as selected. It should be labelled Selected.

## (3) Claimed derived but not

- `rem:energy-scale-planck`: "E₀ is derived from CAL-1 and CAL-2 alone". Contradicted by the
  2026-11-22 ruling.
- `qbeta_e0_is_derived_probe.py`: "E_0 is NOT a calibration — it is derived".
- Dashboard Q_β row: `role "derived (CAL-1+CAL-2)"`, and "c_2 = -1 PROVED" in its source text.
- AGENTS "the F_required table": "no value of α unblocks… excluded". This holds only inside the
  negative-rung `cos·(1−u²)` ansatz.
- Ruling 2026-11-20: "Q_β is derived algebraically from γγ pair production". The value rests on
  C1–C3, which have no instances, and the element selection is a Python enumeration up to 10
  crossings.
