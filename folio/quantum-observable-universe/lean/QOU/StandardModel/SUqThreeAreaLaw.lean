import MathlibExt.WordLinkModel
import Mathlib.Data.Nat.Factorial.Basic
import QOU.QuantumGroup.SUqThreeHaarExists
import QOU.StandardModel.CubicalNoncommutingAreaLaw

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Area law at strong coupling for the quantum gauge group `SU_q(3)`

Each link of the four-dimensional cubic lattice carries the `*`-algebra of `SU_q(3)`, observables on
different links commute, and the expectation is the product of one state per link,
for example the Haar state. An observable is
written as a combination of words, one word in the matrix entries `u i j`, `(u i j)*` on each link;
`expect` evaluates the state on every link.

* `hol w i j` is the entry of the ordered product of `u` or `u*` along the edge word `w`, and
  `trace w` its trace.
* `action β q = (β/6)(tr U_q + tr U_q*)`, that is `(β/3) Re tr U_q`.
* `wilson n β q` is the exponential of the action, cut off after degree `n`.

`suq3_area_law`: for every real `q`, every `n`, every finite set of plaquettes and
`0 ≤ 27 β ≤ ρ / 110` with `ρ ≤ 1`, the mean of the `Rt × Rx` Wilson loop is at most
`3 ^ (2 (Rt + Rx) + 1) · (21/20) ^ (12 (Rt + Rx)) · ρ ^ (Rt Rx)` times the partition function in
absolute value, and the partition function is not `0`. The bound does not depend on `q`, `n` or the
lattice. The state `h` on a link is an argument. It may be any state invariant under the centre
`ℤ/3`; `suq3_haar_area_law` is the case of the Haar state. For `q ≠ 0` the Haar state exists
(`exists_haarState`), and `suq3_wilson_area_law` has no assumption on the state.
-/

namespace QOU.StandardModel.SUqThreeAreaLaw

open Finset PeelingAreaBound PeelingAreaBound.WordLink PeelingAreaBound.LocalModel
open QOU.QuantumGroup.SUqThree
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.StandardModel.CubicalNoncommutingAreaLaw

section Words

variable {E : Type*} [DecidableEq E] [DecidableEq (E → FreeMonoid Gen)]

/-- The absolute value on `ℂ`. -/
noncomputable def av : AbsoluteValue ℂ ℝ where
  toFun z := ‖z‖
  map_mul' := norm_mul
  nonneg' := norm_nonneg
  eq_zero' _ := norm_eq_zero
  add_le' := norm_add_le

/-- The entry `i k` of `u` on the link `s.1`, or of `u*` if the link is traversed backwards. -/
noncomputable def letter (s : E × Bool) (i k : Fin 3) : MonoidAlgebra ℂ (E → FreeMonoid Gen) :=
  MonoidAlgebra.single
    (Pi.mulSingle s.1 (FreeMonoid.of (if s.2 then (i, k, true) else (k, i, false)))) 1

/-- The holonomy along a word of edges. -/
noncomputable def hol : List (E × Bool) → Fin 3 → Fin 3 → MonoidAlgebra ℂ (E → FreeMonoid Gen)
  | [], i, j => if i = j then 1 else 0
  | s :: w, i, j => ∑ k, letter s i k * hol w k j

/-- The trace of the holonomy. -/
noncomputable def trace (w : List (E × Bool)) : MonoidAlgebra ℂ (E → FreeMonoid Gen) :=
  ∑ i, hol w i i

theorem size_letter (s : E × Bool) (i k : Fin 3) : size av (letter s i k) = 1 := by
  rw [letter, size_single]; exact norm_one (α := ℂ)

theorem size_one : size av (1 : MonoidAlgebra ℂ (E → FreeMonoid Gen)) = 1 := by
  rw [MonoidAlgebra.one_def, size_single]; exact norm_one (α := ℂ)

