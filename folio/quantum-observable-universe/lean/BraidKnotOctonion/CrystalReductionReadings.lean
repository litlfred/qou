import MathlibExt.MisraMiwa.BasicCrystal

/-!
# Gröbner–Shirshov reduction and the crystal of restricted partitions: two readings

The completed Gröbner–Shirshov normal form of `H_n` is a product of descending runs
`c_k = σ_k σ_{k-1} ⋯`, one run for each `k = 0, …, n - 1`, the run `c_k` of some length `a_k ≤ k`.
Removing the last run is a reduction from `H_n` to `H_{n-1}`. A normal form is recorded here as
the list `[a_{n-1}, …, a_1, a_0]` of its run lengths, latest run first (`IsNF`).

The simple modules of `H_n` are labelled by the `e`-restricted partitions of `n`, which are the
vertices at depth `n` of the crystal `B(Λ₀)`; the crystal operators `f̃_i` add good nodes
(`MisraMiwa.Rows.Low`, `MisraMiwa.Rows.reach_iff`). The question is whether a reduction step can
be read as a crystal operator.

* **Strict reading** (`StrictReading e`): a rule `r` gives the step that adds the run of length
  `a` at position `k` the residue `r k a`; every normal form then spells a path of `f̃`s from `∅`
  (`Follows`), and every restricted partition is the end of such a path.
  `not_strictReading`: **this fails** unless `e` is `2` or `4`, already at three strands. The two
  normal forms of `H_2` must reach both partitions of `2`, so the step into `H_3` needs one
  residue that is good for `(2)` and for `(1,1)`; their addable nodes have contents `2, -1` and
  `1, -2`, which have no residue in common unless `e` divides `4`.
* **Loose reading** (`LooseReading e`): a map from normal forms onto the restricted partitions,
  sending the empty word to `∅`, under which adding a run is some `f̃_i`.
  `looseReading`: **this always holds** (`e ≠ 1`), because every partition has a good node to
  add (`exists_low_add`) and the good nodes of a partition lie in rows `≤` its number of nodes.

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-- Ref: [ariki2007finite] S. Ariki, Theorems 3.27 to 3.31
-- Ref: [bokut2001] L. A. Bokut, L.-S. Shiao, Gröbner–Shirshov bases for Coxeter groups
-/

set_option autoImplicit false

namespace QOU.BraidKnot.CrystalReduction

open Finset MisraMiwa MisraMiwa.Rows

variable {e : ℕ}

/-- A normal form, as its list of run lengths, latest run first: the run added at position `k`
has length at most `k`. -/
inductive IsNF : List ℕ → Prop
  | nil : IsNF []
  | cons {a : ℕ} {w : List ℕ} : IsNF w → a ≤ w.length → IsNF (a :: w)

