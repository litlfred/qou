import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Fin

/-!
# The T = 0 pair count: a bond count is the colour-diagonal part of an exchange sum

Work item `qou-qve5`. A state of `A` nucleons in isospin space is a vector
`v : Finset (Fin A) → R`, the amplitude of each proton set `s`.
The transposition `P_ij` acts by `(P_ij v) s = v (s.image (swap i j))`.

`pairDefect v s = Σ_{i,j} (v s − (P_ij v) s)` is the sum over ordered pairs of `1 − P_ij`,
so it equals `4 Q₀`, where `Q₀ = Σ_{i<j} (1 − P_ij)/2` counts T = 0 pairs.

* `pairDefect_eq`: `pairDefect v s = 2 (|s|·|sᶜ|·v s − exchOff v s)`.
  The first term is the colour-diagonal bond count `2 Z N` (`pairDefect_diag`);
  `exchOff` is the coherent (off-diagonal) part, which no colour-diagonal bond count sees.
* `pairDefect_of_lowerOp_eq_zero`: on a highest-weight vector (`lowerOp v = 0`) the
  off-diagonal part is exactly `−|s|·v s`, so `pairDefect v s = 2 (Z N + Z) v s`:
  `Q₀ = Z N / 2 + Z / 2` on the `T = |T_z|` multiplet (with `Z ≤ N`).
* `exists_highestWeight`: over any commutative ring, for every `Z` with `2 Z ≤ A` (i.e. `Z ≤ N`)
  the product of `Z` pair singlets is a highest-weight state with amplitude `1` on a `Z`-proton
  set, so the value above is attained at every `(Z, N)`, not only at the deuteron.
* `deuteron_pairDefect`: non-vacuity, the `A = 2` singlet is highest weight and
  carries one whole T = 0 pair (`4 Q₀ = 4`), where the colour-diagonal count gives `1/2`.

Generic commutative ring; no division.
-/

namespace QOU.Nuclear.IsospinExchange

open Finset

variable {A : ℕ} {R : Type*} [CommRing R]

/-- The isospin lowering operator in proton-set amplitudes. -/
def lowerOp (v : Finset (Fin A) → R) (s : Finset (Fin A)) : R :=
  ∑ i ∈ sᶜ, v (insert i s)

/-- The off-diagonal (coherent) part of the pair-exchange sum at `s`. -/
def exchOff (v : Finset (Fin A) → R) (s : Finset (Fin A)) : R :=
  ∑ j ∈ s, ∑ i ∈ sᶜ, v (insert i (s.erase j))

/-- `Σ_{i,j} (1 − P_ij)` over ordered pairs: four times the T = 0 pair count. -/
def pairDefect (v : Finset (Fin A) → R) (s : Finset (Fin A)) : R :=
  ∑ i, ∑ j, (v s - v (s.image (Equiv.swap i j)))

lemma mem_image_swap {s : Finset (Fin A)} {i j x : Fin A} :
    x ∈ s.image (Equiv.swap i j) ↔ Equiv.swap i j x ∈ s := by
  rw [Finset.mem_image]
  constructor
  · rintro ⟨y, hy, rfl⟩
    simpa using hy
  · intro h
    exact ⟨_, h, Equiv.swap_apply_self i j x⟩

lemma image_swap_of_iff {s : Finset (Fin A)} {i j : Fin A} (h : i ∈ s ↔ j ∈ s) :
    s.image (Equiv.swap i j) = s := by
  ext x
  rw [mem_image_swap, Equiv.swap_apply_def]
  split_ifs with h1 h2
  · subst h1; exact h.symm
  · subst h2; exact h
  · exact Iff.rfl

lemma image_swap_of_mem_not_mem {s : Finset (Fin A)} {i j : Fin A}
    (hi : i ∈ s) (hj : j ∉ s) :
    s.image (Equiv.swap i j) = insert j (s.erase i) := by
  ext x
  rw [mem_image_swap, Equiv.swap_apply_def, mem_insert, mem_erase]
  split_ifs with h1 h2
  · subst h1
    simp [hj, (show x ≠ j from fun e => hj (e ▸ hi))]
  · subst h2
    simp [hi]
  · simp [h1, h2]

