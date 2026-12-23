/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.RegularProjection
import Mathlib.Data.Real.Archimedean

set_option autoImplicit false

/-!
# In general position an edge cuts into clear pieces

Let the vertices `W` of a polygonal link in `ℝ³` be in general position for the vertical
projection (`Shape.GenPos W univ`), and let `[y, x]` be the edge in slot `s`. The points of the
link that lie over a point `p` of `[y, x]` and differ from `p` (the **crossings** of the edge)
are finitely many and lie over distinct points of the plane: each other edge's image meets the
image of `[y, x]` at most once (`GenPos.pe_inter_unique`), and no three edges' images share a
point (`GenPos.notriple`). So the parameters of the crossings along `[y, x]` are finitely many,
at distance at least some `δ > 0` from each other, and the `N > 1 / δ` equal pieces of `[y, x]`
each lie under or over at most one crossing.

A piece is **clear in the direction `τ = ±1`** when every point of the link over a point `p` of
the piece, other than `p`, lies strictly on the side `-τ` of `p`. A piece with no crossing is
clear in both directions; a piece with one crossing is clear in the direction away from it.

## What is a THEOREM here

* `Shape.GenPos.exists_clear_pieces` — **an edge of a link in general position cuts into
  `N ≥ 1` equal pieces, each clear in some direction.**

Over `ℝ`, by the order and finiteness only (the Archimedean property gives `N`). No `sorry`, no
axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Shape

variable {σ : Shape} {W : σ.Slot → Fin 3 → ℝ}

