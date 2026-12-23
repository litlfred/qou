import QOU.Core.TwoBridgeDehn

/-!
# QOU.Core.TwoBridgeLevels — the labels of the regions from the first two

Start with the label `1` for one outer region, `B` for the other one and `T` for the region below the
crossing `0`. Dehn's relations at the crossings, taken from the top to the bottom, give the labels of all
other regions of the 2-bridge diagram of a word: `Word.openLabels`. All relations hold except one, the
closing relation, which says that the region below the last crossing is an outer region
(`Word.openLabels_dehn_iff`).

`Word.lev w B T i` is the pair of the regions in the two inner columns just below the crossing `i`.
Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {Γ Δ : Type*} [Group Γ] [Group Δ]

/-- The letter of a crossing, for a natural number. -/
def lt (w : Word n) (i : ℕ) : Bool := if h : i < n + 1 then w.letter ⟨i, h⟩ else false

theorem lt_val (w : Word n) (i : Fin (n + 1)) : w.lt i.val = w.letter i := dif_pos i.isLt

/-- One of the two regions of a level. -/
def side (b : Bool) (s : Γ × Γ) : Γ := if b then s.2 else s.1

/-- Replace one of the two regions of a level. -/
def setSide (b : Bool) (s : Γ × Γ) (g : Γ) : Γ × Γ := if b then (s.1, g) else (g, s.2)

omit [Group Γ] in
theorem side_setSide_self (b : Bool) (s : Γ × Γ) (g : Γ) : side b (setSide b s g) = g := by
  cases b <;> rfl

omit [Group Γ] in
theorem side_setSide_not (b : Bool) (s : Γ × Γ) (g : Γ) :
    side (!b) (setSide b s g) = side (!b) s := by
  cases b <;> rfl

/-- The labels of the outer regions. -/
def out (B : Γ) (b : Bool) : Γ := if b then B else 1

/-- The region below a crossing with the letter `b`, from the level above. -/
def below' (B : Γ) (b : Bool) (s : Γ × Γ) : Γ := side (!b) s * (side b s)⁻¹ * out B b

/-- **The levels**: the regions in the two inner columns below the crossing `i`. -/
def lev (w : Word n) (B T : Γ) : ℕ → Γ × Γ
  | 0 => (T, T * B)
  | i + 1 => setSide (w.lt (i + 1)) (lev w B T i) (below' B (w.lt (i + 1)) (lev w B T i))

/-- **The labels of the regions** from the first two. -/
def openLabels (w : Word n) (B T : Γ) : RegionLabels n Γ where
  outer := out B
  top b := side b (T, T * B)
  reg i := side (w.letter i) (w.lev B T i.val)

variable (w : Word n) (B T : Γ)

theorem above_openLabels (b : Bool) : ∀ (i : ℕ) (j : Fin (n + 1)), i + 1 = j.val →
    (w.openLabels B T).above w b j = side b (w.lev B T i) := by
  intro i
  induction i with
  | zero =>
    intro j hj
    have h0 : w.before b j = 0 := by
      by_contra h
      have h1 : 0 < w.before b j := Fin.pos_of_ne_zero h
      rcases w.before_cases b j with ⟨e, -⟩ | ⟨-, e, -⟩
      · exact h e
      · have := Fin.lt_def.1 e; have := Fin.lt_def.1 h1; rw [Fin.val_zero] at this; omega
    rw [RegionLabels.above_zero _ h0]; rfl
  | succ i ih =>
    intro j hj
    have hi : i + 1 < n + 1 := by omega
    have e : (⟨i + 1, hi⟩ : Fin (n + 1)).val + 1 = j.val := hj
    have hl : w.lt (i + 1) = w.letter ⟨i + 1, hi⟩ := w.lt_val ⟨i + 1, hi⟩
    rw [lev]
    by_cases hb : b = w.letter ⟨i + 1, hi⟩
    · subst hb
      rw [above_self e (Fin.lt_def.2 (Nat.succ_pos i)), hl]
      change side _ (w.lev B T (i + 1)) = _
      rw [lev, hl]
    · obtain rfl : b = !w.letter ⟨i + 1, hi⟩ := Bool.eq_not.2 hb
      rw [above_ne e, hl, side_setSide_not]
      exact ih _ rfl

theorem reg_openLabels {i : ℕ} {j : Fin (n + 1)} (h : i + 1 = j.val) :
    (w.openLabels B T).reg j = below' B (w.letter j) (w.lev B T i) := by
  change side _ (w.lev B T j.val) = _
  rw [← h, lev, h, lt_val, side_setSide_self]

/-- The relation at the crossing `0`. -/
theorem openLabels_first : ((w.openLabels B T).outer true)⁻¹ * (w.openLabels B T).outer false *
    (((w.openLabels B T).top false)⁻¹ * (w.openLabels B T).top true) = 1 := by
  change B⁻¹ * 1 * (T⁻¹ * (T * B)) = 1
  group

/-- The relations at the other crossings. -/
theorem openLabels_cross (i : Fin (n + 1)) (hi : 0 < i) :
    ((w.openLabels B T).above w (w.letter i) i)⁻¹ * (w.openLabels B T).outer (w.letter i) *
      (((w.openLabels B T).reg i)⁻¹ * (w.openLabels B T).above w (!w.letter i) i) = 1 := by
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 (Fin.lt_def.1 hi))
  rw [reg_openLabels w B T hj.symm, above_openLabels w B T _ j i hj.symm,
    above_openLabels w B T _ j i hj.symm]
  unfold below'
  change _ * out B _ * _ = _
  group