/-- Applying the lowering operator after removing one proton, summed over the protons. -/
theorem sum_lowerOp_erase (v : Finset (Fin A) → R) (s : Finset (Fin A)) :
    ∑ j ∈ s, lowerOp v (s.erase j) = (s.card : R) * v s + exchOff v s := by
  unfold lowerOp exchOff
  have key : ∀ j ∈ s, ∑ i ∈ (s.erase j)ᶜ, v (insert i (s.erase j))
      = v s + ∑ i ∈ sᶜ, v (insert i (s.erase j)) := by
    intro j hj
    have hc : (s.erase j)ᶜ = insert j sᶜ := by
      ext x; by_cases hx : x = j <;> simp [hx, hj]
    rw [hc, sum_insert (by simpa using hj), insert_erase hj]
  rw [sum_congr rfl key, sum_add_distrib, sum_const, nsmul_eq_mul]

/-- On a highest-weight vector the coherent part is `−|s| · v s`. -/
theorem exchOff_of_lowerOp_eq_zero {v : Finset (Fin A) → R} (hv : lowerOp v = 0)
    (s : Finset (Fin A)) : exchOff v s = -((s.card : R) * v s) := by
  have h := sum_lowerOp_erase v s
  simp only [hv, Pi.zero_apply, sum_const_zero] at h
  linear_combination -h

/-- The pair-exchange sum splits into the colour-diagonal count and the coherent part. -/
theorem pairDefect_eq (v : Finset (Fin A) → R) (s : Finset (Fin A)) :
    pairDefect v s = 2 * ((s.card : R) * (sᶜ.card : R) * v s - exchOff v s) := by
  unfold pairDefect exchOff
  set f : Fin A → Fin A → R := fun i j => v s - v (s.image (Equiv.swap i j)) with hf
  have inner : ∀ i, ∑ j, f i j = ∑ j ∈ s, f i j + ∑ j ∈ sᶜ, f i j :=
    fun i => (sum_add_sum_compl s (f i)).symm
  rw [sum_congr rfl (fun i _ => inner i), ← sum_add_sum_compl s]
  have hss : ∀ i ∈ s, ∑ j ∈ s, f i j = 0 := fun i hi =>
    sum_eq_zero fun j hj => by simp [hf, image_swap_of_iff (iff_of_true hi hj)]
  have hcc : ∀ i ∈ sᶜ, ∑ j ∈ sᶜ, f i j = 0 := fun i hi =>
    sum_eq_zero fun j hj => by
      simp only [mem_compl] at hi hj
      simp [hf, image_swap_of_iff (iff_of_false hi hj)]
  have hsc : ∀ i ∈ s, ∑ j ∈ sᶜ, f i j = ∑ j ∈ sᶜ, (v s - v (insert j (s.erase i))) :=
    fun i hi => sum_congr rfl fun j hj => by
      simp [hf, image_swap_of_mem_not_mem hi (mem_compl.mp hj)]
  have hcs : ∀ i ∈ sᶜ, ∑ j ∈ s, f i j = ∑ j ∈ s, (v s - v (insert i (s.erase j))) :=
    fun i hi => sum_congr rfl fun j hj => by
      simp [hf, Equiv.swap_comm i j, image_swap_of_mem_not_mem hj (mem_compl.mp hi)]
  have h1 : ∑ i ∈ s, (∑ j ∈ s, f i j + ∑ j ∈ sᶜ, f i j)
      = ∑ i ∈ s, ∑ j ∈ sᶜ, (v s - v (insert j (s.erase i))) :=
    sum_congr rfl fun i hi => by rw [hss i hi, hsc i hi, zero_add]
  have h2 : ∑ i ∈ sᶜ, (∑ j ∈ s, f i j + ∑ j ∈ sᶜ, f i j)
      = ∑ i ∈ sᶜ, ∑ j ∈ s, (v s - v (insert i (s.erase j))) :=
    sum_congr rfl fun i hi => by rw [hcc i hi, hcs i hi, add_zero]
  rw [h1, h2]
  rw [sum_comm (s := sᶜ) (t := s)]
  simp only [sum_sub_distrib, sum_const, nsmul_eq_mul]
  ring

/-- **The T = 0 pair count on the `T = |T_z|` multiplet.** On a highest-weight vector,
`4 Q₀ = 2 (Z N + Z)`: the colour-diagonal count `Z N / 2` plus `Z / 2` coherent pairs. -/
theorem pairDefect_of_lowerOp_eq_zero {v : Finset (Fin A) → R} (hv : lowerOp v = 0)
    (s : Finset (Fin A)) :
    pairDefect v s = 2 * (((s.card : R) * (sᶜ.card : R) + (s.card : R)) * v s) := by
  rw [pairDefect_eq, exchOff_of_lowerOp_eq_zero hv]
  ring

