import QOU.InformationTheory.CountingModuliGrade
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# QOU.Information.QouPNeqNp — `[CommRing R]` §3b Conjectural Carrier (`cj2b6`)

**§3b-cond class axiomatisation** for content block
[`conj:qou-p-neq-np`](../../../../speculative-open-problems/p-vs-np-framing/qou-p-neq-np.md):
*Speculative QOU-internal counterpart of `P ≠ NP` at non-torsion `q ∈ 𝔾_m`.*

Upgrades the earlier `ℝ`-hardcoded carrier (`def chiResidual : ℝ := -6`,
`class QouPNeqNp (decisionCost : M → ℕ → ℕ) (residual : ℝ)`) to an arbitrary
commutative ring **`[CommRing R]`** (`0 Real.*`, `0 ℝ`, `0 [Field]`, `0 field_simp`,
`0 sorry`, `0` fabricated instances — §7c algebraic base-ring generalization):

1. **The conjecture (`QouPNeqNp`, §3b-cond, instance-free):**
   `faithful : residual ≠ 0 → PNeqNPInQOU decisionCost` over any `[Zero R]`.
   **No global instance is provided** — exhibiting an instance supplies the
   open counting-to-decision transfer, so every downstream theorem carries
   `[QouPNeqNp decisionCost …]` explicitly in its signature.
2. **Division-free `[CommRing R]` Euler-characteristic residue (`chiResidual`):**
   `chiResidual = (-6 : R)` is non-zero over every `[CommRing R] [CharZero R]`
   (`chiResidual_ne_zero`), and over `ℤ` its Kummer divisibility locus satisfies
   `n ∣ chiResidual ↔ n ∣ 6` (`chiResidual_int_dvd_iff`).
3. **Formalization of the structural boundaries in `qou-p-neq-np.md`:**
   - **Clause 1 (Jaeger–Vertigan–Welsh vs Kummer `n ∣ 6` mismatch):**
     `jvw_orders_mismatch_kummer_six` proves that neither the `t = q` tractable
     order set `{1, 2, 3, 4}` nor the `t = q^±2` order set `{1, 2, 3, 4, 6, 8}`
     equals the positive Kummer divisor set `{1, 2, 3, 6}` of `-6`.
   - **Clause 3 (Proved counting hardness vs open decision faithfulness):**
     `counting_family_pNeqNpInQOU_of_physical_point` proves unconditionally
     that any *counting*-cost family realizing `physicalCost` (`3^{3n}` skein
     leaves) at some moduli point satisfies `PNeqNPInQOU`, isolating the entire
     conjectural content in transferring this separation to a *decision*-cost
     family (`QouPNeqNp.faithful`).
-/

namespace QOU.Information

section DecisionTargetAndCarrier

variable {M : Type*}

/-- **The QOU-scoped decision separation** — *the decision-cost family is not
    uniformly polynomially bounded*, `¬ FamilyPolyBounded decisionCost`.

    Wired to `CountingModuliGrade.FamilyPolyBounded`; the open content is the
    counting-to-decision transfer (`QouPNeqNp.faithful`), never this target's
    definition. -/
def PNeqNPInQOU (decisionCost : M → ℕ → ℕ) : Prop := ¬ FamilyPolyBounded decisionCost

/-- **Unconditional counting-axis separation (`counting_family_pNeqNpInQOU_of_physical_point`):**
    Any cost family over `M` whose fiber at some moduli point `m` equals the
    `3^{3n}` skein-tree `physicalCost` satisfies `PNeqNPInQOU` unconditionally.
    Crossing from this *counting* cost to a 1-bit *decision* cost is the open
    `QouPNeqNp.faithful` hypothesis. -/
theorem counting_family_pNeqNpInQOU_of_physical_point
    {cost : M → ℕ → ℕ} {m : M} (hm : cost m = physicalCost) :
    PNeqNPInQOU cost :=
  not_familyPolyBounded_of_physical_point hm

/-- **The derived aether obstruction residue** `χ(A) = -6` in any `[CommRing R]`
    (`ex:chi-minus-six-derivation`, `prf:qou-obstruction-reduction`). -/
def chiResidual {R : Type*} [CommRing R] : R := -6

/-- **Non-vanishing of `chiResidual` over any characteristic-zero commutative ring
    (sorry-free, `0 Real.*`).** -/
theorem chiResidual_ne_zero {R : Type*} [CommRing R] [CharZero R] :
    (chiResidual : R) ≠ 0 := by
  unfold chiResidual
  norm_num

/-- **Conjecture (`P ≠ NP` in the QOU), `[Zero R]`-generic §3b-cond carrier (`cj2b6`).**

    Carries the single open counting-to-decision faithfulness implication
    `residual ≠ 0 → PNeqNPInQOU decisionCost`.
    **No instance is provided** (`AGENTS.md §3b`): downstream theorems take
    `[QouPNeqNp decisionCost …]` explicitly. -/
class QouPNeqNp {R : Type*} [Zero R] (decisionCost : M → ℕ → ℕ) (residual : R) : Prop where
  -- Witness: computations/none
  /-- **Faithfulness (the open conjecture):** a non-zero obstruction residue
      forces `PNeqNPInQOU decisionCost`. -/
  faithful : residual ≠ 0 → PNeqNPInQOU decisionCost

