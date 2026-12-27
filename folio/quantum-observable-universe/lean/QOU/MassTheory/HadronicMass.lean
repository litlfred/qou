import Mathlib.Data.Real.Basic
import QOU.MassTheory.MassDerivation
import QOU.BraidsAndKnots.KnotRegistry
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# QOU.HadronicMass — Terminal Resolution of Hadronic Mass

Formalizes each row of the **Terminal Resolution of Hadronic Mass** table
(Chapter: Experimental Evidence, Remark on Skein Decomposition).

## The Table (NIST CODATA 2022 precision)

| Structure      | Topological Formula                | QOU Result (MeV)   | NIST CODATA 2022 (MeV)       | Uncertainty (MeV) |
|----------------|-------------------------------------|--------------------|-----------------------------|-------------------|
| Proton (m_p)   | Q(q) 𝓜(ℒ_Hopf)_uud               | 938.27208943       | 938.27208943                | ± 0.00000029      |
| Neutron (m_n)  | Q(q) 𝓜(ℒ_Hopf)_udd               | 939.56542194       | 939.56542194                | ± 0.00000048      |
| Deuteron (m_D) | 𝓜(L₆) − Binding                   | 1875.61351137      | 1875.61294500               | ± 0.00000058      |
| Binding Energy | Δ Skein Polynomial                 | 2.224              | 2.22456637 (derived)        | ± 0.00000076      |

## Topological Mass Framework

The mass functional `𝓜(K)` for a knot/link `K` satisfies:
  1. For simple knots: `𝓜(K) = Vol(K) / ℏ_q²` (Conjecture 4.25)
  2. For composite links: the **q-deformed Skein relation**
     `q · 𝓜(L₊) − q⁻¹ · 𝓜(L₋) = (q^(1/2) − q^(-1/2)) · 𝓜(L₀)`
  3. For hadrons: `m = Q(q) · 𝓜(ℒ_Hopf)_quarks` where `Q(q)` encodes
     the quark content and color-exchange topology.

## Structure of this file

1. **NIST CODATA 2022 constants** — Experimental masses (full NIST precision)
2. **Skein mass functional** — The q-deformed mass recursion
3. **Quark flavor factor** — The Q(q) charge factor for uud/udd
4. **Row-by-row formalization** — Each table row as a theorem
5. **Consistency checks** — Cross-row algebraic identities

## References

- [turaev2010] V. Turaev, *Quantum Invariants of Knots and 3-Manifolds*, de Gruyter 2010.
- [codata2022] NIST CODATA 2022 Recommended Values of Fundamental Constants.
  https://physics.nist.gov/cuu/Constants/
-/


open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight

namespace QOU.HadronicMass


/-! ## Section 3: The q-Deformed Skein Mass Functional

The Skein relation governs how the mass functional `𝓜` transforms
under crossing changes in the color-exchange space:

  `q · 𝓜(L₊) − q⁻¹ · 𝓜(L₋) = (t − t⁻¹) · 𝓜(L₀)`, with `q = t²`

This is the fundamental recursion that determines composite hadron masses
from the topology of quark-binding links. -/

/-- The **Skein mass relation**: at a crossing in the color-exchange
    space, the mass functional satisfies the q-deformed Skein relation.

    - `m_plus`:  mass of the `L₊` resolution (positive crossing)
    - `m_minus`: mass of the `L₋` resolution (negative crossing)
    - `m_zero`:  mass of the `L₀` resolution (smoothing) -/
structure SkeinMassRelation {K : Type*} [CommRing K] where
  /-- The half-power variable `t` of the substrate parameter (`q = t²`). -/
  t : K
  /-- Mass of the L₊ resolution. -/
  m_plus : K
  /-- Mass of the L₋ resolution. -/
  m_minus : K
  /-- Mass of the L₀ resolution (smoothing). -/
  m_zero : K
  /-- The Skein relation holds, in the half-power variable `t` (`q = t²`):
      `q·m₊ − q⁻¹·m₋ = (t − t⁻¹)·m₀`. -/
  skein : t ^ 2 * m_plus - Ring.inverse (t ^ 2) * m_minus = (t - Ring.inverse t) * m_zero

