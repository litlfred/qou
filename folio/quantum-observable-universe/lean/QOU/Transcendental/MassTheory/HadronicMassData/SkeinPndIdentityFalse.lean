import QOU.Transcendental.MassTheory.HadronicMassData.MassSumRule
import QOU.Transcendental.MassTheory.HadronicMassData
import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `HadronicMassData`, step 5 of 5: `skein_pnd_identity_false`

Split from `QOU.Transcendental.MassTheory.HadronicMassData` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HadronicMassData.lean`, which holds step 1.

Archimedean step: T2 skein_pnd_identity_false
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
  identity : substrate_q * proton_mass_MeV - substrate_q⁻¹ * neutron_mass_MeV
           = (substrate_q ^ (1/2:ℝ) - substrate_q ^ (-(1/2:ℝ))) * deuteron_mass_MeV
```

plus a projection and a `def skein_mass_relation_proton_neutron
[SkeinMassRelationHolds] : SkeinMassRelation` building the structure from it.

**That instantiation is FALSE**, proved below. Three measurements, all at the
constants this file defines (mpmath, 40 dps):

| | |
|---|---|
| LHS `q·m_p − q⁻¹·m_n` | **194.516369** |
| RHS `(√q − 1/√q)·m_d` | **195.320153** |
| difference | **0.8038 MeV**, rel **0.41 %** |

For scale: the former CODATA-row lemmas of Section 5 treated `1e-3 MeV` as
agreement, so the gap is ~800× that.

**It is not a tolerance problem.** Two independent checks say the failure is
structural, not a rounding artefact:

- the `q` that would make it exact at these three masses is **1.17296190**, a
  **5.7 %** shift from the substrate `1.1097` — and `q₀` is pinned to sub-ppb;
- the `m_zero` that would make it exact at `q = 1.1097` is **1867.894 MeV**,
  which is `m_d − 7.72 MeV` and matches no quantity in the framework.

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

/-- **The proton/neutron/deuteron Skein instantiation is false at the substrate.**
`q·m_p − q⁻¹·m_n = 194.516369` against `(√q − 1/√q)·m_d = 195.320153`.

The two `rpow` terms are eliminated rather than evaluated: with `s = q^{1/2}`,
only `s > 0` and `s·s = q` are needed. The `norm_num` before the rewrite is
load-bearing — without it the base is the decimal literal `1.1097` while the
lemma is stated for `11097/10000`, and the rewrite finds no occurrence. -/
theorem skein_pnd_identity_false :
    substrate_q * proton_mass_MeV - substrate_q⁻¹ * neutron_mass_MeV ≠
      (substrate_q ^ (1/2 : ℝ) - substrate_q ^ (-(1/2 : ℝ))) * deuteron_mass_MeV := by
  intro h
  rw [substrate_q, proton_mass_MeV, neutron_mass_MeV, deuteron_mass_MeV] at h
  norm_num at h
  have hx : (0:ℝ) ≤ 11097/10000 := by norm_num
  have hxp : (0:ℝ) < 11097/10000 := by norm_num
  set s : ℝ := (11097/10000 : ℝ) ^ (1/2 : ℝ) with hsdef
  have hs0 : 0 < s := Real.rpow_pos_of_pos hxp _
  have hs2 : s * s = 11097/10000 := by
    rw [hsdef, ← Real.rpow_add hxp]; norm_num
  have hneg : (11097/10000 : ℝ) ^ (-(1/2) : ℝ) = s⁻¹ := by
    rw [hsdef, ← Real.rpow_neg hx]
  rw [hneg] at h
  have hsne : s ≠ 0 := ne_of_gt hs0
  field_simp at h
  nlinarith [hs2, hs0, h, sq_nonneg s, sq_nonneg (s - 1)]

end QOU.HadronicMass
