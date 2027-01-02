import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic


/-!
# QOU.Archimedean.bar_apply_transfer — Bar-transfer principle

Generic transfer lemma: a property P bar-invariant on ℝ_{>0}
(P(q) ↔ P(q⁻¹)) satisfies the equivalence
  (∀ q > a, P(q)) ↔ (∀ q ∈ (0, a⁻¹), P(q)).
This halves the proof obligation for every bar-invariant predicate.

LaTeX label: `prop:bar-apply-transfer`

## References

- [leitner2026] §6/bar-apply-transfer
- [leitner2026] §6/bar-self-dual-confinement-band
-/

namespace QOU.Archimedean.BarApplyTransfer

/-- A property is **bar-invariant** if P(q) ↔ P(q⁻¹) for every q > 0. -/
def BarInvariant (P : ℝ → Prop) : Prop :=
  ∀ q : ℝ, 0 < q → (P q ↔ P q⁻¹)

/-- **Lower-bound transfer**: for a bar-invariant property,
    "P holds for all q > a" is equivalent to
    "P holds for all q ∈ (0, a⁻¹)". -/
-- Ref: [leitner2026] §6/bar-apply-transfer
theorem lower_bound_transfer
    {P : ℝ → Prop} (hP : BarInvariant P) {a : ℝ} (ha : 0 < a) :
    (∀ q : ℝ, a < q → P q) ↔ (∀ q : ℝ, 0 < q → q < a⁻¹ → P q) := by
  constructor
  · intro h q hq hqa
    have hqi : 0 < q⁻¹ := inv_pos.mpr hq
    have h1 : a < q⁻¹ := by
      rw [lt_inv_comm₀ ha hq]; exact hqa
    have hPi : P q⁻¹ := h q⁻¹ h1
    exact (hP q hq).mpr hPi
  · intro h q hqa
    have hq : 0 < q := lt_trans ha hqa
    have hqi : 0 < q⁻¹ := inv_pos.mpr hq
    have h1 : q⁻¹ < a⁻¹ := by
      have := (inv_lt_inv₀ hq ha).mpr hqa
      simpa using this
    have hPi : P q⁻¹ := h q⁻¹ hqi h1
    exact (hP q hq).mpr hPi

/-- A simpler form of the transfer lemma that avoids the iff:
    if P holds on (a, ∞) and P is bar-invariant, then P holds on
    (0, a⁻¹) (positive part). -/
-- Ref: [leitner2026] §6/bar-apply-transfer
theorem bar_apply_lower
    {P : ℝ → Prop} (hP : BarInvariant P) {a : ℝ} (ha : 0 < a)
    (h : ∀ q : ℝ, a < q → P q) :
    ∀ q : ℝ, 0 < q → q < a⁻¹ → P q := by
  intro q hq hqa
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq
  have h1 : a < q⁻¹ := by
    rw [lt_inv_comm₀ ha hq]; exact hqa
  have hPi : P q⁻¹ := h q⁻¹ h1
  exact (hP q hq).mpr hPi

/-- **Negation transfer**: a counterexample to P at q < a (with q > 0)
    transports along bar to a counterexample at q⁻¹ > a⁻¹. -/
-- Ref: [leitner2026] §6/bar-apply-transfer
theorem neg_transfer
    {P : ℝ → Prop} (hP : BarInvariant P) {a q : ℝ}
    (ha : 0 < a) (hq : 0 < q) (hqa : q < a) (hnotP : ¬ P q) :
    ¬ P q⁻¹ ∧ a⁻¹ < q⁻¹ := by
  refine ⟨fun h => hnotP ?_, ?_⟩
  · exact (hP q hq).mpr h
  · exact (inv_lt_inv₀ ha hq).mpr hqa

/-- **Bar-transfer principle** (Proposition):

    Combines the lower-bound transfer (part 1) and the negation
    transfer (part 3) into the headline statement. -/
-- Ref: [leitner2026] §6/bar-apply-transfer
theorem bar_apply_transfer
    {P : ℝ → Prop} (hP : BarInvariant P) {a : ℝ} (ha : 0 < a) :
    ((∀ q : ℝ, a < q → P q) ↔ (∀ q : ℝ, 0 < q → q < a⁻¹ → P q)) ∧
    ((∃ q : ℝ, 0 < q ∧ q < a ∧ ¬ P q) ↔ (∃ q : ℝ, a⁻¹ < q ∧ ¬ P q)) := by
  refine ⟨lower_bound_transfer hP ha, ⟨?_, ?_⟩⟩
  · rintro ⟨q, hq, hqa, hn⟩
    obtain ⟨h1, h2⟩ := neg_transfer hP ha hq hqa hn
    exact ⟨q⁻¹, h2, h1⟩
  · rintro ⟨q, hqa, hn⟩
    have hai : 0 < a⁻¹ := inv_pos.mpr ha
    have hq : 0 < q := lt_trans hai hqa
    refine ⟨q⁻¹, inv_pos.mpr hq, ?_, fun h => hn ((hP q hq).mpr h)⟩
    have := (inv_lt_inv₀ hq hai).mpr hqa
    simpa using this

/-! ### Part 2: two-sided extension -/

