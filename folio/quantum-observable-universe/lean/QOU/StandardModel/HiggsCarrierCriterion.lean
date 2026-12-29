import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Which object does the Higgs carrier represent? Four criteria on `4₁`, `T(2,8)`, `L10n36`

Bean `qou-4tee`. Audit: `docs/audits/2026-12-26-higgs-carrier-criterion.md` (criteria preregistered
before this file). Owner ruling 2026-12-26 (card tap "The doublet; h is its A+ part", superseding the
2026-12-04 "leave both open"): the carrier stands for the doublet `H`, the boson `h` is its bar-even
`A₊` channel, so K1 is silent (`doublet_never_cp_fixed`) and `t28_unique_K2_K3_K4x` makes `T(2,8)` the
Higgs carrier; `4₁` stays the Higgs mass mechanism. Used by the N12 row, `def:higgs-boson`,
`def:higgs-field` and `ident:electroweak-higgs-torus-link-triplet`.

`def:antiparticle` is the CP image: mirror word and dual strand weights. An object is modelled as a
pair (word, weight), the weight `y` standing for the hypercharge on the strands; CP sends
`(w, y) ↦ (mirror w, -y)`.

* §1 `cp_fixed_weight_zero`: a CP-fixed object has `y = 0`. Hence `doublet_never_cp_fixed`: an object
  with `y ≠ 0` (the doublet `H`, `y = ½`, cleared to an integer weight) is never its own CP image,
  **for every word and every notion of word equivalence**. So "the carrier represents `H`" puts no
  condition on the word (criterion K1-H is silent). `scalar_cp_fixed_expSum`: if the object is the
  real scalar `h` (CP-fixed) and word equivalence preserves the exponent sum, the word has exponent
  sum `0` (criterion K1-h). The `T(2,8)` words have exponent sums `8`, `9`; `4₁`, `L10n36` have `0`.
* §2 Euler bookkeeping: `negChi g n = 2g + n - 2`; `negChi_two_components_even` (parity lemma);
  `genus_budget_forces_three` (`1 + 2 + g = 6`); `sewing_ratio_forces_negChi` (`D^{-χ(H)} = D⁴ D^{-χ(W)}`
  with `-χ(W) = 2` gives `-χ(H) = 6`, i.e. genus `3` on two components); `l10n36_fails_budget`
  (any two-component surface with `-χ ≤ 4` misses `6`).
* §3 The component exchange: `t28_exchange` (in `B₂`, conjugating `σ₀⁸` by `σ₀` returns the same word,
  and `σ₀` swaps the two strands, so the closure has an orientation-preserving symmetry exchanging
  its components); `fig8_one_orbit` (the closure permutation of `4₁` is one orbit).
* §4 `Cand`: the verdict table as decidable predicates. `no_candidate_h_two_comp_budget`: no candidate
  passes K1-h, K2 and K3 together. `t28_unique_K2_K3_K4x`: `T(2,8)` is the only one passing K2, K3 and
  the component-exchange custodial reading K4x.

Inputs that are cited, not formalised here (fields of `Cand.data`): the Seifert `-χ` of the braid
orientation (`4₁`: 1, classical; `T(2,8)`: 6, Burde–Zieschang ch. 7; `L10n36`: 4, probe
`n12_l10n36_genus`, other orientation `≤ 4`), and whether the two components are isotopic (`L10n36`:
square knot and unknot, Seifert genera 2 and 0 by knot Floer homology, probe
`higgs_carrier_criterion`). Exponent sums and component counts are computed here by `decide`.

