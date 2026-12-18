import QOU.Observations.QCltMarkovCumulantBound

/-!
# The FMN cumulant bound for the Markov-trace generator sum, conditional on the tree-graph bound

`QCltMarkovCumulantBound.abs_kap_mom_le_fmn_shape` proves
`|κ_r(S_n)| ≤ (r−1)! · n · r^{r−2} · 8^{r−1} · A^r`. The extra `(r−1)!` comes from bounding
every joint cumulant of a word by `2^{r−1}(r−1)! A^r` and then counting words separately.

This file does the counting the way Féray–Méliot–Nikeghbali do: words and spanning trees
together. For a word `v : Fin r → Fin N` of letters, its *dependency graph* has the positions
as vertices and an edge `p — q` when `|v p − v q| ≤ 1` (`adj`). `trees v` is the set of its
spanning trees, each written as a parent function rooted at position `0`.

* `sum_card_trees`: **`Σ_v #trees(v) ≤ N · r^{r−1} · 3^{r−1}`**, over all `N^r` words of length
  `r`. A word together with a rooted spanning tree is determined by the root letter, the parent
  function on the other `r − 1` positions, and one of three offsets `{−1, 0, +1}` per edge.
  This is proved, with no hypothesis.
* `TreeGraphBound T`: the per-word inequality
  `|κ(v)| ≤ 2^{r−1} · A^r · #trees(v)` for every word, with `A = AB δ ε`.
  This is the per-word inequality behind FMN `thm:boundcumulant` (§4.2 of arXiv 1705.10485,
  proof cited there to their monograph [FMN16]) applied to the ordered word cumulant `cum`. **It is NOT proved here; it is a named
  hypothesis.**
* `abs_kap_mom_le_of_treeGraphBound`: under `TreeGraphBound T`, for `r ≥ 1`,
  `|κ_r(S_n)| ≤ n · r^r · 6^{r−1} · A^r`.
* `abs_kap_mom_le_fmn_of_treeGraphBound`: hence, for `r ≥ 2`,
  `|κ_r(S_n)| ≤ n · r^{r−2} · (2 · 12)^{r−1} · A^r`, i.e. the FMN `def:virtual` shape with
  `N = n`, `D = 12` and constant `1`, the shape of `QCltBerryEsseenCited.UniformCumulantBound`.

## Status of the hypothesis

FMN prove the per-word inequality for commuting bounded random variables. Their proof uses only
two facts about the joint moments: `|E[Π_{j∈B} X_j]| ≤ A^{|B|}` for every sub-family `B`, and
factorisation of the moment of a sub-family over the connected components of its induced
dependency graph. For the ordered word cumulant `cum` of `QCltMarkovCumulantsAllOrders` the
first is `abs_M_le` and the second is `M_factor` (a word factorises across an index it does
not use). Transferring their argument to the ordered, noncommutative setting is the open step.
Nothing here wires the conditional bound to `UniformCumulantBound`, which also needs a
probability measure (gap (a) of `QCltBerryEsseenCited`).

Why this is not routine: bounding `cum` by the triangle inequality on any single-pivot
moment–cumulant recursion, even keeping only gapless sub-words, cannot reach the FMN shape.
Such a bound counts chains of nested gapless sub-words. Its maximal chains alone (add one
position at a time, keeping the sub-word gapless) number `(r−1)!` orders times `Bell(r)`
restricted-growth value sequences, and `(r−1)! · Bell(r)` grows faster than `r^{r−2} C^r` for
every `C` (exact integer check: past `r = 108` for `C = 6`, past `r = 711` for `C = 24`).
This is a counting argument, not formalised; see
`computations/qclt/pivot_recursion_weight_probe.py`. The tree bound
needs the cancellation inside the Möbius sum.

No `sorry`, no axiom.
-/

namespace QOU.Observations.QCltMarkovTreeBound

open Finset
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound

/-! ## Spanning trees of the dependency graph of a word -/

section Trees

variable {N : ℕ}

