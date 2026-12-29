/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleChainPotential

/-!
# Metastable exit times of a finite reversible Markov chain

Let `M` be a set of metastable points of an irreducible reversible chain: from every point outside
`M` the set `M` is reached before returning with probability at least `b`, while from `x ∈ M`
another point of `M` is reached before returning with probability at most `α`. The valley `A(x)` of
`x ∈ M` consists of the points whose next visit to `M` is most likely at `x`.

`mean_exit_time` computes the mean time `E` from `x ∈ M` to a set `J ⊆ M` that omits `x`. With
`e = ℙˣ[τ_J < τ_x]`, the product `μ(x) e E` differs from the weight `μ(A(x))` of the valley by at
most `|M| (|Γ| α / b + c δ) μ(x)`. Here `c μ(m)` bounds the weight of the valley of `m`, and `e` is
at most `δ` times the escape probability `ℙᵐ[τ_J < τ_m]` of every other point `m` of `M` outside
`J`. So the mean time is `μ(A(x)) / (μ(x) e)` up to a factor that tends to one.

The hypothesis with `δ` is needed. Theorem 1.3 of the paper takes for `J` the points of `M` heavier
than `x`, and that does not imply it: `MathlibExt/MetastableExitCounterexample.lean` has a chain
with a point of `M` that is lighter than `x` and harder to leave, and there the formula is wrong by
a tenth.

-- Ref: [bovier-eckhoff-gayrard-klein2002] A. Bovier, M. Eckhoff, V. Gayrard, M. Klein,
--      Metastability and low lying spectra in reversible Markov chains, Commun. Math. Phys. 228
--      (2002), 219–255,
--      Theorem 3.5.
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleChain

open Finset

variable {Γ R : Type*} [Fintype Γ] [DecidableEq Γ] [CommRing R] [LinearOrder R]
  [IsStrictOrderedRing R]

/-- `z` lies in the valley of `x`: the next visit to `M` is most likely at `x`. The functions `H m`
are the potentials of `m` against the rest of `M`. -/
def InValley (P : Γ → Γ → R) (M : Finset Γ) (H : Γ → Γ → R) (x z : Γ) : Prop :=
  ∀ m ∈ M, step P (H m) z ≤ step P (H x) z

variable {P : Γ → Γ → R} {μ : Γ → R} {M : Finset Γ} {H : Γ → Γ → R}

omit [DecidableEq Γ] [IsStrictOrderedRing R] in
theorem exists_inValley (hM : M.Nonempty) (z : Γ) : ∃ m ∈ M, InValley P M H m z := by
  obtain ⟨m, hm, h⟩ := exists_max_image M (fun m => step P (H m) z) hM
  exact ⟨m, hm, h⟩

/-- The point of `M` met first is one of the points of `M`. -/
theorem sum_potentials (hP : IsChain P) (hM : M.Nonempty)
    (hH : ∀ m ∈ M, IsPotential P {m} (M.erase m) (H m)) (y : Γ) : ∑ m ∈ M, H m y = 1 := by
  have hstep : ∀ x, step P (fun y => ∑ m ∈ M, H m y) x = ∑ m ∈ M, step P (H m) x := fun x => by
    simp only [step, mul_sum]; exact sum_comm
  have h0 : ∀ x ∈ M, ∑ m ∈ M, H m x = 1 := fun x hx => by
    rw [sum_eq_single x (fun m hm hmx => (hH m hm).zero x (by simp [hx, hmx.symm]))
      (fun h => absurd hx h)]
    exact (hH x hx).one x (mem_singleton_self x)
  have h1 : ∀ x, x ∉ M → ∑ m ∈ M, H m x - step P (fun y => ∑ m ∈ M, H m y) x = 0 := fun x hx => by
    rw [hstep, ← sum_sub_distrib]
    exact sum_eq_zero fun m hm => (hH m hm).sub_step fun h => by
      rcases mem_union.1 h with h | h
      · exact hx (mem_singleton.1 h ▸ hm)
      · exact hx (mem_of_mem_erase h)
  refine le_antisymm ?_ ?_
  · exact le_of_step hP hM (g := fun _ => 1) (fun x hx => by
      rw [h1 x hx, hP.step_const, sub_self]) (fun x hx => (h0 x hx).le) y
  · exact le_of_step hP hM (f := fun _ => 1) (fun x hx => by
      rw [h1 x hx, hP.step_const, sub_self]) (fun x hx => (h0 x hx).ge) y

