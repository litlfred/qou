/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.GelfandZetlinTrace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The first three labels of a standard tableau

Content block:
[`prop:jet-convergence-classical-limit`](../../mass-archimedean-realisation/jet-convergence-classical-limit.md).

The labels `1, 2, 3` of a standard tableau of `μ` form a tableau of one of the shapes `(3)`,
`(2, 1)`, `(1, 1, 1)`. The number of tableaux of `μ` that extend a given tableau of `ν ⊢ 3` is the
multiplicity of `S^ν` in the restriction of `S^μ` to `S_3`. We compare these multiplicities.

Let `c_i` be the content of the label `i`. Summing over the tableaux of `μ ⊢ n` computes traces of
products of Jucys–Murphy elements. The trace of `J_n²` is `(n - 1) d + (n - 1)(n - 2) θ`, where `d`
is the number of tableaux and `θ` the character at a 3-cycle, and `2 θ = Σ c_2 c_3`. Since the
eigenvalues of `J_n` are integers, the trace of `J_n²` is not negative, so `θ ≥ - d / (n - 2)`. As
`c_2 c_3` is `2` on a row or a column and `-1` on a hook, there cannot be many more hooks than rows
and columns: `hook_le`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.FirstThreeLabels

open Equiv Finset Module MonoidAlgebra
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.GelfandZetlinTrace
open QOU.BraidKnot.JucysMurphy (jucysMurphy)

/-- The number of standard tableaux of `μ` in which the labels `2` and `3` have the contents `a` and
`b`. Contents determine a tableau, so for the contents of a tableau of `ν ⊢ 3` this counts its
extensions to `μ`. -/
noncomputable def extensions (μ : YoungDiagram) (a b : ℤ) : ℕ :=
  (univ.filter fun T : SYT μ => contentVec T 1 = a ∧ contentVec T 2 = b).card

/-- The multiplicity of the trivial representation `S^(3)`. -/
noncomputable abbrev row (μ : YoungDiagram) : ℕ := extensions μ 1 2

/-- The multiplicity of the standard representation `S^(2,1)`. -/
noncomputable abbrev hook (μ : YoungDiagram) : ℕ := extensions μ 1 (-1)

/-- The multiplicity of the sign representation `S^(1,1,1)`. -/
noncomputable abbrev column (μ : YoungDiagram) : ℕ := extensions μ (-1) (-2)

variable {m : ℕ}

/-- The character of `S^μ`. -/
private noncomputable def χ (i : PartitionIndex (m + 3)) (g : Perm (Fin (m + 3))) : ℚ :=
  LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) i.2).asAlgebraHom (single g 1))

private theorem χ_mul_comm (i : PartitionIndex (m + 3)) (g h : Perm (Fin (m + 3))) :
    χ i (g * h) = χ i (h * g) := by
  have e : ∀ g h : Perm (Fin (m + 3)), (single (g * h) (1 : ℚ) : MonoidAlgebra ℚ _) =
      single g 1 * single h 1 := fun g h => by rw [single_mul_single, one_mul]
  rw [χ, χ, e, e, map_mul (spechtRepAt (k := ℚ) i.2).asAlgebraHom,
    map_mul (spechtRepAt (k := ℚ) i.2).asAlgebraHom, LinearMap.trace_mul_comm]

private theorem χ_conj (i : PartitionIndex (m + 3)) {g h : Perm (Fin (m + 3))} (hc : IsConj g h) :
    χ i g = χ i h := by
  obtain ⟨c, rfl⟩ := isConj_iff.1 hc
  rw [χ_mul_comm, ← mul_assoc, inv_mul_cancel, one_mul]

private theorem χ_threeCycle (i : PartitionIndex (m + 3)) {g h : Perm (Fin (m + 3))}
    (hg : g.IsThreeCycle) (hh : h.IsThreeCycle) : χ i g = χ i h :=
  χ_conj i (Perm.isConj_iff_cycleType_eq.2 (hg.trans hh.symm))

private def f0 : Fin (m + 3) := ⟨0, by omega⟩
private def f1 : Fin (m + 3) := ⟨1, by omega⟩
private def f2 : Fin (m + 3) := ⟨2, by omega⟩