/-- The word `w` spells, under the residue rule `r`, the path of crystal operators from `∅` that
ends at `l`. -/
inductive Follows (r : ℕ → ℕ → ZMod e) : List ℕ → Rows → Prop
  | nil : Follows r [] empty
  | cons {a : ℕ} {w : List ℕ} {l l' : Rows} :
      Follows r w l → Low l (r w.length a) l' → Follows r (a :: w) l'

/-- **The strict reading**: a residue rule, read from each reduction step, under which every
normal form spells a crystal path and every restricted partition is reached. -/
def StrictReading (e : ℕ) : Prop :=
  ∃ r : ℕ → ℕ → ZMod e, (∀ w, IsNF w → ∃ l, Follows r w l) ∧
    ∀ l, Restricted e l → ∃ w, IsNF w ∧ Follows r w l

/-- **The loose reading**: a map from normal forms onto the restricted partitions, sending the
empty word to `∅`, under which adding a run is a crystal operator. -/
def LooseReading (e : ℕ) : Prop :=
  ∃ φ : List ℕ → Rows, φ [] = empty ∧
    (∀ a w, IsNF (a :: w) → ∃ i : ZMod e, Low (φ w) i (φ (a :: w))) ∧
    ∀ l, Restricted e l → ∃ w, IsNF w ∧ φ w = l

/-! ### Facts about adding nodes -/

theorem Adds.unique {l l' l'' : Rows} {j : ℕ} (h : Adds l j l') (h' : Adds l j l'') :
    l' = l'' := ext fun k => by
  by_cases hk : k = j
  · subst hk; rw [h.1, h'.1]
  · rw [h.2 k hk, h'.2 k hk]

/-- The node added by `f̃_i` has residue `i`. -/
theorem low_residue {l l' : Rows} {i : ZMod e} (h : Low l i l') :
    ∃ j, Adds l j l' ∧ ((l.pos j : ℤ) : ZMod e) = i := by
  obtain ⟨j, h1, h2⟩ := h
  exact ⟨j, h1, (Maya.sig_eq_one_iff.1 h2.val).1⟩

/-- A node is added in a row at most the number of nodes. -/
theorem Adds.row_le_nodes {l l' : Rows} {j : ℕ} (h : Adds l j l') : j ≤ l.nodes := by
  obtain ⟨n, hn⟩ := l.fin
  have hjn : j ≤ n + j := by omega
  have h0 : l.len (n + j) = 0 := len_of_le l hn (by omega)
  rw [nodes_eq l h0, size]
  have hk : ∀ k ∈ range j, 1 ≤ l.len k := fun k hk => by
    have hk' := mem_range.1 hk
    have h1 := l'.anti hk'.le
    rw [h.2 k (by omega), h.1] at h1
    omega
  calc j = ∑ _k ∈ range j, 1 := by simp
    _ ≤ ∑ k ∈ range j, l.len k := sum_le_sum hk
    _ ≤ ∑ k ∈ range (n + j), l.len k :=
        sum_le_sum_of_subset (range_subset_range.2 hjn)

/-- **Every partition has a good node to add**: the node at the end of the first row is never
cancelled in the signature of its residue. -/
theorem exists_low_add (l : Rows) : ∃ (i : ZMod e) (l' : Rows), Low l i l' := by
  set c := l.pos 0 with hc
  have hgt : ∀ x, c < x → l.maya.bead x = false := fun x hx => l.bead_false_iff.2 fun j hj => by
    rcases Nat.eq_zero_or_pos j with rfl | h
    · omega
    · have := l.pos_lt h; omega
  have hc1 : Maya.sig l.maya (c : ZMod e) c = 1 :=
    Maya.sig_eq_one_iff.2 ⟨rfl, l.bead_iff.2 ⟨0, rfl⟩, hgt _ (by omega)⟩
  have hz : ∀ x, c < x → Maya.sig l.maya (c : ZMod e) x = 0 := fun x hx =>
    Maya.sig_of_eq (by rw [hgt x hx, hgt (x + 1) (by omega)])
  obtain ⟨m, hm⟩ := l.maya.left
  refine ⟨c, (exists_low_iff l _).2 (exists_isLow (Maya.sig_le _ _) (m := m - 1)
    (n := c + 1) (fun x hx => Maya.sig_of_eq (by rw [hm x (by omega), hm (x + 1) (by omega)]))
    (fun x hx => hz x (by omega)) (c := c) ?_)⟩
  rw [max_eq_right (by omega), part_one, hc1]
  norm_num

/-! ### The strict reading fails -/

theorem Follows.unique {r : ℕ → ℕ → ZMod e} {w : List ℕ} {l l' : Rows} (h : Follows r w l)
    (h' : Follows r w l') : l = l' := by
  induction h generalizing l' with
  | nil => cases h'; rfl
  | cons h1 h2 ih =>
    cases h' with
    | cons h1' h2' => obtain rfl := ih h1'; exact h2.unique h2'

theorem Follows.nodes {r : ℕ → ℕ → ZMod e} {w : List ℕ} {l : Rows} (h : Follows r w l) :
    l.nodes = w.length := by
  induction h with
  | nil => exact nodes_empty
  | cons _ h2 ih => rw [h2.nodes, ih, List.length_cons]

/-- The partition `(2)`. -/
def two : Rows := ⟨fun j => if j = 0 then 2 else 0, fun a b h => by
  simp only; split_ifs <;> omega, ⟨1, rfl⟩⟩

/-- The partition `(1, 1)`. -/
def oneOne : Rows := ⟨fun j => if j < 2 then 1 else 0, fun a b h => by
  simp only; split_ifs <;> omega, ⟨2, rfl⟩⟩

theorem two_nodes : two.nodes = 2 := by
  rw [nodes_eq two (n := 1) rfl]; simp [size, two]

theorem oneOne_nodes : oneOne.nodes = 2 := by
  rw [nodes_eq oneOne (n := 2) rfl, size, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_zero]
  rfl

/-- A node added to `(2)` has content `2` or `-1`. -/
theorem two_adds {j : ℕ} {l' : Rows} (h : Adds two j l') : two.pos j = 2 ∨ two.pos j = -1 := by
  rcases Nat.lt_or_ge j 2 with hj | hj
  · interval_cases j <;> simp [two, pos]
  · have h1 := l'.anti (show 1 ≤ j by omega)
    rw [h.1, h.2 1 (by omega)] at h1
    simp [two] at h1

/-- A node added to `(1, 1)` has content `1` or `-2`. -/
theorem oneOne_adds {j : ℕ} {l' : Rows} (h : Adds oneOne j l') :
    oneOne.pos j = 1 ∨ oneOne.pos j = -2 := by
  rcases Nat.lt_or_ge j 3 with hj | hj
  · interval_cases j
    · simp [oneOne, pos]
    · have h1 := l'.anti (show 0 ≤ 1 by omega)
      rw [h.1, h.2 0 (by omega)] at h1
      simp [oneOne] at h1
    · simp [oneOne, pos]
  · have h1 := l'.anti (show 2 ≤ j by omega)
    rw [h.1, h.2 2 (by omega)] at h1
    simp [oneOne] at h1

theorem cast_ne_of_not_dvd {x y : ℤ} (h : ¬ (e : ℤ) ∣ y - x) : (x : ZMod e) ≠ y := fun h' =>
  h ((ZMod.intCast_eq_intCast_iff_dvd_sub x y e).1 h')

theorem not_dvd {d : ℤ} (hd : d ≠ 0) (hd' : -4 ≤ d ∧ d ≤ 4) (h3 : d ≠ 3 ∧ d ≠ -3)
    (he : e ≠ 1 ∧ e ≠ 2 ∧ e ≠ 4) : ¬ (e : ℤ) ∣ d := by
  intro h
  have h1 : (e : ℤ) ≤ |d| := Int.le_of_dvd (abs_pos.2 hd) ((dvd_abs _ _).2 h)
  have h2 : e ≤ 4 := by rcases abs_cases d with ⟨h4, -⟩ | ⟨h4, -⟩ <;> omega
  obtain ⟨c, hc⟩ := h
  interval_cases e <;> simp at hc he <;> omega

/-- **The strict reading fails** unless `e` is `2` or `4` (for `e = 0`, that is `q` not a root
of unity, and for every `e ≥ 3` other than `4`): no residue rule read from the reduction steps
makes every normal form of `H_3` a crystal path while reaching both partitions of `2`. -/
theorem not_strictReading (he : e ≠ 1 ∧ e ≠ 2 ∧ e ≠ 4) : ¬ StrictReading e := by
  rintro ⟨r, hdef, honto⟩
  have r2 : Restricted e two := by
    rcases Nat.eq_zero_or_pos e with h0 | h0
    · exact .inl h0
    · refine .inr fun j => ?_
      have : 3 ≤ e := by omega
      simp only [two]; split_ifs <;> omega
  have r11 : Restricted e oneOne := by
    rcases Nat.eq_zero_or_pos e with h0 | h0
    · exact .inl h0
    · refine .inr fun j => ?_
      have : 3 ≤ e := by omega
      simp only [oneOne]; split_ifs <;> omega
  obtain ⟨w, hw, hfw⟩ := honto two r2
  obtain ⟨w', hw', hfw'⟩ := honto oneOne r11
  have hl : w.length = w'.length := by
    rw [← hfw.nodes, ← hfw'.nodes, two_nodes, oneOne_nodes]
  obtain ⟨l, hl1⟩ := hdef (0 :: w) (.cons hw (Nat.zero_le _))
  obtain ⟨l', hl1'⟩ := hdef (0 :: w') (.cons hw' (Nat.zero_le _))
  cases hl1 with
  | cons h1 h2 =>
    cases hl1' with
    | cons h1' h2' =>
      obtain rfl := h1.unique hfw
      obtain rfl := h1'.unique hfw'
      rw [← hl] at h2'
      obtain ⟨j, hj, hj'⟩ := low_residue h2
      obtain ⟨k, hk, hk'⟩ := low_residue h2'
      rw [← hk'] at hj'
      rcases two_adds hj with h3 | h3 <;> rcases oneOne_adds hk with h4 | h4 <;>
        rw [h3, h4] at hj' <;>
        exact cast_ne_of_not_dvd (not_dvd (by norm_num) (by norm_num) (by norm_num) he) hj'

/-! ### The loose reading holds -/

/-- **The loose reading holds** for every `e ≠ 1`: there is a map from normal forms onto the
restricted partitions under which adding a run is a crystal operator. -/
theorem looseReading (he : e ≠ 1) : LooseReading e := by
  have H : ∀ (μ : Rows) (a : ℕ), ∃ l' : Rows, (∃ i : ZMod e, Low μ i l') ∧
      ((∃ (i : ZMod e) (l'' : Rows), Adds μ a l'' ∧ Low μ i l'') → Adds μ a l') := by
    intro μ a
    by_cases h : ∃ (i : ZMod e) (l'' : Rows), Adds μ a l'' ∧ Low μ i l''
    · obtain ⟨i, l'', h1, h2⟩ := h
      exact ⟨l'', ⟨i, h2⟩, fun _ => h1⟩
    · obtain ⟨i, l', h1⟩ := exists_low_add (e := e) μ
      exact ⟨l', ⟨i, h1⟩, fun h' => absurd h' h⟩
  choose f hf hf' using H
  let φ : List ℕ → Rows := fun w => w.foldr (fun a μ => f μ a) empty
  have hφ : ∀ a w, φ (a :: w) = f (φ w) a := fun _ _ => rfl
  refine ⟨φ, rfl, fun a w _ => by rw [hφ]; exact hf _ _, ?_⟩
  intro l hl
  suffices key : ∀ N (l : Rows), l.nodes = N → Restricted e l →
      ∃ w, IsNF w ∧ φ w = l ∧ w.length = N by
    obtain ⟨w, h1, h2, -⟩ := key _ l rfl hl
    exact ⟨w, h1, h2⟩
  intro N
  induction N with
  | zero =>
    intro l hN hl
    by_cases h0 : l = empty
    · exact ⟨[], .nil, h0.symm, rfl⟩
    · obtain ⟨i, μ, h⟩ := exists_low he hl h0
      have := h.nodes; omega
  | succ N ih =>
    intro l hN hl
    by_cases h0 : l = empty
    · rw [h0, nodes_empty] at hN; omega
    obtain ⟨i, μ, h⟩ := exists_low he hl h0
    have hμ : μ.nodes = N := by have := h.nodes; omega
    obtain ⟨w, hw, hφw, hlen⟩ := ih μ hμ ((h.restricted_iff he).2 hl)
    obtain ⟨j, hj, -⟩ := low_residue h
    have hjN : j ≤ w.length := by rw [hlen, ← hμ]; exact Adds.row_le_nodes hj
    refine ⟨j :: w, .cons hw hjN, ?_, by rw [List.length_cons, hlen]⟩
    rw [hφ, hφw]
    exact Adds.unique (hf' μ j ⟨i, l, hj, h⟩) hj

/-- **Reduction and the crystal** (`prop:crystal-reduction-readings`): unless `e` is `2` or `4`,
the strict reading fails and the loose reading holds. -/
theorem crystal_reduction_readings (he : e ≠ 1 ∧ e ≠ 2 ∧ e ≠ 4) :
    ¬ StrictReading e ∧ LooseReading e :=
  ⟨not_strictReading he, looseReading he.1⟩

end QOU.BraidKnot.CrystalReduction