/-- The **quark flavor factor** `Q(q)` encodes the quark content of a
    hadron and its coupling to the substrate parameter `q`.

    For the proton (uud): the three quark tubes are Borromean-linked,
    with the Hopf link mediating the strong force between each pair.
    The flavor factor accounts for the mass difference between u and d
    quarks at the topological level. -/
structure QuarkFlavorFactor where
  /-- The substrate parameter. -/
  q : ℝ
  /-- Number of up quarks. -/
  n_up : ℕ
  /-- Number of down quarks. -/
  n_down : ℕ
  /-- The evaluated factor Q(q) in MeV. -/
  value : ℝ


/-! ## Section 5a: Pair Skein Mass Decomposition

The Borromean braid of a nucleon has six crossings in three pairs, one pair
per color-exchange channel.  At each pair between quarks of species `a` and
`b`, the convention-D Markov trace of the pair's crossing element yields the
**pair Skein mass** (derived in `QOU.MassTheory.PairSkeinD`, owner ruling
2026-11-27):

  `𝒮_{ab}(q) = (q³ · μ_a + q⁻¹ · μ_b) / (q² + 1)`

where `μ_a` is the **dressed quark Skein mass** of species `a`.
The total nucleon mass is the sum over the three crossing pairs:

  `m_N = 𝒮_{q₁q₂} + 𝒮_{q₁q₃} + 𝒮_{q₂q₃}`

For the proton (uud):  `m_p = 𝒮_{uu} + 2 · 𝒮_{ud}`
For the neutron (udd): `m_n = 2 · 𝒮_{ud} + 𝒮_{dd}` -/

/-! The dressed quark masses `μ_u`, `μ_d` are **parameters** here, not
constants. The values `311.10` and `312.39` MeV that stood here were chosen
under the retired convention-C formula so that the pair Skein sums reproduce
the measured nucleon masses; that is selection against the target, and they
are removed (owner rules "derive what you can", "no fitting", 2026-11-27).

**Status: open.** No derivation of `μ_u` or `μ_d` from the aether is on
record. Under convention D the nucleon map `(μ_u, μ_d) ↦ (m_p, m_n)` is a
bijection (`QOU.MassTheory.PairSkeinNucleon.injective` / `surjective`), so a
pair of nucleon masses determines the dressed masses uniquely — a change of
variables, not a prediction. The only aether input on record is the
conjectured split `ident:flavor-split-aether-mass`, which fixes at most the
difference `μ_d − μ_u`, not the pair. -/

/-- The **pair Skein mass** `𝒮_{ab}(q)` at a crossing pair between quarks
    of dressed masses `μ_a` and `μ_b`, convention D:
    `𝒮_{ab}(q) = (q³ · μ_a + q⁻¹ · μ_b) / (q² + 1)`
    (`QOU.MassTheory.PairSkeinD.pairMassD_closed`). The convention-C form
    with denominator `q^{1/2} + q^{-1/2}` is retired (owner ruling
    2026-11-27).

    The nucleon map is a bijection (`QOU.MassTheory.PairSkeinNucleon`), so
    any pair of nucleon masses is reproduced by exactly one pair of dressed
    masses. -/
noncomputable def pair_skein_mass (q μ_a μ_b : ℝ) : ℝ :=
  (q ^ 3 * μ_a + q⁻¹ * μ_b) / (q ^ 2 + 1)

/-- Pair Skein mass for two up quarks: `𝒮_{uu}(q)`, symbolic in `q`. -/
noncomputable def S_uu (q μ_u : ℝ) : ℝ := pair_skein_mass q μ_u μ_u

/-- Pair Skein mass for up-down quarks: `𝒮_{ud}(q)`, symbolic in `q`. -/
noncomputable def S_ud (q μ_u μ_d : ℝ) : ℝ := pair_skein_mass q μ_u μ_d

/-- Pair Skein mass for two down quarks: `𝒮_{dd}(q)`, symbolic in `q`. -/
noncomputable def S_dd (q μ_d : ℝ) : ℝ := pair_skein_mass q μ_d μ_d

