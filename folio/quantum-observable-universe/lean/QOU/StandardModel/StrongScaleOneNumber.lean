/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic
import QOU.StandardModel.StrongCouplingBetaCascade

/-!
# The strong-coupling anchor and its reading are one number, and the running law leaves it free

The published strong coupling makes two selections at its infrared end.

1. *The anchor.* The three-flavour scale is the dressed cell `Λ [3]² = (q² + 2) m_p`, not the bare
   cell `μ [3] = m_p`.
2. *The reading.* That length is the scale `Λ` of the modified minimal-subtraction scheme, and not
   of another scheme. A change of scheme multiplies `Λ` by a constant; `s` is its logarithm.

`Premises` lists what the computation uses besides these two: the unit `q > 1`, the proton mass,
and the running law `Φ(u(μ)) = b (log μ - log Λ + s) + c` for the inverse coupling `u`. Here `Φ`
is any strictly increasing map of the positive elements onto themselves, so the one-loop law
(`Φ = id`) and the exact two-loop law are both covered.

* `same_coupling_iff`: the coupling sees `Λ` and `s` only through `log Λ - s`. The two selections
  are one.
* `dressing_is_scheme_change`: the dressed cell in one scheme and the bare cell in another scheme
  give the same coupling at every scale.
* `exists_model`, `no_anchor_rule`, `no_reading_rule`: every `Λ > 0` and every `s` occurs over the
  same `q`, `m_p` and running law, so neither is computed from them.
* `two_models`: the bare and the dressed cell both satisfy the premises, and their couplings differ
  at every scale where both are defined. So the choice cannot be dropped from the result.
* `bare_reversal`, `dressed_not_reversal`: the bare cell is unchanged under `q ↔ q⁻¹`, the dressed
  cell is not.
* `scheme_change_keeps_two_loop`: a change of scheme keeps both coefficients of the running law.

No measured value is used. The instance over the real numbers is in
`QOU.Transcendental.StandardModel.StrongScale.OneNumberReal`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrongScaleOneNumber

open QOU.StandardModel.StrongCouplingBetaCascade

/-- **A change of scheme keeps the two-loop law.** With `a' = a + k a²`, the velocity of `a'` under
`da/dt = -(b₀ a² + b₁ a³)` is `-(b₀ a'² + b₁ a'³)` up to a multiple of `a⁴`. -/
theorem scheme_change_keeps_two_loop {R : Type*} [CommRing R] (b₀ b₁ k a : R) :
    a ^ 4 ∣ (1 + 2 * k * a) * -(b₀ * a ^ 2 + b₁ * a ^ 3)
      - -(b₀ * (a + k * a ^ 2) ^ 2 + b₁ * (a + k * a ^ 2) ^ 3) :=
  ⟨b₀ * k ^ 2 + b₁ * k + 3 * b₁ * k ^ 2 * a + b₁ * k ^ 3 * a ^ 2, by ring⟩

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A logarithm of positive scales: additive on products and strictly increasing. -/
structure ScaleLog (R : Type*) [CommRing R] [LinearOrder R] where
  /-- the logarithm -/
  lg : R → R
  lg_mul : ∀ x y, 0 < x → 0 < y → lg (x * y) = lg x + lg y
  lg_lt : ∀ x y, 0 < x → x < y → lg x < lg y

theorem ScaleLog.inj (S : ScaleLog R) {x y : R} (hx : 0 < x) (hy : 0 < y)
    (h : S.lg x = S.lg y) : x = y := by
  rcases lt_trichotomy x y with h1 | h1 | h1
  · exact absurd h (S.lg_lt x y hx h1).ne
  · exact h1
  · exact absurd h (S.lg_lt y x hy h1).ne'

/-- The integrated running law: slope `b`, constant `c`, and the map `Φ` from the inverse coupling
to the straightened coordinate. -/
structure RunningLaw (R : Type*) [CommRing R] [LinearOrder R] where
  /-- the straightening map; the identity at one loop -/
  Φ : R → R
  /-- the slope in the logarithm of the scale -/
  b : R
  /-- the constant fixed by the convention for `Λ` -/
  c : R
  b_pos : 0 < b
  Φ_lt : ∀ u v, 0 < u → u < v → Φ u < Φ v
  Φ_onto : ∀ y, 0 < y → ∃ u, 0 < u ∧ Φ u = y

/-- The straightened coordinate at the scale `μ`, for the anchor `Λ` read with scheme shift `s`. -/
def coord (S : ScaleLog R) (L : RunningLaw R) (Lam s μ : R) : R :=
  L.b * (S.lg μ - S.lg Lam + s) + L.c

