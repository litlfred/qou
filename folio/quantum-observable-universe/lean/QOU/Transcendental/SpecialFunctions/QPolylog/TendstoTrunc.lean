import QOU.Transcendental.SpecialFunctions.QPolylog.Defs
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# A nested sum is the limit of its truncations

The product `∏ ‖fᵢ(kᵢ)‖` is summable over all tuples, since a finite sum of it is at most
`∏ᵢ ∑ₖ ‖fᵢ(k)‖`. So the sum over increasing tuples is the limit of the sums over the tuples below `N`.

Archimedean step: T3 tendsto_trunc
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- The nested sum converges and is the limit of the truncated sums, when each `fᵢ` is absolutely
summable. The list
is reversed because `trunc` starts from the largest index. -/
theorem tendsto_trunc {m : ℕ} (f : Fin m → ℕ → A) (hf : ∀ i, Summable fun k => ‖f i k‖) :
    ∃ s, HasNestedSum f s ∧ Tendsto (trunc (List.ofFn fun i => f i.rev)) atTop (𝓝 s) := by
  have hs : Summable fun k : Fin m → ℕ => ∏ i, f i (k i) := by
    refine Summable.of_norm (summable_of_sum_le (c := ∏ i, ∑' k, ‖f i k‖)
      (fun _ => norm_nonneg _) fun u => ?_)
    obtain ⟨N, hN⟩ : ∃ N, ∀ k ∈ u, ∀ i, k i < N := by
      refine ⟨u.sup (fun k => univ.sup k) + 1, fun k hk i => Nat.lt_succ_of_le ?_⟩
      exact (le_sup (f := k) (mem_univ i)).trans (le_sup (f := fun k => univ.sup k) hk)
    calc ∑ k ∈ u, ‖∏ i, f i (k i)‖ ≤ ∑ k ∈ u, ∏ i, ‖f i (k i)‖ :=
          sum_le_sum fun k _ => Finset.norm_prod_le _ _
      _ ≤ ∑ k ∈ Fintype.piFinset fun _ => range N, ∏ i, ‖f i (k i)‖ :=
          sum_le_sum_of_subset_of_nonneg
            (fun k hk => Fintype.mem_piFinset.mpr fun i => mem_range.mpr (hN k hk i))
            fun _ _ _ => prod_nonneg fun _ _ => norm_nonneg _
      _ = ∏ i, ∑ k ∈ range N, ‖f i k‖ := (prod_univ_sum (fun _ => range N) fun i k => ‖f i k‖).symm
      _ ≤ _ := prod_le_prod₀ (fun _ _ => sum_nonneg fun _ _ => norm_nonneg _)
          fun i _ => (hf i).sum_le_tsum _ fun _ _ => norm_nonneg _
  have h1 := (hs.subtype {k | StrictMono k}).hasSum
  let u : ℕ → Finset {k : Fin m → ℕ // StrictMono k} := fun N =>
    (Fintype.piFinset fun _ => range N).subtype StrictMono
  have hmem : ∀ N k, k ∈ u N ↔ ∀ i, k.1 i < N := fun N k => by simp [u]
  have hu : Tendsto u atTop atTop := by
    refine tendsto_atTop_finset_of_monotone (fun a b hab k hk => ?_) fun k => ?_
    · rw [hmem] at hk ⊢; exact fun i => (hk i).trans_le hab
    · exact ⟨univ.sup k.1 + 1, (hmem _ _).mpr fun i =>
        Nat.lt_succ_of_le (le_sup (f := k.1) (mem_univ i))⟩
  refine ⟨_, h1, (h1.comp hu).congr fun N => ?_⟩
  rw [trunc_ofFn]
  refine sum_nbij' (fun k => k.1 ∘ Fin.rev)
    (fun k => if h : StrictMono (k ∘ Fin.rev) then ⟨k ∘ Fin.rev, h⟩ else ⟨fun i => i, fun _ _ h => h⟩)
    ?_ ?_ ?_ ?_ ?_
  · intro k hk
    exact mem_box.mpr ⟨fun i => (hmem _ _).mp hk _, fun i j hij => k.2 (Fin.rev_lt_rev.mpr hij)⟩
  · intro k hk
    have h : StrictMono (k ∘ Fin.rev) := fun i j hij => (mem_box.mp hk).2 (Fin.rev_lt_rev.mpr hij)
    simp only [h, dif_pos]
    exact (hmem _ _).mpr fun i => (mem_box.mp hk).1 _
  · intro k _
    have : (k.1 ∘ Fin.rev) ∘ Fin.rev = k.1 := by ext i; simp
    have h : StrictMono ((k.1 ∘ Fin.rev) ∘ Fin.rev) := by rw [this]; exact k.2
    simp only [h, dif_pos]
    exact Subtype.ext this
  · intro k hk
    have h : StrictMono (k ∘ Fin.rev) := fun i j hij => (mem_box.mp hk).2 (Fin.rev_lt_rev.mpr hij)
    simp only [h, dif_pos]
    ext i; simp
  · intro k _
    exact (Fintype.prod_equiv Fin.revPerm _ _ fun i => by simp)

end QOU.SpecialFunctions.QPolylog
