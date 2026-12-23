/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathWord
import BraidKnotOctonion.Topology.PL.Braiding.AngularEvents
import QOU.BraidsAndKnots.GenBraid.ReadsClass

set_option autoImplicit false

/-!
# The closed braid of data near the data of a closed braid

Part of the path half of the hard direction of Markov's theorem. Data in general position have a
closed braid: the closure of the word of any generic cut (`ClassIs`; all cuts read the same word,
`AngRead.word_cut_eq`). Granted the one-vertex move theorem (`MoveVertex`, the T3 braid thread),
this closed braid is the same for all data in general position in a box around the data of a closed
braid (`box_class`); call it the class of those data (`LocClass`). Then:

* `locClass_unique` — the class is unique;
* `locClass_of_generic` — the class of generic data is the closure of their word;
* `locClass_segment` — **along a straight segment of data of closed braids the class does not
  change**: the class is locally constant along the segment, and `[0, 1]` is connected.

No `sorry`, no axiom, no empirical input. The one-vertex move theorem enters as the hypothesis
`MoveVertex`, until it is proved.
-/

namespace QOU.MathlibExt.PL

open Set AngRead QOU.LinkCarrier

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D D₀ D₁ : Fin (m + 1) → ℕ → ℝ × ℝ}

/-- An admissible cut of every sector: `0 = c 0 < c 1 < ⋯ < c N = 1`. -/
structure CutOK (N : ℕ) (c : ℕ → ℝ) : Prop where
  one : 1 ≤ N
  zero : c 0 = 0
  last : c N = 1
  mono : ∀ a b, a < b → b ≤ N → c a < c b

variable (M σ) in
/-- **`β` is the closed braid of the data `D`**: some generic cut of `D` reads a word whose closure
is `β`. -/
def ClassIs (D : Fin (m + 1) → ℕ → ℝ × ℝ) (β : BraidClosure) : Prop :=
  ∃ N c, CutOK N c ∧ AngRead.Generic (M * N) σ (cutDat M N c σ D) ∧
    close (wordBraid (AngRead.word (M * N) σ (cutDat M N c σ D))) = β

