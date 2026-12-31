import QOU.Transcendental.MathlibExt.AsymptoticLinking.MeanErgodicFlow

/-!
# The edge terms of the orbit sum are small in the mean

The flow preserves the measure, so a function of the shifted pair `(g_a x, g_b y)` has the same
mean as the function itself (`lintegral_shift`). The edge terms of the orbit sum, `N₁` and `N₂`
differences and four corner terms, are therefore at most `2 N₁ ‖F‖ + 2 N₂ ‖G‖ + 4 ‖H‖` in the mean
(`edge_mean`).

Archimedean step: T1 a measure-preserving change of variables
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [MeasurableSpace M] {ν : Measure M} [IsFiniteMeasure ν] {g : ℝ → M → M}

/-- The mean of `‖F‖` on pairs. -/
abbrev nF (ν : Measure M) (F : M × M → ℝ) : ℝ≥0∞ := ∫⁻ w, ‖F w‖ₑ ∂(ν.prod ν)

lemma lintegral_shift {F : M × M → ℝ} (hF : Measurable F) (pr : ∀ t, MeasurePreserving (g t) ν ν)
    (a b : ℝ) : ∫⁻ p, ‖F (g a p.1, g b p.2)‖ₑ ∂(ν.prod ν) = nF ν F :=
  ((pr a).prod (pr b)).lintegral_comp hF.enorm

lemma measurable_shift {F : M × M → ℝ} (hF : Measurable F) (pr : ∀ t, MeasurePreserving (g t) ν ν)
    (a b : ℝ) : Measurable fun p : M × M => ‖F (g a p.1, g b p.2)‖ₑ :=
  (hF.comp ((pr a).prod (pr b)).measurable).enorm

