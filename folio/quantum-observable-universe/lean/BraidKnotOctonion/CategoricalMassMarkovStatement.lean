import BraidKnotOctonion.MarkovQuotientCounit
import BraidKnotOctonion.HeckeWedderburnAnyChar
import BraidKnotOctonion.SchenstedPartitionShape
import BraidKnotOctonion.WenzlSchurElementBridge
import HeckeTemperleyLieb.SytRowSuperstandard

/-!
# `prop:categorical-mass-markov` — the claims that make the mass definition sensible

The block *defines* the single-level mass as `|∫_A ρ(β)|`
(`QOU.SchurWeyl.MarkovQuotientCounit.singleLevelMass`); a definition is not proved.  What the
block asserts, and what is proved here or collected from the corpus, is:

1. the descended pairing `(x, y) ↦ ∫_A x y` on `A = H_n(q)/rad` is non-degenerate
   (`QOU.QBeta.MarkovTraceQuotient.quot_pairing_nondegenerate`), so `(A, ∫_A)` is Frobenius;
2. for `n ≥ 2` strands no algebra homomorphism `A → K` equals `∫_A`, so `∫_A` is not a bialgebra
   counit (`MarkovQuotientCounit.no_algHom_eq_quotTrace`, needs `CharZero`);
3. **new here** — for `n ≥ 3` strands the quotient is necessary: the pairing is degenerate on
   `H_n(q)` itself (`wtrace_degenerate_of_three_strands`).  The witness is the Wedderburn
   preimage of the unit of the block `(n-2, 1, 1)`, whose Ocneanu weight vanishes at
   `z = q³/(q²+1)`.  This generalises `OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal`
   from `H_3(q)` over `ℝ` to every `n ≥ 3` over every field.

Not bundled: the framing-corrected invariance of item 4 of the block is proved on the Jimbo
braid carrier (`BraidKnotOctonion.JonesNormalisation`: `jonesFn_conj`, `jonesFn_peel`,
`jonesFn_peel_neg`); relating `ρ(β)` on the braid group to the Hecke carrier here is open.
-/

namespace QOU.SchurWeyl.CategoricalMassMarkovStatement

open YoungDiagram QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep
open QOU.QBeta.MarkovTraceQuotient QOU.SchurWeyl.TraceQuotGeneric

variable {K : Type*} [Field K]

/-! ### Field forms of the `MarkovQuotientCounit` counit exclusion

`MarkovQuotientCounit` states the exclusion over a commutative ring (`wtraceOf`); over a field
`wtrace` is `wtraceOf` at `qi = q⁻¹` (`wtrace_apply_eq_wtraceOf`), which gives these. -/

