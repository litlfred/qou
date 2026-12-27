import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# Proton tower residual = m_e · tr_M(C_Frob)

The pure-tower proton mass computation gives a residual against
CODATA that equals the Markov trace of the Frobenius co-Casimir
of H_3(q):

  Δm_p = m_e · tr_M(C_Frob) = m_e · Σ_{λ ⊢ 3} 1/dim_q(λ)
       = m_e · (2 + 1/[2]_q)

where dim_q(λ) is the q-hook-length dimension and
C_Frob = Σ_λ ([n]!_q / (dim_q(λ)² · dim(λ))) · p_λ is the
Frobenius co-Casimir of the Markov-trace pairing on H_n(q).

At q = 1 this reduces to the classical (5/2)·m_e via
dim_q(λ) → d_λ and [2]_q → 2.

Ref: [leitner2026] Chapter 6, §Nuclear Binding and Beta Stability
LaTeX label: `conj:partition-sum-proton-residual`
-/

namespace QOU.BraidKnot

/-- The inverse-dimension partition sum at level n.
    Trivial degenerate witness: 0 (the function is unreferenced
    downstream — `frobeniusCoCasimirTraceN3` uses the opaque `qInt2`
    instead). The intended Σ_{λ ⊢ n} 1/d_λ requires a partition
    enumerator + hook-length dimension; deferred. -/
noncomputable def invDimPartitionSum (_n : ℕ) : ℚ := 0

/-- **Archived literal, no producer.**  The value 938.7228 MeV was once
    recorded as a pure-tower proton mass.  No live producer reproduces it:
    the production identity `m_p/m_e = 2(Vol(4₁)/ℏ_q²)·F_Bor − 12` is
    convention D, and its tower term is ≈ 944.404 MeV, with residual
    −12·m_e at the proton pin (by construction, since q₀ is solved from the
    identity) and −11.99955·m_e at the muon pin (issue #8118).  Kept only so
    that existing references still elaborate; no theorem here uses it.

    NOTE: this open-gap value does NOT equal the CODATA proton mass minus
    the witnessed residual 1.2779 MeV (prose). The Frobenius statement below
    is purely algebraic and uses neither. -/
def protonTowerMass : ℝ := 938.7228

/- The decimal `protonTowerResidualMeV := 1.2779` (the measured comparison
   value) is retired from Lean (owner card 2026-12-11, "Algebraic part in Lean,
   rest prose"; copy in fsh-guts `retired-lean/q0-measured-comparisons-2026-12-11/`).
   The comparison now lives in the block prose: at the substrate value the
   Frobenius trace gives `m_e·(2 + 1/[2]_q) ≈ 1.2761 MeV` against the witnessed
   residual 1.2779 MeV, a 0.14 % gap. -/

/- The decimal `qSubstrate := 1.10998` is retired (owner card 2026-12-11,
   same bin). Everything below takes the substrate parameter `q` as an
   argument; the single home of the substrate value is `QSubstrate.q_0`. -/

/-- The q-integer `[2]_q = q + q⁻¹`. -/
noncomputable def qInt2 (q : ℝ) : ℝ := q + 1 / q

/-- **Bridge to the canonical balanced bracket.** For any `q` with
`q − q⁻¹ ≠ 0`, the shorthand `qInt2 q` is the canonical balanced bracket
`[2]_q`. -/
theorem qInt2_eq_canonical (q : ℝ) (hne : q - q⁻¹ ≠ 0) :
    qInt2 q = QOU.QInteger.qIntBal q 2 := by
  rw [QOU.QInteger.qIntBal_two _ hne, qInt2, one_div]

/-- The Markov trace of the Frobenius co-Casimir of H_3(q):
      tr_M(C_Frob) = Σ_{λ ⊢ 3} 1/dim_q(λ) = 2 + 1/[2]_q. -/
noncomputable def frobeniusCoCasimirTraceN3 (q : ℝ) : ℝ :=
  2 + 1 / qInt2 q

/-- **Proton tower residual, algebraic part: `m · tr_M(C_Frob)` in closed form.**

    For every `q > 0` and every mass scale `m`,

      m · (2 + 1/[2]_q) = m · (2 + q/(q² + 1)),

    and at the classical point `q = 1` this is `(5/2)·m`.

    This is the part of `conj:partition-sum-proton-residual` that Lean can
    state without measured values (owner card 2026-12-11, "Algebraic part in
    Lean, rest prose"). The comparison with the measured proton is prose only:
    with `m = m_e` at the substrate value the trace gives ≈ 1.2761 MeV against
    the witnessed residual 1.2779 MeV (0.14 %). That match is the conjecture;
    it is not asserted here.

    Ref: [leitner2026] §Frobenius derivation in
    `conj:partition-sum-proton-residual`;
    `computations/frobenius_partition_sum.py`. -/
theorem proton_tower_residual_frobenius (q m : ℝ) (hq : 0 < q) :
    m * frobeniusCoCasimirTraceN3 q = m * (2 + q / (q ^ 2 + 1)) ∧
      m * frobeniusCoCasimirTraceN3 1 = m * (5 / 2) := by
  refine ⟨?_, ?_⟩
  · have hq0 : q ≠ 0 := ne_of_gt hq
    have hs : q ^ 2 + 1 ≠ 0 := by positivity
    unfold frobeniusCoCasimirTraceN3 qInt2
    congr 2
    field_simp
  · unfold frobeniusCoCasimirTraceN3 qInt2
    norm_num

/- The neutron comparison is prose. The pure-tower neutron mass at the substrate
   value is ≈ 411.227 MeV, about 528 MeV below the measured neutron mass, while
   `(5/2)·m_e ≈ 1.277 MeV`: the neutron residual is not of the proton form, by a
   factor of about 413. The neutron-containing isotopes inherit this gap. The Lean
   that evaluated it on measured values is in fsh-guts
   (`retired-lean/q0-windows-main-2026-12-26/`). -/

end QOU.BraidKnot