/-- **Part 2, first clause.** Symmetry alone does not extend a property beyond
    a symmetric interval: for `0 < a < 1`, the property `q ∈ (a, a⁻¹)` is
    bar-invariant, holds on `(a, a⁻¹)`, and fails at a positive point outside
    `[a, a⁻¹]`. -/
theorem two_sided_extension_fails {a : ℝ} (ha : 0 < a) (ha1 : a < 1) :
    BarInvariant (fun q => q ∈ Set.Ioo a a⁻¹) ∧
    (∀ q ∈ Set.Ioo a a⁻¹, q ∈ Set.Ioo a a⁻¹) ∧
    ∃ q : ℝ, 0 < q ∧ q ≠ a ∧ q ≠ a⁻¹ ∧ q ∉ Set.Ioo a a⁻¹ := by
  have hai : 1 < a⁻¹ := one_lt_inv₀ ha |>.mpr ha1
  refine ⟨?_, fun q hq => hq, a⁻¹ + 1, by linarith, by linarith, by linarith,
    fun h => by linarith [h.2]⟩
  intro q hq
  have hq' : 0 < q⁻¹ := inv_pos.mpr hq
  simp only [Set.mem_Ioo]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by simpa using (inv_lt_inv₀ (inv_pos.mpr ha) hq).mpr h2,
           (inv_lt_inv₀ hq ha).mpr h1⟩
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · have := (inv_lt_inv₀ (inv_pos.mpr ha) hq').mpr h2; simpa using this
    · have := (inv_lt_inv₀ hq' ha).mpr h1; simpa using this

/-- **Part 2, second clause.** Read "P is continuous on `ℝ_{>0}`" as: the set
    where `P` holds is open and closed in `ℝ_{>0}`. Since `ℝ_{>0}` is
    connected, such a `P` that holds somewhere holds everywhere; in particular
    a continuous `P` that holds on a non-empty `(a, a⁻¹)` holds on all of
    `ℝ_{>0}`. -/
theorem two_sided_extension_of_clopen {P : ℝ → Prop}
    (hP : IsClopen {x : Set.Ioi (0 : ℝ) | P x}) {a : ℝ} (ha : 0 < a) (ha1 : a < 1)
    (h : ∀ q ∈ Set.Ioo a a⁻¹, P q) : ∀ q : ℝ, 0 < q → P q := by
  haveI : PreconnectedSpace (Set.Ioi (0 : ℝ)) :=
    Subtype.preconnectedSpace isPreconnected_Ioi
  have hai : 1 < a⁻¹ := one_lt_inv₀ ha |>.mpr ha1
  rcases isClopen_iff.mp hP with h0 | h1
  · exfalso
    have hm : (⟨1, by norm_num⟩ : Set.Ioi (0 : ℝ)) ∈ {x : Set.Ioi (0 : ℝ) | P x} :=
      h 1 ⟨ha1, hai⟩
    rw [h0] at hm; exact hm
  · intro q hq
    have : (⟨q, hq⟩ : Set.Ioi (0 : ℝ)) ∈ {x : Set.Ioi (0 : ℝ) | P x} := by
      rw [h1]; trivial
    exact this

/-- **Full statement of `prop:bar-apply-transfer`.** For a bar-invariant `P` on `ℝ_{>0}` and
    `a > 0`:
    1. lower-bound transfer (iff);
    2. for `a < 1`: bar-invariance plus `P` on `(a, a⁻¹)` does not in general give `P` on
       `ℝ_{>0} \ {a, a⁻¹}` (a bar-invariant counterexample exists), while a continuous `P`
       (truth set clopen in `ℝ_{>0}`) that holds on `(a, a⁻¹)` holds on all of `ℝ_{>0}`;
    3. negation transfer (iff). -/
theorem bar_apply_transfer_statement
    {P : ℝ → Prop} (hP : BarInvariant P) {a : ℝ} (ha : 0 < a) :
    ((∀ q : ℝ, a < q → P q) ↔ (∀ q : ℝ, 0 < q → q < a⁻¹ → P q)) ∧
    (a < 1 →
      (∃ Q : ℝ → Prop, BarInvariant Q ∧ (∀ q ∈ Set.Ioo a a⁻¹, Q q) ∧
        ¬ (∀ q : ℝ, 0 < q → q ≠ a → q ≠ a⁻¹ → Q q)) ∧
      (IsClopen {x : Set.Ioi (0 : ℝ) | P x} → (∀ q ∈ Set.Ioo a a⁻¹, P q) →
        ∀ q : ℝ, 0 < q → P q)) ∧
    ((∃ q : ℝ, 0 < q ∧ q < a ∧ ¬ P q) ↔ (∃ q : ℝ, a⁻¹ < q ∧ ¬ P q)) := by
  refine ⟨(bar_apply_transfer hP ha).1, fun ha1 => ⟨?_, fun hc h =>
    two_sided_extension_of_clopen hc ha ha1 h⟩, (bar_apply_transfer hP ha).2⟩
  obtain ⟨hbar, hin, q, hq, hqa, hqai, hout⟩ := two_sided_extension_fails ha ha1
  exact ⟨fun q => q ∈ Set.Ioo a a⁻¹, hbar, hin, fun hall => hout (hall q hq hqa hqai)⟩

end QOU.Archimedean.BarApplyTransfer
