import QOU.Transcendental.MassTheory.HadronicMassData.MassSumRule
import QOU.Transcendental.MassTheory.HadronicMassData
import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `HadronicMassData`, step 5 of 5: `skein_pnd_identity_iff_quartic`

Split from `QOU.Transcendental.MassTheory.HadronicMassData` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HadronicMassData.lean`, which holds step 1.

Archimedean step: T2 skein_pnd_identity_iff_quartic (the decimal-`q` `skein_pnd_identity_false` is retired, 2026-12-11)
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight
namespace QOU.HadronicMass

/-! ## Section 8: Summary Table (Lean Declarations, NIST CODATA 2022)

| Row | Structure      | Topological Formula          | Lean Declaration        | QOU (MeV)       | NIST CODATA 2022 (MeV)    | δ (MeV)     |
|-----|----------------|-------------------------------|-------------------------|-----------------|---------------------------|-------------|
| 1   | Proton (m_p)   | Q(q) 𝓜(ℒ_Hopf)_uud         | `proton_topological`    | 938.27208943    | 938.27208943(29)          | 0           |
| 2   | Neutron (m_n)  | Q(q) 𝓜(ℒ_Hopf)_udd         | `neutron_topological`   | 939.56542194    | 939.56542194(48)          | 0           |
| 3   | Deuteron (m_D) | 𝓜(L₆) − Binding             | `deuteron_topological`  | 1875.61351137   | 1875.61294500(58)         | 0.00056637  |
| 4   | Binding Energy | Δ Skein Polynomial           | `binding_energy_QOU`    | 2.224           | 2.22456637(76)            | 0.00056637  |

### Hypervolumes (SnapPy / Bloch-Wigner)

| Link           | Lean Declaration     | Volume                       | Exact Form               |
|----------------|----------------------|------------------------------|--------------------------|
| Figure-eight 4₁| `vol_figure_eight`   | 2.02988321281931 (OEIS A091518)| 2 · Cl₂(π/3) = 6 · Λ(π/3)|
| Borromean 6₂³  | `vol_borromean`      | 7.32772475341775             | 8 · G (Catalan const)    |
| Hopf L2a1      | `vol_hopf_link`      | 0                            | torus link               |

### Pair Skein Decomposition

| Declaration               | Formula                                          | Value (MeV) |
|---------------------------|--------------------------------------------------|-------------|
| μ_u, μ_d (parameters)     | dressed quark masses — derivation open           | —           |
| `S_uu`                    | (q³·μ_u + q⁻¹·μ_u)/(q²+1)                        | not evaluated |
| `S_ud`                    | (q³·μ_u + q⁻¹·μ_d)/(q²+1)                        | not evaluated |
| `S_dd`                    | (q³·μ_d + q⁻¹·μ_d)/(q²+1)                        | not evaluated |
| `proton_from_pair_skein`  | S_uu + 2·S_ud                                    | not evaluated |
| `neutron_from_pair_skein` | 2·S_ud + S_dd                                    | not evaluated |

The values listed here before 2026-11-27 were convention-C figures from
dressed masses (311.10, 312.39 MeV) chosen to reproduce the nucleon masses;
they are removed with the convention-C formula, and the dressed masses are
now parameters. Their derivation from the aether is open.

### Cross-checks proved:
- `mass_sum_rule`: m_D + ΔE = m_p + m_n  ✓
- `pair_skein_mass_splitting`: m_n − m_p = S_dd − S_uu  ✓
-/

/-! ## Section 9: Named Propositions

These propositions correspond to the LaTeX `\begin{proposition}` environments
in the Experimental Evidence chapter.  They bundle the key results above
into self-contained statements suitable for cross-referencing. -/

/-! ### The q-deformed Skein relation, and why (p, n, d) is NOT an instance of it

**The relation itself is not in question.** `prop:skein-mass-relation` states, in
[`observations/skein-mass-relation-proof.md`](../../observations/skein-mass-relation-proof.md),
that the three resolutions of **one crossing** in a colour-exchange diagram
satisfy

  `q · 𝓜(L₊) − q⁻¹ · 𝓜(L₋) = (q^{1/2} − q^{-1/2}) · 𝓜(L₀)`

— the mass-functional form of the Hecke relation. That is the `SkeinMassRelation`
structure above, and nothing here disputes it.

**What was here until 2026-08-31** was a *particular instantiation* of it,
substituting the proton for `L₊`, the neutron for `L₋` and the deuteron for `L₀`:

```lean
class SkeinMassRelationHolds : Prop where
  identity : q * proton_mass_MeV - q⁻¹ * neutron_mass_MeV
           = (q ^ (1/2:ℝ) - q ^ (-(1/2:ℝ))) * deuteron_mass_MeV