private theorem f01 : (f0 : Fin (m + 3)) ≠ f1 := by simp [f0, f1]
private theorem f02 : (f0 : Fin (m + 3)) ≠ f2 := by simp [f0, f2]
private theorem f12 : (f1 : Fin (m + 3)) ≠ f2 := by simp [f1, f2]

private theorem jm1 : jucysMurphy (k := ℚ) (m + 3) f1 = single (swap f0 f1) 1 := by
  have h : univ.filter (fun j : Fin (m + 3) => j.val < (f1 : Fin (m + 3)).val) = {f0} := by
    ext j; simp only [f0, f1, Finset.mem_filter, Finset.mem_univ, true_and, mem_singleton, Fin.ext_iff]; omega
  rw [jucysMurphy, h, sum_singleton]

private theorem jm2 : jucysMurphy (k := ℚ) (m + 3) f2 =
    single (swap f0 f2) 1 + single (swap f1 f2) 1 := by
  have h : univ.filter (fun j : Fin (m + 3) => j.val < (f2 : Fin (m + 3)).val) = {f0, f1} := by
    ext j
    simp only [f0, f1, f2, Finset.mem_filter, Finset.mem_univ, true_and, mem_singleton, mem_insert, Fin.ext_iff]
    omega
  rw [jucysMurphy, h, sum_pair f01]

private theorem swap_swap {α : Type*} [DecidableEq α] {a b c : α} (h1 : b ≠ c) (h2 : b ≠ a) :
    swap a c * swap b c = swap a b * swap a c := by
  have h := swap_mul_swap_mul_swap h1 h2
  rw [swap_comm c a] at h
  rw [← h, mul_assoc, swap_mul_self, mul_one]

private theorem single_mul (g h : Perm (Fin (m + 3))) :
    (single g 1 * single h 1 : MonoidAlgebra ℚ (Perm (Fin (m + 3)))) = single (g * h) 1 := by
  rw [single_mul_single, one_mul]

private theorem single_swap_sq (a b : Fin (m + 3)) :
    (single (swap a b) 1 * single (swap a b) 1 : MonoidAlgebra ℚ (Perm (Fin (m + 3)))) = 1 := by
  rw [single_mul, swap_mul_self]; rfl

/-- Elements that act by functions of the content vector are equal only if the functions agree. -/
private theorem ActsBy.eq {i : PartitionIndex (m + 3)} {z : MonoidAlgebra ℚ (Perm (Fin (m + 3)))}
    {φ ψ : (ℕ → ℤ) → ℚ} (h : ActsBy (m + 3) z φ) (h' : ActsBy (m + 3) z ψ) (T : SYT i.1) :
    φ (contentVec T) = ψ (contentVec T) :=
  smul_left_injective ℚ ((exists_basis (k := ℚ) i.1).choose.ne_zero T) ((h i T).symm.trans (h' i T))

private theorem ActsBy.add {z w : MonoidAlgebra ℚ (Perm (Fin (m + 3)))} {φ ψ : (ℕ → ℤ) → ℚ}
    (h : ActsBy (m + 3) z φ) (h' : ActsBy (m + 3) w ψ) : ActsBy (m + 3) (z + w) (φ + ψ) :=
  fun i T => by rw [map_add, LinearMap.add_apply, h, h', ← add_smul, Pi.add_apply]

private theorem acts1 : ActsBy (k := ℚ) (m + 3) (jucysMurphy (m + 3) f1) fun c => (c 1 : ℚ) :=
  actsBy_jucysMurphy f1

private theorem acts2 : ActsBy (k := ℚ) (m + 3) (jucysMurphy (m + 3) f2) fun c => (c 2 : ℚ) :=
  actsBy_jucysMurphy f2

/-- The contents of the labels `2` and `3`: a row, a hook in two ways, or a column. -/
theorem content_cases (i : PartitionIndex (m + 3)) (T : SYT i.1) :
    (contentVec T 1 = 1 ∧ (contentVec T 2 = 2 ∨ contentVec T 2 = -1)) ∨
      (contentVec T 1 = -1 ∧ (contentVec T 2 = -2 ∨ contentVec T 2 = 1)) := by
  have h1 : (contentVec T 1 : ℚ) * contentVec T 1 = 1 := by
    refine ActsBy.eq (i := i) (ψ := 1) (acts1.mul acts1) ?_ T
    rw [jm1, single_swap_sq]
    exact actsBy_one _
  have h2 : (contentVec T 2 : ℚ) * contentVec T 2 = 1 + 1 + contentVec T 1 * contentVec T 2 := by
    refine ActsBy.eq (i := i) (ψ := 1 + 1 + (fun c => (c 1 : ℚ)) * fun c => (c 2 : ℚ))
      (acts2.mul acts2) ?_ T
    have e : (jucysMurphy (m + 3) f2 * jucysMurphy (m + 3) f2 : MonoidAlgebra ℚ _) =
        1 + 1 + jucysMurphy (m + 3) f1 * jucysMurphy (m + 3) f2 := by
      rw [jm1, jm2, add_mul, mul_add, mul_add, mul_add, single_swap_sq, single_swap_sq]
      simp only [single_mul]
      rw [swap_swap f12 f01.symm, swap_swap f02 f01, swap_comm f1 f0]
      abel
    rw [e]
    exact ActsBy.add (ActsBy.add (actsBy_one _) (actsBy_one _)) (acts1.mul acts2)
  have h1' : contentVec T 1 * contentVec T 1 = 1 := by exact_mod_cast h1
  have h2' : contentVec T 2 * contentVec T 2 = 1 + 1 + contentVec T 1 * contentVec T 2 := by
    exact_mod_cast h2
  rcases mul_self_eq_one_iff.1 h1' with h | h <;> rw [h] at h2' ⊢
  · have : (contentVec T 2 - 2) * (contentVec T 2 + 1) = 0 := by linear_combination h2'
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl ⟨rfl, Or.inl (by linarith)⟩
    · exact Or.inl ⟨rfl, Or.inr (by linarith)⟩
  · have : (contentVec T 2 + 2) * (contentVec T 2 - 1) = 0 := by linear_combination h2'
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inr ⟨rfl, Or.inl (by linarith)⟩
    · exact Or.inr ⟨rfl, Or.inr (by linarith)⟩

private theorem trace_add (i : PartitionIndex (m + 3))
    (z w : MonoidAlgebra ℚ (Perm (Fin (m + 3)))) :
    LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) i.2).asAlgebraHom (z + w)) =
      LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) i.2).asAlgebraHom z) +
        LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) i.2).asAlgebraHom w) := by
  rw [map_add, map_add]