/-- Letters at index distance at most `1`: an edge of the dependency graph. -/
def adj (a b : Fin N) : Prop := a.val ≤ b.val + 1 ∧ b.val ≤ a.val + 1

private instance decAdjFin {N : ℕ} (a b : Fin N) : Decidable (adj a b) := by
  unfold adj; infer_instance

private def decReachesZero {s : ℕ} (f : Fin (s + 1) → Fin (s + 1)) (p : Fin (s + 1)) :
    Decidable (∃ k : ℕ, f^[k] p = 0) :=
  decidable_of_iff (∃ k ∈ Finset.range (s + 2), f^[k] p = 0)
    ⟨fun ⟨k, _, hk⟩ => ⟨k, hk⟩,
     fun hex => by
       let k₀ := Nat.find hex
       have hk₀ : f^[k₀] p = 0 := Nat.find_spec hex
       have hmin : ∀ j < k₀, f^[j] p ≠ 0 := fun j hj => Nat.find_min hex hj
       have hinj : Set.InjOn (fun j : ℕ => f^[j] p) (Finset.range (k₀ + 1) : Set ℕ) := by
         intro a ha b hb hab
         simp only [Finset.coe_range, Set.mem_Iio] at ha hb
         dsimp only at hab
         by_contra hne
         rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
         · have hstep : f^[(k₀ - b) + a] p = 0 := by
             rw [Function.iterate_add_apply, hab, ← Function.iterate_add_apply,
               show (k₀ - b) + b = k₀ by omega, hk₀]
           exact hmin ((k₀ - b) + a) (by omega) hstep
         · have hstep : f^[(k₀ - a) + b] p = 0 := by
             rw [Function.iterate_add_apply, hab.symm, ← Function.iterate_add_apply,
               show (k₀ - a) + a = k₀ by omega, hk₀]
           exact hmin ((k₀ - a) + b) (by omega) hstep
       have hcard := Finset.card_le_card_of_injOn (fun j : ℕ => f^[j] p)
         (s := Finset.range (k₀ + 1)) (t := Finset.univ) (fun _ _ => Finset.mem_univ _) hinj
       simp only [Finset.card_range, Finset.card_univ, Fintype.card_fin] at hcard
       exact ⟨k₀, Finset.mem_range.mpr (by omega), hk₀⟩⟩

private instance decTreePred {N s : ℕ} (v : Fin (s + 1) → Fin N) (f : Fin (s + 1) → Fin (s + 1)) :
    Decidable (f 0 = 0 ∧ (∀ p, ∃ k : ℕ, f^[k] p = 0) ∧ ∀ p, p ≠ 0 → adj (v (f p)) (v p)) := by
  letI : ∀ p, Decidable (∃ k : ℕ, f^[k] p = 0) := decReachesZero f
  infer_instance

/-- The spanning trees of the dependency graph of a word `v`, each written as its parent function
rooted at position `0`: `f 0 = 0`, every position reaches `0` by iterating `f`, and every
non-root position is adjacent to its parent. -/
noncomputable def trees {s : ℕ} (v : Fin (s + 1) → Fin N) : Finset (Fin (s + 1) → Fin (s + 1)) :=
  univ.filter (fun f => f 0 = 0 ∧ (∀ p, ∃ k : ℕ, f^[k] p = 0) ∧ ∀ p, p ≠ 0 → adj (v (f p)) (v p))

theorem mem_trees {s : ℕ} (v : Fin (s + 1) → Fin N) (f : Fin (s + 1) → Fin (s + 1)) :
    f ∈ trees v ↔ f 0 = 0 ∧ (∀ p, ∃ k : ℕ, f^[k] p = 0) ∧ ∀ p, p ≠ 0 → adj (v (f p)) (v p) := by
  unfold trees
  simp

/-- The offset of a letter from its parent, as one of three symbols. -/
def code (a b : Fin N) : Fin 3 := if b.val < a.val then 0 else if b.val = a.val then 1 else 2