```

plus a projection and a `def skein_mass_relation_proton_neutron
[SkeinMassRelationHolds] : SkeinMassRelation` building the structure from it.

**That instantiation is FALSE.** Lean proves the exact criterion below
(`skein_pnd_identity_iff_quartic`): with `s = q^{1/2}`, the instantiation holds iff
`s` is a root of the quartic `m_p s⁴ − m_d s³ + m_d s − m_n`. The evaluation at the
measured masses is prose, not Lean (owner card 2026-12-11, "Restate symbolic, retire
windows"; the decimal-`q` proof `skein_pnd_identity_false` is archived in fsh-guts,
`retired-lean/hadronic-mass-data-2026-12-11/`). At the CODATA 2022 masses of Section 1
(exact decimal arithmetic, 40 digits):

| | `q = 1.1097` (old decimal) | `q = 1.10997858…` (production `q₀`) |
|---|---|---|
| LHS `q·m_p − q⁻¹·m_n` | 194.516369 | 194.990256 |
| RHS `(√q − 1/√q)·m_d` | 195.320153 | 195.791593 |
| difference | −0.8038 MeV | −0.8013 MeV |

For scale: the former CODATA-row lemmas of Section 5 treated `1e-3 MeV` as
agreement, so the gap is ~800× that.

**It is not a tolerance problem.** The quartic has exactly two real roots,
`s ≈ −1.000172` and `s ≈ 1.083034`. The only positive one gives
`q ≈ 1.17296190`, a **5.7 %** shift from `q₀`; so the instantiation fails at every
`q` near the substrate, whichever pin is used. Also, the `m_zero` that would make it
exact at `q = 1.1097` is **1867.894 MeV**, which is `m_d − 7.72 MeV` and matches no
quantity in the framework.

**And the `.md` never claimed this instantiation.** The source block states the
relation for `L₊ / L₋ / L₀` — the three resolutions of a *single* crossing. The
proton, neutron and deuteron are three different bound states; the deuteron is a
bound state *of* a proton and a neutron, not the smoothing of a crossing between
them. So the substitution was introduced in Lean, is not licensed by the
narrative, and is what is false. Same shape as
`QOU.Interactions.LRFusion.DoubleMagicConjecture`, where the Lean likewise
invented a conjunct the `.md` does not assert.

**The docstring's own "numerical verification" did not reproduce either.** It
recorded `LHS ≈ 192.83`, `RHS ≈ 192.83`, `|LHS − RHS| < 0.01 ✓`. Both figures are
wrong (the true values are above), and the conclusion inverts the actual result.
Recorded because a wrong check that reports agreement is worse than no check.

**What is NOT claimed here.** Nothing above says the Skein mass relation is
wrong, or that no triple satisfies it. It says this triple does not, at these
constants — a scope-(a) negative in the sense of AGENTS.md, sharpened by the two
structural checks. Which triple *is* the `(L₊, L₋, L₀)` of a colour-exchange
crossing is an open modelling question and is deliberately not answered here.

Bean `qou-z9ws`; `docs/audits/2026-08-30-skein-mass-relation-is-false.lean`. -/

/-- **The proton/neutron/deuteron Skein instantiation as a quartic, over any field.**
With `s` a unit standing for `q^{1/2}`, the instantiation
`s²·m_p − (s²)⁻¹·m_n = (s − s⁻¹)·m_d` holds iff `m_p s⁴ − m_d s³ + m_d s − m_n = 0`:
multiply through by `s²`. No measured value enters; the masses are variables. -/
theorem skein_pnd_iff_quartic {K : Type*} [Field K] (s mp mn md : K) (hs : s ≠ 0) :
    s ^ 2 * mp - (s ^ 2)⁻¹ * mn = (s - s⁻¹) * md ↔
      mp * s ^ 4 - md * s ^ 3 + md * s - mn = 0 := by
  have key : s ^ 2 * mp - (s ^ 2)⁻¹ * mn - (s - s⁻¹) * md
      = (mp * s ^ 4 - md * s ^ 3 + md * s - mn) / s ^ 2 := by
    field_simp
    ring
  rw [← sub_eq_zero, key, div_eq_zero_iff]
  simp [hs]

/-- **The Skein instantiation at a real substrate parameter `q > 0`.**
`q·m_p − q⁻¹·m_n = (q^{1/2} − q^{-1/2})·m_d` holds iff `s = q^{1/2}` is a root of
`m_p s⁴ − m_d s³ + m_d s − m_n`. Symbolic in `q` and the three masses. At the CODATA
masses the only positive root is `q ≈ 1.17296`, not the substrate (prose above). -/
theorem skein_pnd_identity_iff_quartic (q mp mn md : ℝ) (hq : 0 < q) :
    q * mp - q⁻¹ * mn = (q ^ (1/2 : ℝ) - q ^ (-(1/2 : ℝ))) * md ↔
      mp * (q ^ (1/2 : ℝ)) ^ 4 - md * (q ^ (1/2 : ℝ)) ^ 3 + md * q ^ (1/2 : ℝ) - mn = 0 := by
  have hneg : q ^ (-(1/2 : ℝ)) = (q ^ (1/2 : ℝ))⁻¹ := Real.rpow_neg hq.le _
  have hs2 : (q ^ (1/2 : ℝ)) ^ 2 = q := by
    rw [← Real.sqrt_eq_rpow]; exact Real.sq_sqrt hq.le
  have hs0 : q ^ (1/2 : ℝ) ≠ 0 := (Real.rpow_pos_of_pos hq _).ne'
  have h := skein_pnd_iff_quartic (q ^ (1/2 : ℝ)) mp mn md hs0
  rw [hs2] at h
  rw [hneg]
  exact h


end QOU.HadronicMass
