/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Cone

set_option autoImplicit false

/-!
# Stacks of drums

* `IsBallPair.replace` : in a ball, a smaller ball may be replaced by another ball with the same boundary.
* `IsDrum b φ s t L M W γ δ` : the disc `L` at the level `s` with boundary `γ`, the disc `M` at the level `t` with
  boundary `δ`, and the wall `W` between these levels form a standard sphere, and the wall and one of the discs form a disc.
* `IsDrum.trans` : **two drums on top of each other form a drum.**
-/

namespace QOU.MathlibExt.PL

open Set

section replace

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- **A ball in a ball may be replaced** by another one with the same boundary. -/
theorem IsBallPair.replace {n : ℕ} {Z W D w C : Set E} (h : IsBallPair ℝ n (Z ∪ W) C) (hW : IsBallPair ℝ n W w)
    (hD : IsBallPair ℝ n D w) (hZ : IsPLOn ℝ (id : E → E) Z) (hZW : Z ∩ W ⊆ w) (hZD : Z ∩ D ⊆ w) (hC : C ⊆ Z) :
    IsBallPair ℝ n (Z ∪ D) C := by
  have hid : ∀ {A : Set E}, IsPLOn ℝ (id : E → E) A → PLHomeoOn ℝ id id A A := fun {A} hA =>
    ⟨hA, hA, mapsTo_id A, mapsTo_id A, ⟨fun _ _ => rfl, fun _ _ => rfl⟩⟩
  have pw : IsPLOn ℝ (id : E → E) w := by
    obtain ⟨f, g, -, k⟩ := id hW
    exact k.isPL_inv.id_of
  have pC : IsPLOn ℝ (id : E → E) C := by
    obtain ⟨f, g, -, k⟩ := id h
    exact k.isPL_inv.id_of
  obtain ⟨U, V, h1, h2, hU, hV⟩ := hW.extend hD (hid pw)
  obtain ⟨U', V', e1, e2, e3, e4⟩ := (hid hZ).exists_glue h1 (fun x hx => (hU (hZW hx)).symm)
    fun x hx => (hV (hZD hx)).symm
  have k1 : PLHomeoOn ℝ U' V' Z Z := (hid hZ).congr e1 e3
  have k2 : PLHomeoOn ℝ U' V' W D := h1.congr e2 e4
  have k3 : PLHomeoOn ℝ U' V' C C := (hid pC).congr (e1.mono hC) (e3.mono hC)
  exact h.map (k1.union k2) k3

end replace

variable {E : Type} [AddCommGroup E] [Module ℝ E] [DecidableEq E]

/-- **A drum**: two flat discs and a wall between them. -/
structure IsDrum (b : AffineBasis (Option (Option (Fin 2))) ℝ E) (φ : E →ₗ[ℝ] ℝ) (s t : ℝ) (L M W γ δ : Set E) :
    Prop where
  lt : s < t
  std : IsStandard b (L ∪ M ∪ W)
  ballL : IsBallPair ℝ 2 L γ
  ballM : IsBallPair ℝ 2 M δ
  low : IsBallPair ℝ 2 (W ∪ L) δ
  up : IsBallPair ℝ 2 (W ∪ M) γ
  levL : ∀ x ∈ L, φ x = s
  levM : ∀ x ∈ M, φ x = t
  mem : ∀ x ∈ W, s ≤ φ x ∧ φ x ≤ t
  bot : ∀ x, x ∈ γ ↔ x ∈ W ∧ φ x = s
  top : ∀ x, x ∈ δ ↔ x ∈ W ∧ φ x = t
  poly : IsPLOn ℝ (id : E → E) W

namespace IsDrum