/-- **A point of the valley of `x` reaches `x` easily**: with probability at least `b / |M|` before
returning and before meeting any other point of `M`. -/
theorem le_card_mul_step [IsArtinianRing R] (hP : IsChain P)
    (hH : ∀ m ∈ M, IsPotential P {m} (M.erase m) (H m)) {b : R} (hb0 : 0 ≤ b) (hb1 : b ≤ 1)
    (hb : ∀ z, z ∉ M → ∀ g, IsPotential P M {z} g → b ≤ step P g z)
    {x z : Γ} (hx : x ∈ M) (hzx : z ≠ x) (hz : InValley P M H x z) {J : Finset Γ}
    (hJ : J ⊆ M.erase x) {g : Γ → R} (hg : IsPotential P {x} (insert z J) g) :
    b ≤ M.card * step P g z := by
  have hM : M.Nonempty := ⟨x, hx⟩
  -- the largest of the `|M|` probabilities is at least the mean
  have hmax : 1 ≤ M.card * step P (H x) z := by
    have h1 : ∑ m ∈ M, step P (H m) z = 1 := by
      have : ∑ m ∈ M, step P (H m) z = step P (fun y => ∑ m ∈ M, H m y) z := by
        simp only [step, mul_sum]; exact sum_comm
      rw [this, funext fun y => sum_potentials hP hM hH y, hP.step_const]
    rw [← h1, ← nsmul_eq_mul]
    exact sum_le_card_nsmul M _ _ hz
  have hcard : (0 : R) ≤ M.card := Nat.cast_nonneg _
  obtain ⟨g', hg'⟩ := exists_isPotential (A := {x}) (B := insert z (M.erase x)) hP ⟨x, by simp⟩
    (disjoint_singleton_left.2 (by simp [hzx.symm]))
  have hgg : ∀ y, g' y ≤ g y := by
    refine le_of_step hP (C := {x} ∪ insert z (M.erase x)) ⟨x, by simp⟩ (fun y hy => ?_)
      fun y hy => ?_
    · rw [hg'.sub_step hy, hg.sub_step fun h => hy (union_subset_union_right
        (insert_subset_insert z hJ) h)]
    · rcases mem_union.1 hy with h | h
      · rw [hg'.one y h, hg.one y h]
      · rw [hg'.zero y h]; exact hg.nonneg hP ⟨x, by simp⟩ y
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (hP.step_mono hgg z) hcard)
  by_cases hzM : z ∈ M
  · have : g' = H x := by
      rw [insert_eq_of_mem (mem_erase.2 ⟨hzx, hzM⟩)] at hg'
      exact hg'.unique hP ⟨x, by simp⟩ (hH x hx)
    rw [this]; exact hb1.trans hmax
  · -- first return to `z`
    obtain ⟨G, hG⟩ := exists_isPotential (A := M) (B := {z}) hP ⟨x, by simp [hx]⟩
      (disjoint_singleton_right.2 hzM)
    have hHx := hH x hx
    have hren : H x = fun y => g' y + H x z * (1 - G y) := by
      have h1 : IsPotential P {x} (M.erase x) (H x) := hHx
      have h0 : ∀ y ∈ insert z M, H x y = g' y + H x z * (1 - G y) := fun y hy => by
        rcases mem_insert.1 hy with rfl | hyM
        · rw [hg'.zero y (mem_insert_self _ _), hG.zero y (mem_singleton_self y)]; ring
        · by_cases hyx : y = x
          · rw [hyx, h1.one x (mem_singleton_self x), hg'.one x (mem_singleton_self x),
              hG.one x hx]; ring
          · have hy' : y ∈ M.erase x := mem_erase.2 ⟨hyx, hyM⟩
            rw [h1.zero y hy', hg'.zero y (mem_insert_of_mem hy'), hG.one y hyM]; ring
      have hs : ∀ y, y ∉ insert z M → H x y - step P (H x) y =
          (g' y + H x z * (1 - G y)) - step P (fun y => g' y + H x z * (1 - G y)) y := by
        intro y hy
        rw [mem_insert, not_or] at hy
        have hyx : y ≠ x := fun h => hy.2 (h ▸ hx)
        have e1 := h1.sub_step (x := y) (by simp [hyx, hy.2])
        have e2 := hg'.sub_step (x := y) (by simp [hyx, hy.1, hy.2])
        have e3 := hG.sub_step (x := y) (by simp [hy.1, hy.2])
        rw [step_add, step_mul, step_sub, hP.step_const, e1]
        linear_combination -e2 + H x z * e3
      have hne : (insert z M).Nonempty := ⟨z, mem_insert_self _ _⟩
      exact funext fun y => le_antisymm
        (le_of_step hP hne (fun y hy => (hs y hy).le) (fun y hy => (h0 y hy).le) y)
        (le_of_step hP hne (fun y hy => (hs y hy).ge) (fun y hy => (h0 y hy).ge) y)
    have hzH : H x z = step P (H x) z :=
      hHx.harmonic z (by simp [hzx]) fun h => hzM (mem_of_mem_erase h)
    have h2 : step P g' z = H x z * step P G z := by
      have h3 := congrArg (fun f => step P f z) hren
      (try simp only at h3)
      rw [step_add, step_mul, step_sub, hP.step_const, ← hzH] at h3
      linear_combination -h3
    rw [h2, ← mul_assoc, hzH]
    have h4 := hb z hzM G hG
    calc b ≤ M.card * step P (H x) z * b := le_mul_of_one_le_left hb0 hmax
      _ ≤ _ := mul_le_mul_of_nonneg_left h4 (zero_le_one.trans hmax)

/-- **The potential of `x` is close to the indicator function of its valley**, inside the valley and
outside it. The hypotheses are those of `mean_exit_time`. -/
theorem valley_bounds [IsArtinianRing R] [DecidableRel (InValley P M H)] (hP : IsChain P)
    (hμ : IsReversible P μ) (hH : ∀ m ∈ M, IsPotential P {m} (M.erase m) (H m))
    {b α δ c : R} (hb0 : 0 ≤ b) (hb1 : b ≤ 1)
    (hb : ∀ z, z ∉ M → ∀ g, IsPotential P M {z} g → b ≤ step P g z)
    {x : Γ} (hx : x ∈ M) (hα : ∀ m ∈ M, m ≠ x → ∀ g, IsPotential P {m} {x} g → step P g x ≤ α)
    (hc : ∀ m ∈ M, ∑ y with InValley P M H m y, μ y ≤ c * μ m)
    {J : Finset Γ} (hJM : J ⊆ M.erase x) {h w : Γ → R}
    (hh : IsPotential P {x} J h) (hw : IsMeanTime P J w) (hhα : 1 - step P h x ≤ α)
    (hδ0 : 0 ≤ δ) (hδ : ∀ m ∈ M, m ≠ x → m ∉ J → ∀ f, IsPotential P {m} J f →
      1 - step P h x ≤ δ * (1 - step P f m)) :
    b * (∑ y with InValley P M H x y, μ y - ∑ y with InValley P M H x y, μ y * h y) ≤
        M.card * (Fintype.card Γ * α + b * (c * δ)) * μ x ∧
      b * ∑ y with ¬InValley P M H x y, μ y * h y ≤
        M.card * (Fintype.card Γ * α + b * (c * δ)) * μ x := by
  have hM : M.Nonempty := ⟨x, hx⟩
  have hxJ : x ∉ J := fun h => (mem_erase.1 (hJM h)).1 rfl
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hcard : (0 : R) ≤ M.card := Nat.cast_nonneg _
  have hh0 := hh.nonneg hP hne
  have hh1 := hh.le_one hP hne
  have he := escape_pos hP hμ hh hw
  have hα0 : 0 ≤ α := he.le.trans hhα
  have hμx := hμ.pos x
  -- a point of the valley of `m` rarely reaches `K` before `m`
  have hval : ∀ {m y : Γ} {K : Finset Γ} {k : Γ → R}, m ∈ M → K ⊆ M.erase m → InValley P M H m y →
      IsPotential P {m} K k → b * (μ y * (1 - k y)) ≤ M.card * (μ m * (1 - step P k m)) := by
    intro m y K k hm hK hy hk
    have hmK : m ∉ K := fun h => (mem_erase.1 (hK h)).1 rfl
    have hk1 := hk.le_one hP ⟨m, by simp⟩
    have hk0 : 0 ≤ μ y * (1 - k y) := mul_nonneg (hμ.pos y).le (sub_nonneg.2 (hk1 y))
    by_cases hym : y = m
    · rw [hym, hk.one m (mem_singleton_self m), sub_self, mul_zero, mul_zero]
      refine mul_nonneg hcard (mul_nonneg (hμ.pos m).le (sub_nonneg.2 ?_))
      exact (hP.step_mono hk1 m).trans_eq (hP.step_const 1 m)
    obtain ⟨g, hg⟩ := exists_isPotential (A := {m}) (B := insert y K) hP ⟨m, by simp⟩
      (disjoint_singleton_left.2 (by simp [Ne.symm hym, hmK]))
    obtain ⟨f, hf⟩ := exists_isPotential (A := {y}) (B := insert m (K.erase y)) hP ⟨y, by simp⟩
      (disjoint_singleton_left.2 (by simp [hym]))
    calc b * (μ y * (1 - k y)) ≤ M.card * step P g y * (μ y * (1 - k y)) :=
          mul_le_mul_of_nonneg_right (le_card_mul_step hP hH hb0 hb1 hb hm hym hy hK hg) hk0
      _ = M.card * (μ y * step P g y * (1 - k y)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (one_sub_potential_le hP hμ hmK hym hk hg hf) hcard
  set V := univ.filter fun y => InValley P M H x y with hV
  -- inside the valley of `x`
  have hin : b * (∑ y ∈ V, μ y - ∑ y ∈ V, μ y * h y) ≤
      Fintype.card Γ * (M.card * (α * μ x)) := by
    rw [← sum_sub_distrib, mul_sum]
    refine (sum_le_card_nsmul V _ (M.card * (α * μ x)) fun y hy => ?_).trans ?_
    · have h1 := hval hx hJM (mem_filter.1 hy).2 hh
      have h2 : M.card * (μ x * (1 - step P h x)) ≤ M.card * (α * μ x) :=
        mul_le_mul_of_nonneg_left (by
          rw [mul_comm α]; exact mul_le_mul_of_nonneg_left hhα hμx.le) hcard
      calc b * (μ y - μ y * h y) = b * (μ y * (1 - h y)) := by ring
        _ ≤ _ := h1.trans h2
    · rw [nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (Nat.cast_le.2 (card_le_univ V))
        (mul_nonneg hcard (mul_nonneg hα0 hμx.le))
  -- outside the valley of `x`
  have hdeep : ∀ m ∈ M, m ≠ x → μ m * h m ≤ δ * μ x := by
    intro m hm hmx
    by_cases hmJ : m ∈ J
    · rw [hh.zero m hmJ, mul_zero]
      exact mul_nonneg hδ0 hμx.le
    · obtain ⟨f, hf⟩ := exists_isPotential (A := {m}) (B := J) hP ⟨m, by simp⟩
        (disjoint_singleton_left.2 hmJ)
      have h1 := potential_mul_escape_le hP hμ hh hf
      have h2 := escape_pos hP hμ hf hw
      refine le_of_mul_le_mul_right (a := 1 - step P f m) ?_ h2
      calc μ m * h m * (1 - step P f m) = μ m * (1 - step P f m) * h m := by ring
        _ ≤ μ x * (1 - step P h x) := h1
        _ ≤ μ x * (δ * (1 - step P f m)) := mul_le_mul_of_nonneg_left (hδ m hm hmx hmJ f hf) hμx.le
        _ = _ := by ring
  have hc0 : 0 ≤ c := by
    by_contra hneg
    have h1 := (sum_nonneg fun y _ => (hμ.pos y).le).trans (hc x hx)
    exact absurd h1 (not_le.2 (mul_neg_of_neg_of_pos (not_le.1 hneg) hμx))
  choose v hvM hv using fun z => exists_inValley (P := P) (H := H) hM z
  have hout : ∀ y ∈ Vᶜ, b * (μ y * h y) ≤ M.card * (α * μ x) + b * (μ y * h (v y)) := by
    intro y hy
    have hvx : v y ≠ x := fun h => by
      rw [mem_compl, hV, mem_filter] at hy
      exact hy ⟨mem_univ y, h ▸ hv y⟩
    obtain ⟨k, hk⟩ := exists_isPotential (A := {v y}) (B := {x}) hP ⟨x, by simp⟩
      (disjoint_singleton.2 hvx)
    have hk1 := hk.le_one hP ⟨x, by simp⟩
    have h1 : h y ≤ 1 - k y + h (v y) := by
      refine le_of_step hP (C := insert (v y) ({x} ∪ J)) (g := fun z => 1 - k z + h (v y))
        ⟨v y, mem_insert_self _ _⟩ (fun z hz => ?_) (fun z hz => ?_) y
      · rw [mem_insert, mem_union, mem_singleton, not_or, not_or] at hz
        have e1 := hh.sub_step (x := z) (by simp [hz])
        have e2 := hk.sub_step (x := z) (by simp [hz])
        rw [step_add, step_sub, hP.step_const, hP.step_const, e1]
        linarith
      · rcases mem_insert.1 hz with rfl | hz
        · simp only [hk.one _ (mem_singleton_self _)]; linarith
        · rcases mem_union.1 hz with hz | hz
          · simp only [hh.one z hz, hk.zero z hz]; linarith [hh0 (v y)]
          · simp only [hh.zero z hz]; linarith [hh0 (v y), hk1 z]
    have h2 := hval (hvM y) (singleton_subset_iff.2 (mem_erase.2 ⟨hvx.symm, hx⟩)) (hv y) hk
    have h3 : μ (v y) * (1 - step P k (v y)) = μ x * step P k x := by
      have h4 := reversal (J := ∅) (g := fun z => 1 - k z) hμ hvx.symm (notMem_empty _)
        (notMem_empty _) (by simpa using hk.one_sub hP) (by simpa using hk)
      rw [step_sub, hP.step_const] at h4
      exact h4.symm
    have h5 : M.card * (μ x * step P k x) ≤ M.card * (α * μ x) :=
      mul_le_mul_of_nonneg_left (by
        rw [mul_comm α]; exact mul_le_mul_of_nonneg_left (hα _ (hvM y) hvx k hk) hμx.le) hcard
    rw [h3] at h2
    have h6 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h1 (hμ.pos y).le) hb0
    linarith [mul_add (μ y) (1 - k y) (h (v y)),
      mul_add b (μ y * (1 - k y)) (μ y * h (v y))]
  have hfar : ∑ y ∈ Vᶜ, μ y * h (v y) ≤ M.card * (c * δ * μ x) := by
    have h1 : ∀ y ∈ Vᶜ, v y ∈ M.erase x := fun y hy => mem_erase.2 ⟨fun h => by
      rw [mem_compl, hV, mem_filter] at hy
      exact hy ⟨mem_univ y, h ▸ hv y⟩, hvM y⟩
    rw [← sum_fiberwise_of_maps_to h1]
    have hle : ∀ m ∈ M.erase x, ∑ y ∈ Vᶜ with v y = m, μ y * h (v y) ≤ c * δ * μ x := by
      intro m hm
      obtain ⟨hmx, hmM⟩ := mem_erase.1 hm
      calc ∑ y ∈ Vᶜ with v y = m, μ y * h (v y) = (∑ y ∈ Vᶜ with v y = m, μ y) * h m := by
            rw [sum_mul]
            exact sum_congr rfl fun y hy => by rw [(mem_filter.1 hy).2]
        _ ≤ (∑ y with InValley P M H m y, μ y) * h m := by
            refine mul_le_mul_of_nonneg_right (sum_le_sum_of_subset_of_nonneg (fun y hy =>
              mem_filter.2 ⟨mem_univ y, (mem_filter.1 hy).2 ▸ hv y⟩) fun y _ _ =>
              (hμ.pos y).le) (hh0 m)
        _ ≤ c * μ m * h m := mul_le_mul_of_nonneg_right (hc m hmM) (hh0 m)
        _ = c * (μ m * h m) := mul_assoc _ _ _
        _ ≤ c * (δ * μ x) := mul_le_mul_of_nonneg_left (hdeep m hmM hmx) hc0
        _ = _ := (mul_assoc _ _ _).symm
    refine (sum_le_card_nsmul _ _ _ hle).trans ?_
    rw [nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.2 (card_le_card (erase_subset x M)))
      (mul_nonneg (mul_nonneg hc0 hδ0) hμx.le)
  have hout' : b * ∑ y ∈ Vᶜ, μ y * h y ≤
      Fintype.card Γ * (M.card * (α * μ x)) + b * (M.card * (c * δ * μ x)) := by
    rw [mul_sum]
    refine (sum_le_sum hout).trans ?_
    rw [sum_add_distrib, ← mul_sum _ _ b, sum_const, nsmul_eq_mul]
    exact add_le_add (mul_le_mul_of_nonneg_right (Nat.cast_le.2 (card_le_univ _))
      (mul_nonneg hcard (mul_nonneg hα0 hμx.le))) (mul_le_mul_of_nonneg_left hfar hb0)
  have hcδ : 0 ≤ b * (M.card * (c * δ * μ x)) := by
    refine mul_nonneg hb0 (mul_nonneg hcard (mul_nonneg (mul_nonneg hc0 hδ0) hμx.le))
  have hrhs : M.card * (Fintype.card Γ * α + b * (c * δ)) * μ x =
      Fintype.card Γ * (M.card * (α * μ x)) + b * (M.card * (c * δ * μ x)) := by ring
  have hcompl : (univ.filter fun y => ¬InValley P M H x y) = Vᶜ := (compl_filter _).symm
  rw [hrhs, hcompl]
  exact ⟨by linarith, hout'⟩

/-- **The mean metastable exit time.** Let `x ∈ M` and `J ⊆ M` with `x ∉ J`, let `w` be the mean
time to reach `J`, and let `1 - step P h x` be the probability of reaching `J` before returning to
`x`. Suppose the chain leaves every other point `m` of `M` outside `J` for `J` more easily than `x`,
by a factor `δ`. Then the product of the weight of `x`, this probability and the mean time from `x`
is the weight of the valley of `x`, up to `|M| (|Γ| α / b + c δ) μ x`. -/
theorem mean_exit_time [IsArtinianRing R] [DecidableRel (InValley P M H)] (hP : IsChain P)
    (hμ : IsReversible P μ) (hH : ∀ m ∈ M, IsPotential P {m} (M.erase m) (H m))
    {b α δ c : R} (hb0 : 0 ≤ b) (hb1 : b ≤ 1)
    (hb : ∀ z, z ∉ M → ∀ g, IsPotential P M {z} g → b ≤ step P g z)
    {x : Γ} (hx : x ∈ M) (hα : ∀ m ∈ M, m ≠ x → ∀ g, IsPotential P {m} {x} g → step P g x ≤ α)
    (hc : ∀ m ∈ M, ∑ y with InValley P M H m y, μ y ≤ c * μ m)
    {J : Finset Γ} (hJM : J ⊆ M.erase x) {h w : Γ → R}
    (hh : IsPotential P {x} J h) (hw : IsMeanTime P J w) (hhα : 1 - step P h x ≤ α)
    (hδ0 : 0 ≤ δ) (hδ : ∀ m ∈ M, m ≠ x → m ∉ J → ∀ f, IsPotential P {m} J f →
      1 - step P h x ≤ δ * (1 - step P f m)) :
    b * |μ x * (1 - step P h x) * w x - ∑ y with InValley P M H x y, μ y| ≤
      M.card * (Fintype.card Γ * α + b * (c * δ)) * μ x := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hh0 := hh.nonneg hP hne
  have hh1 := hh.le_one hP hne
  obtain ⟨h1, h2⟩ := valley_bounds hP hμ hH hb0 hb1 hb hx hα hc hJM hh hw hhα hδ0 hδ
  have h3 : ∑ y with InValley P M H x y, μ y * h y ≤ ∑ y with InValley P M H x y, μ y :=
    sum_le_sum fun y _ => mul_le_of_le_one_right (hμ.pos y).le (hh1 y)
  have h4 : 0 ≤ ∑ y with ¬InValley P M H x y, μ y * h y :=
    sum_nonneg fun y _ => mul_nonneg (hμ.pos y).le (hh0 y)
  rw [mul_meanTime hμ hh hw, ← sum_filter_add_sum_filter_not univ (fun y => InValley P M H x y),
    ← abs_of_nonneg hb0, ← abs_mul, abs_of_nonneg hb0, abs_le]
  have h5 := mul_le_mul_of_nonneg_left h3 hb0
  have h6 := mul_nonneg hb0 h4
  rw [mul_sub] at h1
  rw [mul_sub, mul_add]
  constructor <;> linarith

/-- **The weight of the square of the potential** is also the weight of the valley of `x`, up to
twice the error of `mean_exit_time`. With `mul_potentialTime` this shows that the time `f x` in
`exists_eigenvalue_near` is the mean exit time up to a factor that tends to one. -/
theorem sum_sq_potential [IsArtinianRing R] [DecidableRel (InValley P M H)] (hP : IsChain P)
    (hμ : IsReversible P μ) (hH : ∀ m ∈ M, IsPotential P {m} (M.erase m) (H m))
    {b α δ c : R} (hb0 : 0 ≤ b) (hb1 : b ≤ 1)
    (hb : ∀ z, z ∉ M → ∀ g, IsPotential P M {z} g → b ≤ step P g z)
    {x : Γ} (hx : x ∈ M) (hα : ∀ m ∈ M, m ≠ x → ∀ g, IsPotential P {m} {x} g → step P g x ≤ α)
    (hc : ∀ m ∈ M, ∑ y with InValley P M H m y, μ y ≤ c * μ m)
    {J : Finset Γ} (hJM : J ⊆ M.erase x) {h w : Γ → R}
    (hh : IsPotential P {x} J h) (hw : IsMeanTime P J w) (hhα : 1 - step P h x ≤ α)
    (hδ0 : 0 ≤ δ) (hδ : ∀ m ∈ M, m ≠ x → m ∉ J → ∀ f, IsPotential P {m} J f →
      1 - step P h x ≤ δ * (1 - step P f m)) :
    b * |∑ y, μ y * h y ^ 2 - ∑ y with InValley P M H x y, μ y| ≤
      2 * (M.card * (Fintype.card Γ * α + b * (c * δ)) * μ x) := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hh0 := hh.nonneg hP hne
  have hh1 := hh.le_one hP hne
  obtain ⟨h1, h2⟩ := valley_bounds hP hμ hH hb0 hb1 hb hx hα hc hJM hh hw hhα hδ0 hδ
  have h3 : ∑ y with InValley P M H x y, μ y * h y ^ 2 ≤ ∑ y with InValley P M H x y, μ y :=
    sum_le_sum fun y _ => mul_le_of_le_one_right (hμ.pos y).le (pow_le_one₀ (hh0 y) (hh1 y))
  have h4 : 0 ≤ ∑ y with ¬InValley P M H x y, μ y * h y ^ 2 :=
    sum_nonneg fun y _ => mul_nonneg (hμ.pos y).le (sq_nonneg _)
  have h5 : ∑ y with ¬InValley P M H x y, μ y * h y ^ 2 ≤
      ∑ y with ¬InValley P M H x y, μ y * h y := sum_le_sum fun y _ =>
    mul_le_mul_of_nonneg_left (pow_le_of_le_one (hh0 y) (hh1 y) two_ne_zero) (hμ.pos y).le
  have h6 : 2 * ∑ y with InValley P M H x y, μ y * h y ≤
      ∑ y with InValley P M H x y, μ y + ∑ y with InValley P M H x y, μ y * h y ^ 2 := by
    rw [mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun y _ => ?_
    have := mul_nonneg (hμ.pos y).le (sq_nonneg (1 - h y))
    linarith [(by ring : μ y * (1 - h y) ^ 2 = μ y + μ y * h y ^ 2 - 2 * (μ y * h y))]
  rw [← sum_filter_add_sum_filter_not univ (fun y => InValley P M H x y),
    ← abs_of_nonneg hb0, ← abs_mul, abs_of_nonneg hb0, abs_le]
  have e3 := mul_le_mul_of_nonneg_left h3 hb0
  have e4 := mul_nonneg hb0 h4
  have e5 := mul_le_mul_of_nonneg_left h5 hb0
  have e6 := mul_le_mul_of_nonneg_left h6 hb0
  have e7 : 0 ≤ M.card * (Fintype.card Γ * α + b * (c * δ)) * μ x :=
    (mul_nonneg hb0 (sum_nonneg fun y _ => mul_nonneg (hμ.pos y).le (hh0 y))).trans h2
  rw [mul_sub] at h1
  rw [mul_add] at e6
  rw [mul_sub, mul_add]
  constructor <;> linarith

end MathlibExt.ReversibleChain