/-- **The edge terms are at most `2 N₁ ‖F‖ + 2 N₂ ‖G‖ + 4 ‖H‖` in the mean.** -/
theorem edge_mean {F G H : M × M → ℝ} (hF : Measurable F) (hG : Measurable G) (hH : Measurable H)
    (pr : ∀ t, MeasurePreserving (g t) ν ν) (N₁ N₂ : ℕ) :
    ∫⁻ p, ‖∑ i ∈ Finset.range N₁, (F (g i p.1, g N₂ p.2) - F (g i p.1, g 0 p.2)) +
        ∑ j ∈ Finset.range N₂, (G (g N₁ p.1, g j p.2) - G (g 0 p.1, g j p.2)) +
        (H (g N₁ p.1, g N₂ p.2) - H (g N₁ p.1, g 0 p.2) - H (g 0 p.1, g N₂ p.2) +
          H (g 0 p.1, g 0 p.2))‖ₑ ∂(ν.prod ν) ≤
      2 * N₁ * nF ν F + 2 * N₂ * nF ν G + 4 * nF ν H := by
  set e : ℝ → ℝ → (M × M → ℝ) → M × M → ℝ≥0∞ := fun a b E p => ‖E (g a p.1, g b p.2)‖ₑ
  have me : ∀ a b {E : M × M → ℝ}, Measurable E → Measurable (e a b E) := fun a b _ hE =>
    measurable_shift hE pr a b
  have ie : ∀ a b {E : M × M → ℝ}, Measurable E → ∫⁻ p, e a b E p ∂(ν.prod ν) = nF ν E :=
    fun a b _ hE => lintegral_shift hE pr a b
  have pt : ∀ p : M × M, ‖∑ i ∈ Finset.range N₁, (F (g i p.1, g N₂ p.2) - F (g i p.1, g 0 p.2)) +
        ∑ j ∈ Finset.range N₂, (G (g N₁ p.1, g j p.2) - G (g 0 p.1, g j p.2)) +
        (H (g N₁ p.1, g N₂ p.2) - H (g N₁ p.1, g 0 p.2) - H (g 0 p.1, g N₂ p.2) +
          H (g 0 p.1, g 0 p.2))‖ₑ ≤
      ∑ i ∈ Finset.range N₁, (e i N₂ F p + e i 0 F p) +
        ∑ j ∈ Finset.range N₂, (e N₁ j G p + e 0 j G p) +
        (e N₁ N₂ H p + e N₁ 0 H p + e 0 N₂ H p + e 0 0 H p) := fun p => by
    refine (enorm_add_le _ _).trans (add_le_add ((enorm_add_le _ _).trans (add_le_add
      ((enorm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => enorm_sub_le))
      ((enorm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => enorm_sub_le)))) ?_)
    exact (enorm_add_le _ _).trans (add_le_add ((enorm_sub_le).trans (add_le_add
      enorm_sub_le le_rfl)) le_rfl)
  refine (lintegral_mono pt).trans (le_of_eq ?_)
  have ms : ∀ (n : ℕ) (f : ℕ → M × M → ℝ≥0∞), (∀ i, Measurable (f i)) →
      Measurable fun p => ∑ i ∈ Finset.range n, f i p := fun n f hm =>
    Finset.measurable_sum _ fun i _ => hm i
  have mF : Measurable fun p => ∑ i ∈ Finset.range N₁, (e i N₂ F p + e i 0 F p) :=
    ms _ (fun i p => e i N₂ F p + e i 0 F p) fun i =>
      show Measurable fun p => e i N₂ F p + e i 0 F p from (me i N₂ hF).add (me i 0 hF)
  have mG : Measurable fun p => ∑ j ∈ Finset.range N₂, (e N₁ j G p + e 0 j G p) :=
    ms _ (fun j p => e N₁ j G p + e 0 j G p) fun j =>
      show Measurable fun p => e N₁ j G p + e 0 j G p from (me N₁ j hG).add (me 0 j hG)
  have mFG : Measurable fun p => ∑ i ∈ Finset.range N₁, (e i N₂ F p + e i 0 F p) +
      ∑ j ∈ Finset.range N₂, (e N₁ j G p + e 0 j G p) := mF.add mG
  have mH2 : Measurable fun p => e N₁ N₂ H p + e N₁ 0 H p := (me N₁ N₂ hH).add (me N₁ 0 hH)
  have mH3 : Measurable fun p => e N₁ N₂ H p + e N₁ 0 H p + e 0 N₂ H p :=
    mH2.add (me 0 N₂ hH)
  rw [lintegral_add_left mFG, lintegral_add_left mF,
    lintegral_finset_sum (f := fun (i : ℕ) p => e i N₂ F p + e i 0 F p) _
      fun (i : ℕ) _ => (me (i : ℝ) (N₂ : ℝ) hF).add (me (i : ℝ) 0 hF),
    lintegral_finset_sum (f := fun (j : ℕ) p => e N₁ j G p + e 0 j G p) _
      fun (j : ℕ) _ => (me (N₁ : ℝ) (j : ℝ) hG).add (me 0 (j : ℝ) hG),
    lintegral_add_left mH3, lintegral_add_left mH2, lintegral_add_left (me N₁ N₂ hH)]
  have hFi : ∀ i : ℕ, ∫⁻ a, e i N₂ F a + e i 0 F a ∂(ν.prod ν) = 2 * nF ν F := fun i => by
    rw [lintegral_add_left (me _ _ hF), ie _ _ hF, ie _ _ hF]; ring
  have hGj : ∀ j : ℕ, ∫⁻ a, e N₁ j G a + e 0 j G a ∂(ν.prod ν) = 2 * nF ν G := fun j => by
    rw [lintegral_add_left (me _ _ hG), ie _ _ hG, ie _ _ hG]; ring
  rw [Finset.sum_congr rfl fun i _ => hFi i, Finset.sum_congr rfl fun j _ => hGj j,
    ie _ _ hH, ie _ _ hH, ie _ _ hH, ie _ _ hH]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  ring

/-- The mean of a function on pairs that need not be measurable, through a measurable bound. -/
abbrev nB (ν : Measure M) (Φ : M × M → ℝ≥0∞) : ℝ≥0∞ := ∫⁻ w, Φ w ∂(ν.prod ν)