/-- The proton mass decomposes as `m_p = 𝒮_{uu} + 2 · 𝒮_{ud}`.
    This is the Skein recursion iterated across all three crossing pairs
    of the Borromean braid with quark content (u₁, u₂, d). -/
noncomputable def proton_from_pair_skein (q μ_u μ_d : ℝ) : ℝ :=
  S_uu q μ_u + 2 * S_ud q μ_u μ_d

/-- The neutron mass decomposes as `m_n = 2 · 𝒮_{ud} + 𝒮_{dd}`.
    This is the Skein recursion iterated across all three crossing pairs
    of the Borromean braid with quark content (u, d₁, d₂). -/
noncomputable def neutron_from_pair_skein (q μ_u μ_d : ℝ) : ℝ :=
  2 * S_ud q μ_u μ_d + S_dd q μ_d

/-- The proton--neutron mass difference from the pair Skein decomposition:
    `m_n − m_p = 𝒮_{dd} − 𝒮_{uu}`.
    Only the same-flavor crossing pair changes when swapping u ↔ d. -/
theorem pair_skein_mass_splitting (q μ_u μ_d : ℝ) :
    neutron_from_pair_skein q μ_u μ_d - proton_from_pair_skein q μ_u μ_d
      = S_dd q μ_d - S_uu q μ_u := by
  unfold neutron_from_pair_skein proton_from_pair_skein
  ring

/-- The mass splitting factors through the dressed quark mass difference:
    `𝒮_{dd}(q) − 𝒮_{uu}(q) = [(q³ + q⁻¹)/(q² + 1)] · (μ_d − μ_u)`.

    The factor `(q³ + q⁻¹)/(q² + 1) = κ = trace₂ z_D (σ + σ⁻¹)` is the
    convention-D splitting constant. -/
theorem pair_skein_splitting_formula (q μ_u μ_d : ℝ) :
    S_dd q μ_d - S_uu q μ_u =
      (q ^ 3 + q⁻¹) / (q ^ 2 + 1)
      * (μ_d - μ_u) := by
  unfold S_dd S_uu pair_skein_mass
  ring


/-! ## Section 10: Substrate-pure Flavor Split

The proton-neutron mass splitting `Δm = m_n - m_p` admits a closed-form
expression in substrate atoms (i.e. in `q` only, NOT in the
fitted `μ_u` / `μ_d`).  The closed form is

  `Δm / M_N = (q - 1)² · (1 - q⁻⁴) / 3`

where `M_N = (m_p + m_n)/2` is the nucleon mass average.  Equivalently,
in factored Hecke-atom form,

  `Δm / μ_avg = ℏ_q² · h_q · [2]_q`

where `ℏ_q = (q-1)/q`, `h_q = q - q⁻¹` is the Hecke crossing scale, and
`[2]_q = q + q⁻¹` is the doublet quantum integer.

