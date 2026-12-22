import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Powerset
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Nat.Choose.Basic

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
* `exists_highestWeight`: over any field, for every `Z` with `2 Z ≤ A` (i.e. `Z ≤ N`) there is a
  nonzero highest-weight state supported on the `Z`-proton sets, so the value above is attained
  at every `(Z, N)`, not only at the deuteron (rank–nullity: `C(A, Z−1) < C(A, Z)`).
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

/-! ## Every `(Z, N)` with `Z ≤ N` carries a highest-weight state -/

section Field

variable {K : Type*} [Field K]

/-- Extend a function on the `z`-proton sets by zero. -/
def extZ (z : ℕ) (w : {s : Finset (Fin A) // s.card = z} → K) : Finset (Fin A) → K :=
  fun s => if h : s.card = z then w ⟨s, h⟩ else 0

/-- The lowering operator from the `z`-proton sets to the `(z-1)`-proton sets. -/
def lowerZ (z : ℕ) :
    ({s : Finset (Fin A) // s.card = z} → K) →ₗ[K] ({t : Finset (Fin A) // t.card = z - 1} → K) where
  toFun w t := lowerOp (extZ z w) t.1
  map_add' w w' := by
    funext t; simp only [lowerOp, extZ, Pi.add_apply]
    rw [← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_
    split_ifs <;> simp
  map_smul' c w := by
    funext t; simp only [lowerOp, extZ, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    rw [mul_sum]; refine sum_congr rfl fun i _ => ?_
    split_ifs <;> simp

lemma choose_pred_lt {z : ℕ} (hz : 1 ≤ z) (h2 : 2 * z ≤ A) : A.choose (z - 1) < A.choose z := by
  obtain ⟨k, rfl⟩ : ∃ k, z = k + 1 := ⟨z - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have e := Nat.choose_succ_right_eq A k
  have hpos : 0 < A.choose k := Nat.choose_pos (by omega)
  have : A.choose k * (k + 1) < A.choose k * (A - k) :=
    Nat.mul_lt_mul_of_pos_left (by omega) hpos
  by_contra hc
  push_neg at hc
  have := Nat.mul_le_mul_right (k + 1) hc
  omega

/-- **Existence at every `(Z, N)` with `Z ≤ N`.** There is a nonzero state supported on the
`z`-proton sets that the lowering operator kills; on it `4 Q₀ = 2 (Z N + Z)`
(`pairDefect_of_lowerOp_eq_zero`). -/
theorem exists_highestWeight (z : ℕ) (h2 : 2 * z ≤ A) :
    ∃ v : Finset (Fin A) → K, lowerOp v = 0 ∧ (∀ s, s.card ≠ z → v s = 0) ∧
      ∃ s : Finset (Fin A), s.card = z ∧ v s ≠ 0 := by
  rcases Nat.eq_zero_or_pos z with rfl | hz
  · refine ⟨fun s => if s = ∅ then 1 else 0, ?_, ?_, ∅, rfl, by simp⟩
    · funext s
      simp only [lowerOp, Pi.zero_apply]
      exact sum_eq_zero fun i _ => by simp [insert_ne_empty]
    · intro s hs
      have : s ≠ ∅ := fun e => hs (by simp [e])
      simp [this]
  · have hlt : Module.finrank K ({t : Finset (Fin A) // t.card = z - 1} → K)
        < Module.finrank K ({s : Finset (Fin A) // s.card = z} → K) := by
      simp only [Module.finrank_fintype_fun_eq_card, Fintype.card_finset_len, Fintype.card_fin]
      exact choose_pred_lt hz h2
    obtain ⟨w, hw, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot (LinearMap.ker_ne_bot_of_finrank_lt (f := lowerZ (K := K) (A := A) z) hlt)
    rw [LinearMap.mem_ker] at hw
    obtain ⟨⟨s, hs⟩, hsw⟩ : ∃ s, w s ≠ 0 := by
      by_contra hc; push_neg at hc; exact hw0 (funext hc)
    refine ⟨extZ z w, ?_, ?_, s, hs, by simpa [extZ, hs] using hsw⟩
    · funext t
      by_cases ht : t.card = z - 1
      · exact congrFun hw ⟨t, ht⟩
      · simp only [lowerOp, Pi.zero_apply]
        refine sum_eq_zero fun i hi => ?_
        have hc : (insert i t).card = t.card + 1 := card_insert_of_notMem (mem_compl.mp hi)
        have : (insert i t).card ≠ z := by omega
        simp [extZ, this]
    · intro u hu; simp [extZ, hu]

end Field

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