/-- **Conditional QOU-scoped separation from a non-vanishing residue (`[Zero R]`).** -/
theorem qou_implies_p_neq_np {R : Type*} [Zero R]
    {decisionCost : M → ℕ → ℕ} {r : R}
    [Q : QouPNeqNp decisionCost r] (hr : r ≠ 0) :
    PNeqNPInQOU decisionCost :=
  Q.faithful hr

/-- **Conditional QOU-scoped separation at `chiResidual = -6` over any
    characteristic-zero commutative ring (`[CommRing R] [CharZero R]`).**
    The `[QouPNeqNp decisionCost (chiResidual : R)]` hypothesis remains explicit
    in the theorem signature (`0` axioms, `0` auto-resolving instances). -/
theorem qou_implies_p_neq_np_at_chi {R : Type*} [CommRing R] [CharZero R]
    (decisionCost : M → ℕ → ℕ)
    [QouPNeqNp decisionCost (chiResidual : R)] : PNeqNPInQOU decisionCost :=
  qou_implies_p_neq_np (chiResidual_ne_zero (R := R))

/-- **Bridge from an abstract degree-0 horizon transfer:** any implication pair
    `(residual ≠ 0 → Blocked)` and `(Blocked → PNeqNPInQOU decisionCost)`
    assembles a `QouPNeqNp` carrier (`JetHorizonTransfer` specialization,
    without instantiating either class globally). -/
theorem qouPNeqNp_of_factored_bridge {R : Type*} [Zero R]
    {decisionCost : M → ℕ → ℕ} {residual : R} {Blocked : Prop}
    (h_opac : residual ≠ 0 → Blocked)
    (h_trans : Blocked → PNeqNPInQOU decisionCost) :
    QouPNeqNp decisionCost residual :=
  ⟨fun hr => h_trans (h_opac hr)⟩

end DecisionTargetAndCarrier

section KummerVsJaegerVertiganWelsh

/-- Positive Kummer divisibility orders `{n ∈ ℕ⁺ : n ∣ 6} = {1, 2, 3, 6}` of `chiResidual = -6`. -/
def kummerDivisorsSix : Finset ℕ := {1, 2, 3, 6}

/-- Jaeger–Vertigan–Welsh tractable root-of-unity orders `{1, 2, 3, 4}` under `t = q`. -/
def jvwOrdersTeqQ : Finset ℕ := {1, 2, 3, 4}

/-- Jaeger–Vertigan–Welsh tractable root-of-unity orders `{1, 2, 3, 4, 6, 8}` under `t = q^±2`. -/
def jvwOrdersTeqQ2 : Finset ℕ := {1, 2, 3, 4, 6, 8}

/-- Over `ℤ`, divisibility of `chiResidual = -6` coincides with divisibility of `6`. -/
theorem chiResidual_int_dvd_iff (n : ℤ) : n ∣ (chiResidual : ℤ) ↔ n ∣ 6 := by
  unfold chiResidual
  exact dvd_neg

/-- **Jaeger–Vertigan–Welsh vs Kummer `n ∣ 6` Locus Mismatch (`qou-p-neq-np.md` Clause 1):**
    Neither `jvwOrdersTeqQ` (`{1, 2, 3, 4}`, witnessed at `4` and `6`) nor
    `jvwOrdersTeqQ2` (`{1, 2, 3, 4, 6, 8}`, witnessed at `4` and `8`) equals
    `kummerDivisorsSix` (`{1, 2, 3, 6}`). -/
theorem jvw_orders_mismatch_kummer_six :
    4 ∈ jvwOrdersTeqQ ∧ 4 ∉ kummerDivisorsSix ∧
      6 ∈ kummerDivisorsSix ∧ 6 ∉ jvwOrdersTeqQ ∧
      jvwOrdersTeqQ ≠ kummerDivisorsSix ∧
      8 ∈ jvwOrdersTeqQ2 ∧ 8 ∉ kummerDivisorsSix ∧
      jvwOrdersTeqQ2 ≠ kummerDivisorsSix := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, by decide, by decide, ?_⟩
  · intro h
    have h4 : 4 ∈ kummerDivisorsSix := h ▸ (by decide : 4 ∈ jvwOrdersTeqQ)
    exact (by decide : 4 ∉ kummerDivisorsSix) h4
  · intro h
    have h8 : 8 ∈ kummerDivisorsSix := h ▸ (by decide : 8 ∈ jvwOrdersTeqQ2)
    exact (by decide : 8 ∉ kummerDivisorsSix) h8

end KummerVsJaegerVertiganWelsh

end QOU.Information

namespace QOU.InformationTheory

/-- Module-aligned alias `QOU.InformationTheory.QouPNeqNp` matching
    `speculative-open-problems/p-vs-np-framing/qou-p-neq-np.ts` (`cj2b6`). -/
abbrev QouPNeqNp {M R : Type*} [Zero R] (decisionCost : M → ℕ → ℕ) (residual : R) : Prop :=
  QOU.Information.QouPNeqNp decisionCost residual

end QOU.InformationTheory