/-- **The Ocneanu Markov trace at convention D is not multiplicative** on `H_{m+2}(q)`, over
any field, for `q ≠ 0` not a root of unity.  Field form of
`MarkovQuotientCounit.wtraceOf_not_multiplicative`. -/
theorem _root_.QOU.SchurWeyl.MarkovQuotientCounit.wtrace_not_multiplicative {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    ¬ ∀ x y : Hecke K q q⁻¹ (m + 1),
        wtrace q hq0 hq2 (m + 1) (x * y)
          = wtrace q hq0 hq2 (m + 1) x * wtrace q hq0 hq2 (m + 1) y := by
  intro h
  refine MarkovQuotientCounit.wtraceOf_not_multiplicative (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) m fun x y => ?_
  simpa only [wtrace_apply_eq_wtraceOf] using h x y

/-- **No algebra homomorphism `H_n(q)/rad → K` is the descended Markov trace** (`n ≥ 2`
strands, convention D).  Field form of `MarkovQuotientCounit.no_algHom_eq_quotTraceOf`. -/
theorem _root_.QOU.SchurWeyl.MarkovQuotientCounit.no_algHom_eq_quotTrace {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    ¬ ∃ ε : TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) →ₐ[K] K,
        ∀ a, ε a = quotTrace (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) a :=
  MarkovQuotientCounit.no_algHom_eq_quotTrace_of_not_multiplicative _ _
    (MarkovQuotientCounit.wtrace_not_multiplicative hq0 hq2 m)


/-- The hook shape `(m+1, 1, 1)`. -/
def hookThree (m : ℕ) : YoungDiagram :=
  YoungDiagram.ofRowLens [m + 1, 1, 1] (List.Pairwise.sortedGE (by simp [List.Pairwise]))

theorem hookThree_card (m : ℕ) : (hookThree m).cells.card = m + 2 + 1 := by
  rw [hookThree, card_cells_ofRowLens]; simp

theorem hookThree_rowLen_two (m : ℕ) : 0 < (hookThree m).rowLen 2 := by
  rw [hookThree, QOU.MathlibExt.WenzlSchurElementBridge.rowLen_ofRowLens_getD]
  · norm_num
  · simp

/-- **For `n ≥ 3` strands the Markov trace form is degenerate on `H_n(q)` itself**: over any
field, at generic `q`, there is a nonzero `x ∈ H_{m+3}(q)` with `∫ x b = 0` for every `b`. -/
theorem wtrace_degenerate_of_three_strands {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    ∃ x : Hecke K q q⁻¹ (m + 2), x ≠ 0 ∧
      ∀ b : Hecke K q q⁻¹ (m + 2), wtrace q hq0 hq2 (m + 2) (x * b) = 0 := by
  obtain ⟨lam₀, hlam₀⟩ := exists_partitionShape_eq (hookThree m) (hookThree_card m)
  set W := AnyChar.heckeWedderburnF q hq0 hq2 (m + 2)
  refine ⟨W.symm (Pi.single lam₀ 1), ?_, fun b => ?_⟩
  · intro h0
    have h1 := congrArg (fun y => W y lam₀) h0
    simp only [AlgEquiv.apply_symm_apply, Pi.single_eq_same, map_zero, Pi.zero_apply] at h1
    obtain ⟨T⟩ : Nonempty (StandardYoungTableau (partitionShape lam₀)) := inferInstance
    have h2 := congrFun (congrFun h1 T) T
    rw [Matrix.one_apply_eq, Matrix.zero_apply] at h2
    exact one_ne_zero h2
  · refine mem_rad_of_twoRow_blocks_vanish hq0 hq2 (m + 2) _ (fun d hd hrow => ?_) b
    obtain ⟨lam, rfl⟩ := exists_partitionShape_eq d hd
    have hne : lam ≠ lam₀ := by
      rintro rfl
      have := hookThree_rowLen_two m
      rw [← hlam₀] at this
      omega
    have h := congrFun (W.apply_symm_apply (Pi.single lam₀ 1)) lam
    rw [Pi.single_eq_of_ne hne] at h
    exact h

/-- **`prop:categorical-mass-markov`, the claims behind the definition.** Over a field `K` of
characteristic zero, at generic `q` (`q ≠ 0`, not a root of unity), with
`∫ = wtrace` the convention-D Jones–Markov trace and `A = H_n(q)/rad`:

1. (`n = m + 2 ≥ 2`) the pairing `∫_A x y` is non-degenerate on `A`;
2. (`n = m + 2 ≥ 2`) no algebra homomorphism `A → K` equals `∫_A` (so `∫_A` is not a
   bialgebra counit);
3. (`n = m + 3 ≥ 3`) the pairing `∫ x y` on `H_n(q)` itself is degenerate. -/
theorem categorical_mass_markov [CharZero K] {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    (∀ x : TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)), x ≠ 0 →
      ∃ y, quotTrace (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) (x * y) ≠ 0) ∧
    (¬ ∃ ε : TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) →ₐ[K] K,
        ∀ a, ε a = quotTrace (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) a) ∧
    (∃ x : Hecke K q q⁻¹ (m + 2), x ≠ 0 ∧
      ∀ b : Hecke K q q⁻¹ (m + 2), wtrace q hq0 hq2 (m + 2) (x * b) = 0) :=
  ⟨fun x hx => quot_pairing_nondegenerate _ _ x hx,
    MarkovQuotientCounit.no_algHom_eq_quotTrace hq0 hq2 m,
    wtrace_degenerate_of_three_strands hq0 hq2 m⟩

end QOU.SchurWeyl.CategoricalMassMarkovStatement
