import BraidKnotOctonion.Topology.OneLoop.DehnComplex

/-!
# The pairing with the boundary torus on Dehn's presentation of a 2-bridge knot

The functional `phi` on the relations is the pairing of a 2-cocycle with the 2-cycle `P ⊗ [∂M]`, where `∂M`
is the torus round the knot and `P` is the vector that the meridian fixes. The torus is a tube along the
strand; at every crossing one relation is used once for the over-strand and once for the under-strand.
So on the relation of a crossing the functional is the difference of two terms `± tr (m X)`, with `m` the
meridians of the two strands and the signs of an orientation (`Word.torus`).

* `Word.strand`: which of the three strands below the crossing `0` is at a place of a level.
* `Word.level`: the pairing of a tangent vector with the three strands of a level, the boundary of the piece
  of the torus above it.
* `Word.torus_dOne`: **the functional vanishes on the image of `d₁`** for every representation of the group, if the
  strand that ends at the top goes on in another strand at the bottom, as for a knot.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion

namespace Word

variable {n : ℕ} {A : Type*} [CommRing A]

/-- **The strands of a level.** The places are the middle one, `none`, and the two outer ones. The value is
the place below the crossing `0` from which the strand comes. A crossing exchanges the middle strand
with an outer one. -/
def strand (w : Word n) : ℕ → Option Bool → Option Bool
  | 0 => id
  | i + 1 => strand w i ∘ Equiv.swap none (some (w.lt (i + 1)))

/-- The signs of the strands below the crossing `0`, when the knot is oriented so that the strand from the
place `c` goes on in the middle one. -/
def sgnAt (c : Bool) : Option Bool → ℤ
  | none => 1
  | some b => if b = c then 1 else -1

/-- The sign at a place of a level. -/
def sg (w : Word n) (c : Bool) (i : ℕ) (q : Option Bool) : ℤ := sgnAt c (w.strand i q)

theorem sg_succ_none (w : Word n) (c : Bool) (i : ℕ) :
    w.sg c (i + 1) none = w.sg c i (some (w.lt (i + 1))) := by
  simp [sg, strand]

theorem sg_succ_self (w : Word n) (c : Bool) (i : ℕ) :
    w.sg c (i + 1) (some (w.lt (i + 1))) = w.sg c i none := by
  simp [sg, strand]

theorem sg_succ_not (w : Word n) (c : Bool) (i : ℕ) :
    w.sg c (i + 1) (some (!w.lt (i + 1))) = w.sg c i (some (!w.lt (i + 1))) := by
  have h : Equiv.swap none (some (w.lt (i + 1))) (some (!w.lt (i + 1))) = some (!w.lt (i + 1)) :=
    Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)
  simp only [sg, strand, Function.comp_apply, h]

theorem sg_mul_self (w : Word n) (c : Bool) (i : ℕ) (q : Option Bool) :
    w.sg c i q * w.sg c i q = 1 := by
  unfold sg sgnAt
  split <;> [rfl; (split_ifs <;> rfl)]

/-- Exactly one of the three signs is negative, or all are. -/
theorem sg_prod (w : Word n) (c : Bool) (i : ℕ) :
    w.sg c i (some false) * w.sg c i none * w.sg c i (some true) = -1 := by
  induction i with
  | zero => cases c <;> rfl
  | succ i ih =>
    have h1 := w.sg_succ_none c i
    have h2 := w.sg_succ_self c i
    have h3 := w.sg_succ_not c i
    cases hb : w.lt (i + 1) <;> rw [hb] at h1 h2 h3 <;>
      simp only [Bool.not_false, Bool.not_true] at h3 <;> rw [h1, h2, h3] <;>
      linear_combination ih