/-- **The labels satisfy Dehn's relations exactly if the diagram closes.** -/
theorem openLabels_dehn_iff : w.Dehn (w.openLabels B T) ↔
    (w.openLabels B T).reg (Fin.last n) = (w.openLabels B T).outer (!w.letter (Fin.last n)) :=
  ⟨fun h => h.closed, fun h => ⟨openLabels_first w B T, openLabels_cross w B T, h⟩⟩

theorem lev_map (φ : Γ →* Δ) (i : ℕ) :
    w.lev (φ B) (φ T) i = (φ (w.lev B T i).1, φ (w.lev B T i).2) := by
  induction i with
  | zero => simp [lev]
  | succ i ih =>
    rw [lev, lev, ih]
    unfold below' setSide side out
    cases w.lt (i + 1) <;> simp

/-- **Every labelling with `1` at the first outer region that satisfies Dehn's relations** has this
form. -/
theorem Dehn.eq_openLabels {w : Word n} {r : RegionLabels n Γ} (hr : w.Dehn r)
    (h1 : r.outer false = 1) : r.outer = (w.openLabels (r.outer true) (r.top false)).outer ∧
      r.top = (w.openLabels (r.outer true) (r.top false)).top ∧
      ∀ i, 0 < i → r.reg i = (w.openLabels (r.outer true) (r.top false)).reg i := by
  have hout : r.outer = out (r.outer true) := funext fun b => by cases b <;> simp [out, h1]
  have htop : r.top true = r.top false * r.outer true := by
    have h := hr.first
    rw [h1, mul_one] at h
    rw [← mul_inv_eq_one.1 (show r.top false * r.outer true * (r.top true)⁻¹ = 1 by
      rw [← inv_inj, inv_one, mul_inv_rev, mul_inv_rev, inv_inv, ← h]
      have h' : (r.top false)⁻¹ * r.top true = r.outer true := (inv_mul_eq_one.1 h).symm
      rw [← h']; group)]
  have hreg : ∀ i, 0 < i → r.reg i = r.above w (!w.letter i) i * (r.above w (w.letter i) i)⁻¹ *
      r.outer (w.letter i) := fun i hi => by
    have h := hr.cross i hi
    rw [mul_eq_one_iff_eq_inv, mul_inv_rev, inv_inv] at h
    rw [mul_assoc, h]; group
  have habove : ∀ (i : ℕ) (j : Fin (n + 1)), i + 1 = j.val → ∀ b,
      r.above w b j = (w.openLabels (r.outer true) (r.top false)).above w b j := by
    intro i
    induction i with
    | zero =>
      intro j hj b
      have h0 : w.before b j = 0 := by
        by_contra h
        rcases w.before_cases b j with ⟨e, -⟩ | ⟨e, e', -⟩
        · exact h e
        · have := Fin.lt_def.1 e; have := Fin.lt_def.1 e'; rw [Fin.val_zero] at *; omega
      rw [RegionLabels.above_zero _ h0, RegionLabels.above_zero _ h0]
      cases b
      · rfl
      · exact htop
    | succ i ih =>
      intro j hj b
      have hi : i + 1 < n + 1 := by omega
      have e : (⟨i + 1, hi⟩ : Fin (n + 1)).val + 1 = j.val := hj
      have h0 : (0 : Fin (n + 1)) < ⟨i + 1, hi⟩ := Fin.lt_def.2 (Nat.succ_pos i)
      by_cases hb : b = w.letter ⟨i + 1, hi⟩
      · subst hb
        rw [above_self e h0, above_self e h0, hreg _ h0, ih _ rfl, ih _ rfl,
          reg_openLabels w _ _ (j := ⟨i + 1, hi⟩) rfl, above_openLabels w _ _ _ i _ rfl,
          above_openLabels w _ _ _ i _ rfl]
        exact congrArg _ (congrFun hout _)
      · obtain rfl : b = !w.letter ⟨i + 1, hi⟩ := Bool.eq_not.2 hb
        rw [above_ne e, above_ne e]
        exact ih _ rfl _
  refine ⟨hout, funext fun b => ?_, fun i hi => ?_⟩
  · cases b
    · rfl
    · exact htop
  · obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 (Fin.lt_def.1 hi))
    rw [hreg i hi, habove j i hj.symm, habove j i hj.symm,
      reg_openLabels w _ _ hj.symm, above_openLabels w _ _ _ j _ hj.symm,
      above_openLabels w _ _ _ j _ hj.symm]
    exact congrArg _ (congrFun hout _)

end Word

end QOU.Core.OctahedralGluing