Mathlib only, integers and lists, no division, no `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsCarrierCriterion

/-! ## §1 Object-matched CP self-conjugacy -/

/-- Words: letter `±(i+1)` is `σᵢ^{±1}`. -/
abbrev Word := List ℤ

def sgn (a : ℤ) : ℤ := if 0 < a then 1 else -1

def expSum (w : Word) : ℤ := (w.map sgn).sum

def mirror (w : Word) : Word := w.map (fun a => -a)

theorem sgn_neg {a : ℤ} (ha : a ≠ 0) : sgn (-a) = -sgn a := by
  unfold sgn
  split_ifs <;> omega

/-- The mirror negates the exponent sum of a word with no zero letter. -/
theorem expSum_mirror (w : Word) (hw : ∀ a ∈ w, a ≠ 0) : expSum (mirror w) = -expSum w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    have ha : a ≠ 0 := hw a (List.mem_cons_self ..)
    have ih' := ih (fun b hb => hw b (List.mem_cons_of_mem _ hb))
    simp only [expSum, mirror, List.map_cons, List.sum_cons] at ih' ⊢
    rw [sgn_neg ha, ih']
    ring

/-- A carrier object: a word and an integer strand weight (cleared hypercharge). -/
structure Obj where
  word : Word
  weight : ℤ

/-- The CP image: mirror word, dual (negated) weight. -/
def cp (x : Obj) : Obj := ⟨mirror x.word, -x.weight⟩

/-- `x` is its own CP image up to an equivalence `R` of words (braid isotopy of closures, or any
coarser relation). -/
def CPFixed (R : Word → Word → Prop) (x : Obj) : Prop :=
  R (cp x).word x.word ∧ (cp x).weight = x.weight

theorem cp_fixed_weight_zero (R : Word → Word → Prop) (x : Obj) (h : CPFixed R x) :
    x.weight = 0 := by
  have := h.2
  simp only [cp] at this
  omega

/-- **K1-H is silent.** A doublet (`y ≠ 0`) is never its own CP image, whatever the word and
whatever the word equivalence. -/
theorem doublet_never_cp_fixed (R : Word → Word → Prop) (w : Word) (y : ℤ) (hy : y ≠ 0) :
    ¬ CPFixed R ⟨w, y⟩ :=
  fun h => hy (cp_fixed_weight_zero R ⟨w, y⟩ h)

/-- **K1-h.** A CP-fixed scalar on a word with no zero letter has exponent sum `0`, provided the word
equivalence preserves the exponent sum (conjugacy and isotopy of closed braids at fixed strand
number do). -/
theorem scalar_cp_fixed_expSum (R : Word → Word → Prop)
    (hR : ∀ u v, R u v → expSum u = expSum v) (x : Obj) (hw : ∀ a ∈ x.word, a ≠ 0)
    (h : CPFixed R x) : expSum x.word = 0 := by
  have h1 := hR _ _ h.1
  simp only [cp] at h1
  rw [expSum_mirror _ hw] at h1
  omega

def fig8 : Word := [1, -2, 1, -2]
def t28 : Word := List.replicate 8 1
def t28B3 : Word := List.replicate 8 1 ++ [2]
def l10n36 : Word := [1, 1, 2, 2, 1, -3, -2, -2, -2, -3]

theorem expSum_candidates :
    expSum fig8 = 0 ∧ expSum t28 = 8 ∧ expSum t28B3 = 9 ∧ expSum l10n36 = 0 := by decide

theorem t28_nonzero : ∀ a ∈ t28, a ≠ 0 := by decide
theorem t28B3_nonzero : ∀ a ∈ t28B3, a ≠ 0 := by decide

/-- Neither `T(2,8)` word can carry a CP-fixed scalar. -/
theorem t28_not_scalar (R : Word → Word → Prop) (hR : ∀ u v, R u v → expSum u = expSum v)
    (y : ℤ) : ¬ CPFixed R ⟨t28, y⟩ ∧ ¬ CPFixed R ⟨t28B3, y⟩ := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have := scalar_cp_fixed_expSum R hR ⟨t28, y⟩ t28_nonzero h
    simp [expSum_candidates.2.1] at this
  · have := scalar_cp_fixed_expSum R hR ⟨t28B3, y⟩ t28B3_nonzero h
    simp [expSum_candidates.2.2.1] at this

/-! ## §2 Euler bookkeeping: budget, sewing, parity -/

/-- `-χ` of a connected orientable surface of genus `g` with `n` boundary circles. -/
def negChi (g n : ℕ) : ℤ := 2 * g + n - 2

/-- Parity lemma: a two-component carrier has even `-χ`, so even exponent in `D^{-χ}`. -/
theorem negChi_two_components_even (g : ℕ) : Even (negChi g 2) := ⟨g, by unfold negChi; ring⟩

/-- `4₁` (genus 1, one boundary circle) has odd `-χ = 1`. -/
theorem negChi_fig8 : negChi 1 1 = 1 := by decide

/-- Total genus 6 with W genus 1 and Z genus 2 leaves genus 3 for H. -/
theorem genus_budget_forces_three (g : ℕ) (h : 1 + 2 + g = 6) : g = 3 := by omega

/-- Sewing: `D^{-χ(H)} = D⁴ · D^{-χ(W)}` in a torsion-free exponent, with `-χ(W) = 2`. -/
theorem sewing_ratio_forces_negChi (eH : ℤ) (h : eH = 4 + negChi 1 2) : eH = 6 := by
  rw [h]; decide

/-- On two components, `-χ = 6` is genus 3. -/
theorem negChi_six_iff (g : ℕ) : negChi g 2 = 6 ↔ g = 3 := by unfold negChi; omega

/-- Any two-component surface with `-χ ≤ 4` (L10n36, both orientations) misses the budget. -/
theorem l10n36_fails_budget (g : ℕ) (h : negChi g 2 ≤ 4) : negChi g 2 ≠ 6 := by omega

/-! ## §3 The component exchange -/

def swapAt : ℕ → List ℕ → List ℕ
  | 0, a :: b :: l => b :: a :: l
  | i + 1, a :: l => a :: swapAt i l
  | _, l => l

/-- Strand labels after the word (positions). -/
def finalLabels : Word → List ℕ → List ℕ
  | [], l => l
  | a :: w, l => finalLabels w (swapAt (a.natAbs - 1) l)

/-- Free reduction of a word. -/
def freeReduce : Word → Word
  | [] => []
  | a :: w =>
    match freeReduce w with
    | b :: v => if a = -b then v else a :: b :: v
    | [] => [a]

/-- In `B₂`, `σ₀ · σ₀⁸ · σ₀⁻¹ = σ₀⁸` as words, and `σ₀` exchanges the two strands: the closure of
`σ₀⁸` has a symmetry exchanging its components (custodial K4x passes). -/
theorem t28_exchange :
    freeReduce ([1] ++ t28 ++ [-1]) = t28 ∧ finalLabels [1] [0, 1] = [1, 0] ∧
    finalLabels t28 [0, 1] = [0, 1] := by decide

/-- The closure permutation of `4₁` in `B₃` is a 3-cycle: one component. -/
theorem fig8_one_orbit :
    finalLabels fig8 [0, 1, 2] = [2, 0, 1] := by decide

/-! ## §4 The verdict table -/

inductive Cand | figEight | torus28 | linkL10n36
  deriving DecidableEq, Fintype, Repr

/-- Data per candidate: (word, components, `-χ` of the braid-orientation Seifert surface (cited),
maximal `-χ` over orientations (cited), components isotopic (cited; `none` for a knot)). -/
structure Data where
  word : Word
  comps : ℕ
  negChiBraid : ℤ
  negChiMax : ℤ
  compsIsotopic : Bool

def Cand.data : Cand → Data
  | .figEight => ⟨fig8, 1, 1, 1, false⟩
  | .torus28 => ⟨t28, 2, 6, 6, true⟩
  | .linkL10n36 => ⟨l10n36, 2, 4, 4, false⟩

/-- K1-h: CP-fixed scalar needs exponent sum 0. -/
def K1h (c : Cand) : Prop := expSum c.data.word = 0
/-- K2: two components. -/
def K2 (c : Cand) : Prop := c.data.comps = 2
/-- K3: `-χ = 6` on two components (genus 3, `H/W = D⁴`), in some orientation. -/
def K3 (c : Cand) : Prop := c.data.comps = 2 ∧ c.data.negChiMax = 6
/-- K4x: the custodial swap is a component exchange: two isotopic components. -/
def K4x (c : Cand) : Prop := c.data.comps = 2 ∧ c.data.compsIsotopic = true

instance (c : Cand) : Decidable (K1h c) := by unfold K1h; infer_instance
instance (c : Cand) : Decidable (K2 c) := by unfold K2; infer_instance
instance (c : Cand) : Decidable (K3 c) := by unfold K3; infer_instance
instance (c : Cand) : Decidable (K4x c) := by unfold K4x; infer_instance

/-- The component counts in the table are the computed ones. -/
theorem data_comps_computed :
    (finalLabels fig8 [0, 1, 2] = [2, 0, 1]) ∧ (finalLabels t28 [0, 1] = [0, 1]) ∧
    (finalLabels l10n36 [0, 1, 2, 3] ≠ [0, 1, 2, 3]) := by decide

/-- **"The carrier word represents h" is inconsistent with N12's two-component rule plus the genus
budget**: no candidate passes K1-h, K2 and K3. -/
theorem no_candidate_h_two_comp_budget : ∀ c : Cand, ¬ (K1h c ∧ K2 c ∧ K3 c) := by
  intro c; cases c <;> decide

/-- K1-h ∩ K2 is exactly L10n36; K2 ∩ K3 is exactly T(2,8). -/
theorem survivors :
    (∀ c : Cand, (K1h c ∧ K2 c) ↔ c = .linkL10n36) ∧
      (∀ c : Cand, (K2 c ∧ K3 c) ↔ c = .torus28) := by
  refine ⟨fun c => ?_, fun c => ?_⟩ <;> cases c <;> decide

/-- With the carrier representing the doublet (K1 silent), T(2,8) is the unique survivor of K2, K3
and K4x. -/
theorem t28_unique_K2_K3_K4x : ∀ c : Cand, (K2 c ∧ K3 c ∧ K4x c) ↔ c = .torus28 := by
  intro c; cases c <;> decide

end QOU.StandardModel.HiggsCarrierCriterion
