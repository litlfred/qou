# Preregistration: which vacuum does a double-pole mechanism force? (2026-12-07, bean qou-kpja)

Written before any number of this probe was computed. Scope (a) for the numbers, scope (b) for the
Lean (`QOU/MassTheory/MTower/ProtonSecondFunctional.lean`). Nothing is wired, no content block
changes, no Conditional row is added.

**Seen before this file (not predictions).** From the 2026-12-06 term-derivation search
(`computations/probes/proton_twelve_term/probe.out.txt`): at the muon pin `q_μ` (CAL-2,
`m_μ/m_e = Vol(4₁)/ħ_q²`), `c = 12` gives `m_p/m_e` off by −243.86 ppb, and the constant that makes
`m_p/m_e` exact there is `c_need = 11.99955223542`. The slot `q⁻³[3]_q!` (no `|tr_M|`) gives
+1 660 213 ppb. These are recorded so they are not mistaken for outcomes.

**Identity.** `m_p/m_e = 2 Vol(4₁) F_Bor(q)/ħ_q² − c`, `F_Bor = |tr_M(β_Bor)|[3]_q!/q³`,
`F_Bor(1) = 6`, production `c = 12 = 2F_Bor(1)`.

**Arms: the vacuum each double-pole mechanism forces (no free parameter in any arm).**

- **V_E, electron vacuum (vacuum form S in the lepton slot).** `m_p = 2F_Bor(q)(m_μ − m_e)`:
  each of the `2F_Bor` muon units carries its own electron vacuum. Forced `c = 2F_Bor(q)`.
- **V_J, empty-word vacuum of the pointed-word resolvent.** `1/ħ_q² = Σ_{n≥0}(n+1)q⁻ⁿ`; the
  pole term `2 Vol F_Bor(q)·Σ(n+1)q⁻ⁿ` with its empty word (`n = 0`) removed. Forced
  `c = 2 Vol(4₁) F_Bor(q)` (at `q = 1`: `12 Vol(4₁)`).
- **V_K, ħ-derivative (Kashaev energy reading).** `m = −∂_ħ S`, `S` the log of a partition
  function; an ħ-independent vacuum subtraction in `S` is killed by the derivative. Forced `c = 0`.
- **V_P, paired (Frobenius / product) reading.** `(m₁ − v₁)(m₂ − v₂)/m_e`: the constant is
  `v₁v₂/m_e`, but the ruled tower fixes no `v_i` for this reading. Not scored (no forced value);
  reported as undetermined.

**Test.** mpmath, precision set through `qou_substrate.precision.set_compute_dps(60)`, at the
muon pin `q_μ = 1/(1 − sqrt(Vol/(m_μ/m_e)))` with CODATA 2022 `m_μ/m_e = 206.7682827`,
`m_p/m_e = 1836.152673426`. Report for each scored arm the forced `c`, its value at `q = 1`, and
the relative error of `m_p/m_e` in ppb.

**Pass (per arm).** `|relative error| ≤ 243.86 ppb`, i.e. no worse than the selected 12 at the
same pin. **Prediction:** all three scored arms fail. V_E by about `2(6 − F_Bor(q_μ)) ≈ 3`
(F_Bor is O(ħ) away from 6), V_J by about `12(Vol − 1) ≈ 12`, V_K by 12.

**Readout.** If every arm fails: the 12 is not the vacuum that any of the three double-pole
mechanisms forces, and the second-functional card states the 12 as a selected constant. If an
arm passes: report it as a candidate (not derived) and stop for the owner.