private theorem sum1 (i : PartitionIndex (m + 3)) :
    ∑ T : SYT i.1, (contentVec T 1 : ℚ) = χ i (swap f0 f1) := by
  rw [← ActsBy.trace acts1 i, jm1, χ]

private theorem sum2 (i : PartitionIndex (m + 3)) :
    ∑ T : SYT i.1, (contentVec T 2 : ℚ) = 2 * χ i (swap f0 f1) := by
  rw [← ActsBy.trace acts2 i, jm2, trace_add, two_mul]
  exact congrArg₂ _ (χ_conj i (Perm.isConj_swap f02 f01)) (χ_conj i (Perm.isConj_swap f12 f01))

private theorem sum12 (i : PartitionIndex (m + 3)) :
    ∑ T : SYT i.1, (contentVec T 1 * contentVec T 2 : ℚ) = 2 * χ i (swap f0 f1 * swap f0 f2) := by
  have h := ActsBy.trace (acts1.mul acts2) i
  rw [jm1, jm2, mul_add, single_mul, single_mul, trace_add] at h
  refine h.symm.trans ?_
  rw [two_mul]
  refine congrArg₂ _ rfl (χ_threeCycle i ?_ (Perm.isThreeCycle_swap_mul_swap_same f01 f02 f12))
  rw [swap_comm f0 f1]
  exact Perm.isThreeCycle_swap_mul_swap_same f01.symm f12 f02

