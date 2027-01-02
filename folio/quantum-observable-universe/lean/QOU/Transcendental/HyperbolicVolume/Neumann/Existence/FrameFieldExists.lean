import QOU.BraidsAndKnots.NeumannFrames.CuspLink
import QOU.BraidsAndKnots.NeumannFrames.LinUpper
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CompactSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspCurve

/-!
# The global frame field

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 CuspFrame.exists_frameField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

/-- **The global frame field.** A frame field near the cusps extends to a special singular frame field. -/
theorem CuspFrame.exists_frameField {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {C : CuspData Γ} (S : CuspFrame C) : Nonempty (FrameField Γ) := by
  obtain ⟨R, R1, R2, R3, R4⟩ := S.exists_section h hfree
  let s : (Fin 3 → ℝ) → SL2C := fun p => if S.H p < 4 then R p else S.s p
  have s1 : ∀ p ∈ upperHalfSpace, S.H p < 5 → s p = R p := fun p hp h5 => by
    by_cases h4 : S.H p < 4
    · exact if_pos h4
    · exact (if_neg h4).trans (R4 p hp (by linarith [not_lt.1 h4]) h5).symm
  have s2 : ∀ p ∈ upperHalfSpace, 3 < S.H p → s p = S.s p := fun p hp h3 => by
    by_cases h4 : S.H p < 4
    · exact (if_pos h4).trans (R4 p hp h3 (by linarith))
    · exact if_neg h4
  have h5T : ∀ i, 0 < 5 * C.T i := fun i => mul_pos (by norm_num) (C.T_pos i)
  let e := (Fintype.equivFin {i // 0 < C.Y i}).symm
  choose K hKd hK using fun j => exists_cusp_curve (C.unit (e j).1 (e j).2) (h5T (e j).1)
  have hUq : ∀ i (x : ℝ), (![x, 0, 5 * C.T i] : Fin 3 → ℝ) ∈ upperHalfSpace := fun i x => h5T i
  have hTq : ∀ i (x : ℝ), C.T i < (![x, 0, 5 * C.T i] : Fin 3 → ℝ) 2 := fun i x => by
    show C.T i < 5 * C.T i; linarith [C.T_pos i]
  exact ⟨{
    r := Fintype.card {i // 0 < C.Y i}
    curve := K
    embedded := fun j k x y γ hγ hxy => by
      rw [(hK j x).2, (hK k y).2] at hxy
      obtain ⟨h1, m, h2, h3⟩ := C.line_embedded (e j).2 hγ hxy
      exact ⟨e.injective (Subtype.ext h1), m, h2, by rw [hKd]; exact h3⟩
    s := s
    link := C.link
    mem_link := fun p => by
      rw [C.mem_link_iff_line]
      constructor
      · rintro ⟨i, hY, x, γ, hγ, hp⟩
        refine ⟨e.symm ⟨i, hY⟩, x, γ, hγ, ?_⟩
        rw [(hK _ x).2, hp, e.apply_symm_apply]
      · rintro ⟨j, x, γ, hγ, hp⟩
        exact ⟨(e j).1, (e j).2, x, γ, hγ, by rw [hp, (hK j x).2]⟩
    base := fun p hp => by
      by_cases h5 : S.H p < 5
      · rw [s1 p hp h5]; exact R3 p hp h5
      · rw [s2 p hp (by linarith [not_lt.1 h5])]; exact S.s_origin p hp (by linarith [not_lt.1 h5])
    smooth := fun p hp => by
      by_cases h5 : S.H p < 5
      · exact ⟨_, R, S.isOpen_lt, ⟨hp.1, h5⟩, R1, fun q hq => Or.inl (s1 q hq.1 hq.2)⟩
      · obtain ⟨U, β, hU, hpU, hβ, hs⟩ := S.s_lift (by linarith [not_lt.1 h5]) hp.2
        exact ⟨U ∩ {q | q ∈ upperHalfSpace ∧ 3 < S.H q}, β, hU.inter S.isOpen_gt, ⟨hpU, hp.1, by linarith [not_lt.1 h5]⟩,
          fun a b => (hβ a b).mono inter_subset_left, fun q hq => by rw [s2 q hq.2.1 hq.2.2]; exact hs q hq.1⟩
    equivariant := fun γ hγ p hp => by
      have hH := S.H_inv γ hγ p hp.1
      by_cases h5 : S.H p < 5
      · rw [s1 p hp.1 h5, s1 _ (smul_mem_upper.2 hp.1) (by rw [hH]; exact h5)]
        exact Or.inl (R2 γ hγ p hp.1 h5)
      · have h3 : 3 < S.H p := by linarith [not_lt.1 h5]
        rw [s2 p hp.1 h3, s2 _ (smul_mem_upper.2 hp.1) (by rw [hH]; exact h3)]
        exact S.s_smul_same hγ (by linarith) hp.2
    singular := fun j x => by
      set i := (e j).1 with hi
      have hY : 0 < C.Y i := (e j).2
      have hT := C.T_pos i
      obtain ⟨w, hw, hw0, hw1, hw2⟩ := S.F_chart i hY
      let V : Set (Fin 3 → ℝ) := {q | 3 * C.T i < q 2 ∧ q 2 < 15 * C.T i}
      have hV : IsOpen V := (_root_.isOpen_lt continuous_const (continuous_apply 2)).inter (_root_.isOpen_lt (continuous_apply 2) continuous_const)
      have hex : ∀ {P}, P ∈ translateSet (C.g i) V → ∃ q ∈ upperHalfSpace, q ∈ V ∧ C.T i < q 2 ∧ (C.g i)⁻¹ • P = q ∧ P = C.g i • q := fun {P} hP =>
        ⟨_, smul_mem_upper.2 hP.1, hP.2, lt_trans (by linarith) hP.2.1, rfl, (smul_inv_smul _ _).symm⟩
      have hpt : ∀ y, (K j).point y = C.g i • ![y, 0, 5 * C.T i] := fun y => (hK j y).2
      have hinv : ∀ y, (C.g i)⁻¹ • (K j).point y = ![y, 0, 5 * C.T i] := fun y => by rw [hpt, inv_smul_smul]
      have hlinF : SmoothOn (fun q => lin q * flat) (upperHalfSpace : Set (Fin 3 → ℝ)) := fun a b => by
        simp only [mul_entry]
        exact ((contDiffOn_lin a 0).mul contDiffOn_const).add ((contDiffOn_lin a 1).mul contDiffOn_const)
      refine ⟨translateSet (C.g i) V, fun P => C.g i * (lin ((C.g i)⁻¹ • P) * flat), fun P => w ((C.g i)⁻¹ • P), isOpen_translateSet _ hV,
        ⟨by rw [hpt]; exact smul_mem_upper.2 (hUq i x), by
          rw [mem_preimage, hinv]; exact ⟨by show 3 * C.T i < 5 * C.T i; linarith, by show 5 * C.T i < 15 * C.T i; linarith⟩⟩,
        fun a b => ((hlinF.translate (C.g i)) a b).mono fun P hP => ⟨hP.1, smul_mem_upper.2 hP.1⟩,
        hw.comp (fun P hP => (contDiffAt_translate (C.g i)⁻¹ hP.1).contDiffWithinAt) fun P hP => smul_mem_upper.2 hP.1, fun P hP => ?_, fun P hP => ?_,
        fun y hy => ?_, ?_, ?_⟩
      · obtain ⟨q, hq, -, -, e1, rfl⟩ := hex hP
        show (C.g i * (lin ((C.g i)⁻¹ • C.g i • q) * flat)) • origin = _
        rw [e1, mul_smul, mul_smul, flat_origin, lin_origin hq]
      · obtain ⟨q, hq, hqV, hqT, e1, rfl⟩ := hex hP
        show w ((C.g i)⁻¹ • C.g i • q) = 0 ↔ _
        rw [e1, hw0 q hq, ← mem_link_iff (one_mem Γ) hq hqT, one_smul]
      · show SameFrame (C.g i * (lin ((C.g i)⁻¹ • (K j).point y) * flat)) ((K j).frame y)
        rw [hinv, (hK j y).1, lin_mk (h5T i), mul_assoc]
        exact Or.inl rfl
      · have e1 : ∀ k : SL2C, (C.g i)⁻¹ • ((C.g i * (lin ((C.g i)⁻¹ • (K j).point x) * flat) * k) • origin) =
            (linearFrame x 0 (5 * C.T i) (h5T i) * flat * k) • origin := fun k => by
          rw [hinv, lin_mk (h5T i), ← mul_smul]; congr 1; group
        simp only [e1]
        exact hw1 (h5T i) x
      · rintro P ⟨hP, hl⟩
        obtain ⟨q, hq, hqV, hqT, e1, rfl⟩ := hex hP
        have hqa : q ∉ C.axis i := fun ha => hl (by
          have := (mem_link_iff (C := C) (one_mem Γ) hq hqT).2 ha
          rwa [one_smul] at this)
        obtain ⟨u, u1, u2⟩ := hw2 q ⟨hq, hqa⟩ hqV.2
        refine ⟨u, by show (u : ℂ) ^ 2 * ‖w ((C.g i)⁻¹ • C.g i • q)‖ = w ((C.g i)⁻¹ • C.g i • q); rw [e1]; exact u1, ?_⟩
        have hH := S.H_val i 1 (one_mem Γ) q hq hqT
        rw [one_smul] at hH
        rw [s2 _ hP.1 (by rw [hH]; exact (lt_div_iff₀ hT).2 hqV.1)]
        have h1 := S.s_same i 1 (one_mem Γ) q ⟨hq, hqa⟩ hqT
        rw [one_smul, one_mul, u2] at h1
        show SameFrame _ (C.g i * (lin ((C.g i)⁻¹ • C.g i • q) * flat) * rotation u)
        rw [e1, ← mul_assoc (C.g i)]
        exact h1
    cusp := fun k ⟨b, hb, γ₀, hγ₀, h0⟩ => by
      obtain ⟨i, γ, hγ, h10⟩ := C.parabolic k b hb ⟨γ₀, hγ₀, h0⟩
      set M : SL2C := (C.g i)⁻¹ * γ * k with hM
      have hT := C.T_pos i
      obtain ⟨u, hu⟩ := exists_lin_upper h10
      have ha : 0 < Complex.normSq (M 0 0) := Complex.normSq_pos.2 fun h1 => by
        have := sl_det M
        rw [h1, h10, zero_mul, mul_zero, sub_zero] at this
        exact zero_ne_one this
      refine ⟨20 * C.T i / Complex.normSq (M 0 0), u, fun x y t ht hTt => ?_⟩
      have hp : (![x, y, t] : Fin 3 → ℝ) ∈ upperHalfSpace := ht
      have hq := smul_mem_upper (g := M).2 hp
      have hq2 : 20 * C.T i < (M • ![x, y, t]) 2 := by
        rw [(smul_of_upper h10 hp).2, mul_comm (Complex.normSq _)]; exact (div_lt_iff₀ ha).1 hTt
      have hqT : C.T i < (M • ![x, y, t]) 2 := by linarith
      have e1 : k • ![x, y, t] = γ⁻¹ • C.g i • M • ![x, y, t] := by
        rw [← mul_smul, ← mul_smul]; congr 1; rw [hM]; group
      have hqa : M • ![x, y, t] ∉ C.axis i := fun h1 => by
        have h2 : (M • ![x, y, t]) 2 = 5 * C.T i := h1.2.1
        linarith
      have hl : k • ![x, y, t] ∉ C.link := by rw [e1, mem_link_iff (inv_mem hγ) hq hqT]; exact hqa
      refine ⟨hl, ?_⟩
      have hH := S.H_val i γ⁻¹ (inv_mem hγ) _ hq hqT
      rw [← e1] at hH
      rw [s2 _ (smul_mem_upper.2 hp) (by rw [hH]; exact (lt_div_iff₀ hT).2 (by linarith)), e1]
      refine (S.s_same i γ⁻¹ (inv_mem hγ) _ ⟨hq, hqa⟩ hqT).trans (((S.F_top i _ hq2.le).mul_left γ⁻¹).trans (Or.inl ?_))
      rw [hu _ hp, lin_mk ht, hM]; group }⟩

end QOU.HyperbolicVolume.Neumann
