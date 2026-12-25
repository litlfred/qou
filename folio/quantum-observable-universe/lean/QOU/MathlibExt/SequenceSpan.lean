import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Sequences in a Noetherian module

`finite_new`: in a Noetherian module, all but finitely many terms of a sequence are combinations of
earlier terms. `finite_new_mod`: the same modulo a submodule with Noetherian quotient. The ring need
not be commutative.
-/

set_option autoImplicit false

open Set

namespace SequenceSpan

variable {R E : Type*} [Ring R] [AddCommGroup E] [Module R E]

/-- In a Noetherian module, all but finitely many terms of a sequence are combinations of earlier
terms. -/
theorem finite_new [IsNoetherian R E] (b : ℕ → E) :
    {n | b n ∉ Submodule.span R (b '' Iio n)}.Finite := by
  let S : ℕ →o Submodule R E :=
    ⟨fun n => Submodule.span R (b '' Iio n), fun _ _ h =>
      Submodule.span_mono (image_mono (Iio_subset_Iio h))⟩
  obtain ⟨N, hN⟩ := monotone_stabilizes_iff_noetherian.2 ‹_› S
  refine (finite_Iio N).subset fun n hn => mem_Iio.2 (lt_of_not_ge fun h => hn ?_)
  have h1 : S n = S (n + 1) := (hN n h).symm.trans (hN (n + 1) (h.trans n.le_succ))
  change b n ∈ S n
  rw [h1]
  exact Submodule.subset_span (mem_image_of_mem b (mem_Iio.2 n.lt_succ_self))

theorem exists_coeff {b : ℕ → E} {n : ℕ} {x : E} (h : x ∈ Submodule.span R (b '' Iio n)) :
    ∃ c : ℕ → R, x = ∑ m ∈ Finset.range n, c m • b m := by
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨j, hj, rfl⟩ := hx
    refine ⟨Pi.single j 1, ?_⟩
    rw [Finset.sum_eq_single_of_mem j (Finset.mem_range.2 hj) fun m _ hm => by
      rw [Pi.single_eq_of_ne hm, zero_smul], Pi.single_eq_same, one_smul]
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨c, rfl⟩ := hx
    obtain ⟨d, rfl⟩ := hy
    exact ⟨c + d, by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]⟩
  | smul a x _ hx =>
    obtain ⟨c, rfl⟩ := hx
    exact ⟨a • c, by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum]⟩

/-- The same modulo a submodule with Noetherian quotient. -/
theorem finite_new_mod (P : Submodule R E) [IsNoetherian R (E ⧸ P)] (b : ℕ → E) :
    {n | ¬∃ a : ℕ → R, b n + ∑ m ∈ Finset.range n, a m • b m ∈ P}.Finite := by
  refine (finite_new (R := R) fun n => P.mkQ (b n)).subset fun n hn h => hn ?_
  obtain ⟨c, hc⟩ := exists_coeff h
  refine ⟨fun m => -c m, ?_⟩
  rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_add, map_sum]
  simp only [neg_smul, map_neg, map_smul, Finset.sum_neg_distrib]
  rw [← hc, add_neg_cancel]

end SequenceSpan