/-- The column sums of the sizes. -/
theorem sum_size_hol_le (w : List (E × Bool)) (j : Fin 3) :
    ∑ i, size av (hol w i j) ≤ 3 ^ w.length := by
  induction w with
  | nil =>
    have h : ∀ i, size av (hol ([] : List (E × Bool)) i j) = if i = j then 1 else 0 := fun i => by
      rw [hol]; split_ifs
      · exact size_one
      · exact size_zero av
    rw [sum_congr rfl fun i _ => h i]; simp
  | cons s w ih =>
    have h : ∀ i, size av (hol (s :: w) i j) ≤ 3 ^ w.length := fun i => by
      rw [hol]
      refine (size_sum av _ _).trans ((sum_le_sum fun k _ => ?_).trans ih)
      exact (size_mul av _ _).trans (by rw [size_letter, one_mul])
    refine (sum_le_sum fun i _ => h i).trans ?_
    rw [sum_const, card_univ, Fintype.card_fin, List.length_cons, pow_succ, nsmul_eq_mul]
    exact le_of_eq (by push_cast; ring)

theorem size_trace_le (w : List (E × Bool)) : size av (trace w) ≤ 3 ^ (w.length + 1) := by
  refine (size_sum av _ _).trans ?_
  have h : ∀ i, size av (hol w i i) ≤ 3 ^ w.length := fun i =>
    (single_le_sum (f := fun i' => size av (hol w i' i)) (fun _ _ => size_nonneg av _)
      (mem_univ i)).trans (sum_size_hol_le w i)
  refine (sum_le_sum fun i _ => h i).trans ?_
  rw [sum_const, card_univ, Fintype.card_fin, pow_succ, nsmul_eq_mul]
  exact le_of_eq (by push_cast; ring)

/-- For a nonempty word one factor `3` is saved. -/
theorem size_trace_cons_le (s : E × Bool) (w : List (E × Bool)) :
    size av (trace (s :: w)) ≤ 3 ^ (w.length + 1) := by
  refine (size_sum av _ _).trans ?_
  have h : ∀ i, size av (hol (s :: w) i i) ≤ 3 ^ w.length := fun i => by
    rw [hol]
    refine (size_sum av _ _).trans ((sum_le_sum fun k _ => ?_).trans (sum_size_hol_le w i))
    exact (size_mul av _ _).trans (by rw [size_letter, one_mul])
  refine (sum_le_sum fun i _ => h i).trans ?_
  rw [sum_const, card_univ, Fintype.card_fin, pow_succ, nsmul_eq_mul]
  exact le_of_eq (by push_cast; ring)

theorem letter_deg (s : E × Bool) (i k : Fin 3) : HasDeg wordDeg
    (if s.2 then Finsupp.single s.1 1 else -Finsupp.single s.1 1) (letter s i k) := by
  refine HasDeg.single fun e => ?_
  obtain ⟨e', b⟩ := s
  by_cases he : e = e'
  · subst he
    rw [Pi.mulSingle_eq_same, wordDeg, FreeMonoid.lift_eval_of]
    cases b <;> simp
  · rw [Pi.mulSingle_eq_of_ne he, map_one]
    cases b <;> simp [Ne.symm he]

/-- The degree of the holonomy is the chain of the word. -/
theorem hol_deg (w : List (E × Bool)) (i j : Fin 3) : HasDeg wordDeg (wch 3 w) (hol w i j) := by
  induction w generalizing i with
  | nil =>
    rw [hol]
    split_ifs
    · rw [MonoidAlgebra.one_def]; exact HasDeg.single fun e => by simp
    · exact fun g hg => absurd rfl hg
  | cons s w ih =>
    rw [hol, wch_cons]
    exact HasDeg.sum fun k _ => (letter_deg s i k).mul (ih k)

theorem trace_deg (w : List (E × Bool)) : HasDeg wordDeg (wch 3 w) (trace w) :=
  HasDeg.sum fun i _ => hol_deg w i i