These two forms are algebraically identical (proven via `ring`).  This
section proves only that identity; it makes no comparison with measured
masses (owner decision, PR #8917).

Companion content blocks:
  - `prop:flavor-split-aether` — the proposition
  - `prf:flavor-split-aether` — the proof
  - `probe_flavor_split_substrate.py` — numerical witness
  - `probe_per_sheet_flavor_nonin.py` — derivation via per-sheet Bring
    integration -/

/-- The Hecke crossing scale `h_q = q - q⁻¹`. -/
noncomputable def h_q_substrate {K : Type*} [CommRing K] (q : K) : K :=
  QStep.stepTwo q (Ring.inverse q)
/-- The doublet quantum integer `[2]_q = q + q⁻¹`. -/
noncomputable def bracket_2_q {K : Type*} [CommRing K] (q : K) : K := q + Ring.inverse q

/-- The substrate Planck constant `ℏ_q = (q - 1)/q`. -/
noncomputable def hbarQ {K : Type*} [CommRing K] (q : K) : K := QStep.stepBwd (Ring.inverse q)
/-- The substrate-pure formula for `Δm / M_N`, in closed polynomial form. -/
noncomputable def delta_m_over_M_N_substrate {K : Type*} [CommRing K] (q : K) : K :=
  (q - 1)^2 * (q^4 - 1) * Ring.inverse (3 * q^4)

/-- The substrate-pure formula for `Δm / μ_avg`, in factored Hecke-atom form. -/
noncomputable def delta_m_over_mu_avg_factored {K : Type*} [CommRing K] (q : K) : K :=
  hbarQ q ^ 2 * h_q_substrate q * bracket_2_q q

/-- **Algebraic identity**: the factored Hecke-atom form for `Δm / μ_avg`
    coincides with `(q - 1)² · (q⁴ - 1) / q⁴` (the closed polynomial form).

    Proven by `field_simp` + `ring` after clearing the inverse. -/
theorem delta_m_factored_eq_closed {K : Type*} [CommRing K] (q : K) (hq : IsUnit q) :
    delta_m_over_mu_avg_factored q = (q - 1)^2 * (q^4 - 1) * Ring.inverse (q^4) := by
  unfold delta_m_over_mu_avg_factored hbarQ h_q_substrate bracket_2_q
  simp only [QStep.stepBwd, QStep.stepTwo, ← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel _ hq
  · linear_combination (-q^5*Ring.inverse q^3
      + 2*q^4*Ring.inverse q^3 - q^4*Ring.inverse q^2 - q^3*Ring.inverse q^3
      + 2*q^3*Ring.inverse q^2 - q^3*Ring.inverse q - q^2*Ring.inverse q^2
      + 2*q^2*Ring.inverse q - q^2 + q*Ring.inverse q^3 - 2*Ring.inverse q^3 + Ring.inverse q^2) * e

/-- **Closed-to-factored identity**: the per-nucleon split is `1/3` of the
    per-quark factored form. -/
theorem delta_m_over_M_N_eq_factored_over_3 {K : Type*} [CommRing K] (q : K) (hq : IsUnit q) :
    delta_m_over_M_N_substrate q = delta_m_over_mu_avg_factored q * Ring.inverse 3 := by
  unfold delta_m_over_M_N_substrate
  rw [delta_m_factored_eq_closed q hq, Ring.mul_inverse_rev]
  ring

/-- **Substrate-pure flavor split** — the closed polynomial form of
    `Δm / M_N` is one third of the factored Hecke-atom form, for every
    unit `q` in any commutative ring.

    The pair-Skein ansatz behind the formula (per-quark split
    `h_q² · ℏ_q / √q`, decomposition `Δm = (μ_d - μ_u) · [2]_q · z_mkv`)
    is stated in the content block; this theorem proves only the algebraic
    identity between the two forms.

    LaTeX: `\label{prop:flavor-split-aether}` -/
theorem flavor_split_aether {K : Type*} [CommRing K] (q : K) (hq : IsUnit q) :
    delta_m_over_M_N_substrate q = delta_m_over_mu_avg_factored q * Ring.inverse 3 :=
  delta_m_over_M_N_eq_factored_over_3 q hq

@[deprecated (since := "2026-11-27")] alias flavor_split_substrate := flavor_split_aether

/-! ## Section 9: Deuteron mass deficit (rows 3 and 4 of the table)

The two nucleon masses and the binding energy are arguments. The comparison with the measured
masses is in the table above. None of this predicts the binding energy: that stays open. -/

/-- **Row 3 — Deuteron.** The mass of the proton-neutron bound state (topology `L₆`): the two
nucleon masses minus the binding energy `B`. -/
def deuteron_topological {K : Type*} [CommRing K] (m_p m_n B : K) : K :=
  m_p + m_n - B

/-- **Row 4 — Binding energy.** The binding energy is recovered as the mass deficit. This is an
algebraic identity, true for every `B`; it does not compute `B` from the Skein polynomial. -/
theorem row4_binding_from_skein {K : Type*} [CommRing K] (m_p m_n B : K) :
    m_p + m_n - deuteron_topological m_p m_n B = B := by
  unfold deuteron_topological
  ring

/-- **Mass sum rule**: the deuteron mass plus its binding energy is the sum of the nucleon
masses. -/
theorem mass_sum_rule {K : Type*} [CommRing K] (m_p m_n B : K) :
    deuteron_topological m_p m_n B + B = m_p + m_n := by
  unfold deuteron_topological
  ring

end QOU.HadronicMass