/-- **An edge of a link in general position cuts into clear pieces.** -/
theorem GenPos.exists_clear_pieces (hW : Simple ℝ W) (hG : GenPos W univ) (s : σ.Slot) :
    ∃ N : ℕ, 1 ≤ N ∧ ∀ k < N, ∃ τ : ℝ, (τ = 1 ∨ τ = -1) ∧ ∀ z ∈ (link ℝ W hW).carrier,
      ∀ p ∈ segment ℝ (W s + ((k : ℝ) / N) • (W (nx s) - W s))
        (W s + (((k + 1 : ℕ) : ℝ) / N) • (W (nx s) - W s)),
        pr z = pr p → z ≠ p → τ * (z 2 - p 2) < 0 := by
  set y := W s
  set x := W (nx s)
  have hedge : ∀ f, pr (W f) ≠ pr (W (nx f)) := fun f =>
    hG.inj f trivial (nx f) trivial (nx_ne f).symm
  have hpyx : pr y ≠ pr x := hedge s
  -- the crossings of the edge
  let Ob : (Fin 3 → ℝ) → Prop := fun z =>
    z ∈ (link ℝ W hW).carrier ∧ ∃ p ∈ segment ℝ y x, pr z = pr p ∧ z ≠ p
  have hOb_edge : ∀ z, Ob z → ∃ f, f ≠ s ∧ z ∈ edgeW ℝ W f ∧ pr z ∈ pe W s := by
    rintro z ⟨hz, p, hp, hzp, hne⟩
    rw [link_carrier] at hz
    obtain ⟨f, hzf⟩ := mem_iUnion.mp hz
    refine ⟨f, fun h => ?_, hzf, hzp ▸ pr_mem_segment hp⟩
    subst h
    exact hne (eq_of_pr_eq_of_mem_segment hpyx hzf hp hzp)
  have hOb_inj : ∀ z z', Ob z → Ob z' → pr z = pr z' → z = z' := by
    intro z z' hz hz' h
    obtain ⟨f, hfs, hzf, hzs⟩ := hOb_edge z hz
    obtain ⟨g, hgs, hzg, -⟩ := hOb_edge z' hz'
    by_cases hfg : f = g
    · subst hfg
      exact eq_of_pr_eq_of_mem_segment (hedge f) hzf hzg h
    · exact (hG.notriple s f g trivial trivial trivial trivial trivial trivial (Ne.symm hfs)
        (Ne.symm hgs) hfg (pr z) hzs (pr_mem_pe hzf) (h ▸ pr_mem_pe hzg)).elim
  have hOb_fin : {z | Ob z}.Finite := by
    have hsub : {z | Ob z} ⊆ ⋃ f : σ.Slot, {z | f ≠ s ∧ z ∈ edgeW ℝ W f ∧ pr z ∈ pe W s} := by
      intro z hz
      obtain ⟨f, h1, h2, h3⟩ := hOb_edge z hz
      exact mem_iUnion.mpr ⟨f, h1, h2, h3⟩
    refine (finite_iUnion fun f => Subsingleton.finite ?_).subset hsub
    rintro z ⟨hfs, hzf, hzs⟩ z' ⟨-, hzf', hzs'⟩
    have := hG.pe_inter_unique (S := univ) trivial trivial trivial trivial (Ne.symm hfs) hzs
      (pr_mem_pe hzf) hzs' (pr_mem_pe hzf')
    exact eq_of_pr_eq_of_mem_segment (hedge f) hzf hzf' this
  -- their parameters along the edge
  have hpr_lerp : ∀ t : ℝ, pr (y + t • (x - y)) = pr y + t • (pr x - pr y) := fun t => by
    simp only [map_add, map_smul, map_sub]
  have hlerp_inj : ∀ t t' : ℝ, pr (y + t • (x - y)) = pr (y + t' • (x - y)) → t = t' := by
    intro t t' h
    rw [hpr_lerp, hpr_lerp, add_right_inj] at h
    exact smul_left_injective ℝ (sub_ne_zero.mpr hpyx.symm) h
  set T : Set ℝ := {t | ∃ z, Ob z ∧ pr z = pr (y + t • (x - y))} with hT
  have hT_fin : T.Finite := by
    refine Set.Finite.of_finite_image (f := fun t => pr (y + t • (x - y)))
      ((hOb_fin.image pr).subset ?_) (fun t _ t' _ h => hlerp_inj t t' h)
    rintro _ ⟨t, ⟨z, hz, hzt⟩, rfl⟩
    exact ⟨z, hz, hzt⟩
  obtain ⟨δ, hδ, hsep⟩ : ∃ δ : ℝ, 0 < δ ∧ ∀ t ∈ T, ∀ t' ∈ T, t ≠ t' → δ ≤ |t - t'| := by
    set D : Set (ℝ × ℝ) := {u | u.1 ∈ T ∧ u.2 ∈ T ∧ u.1 ≠ u.2}
    have hD : D.Finite := (hT_fin.prod hT_fin).subset fun u hu => ⟨hu.1, hu.2.1⟩
    rcases D.eq_empty_or_nonempty with hDe | hDne
    · refine ⟨1, one_pos, fun t ht t' ht' htt => ?_⟩
      have : (t, t') ∈ D := ⟨ht, ht', htt⟩
      rw [hDe] at this; exact absurd this (Set.notMem_empty _)
    obtain ⟨u₀, hu₀, hmin⟩ := Set.exists_min_image D (fun u => |u.1 - u.2|) hD hDne
    exact ⟨|u₀.1 - u₀.2|, abs_pos.mpr (sub_ne_zero.mpr hu₀.2.2),
      fun t ht t' ht' htt => hmin (t, t') ⟨ht, ht', htt⟩⟩
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hNpos : (0 : ℝ) < N := lt_trans (by positivity) hN
  have hN1 : 1 ≤ N := by exact_mod_cast (show (1 : ℝ) ≤ N by
    have : (0 : ℕ) < N := by exact_mod_cast hNpos
    exact_mod_cast this)
  have hNδ : 1 / (N : ℝ) < δ := by
    rw [div_lt_iff₀ hNpos]
    rw [div_lt_iff₀ hδ] at hN
    linarith
  refine ⟨N, hN1, fun k hk => ?_⟩
  -- a point of the piece is the point of parameter `t ∈ [k / N, (k + 1) / N]`
  have hpiece : ∀ p ∈ segment ℝ (y + ((k : ℝ) / N) • (x - y)) (y + (((k + 1 : ℕ) : ℝ) / N) • (x - y)),
      ∃ t : ℝ, (k : ℝ) / N ≤ t ∧ t ≤ ((k + 1 : ℕ) : ℝ) / N ∧ p = y + t • (x - y) := by
    rintro p ⟨α, β, hα, hβ, hαβ, rfl⟩
    have hle : (k : ℝ) / N ≤ ((k + 1 : ℕ) : ℝ) / N :=
      div_le_div_of_nonneg_right (by push_cast; linarith) hNpos.le
    obtain rfl : α = 1 - β := by linarith
    refine ⟨(1 - β) * ((k : ℝ) / N) + β * (((k + 1 : ℕ) : ℝ) / N), ?_, ?_, ?_⟩
    · nlinarith [mul_nonneg hβ (sub_nonneg.2 hle)]
    · nlinarith [mul_nonneg hα (sub_nonneg.2 hle)]
    · ext i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
      ring
  have hk1 : ((k + 1 : ℕ) : ℝ) / N ≤ 1 := by
    rw [div_le_one hNpos]; exact_mod_cast hk
  have hk0 : 0 ≤ (k : ℝ) / N := div_nonneg (Nat.cast_nonneg _) hNpos.le
  have hmemE : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → y + t • (x - y) ∈ segment ℝ y x := fun t h0 h1 => by
    rw [segment_eq_image']; exact ⟨t, ⟨h0, h1⟩, rfl⟩
  by_cases hex : ∃ z ∈ (link ℝ W hW).carrier, ∃ p ∈ segment ℝ (y + ((k : ℝ) / N) • (x - y))
      (y + (((k + 1 : ℕ) : ℝ) / N) • (x - y)), pr z = pr p ∧ z ≠ p
  · obtain ⟨z₀, hz₀, p₀, hp₀, hzp₀, hne₀⟩ := hex
    obtain ⟨t₀, ht₀l, ht₀u, rfl⟩ := hpiece p₀ hp₀
    have hz₀2 : z₀ 2 ≠ (y + t₀ • (x - y)) 2 := fun h => hne₀ (by
      funext i
      fin_cases i
      · exact congrArg Prod.fst hzp₀
      · exact congrArg Prod.snd hzp₀
      · exact h)
    refine ⟨if z₀ 2 < (y + t₀ • (x - y)) 2 then 1 else -1, by split_ifs <;> simp, ?_⟩
    intro z hz p hp hzp hne
    obtain ⟨t, htl, htu, rfl⟩ := hpiece p hp
    have hOb : Ob z := ⟨hz, _, hmemE t (hk0.trans htl) (htu.trans hk1), hzp, hne⟩
    have hOb₀ : Ob z₀ := ⟨hz₀, _, hmemE t₀ (hk0.trans ht₀l) (ht₀u.trans hk1), hzp₀, hne₀⟩
    have htt : t = t₀ := by
      by_contra htt
      have h1 := hsep t ⟨z, hOb, hzp⟩ t₀ ⟨z₀, hOb₀, hzp₀⟩ htt
      have h2 : |t - t₀| ≤ 1 / N := by
        rw [abs_le]
        have : ((k + 1 : ℕ) : ℝ) / N - (k : ℝ) / N = 1 / N := by push_cast; ring
        constructor <;> linarith
      linarith
    subst htt
    have hzz : z = z₀ := hOb_inj z z₀ hOb hOb₀ (hzp.trans hzp₀.symm)
    subst hzz
    split_ifs with h
    · linarith
    · have : (y + t • (x - y)) 2 < z 2 := lt_of_le_of_ne (not_lt.mp h) (Ne.symm hz₀2)
      linarith
  · refine ⟨1, Or.inl rfl, fun z hz p hp hzp hne => (hex ⟨z, hz, p, hp, hzp, hne⟩).elim⟩

end Shape

end QOU.MathlibExt.PL