theorem hol_mem {Y : Finset E} (w : List (E × Bool)) (hw : ∀ s ∈ w, s.1 ∈ Y) (i j : Fin 3) :
    hol w i j ∈ obs ℂ (FreeMonoid Gen) Y := by
  induction w generalizing i with
  | nil =>
    rw [hol]
    split_ifs
    · exact Submonoid.one_mem _
    · exact fun g hg => absurd rfl hg
  | cons s w ih =>
    rw [hol]
    refine obs_sum fun k _ => Submonoid.mul_mem _ ?_
      (ih (fun s' hs' => hw s' (List.mem_cons_of_mem _ hs')) k)
    intro g hg e he
    have : g = Pi.mulSingle s.1 (FreeMonoid.of (if s.2 then (i, k, true) else (k, i, false))) := by
      by_contra hn
      exact hg (Finsupp.single_eq_of_ne hn)
    rw [this]
    exact Pi.mulSingle_eq_of_ne (fun h => he (by rw [h]; exact hw s (List.mem_cons_self ..))) _

theorem trace_mem {Y : Finset E} (w : List (E × Bool)) (hw : ∀ s ∈ w, s.1 ∈ Y) :
    trace w ∈ obs ℂ (FreeMonoid Gen) Y := obs_sum fun i _ => hol_mem w hw i i

/-- The word traversed backwards. The trace along it is the adjoint of the trace along `w`. -/
def flip (w : List (E × Bool)) : List (E × Bool) := w.reverse.map fun s => (s.1, !s.2)

theorem wch_flip (w : List (E × Bool)) : wch 3 (flip w) = -wch 3 w := by
  have h : ∀ w : List (E × Bool), wch 3 (w.map fun s => (s.1, !s.2)) = -wch 3 w := by
    intro w
    induction w with
    | nil => simp
    | cons s w ih =>
      rw [List.map_cons, wch_cons, wch_cons, ih, neg_add]
      obtain ⟨e, b⟩ := s
      cases b <;> simp
  rw [flip, List.map_reverse, wch, List.map_reverse, List.sum_reverse]
  exact h w

/-- `(β/6)(tr U + tr U*)`. -/
noncomputable def action (β : ℝ) (w : List (E × Bool)) : MonoidAlgebra ℂ (E → FreeMonoid Gen) :=
  ((β / 6 : ℝ) : ℂ) • (trace w + trace (flip w))

/-- The exponential of the action without its term `1`, cut off after degree `n`. -/
noncomputable def expTail (n : ℕ) (β : ℝ) (w : List (E × Bool)) :
    MonoidAlgebra ℂ (E → FreeMonoid Gen) :=
  ∑ k ∈ range n, ((((k + 1).factorial : ℝ)⁻¹ : ℝ) : ℂ) • action β w ^ (k + 1)

theorem size_pow_le {f : MonoidAlgebra ℂ (E → FreeMonoid Gen)} {s : ℝ} (hf : size av f ≤ s)
    (k : ℕ) : size av (f ^ k) ≤ s ^ k := by
  induction k with
  | zero => rw [pow_zero, pow_zero, size_one]
  | succ k ih =>
    rw [pow_succ, pow_succ]
    exact (size_mul av _ _).trans (mul_le_mul ih hf (size_nonneg av _)
      (pow_nonneg ((size_nonneg av f).trans hf) _))

theorem av_real {a : ℝ} (ha : 0 ≤ a) : av (a : ℂ) = a := Complex.norm_of_nonneg ha

/-- A plaquette word has four letters, so the action has size at most `27 β`. -/
theorem size_action_le {β : ℝ} (hβ : 0 ≤ β) (w : List (E × Bool)) (hw : w.length = 4) :
    size av (action β w) ≤ 27 * β := by
  have h4 : ∀ w : List (E × Bool), w.length = 4 → size av (trace w) ≤ 81 := by
    intro w hw
    cases w with
    | nil => simp at hw
    | cons s w =>
      refine (size_trace_cons_le s w).trans (le_of_eq ?_)
      rw [← List.length_cons (a := s), hw]; norm_num
  refine (size_smul av _ _).trans ?_
  rw [av_real (by positivity)]
  have h1 := (size_add av (trace w) (trace (flip w))).trans
    (add_le_add (h4 w hw) (h4 _ (by simp [flip, hw])))
  have h2 := mul_le_mul_of_nonneg_left h1 (show 0 ≤ β / 6 by positivity)
  linarith