/-- What the strong coupling uses besides the value of its anchor: a parameter `q > 1`, a positive
proton mass, a positive scale `Λ`, and an inverse coupling `u` that obeys the running law at every
scale above the pole. -/
structure Premises (S : ScaleLog R) (L : RunningLaw R) (q qi mp Lam s : R) (u : R → R) :
    Prop where
  q_inv : q * qi = 1
  one_lt_q : 1 < q
  mp_pos : 0 < mp
  Lam_pos : 0 < Lam
  running : ∀ μ, 0 < μ → 0 < coord S L Lam s μ → 0 < u μ ∧ L.Φ (u μ) = coord S L Lam s μ

variable {S : ScaleLog R} {L : RunningLaw R} {q qi mp Lam Lam' s s' : R} {u u' : R → R}

/-- **The anchor and its reading enter as one number.** At a scale above both poles, two models
have the same coupling iff `log Λ - s = log Λ' - s'`. -/
theorem same_coupling_iff (P : Premises S L q qi mp Lam s u)
    (P' : Premises S L q qi mp Lam' s' u') {μ : R} (hμ : 0 < μ)
    (h : 0 < coord S L Lam s μ) (h' : 0 < coord S L Lam' s' μ) :
    u μ = u' μ ↔ S.lg Lam - s = S.lg Lam' - s' := by
  obtain ⟨p, e⟩ := P.running μ hμ h
  obtain ⟨p', e'⟩ := P'.running μ hμ h'
  constructor
  · intro hu
    rw [hu, e'] at e
    have h1 : L.b * (S.lg μ - S.lg Lam' + s') = L.b * (S.lg μ - S.lg Lam + s) :=
      add_right_cancel e
    have h2 := mul_left_cancel₀ L.b_pos.ne' h1
    linear_combination h2
  · intro hl
    have h1 : L.Φ (u μ) = L.Φ (u' μ) := by
      rw [e, e']
      simp only [coord]
      linear_combination -L.b * hl
    rcases lt_trichotomy (u μ) (u' μ) with h2 | h2 | h2
    · exact absurd h1 (L.Φ_lt _ _ p h2).ne
    · exact h2
    · exact absurd h1 (L.Φ_lt _ _ p' h2).ne'

/-- **The coupling fixes the anchor.** In one reading, equal couplings at one scale force equal
anchors. -/
theorem coupling_determines_anchor (P : Premises S L q qi mp Lam s u)
    (P' : Premises S L q qi mp Lam' s u') {μ : R} (hμ : 0 < μ)
    (h : 0 < coord S L Lam s μ) (h' : 0 < coord S L Lam' s μ) (hu : u μ = u' μ) :
    Lam = Lam' :=
  S.inj P.Lam_pos P'.Lam_pos (by linear_combination (same_coupling_iff P P' hμ h h').mp hu)

/-- **Every anchor and every reading occurs.** -/
theorem exists_model (S : ScaleLog R) (L : RunningLaw R) (hq : q * qi = 1) (h1 : 1 < q)
    (hm : 0 < mp) (hL : 0 < Lam) (s : R) : ∃ u, Premises S L q qi mp Lam s u := by
  have h : ∀ μ, ∃ v, 0 < coord S L Lam s μ → 0 < v ∧ L.Φ v = coord S L Lam s μ := by
    intro μ
    by_cases hc : 0 < coord S L Lam s μ
    · obtain ⟨v, hv⟩ := L.Φ_onto _ hc
      exact ⟨v, fun _ => hv⟩
    · exact ⟨0, fun h => absurd h hc⟩
  choose u hu using h
  exact ⟨u, hq, h1, hm, hL, fun μ _ => hu μ⟩

/-- **No rule computes the anchor** from `q`, `m_p`, the running law and the reading. -/
theorem no_anchor_rule (S : ScaleLog R) (L : RunningLaw R) (hq : q * qi = 1) (h1 : 1 < q)
    (hm : 0 < mp) (s : R) :
    ¬ ∃ f : R → R → R → R, ∀ Lam u, Premises S L q qi mp Lam s u → Lam = f q qi mp := by
  rintro ⟨f, hf⟩
  obtain ⟨u, hu⟩ := exists_model (Lam := 1) S L hq h1 hm one_pos s
  obtain ⟨v, hv⟩ := exists_model (Lam := 2) S L hq h1 hm two_pos s
  have h12 : (1 : R) = 2 := (hf 1 u hu).trans (hf 2 v hv).symm
  exact (one_lt_two (α := R)).ne h12

/-- **No rule computes the reading** from `q`, `m_p`, the running law and the anchor. -/
theorem no_reading_rule (S : ScaleLog R) (L : RunningLaw R) (hq : q * qi = 1) (h1 : 1 < q)
    (hm : 0 < mp) (hL : 0 < Lam) :
    ¬ ∃ f : R → R → R → R → R, ∀ s u, Premises S L q qi mp Lam s u → s = f q qi mp Lam := by
  rintro ⟨f, hf⟩
  obtain ⟨u, hu⟩ := exists_model S L hq h1 hm hL 0
  obtain ⟨v, hv⟩ := exists_model S L hq h1 hm hL 1
  exact zero_ne_one ((hf 0 u hu).trans (hf 1 v hv).symm)

section Cells

/-- The bare cell, cleared: `μ [3] = m_p`. -/
def IsBare (q qi mp mu : R) : Prop := mu * qDim3 q qi = mp

/-- The dressed cell, cleared: `Λ [3]² = (q² + 2) m_p`. -/
def IsDressed (q qi mp Lam : R) : Prop := Lam * qDim3 q qi ^ 2 = (q ^ 2 + 2) * mp

theorem qDim3_pos (q qi : R) : 0 < qDim3 q qi := by
  unfold qDim3
  have h1 := sq_nonneg q
  have h2 := sq_nonneg qi
  linarith

theorem IsBare.pos {mu : R} (h : IsBare q qi mp mu) (hm : 0 < mp) : 0 < mu := by
  unfold IsBare at h
  rw [← h] at hm
  exact pos_of_mul_pos_left hm (qDim3_pos q qi).le

/-- For `q > 1` the dressed cell is larger than the bare one. -/
theorem bare_lt_dressed {mu : R} (hq : q * qi = 1) (h1 : 1 < q) (hm : 0 < mp)
    (hb : IsBare q qi mp mu) (hd : IsDressed q qi mp Lam) : mu < Lam := by
  have h3 := qDim3_pos q qi
  have hqi : 0 < qi := pos_of_mul_pos_right (hq ▸ one_pos) (zero_lt_one.trans h1).le
  have hlt : qi < 1 := by
    have : qi * 1 < qi * q := mul_lt_mul_of_pos_left h1 hqi
    linarith [mul_comm q qi]
  have hsq : qi ^ 2 < 1 := pow_lt_one₀ hqi.le hlt two_ne_zero
  have hdef : (Lam - mu) * qDim3 q qi ^ 2 = (1 - qi ^ 2) * mp := by
    unfold IsBare at hb
    unfold IsDressed at hd
    have e : q ^ 2 + 2 = qDim3 q qi + (1 - qi ^ 2) := by unfold qDim3; ring
    rw [e] at hd
    linear_combination hd - qDim3 q qi * hb
  have hpos : 0 < (Lam - mu) * qDim3 q qi ^ 2 := by
    rw [hdef]
    exact mul_pos (sub_pos.mpr hsq) hm
  exact sub_pos.mp (pos_of_mul_pos_left hpos (pow_pos h3 2).le)

/-- **The dressing is a change of scheme.** The dressed cell with reading `s + δ`, where `δ` is the
logarithm of the ratio of the two cells, gives the coupling of the bare cell with reading `s`. -/
theorem dressing_is_scheme_change {mu : R}
    (P : Premises S L q qi mp mu s u)
    (P' : Premises S L q qi mp Lam (s + (S.lg Lam - S.lg mu)) u') {μ : R} (hμ : 0 < μ)
    (h : 0 < coord S L mu s μ) : u μ = u' μ := by
  have h' : 0 < coord S L Lam (s + (S.lg Lam - S.lg mu)) μ := by
    have e : coord S L Lam (s + (S.lg Lam - S.lg mu)) μ = coord S L mu s μ := by
      simp only [coord]; ring
    rw [e]; exact h
  exact (same_coupling_iff P P' hμ h h').mpr (by ring)

/-- **Two models.** The bare and the dressed cell both satisfy the premises in the same reading,
and their couplings differ at every scale above both poles. -/
theorem two_models (S : ScaleLog R) (L : RunningLaw R) {mu : R} (hq : q * qi = 1) (h1 : 1 < q)
    (hm : 0 < mp) (hb : IsBare q qi mp mu) (hd : IsDressed q qi mp Lam) (s : R) :
    ∃ u u', Premises S L q qi mp mu s u ∧ Premises S L q qi mp Lam s u' ∧
      ∀ μ, 0 < μ → 0 < coord S L mu s μ → 0 < coord S L Lam s μ → u μ ≠ u' μ := by
  have hlt := bare_lt_dressed hq h1 hm hb hd
  have hmu := hb.pos hm
  obtain ⟨u, P⟩ := exists_model S L hq h1 hm hmu s
  obtain ⟨u', P'⟩ := exists_model S L hq h1 hm (hmu.trans hlt) s
  exact ⟨u, u', P, P', fun μ hμ h h' he =>
    hlt.ne (coupling_determines_anchor P P' hμ h h' he)⟩

/-- At `q = 1` the two cells agree. -/
theorem cells_agree_at_one {mu : R} (hb : IsBare 1 1 mp mu) (hd : IsDressed 1 1 mp Lam) :
    mu = Lam := by
  unfold IsBare qDim3 at hb
  unfold IsDressed qDim3 at hd
  have h : (9 : R) * mu = 9 * Lam := by linear_combination 3 * hb - hd
  exact mul_left_cancel₀ (by norm_num) h

/-- The bare cell is unchanged when `q` and `q⁻¹` are exchanged. -/
theorem bare_reversal {mu : R} : IsBare q qi mp mu ↔ IsBare qi q mp mu := by
  have e : qDim3 q qi = qDim3 qi q := by unfold qDim3; ring
  rw [IsBare, IsBare, e]

/-- For `q > 1` the dressed cell changes when `q` and `q⁻¹` are exchanged. -/
theorem dressed_not_reversal (hq : q * qi = 1) (h1 : 1 < q) (hm : 0 < mp)
    (hd : IsDressed q qi mp Lam) : ¬ IsDressed qi q mp Lam := by
  intro hd'
  unfold IsDressed at hd hd'
  have e : qDim3 qi q = qDim3 q qi := by unfold qDim3; ring
  rw [e, hd] at hd'
  have h2 : q ^ 2 + 2 = qi ^ 2 + 2 := mul_right_cancel₀ hm.ne' hd'
  have h3 : q ^ 4 = 1 := by
    linear_combination q ^ 2 * h2 + (q * qi + 1) * hq
  exact (one_lt_pow₀ h1 (by norm_num)).ne' h3

/-- **The anchor and its reading are one free number** (the statement of
`prop:strong-scale-one-free-number`). (1) Two models of the premises have the same coupling at a
scale above both poles iff `log Λ - s = log Λ' - s'`. (2) Every `Λ > 0` and every `s` has a model.
(3) The bare and the dressed cell have models in the same reading whose couplings differ at every
scale above both poles. (4) The bare cell is unchanged under `q ↔ q⁻¹`, the dressed cell is not. -/
theorem anchor_and_reading_one_free_number (S : ScaleLog R) (L : RunningLaw R)
    (hq : q * qi = 1) (h1 : 1 < q) (hm : 0 < mp) :
    (∀ (Lam Lam' s s' : R) (u u' : R → R), Premises S L q qi mp Lam s u →
      Premises S L q qi mp Lam' s' u' → ∀ μ, 0 < μ → 0 < coord S L Lam s μ →
        0 < coord S L Lam' s' μ → (u μ = u' μ ↔ S.lg Lam - s = S.lg Lam' - s')) ∧
    (∀ Lam s : R, 0 < Lam → ∃ u, Premises S L q qi mp Lam s u) ∧
    (∀ mu Lam s : R, IsBare q qi mp mu → IsDressed q qi mp Lam →
      ∃ u u', Premises S L q qi mp mu s u ∧ Premises S L q qi mp Lam s u' ∧
        ∀ μ, 0 < μ → 0 < coord S L mu s μ → 0 < coord S L Lam s μ → u μ ≠ u' μ) ∧
    (∀ mu Lam : R, (IsBare q qi mp mu ↔ IsBare qi q mp mu) ∧
      (IsDressed q qi mp Lam → ¬ IsDressed qi q mp Lam)) :=
  ⟨fun _ _ _ _ _ _ P P' _ hμ h h' => same_coupling_iff P P' hμ h h',
    fun _ s hL => exists_model S L hq h1 hm hL s,
    fun _ _ s hb hd => two_models S L hq h1 hm hb hd s,
    fun _ _ => ⟨bare_reversal, dressed_not_reversal hq h1 hm⟩⟩

end Cells

end QOU.StandardModel.StrongScaleOneNumber
