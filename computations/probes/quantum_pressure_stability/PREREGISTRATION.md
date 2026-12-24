# Preregistration: stability of results under the quantum-pressure term (issue #11300)

Written 2026-12-04 ~14:50Z, before `quantum_pressure_stability_probe.py` computed anything.
Owner hypothesis (2026-12-04): results should be stable with respect to the quantum pressure,
except maybe at q = 1.

## Literature first

- Madelung 1927 (`madelung1927`), Bohm 1952 (`bohm1952`): Q = −(ħ²/2m) Δ√ρ/√ρ. It scales as ħ²
  and vanishes in the classical limit ħ → 0. In a stationary state the quantum force −∇Q
  cancels the force of the potential (Bohm balance).
- Thomas–Fermi limit of the Gross–Pitaevskii equation (Dalfovo, Giorgini, Pitaevskii,
  Stringari, RMP 71 (1999) 463, cond-mat/9806038): dropping the quantum-pressure term is exact
  in the bulk to leading order in (a_ho/R); it matters only in a surface layer of width the
  healing length, and for vortex cores.
- von Weizsäcker 1935 (`weizsacker1935`), Kirzhnits: the gradient (quantum-pressure) correction
  to Thomas–Fermi kinetic energy is a **surface** term; in the liquid-drop picture it feeds the
  surface energy, not the volume or asymmetry coefficients.
- Fermi degeneracy pressure (P ∝ ħ² n^{5/3}/m) is a **bulk equation-of-state** term, not the
  gradient quantum pressure. The two are both "kinetic" and both ∝ ħ²/m, and are routinely
  conflated. This audit keeps them separate.
- Virial / scale argument for the Coulomb problem: under ħ²/(2m) ↦ λ·ħ²/(2m) every level
  scales by 1/λ, so level **ratios** are independent of the kinetic coefficient; only the
  energy unit moves.

## Objects audited (found by grep, 2026-12-04, main `1c237ab87`)

| id | object | where |
|---|---|---|
| O1 | localisation stiffness τ in E(s) = K/s² − κ/s, K = τ(L²+M²+1) | `prop:rydberg-scale-balance` |
| O2 | discrete quantum pressure Q_A = −Σκ(a_B/a_A − 1), bulk value on Rep U_q(sl₂) | `prop:discrete-quantum-pressure` |
| O3 | intra-level quantum force on the Hecke tower | `prop:tower-quantum-pressure` |
| O4 | Madelung pressure −½ħ_q² Δ√ρ/√ρ, Nelson ν_q = ħ_q/2 | `rem:madelung-fluid`, `DECNavierStokes.lean` |
| O5 | Fermi-gas kinetic coefficient a_kin = ε_F/3 (degeneracy, not gradient) | PR #11262 probe, `pauli_ladder_probe.py` |
| O6 | production scorecard (mass table, binding, R∞, α, Q_β) | `ACCURACY.md`, `mass_table_comprehensive.py` |

## Predictions (made before computing)

- **S1 (O1).** Under τ ↦ λτ every ratio E_n/E_m is unchanged exactly (symbolic), and the
  absolute level E_n moves as 1/λ. With τ tied to the calibration (τ = ħ²/(2m_e), m_e = CAL-1)
  no scorecard row moves, because the R∞ rows are computed from α and m_e directly. In q-form
  (τ_e W_e = 1/(2q²), from PR #11298) the dependence on τ is a calibration identity, not a
  physics input. Expect: **stable** (ratios exact, absolute scale absorbed in CAL-1).
- **S2 (O2).** Q is invariant under a ↦ c·a (proved). Bulk value −(q^{1/2} − q^{−1/2})² = −q·ħ_q²
  vanishes at q = 1 to order (q−1)², and is −0.0109 at q₀. Scaling κ by λ scales Q and its
  gradient by λ; bulk gradient stays 0 for every λ and every q. Expect: the **only nonzero
  quantum force is at the boundary object V₀**, value 1 for every q (so it does **not** vanish
  at q = 1).
- **S3 (O3).** Intra-level force = difference of up-degrees, an integer independent of q and of
  the Markov parameter (proved). Expect: **stable** in q, including q = 1.
- **S4 (O4).** The Madelung term carries ħ_q² and vanishes at q = 1. Expect: q-NS results stated
  with ν_q are q-dependent through ħ_q, so the term matters at q₀ and switches off at q = 1 —
  the **opposite** placement from the owner's hypothesis. Report as a finding, not a defect.
- **S5 (O5).** Scan a_kin ↦ λ·a_kin, λ ∈ {0, 0.5, 1, 1.5, 2}, on the #11262 frame (missing
  isobar curvature, all bands; Q_β⁻ median, 1009 set). Expect **not stable**: missing curvature
  falls roughly linearly, 8.30 at λ = 0 to ≈ 0.28 at λ = 1 and negative past 1; Q_β⁻ median
  moves by tens of percent. No ħ appears (ħc cancels via λ̄_π), so q → 1 does nothing to it.
- **S6 (O6).** No production scorecard row contains a gradient quantum-pressure or kinetic
  term (grep). Expect: **0 rows move** under any of the variations.

Not done here: wiring anything; fitting λ; any change to production numbers.