/-- **The colour-diagonal entry is the bond count.** On the colouring basis vector at `s`,
the diagonal entry of `4 Q₀` is `2 Z N`: the p–n cut of the complete graph, nothing more. -/
theorem pairDefect_diag (s : Finset (Fin A)) :
    pairDefect (fun t => if t = s then (1 : R) else 0) s
      = 2 * ((s.card : R) * (sᶜ.card : R)) := by
  rw [pairDefect_eq]
  have : exchOff (fun t => if t = s then (1 : R) else 0) s = 0 := by
    unfold exchOff
    refine sum_eq_zero fun j _ => sum_eq_zero fun i hi => ?_
    have : insert i (s.erase j) ≠ s := fun e => (mem_compl.mp hi) (e ▸ mem_insert_self _ _)
    simp [this]
  simp [this]

/-! ## Every `(Z, N)` with `Z ≤ N` carries a highest-weight state

Ring-first, explicitly: pair the nucleons by an involution `σ` (fixed points are the
spectator neutrons), orient each pair by `pos`, and take the product of pair singlets
`|p n⟩ − |n p⟩` with the spectators all neutrons. In proton-set amplitudes that is
`singletProd σ pos S = (−1)^{#(S ∩ ¬pos)}` on the sets holding exactly one nucleon of
every pair and no spectator, and `0` elsewhere. -/

section Singlet

variable (σ : Fin A → Fin A) (pos : Fin A → Prop) [DecidablePred pos]

/-- A proton set holding exactly one nucleon of every pair and no spectator. -/
def SingletGood (S : Finset (Fin A)) : Prop :=
  (∀ x ∈ S, σ x ≠ x) ∧ ∀ x, σ x ≠ x → (x ∈ S ↔ σ x ∉ S)

instance (S : Finset (Fin A)) : Decidable (SingletGood σ S) := by
  unfold SingletGood; infer_instance

/-- The product of pair singlets, in proton-set amplitudes. -/
def singletProd (S : Finset (Fin A)) : R :=
  if SingletGood σ S then (-1) ^ (S.filter (fun x => ¬ pos x)).card else 0

variable {σ pos}

