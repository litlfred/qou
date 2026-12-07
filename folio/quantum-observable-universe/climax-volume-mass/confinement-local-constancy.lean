import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic


/-!
# QOU.BraidKnot.ConfinementLocalConstancy — local constancy of confinement

Real realisation, `Q ⊆ ℝ` open, finitely many blocks `ι`.  Block energies
`E(λ, q) = |u_λ(q)|` with `u_λ` continuous on `Q`; the block components of
`T_w` have sizes `comp λ q` continuous on `Q`.  The confinement level
`ℓ(K, q)` (`levelAt`) is the number of distinct nonzero energies up to the
largest energy of a block carrying `T_w`.  Off `ℬ ∪ Z_K`
(`phaseBoundaryCont`, `blockZeroSet`) the level is locally constant
(`ConfinementLocalConstancy`), by Steps 1–3 of the proof.

LaTeX: `\label{prop:confinement-local-constancy}`
-/

open Filter Topology

namespace QOU.BraidKnot

section Level

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Images of a finset under two maps with the same fibres have the same size. -/
theorem card_image_eq_of_iff {α β γ : Type*} [DecidableEq α] [DecidableEq β] [DecidableEq γ]
    (A : Finset α) (f : α → β) (g : α → γ)
    (h : ∀ a ∈ A, ∀ b ∈ A, f a = f b ↔ g a = g b) :
    (A.image f).card = (A.image g).card := by
  induction A using Finset.induction_on with
  | empty => simp
  | insert a A ha ih =>
    have ih' := ih (fun x hx y hy => h x (Finset.mem_insert_of_mem hx) y
      (Finset.mem_insert_of_mem hy))
    rw [Finset.image_insert, Finset.image_insert]
    have hiff : f a ∈ A.image f ↔ g a ∈ A.image g := by
      simp only [Finset.mem_image]
      constructor
      · rintro ⟨b, hb, hfb⟩
        exact ⟨b, hb, (h b (Finset.mem_insert_of_mem hb) a (Finset.mem_insert_self a A)).mp hfb⟩
      · rintro ⟨b, hb, hgb⟩
        exact ⟨b, hb, (h b (Finset.mem_insert_of_mem hb) a (Finset.mem_insert_self a A)).mpr hgb⟩
    by_cases hf : f a ∈ A.image f
    · rw [Finset.insert_eq_of_mem hf, Finset.insert_eq_of_mem (hiff.mp hf), ih']
    · rw [Finset.card_insert_of_notMem hf,
        Finset.card_insert_of_notMem (fun hg => hf (hiff.mpr hg)), ih']

/-- **Confinement level** from block energies `E` and the set `S` of blocks
    carrying `T_w`: the number of distinct nonzero energies `E_ℓ` up to the
    largest energy of a carrying block, i.e. the least `ℓ` with every carrying
    block in `J^ℓ` (for `T_w` carried by a block of nonzero energy). -/
noncomputable def confinementLevel (E : ι → ℝ) (S : Finset ι) : ℕ := by
  classical
  exact ((Finset.univ.filter (fun l => 0 < E l ∧ ∃ c ∈ S, E l ≤ E c)).image E).card

/-- The level depends only on the order pattern of the energies, which of
    them are nonzero, and the carrying blocks (Step 3 of the proof). -/
theorem confinementLevel_congr (E E' : ι → ℝ) (S : Finset ι)
    (hle : ∀ l m, E l ≤ E m ↔ E' l ≤ E' m) (hpos : ∀ l, 0 < E l ↔ 0 < E' l) :
    confinementLevel E S = confinementLevel E' S := by
  classical
  unfold confinementLevel
  have hfil : Finset.univ.filter (fun l => 0 < E l ∧ ∃ c ∈ S, E l ≤ E c) =
      Finset.univ.filter (fun l => 0 < E' l ∧ ∃ c ∈ S, E' l ≤ E' c) := by
    apply Finset.filter_congr
    intro l _
    simp only [hpos, hle]
  rw [hfil]
  exact card_image_eq_of_iff _ E E' (fun a _ b _ => by
    rw [le_antisymm_iff, le_antisymm_iff, hle, hle])

end Level

section LocalConstancy

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The phase-boundary set in `Q` for continuous shadow prices `u`: points
    where a not-identically-tied pair is tied in absolute value, or a
    not-identically-zero shadow price vanishes. -/
def phaseBoundaryCont (u : ι → ℝ → ℝ) (Q : Set ℝ) : Set ℝ :=
  {q | q ∈ Q ∧ ∃ l m, (∃ q₀ ∈ Q, |u l q₀| ≠ |u m q₀|) ∧ |u l q| = |u m q|} ∪
  {q | q ∈ Q ∧ ∃ l, (∃ q₀ ∈ Q, u l q₀ ≠ 0) ∧ u l q = 0}

/-- `Z_K`: points where a block component `e_λ(q) T_w` (here its size
    `comp λ q`) that is not identically zero vanishes. -/
def blockZeroSet (comp : ι → ℝ → ℝ) (Q : Set ℝ) : Set ℝ :=
  {q | q ∈ Q ∧ ∃ l, (∃ q₀ ∈ Q, comp l q₀ ≠ 0) ∧ comp l q = 0}

/-- The blocks carrying `T_w` at `q`. -/
noncomputable def carriers (comp : ι → ℝ → ℝ) (q : ℝ) : Finset ι := by
  classical
  exact Finset.univ.filter (fun l => comp l q ≠ 0)

/-- The confinement level `ℓ(K, q)` with block energies `E(λ, q) = |u_λ(q)|`. -/
noncomputable def levelAt (u comp : ι → ℝ → ℝ) (q : ℝ) : ℕ :=
  confinementLevel (fun l => |u l q|) (carriers comp q)

/-- A function continuous on an open `Q` that vanishes identically on `Q` or
    not at `q`, keeps its zero/nonzero status near `q`. -/
theorem eventually_zero_iff {f : ℝ → ℝ} {Q : Set ℝ} (hQ : IsOpen Q) (hf : ContinuousOn f Q)
    {q : ℝ} (hq : q ∈ Q) (h : (∃ q₀ ∈ Q, f q₀ ≠ 0) → f q ≠ 0) :
    ∀ᶠ q' in 𝓝 q, (f q' = 0 ↔ f q = 0) := by
  have hQn : ∀ᶠ q' in 𝓝 q, q' ∈ Q := hQ.mem_nhds hq
  by_cases hz : ∃ q₀ ∈ Q, f q₀ ≠ 0
  · have hfq := h hz
    have hcont : ContinuousAt f q := hf.continuousAt (hQ.mem_nhds hq)
    filter_upwards [hcont.eventually_ne hfq] with q' hq'
    exact ⟨fun h0 => absurd h0 hq', fun h0 => absurd h0 hfq⟩
  · push_neg at hz
    filter_upwards [hQn] with q' hq'
    rw [hz q' hq', hz q hq]

/-- **Local constancy of the confinement level**
    ([`prop:confinement-local-constancy`]).

    `Q ⊆ ℝ` open; the shadow prices `u λ` and the block-component sizes
    `comp λ` (`‖e_λ(q) T_w‖`) continuous on `Q` (no poles, semisimple).  At
    `q ∈ Q ∖ (ℬ ∪ Z_K)` there is an open `U ∋ q` on which `ℓ(K, ·)` is
    constant. -/
-- Ref: [leitner2026] climax-volume-mass/confinement-local-constancy
-- Ref: [leitner2026] knots-particles-confinement/confinement-level
theorem ConfinementLocalConstancy (u comp : ι → ℝ → ℝ) (Q : Set ℝ) (hQ : IsOpen Q)
    (hu : ∀ l, ContinuousOn (u l) Q) (hc : ∀ l, ContinuousOn (comp l) Q)
    (q : ℝ) (hq : q ∈ Q) (hB : q ∉ phaseBoundaryCont u Q) (hZ : q ∉ blockZeroSet comp Q) :
    ∃ U : Set ℝ, IsOpen U ∧ q ∈ U ∧ ∀ q' ∈ U, levelAt u comp q' = levelAt u comp q := by
  have hQn : ∀ᶠ q' in 𝓝 q, q' ∈ Q := hQ.mem_nhds hq
  have hcu : ∀ l, ContinuousAt (fun x => |u l x|) q :=
    fun l => ((hu l).continuousAt (hQ.mem_nhds hq)).abs
  -- Step 1a: the order of each pair of energies is locally constant.
  have hle : ∀ l m, ∀ᶠ q' in 𝓝 q, (|u l q'| ≤ |u m q'| ↔ |u l q| ≤ |u m q|) := by
    intro l m
    by_cases htie : ∃ q₀ ∈ Q, |u l q₀| ≠ |u m q₀|
    · have hne : |u l q| ≠ |u m q| := fun h => hB (Or.inl ⟨hq, l, m, htie, h⟩)
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · filter_upwards [(hcu l).eventually_lt (hcu m) hlt] with q' hq'
        exact ⟨fun _ => hlt.le, fun _ => hq'.le⟩
      · filter_upwards [(hcu m).eventually_lt (hcu l) hgt] with q' hq'
        exact ⟨fun h => absurd h (not_le.mpr hq'), fun h => absurd h (not_le.mpr hgt)⟩
    · push_neg at htie
      filter_upwards [hQn] with q' hq'
      rw [htie q' hq', htie q hq]
      exact ⟨fun _ => le_rfl, fun _ => le_rfl⟩
  -- Step 1b: which energies are nonzero is locally constant.
  have hpos : ∀ l, ∀ᶠ q' in 𝓝 q, (0 < |u l q'| ↔ 0 < |u l q|) := by
    intro l
    have h := eventually_zero_iff hQ (hu l) hq
      (fun hz h0 => hB (Or.inr ⟨hq, l, hz, h0⟩))
    filter_upwards [h] with q' hq'
    rw [abs_pos, abs_pos, ne_eq, ne_eq, hq']
  -- Step 2: the carrying blocks are locally constant.
  have hcar : ∀ l, ∀ᶠ q' in 𝓝 q, (comp l q' = 0 ↔ comp l q = 0) := fun l =>
    eventually_zero_iff hQ (hc l) hq (fun hz h0 => hZ ⟨hq, l, hz, h0⟩)
  have hall : ∀ᶠ q' in 𝓝 q, (∀ l m, (|u l q'| ≤ |u m q'| ↔ |u l q| ≤ |u m q|)) ∧
      (∀ l, (0 < |u l q'| ↔ 0 < |u l q|)) ∧ (∀ l, (comp l q' = 0 ↔ comp l q = 0)) := by
    refine (eventually_all.mpr fun l => eventually_all.mpr fun m => hle l m).and
      ((eventually_all.mpr hpos).and (eventually_all.mpr hcar))
  obtain ⟨U, hUsub, hUopen, hqU⟩ := mem_nhds_iff.mp hall
  refine ⟨U, hUopen, hqU, fun q' hq' => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hUsub hq'
  -- Step 3: the level is read off from these data.
  have hS : carriers comp q' = carriers comp q := by
    classical
    unfold carriers
    ext l
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, ne_eq]
    rw [h3 l]
  unfold levelAt
  rw [hS]
  exact confinementLevel_congr _ _ _ h1 h2

end LocalConstancy

/-- An eventually-constant function near `q` is constant on an open set
    around `q`. -/
theorem exists_open_of_eventually_const {R : Type*} [TopologicalSpace R]
    (ℓ : R → ℕ) (q : R) (h : ∀ᶠ y in nhds q, ℓ y = ℓ q) :
    ∃ U : Set R, IsOpen U ∧ q ∈ U ∧ ∀ q' ∈ U, ℓ q' = ℓ q := by
  obtain ⟨U, hUsub, hUopen, hqU⟩ := mem_nhds_iff.mp h
  exact ⟨U, hUopen, hqU, fun q' hq' => hUsub hq'⟩

end QOU.BraidKnot
