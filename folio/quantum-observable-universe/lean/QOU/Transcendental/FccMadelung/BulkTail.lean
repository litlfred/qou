import QOU.Transcendental.FccMadelung.FillingCount
import QOU.Transcendental.FccMadelung.FillingPartialCount
import QOU.Transcendental.Nuclear.FccBallSiteSumBound

/-!
# A summable pair correction is `|P|·G + o(|P|)`

Let `δ(w) = O(|w|_∞⁻⁴)`. Then `G = Σ over the nonzero FCC sites of δ` converges, and over a ball
filling `Σ_{a ≠ b} δ(a − b) = |P|·G + o(|P|)`: a site at depth `d` below the surface misses only
`w` with `|w|_∞ ≥ d/2`, a tail at most `52K/(d/2)` by the shell count `24k² + 2`, and the sites
within a fixed depth of the surface are `O(N)` by the ball count.

Archimedean step: T3 bulk_tail
-/

open MeasureTheory Set Real
open QOU.Nuclear.FccBallCoulombLimit QOU.Nuclear.FccBallCoulombLimit.SiteSum QOU.Radial
open QOU.Nuclear.FccBallCoulombLimit.CrossMeasure

namespace QOU.FccMadelung



set_option maxHeartbeats 16000000 in
/-- **Bulk pair correction:** `Σ_{a≠b} δ(a − b) = |P|·Σ_{w FCC, w ≠ 0} δ(w) + o(|P|)`. -/
theorem bulk_tail (δ : Site → ℝ) (K₀ : ℝ) (hK₀ : 0 ≤ K₀)
    (hδ : ∀ w, w ≠ 0 → |δ w| ≤ K₀ / (supNorm w : ℝ) ^ 4) (ε : ℝ) (hε : 0 < ε) :
    ∃ N₀ : ℝ, ∀ P : Finset Site, (∀ x ∈ P, IsFcc x) → ∀ N : ℤ, (∀ x ∈ P, normSq x ≤ N) →
    (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    |∑ q ∈ P.offDiag, δ (q.1 - q.2) -
      P.card * ∑' w : Site, (if IsFcc w ∧ w ≠ 0 then δ w else 0)| ≤ ε * P.card := by
  have iota_norm : ∀ (a : Site), ‖SiteSum.ι a‖ = √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) := by
    intro a
    rw [EuclideanSpace.norm_eq, Fin.sum_univ_three]
    simp [SiteSum.ι, crossCentre, coord, sq_abs]
  have inv_sq_tail : ∀ (k₀ : ℕ) (hk₀ : 1 ≤ k₀) (M : ℕ), ∑ k ∈ Finset.Icc k₀ M, (1 : ℝ) / (k : ℝ) ^ 2 ≤ 2 / k₀ := by
    intro k₀ hk₀ M
    have step : ∀ m : ℕ, ∑ k ∈ Finset.Icc k₀ (k₀ + m), (1 : ℝ) / (k : ℝ) ^ 2 ≤
        2 / k₀ - 2 / ((k₀ + m + 1 : ℕ) : ℝ) := by
      intro m
      induction m with
      | zero =>
        simp only [add_zero, Finset.Icc_self, Finset.sum_singleton]
        have h0 : (0 : ℝ) < k₀ := by exact_mod_cast hk₀
        push_cast
        rw [div_sub_div _ _ h0.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        have h1 : (1 : ℝ) ≤ k₀ := by exact_mod_cast hk₀
        nlinarith
      | succ m ih =>
        rw [show k₀ + (m + 1) = (k₀ + m) + 1 by ring, Finset.sum_Icc_succ_top (by omega)]
        have h0 : (0 : ℝ) < ((k₀ + m + 1 : ℕ) : ℝ) := by positivity
        have key : (1 : ℝ) / (((k₀ + m + 1 : ℕ) : ℝ)) ^ 2 ≤
            2 / ((k₀ + m + 1 : ℕ) : ℝ) - 2 / ((k₀ + m + 1 + 1 : ℕ) : ℝ) := by
          push_cast
          rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
          nlinarith
        push_cast at ih key ⊢
        linarith
    rcases lt_or_ge M k₀ with h | h
    · rw [Finset.Icc_eq_empty (by omega), Finset.sum_empty]; positivity
    · obtain ⟨m, rfl⟩ : ∃ m, M = k₀ + m := ⟨M - k₀, by omega⟩
      have := step m
      have : (0 : ℝ) ≤ 2 / ((k₀ + m + 1 : ℕ) : ℝ) := by positivity
      linarith
  have lattice_tail : ∀ (S : Finset Site) (k₀ : ℕ) (hk₀ : 1 ≤ k₀) (hS : ∀ z ∈ S, k₀ ≤ supNorm z), ∑ z ∈ S, (1 : ℝ) / (supNorm z : ℝ) ^ 4 ≤ 52 / k₀ := by
    intro S k₀ hk₀ hS
    have card_box : ∀ (k : ℕ), (box k).card = (2 * k + 1) ^ 3 := by
      intro k
      simp only [box, Finset.card_product, Int.card_Icc]
      have : (k : ℤ) + 1 - -(k : ℤ) = ((2 * k + 1 : ℕ) : ℤ) := by push_cast; ring
      rw [this, Int.toNat_natCast]; ring
    have mem_box_iff : ∀ (k : ℕ) (z : Site), z ∈ box k ↔ supNorm z ≤ k := by
      intro k z
      obtain ⟨a, b, c⟩ := z
      simp only [box, Finset.mem_product, Finset.mem_Icc, supNorm, max_le_iff]
      omega
    have card_shell : ∀ (k : ℕ) (hk : 1 ≤ k), ((box k).filter (fun z => supNorm z = k)).card = 24 * k ^ 2 + 2 := by
      intro k hk
      have hsplit : (box k).filter (fun z => supNorm z = k) = box k \ box (k - 1) := by
        ext z; simp only [Finset.mem_filter, Finset.mem_sdiff, mem_box_iff]; omega
      have hsub : box (k - 1) ⊆ box k := by
        intro z; simp only [mem_box_iff]; omega
      rw [hsplit, Finset.card_sdiff, Finset.inter_eq_left.mpr hsub, card_box, card_box]
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      simp only [Nat.add_sub_cancel]
      have : (2 * (j + 1) + 1) ^ 3 = (2 * j + 1) ^ 3 + (24 * (j + 1) ^ 2 + 2) := by ring
      omega
    set M := S.sup supNorm
    have hsub : S ⊆ (box M).filter (fun z => k₀ ≤ supNorm z) := by
      intro z hz
      simp only [Finset.mem_filter]
      exact ⟨(mem_box_iff M z).mpr (Finset.le_sup hz), hS z hz⟩
    have hnn : ∀ z ∈ (box M).filter (fun z => k₀ ≤ supNorm z), z ∉ S →
        (0 : ℝ) ≤ 1 / (supNorm z : ℝ) ^ 4 := fun _ _ _ => by positivity
    refine (Finset.sum_le_sum_of_subset_of_nonneg hsub hnn).trans ?_
    have hmaps : ∀ z ∈ (box M).filter (fun z => k₀ ≤ supNorm z), supNorm z ∈ Finset.Icc k₀ M := by
      intro z hz
      simp only [Finset.mem_filter, mem_box_iff] at hz
      simp only [Finset.mem_Icc]
      exact ⟨hz.2, hz.1⟩
    rw [← Finset.sum_fiberwise_of_maps_to hmaps]
    have hfib : ∀ k ∈ Finset.Icc k₀ M,
        ∑ z ∈ ((box M).filter (fun z => k₀ ≤ supNorm z)).filter (fun z => supNorm z = k),
          (1 : ℝ) / (supNorm z : ℝ) ^ 4 ≤ 26 * (1 / (k : ℝ) ^ 2) := by
      intro k hk
      simp only [Finset.mem_Icc] at hk
      have hk1 : 1 ≤ k := le_trans hk₀ hk.1
      have hfeq : ((box M).filter (fun z => k₀ ≤ supNorm z)).filter (fun z => supNorm z = k) =
          (box k).filter (fun z => supNorm z = k) := by
        ext z; simp only [Finset.mem_filter, mem_box_iff]
        constructor
        · rintro ⟨⟨_, _⟩, h⟩; exact ⟨h.le, h⟩
        · rintro ⟨_, h⟩
          exact ⟨⟨by omega, by omega⟩, h⟩
      rw [hfeq, Finset.sum_congr rfl (fun z hz => by rw [(Finset.mem_filter.mp hz).2]),
        Finset.sum_const, card_shell k hk1, nsmul_eq_mul]
      have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
      push_cast
      rw [show (1 : ℝ) / (k : ℝ) ^ 4 = 1 / (k : ℝ) ^ 2 * (1 / (k : ℝ) ^ 2) by field_simp]
      have h1 : (1 : ℝ) / (k : ℝ) ^ 2 ≤ 1 := by
        rw [div_le_one (by positivity)]; exact_mod_cast Nat.one_le_pow _ _ hk1
      have h0 : (0 : ℝ) ≤ 1 / (k : ℝ) ^ 2 := by positivity
      have : (24 * (k : ℝ) ^ 2 + 2) * (1 / (k : ℝ) ^ 2) = 24 + 2 * (1 / (k : ℝ) ^ 2) := by
        field_simp
      nlinarith
    refine (Finset.sum_le_sum hfib).trans ?_
    rw [← Finset.mul_sum]
    have := inv_sq_tail k₀ hk₀ M
    have : (26 : ℝ) * (2 / k₀) = 52 / k₀ := by ring
    nlinarith
  have offDiag_sum : ∀ (P : Finset Site) (F : Site → Site → ℝ), ∑ q ∈ P.offDiag, F q.1 q.2 = ∑ a ∈ P, ∑ b ∈ P.erase a, F a b := by
    intro P F
    have e : P.offDiag = (P ×ˢ P).filter (fun q : Site × Site => q.1 ≠ q.2) := by
      ext q; simp [Finset.mem_offDiag, and_assoc]
    rw [e, Finset.sum_filter, Finset.sum_product]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← Finset.sum_filter]
    congr 1
    ext b; simp [Finset.mem_erase, and_comm, eq_comm]
  have bulk_summable : Summable (fun w : Site => if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4) ∧ ∀ k₀ : ℕ, 1 ≤ k₀ → ∑' w : Site, (if k₀ ≤ supNorm w then (if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4) else 0) ≤ 52 / k₀ := by
    have one_le_supNorm : ∀ (w : Site) (hw : w ≠ 0), 1 ≤ supNorm w := by
      intro w hw
      by_contra h
      apply hw
      have h0 : supNorm w = 0 := by omega
      simp only [supNorm, Nat.max_eq_zero_iff, Int.natAbs_eq_zero] at h0
      obtain ⟨h1, h2, h3⟩ := h0
      ext <;> simp [h1, h2, h3]
    have hb0 : ∀ w : Site, 0 ≤ (if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4) := by
      intro w; split_ifs <;> positivity
    constructor
    · refine summable_of_sum_le (c := 52) (fun w => hb0 w) fun S => ?_
      rw [← Finset.sum_filter_add_sum_filter_not S (fun w : Site => w = 0)]
      have h1 : ∑ w ∈ S.filter (fun w : Site => w = 0),
          (if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4) = 0 :=
        Finset.sum_eq_zero fun w hw => by rw [if_pos (Finset.mem_filter.1 hw).2]
      have h2 : ∑ w ∈ S.filter (fun w : Site => ¬ w = 0),
          (if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4) =
          ∑ w ∈ S.filter (fun w : Site => ¬ w = 0), 1 / (supNorm w : ℝ) ^ 4 :=
        Finset.sum_congr rfl fun w hw => by rw [if_neg (Finset.mem_filter.1 hw).2]
      rw [h1, h2, zero_add]
      have := lattice_tail (S.filter (fun w : Site => ¬ w = 0)) 1 le_rfl
        fun z hz => one_le_supNorm z (Finset.mem_filter.1 hz).2
      simpa using this
    · intro k₀ hk₀
      refine tsum_le_of_sum_le' (by positivity) fun S => ?_
      rw [← Finset.sum_filter]
      have h2 : ∑ w ∈ S.filter (fun w : Site => k₀ ≤ supNorm w),
          (if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4) =
          ∑ w ∈ S.filter (fun w : Site => k₀ ≤ supNorm w), 1 / (supNorm w : ℝ) ^ 4 := by
        refine Finset.sum_congr rfl fun w hw => ?_
        have hw2 := (Finset.mem_filter.1 hw).2
        rw [if_neg]
        rintro rfl; simp [supNorm] at hw2; omega
      rw [h2]
      exact lattice_tail _ k₀ hk₀ fun z hz => (Finset.mem_filter.1 hz).2
  have iota_sub : ∀ (a w : Site), SiteSum.ι (a - w) = SiteSum.ι a - SiteSum.ι w := by
    intro a w
    ext i; fin_cases i <;> simp [SiteSum.ι, CrossMeasure.crossCentre, coord]
  have g_le_two_supNorm : ∀ (w : Site), √((w.1 : ℝ) ^ 2 + (w.2.1 : ℝ) ^ 2 + (w.2.2 : ℝ) ^ 2) ≤ 2 * (supNorm w : ℝ) := by
    intro w
    have hc : ∀ c : ℤ, c.natAbs ≤ supNorm w → (c : ℝ) ^ 2 ≤ (supNorm w : ℝ) ^ 2 := by
      intro c hc
      have h1 : |(c : ℝ)| ≤ (supNorm w : ℝ) := by
        rw [← Int.cast_abs, ← Int.natCast_natAbs]; exact_mod_cast hc
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) h1 2
    have h1 := hc w.1 (by simp [supNorm])
    have h2 := hc w.2.1 (by simp [supNorm])
    have h3 := hc w.2.2 (by simp [supNorm])
    rw [Real.sqrt_le_left (by positivity)]
    nlinarith
  obtain ⟨hsum, htail⟩ := bulk_summable
  set b : Site → ℝ := fun w => if w = 0 then (0 : ℝ) else 1 / (supNorm w : ℝ) ^ 4 with hb
  set f : Site → ℝ := fun w => if IsFcc w ∧ w ≠ 0 then δ w else 0 with hf
  set G := ∑' w : Site, f w with hG
  have hb0 : ∀ w, 0 ≤ b w := fun w => by simp only [hb]; split_ifs <;> positivity
  have hfb : ∀ w, |f w| ≤ K₀ * b w := by
    intro w
    simp only [hf, hb]
    split_ifs with h1 h2
    · exact absurd h2 h1.2
    · rw [mul_one_div]; exact hδ w h1.2
    · simp only [abs_zero]; exact le_refl _ |>.trans (by simp)
    · simp only [abs_zero]; positivity
  have hKb : Summable (fun w => K₀ * b w) := hsum.mul_left K₀
  have one_le_supNorm : ∀ (w : Site) (hw : w ≠ 0), 1 ≤ supNorm w := by
    intro w hw
    by_contra h
    apply hw
    have h0 : supNorm w = 0 := by omega
    simp only [supNorm, Nat.max_eq_zero_iff, Int.natAbs_eq_zero] at h0
    obtain ⟨h1, h2, h3⟩ := h0
    ext <;> simp [h1, h2, h3]
  -- one site against the rest
  have hper : ∀ P : Finset Site, (∀ x ∈ P, IsFcc x) → ∀ a ∈ P, ∀ k : ℕ, 1 ≤ k →
      (∀ w, IsFcc w → w ≠ 0 → a - w ∉ P → k ≤ supNorm w) →
      |∑ c ∈ P.erase a, δ (a - c) - G| ≤ K₀ * (52 / k) := by
    intro P hF a ha k hk hcond
    set W := (P.erase a).image (fun c => a - c) with hW
    have hinj : Set.InjOn (fun c => a - c) ↑(P.erase a) := fun x _ y _ h => by simpa using h
    have hsW : ∑ c ∈ P.erase a, δ (a - c) = ∑ w ∈ W, f w := by
      rw [hW, Finset.sum_image hinj]
      refine Finset.sum_congr rfl fun c hc => ?_
      have hc' := Finset.mem_erase.1 hc
      have hfcc : IsFcc (a - c) := by
        have h1 := hF a ha; have h2 := hF c hc'.2
        simp only [IsFcc] at h1 h2 ⊢
        have : a.1 - c.1 + (a.2.1 - c.2.1) + (a.2.2 - c.2.2) =
          (a.1 + a.2.1 + a.2.2) - (c.1 + c.2.1 + c.2.2) := by ring
        simp only [Prod.fst_sub, Prod.snd_sub]
        rw [this]; exact h1.sub h2
      have hne : a - c ≠ 0 := sub_ne_zero.2 (Ne.symm hc'.1)
      simp only [hf, if_pos (And.intro hfcc hne)]
    set f₂ : Site → ℝ := fun w => if w ∈ W then 0 else f w with hf₂
    have hf₂b : ∀ w, ‖f₂ w‖ ≤ K₀ * b w := by
      intro w; simp only [hf₂, Real.norm_eq_abs]
      split_ifs
      · simp only [abs_zero]; exact mul_nonneg hK₀ (hb0 w)
      · exact hfb w
    have hf₂s : Summable f₂ := hKb.of_norm_bounded hf₂b
    have hf₁s : Summable (fun w => if w ∈ W then f w else 0) :=
      summable_of_ne_finset_zero (s := W) fun w hw => by simp [hw]
    have hsplit : G = ∑ w ∈ W, f w + ∑' w, f₂ w := by
      have e : f = fun w => (if w ∈ W then f w else 0) + f₂ w := by
        funext w; simp only [hf₂]; split_ifs <;> simp
      rw [hG, e, hf₁s.tsum_add hf₂s]
      congr 1
      rw [tsum_eq_sum (s := W) fun w hw => by simp [hw]]
      exact Finset.sum_congr rfl fun w hw => by simp [hw, hf₂]
    rw [hsW, hsplit, show ∀ x y : ℝ, x - (x + y) = -y by intros; ring, abs_neg]
    have hpt : ∀ w, ‖f₂ w‖ ≤ K₀ * (if k ≤ supNorm w then b w else 0) := by
      intro w
      simp only [hf₂, Real.norm_eq_abs]
      by_cases hwW : w ∈ W
      · simp only [if_pos hwW, abs_zero]; split_ifs <;> positivity
      · simp only [if_neg hwW]
        by_cases hfw : IsFcc w ∧ w ≠ 0
        · have hnot : a - w ∉ P := by
            intro hin
            apply hwW
            rw [hW, Finset.mem_image]
            refine ⟨a - w, Finset.mem_erase.2 ⟨?_, hin⟩, by simp⟩
            intro h; apply hfw.2
            have : a - w - a = a - a := by rw [h]
            simpa using this
          rw [if_pos (hcond w hfw.1 hfw.2 hnot)]
          exact hfb w
        · simp only [hf, if_neg hfw, abs_zero]; split_ifs <;> positivity
    have hgs : Summable (fun w => K₀ * (if k ≤ supNorm w then b w else 0)) := by
      refine (hsum.mul_left K₀).of_nonneg_of_le (fun w => ?_) (fun w => ?_)
      · split_ifs <;> positivity
      · split_ifs
        · exact le_rfl
        · exact mul_le_mul_of_nonneg_left (hb0 w) hK₀
    calc |∑' w, f₂ w| = ‖∑' w, f₂ w‖ := (Real.norm_eq_abs _).symm
      _ ≤ ∑' w, ‖f₂ w‖ := norm_tsum_le_tsum_norm (hgs.of_norm_bounded (fun w => by
          rw [norm_norm]; exact hpt w))
      _ ≤ ∑' w, K₀ * (if k ≤ supNorm w then b w else 0) :=
          Summable.tsum_le_tsum hpt (hgs.of_norm_bounded (fun w => by rw [norm_norm]; exact hpt w)) hgs
      _ = K₀ * ∑' w, (if k ≤ supNorm w then b w else 0) := tsum_mul_left
      _ ≤ K₀ * (52 / k) := mul_le_mul_of_nonneg_left (htail k hk) hK₀
  obtain ⟨R₀, hR₀⟩ := count_little_o 1 one_pos
  obtain ⟨N₁, hN₁⟩ := filling_count 1 one_pos
  set k : ℕ := ⌈104 * K₀ / ε⌉₊ + 1 with hk
  have hk1 : 1 ≤ k := by omega
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hkε : K₀ * (52 / k) ≤ ε / 2 := by
    have h1 : 104 * K₀ / ε ≤ (k : ℝ) := by
      have := Nat.le_ceil (104 * K₀ / ε)
      rw [hk]; push_cast; linarith
    rw [div_le_iff₀ hε] at h1
    rw [mul_div_assoc', div_le_iff₀ hk0]; nlinarith
  set Rb := max (R₀ + 2 * k) (104 * K₀ * (16 * k + 3) / ε + 2 * k + 3) with hRb
  refine ⟨max N₁ (Rb ^ 2), fun P hF N hle hlt hN => ?_⟩
  have hNN₁ : N₁ ≤ (N : ℝ) := (le_max_left _ _).trans hN
  have hNRb : Rb ^ 2 ≤ (N : ℝ) := (le_max_right _ _).trans hN
  have hq0 : 0 ≤ 104 * K₀ * (16 * k + 3) / ε := by positivity
  have hRb1 : R₀ + 2 * k ≤ Rb := le_max_left _ _
  have hRb2 : 104 * K₀ * (16 * k + 3) / ε + 2 * k + 3 ≤ Rb := le_max_right _ _
  set R := √(N : ℝ) with hRdef
  have hRRb : Rb ≤ R := Real.le_sqrt_of_sq_le hNRb
  have hN0 : (0 : ℝ) ≤ N := le_trans (sq_nonneg _) hNRb
  have hRsq : R ^ 2 = N := Real.sq_sqrt hN0
  set r := R - 2 * k with hr
  have hr0 : 3 ≤ r := by linarith
  have hrR₀ : R₀ ≤ r := by linarith
  have hrR : r < R := by linarith
  have hR3 : 3 ≤ R := by linarith
  set g : Site → ℝ := fun a => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) with hg
  have hcnt := hN₁ P hF N hle hlt hNN₁
  rw [← hRdef] at hcnt
  have hcr := hR₀ r hrR₀
  have hpc := filling_partial_count P hF N hlt r (by linarith) hrR
  rw [abs_le] at hcnt hcr
  rw [offDiag_sum P (fun a c => δ (a - c))]
  have hdec : ∑ a ∈ P, ∑ c ∈ P.erase a, δ (a - c) - P.card * G =
      ∑ a ∈ P, (∑ c ∈ P.erase a, δ (a - c) - G) := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul]
  rw [hdec, ← Finset.sum_filter_add_sum_filter_not P (fun a => g a ≤ r)]
  set Pin := P.filter (fun a => g a ≤ r) with hPin
  set Pout := P.filter (fun a => ¬ g a ≤ r) with hPout
  have hcard : (Pin.card : ℝ) + Pout.card = P.card := by
    have := Finset.filter_card_add_filter_neg_card_eq_card (s := P) (fun a => g a ≤ r)
    exact_mod_cast this
  -- inner sites
  have hin : |∑ a ∈ Pin, (∑ c ∈ P.erase a, δ (a - c) - G)| ≤ Pin.card * (ε / 2) := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun a ha => ?_
    obtain ⟨haP, har⟩ := Finset.mem_filter.1 ha
    refine (hper P hF a haP k hk1 fun w hw hw0 hnot => ?_).trans hkε
    have hfcc : IsFcc (a - w) := by
      have h1 := hF a haP
      simp only [IsFcc] at h1 hw ⊢
      have : (a - w).1 + (a - w).2.1 + (a - w).2.2 =
          (a.1 + a.2.1 + a.2.2) - (w.1 + w.2.1 + w.2.2) := by
        simp only [Prod.fst_sub, Prod.snd_sub]; ring
      rw [this]; exact h1.sub hw
    have hge : N ≤ normSq (a - w) := by
      by_contra h; exact hnot (hlt _ hfcc (lt_of_not_ge h))
    have hge' : (N : ℝ) ≤ ((normSq (a - w) : ℤ) : ℝ) := by exact_mod_cast hge
    have hgaw : R ≤ g (a - w) := by
      simp only [normSq] at hge'; push_cast at hge'
      exact Real.sqrt_le_sqrt hge'
    have htri : g (a - w) ≤ g a + g w := by
      simp only [hg]
      rw [← iota_norm, ← iota_norm, ← iota_norm, iota_sub]
      exact norm_sub_le _ _
    have h2 := g_le_two_supNorm w
    have : (k : ℝ) ≤ supNorm w := by
      have : 2 * (k : ℝ) ≤ 2 * supNorm w := by simp only [hg] at htri hgaw har; linarith
      linarith
    exact_mod_cast this
  -- outer sites
  have hout : |∑ a ∈ Pout, (∑ c ∈ P.erase a, δ (a - c) - G)| ≤ Pout.card * (K₀ * 52) := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun a ha => ?_
    have := hper P hF a (Finset.mem_filter.1 ha).1 1 le_rfl
      fun w _ hw0 _ => one_le_supNorm w hw0
    simpa using this
  -- count of the outer sites
  have hsubf : P.filter (fun a : Site => a ≠ 0 ∧ g a ≤ r) ⊆ Pin := by
    intro a ha; rw [Finset.mem_filter] at ha ⊢; exact ⟨ha.1, ha.2.2⟩
  have hPin_ge : ((P.filter (fun a : Site => a ≠ 0 ∧ g a ≤ r)).card : ℝ) ≤ Pin.card := by
    exact_mod_cast Finset.card_le_card hsubf
  rw [hpc] at hPin_ge
  have hpi4 := Real.pi_le_four
  have hpi2 := Real.two_le_pi
  have hRr : R ^ 3 - r ^ 3 ≤ 6 * k * R ^ 2 := by
    have e : R ^ 3 - r ^ 3 = 2 * k * (R ^ 2 + R * r + r ^ 2) := by rw [hr]; ring
    rw [e]
    have : R * r ≤ R ^ 2 := by nlinarith
    have : r ^ 2 ≤ R ^ 2 := by nlinarith
    nlinarith
  have hPout : (Pout.card : ℝ) ≤ (16 * k + 3) * R ^ 2 := by
    have h1 : (Pout.card : ℝ) ≤ 2 * π / 3 * (R ^ 3 - r ^ 3) + R ^ 2 + r ^ 2 + 1 := by
      have := hcnt.2; have := hcr.1; linarith
    have h2 : 2 * π / 3 * (R ^ 3 - r ^ 3) ≤ 2 * π / 3 * (6 * k * R ^ 2) :=
      mul_le_mul_of_nonneg_left hRr (by positivity)
    have h3 : 2 * π / 3 * (6 * k * R ^ 2) ≤ 16 * k * R ^ 2 := by
      have : 0 ≤ (k : ℝ) * R ^ 2 := by positivity
      nlinarith
    have : r ^ 2 ≤ R ^ 2 := by nlinarith
    have : (1 : ℝ) ≤ R ^ 2 := by nlinarith
    nlinarith
  have hA : R ^ 3 ≤ P.card := by
    have := hcnt.1
    have hR2 : 0 ≤ R ^ 2 := sq_nonneg R
    have h1 : 3 * R ^ 2 ≤ R ^ 3 := by
      have : R ^ 3 = R * R ^ 2 := by ring
      rw [this]; exact mul_le_mul_of_nonneg_right hR3 hR2
    have h2 : 4 / 3 * R ^ 3 ≤ 2 * π / 3 * R ^ 3 :=
      mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    have : R ^ 3 ≤ 2 * π / 3 * R ^ 3 - 1 * R ^ 2 := by linarith
    linarith
  have hfar : (Pout.card : ℝ) * (K₀ * 52) ≤ ε / 2 * P.card := by
    have h1 : 104 * K₀ * (16 * k + 3) / ε ≤ R := by linarith
    rw [div_le_iff₀ hε] at h1
    have h2 : (Pout.card : ℝ) * (K₀ * 52) ≤ (16 * k + 3) * R ^ 2 * (K₀ * 52) :=
      mul_le_mul_of_nonneg_right hPout (by positivity)
    have h3 : (16 * k + 3) * R ^ 2 * (K₀ * 52) ≤ ε / 2 * R ^ 3 := by
      have : 0 ≤ R ^ 2 := by positivity
      nlinarith
    have h4 : ε / 2 * R ^ 3 ≤ ε / 2 * P.card := mul_le_mul_of_nonneg_left hA (by positivity)
    linarith
  have hPinA : (Pin.card : ℝ) * (ε / 2) ≤ ε / 2 * P.card := by
    have : (Pin.card : ℝ) ≤ P.card := by
      have := Nat.cast_nonneg (α := ℝ) Pout.card; linarith
    nlinarith
  calc _ ≤ |∑ a ∈ Pin, (∑ c ∈ P.erase a, δ (a - c) - G)| +
        |∑ a ∈ Pout, (∑ c ∈ P.erase a, δ (a - c) - G)| := abs_add_le _ _
    _ ≤ Pin.card * (ε / 2) + Pout.card * (K₀ * 52) := add_le_add hin hout
    _ ≤ ε * P.card := by linarith

end QOU.FccMadelung