/-- **The edge terms in the mean, through measurable bounds** `‖F‖ ≤ Φ_F`, `‖G‖ ≤ Φ_G`,
`‖H‖ ≤ Φ_H`. The functions themselves need not be measurable. -/
theorem edge_mean_dom {F G H : M × M → ℝ} {ΦF ΦG ΦH : M × M → ℝ≥0∞} (hF : Measurable ΦF)
    (hG : Measurable ΦG) (hH : Measurable ΦH) (bF : ∀ᵐ w ∂(ν.prod ν), ‖F w‖ₑ ≤ ΦF w)
    (bG : ∀ᵐ w ∂(ν.prod ν), ‖G w‖ₑ ≤ ΦG w) (bH : ∀ᵐ w ∂(ν.prod ν), ‖H w‖ₑ ≤ ΦH w)
    (pr : ∀ t, MeasurePreserving (g t) ν ν) (N₁ N₂ : ℕ) :
    ∫⁻ p, ‖∑ i ∈ Finset.range N₁, (F (g i p.1, g N₂ p.2) - F (g i p.1, g 0 p.2)) +
        ∑ j ∈ Finset.range N₂, (G (g N₁ p.1, g j p.2) - G (g 0 p.1, g j p.2)) +
        (H (g N₁ p.1, g N₂ p.2) - H (g N₁ p.1, g 0 p.2) - H (g 0 p.1, g N₂ p.2) +
          H (g 0 p.1, g 0 p.2))‖ₑ ∂(ν.prod ν) ≤
      2 * N₁ * nB ν ΦF + 2 * N₂ * nB ν ΦG + 4 * nB ν ΦH := by
  set e : ℝ → ℝ → (M × M → ℝ≥0∞) → M × M → ℝ≥0∞ := fun a b E p => E (g a p.1, g b p.2)
  have me : ∀ a b {E : M × M → ℝ≥0∞}, Measurable E → Measurable (e a b E) := fun a b _ hE =>
    hE.comp ((pr a).prod (pr b)).measurable
  have ie : ∀ a b {E : M × M → ℝ≥0∞}, Measurable E → ∫⁻ p, e a b E p ∂(ν.prod ν) = nB ν E :=
    fun a b _ hE => ((pr a).prod (pr b)).lintegral_comp hE
  have sh : ∀ {E : M × M → ℝ} {Φ : M × M → ℝ≥0∞}, (∀ᵐ w ∂(ν.prod ν), ‖E w‖ₑ ≤ Φ w) →
      ∀ᵐ p ∂(ν.prod ν), ∀ a b : ℕ, ‖E (g a p.1, g b p.2)‖ₑ ≤ e a b Φ p := fun hb => by
    rw [ae_all_iff]; intro a; rw [ae_all_iff]; intro b
    exact ((pr a).prod (pr b)).quasiMeasurePreserving.ae hb
  have pt : ∀ᵐ p ∂(ν.prod ν), ‖∑ i ∈ Finset.range N₁, (F (g i p.1, g N₂ p.2) - F (g i p.1, g 0 p.2)) +
        ∑ j ∈ Finset.range N₂, (G (g N₁ p.1, g j p.2) - G (g 0 p.1, g j p.2)) +
        (H (g N₁ p.1, g N₂ p.2) - H (g N₁ p.1, g 0 p.2) - H (g 0 p.1, g N₂ p.2) +
          H (g 0 p.1, g 0 p.2))‖ₑ ≤
      ∑ i ∈ Finset.range N₁, (e i N₂ ΦF p + e i 0 ΦF p) +
        ∑ j ∈ Finset.range N₂, (e N₁ j ΦG p + e 0 j ΦG p) +
        (e N₁ N₂ ΦH p + e N₁ 0 ΦH p + e 0 N₂ ΦH p + e 0 0 ΦH p) := by
    filter_upwards [sh bF, sh bG, sh bH] with p sF sG sH
    refine (enorm_add_le _ _).trans (add_le_add ((enorm_add_le _ _).trans (add_le_add
      ((enorm_sum_le _ _).trans (Finset.sum_le_sum fun i _ =>
        enorm_sub_le.trans (add_le_add (by first | exact sF _ _ | simpa only [Nat.cast_zero] using sF 0 _ | simpa only [Nat.cast_zero] using sF _ 0 | simpa only [Nat.cast_zero] using sF 0 0) (by first | exact sF _ _ | simpa only [Nat.cast_zero] using sF 0 _ | simpa only [Nat.cast_zero] using sF _ 0 | simpa only [Nat.cast_zero] using sF 0 0))))
      ((enorm_sum_le _ _).trans (Finset.sum_le_sum fun j _ =>
        enorm_sub_le.trans (add_le_add (by first | exact sG _ _ | simpa only [Nat.cast_zero] using sG 0 _ | simpa only [Nat.cast_zero] using sG _ 0 | simpa only [Nat.cast_zero] using sG 0 0) (by first | exact sG _ _ | simpa only [Nat.cast_zero] using sG 0 _ | simpa only [Nat.cast_zero] using sG _ 0 | simpa only [Nat.cast_zero] using sG 0 0)))))) ?_)
    exact (enorm_add_le _ _).trans (add_le_add ((enorm_sub_le).trans (add_le_add
      (enorm_sub_le.trans (add_le_add (by first | exact sH _ _ | simpa only [Nat.cast_zero] using sH 0 _ | simpa only [Nat.cast_zero] using sH _ 0 | simpa only [Nat.cast_zero] using sH 0 0) (by first | exact sH _ _ | simpa only [Nat.cast_zero] using sH 0 _ | simpa only [Nat.cast_zero] using sH _ 0 | simpa only [Nat.cast_zero] using sH 0 0))) (by first | exact sH _ _ | simpa only [Nat.cast_zero] using sH 0 _ | simpa only [Nat.cast_zero] using sH _ 0 | simpa only [Nat.cast_zero] using sH 0 0))) (by first | exact sH _ _ | simpa only [Nat.cast_zero] using sH 0 _ | simpa only [Nat.cast_zero] using sH _ 0 | simpa only [Nat.cast_zero] using sH 0 0))
  refine (lintegral_mono_ae pt).trans (le_of_eq ?_)
  have ms : ∀ (n : ℕ) (f : ℕ → M × M → ℝ≥0∞), (∀ i, Measurable (f i)) →
      Measurable fun p => ∑ i ∈ Finset.range n, f i p := fun n f hm =>
    Finset.measurable_sum _ fun i _ => hm i
  have mF : Measurable fun p => ∑ i ∈ Finset.range N₁, (e i N₂ ΦF p + e i 0 ΦF p) :=
    ms _ (fun i p => e i N₂ ΦF p + e i 0 ΦF p) fun i =>
      show Measurable fun p => e i N₂ ΦF p + e i 0 ΦF p from (me i N₂ hF).add (me i 0 hF)
  have mG : Measurable fun p => ∑ j ∈ Finset.range N₂, (e N₁ j ΦG p + e 0 j ΦG p) :=
    ms _ (fun j p => e N₁ j ΦG p + e 0 j ΦG p) fun j =>
      show Measurable fun p => e N₁ j ΦG p + e 0 j ΦG p from (me N₁ j hG).add (me 0 j hG)
  have mFG : Measurable fun p => ∑ i ∈ Finset.range N₁, (e i N₂ ΦF p + e i 0 ΦF p) +
      ∑ j ∈ Finset.range N₂, (e N₁ j ΦG p + e 0 j ΦG p) := mF.add mG
  have mH2 : Measurable fun p => e N₁ N₂ ΦH p + e N₁ 0 ΦH p := (me N₁ N₂ hH).add (me N₁ 0 hH)
  have mH3 : Measurable fun p => e N₁ N₂ ΦH p + e N₁ 0 ΦH p + e 0 N₂ ΦH p :=
    mH2.add (me 0 N₂ hH)
  rw [lintegral_add_left mFG, lintegral_add_left mF,
    lintegral_finset_sum (f := fun (i : ℕ) p => e i N₂ ΦF p + e i 0 ΦF p) _
      fun (i : ℕ) _ => (me (i : ℝ) (N₂ : ℝ) hF).add (me (i : ℝ) 0 hF),
    lintegral_finset_sum (f := fun (j : ℕ) p => e N₁ j ΦG p + e 0 j ΦG p) _
      fun (j : ℕ) _ => (me (N₁ : ℝ) (j : ℝ) hG).add (me 0 (j : ℝ) hG),
    lintegral_add_left mH3, lintegral_add_left mH2, lintegral_add_left (me N₁ N₂ hH)]
  have hFi : ∀ i : ℕ, ∫⁻ a, e i N₂ ΦF a + e i 0 ΦF a ∂(ν.prod ν) = 2 * nB ν ΦF := fun i => by
    rw [lintegral_add_left (me _ _ hF), ie _ _ hF, ie _ _ hF]; ring
  have hGj : ∀ j : ℕ, ∫⁻ a, e N₁ j ΦG a + e 0 j ΦG a ∂(ν.prod ν) = 2 * nB ν ΦG := fun j => by
    rw [lintegral_add_left (me _ _ hG), ie _ _ hG]; rw [ie _ _ hG]; ring
  rw [Finset.sum_congr rfl fun i _ => hFi i, Finset.sum_congr rfl fun j _ => hGj j,
    ie _ _ hH, ie _ _ hH, ie _ _ hH, ie _ _ hH]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  ring

end

end MathlibExt.KhesinClosed