private theorem sum_last (i : PartitionIndex (m + 3)) :
    ∑ T : SYT i.1, ((contentVec T (m + 2) : ℚ) * contentVec T (m + 2)) =
      (m + 2) * χ i 1 + (m + 2) * (m + 1) * χ i (swap f0 f1 * swap f0 f2) := by
  have h := ActsBy.trace ((actsBy_jucysMurphy (k := ℚ) (Fin.last (m + 2))).mul
    (actsBy_jucysMurphy (Fin.last (m + 2)))) i
  refine h.symm.trans ?_
  have hu : univ.filter (fun j : Fin (m + 3) => j.val < (Fin.last (m + 2)).val) =
      univ.erase (Fin.last (m + 2)) := by
    ext j; simp only [mem_filter, mem_univ, true_and, mem_erase, and_true, ne_eq, Fin.ext_iff,
      Fin.val_last]; omega
  rw [jucysMurphy, hu, sum_mul_sum, map_sum, map_sum]
  have hin : ∀ a ∈ univ.erase (Fin.last (m + 2)),
      LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) i.2).asAlgebraHom
        (∑ b ∈ univ.erase (Fin.last (m + 2)), single (swap a (Fin.last (m + 2))) (1 : ℚ) *
          single (swap b (Fin.last (m + 2))) 1)) =
        χ i 1 + (m + 1) * χ i (swap f0 f1 * swap f0 f2) := by
    intro a ha
    rw [map_sum, map_sum, ← add_sum_erase _ _ ha, single_mul, swap_mul_self]
    refine congrArg₂ _ rfl ((sum_congr rfl
      (g := fun _ => χ i (swap f0 f1 * swap f0 f2)) fun b hb => ?_).trans ?_)
    · obtain ⟨hba, hb⟩ := mem_erase.1 hb
      have hal := (mem_erase.1 ha).1
      have hbl := (mem_erase.1 hb).1
      rw [single_mul]
      refine χ_threeCycle i ?_ (Perm.isThreeCycle_swap_mul_swap_same f01 f02 f12)
      rw [swap_comm a, swap_comm b]
      exact Perm.isThreeCycle_swap_mul_swap_same hal.symm hbl.symm hba.symm
    · rw [sum_const, card_erase_of_mem ha, card_erase_of_mem (mem_univ _), card_univ,
        Fintype.card_fin, nsmul_eq_mul]
      push_cast; rfl
  rw [sum_congr rfl hin, sum_const, card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  push_cast; ring

private theorem sum_one (i : PartitionIndex (m + 3)) :
    ∑ _T : SYT i.1, (1 : ℚ) = χ i 1 := (ActsBy.trace (actsBy_one _) i).symm

/-- A sum over tableaux of a function of the first three labels. -/
private theorem sum_first (i : PartitionIndex (m + 3)) (g : ℤ → ℤ → ℚ) :
    ∑ T : SYT i.1, g (contentVec T 1) (contentVec T 2) =
      row i.1 * g 1 2 + hook i.1 * g 1 (-1) + extensions i.1 (-1) 1 * g (-1) 1 +
        column i.1 * g (-1) (-2) := by
  have h : ∀ T : SYT i.1, g (contentVec T 1) (contentVec T 2) =
      (if contentVec T 1 = 1 ∧ contentVec T 2 = 2 then g 1 2 else 0) +
      (if contentVec T 1 = 1 ∧ contentVec T 2 = -1 then g 1 (-1) else 0) +
      (if contentVec T 1 = -1 ∧ contentVec T 2 = 1 then g (-1) 1 else 0) +
      (if contentVec T 1 = -1 ∧ contentVec T 2 = -2 then g (-1) (-2) else 0) := fun T => by
    rcases content_cases i T with ⟨h1, h2 | h2⟩ | ⟨h1, h2 | h2⟩ <;> rw [h1, h2] <;> simp
  rw [sum_congr rfl fun T _ => h T]
  simp only [sum_add_distrib, ← sum_filter, sum_const, nsmul_eq_mul]
  rfl

/-- The two tableaux of the hook have equally many extensions. -/
theorem hook_eq (i : PartitionIndex (m + 3)) : extensions i.1 (-1) 1 = hook i.1 := by
  have h1 := (sum_first i fun a _ => a).symm.trans (sum1 i)
  have h2 := (sum_first i fun _ b => b).symm.trans (sum2 i)
  push_cast at h1 h2
  have : (extensions i.1 (-1) 1 : ℚ) = hook i.1 := by linarith
  exact_mod_cast this

/-- The number of tableaux, through the three representations of `S_3`. -/
theorem card_syt (i : PartitionIndex (m + 3)) :
    Fintype.card (SYT i.1) = row i.1 + 2 * hook i.1 + column i.1 := by
  have h := sum_first i fun _ _ => 1
  rw [hook_eq, sum_const, card_univ, nsmul_eq_mul] at h
  have : (Fintype.card (SYT i.1) : ℚ) = row i.1 + 2 * hook i.1 + column i.1 := by linarith
  exact_mod_cast this

/-- The trace of the square of the last Jucys–Murphy element: the squared contents of the last label
add up to `(n - 1) d + (n - 1) (n - 2) θ`, with `n = m + 3`, `d = row + 2 hook + column` and
`θ = row - hook + column`, the trace of a 3-cycle. -/
theorem sum_sq_last (i : PartitionIndex (m + 3)) :
    ∑ T : SYT i.1, contentVec T (m + 2) * contentVec T (m + 2) =
      (m + 2 : ℤ) * (row i.1 + 2 * hook i.1 + column i.1) +
        (m + 2) * (m + 1) * (row i.1 - hook i.1 + column i.1) := by
  have h1 := (sum_first i fun a b => a * b).symm.trans (sum12 i)
  have h0 := (sum_first i fun _ _ => 1).symm.trans (sum_one i)
  have hl := sum_last i
  rw [hook_eq] at h0 h1
  push_cast at h0 h1
  have h4 : χ i (swap f0 f1 * swap f0 f2) = row i.1 - hook i.1 + column i.1 := by linarith
  rw [h4, ← h0] at hl
  have : ((∑ T : SYT i.1, contentVec T (m + 2) * contentVec T (m + 2) : ℤ) : ℚ) =
      ((m + 2 : ℤ) * (row i.1 + 2 * hook i.1 + column i.1) +
        (m + 2) * (m + 1) * (row i.1 - hook i.1 + column i.1) : ℤ) := by
    push_cast
    rw [hl]
    ring
  exact_mod_cast this

/-- **There cannot be many more hooks than rows and columns.** For `μ ⊢ n` with `n = m + 3`, the
multiplicities of the three representations of `S_3` in `S^μ` satisfy
`(n - 2) hook ≤ (n - 2) (row + column) + (row + 2 hook + column)`. -/
theorem hook_le (i : PartitionIndex (m + 3)) :
    (m + 1) * hook i.1 ≤
      (m + 1) * (row i.1 + column i.1) + (row i.1 + 2 * hook i.1 + column i.1) := by
  have h : (0 : ℤ) ≤ (m + 2) * ((row i.1 + 2 * hook i.1 + column i.1) +
      (m + 1) * (row i.1 - hook i.1 + column i.1)) := by
    linear_combination sum_nonneg (s := univ) (fun (T : SYT i.1) _ =>
      mul_self_nonneg (contentVec T (m + 2))) + sum_sq_last i
  have h2 := nonneg_of_mul_nonneg_right h (by positivity)
  zify
  linarith

/-- The squares of the numbers of tableaux add up to `n!`. -/
theorem sum_card_sq : ∑ i : PartitionIndex (m + 3), Fintype.card (SYT i.1) ^ 2 =
    (m + 3).factorial := by
  have h := factorial_mul_coeff_one (k := ℚ) (m + 3) 1
  have h1 : ∀ i : PartitionIndex (m + 3),
      LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) i.2).asAlgebraHom 1) = Fintype.card (SYT i.1) :=
    fun i => by rw [ActsBy.trace (actsBy_one _) i]; simp
  have h2 : ∀ i : PartitionIndex (m + 3),
      (finrank ℚ (SpechtSubmodule (k := ℚ) i.1) : ℚ) = Fintype.card (SYT i.1) := fun i => by
    rw [← h1 i, map_one, LinearMap.trace_one]
  rw [show (1 : MonoidAlgebra ℚ (Perm (Fin (m + 3)))).coeff 1 = 1 from Finsupp.single_eq_same,
    mul_one] at h
  have : ((∑ i : PartitionIndex (m + 3), Fintype.card (SYT i.1) ^ 2 : ℕ) : ℚ) =
      ((m + 3).factorial : ℚ) := by
    rw [h]
    push_cast
    exact sum_congr rfl fun i _ => by rw [h1, h2, sq]
  exact_mod_cast this

/-- Every diagram has a standard tableau. -/
theorem card_syt_pos (i : PartitionIndex (m + 3)) : 0 < Fintype.card (SYT i.1) := by
  haveI := spechtSubmodule_nontrivial (k := ℚ) i.1
  have h : 0 < finrank ℚ (SpechtSubmodule (k := ℚ) i.1) := finrank_pos
  rwa [finrank_eq_card_basis (exists_basis (k := ℚ) i.1).choose] at h

end QOU.BraidKnot.FirstThreeLabels