theorem size_expTail_le (n : ℕ) {β ρ : ℝ} (hβ : 0 ≤ β) (hρ1 : ρ ≤ 1) (h : 27 * β ≤ ρ / 110)
    (w : List (E × Bool)) (hw : w.length = 4) : size av (expTail n β w) ≤ ρ * (1 / 109) := by
  set s := 27 * β with hs
  have hs0 : 0 ≤ s := by positivity
  have h1 : size av (expTail n β w) ≤ ∑ k ∈ range n, s ^ (k + 1) := by
    refine (size_sum av _ _).trans (sum_le_sum fun k _ => ?_)
    refine (size_smul av _ _).trans ?_
    rw [av_real (by positivity)]
    have hf : (((k + 1).factorial : ℝ))⁻¹ ≤ 1 :=
      inv_le_one_of_one_le₀ (by exact_mod_cast Nat.succ_le_of_lt (Nat.factorial_pos _))
    calc _ ≤ 1 * s ^ (k + 1) := mul_le_mul hf (size_pow_le (size_action_le hβ w hw) _)
          (size_nonneg av _) zero_le_one
      _ = _ := one_mul _
  have h2 : ∀ n : ℕ, (1 - s) * ∑ k ∈ range n, s ^ (k + 1) ≤ s := by
    intro n
    have : (1 - s) * ∑ k ∈ range n, s ^ (k + 1) = s - s ^ (n + 1) := by
      induction n with
      | zero => simp
      | succ n ih => rw [sum_range_succ, mul_add, ih]; ring
    rw [this]
    linarith [pow_nonneg hs0 (n + 1)]
  have h3 := h2 n
  have h4 : 0 ≤ ∑ k ∈ range n, s ^ (k + 1) := sum_nonneg fun k _ => pow_nonneg hs0 _
  have h5 : s ≤ 1 / 110 := by linarith
  nlinarith

theorem expTail_mem {Y : Finset E} (n : ℕ) (β : ℝ) (w : List (E × Bool))
    (hw : ∀ s ∈ w, s.1 ∈ Y) : expTail n β w ∈ obs ℂ (FreeMonoid Gen) Y := by
  have hfl : ∀ s ∈ flip w, s.1 ∈ Y := by
    intro s hs
    obtain ⟨s', hs', rfl⟩ := List.mem_map.1 hs
    exact hw s' (List.mem_reverse.1 hs')
  refine obs_sum fun k _ => obs_smul _ (Submonoid.pow_mem _ (obs_smul _ ?_) _)
  have := obs_sum (Y := Y) (s := (univ : Finset Bool))
    (f := fun b => if b then trace w else trace (flip w)) fun b _ => by
      cases b
      · exact trace_mem _ hfl
      · exact trace_mem _ hw
  simpa using this

theorem expTail_multiples (n : ℕ) (β : ℝ) (w : List (E × Bool)) :
    expTail n β w ∈ multiples ℂ wordDeg (wch 3 w) := by
  refine Subring.sum_mem _ fun k _ => multiples_smul _ (Subring.pow_mem _ (multiples_smul _
    (Subring.add_mem _ ((trace_deg w).mem_multiples (n := 1) fun e => (one_mul _).symm)
      ((trace_deg (flip w)).mem_multiples (n := -1) fun e => ?_))) _)
  rw [wch_flip, Finsupp.neg_apply, neg_one_mul]

end Words

/-! ### The cubic lattice -/

variable {T : Type*} [AddCommGroup T] [DecidableEq T]
  [DecidableEq (Edge T (Fin 2) → FreeMonoid Gen)]