/-- **The functional on the relation of the crossing `i + 1`.** -/
def torusCross (w : Word n) (c : Bool) (B : SL2 A) (i : ℕ) (s : SL2 A × SL2 A) :
    (Fin 3 → A) →ₗ[A] A :=
  if w.lt (i + 1) then
    (w.sg c i none : A) • trPair (s.2 * s.1⁻¹) - (w.sg c i (some true) : A) • trPair (B * s.2⁻¹)
  else (w.sg c i (some false) : A) • trPair s.1 - (w.sg c i none : A) • trPair (s.2 * s.1⁻¹)

/-- **The functional on the closing relation.** -/
def torusClose (w : Word n) (c : Bool) (B : SL2 A) (s : SL2 A × SL2 A) : (Fin 3 → A) →ₗ[A] A :=
  if w.lt n then trPair B - (w.sg c n (some false) : A) • trPair s.1
  else (w.sg c n (some true) : A) • trPair (B * s.2⁻¹) - trPair B

/-- **The pairing with the boundary torus**, for the labels `openLabels B T` of the regions. -/
def torus (w : Word n) (c : Bool) (B T : SL2 A) : (Rel n × Fin 3 → A) →ₗ[A] A :=
  (w.torusClose c B (w.lev B T n)) ∘ₗ LinearMap.funLeft A A (fun k => (.inl 0, k)) +
    (trPair B - (w.sg c 0 (some true) : A) • trPair (B * (T * B)⁻¹)) ∘ₗ
      LinearMap.funLeft A A (fun k => (.inl 1, k)) +
    ∑ i : Fin n, (w.torusCross c B i.val (w.lev B T i.val)) ∘ₗ
      LinearMap.funLeft A A (fun k => (.inr i, k))

/-- The pairing of the tangent vectors `Xa`, `Xb` with the three strands of a level. -/
def level (w : Word n) (c : Bool) (B : SL2 A) (i : ℕ) (s : SL2 A × SL2 A)
    (X : (Fin 3 → A) × (Fin 3 → A)) (X₁ : Fin 3 → A) : A :=
  w.sg c i (some false) * trPair s.1 X.1 + w.sg c i none * trPair (s.2 * s.1⁻¹) (X.2 - X.1) +
    w.sg c i (some true) * trPair (B * s.2⁻¹) (X₁ - X.2)

/-- **One crossing** moves the boundary by the pairing with its relation. -/
theorem level_step (w : Word n) (c : Bool) (B : SL2 A) (i : ℕ) (s : SL2 A × SL2 A)
    (X : (Fin 3 → A) × (Fin 3 → A)) (X₁ Y : Fin 3 → A) :
    w.torusCross c B i s (crossDefect (side (w.lt (i + 1)) s) (side (!w.lt (i + 1)) s)
        (if w.lt (i + 1) then X.2 else X.1) (if w.lt (i + 1) then X₁ else 0) Y
        (if w.lt (i + 1) then X.1 else X.2)) =
      w.level c B (i + 1) (setSide (w.lt (i + 1)) s (below' B (w.lt (i + 1)) s))
        (if w.lt (i + 1) then (X.1, Y) else (Y, X.2)) X₁ - w.level c B i s X X₁ := by
  have h1 := w.sg_succ_none c i
  have h2 := w.sg_succ_self c i
  have h3 := w.sg_succ_not c i
  obtain ⟨a, b⟩ := s
  obtain ⟨Xa, Xb⟩ := X
  unfold torusCross
  cases hb : w.lt (i + 1) <;> rw [hb] at h1 h2 h3 <;>
    simp only [Bool.not_false, Bool.not_true] at h3 <;>
    simp only [level, h1, h2, h3, side, setSide, below', out, crossDefect, if_true, if_false,
      Bool.not_false, Bool.not_true, Bool.false_eq_true]
  · have e1 : ∀ Z, trPair a (Ad (a * b⁻¹) Z) = trPair (b * (b * a⁻¹ * 1)⁻¹) Z := fun Z => by
      have := trPair_conj b⁻¹ (b * (b * a⁻¹ * 1)⁻¹) Z
      rw [map_mul, Module.End.mul_apply, trPair_self, ← this]
      congr 2; group
    have e2 : ∀ Z, trPair (b * a⁻¹) (Ad (a * b⁻¹) Z) = trPair (b * a⁻¹) Z := fun Z => by
      have := trPair_self (a * b⁻¹) Z
      have h : b * a⁻¹ = (a * b⁻¹)⁻¹ := by group
      rw [h, trPair_inv, trPair_inv, this]
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_zero, smul_eq_mul, e1, e2, mul_one]
    ring
  · have e1 : ∀ Z, trPair (B * b⁻¹) (Ad (b * a⁻¹) Z) = trPair (a * b⁻¹ * B * a⁻¹) Z := fun Z => by
      rw [← trPair_conj (b * a⁻¹) (a * b⁻¹ * B * a⁻¹) Z]
      congr 2; group
    have e2 : ∀ Z, trPair (b * a⁻¹) (Ad (b * a⁻¹) Z) = trPair (b * a⁻¹) Z := trPair_self _
    have e3 : B * (a * b⁻¹ * B)⁻¹ = b * a⁻¹ := by group
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, map_sub, smul_eq_mul, e1, e2, e3]
    ring

