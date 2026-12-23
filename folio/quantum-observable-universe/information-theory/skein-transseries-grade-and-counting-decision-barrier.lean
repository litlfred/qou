import QOU.InformationTheory.SkeinSurrealGrade
import QOU.InformationTheory.PolyGrowthAlgebra
import QOU.InformationTheory.PNeqNpWallUnification
import QOU.InformationTheory.CountingDecisionBarrier
import QOU.InformationTheory.OptionBCountingTransfer
import QOU.InformationTheory.QouPNeqNp
import QOU.InformationTheory.ObstructionGenericity
import QOU.InformationTheory.ObstructionVerdictCap

/-!
# Co-located Capstone — `prop:skein-transseries-grade-and-counting-decision-barrier`

Packages the compiled `0-sorry` theorems of `SkeinSurrealGrade`,
`PNeqNpWallUnification`, `CountingDecisionBarrier`, `OptionBCountingTransfer`,
`QouPNeqNp`, `ObstructionGenericity`, and `ObstructionVerdictCap`
(`0 ℝ`, `0 Matrix`, `0 Classical`) into the single main-paper obstruction
capstone `QOU.Information.skein_transseries_grade_and_counting_decision_barrier`.
-/

namespace QOU.Information

open SkeinObservationSystem

/-- **Item 2, the counting-to-decision transfer, in the propositional model.** In every world
    `W = (PEqNP, FPEqSharpP, toda)` a decision separation forces a counting separation; the
    converse transfer fails in some world, and holds together with both separations in another.
    The statement is about the propositional model, not about the complexity classes. -/
theorem counting_decision_transfer_independent :
    (∀ (W : CountingDecisionWorld), ¬ W.pEqNp → ¬ W.fpEqSharpP) ∧
      (∃ W : CountingDecisionWorld, ¬ W.Transfer) ∧
      (∃ W : CountingDecisionWorld, W.Transfer ∧ ¬ W.pEqNp ∧ ¬ W.fpEqSharpP) :=
  ⟨fun W h => W.fpNe_of_pNe h, transfer_not_entailed_by_toda, transfer_consistent_with_toda⟩

/-- **Item 3, Zariski genericity, over any infinite integral domain.** A non-zero polynomial
    is non-zero at infinitely many points. -/
theorem nonvanishing_locus_infinite {D : Type*} [CommRing D] [IsDomain D] [Infinite D]
    {f : Polynomial D} (hf : f ≠ 0) : {q : D | f.eval q ≠ 0}.Infinite :=
  obstruction_nonvanishing_locus_infinite hf

/-- **Item 4, for any three propositions.** If `V_C` holds and `V_R` fails, the single-verdict
    coupling `(V_C ↔ V_NS) ∧ (V_C ↔ V_R)` is false, whatever `V_NS` is. -/
theorem verdicts_not_coupled {VanC VanNS VanR : Prop} (hC : VanC) (hR : ¬ VanR) :
    ¬ SingleVerdict VanC VanNS VanR :=
  single_verdict_refuted_by_counter_model hC hR

/-- A cost bounded by `C * n ^ k + C` has polynomial growth. The additive constant matters
    at `n = 0`: `n ↦ n + 1` has such a bound, and none of the form `C * n ^ k`. -/
theorem polyGrowth_of_le_pow_add {g : ℕ → ℕ} (h : ∃ C k : ℕ, ∀ n, g n ≤ C * n ^ k + C) :
    PolyGrowth g := by
  obtain ⟨C, k, hb⟩ := h
  refine ⟨2 * C, k, fun n => (hb n).trans ?_⟩
  have h1 : n ^ k ≤ (n + 1) ^ k := Nat.pow_le_pow_left (Nat.le_succ n) k
  have h2 : 1 ≤ (n + 1) ^ k := Nat.one_le_pow _ _ (Nat.succ_pos n)
  nlinarith [Nat.mul_le_mul_left C h1, Nat.mul_le_mul_left C h2]