theorem pword_length (ε : Fin 2 → T) (q : Plaq T (Fin 2)) : (pword ε q).length = 4 := by
  cases q <;> rfl

theorem wch_support {E : Type*} [DecidableEq E] (w : List (E × Bool)) :
    (wch 3 w).support ⊆ letters w := by
  induction w with
  | nil => simp
  | cons s w ih =>
    rw [wch_cons]
    refine Finsupp.support_add.trans (union_subset ?_ (ih.trans ?_))
    · intro e he
      have : e = s.1 := by
        by_contra hn
        refine Finsupp.mem_support_iff.1 he ?_
        split_ifs <;> simp [Ne.symm hn]
      simp [letters, this]
    · intro e he
      simp only [letters, List.map_cons, List.toFinset_cons, mem_insert] at he ⊢
      exact Or.inr he

theorem side_length (x : ℤ × ℤ) (a b : Bool) (n : ℕ) :
    (side T (Fin 2) x a b n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [side, List.length_append, ih]; rfl

theorem rword_length (Rt Rx : ℕ) : (rword T (Fin 2) Rt Rx).length = 2 * (Rt + Rx) := by
  simp only [rword, List.length_append, List.length_reverse, side_length]; ring

theorem mem_side {x : ℤ × ℤ} {a b : Bool} {n : ℕ} {s : Edge T (Fin 2) × Bool}
    (hs : s ∈ side T (Fin 2) x a b n) : ∃ i < n, s.1 = .pe (x + i • u a) 0 a := by
  induction n with
  | zero => simp [side] at hs
  | succ n ih =>
    rw [side, List.mem_append, List.mem_singleton] at hs
    rcases hs with hs | rfl
    · obtain ⟨i, hi, h⟩ := ih hs; exact ⟨i, by omega, h⟩
    · exact ⟨n, by omega, rfl⟩

theorem mem_rword {Rt Rx : ℕ} {s : Edge T (Fin 2) × Bool} (hs : s ∈ rword T (Fin 2) Rt Rx) :
    s.1 ∈ sides T (Fin 2) Rt Rx := by
  simp only [rword, List.mem_append, List.mem_reverse] at hs
  simp only [sides, mem_union, mem_image, mem_range]
  rcases hs with ((hs | hs) | hs) | hs <;> obtain ⟨i, hi, h⟩ := mem_side hs <;> rw [h]
  · exact Or.inl (Or.inl (Or.inl ⟨i, hi, by simp [u]⟩))
  · exact Or.inr ⟨i, hi, by simp [u]⟩
  · exact Or.inl (Or.inl (Or.inr ⟨i, hi, by simp [u]⟩))
  · exact Or.inl (Or.inr ⟨i, hi, by simp [u]⟩)

/-- The exponential of `(β/3) Re tr U` on a plaquette, cut off after degree `n`. -/
noncomputable def wilson (n : ℕ) (β : ℝ) (ε : Fin 2 → T) (Λ : Finset (Cell T (Fin 2)))
    (q : cells Λ) : MonoidAlgebra ℂ (Edge T (Fin 2) → FreeMonoid Gen) :=
  1 + expTail n β (pword ε q.1)

/-- **`SU_q(3)` meets the hypotheses of the area law.** -/
noncomputable def model {q : ℝ} {h : SUq3 q → ℂ} (hh : IsCentral h) (n : ℕ) {β ρ : ℝ}
    (hβ : 0 ≤ β) (hρ1 : ρ ≤ 1) (hβρ : 27 * β ≤ ρ / 110) (ε : Fin 2 → T)
    (Λ : Finset (Cell T (Fin 2))) (Rt Rx : ℕ) {Y₀ : Finset (Edge T (Fin 2))}
    (hY : ∀ p, site ε Λ p ⊆ Y₀) (hYs : sides T (Fin 2) Rt Rx ⊆ Y₀) :
    LocalModel av (lbd (ZMod 3) ε (cells Λ)) (loop (ZMod 3) T (Fin 2) Rt Rx)
      (expect Y₀ fun w => h (wordVal _ w)) (site ε Λ) (sides T (Fin 2) Rt Rx)
      (fun p => expTail n β (pword ε p.1)) (trace (rword T (Fin 2) Rt Rx)) (ρ * (1 / 109))
      (3 ^ (2 * (Rt + Rx) + 1)) := by
  have hdeg : ∀ w, h (wordVal _ w) ≠ 0 → wordDeg w = 1 := by
    obtain ⟨ω, ω', h1, h3, hω⟩ := exists_cube_root
    exact deg_eq_one hh h1 h3 hω
  have hω3 := exists_cube_root.choose_spec.choose_spec.2.1
  have hω1 := exists_cube_root.choose_spec.choose_spec.2.2
  refine LocalModel.words av _ _ (site ε Λ) _ Y₀ _ wordDeg (by rw [map_one, hh.one])
    (fun w => norm_word_le hh.toIsState w) hdeg (fun p => ?_)
    ((loop_support Rt Rx).trans hYs) _ _
    (fun p => expTail_mem n β _ fun s hs => List.mem_toFinset.2 (List.mem_map_of_mem hs))
    (fun p => size_expTail_le n hβ hρ1 hβρ _ (pword_length ε p.1))
    (trace_mem _ fun s hs => mem_rword hs)
    ((size_trace_le _).trans (by rw [rword_length])) (by norm_num)
    (ψ := char3 hω3) (by rw [char3_one]; exact hω1) (fun p => ?_) ?_
  · rw [lbd, ← wch_pword 3]
    exact (wch_support _).trans (hY p)
  · rw [lbd, ← wch_pword 3]
    exact expTail_multiples n β _
  · rw [← wch_rword 3]
    exact trace_deg _

/-- **Area law for `SU_q(3)` at strong coupling**, uniform in `q`, in the lattice and in the cutoff
`n` of the exponential. -/
theorem suq3_area_law {q : ℝ} {h : SUq3 q → ℂ} (hh : IsCentral h) (n : ℕ) {β ρ : ℝ}
    (hβ : 0 ≤ β) (hρ1 : ρ ≤ 1) (hβρ : 27 * β ≤ ρ / 110) (ε : Fin 2 → T)
    (Λ : Finset (Cell T (Fin 2))) (Rt Rx : ℕ) {Y₀ : Finset (Edge T (Fin 2))}
    (hY : ∀ p, site ε Λ p ⊆ Y₀) (hYs : sides T (Fin 2) Rt Rx ⊆ Y₀) {L : List (cells Λ)}
    (hL : L.Nodup) (hall : ∀ p, p ∈ L) :
    expect Y₀ (fun w => h (wordVal _ w)) (L.map (wilson n β ε Λ)).prod ≠ 0 ∧
    ‖expect Y₀ (fun w => h (wordVal _ w))
        ((L.map (wilson n β ε Λ)).prod * trace (rword T (Fin 2) Rt Rx))‖ ≤
      3 ^ (2 * (Rt + Rx) + 1) * (21 / 20) ^ (12 * (Rt + Rx)) * ρ ^ (Rt * Rx) *
        ‖expect Y₀ (fun w => h (wordVal _ w)) (L.map (wilson n β ε Λ)).prod‖ := by
  have h0 : 0 ≤ ρ := by linarith
  have hr : Rates (4 * (2 * Fintype.card (Fin 2) + 1)) (1 / 109 : ℝ) (1 / 41) (21 / 20) := by
    rw [Fintype.card_fin]
    exact rates_dim_four (by norm_num) (by norm_num) (by norm_num)
  constructor
  · have m := model hh n hβ le_rfl (hβρ.trans (by linarith)) ε Λ Rt Rx hY hYs
    rw [one_mul] at m
    exact m.partition_ne_zero hr (card_nbrs_le ε Λ) hL hall
  · exact noncommuting_area_law_dim_four ε Λ Rt Rx (u := 1 / 41) (β := 21 / 20) (by norm_num)
      (by norm_num) (by norm_num) h0
      hρ1 (model hh n hβ hρ1 hβρ ε Λ Rt Rx hY hYs) hL hall

/-- The area law for the Haar state of `SU_q(3)`. -/
theorem suq3_haar_area_law {q : ℝ} {h : SUq3 q → ℂ} (hh : IsHaarState h) (n : ℕ) {β ρ : ℝ}
    (hβ : 0 ≤ β) (hρ1 : ρ ≤ 1) (hβρ : 27 * β ≤ ρ / 110) (ε : Fin 2 → T)
    (Λ : Finset (Cell T (Fin 2))) (Rt Rx : ℕ) {Y₀ : Finset (Edge T (Fin 2))}
    (hY : ∀ p, site ε Λ p ⊆ Y₀) (hYs : sides T (Fin 2) Rt Rx ⊆ Y₀) {L : List (cells Λ)}
    (hL : L.Nodup) (hall : ∀ p, p ∈ L) :
    expect Y₀ (fun w => h (wordVal _ w)) (L.map (wilson n β ε Λ)).prod ≠ 0 ∧
    ‖expect Y₀ (fun w => h (wordVal _ w))
        ((L.map (wilson n β ε Λ)).prod * trace (rword T (Fin 2) Rt Rx))‖ ≤
      3 ^ (2 * (Rt + Rx) + 1) * (21 / 20) ^ (12 * (Rt + Rx)) * ρ ^ (Rt * Rx) *
        ‖expect Y₀ (fun w => h (wordVal _ w)) (L.map (wilson n β ε Λ)).prod‖ :=
  suq3_area_law hh.isCentral n hβ hρ1 hβρ ε Λ Rt Rx hY hYs hL hall

/-- The Haar state of `SU_q(3)`. -/
noncomputable def haar {q : ℝ} (hq : q ≠ 0) : SUq3 q → ℂ := (exists_haarState hq).choose

theorem isHaarState_haar {q : ℝ} (hq : q ≠ 0) : IsHaarState (haar hq) :=
  (exists_haarState hq).choose_spec

/-- **Area law for lattice `SU_q(3)` with the Haar state on each link**, for every real `q ≠ 0`,
with no assumption on the state. -/
theorem suq3_wilson_area_law {q : ℝ} (hq : q ≠ 0) (n : ℕ) {β ρ : ℝ}
    (hβ : 0 ≤ β) (hρ1 : ρ ≤ 1) (hβρ : 27 * β ≤ ρ / 110) (ε : Fin 2 → T)
    (Λ : Finset (Cell T (Fin 2))) (Rt Rx : ℕ) {Y₀ : Finset (Edge T (Fin 2))}
    (hY : ∀ p, site ε Λ p ⊆ Y₀) (hYs : sides T (Fin 2) Rt Rx ⊆ Y₀) {L : List (cells Λ)}
    (hL : L.Nodup) (hall : ∀ p, p ∈ L) :
    expect Y₀ (fun w => haar hq (wordVal _ w)) (L.map (wilson n β ε Λ)).prod ≠ 0 ∧
    ‖expect Y₀ (fun w => haar hq (wordVal _ w))
        ((L.map (wilson n β ε Λ)).prod * trace (rword T (Fin 2) Rt Rx))‖ ≤
      3 ^ (2 * (Rt + Rx) + 1) * (21 / 20) ^ (12 * (Rt + Rx)) * ρ ^ (Rt * Rx) *
        ‖expect Y₀ (fun w => haar hq (wordVal _ w)) (L.map (wilson n β ε Λ)).prod‖ :=
  suq3_haar_area_law (isHaarState_haar hq) n hβ hρ1 hβρ ε Λ Rt Rx hY hYs hL hall

end QOU.StandardModel.SUqThreeAreaLaw