variable {b : AffineBasis (Option (Option (Fin 2))) ℝ E} {φ : E →ₗ[ℝ] ℝ} {s t u : ℝ} {L M N W W' γ δ ε : Set E}

/-- **Two drums on top of each other form a drum.** -/
theorem trans (h : IsDrum b φ s t L M W γ δ) (h' : IsDrum b φ t u M N W' δ ε) :
    IsDrum b φ s u L N (W ∪ W') γ ε := by
  have a1 := h.lt
  have a2 := h'.lt
  have WW : ∀ x ∈ W, x ∈ W' → x ∈ δ := fun x hx hx' =>
    (h.top x).2 ⟨hx, le_antisymm (h.mem x hx).2 (h'.mem x hx').1⟩
  have WM : ∀ x ∈ W, x ∈ M → x ∈ δ := fun x hx hx' => (h.top x).2 ⟨hx, h.levM x hx'⟩
  have WM' : ∀ x ∈ W', x ∈ M → x ∈ δ := fun x hx hx' => (h'.bot x).2 ⟨hx, h.levM x hx'⟩
  have LM : ∀ x ∈ L, x ∉ M := fun x hx hx' => by
    have := h.levL x hx; have := h.levM x hx'; linarith
  have LW : ∀ x ∈ L, x ∉ W' := fun x hx hx' => by
    have := h.levL x hx; have := (h'.mem x hx').1; linarith
  have LN : ∀ x ∈ L, x ∉ N := fun x hx hx' => by
    have := h.levL x hx; have := h'.levM x hx'; linarith
  have NW : ∀ x ∈ N, x ∉ W := fun x hx hx' => by
    have := h'.levM x hx; have := (h.mem x hx').2; linarith
  have NM : ∀ x ∈ N, x ∉ M := fun x hx hx' => by
    have := h'.levM x hx; have := h.levM x hx'; linarith
  refine ⟨a1.trans a2, ?_, h.ballL, h'.ballM, ?_, ?_, h.levL, h'.levM, ?_, fun x => ?_, fun x => ?_, h.poly.union h'.poly⟩
  · have := IsStandard.surgery (b := b) h.low h'.up h.ballM
      (by
        rintro x ⟨hx | hx, hx' | hx'⟩
        exacts [WW x hx hx', absurd hx (NW x hx'), absurd hx' (LW x hx), absurd hx' (LN x hx)])
      (by rintro x ⟨hx | hx, hx'⟩; exacts [WM x hx hx', absurd hx' (LM x hx)])
      (by rintro x ⟨hx | hx, hx'⟩; exacts [WM' x hx hx', absurd hx' (NM x hx)])
      (by convert h.std using 1; ext x; simp only [mem_union]; tauto)
      (by convert h'.std using 1; ext x; simp only [mem_union]; tauto)
    convert this using 1
    ext x; simp only [mem_union]; tauto
  · have := h'.low.replace h.ballM h.low h'.poly (fun x hx => WM' x hx.1 hx.2)
      (by rintro x ⟨hx, hx' | hx'⟩; exacts [WW x hx' hx, absurd hx (LW x hx')]) (fun x hx => ((h'.top x).1 hx).1)
    convert this using 1
    ext x; simp only [mem_union]; tauto
  · have := h.up.replace h.ballM h'.up h.poly (fun x hx => WM x hx.1 hx.2)
      (by rintro x ⟨hx, hx' | hx'⟩; exacts [WW x hx hx', absurd hx (NW x hx')]) (fun x hx => ((h.bot x).1 hx).1)
    convert this using 1
    ext x; simp only [mem_union]; tauto
  · rintro x (hx | hx)
    · obtain ⟨h1, h2⟩ := h.mem x hx; exact ⟨h1, by linarith⟩
    · obtain ⟨h1, h2⟩ := h'.mem x hx; exact ⟨by linarith, h2⟩
  · rw [h.bot]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨Or.inl h1, h2⟩
    · rintro ⟨h1 | h1, h2⟩
      · exact ⟨h1, h2⟩
      · have := (h'.mem x h1).1; linarith
  · rw [h'.top]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨Or.inr h1, h2⟩
    · rintro ⟨h1 | h1, h2⟩
      · have := (h.mem x h1).2; linarith
      · exact ⟨h1, h2⟩

end IsDrum

/-- **A stack of thin drums.** Let `L r` be sets for `r` in an interval, and let `W` be a set such that, near each level
`r`, the part of `W` between the levels `r` and `r'` forms a drum with `L r` and `L r'`. Then this holds for all levels. -/
theorem isDrum_of_local {b : AffineBasis (Option (Option (Fin 2))) ℝ E} {φ : E →ₗ[ℝ] ℝ} {W : Set E} {L γ : ℝ → Set E}
    {s t : ℝ} (hst : s < t)
    (h : ∀ r ∈ Icc s t, ∃ δ > 0, ∀ r' ∈ Icc s t,
      (r < r' → r' < r + δ → IsDrum b φ r r' (L r) (L r') (W ∩ {x | r ≤ φ x ∧ φ x ≤ r'}) (γ r) (γ r')) ∧
      (r' < r → r - δ < r' → IsDrum b φ r' r (L r') (L r) (W ∩ {x | r' ≤ φ x ∧ φ x ≤ r}) (γ r') (γ r))) :
    IsDrum b φ s t (L s) (L t) (W ∩ {x | s ≤ φ x ∧ φ x ≤ t}) (γ s) (γ t) := by
  let P : ℝ → Prop := fun r => IsDrum b φ s r (L s) (L r) (W ∩ {x | s ≤ φ x ∧ φ x ≤ r}) (γ s) (γ r)
  have join : ∀ {r r'}, s ≤ r → r ≤ r' → W ∩ {x | s ≤ φ x ∧ φ x ≤ r} ∪ W ∩ {x | r ≤ φ x ∧ φ x ≤ r'} =
      W ∩ {x | s ≤ φ x ∧ φ x ≤ r'} := fun {r r'} h1 h2 => by
    ext x
    simp only [mem_union, mem_inter_iff, mem_setOf_eq]
    constructor
    · rintro (⟨h3, h4, h5⟩ | ⟨h3, h4, h5⟩)
      exacts [⟨h3, h4, h5.trans h2⟩, ⟨h3, h1.trans h4, h5⟩]
    · rintro ⟨h3, h4, h5⟩
      rcases le_total (φ x) r with h6 | h6
      exacts [Or.inl ⟨h3, h4, h6⟩, Or.inr ⟨h3, h6, h5⟩]
  have step : ∀ {r r'}, P r → IsDrum b φ r r' (L r) (L r') (W ∩ {x | r ≤ φ x ∧ φ x ≤ r'}) (γ r) (γ r') → P r' :=
    fun {r r'} h1 h2 => by
      have := h1.trans h2
      rwa [join h1.lt.le h2.lt.le] at this
  -- the levels up to which the claim holds
  let A : Set ℝ := {r | r ∈ Icc s t ∧ ∀ q ∈ Ioc s r, P q}
  have hsA : s ∈ A := ⟨⟨le_rfl, hst.le⟩, fun q hq => absurd (hq.1.trans_le hq.2) (lt_irrefl s)⟩
  have hbd : BddAbove A := ⟨t, fun r hr => hr.1.2⟩
  set m := sSup A with hm
  have hsm : s ≤ m := le_csSup hbd hsA
  have hmt : m ≤ t := csSup_le ⟨s, hsA⟩ fun r hr => hr.1.2
  obtain ⟨δ, h0, hδ⟩ := h m ⟨hsm, hmt⟩
  have below : ∀ q, s < q → q < m → P q := fun q h1 h2 => by
    obtain ⟨r, hr, hqr⟩ := exists_lt_of_lt_csSup ⟨s, hsA⟩ h2
    exact hr.2 q ⟨h1, hqr.le⟩
  have atm : s < m → P m := fun hlt => by
    obtain ⟨q, h1, h2⟩ := exists_between (max_lt hlt (sub_lt_self m h0))
    have hq := below q ((le_max_left _ _).trans_lt h1) h2
    exact step hq ((hδ q ⟨((le_max_left _ _).trans_lt h1).le, h2.le.trans hmt⟩).2 h2 ((le_max_right _ _).trans_lt h1))
  have above : ∀ q, m < q → q < m + δ → q ≤ t → P q := fun q h1 h2 h3 => by
    have d := (hδ q ⟨hsm.trans h1.le, h3⟩).1 h1 h2
    rcases hsm.eq_or_lt with h4 | h4
    · rw [← h4] at d; exact d
    · exact step (atm h4) d
  have hmt' : m = t := by
    by_contra hne
    have hlt := lt_of_le_of_ne hmt hne
    obtain ⟨q, h1, h2⟩ := exists_between (lt_min hlt (lt_add_of_pos_right m h0))
    have h3 := h2.trans_le (min_le_left _ _)
    have h4 := h2.trans_le (min_le_right _ _)
    have : q ∈ A := ⟨⟨hsm.trans h1.le, h3.le⟩, fun q' hq' => by
      rcases lt_trichotomy q' m with h5 | h5 | h5
      · exact below q' hq'.1 h5
      · rw [h5]; exact atm (h5 ▸ hq'.1)
      · exact above q' h5 (hq'.2.trans_lt h4) (hq'.2.trans h3.le)⟩
    exact absurd (le_csSup hbd this) (not_le.2 h1)
  have := atm (hmt' ▸ hst)
  rw [hmt'] at this
  exact this

end QOU.MathlibExt.PL