lemma ClassIs.unique {β β' : BraidClosure} (h : ClassIs M σ D β) (h' : ClassIs M σ D β') :
    β = β' := by
  obtain ⟨N, c, hc, hG, rfl⟩ := h
  obtain ⟨N', c', hc', hG', rfl⟩ := h'
  rw [word_cut_eq hc.one hc.zero hc.last hc.mono hG hc'.one hc'.zero hc'.last hc'.mono hG']

/-- The uniform cut into `N` parts. -/
lemma cutOK_uniform {N : ℕ} (hN : 1 ≤ N) : CutOK N fun j => (j : ℝ) / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨hN, by simp, div_self hN'.ne', fun a b hab _ => ?_⟩
  exact div_lt_div_of_pos_right (by exact_mod_cast hab) hN'

/-- **Data in general position have a closed braid.** -/
lemma exists_classIs (hG : InGeneral M σ D) : ∃ β, ClassIs M σ D β := by
  obtain ⟨N, hN, hP⟩ := exists_part_generic hG
  refine ⟨_, N, _, cutOK_uniform hN, ?_, rfl⟩
  convert hP using 1

/-- The trivial cut. -/
lemma cutOK_one : CutOK 1 fun j => (j : ℝ) := ⟨le_rfl, by simp, by simp, fun a b h _ => by
  exact_mod_cast h⟩

lemma cutDat_one (D : Fin (m + 1) → ℕ → ℝ × ℝ) : cutDat M 1 (fun j => (j : ℝ)) σ D = D := by
  funext p k
  simp [cutDat, secAt, Nat.mod_one, Nat.div_one]

/-- **The closed braid of generic data in general position is the closure of their word.** -/
lemma classIs_of_generic (hG : AngRead.Generic M σ D) :
    ClassIs M σ D (close (wordBraid (AngRead.word M σ D))) :=
  ⟨1, _, cutOK_one, by rw [cutDat_one, Nat.mul_one]; exact hG, by rw [cutDat_one, Nat.mul_one]⟩

variable (M σ d) in
/-- **The one-vertex move theorem** (T3 braid thread), as a hypothesis: a `PathStep` keeps the
closed braid. -/
def MoveVertex : Prop :=
  ∀ (D₀ D₁ : Fin (m + 1) → ℕ → ℝ × ℝ) (β₀ β₁ : BraidClosure), PathStep M σ d D₀ D₁ →
    ClassIs M σ D₀ β₀ → ClassIs M σ D₁ β₁ → β₀ = β₁

variable (M σ) in
/-- **`β` is the class of the data `D`**: every data in general position in some box around `D`
have the closed braid `β`. -/
def LocClass (D : Fin (m + 1) → ℕ → ℝ × ℝ) (β : BraidClosure) : Prop :=
  ∃ ε > 0, ∀ x ∈ Path.Box (AngData.coords M D) ε, InGeneral M σ (dataOf x) →
    ClassIs M σ (dataOf x) β

/-- **The data of a closed braid have a class**, granted the one-vertex move theorem. -/
theorem box_class (hMV : MoveVertex M σ d) (h : AngData M σ d D) : ∃ β, LocClass M σ D β := by
  obtain ⟨ε, hε, H⟩ := exists_path_same h
  obtain ⟨x₀, hx₀, hG₀⟩ := exists_general (σ := σ) h.three (AngData.coords M D) hε
  obtain ⟨β, hβ⟩ := exists_classIs hG₀
  refine ⟨β, ε, hε, fun x hx hGx => ?_⟩
  suffices key : ∀ D', Relation.ReflTransGen (PathStep M σ d) (dataOf x₀) D' → ClassIs M σ D' β from
    key _ (H x₀ x hx₀ hx hG₀ hGx)
  intro D' hp
  induction hp with
  | refl => exact hβ
  | tail _ hst ih =>
    obtain ⟨_, _, _, _, _, _, hG'⟩ := id hst
    obtain ⟨β', hβ'⟩ := exists_classIs hG'
    exact (hMV _ _ _ _ hst ih hβ') ▸ hβ'

/-- A box around `D` and a box around data close to `D` share data in general position. -/
lemma exists_general_common (hM : 3 ≤ M) {x₀ x₁ : Coord m M → ℝ} {ε₀ ε₁ : ℝ} (hε₀ : 0 < ε₀)
    (hε₁ : 0 < ε₁) (h : ∀ c, |x₁ c - x₀ c| < ε₀ / 2) :
    ∃ x, x ∈ Path.Box x₀ ε₀ ∧ x ∈ Path.Box x₁ ε₁ ∧ InGeneral M σ (dataOf x) := by
  obtain ⟨x, hx, hG⟩ := exists_general (σ := σ) hM x₁ (lt_min (half_pos hε₀) hε₁)
  refine ⟨x, fun c => ?_, fun c => lt_of_lt_of_le (hx c) (min_le_right _ _), hG⟩
  calc |x c - x₀ c| = |(x c - x₁ c) + (x₁ c - x₀ c)| := by ring_nf
    _ ≤ |x c - x₁ c| + |x₁ c - x₀ c| := abs_add_le _ _
    _ < ε₀ / 2 + ε₀ / 2 := add_lt_add (lt_of_lt_of_le (hx c) (min_le_left _ _)) (h c)
    _ = ε₀ := by ring

/-- **The class is unique.** -/
lemma locClass_unique (hM : 3 ≤ M) {β β' : BraidClosure} (h : LocClass M σ D β)
    (h' : LocClass M σ D β') : β = β' := by
  obtain ⟨ε, hε, H⟩ := h
  obtain ⟨ε', hε', H'⟩ := h'
  obtain ⟨x, hx, hx', hG⟩ := exists_general_common (σ := σ) hM hε hε'
    (x₀ := AngData.coords M D) (x₁ := AngData.coords M D) fun c => by simpa using half_pos hε
  exact (H x hx hG).unique (H' x hx' hG)

/-- **The class of generic data of a closed braid is the closure of their word.** -/
theorem locClass_of_generic (h : AngData M σ d D) (hG : AngRead.Generic M σ D) :
    LocClass M σ D (close (wordBraid (AngRead.word M σ D))) := by
  obtain ⟨ε, hε, H⟩ := Metric.eventually_nhds_iff.1 (h.eventually_word hG)
  refine ⟨ε, hε, fun x hx _ => ?_⟩
  obtain ⟨hG', hw⟩ := H ((dist_pi_lt_iff hε).2 fun c => by rw [Real.dist_eq]; exact hx c)
  rw [← hw]
  exact classIs_of_generic hG'

lemma coords_mix (D₀ D₁ : Fin (m + 1) → ℕ → ℝ × ℝ) (s : ℝ) :
    AngData.coords M (fun q j => (1 - s) • D₀ q j + s • D₁ q j) =
      (1 - s) • AngData.coords M D₀ + s • AngData.coords M D₁ := by
  funext v
  unfold AngData.coords
  split_ifs with hv <;> simp [hv]

/-- **Along a straight segment of data of closed braids the class does not change.** -/
theorem locClass_segment (hMV : MoveVertex M σ d)
    (hA : ∀ s ∈ Icc (0 : ℝ) 1, AngData M σ d (fun q j => (1 - s) • D₀ q j + s • D₁ q j))
    {β₀ β₁ : BraidClosure} (h₀ : LocClass M σ D₀ β₀) (h₁ : LocClass M σ D₁ β₁) : β₀ = β₁ := by
  have hM : 3 ≤ M := (hA 0 ⟨le_rfl, zero_le_one⟩).three
  set mix : ℝ → Fin (m + 1) → ℕ → ℝ × ℝ := fun s q j => (1 - s) • D₀ q j + s • D₁ q j with hmix
  have hc : ∀ s : Icc (0 : ℝ) 1, ∃ β, LocClass M σ (mix s) β := fun s => box_class hMV (hA s s.2)
  let f : Icc (0 : ℝ) 1 → BraidClosure := fun s => (hc s).choose
  have hf : ∀ s : Icc (0 : ℝ) 1, LocClass M σ (mix s) (f s) := fun s => (hc s).choose_spec
  have hcont : Continuous fun s : ℝ => AngData.coords M (mix s) := by
    simp only [hmix, coords_mix]
    fun_prop
  have hlc : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro s
    obtain ⟨ε, hε, H⟩ := hf s
    have hg : Continuous fun s' : Icc (0 : ℝ) 1 => AngData.coords M (mix s') :=
      hcont.comp continuous_subtype_val
    have hev : ∀ᶠ s' : Icc (0 : ℝ) 1 in nhds s, ∀ c,
        |AngData.coords M (mix s') c - AngData.coords M (mix s) c| < ε / 2 := by
      filter_upwards [hg.continuousAt.eventually (Metric.ball_mem_nhds _ (half_pos hε))] with s' hs'
      intro c
      have := (dist_pi_lt_iff (half_pos hε)).1 (Metric.mem_ball.1 hs') c
      rwa [Real.dist_eq] at this
    filter_upwards [hev] with s' hs'
    obtain ⟨ε', hε', H'⟩ := hf s'
    obtain ⟨x, hx, hx', hG⟩ := exists_general_common (σ := σ) hM hε hε' hs'
    exact (H' x hx' hG).unique (H x hx hG)
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have e := hlc.apply_eq_of_isPreconnected isPreconnected_univ (x := ⟨0, le_rfl, zero_le_one⟩)
    (y := ⟨1, zero_le_one, le_rfl⟩) (mem_univ _) (mem_univ _)
  have e0 : mix 0 = D₀ := by funext q j; simp [hmix]
  have e1 : mix 1 = D₁ := by funext q j; simp [hmix]
  have k0 := hf ⟨0, le_rfl, zero_le_one⟩
  have k1 := hf ⟨1, zero_le_one, le_rfl⟩
  simp only [e0, e1] at k0 k1
  rw [locClass_unique hM h₀ k0, e, locClass_unique hM h₁ k1]

end QOU.MathlibExt.PL