/-! ## All crossings -/

/-- The labels of the two inner regions of each level, for any labelling of the regions. -/
def labLev {Γ : Type*} (w : Word n) (r : RegionLabels n Γ) : ℕ → Γ × Γ
  | 0 => (r.top false, r.top true)
  | i + 1 => if w.lt (i + 1) then ((labLev w r i).1, r.reg ⟨min (i + 1) n, by omega⟩)
      else (r.reg ⟨min (i + 1) n, by omega⟩, (labLev w r i).2)

theorem above_labLev {Γ : Type*} (w : Word n) (r : RegionLabels n Γ) (b : Bool) :
    ∀ (i : ℕ) (j : Fin (n + 1)), i + 1 = j.val →
      r.above w b j = if b then (w.labLev r i).2 else (w.labLev r i).1 := by
  intro i
  induction i with
  | zero =>
    intro j hj
    have h0 : w.before b j = 0 := by
      by_contra h
      rcases w.before_cases b j with ⟨e, -⟩ | ⟨e, e', -⟩
      · exact h e
      · have := Fin.lt_def.1 e; have := Fin.lt_def.1 e'; rw [Fin.val_zero] at *; omega
    rw [RegionLabels.above_zero _ h0]; cases b <;> rfl
  | succ i ih =>
    intro j hj
    have hi : i + 1 < n + 1 := by omega
    have e : (⟨i + 1, hi⟩ : Fin (n + 1)).val + 1 = j.val := hj
    have hl : w.lt (i + 1) = w.letter ⟨i + 1, hi⟩ := w.lt_val ⟨i + 1, hi⟩
    have hm : (⟨min (i + 1) n, by omega⟩ : Fin (n + 1)) = ⟨i + 1, hi⟩ := Fin.ext (by simp; omega)
    have hih := ih ⟨i + 1, hi⟩ rfl
    by_cases hb : b = w.letter ⟨i + 1, hi⟩
    · subst hb
      rw [above_self e (Fin.lt_def.2 (Nat.succ_pos i)), labLev, hl, hm]
      cases w.letter ⟨i + 1, hi⟩ <;> rfl
    · obtain rfl : b = !w.letter ⟨i + 1, hi⟩ := Bool.eq_not.2 hb
      rw [above_ne e, hih, labLev, hl]
      cases w.letter ⟨i + 1, hi⟩ <;> rfl