theorem eq_of_code (a b b' : Fin N) (h : adj a b) (h' : adj a b') (hc : code a b = code a b') :
    b = b' := by
  unfold adj at h h'
  unfold code at hc
  split_ifs at hc with h1 h2 h3 h4 h5 h6 <;>
    exact Fin.ext (by omega)

/-- A word is determined by its root letter, a spanning tree, and the offsets along its edges. -/
theorem eq_of_trees {s : ℕ} (v v' : Fin (s + 1) → Fin N) (f : Fin (s + 1) → Fin (s + 1))
    (hf : f ∈ trees v) (hf' : f ∈ trees v') (h0 : v 0 = v' 0)
    (hc : ∀ i : Fin s, code (v (f i.succ)) (v i.succ) = code (v' (f i.succ)) (v' i.succ)) :
    v = v' := by
  rw [mem_trees] at hf hf'
  obtain ⟨-, hreach, hadj⟩ := hf
  obtain ⟨-, -, hadj'⟩ := hf'
  funext p
  obtain ⟨k, hk⟩ := hreach p
  induction k generalizing p with
  | zero => simp only [Function.iterate_zero, id_eq] at hk; rw [hk]; exact h0
  | succ k ih =>
    rw [Function.iterate_succ_apply] at hk
    have hpar := ih (f p) hk
    by_cases hp : p = 0
    · rw [hp]; exact h0
    obtain ⟨i, rfl⟩ := Fin.exists_succ_eq.mpr hp
    have ha := hadj i.succ hp
    have ha' := hadj' i.succ hp
    rw [hpar] at ha
    have hci := hc i
    rw [hpar] at hci
    exact eq_of_code _ _ _ ha ha' hci

/-- **Counting words and trees together.** Over all `N^{s+1}` words of length `s + 1`,
`Σ_v #trees(v) ≤ N · (s+1)^s · 3^s`. -/
theorem sum_card_trees (s : ℕ) :
    ∑ v : Fin (s + 1) → Fin N, (trees v).card ≤ N * (s + 1) ^ s * 3 ^ s := by
  rw [← Finset.card_sigma]
  let Φ : (Σ _ : Fin (s + 1) → Fin N, Fin (s + 1) → Fin (s + 1)) →
      Fin N × (Fin s → Fin (s + 1)) × (Fin s → Fin 3) :=
    fun x => (x.1 0, fun i => x.2 i.succ, fun i => code (x.1 (x.2 i.succ)) (x.1 i.succ))
  have hinj : Set.InjOn Φ ↑(univ.sigma (fun v : Fin (s + 1) → Fin N => trees v)) := by
    rintro ⟨v, f⟩ hx ⟨v', f'⟩ hy hxy
    simp only [coe_sigma, coe_univ, Set.mem_sigma_iff, Set.mem_univ, mem_coe, true_and] at hx hy
    simp only [Φ, Prod.mk.injEq] at hxy
    obtain ⟨h0, hf, hc⟩ := hxy
    have hff : f = f' := by
      funext p
      refine Fin.cases ?_ (fun i => congrFun hf i) p
      rw [((mem_trees v f).mp hx).1, ((mem_trees v' f').mp hy).1]
    subst hff
    have hvv := eq_of_trees v v' f hx hy h0 (fun i => congrFun hc i)
    subst hvv
    rfl
  calc (univ.sigma (fun v : Fin (s + 1) → Fin N => trees v)).card
      ≤ (univ : Finset (Fin N × (Fin s → Fin (s + 1)) × (Fin s → Fin 3))).card :=
        Finset.card_le_card_of_injOn Φ (fun _ _ => mem_coe.mpr (mem_univ _)) hinj
    _ = N * (s + 1) ^ s * 3 ^ s := by
        simp [Fintype.card_prod, mul_assoc]

end Trees

/-! ## Word sums as sums over functions -/

section WordSums

theorem wsum_eq_sum_ofFn {ι K : Type*} [Fintype ι] [CommRing K] :
    ∀ (r : ℕ) (f : List ι → K), wsum r f = ∑ v : Fin r → ι, f (List.ofFn v)
  | 0, f => by simp [wsum]
  | r + 1, f => by
    rw [wsum_succ]
    rw [← (Fin.consEquiv (fun _ : Fin (r + 1) => ι)).sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl (fun b _ => ?_)
    rw [wsum_eq_sum_ofFn r]
    refine Finset.sum_congr rfl (fun v _ => ?_)
    simp [Fin.consEquiv, List.ofFn_succ]

end WordSums

/-! ## The conditional cumulant bound -/

section Conditional

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovCumulantsGeneral

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- **The tree-graph bound for the ordered word cumulants (hypothesis, not proved here).**
For every word `v` of length `s + 1`,
`|κ(v)| ≤ 2^s · A^{s+1} · #trees(v)`, `A = max(1, |δ|, |ε|) + |ε|`.
This is FMN `thm:boundcumulant`'s per-word inequality for `cum`. -/
def TreeGraphBound : Prop :=
  ∀ (N s : ℕ) (v : Fin (s + 1) → Fin N),
    |cum (M T N) (List.ofFn v)| ≤ 2 ^ s * AB δ ε ^ (s + 1) * ((trees v).card : ℝ)

theorem abs_D_le_of_treeGraphBound_aux (hT : TreeGraphBound T) (s k : ℕ) :
    |D T (s + 1) k| ≤ ((k + 1 : ℕ) : ℝ) * ((s + 1 : ℕ) : ℝ) ^ s * 3 ^ s *
      (2 ^ s * AB δ ε ^ (s + 1)) := by
  unfold D
  rw [wsum_eq_sum_ofFn]
  have hA : 0 ≤ 2 ^ s * AB δ ε ^ (s + 1) := by
    have := one_le_AB (δ := δ) (ε := ε); positivity
  calc |∑ v : Fin (s + 1) → Fin (k + 1),
          (if Fin.last k ∈ List.ofFn v then cum (M T (k + 1)) (List.ofFn v) else 0)|
      ≤ ∑ v : Fin (s + 1) → Fin (k + 1),
          |(if Fin.last k ∈ List.ofFn v then cum (M T (k + 1)) (List.ofFn v) else 0)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ v : Fin (s + 1) → Fin (k + 1), 2 ^ s * AB δ ε ^ (s + 1) * ((trees v).card : ℝ) := by
        refine Finset.sum_le_sum (fun v _ => ?_)
        split_ifs
        · exact hT _ s v
        · simp only [abs_zero]; positivity
    _ = 2 ^ s * AB δ ε ^ (s + 1) * ((∑ v : Fin (s + 1) → Fin (k + 1), (trees v).card : ℕ) : ℝ) := by
        rw [← Finset.mul_sum]; push_cast; rfl
    _ ≤ 2 ^ s * AB δ ε ^ (s + 1) * (((k + 1) * (s + 1) ^ s * 3 ^ s : ℕ) : ℝ) :=
        mul_le_mul_of_nonneg_left (by exact_mod_cast sum_card_trees s) hA
    _ = _ := by push_cast; ring

/-- Under the tree-graph bound, the new-word sum is bounded by `r^r 3^{r−1} 2^{r−1} A^r`. -/
theorem abs_D_le_of_treeGraphBound (hT : TreeGraphBound T) (s k : ℕ) :
    |D T (s + 1) k| ≤ ((s + 1 : ℕ) : ℝ) ^ (s + 1) * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1)) := by
  have hA : 0 ≤ 2 ^ s * AB δ ε ^ (s + 1) := by
    have := one_le_AB (δ := δ) (ε := ε); positivity
  have key : ∀ k, k ≤ s → |D T (s + 1) k| ≤
      ((s + 1 : ℕ) : ℝ) ^ (s + 1) * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1)) := by
    intro k hk
    refine (abs_D_le_of_treeGraphBound_aux T hT s k).trans ?_
    have hk' : ((k + 1 : ℕ) : ℝ) ≤ ((s + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : k + 1 ≤ s + 1)
    have hp : (0 : ℝ) ≤ ((s + 1 : ℕ) : ℝ) ^ s * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1)) := by
      positivity
    have e : ((s + 1 : ℕ) : ℝ) ^ (s + 1) * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1))
        = ((s + 1 : ℕ) : ℝ) * (((s + 1 : ℕ) : ℝ) ^ s * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1))) := by
      ring
    rw [e, show ((k + 1 : ℕ) : ℝ) * ((s + 1 : ℕ) : ℝ) ^ s * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1))
        = ((k + 1 : ℕ) : ℝ) * (((s + 1 : ℕ) : ℝ) ^ s * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1))) by ring]
    exact mul_le_mul_of_nonneg_right hk' hp
  rcases le_total k s with h | h
  · exact key k h
  · rw [D_const T s k h]; exact key s le_rfl