/-- **Transseries grade separation on length-filtered skein systems, logical
    independence of the Toda counting-to-decision transfer, JVW-vs-Kummer
    locus mismatch + Zariski genericity, and refutation of single-verdict
    coupling across specializations**
    (`prop:skein-transseries-grade-and-counting-decision-barrier`). -/
theorem skein_transseries_grade_and_counting_decision_barrier
    {S V : Type} (sys : SkeinObservationSystem S V)
    {R : Type*} [CommRing R] [CharZero R]
    {D : Type*} [CommRing D] [IsDomain D] [Infinite D] :
    ((∀ P : S, sys.birthdayShadow P < Ordinal.omega0) ∧
      (∀ {lenFamily : ℕ → ℕ}, (∀ n, n ≤ lenFamily n) →
        LevelGeOne (horizonCostOfLen lenFamily) ∧
          ¬ ∃ C k : ℕ, ∀ n, horizonCostOfLen lenFamily n ≤ C * n ^ k + C) ∧
      (∀ (P : ℕ → S), (∀ n, sys.len (P n) = n) →
        (∀ n k, sys.obs (sys.step^[k] (P n)) = sys.obs sys.normalForm → physicalCost n ≤ k) →
        ∀ (poly : ℕ → ℕ), (∃ C k : ℕ, ∀ n, poly n ≤ C * n ^ k + C) →
          ∃ n, ¬ sys.PolyObservable poly (P n))) ∧
    ((∀ (W : CountingDecisionWorld), ¬ W.pEqNp → ¬ W.fpEqSharpP) ∧
      (∃ W : CountingDecisionWorld, ¬ W.Transfer) ∧
      (∃ W : CountingDecisionWorld, W.Transfer ∧ ¬ W.pEqNp ∧ ¬ W.fpEqSharpP) ∧
      (∀ [MatchingFacts], ¬ GenericTransfer)) ∧
    ((chiResidual : R) ≠ 0 ∧
      (4 ∈ jvwOrdersTeqQ ∧ 4 ∉ kummerDivisorsSix ∧
        6 ∈ kummerDivisorsSix ∧ 6 ∉ jvwOrdersTeqQ ∧
        jvwOrdersTeqQ ≠ kummerDivisorsSix ∧
        jvwOrdersTeqQ2 ≠ kummerDivisorsSix) ∧
      (∀ {f : Polynomial D}, f ≠ 0 → {q : D | f.eval q ≠ 0}.Infinite)) ∧
    (∀ {VanC VanNS VanR : Prop}, VanC → ¬ VanR →
      ¬ SingleVerdict VanC VanNS VanR) := by
  refine ⟨⟨sys.birthdayShadow_lt_omega0, ?_, ?_⟩,
    ⟨fun W h => W.fpNe_of_pNe h, transfer_not_entailed_by_toda,
      transfer_consistent_with_toda, fun [_] => generic_transfer_false⟩,
    ⟨chiResidual_ne_zero (R := R), ?_, fun hf => obstruction_nonvanishing_locus_infinite hf⟩,
    fun hC hR => verdicts_not_coupled hC hR⟩
  · intro lenFamily hlin
    exact ⟨horizonCostOfLen_levelGeOne hlin, fun h =>
      not_polyGrowth_of_superPolynomial (horizonCostOfLen_levelGeOne hlin)
        (polyGrowth_of_le_pow_add h)⟩
  · intro P hlen hcost poly hpoly
    by_contra hall
    simp only [not_exists, not_not] at hall
    refine not_polyGrowth_of_superPolynomial physicalCost_superPoly
      ((polyGrowth_of_le_pow_add hpoly).mono fun n => ?_)
    obtain ⟨k, hk, hobs⟩ := hall n
    rw [hlen] at hk
    exact (hcost n k hobs).trans hk
  · obtain ⟨h1, h2, h3, h4, h5, _, _, h8⟩ := jvw_orders_mismatch_kummer_six
    exact ⟨h1, h2, h3, h4, h5, h8⟩

end QOU.Information