/-- **The pairing with the boundary torus vanishes on the image of `d₁`**, for every representation of the
group: labels of the regions with values in `SL₂` of any commutative ring. The condition says that the
strand that goes on in the middle strand at the top is oriented in the same way at the bottom. -/
theorem torus_dOne (w : Word n) {c : Bool} {B T : SL2 A} (hr : w.Dehn (w.openLabels B T))
    (hc : w.sg c n (some (w.lt n)) = 1) (X : Gen n × Fin 3 → A) :
    w.torus c B T (w.dOne (w.openLabels B T) X) = 0 := by
  set Y : RegionLabels n (Fin 3 → A) := tanLabels X with hY
  set X₁ : Fin 3 → A := Y.outer true with hX₁
  have hn : 0 < n := by
    obtain ⟨i, hi⟩ := w.both
    rcases Nat.eq_zero_or_pos n with rfl | h
    · have h0 : i = 0 := Fin.ext (by have := i.isLt; rw [Fin.val_zero]; omega)
      rw [h0, w.first] at hi; exact absurd hi (by decide)
    · exact h
  -- The crossings.
  have hcross : ∀ i : Fin n, w.torusCross c B i.val (w.lev B T i.val)
      (fun k => w.dOne (w.openLabels B T) X (.inr i, k)) =
      w.level c B (i.val + 1) (w.lev B T (i.val + 1)) (w.labLev Y (i.val + 1)) X₁ -
        w.level c B i.val (w.lev B T i.val) (w.labLev Y i.val) X₁ := fun i => by
    have hs : i.val + 1 = i.succ.val := (Fin.val_succ i).symm
    have hl : w.lt (i.val + 1) = w.letter i.succ := by rw [hs, lt_val]
    have hm : (⟨min (i.val + 1) n, by omega⟩ : Fin (n + 1)) = i.succ :=
      Fin.ext (by have := i.isLt; simp; (try omega))
    have h := w.level_step c B i.val (w.lev B T i.val) (w.labLev Y i.val) X₁ (Y.reg i.succ)
    have e1 : (fun k => w.dOne (w.openLabels B T) X (.inr i, k)) =
        crossDefect (side (w.lt (i.val + 1)) (w.lev B T i.val))
          (side (!w.lt (i.val + 1)) (w.lev B T i.val))
          (if w.lt (i.val + 1) then (w.labLev Y i.val).2 else (w.labLev Y i.val).1)
          (if w.lt (i.val + 1) then X₁ else 0) (Y.reg i.succ)
          (if w.lt (i.val + 1) then (w.labLev Y i.val).1 else (w.labLev Y i.val).2) := by
      change crossDefect _ _ _ _ _ _ = _
      rw [above_openLabels w B T _ i.val _ hs, above_openLabels w B T _ i.val _ hs,
        w.above_labLev _ _ i.val _ hs, w.above_labLev _ _ i.val _ hs, hl]
      cases w.letter i.succ <;> rfl
    rw [e1, h, labLev, hm]
    rfl
  -- The crossing `0`.
  have hfirst : (trPair B - (w.sg c 0 (some true) : A) • trPair (B * (T * B)⁻¹))
      (fun k => w.dOne (w.openLabels B T) X (.inl 1, k)) =
      w.level c B 0 (w.lev B T 0) (w.labLev Y 0) X₁ - trPair B X₁ := by
    change (trPair B - _) (crossDefect B (T * B) X₁ 0 (Y.top false) (Y.top true)) = _
    have hsg : (w.sg c 0 (some false) : A) = -w.sg c 0 (some true) := by
      cases c <;> simp [sg, strand, sgnAt]
    have hsg' : (w.sg c 0 none : A) = 1 := by simp [sg, strand, sgnAt]
    have e1 : ∀ Z, trPair B (Ad T⁻¹ Z) = trPair (T * B * T⁻¹) Z := fun Z => by
      rw [← trPair_conj T⁻¹ (T * B * T⁻¹) Z]
      congr 2; group
    have e2 : B * (T * B)⁻¹ = T⁻¹ := by group
    simp only [level, lev, labLev, crossDefect, LinearMap.sub_apply, LinearMap.smul_apply, map_sub,
      map_zero, smul_eq_mul, e1, trPair_self, hsg, hsg', e2, trPair_inv]
    ring
  -- The closing relation.
  have hclose : w.torusClose c B (w.lev B T n) (fun k => w.dOne (w.openLabels B T) X (.inl 0, k)) =
      trPair B X₁ - w.level c B n (w.lev B T n) (w.labLev Y n) X₁ := by
    have hl : w.lt n = w.letter (Fin.last n) := w.lt_val (Fin.last n)
    have hY' : (if w.lt n then (w.labLev Y n).2 else (w.labLev Y n).1) = Y.reg (Fin.last n) := by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
      have hm : (⟨min (m + 1) (m + 1), by omega⟩ : Fin (m + 1 + 1)) = Fin.last (m + 1) :=
        Fin.ext (by simp)
      rw [labLev, hm]
      cases w.lt (m + 1) <;> rfl
    have hs : side (w.lt n) (w.lev B T n) = out B (!w.lt n) := by
      have := hr.closed
      rw [hl]; exact this
    have hp := congrArg (Int.cast (R := A)) (w.sg_prod c n)
    have hq := congrArg (Int.cast (R := A)) (w.sg_mul_self c n (some (!w.lt n)))
    have hc' := congrArg (Int.cast (R := A)) hc
    have hf : (fun k => w.dOne (w.openLabels B T) X (.inl 0, k)) =
        Y.reg (Fin.last n) - Y.outer (!w.lt n) := by rw [hl]; rfl
    rw [hf, ← hY']
    push_cast at hp hq hc'
    unfold torusClose
    cases hb : w.lt n <;> rw [hb] at hs hc' hq <;>
      simp only [side, out, if_true, if_false, Bool.not_false, Bool.not_true,
        Bool.false_eq_true] at hs hq ⊢
    · have hn' : (w.sg c n none : A) = -w.sg c n (some true) := by
        rw [hc'] at hp
        linear_combination (w.sg c n (some true) : A) * hp - (w.sg c n none : A) * hq
      have e : (w.lev B T n).2 * B⁻¹ = (B * (w.lev B T n).2⁻¹)⁻¹ := by group
      simp only [level, hs, hc', hn', e, trPair_inv, LinearMap.sub_apply, LinearMap.smul_apply,
        map_sub, smul_eq_mul]
      change _ = _
      rw [← hX₁]; ring
    · have hn' : (w.sg c n none : A) = -w.sg c n (some false) := by
        rw [hc'] at hp
        linear_combination (w.sg c n (some false) : A) * hp - (w.sg c n none : A) * hq
      have e : (1 : SL2 A) * (w.lev B T n).1⁻¹ = (w.lev B T n).1⁻¹ := one_mul _
      have h0 : Y.outer false = 0 := rfl
      simp only [level, hs, hc', hn', e, trPair_inv, LinearMap.sub_apply, LinearMap.smul_apply,
        map_sub, smul_eq_mul, inv_one, mul_one, h0, map_zero]
      ring
  have hsum := Finset.sum_range_sub (fun i => w.level c B i (w.lev B T i) (w.labLev Y i) X₁) n
  rw [← Fin.sum_univ_eq_sum_range (fun i => w.level c B (i + 1) (w.lev B T (i + 1))
    (w.labLev Y (i + 1)) X₁ - w.level c B i (w.lev B T i) (w.labLev Y i) X₁)] at hsum
  rw [torus, LinearMap.add_apply, LinearMap.add_apply, LinearMap.sum_apply]
  have h3 := Finset.sum_congr (rfl : (Finset.univ : Finset (Fin n)) = _) fun i _ => hcross i
  calc _ = _ := congrArg₂ (· + ·) (congrArg₂ (· + ·) hclose hfirst) (h3.trans hsum)
    _ = 0 := by ring

end Word

end QOU.Core.OctahedralGluing