/-- **Conditional cumulant bound.** Under `TreeGraphBound T`, for every `n` and `r ≥ 1`,
`|κ_r(S_n)| ≤ n · r^r · 6^{r−1} · A^r`. -/
theorem abs_kap_mom_le_of_treeGraphBound (hT : TreeGraphBound T) (n r : ℕ) (hr : 1 ≤ r) :
    |kap (mom T n) r| ≤ n * ((r : ℝ) ^ r * 6 ^ (r - 1)) * AB δ ε ^ r := by
  obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
  rw [← Kap_eq_kap, Kap_eq_sum_D]
  calc |∑ k ∈ range n, D T (s + 1) k| ≤ ∑ k ∈ range n, |D T (s + 1) k| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _k ∈ range n, ((s + 1 : ℕ) : ℝ) ^ (s + 1) * 3 ^ s * (2 ^ s * AB δ ε ^ (s + 1)) :=
        Finset.sum_le_sum (fun k _ => abs_D_le_of_treeGraphBound T hT s k)
    _ = _ := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.add_sub_cancel,
          show (6 : ℝ) ^ s = 3 ^ s * 2 ^ s by rw [← mul_pow]; norm_num]
        ring

/-- **The FMN shape, conditional on the tree-graph bound.** Under `TreeGraphBound T`, for
`r ≥ 2`: `|κ_r(S_n)| ≤ n · r^{r−2} · (2 · 12)^{r−1} · A^r`. This is the bound of
`UniformCumulantBound` with `N = n`, `D = 12` and constant `1`. -/
theorem abs_kap_mom_le_fmn_of_treeGraphBound (hT : TreeGraphBound T) (n r : ℕ) (hr : 2 ≤ r) :
    |kap (mom T n) r| ≤ n * (r : ℝ) ^ (r - 2) * (2 * 12) ^ (r - 1) * AB δ ε ^ r := by
  refine (abs_kap_mom_le_of_treeGraphBound T hT n r (by omega)).trans ?_
  have hsq := sq_le_four_pow r (by omega)
  have hrr : (r : ℝ) ^ r = (r : ℝ) ^ (r - 2) * (r : ℝ) ^ 2 := by
    rw [← pow_add, show r - 2 + 2 = r by omega]
  have h24 : (2 * 12 : ℝ) ^ (r - 1) = 4 ^ (r - 1) * 6 ^ (r - 1) := by
    rw [← mul_pow]; norm_num
  rw [hrr, h24]
  have hA : 0 ≤ AB δ ε ^ r := by have := one_le_AB (δ := δ) (ε := ε); positivity
  have hn : (0 : ℝ) ≤ n := by positivity
  have hp : (0 : ℝ) ≤ (r : ℝ) ^ (r - 2) * 6 ^ (r - 1) := by positivity
  have := mul_le_mul_of_nonneg_left hsq (mul_nonneg (mul_nonneg hn hp) hA)
  nlinarith [this]

end Conditional

end QOU.Observations.QCltMarkovTreeBound