lemma singletGood_swap (hσ : ∀ x, σ (σ x) = x) {S : Finset (Fin A)} (hS : SingletGood σ S)
    {i : Fin A} (hi : i ∈ S) : SingletGood σ (insert (σ i) (S.erase i)) := by
  obtain ⟨h1, h2⟩ := hS
  have hne : σ i ≠ i := h1 i hi
  have hσi : σ i ∉ S := (h2 i hne).mp hi
  refine ⟨fun x hx => ?_, fun x hx => ?_⟩
  · rcases mem_insert.mp hx with rfl | hx
    · rw [hσ]; exact fun e => hne e.symm
    · exact h1 x (mem_of_mem_erase hx)
  · have key := h2 x hx
    by_cases hxi : x = i
    · subst hxi; simp [hne]; exact fun e => hne e.symm
    by_cases hxs : x = σ i
    · subst hxs; simp [hσ, hne, hi]; exact fun e => hne e.symm
    have hsx : σ x ≠ i := fun e => hxs (by rw [← e, hσ])
    have hsx' : σ x ≠ σ i := fun e => hxi (by rw [← hσ x, e, hσ])
    simp [mem_insert, mem_erase, hxi, hxs, hsx, hsx', key]

lemma singletProd_swap (hσ : ∀ x, σ (σ x) = x)
    (horient : ∀ x, σ x ≠ x → (pos x ↔ ¬ pos (σ x)))
    {S : Finset (Fin A)} (hS : SingletGood σ S) {i : Fin A} (hi : i ∈ S) :
    singletProd (R := R) σ pos (insert (σ i) (S.erase i)) = - singletProd σ pos S := by
  have hne : σ i ≠ i := hS.1 i hi
  have hσi : σ i ∉ S := (hS.2 i hne).mp hi
  have hS' := singletGood_swap hσ hS hi
  unfold singletProd
  rw [if_pos hS', if_pos hS]
  have hnm : σ i ∉ S.erase i := fun h => hσi (mem_of_mem_erase h)
  rw [filter_insert, filter_erase]
  by_cases hp : pos i
  · have hq : ¬ pos (σ i) := (horient i hne).mp hp
    have hnot : i ∉ S.filter (fun x => ¬ pos x) := by simp [hp]
    rw [if_pos hq, card_insert_of_notMem (by simp [hσi]), erase_eq_of_notMem hnot, pow_succ]
    ring
  · have hq : pos (σ i) := by
      by_contra hq; exact hp ((horient i hne).mpr hq)
    have hin : i ∈ S.filter (fun x => ¬ pos x) := by simp [hi, hp]
    rw [if_neg (not_not.mpr hq)]
    have hc := card_erase_add_one hin
    rw [← hc, pow_succ]
    ring

/-- The pairing step: if adding `i` to `s` gives a good set, then the partner `σ i` is
also outside `s`, and adding it instead flips the sign. -/
lemma singletProd_insert_partner (hσ : ∀ x, σ (σ x) = x)
    (horient : ∀ x, σ x ≠ x → (pos x ↔ ¬ pos (σ x)))
    {s : Finset (Fin A)} {i : Fin A} (hi : i ∉ s) (hg : SingletGood σ (insert i s)) :
    σ i ∉ s ∧ σ i ≠ i ∧
      singletProd (R := R) σ pos (insert (σ i) s) = - singletProd σ pos (insert i s) := by
  have hii : i ∈ insert i s := mem_insert_self i s
  have hne : σ i ≠ i := hg.1 i hii
  have hσs : σ i ∉ s := fun h => (hg.2 i hne).mp hii (mem_insert_of_mem h)
  refine ⟨hσs, hne, ?_⟩
  have e : insert (σ i) s = insert (σ i) ((insert i s).erase i) := by
    rw [erase_insert hi]
  rw [e, singletProd_swap hσ horient hg hii]

/-- **The singlet product is a highest-weight state**, over any commutative ring. -/
theorem singletProd_lowerOp (hσ : ∀ x, σ (σ x) = x)
    (horient : ∀ x, σ x ≠ x → (pos x ↔ ¬ pos (σ x))) :
    lowerOp (singletProd (R := R) σ pos) = 0 := by
  funext s
  simp only [lowerOp, Pi.zero_apply]
  set f : Fin A → R := fun i => singletProd σ pos (insert i s) with hf
  set G : Fin A → Prop := fun i => SingletGood σ (insert i s) with hG
  have f_of : ∀ i, ¬ G i → f i = 0 := fun i h => by simp [hf, singletProd, hG.symm ▸ h]
  have step : ∀ i ∈ sᶜ, G i → σ i ∈ sᶜ ∧ σ i ≠ i ∧ f (σ i) = - f i ∧ G (σ i) := fun i hi h => by
    obtain ⟨h1, h2, h3⟩ := singletProd_insert_partner (R := R) hσ horient (mem_compl.mp hi) h
    refine ⟨mem_compl.mpr h1, h2, h3, ?_⟩
    have e : insert (σ i) s = insert (σ i) ((insert i s).erase i) := by
      rw [erase_insert (mem_compl.mp hi)]
    show SingletGood σ (insert (σ i) s)
    rw [e]; exact singletGood_swap hσ h (mem_insert_self i s)
  refine sum_involution (fun i _ => if G i then σ i else i) ?_ ?_ ?_ ?_
  · intro i hi
    show f i + f (if G i then σ i else i) = 0
    by_cases h : G i
    · rw [if_pos h, (step i hi h).2.2.1]; ring
    · rw [if_neg h, f_of i h]; ring
  · intro i hi hf0
    show (if G i then σ i else i) ≠ i
    by_cases h : G i
    · rw [if_pos h]; exact (step i hi h).2.1
    · exact absurd (f_of i h) hf0
  · intro i hi
    show (if G i then σ i else i) ∈ sᶜ
    by_cases h : G i
    · rw [if_pos h]; exact (step i hi h).1
    · rw [if_neg h]; exact hi
  · intro i hi
    show (if G (if G i then σ i else i) then σ (if G i then σ i else i)
      else (if G i then σ i else i)) = i
    by_cases h : G i
    · rw [if_pos h, if_pos (step i hi h).2.2.2, hσ]
    · rw [if_neg h, if_neg h]

/-- The standard pairing `k ↔ z + k` for `k < z`; every other nucleon is a spectator. -/
def stdPair (z : ℕ) (x : Fin A) : Fin A :=
  if h : x.1 < z ∧ x.1 + z < A then ⟨x.1 + z, h.2⟩
  else if h' : z ≤ x.1 ∧ x.1 < 2 * z then ⟨x.1 - z, by omega⟩ else x

lemma stdPair_invol {z : ℕ} (h2 : 2 * z ≤ A) (x : Fin A) : stdPair z (stdPair z x) = x := by
  apply Fin.ext
  unfold stdPair
  by_cases h : x.1 < z ∧ x.1 + z < A
  · simp only [dif_pos h]
    rw [dif_neg (by omega), dif_pos (by omega)]
    simp
  · rw [dif_neg h]
    by_cases h' : z ≤ x.1 ∧ x.1 < 2 * z
    · rw [dif_pos h']
      rw [dif_pos (show (x.1 - z) < z ∧ x.1 - z + z < A by omega)]
      simp; omega
    · rw [dif_neg h', dif_neg h, dif_neg h']

lemma stdPair_orient {z : ℕ} (x : Fin A) (hx : stdPair z x ≠ x) :
    (x.1 < z ↔ ¬ (stdPair z x).1 < z) := by
  unfold stdPair at hx ⊢
  by_cases h : x.1 < z ∧ x.1 + z < A
  · simp only [dif_pos h]; omega
  · by_cases h' : z ≤ x.1 ∧ x.1 < 2 * z
    · simp only [dif_neg h, dif_pos h']; omega
    · simp [dif_neg h, dif_neg h'] at hx

/-- **Existence at every `(Z, N)` with `Z ≤ N`, over any commutative ring.** The product of
`z` pair singlets is killed by the lowering operator and has amplitude `1` on the proton set
`{0, …, z−1}`, of size `z`; there `4 Q₀ = 2 (Z N + Z)` (`pairDefect_of_lowerOp_eq_zero`). -/
theorem exists_highestWeight (z : ℕ) (h2 : 2 * z ≤ A) :
    ∃ v : Finset (Fin A) → R, lowerOp v = 0 ∧
      ∃ s : Finset (Fin A), s.card = z ∧ v s = 1 := by
  set S0 : Finset (Fin A) := (range z).attachFin (fun m hm => by
    simp only [mem_range] at hm; omega) with hS0
  have mem0 : ∀ x : Fin A, x ∈ S0 ↔ x.1 < z := fun x => by
    rw [hS0, mem_attachFin, mem_range]
  have good : SingletGood (stdPair z) S0 := by
    refine ⟨fun x hx => ?_, fun x hx => ?_⟩
    · rw [mem0] at hx
      intro e
      have := congrArg Fin.val e
      unfold stdPair at this
      rw [dif_pos (show x.1 < z ∧ x.1 + z < A by omega)] at this
      simp at this; omega
    · rw [mem0, mem0]
      unfold stdPair at hx ⊢
      by_cases h : x.1 < z ∧ x.1 + z < A
      · simp only [dif_pos h]; omega
      · by_cases h' : z ≤ x.1 ∧ x.1 < 2 * z
        · simp only [dif_neg h, dif_pos h']; omega
        · simp [dif_neg h, dif_neg h'] at hx
  refine ⟨singletProd (R := R) (stdPair z) (fun x => x.1 < z),
    singletProd_lowerOp (stdPair_invol h2) stdPair_orient, S0, ?_, ?_⟩
  · rw [hS0, card_attachFin, card_range]
  · unfold singletProd
    rw [if_pos good]
    have : S0.filter (fun x => ¬ x.1 < z) = ∅ :=
      filter_eq_empty_iff.mpr fun x hx => not_not.mpr ((mem0 x).mp hx)
    rw [this, card_empty, pow_zero]

end Singlet

/-- The deuteron singlet `|pn⟩ − |np⟩`. -/
def deuteronSinglet : Finset (Fin 2) → ℤ :=
  fun t => if t = {0} then 1 else if t = {1} then -1 else 0

theorem deuteronSinglet_lowerOp : lowerOp deuteronSinglet = 0 := by
  funext s
  revert s
  decide

/-- **Non-vacuity: the deuteron is one whole T = 0 pair.** `4 Q₀ = 4` on the singlet, while the
colour-diagonal count of the same state is `2 Z N = 2`, i.e. half a pair. -/
theorem deuteron_pairDefect : pairDefect deuteronSinglet {0} = 4 ∧ deuteronSinglet {0} = 1 := by
  refine ⟨?_, by decide⟩
  rw [pairDefect_of_lowerOp_eq_zero deuteronSinglet_lowerOp]
  decide

end QOU.Nuclear.IsospinExchange
