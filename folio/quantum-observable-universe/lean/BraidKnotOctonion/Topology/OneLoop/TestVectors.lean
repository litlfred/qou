import BraidKnotOctonion.Topology.OneLoop.TorusFunctional

/-!
# Test vectors for the torsion of a 2-bridge knot

Every pair of deformations of `B` and `T` over the dual numbers gives a tangent vector that satisfies the
relations of all crossings to first order (`Word.dOne_openLabels`). We use three of them and conjugation:

* moving `x 1` by `ε`: the closing relation fails by `(∗, ± A δ, 0)`, where `δ` is the derivative of the last
  segment variable (`Word.close_moveX`);
* `T ↦ (1 + ε e) T`: it fails by `(∗, ∗, ± z)`, because the strand that arrives at the bottom has the trace
  of `T` (`Word.close_moveT`);
* `B ↦ (1 + ε f) B`, the only one that changes the trace of the meridian.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion DualNumber

namespace Word

variable {n : ℕ}

/-! ## The traces of the strands -/

section trace

variable {S : Type*} [CommRing S]

/-- The trace. -/
def tr (g : SL2 S) : S := g.a + g.d

theorem tr_mul_comm (g h : SL2 S) : tr (g * h) = tr (h * g) := by
  unfold tr; simp only [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d]; ring

theorem tr_inv (g : SL2 S) : tr g⁻¹ = tr g := by
  unfold tr; rw [SL2.inv_a, SL2.inv_d]; ring

theorem tr_conj (g h : SL2 S) : tr (h * g * h⁻¹) = tr g := by
  rw [tr_mul_comm, ← mul_assoc, inv_mul_cancel, one_mul]

/-- The meridian of the strand at a place of a level. -/
def strandEl (B : SL2 S) (s : SL2 S × SL2 S) : Option Bool → SL2 S
  | none => s.2 * s.1⁻¹
  | some false => s.1
  | some true => B * s.2⁻¹

/-- **The trace goes along the strand.** -/
theorem tr_strandEl (w : Word n) (B T : SL2 S) (i : ℕ) (q : Option Bool) :
    tr (strandEl B (w.lev B T i) q) = if w.strand i q = none then tr B else tr T := by
  induction i generalizing q with
  | zero =>
    rcases q with _ | _ | _
    · change tr (T * B * T⁻¹) = _
      rw [tr_conj]; simp [strand]
    · simp [strand, strandEl, lev]
    · change tr (B * (T * B)⁻¹) = _
      rw [show B * (T * B)⁻¹ = T⁻¹ by group, tr_inv]; simp [strand]
  | succ i ih =>
    have h1 := ih none
    have h2 := ih (some false)
    have h3 := ih (some true)
    rw [lev]
    generalize w.lev B T i = s at h1 h2 h3 ⊢
    simp only [strandEl] at h1 h2 h3
    cases hb : w.lt (i + 1)
    · have e : ∀ q, w.strand (i + 1) q = w.strand i (Equiv.swap none (some false) q) := fun q => by
        rw [strand, hb]; rfl
      rw [e]
      rcases q with _ | _ | _
      · rw [Equiv.swap_apply_left, ← h2]
        change tr (s.2 * (s.2 * s.1⁻¹ * 1)⁻¹) = _
        rw [show s.2 * (s.2 * s.1⁻¹ * 1)⁻¹ = s.2 * s.1 * s.2⁻¹ by group, tr_conj]
      · rw [Equiv.swap_apply_right, ← h1]
        change tr (s.2 * s.1⁻¹ * 1) = _
        rw [mul_one]
      · rw [Equiv.swap_apply_of_ne_of_ne (by simp) (by simp), ← h3]; rfl
    · have e : ∀ q, w.strand (i + 1) q = w.strand i (Equiv.swap none (some true) q) := fun q => by
        rw [strand, hb]; rfl
      rw [e]
      rcases q with _ | _ | _
      · rw [Equiv.swap_apply_left, ← h3]
        change tr (s.1 * s.2⁻¹ * B * s.1⁻¹) = _
        rw [show s.1 * s.2⁻¹ * B * s.1⁻¹ = s.1 * s.2⁻¹ * (B * s.2⁻¹) * (s.1 * s.2⁻¹)⁻¹ by group,
          tr_conj]
      · rw [Equiv.swap_apply_of_ne_of_ne (by simp) (by simp), ← h2]; rfl
      · rw [Equiv.swap_apply_right, ← h1]
        change tr (B * (s.1 * s.2⁻¹ * B)⁻¹) = _
        rw [show B * (s.1 * s.2⁻¹ * B)⁻¹ = s.2 * s.1⁻¹ by group]

end trace

variable {A : Type*} [CommRing A]

/-! ## Deformations of the open labels -/

/-- The failure of the closing relation to first order. -/
def closeTan (w : Word n) (B T : SL2 A[ε]) : Fin 3 → A :=
  tan ((w.openLabels B T).reg (Fin.last n)) - tan (out B (!w.letter (Fin.last n)))

theorem openLabels_map {Γ Δ : Type*} [Group Γ] [Group Δ] (w : Word n) (φ : Γ →* Δ) (B T : Γ) :
    (∀ b, (w.openLabels (φ B) (φ T)).outer b = φ ((w.openLabels B T).outer b)) ∧
      (∀ b, (w.openLabels (φ B) (φ T)).top b = φ ((w.openLabels B T).top b)) ∧
      ∀ i, (w.openLabels (φ B) (φ T)).reg i = φ ((w.openLabels B T).reg i) := by
  refine ⟨fun b => ?_, fun b => ?_, fun i => ?_⟩
  · cases b <;> simp [openLabels, out]
  · cases b <;> simp [openLabels, side]
  · change side _ (w.lev (φ B) (φ T) i.val) = φ (side _ (w.lev B T i.val))
    rw [w.lev_map B T φ]; cases w.letter i <;> rfl

/-- **Every deformation of `B` and `T`** gives a tangent vector for which only the closing relation can fail. -/
theorem dOne_openLabels (w : Word n) (B T : SL2 A[ε]) (p : Rel n × Fin 3) :
    w.dOne (w.openLabels (base B) (base T)) (tanVec (w.openLabels B T)) p =
      if p.1 = .inl 0 then w.closeTan B T p.2 else 0 := by
  obtain ⟨h1, h2, h3⟩ := w.openLabels_map base B T
  exact w.dOne_tanVec rfl (w.openLabels_first B T) (w.openLabels_cross B T) (h1 true) h2
    (fun i _ => h3 i) p

/-- **Conjugation** gives the image of `d₀`. -/
theorem dOne_dZero (w : Word n) {B T : SL2 A} (h : w.Dehn (w.openLabels B T)) (v : Fin 3 → A) :
    w.dOne (w.openLabels B T) (dZero (w.openLabels B T) v) = 0 := by
  let φ : SL2 A →* SL2 A[ε] := (MulAut.conj (expEps v)).toMonoidHom.comp const
  have hφ : ∀ g, φ g = expEps v * const g * (expEps v)⁻¹ := fun g => rfl
  have hb : ∀ g, base (φ g) = g := fun g => by rw [hφ, base_conj]
  obtain ⟨h1, h2, h3⟩ := w.openLabels_map φ B T
  have e : dZero (w.openLabels B T) v = tanVec (w.openLabels (φ B) (φ T)) := by
    ext ⟨g, k⟩
    change (v - Ad (genLabel _ g) v) k = tan (genLabel _ g) k
    have hg : genLabel (w.openLabels (φ B) (φ T)) g = φ (genLabel (w.openLabels B T) g) := by
      rcases g with g | i
      · fin_cases g
        · exact h1 true
        · exact h2 false
        · exact h2 true
      · exact h3 _
    rw [hg, hφ, tan_conj]
  have h0 := w.dOne_openLabels (φ B) (φ T)
  rw [hb, hb, ← e] at h0
  ext p
  rw [h0]
  have hc : w.closeTan (φ B) (φ T) = 0 := by
    have := h.closed
    have h4 := h1 (!w.letter (Fin.last n))
    change tan _ - tan ((w.openLabels (φ B) (φ T)).outer _) = 0
    rw [h3, this, h4, sub_self]
  rw [hc]; split_ifs <;> rfl

/-- The failure of the closing relation, from the level above the last crossing. -/
theorem closeTan_eq (w : Word n) {p : ℕ} (hp : p + 1 = n) (B T : SL2 A[ε]) :
    w.closeTan B T = tan (below' B (w.lt n) (w.lev B T p)) - tan (out B (!w.lt n)) := by
  have hl : w.lt n = w.letter (Fin.last n) := w.lt_val (Fin.last n)
  rw [closeTan, reg_openLabels w B T (i := p) (by rw [Fin.val_last]; exact hp), hl]

/-- **Moving `T` to `(1 + ε e) T`**: the closing relation fails with the coordinate `f = ± z`, where `z` is
the corner entry of `T`, if the middle strand at the end is not the one that starts there. -/
theorem close_moveT (w : Word n) {p : ℕ} (hp : p + 1 = n) {T : SL2 A}
    (hM : (w.lev merB T p).2 * (w.lev merB T p).1⁻¹ = merB) (hk : w.strand p none ≠ none) :
    w.closeTan merB (expEps ![1, 0, 0] * const T) 2 = (if w.lt n then -1 else 1) * T.c := by
  set T' : SL2 A[ε] := expEps ![1, 0, 0] * const T with hT'
  have hT : base T' = T := by rw [hT', map_mul, base_expEps, base_const, one_mul]
  rw [w.closeTan_eq hp]
  have hb : base ((w.lev merB T' p).2 * (w.lev merB T' p).1⁻¹) = merB := by
    have h := w.lev_map merB T' base p
    rw [base_merB, hT] at h
    rw [h] at hM
    rw [map_mul, map_inv]; exact hM
  have ht := w.tr_strandEl merB T' p none
  rw [if_neg hk] at ht
  generalize w.lev merB T' p = s at hb ht ⊢
  change tr (s.2 * s.1⁻¹) = _ at ht
  have e00 : ((s.2 * s.1⁻¹).a).fst = 1 := congrArg (fun g : SL2 A => g.a) hb
  have e01 : ((s.2 * s.1⁻¹).b).fst = 1 := congrArg (fun g : SL2 A => g.b) hb
  have e10 : ((s.2 * s.1⁻¹).c).fst = 0 := congrArg (fun g : SL2 A => g.c) hb
  have e11 : ((s.2 * s.1⁻¹).d).fst = 1 := congrArg (fun g : SL2 A => g.d) hb
  have hd := snd_det (s.2 * s.1⁻¹)
  have hts : ((s.2 * s.1⁻¹).a).snd + ((s.2 * s.1⁻¹).d).snd = T.c := by
    have h := congrArg TrivSqZeroExt.snd ht
    unfold tr at h
    rw [TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_add] at h
    rw [h, hT', SL2.mul_a, SL2.mul_d]
    simp [expEps, const_a, const_b, const_c, const_d]
  have t2 : tan (s.2 * s.1⁻¹) 2 = T.c := by
    change ((s.2 * s.1⁻¹).c).snd * ((s.2 * s.1⁻¹).d).fst -
      ((s.2 * s.1⁻¹).d).snd * ((s.2 * s.1⁻¹).c).fst = _
    rw [e00, e01, e10, e11] at hd
    rw [e10, e11]; linear_combination hts - hd
  cases w.lt n
  · have e : below' merB false s = s.2 * s.1⁻¹ := mul_one _
    change (tan (below' merB false s) - tan (merB : SL2 A[ε])) 2 = _
    rw [e, tan_merB, sub_zero, t2]; simp
  · have e : below' merB true s = (s.2 * s.1⁻¹)⁻¹ * merB := by
      change s.1 * s.2⁻¹ * merB = _
      group
    change (tan (below' merB true s) - tan (1 : SL2 A[ε])) 2 = _
    rw [e, tan_mul, tan_merB, map_zero, tan_inv, hb, tan_one, add_zero, sub_zero, Ad_apply]
    simp [SL2.inv_c, SL2.inv_d, merB_a, merB_c, merB_d, t2]

/-- The value of a recursion at `ε = 0`. -/
theorem IsRec.base {l : ℕ → Bool} {p : ℕ} {y : ℕ → A[ε]} (h : IsRec l p y) :
    IsRec l p fun i => (y i).fst where
  unit_one := by simpa using h.unit_one.map (TrivSqZeroExt.fstHom A A A)
  unit i a b := (h.unit i a b).map (TrivSqZeroExt.fstHom A A A)
  one_same a b := by simpa using congrArg TrivSqZeroExt.fst (h.one_same a b)
  one_ne a b := by simpa [pow_two] using congrArg TrivSqZeroExt.fst (h.one_ne a b)
  same i a b c := by simpa using congrArg TrivSqZeroExt.fst (h.same i a b c)
  ne i a b c := by simpa [pow_two] using congrArg TrivSqZeroExt.fst (h.ne i a b c)

/-- **Moving the segment variables**: the closing relation fails with the coordinates `h = ± P δ`, `f = 0`, where
`δ` is the first-order term of the last segment variable, and `P` and `D` are the corner entries of the outer
strands. -/
theorem close_moveX (w : Word n) {p : ℕ} (hp : p + 1 = n) (h1 : 1 ≤ p) {y : ℕ → A[ε]}
    (h : IsRec w.lt p y) (h0 : (y p).fst = 0) : ∃ P D g k : A,
      State 0 (w.lev merB (para (startZ w.lt fun i => (y i).fst) 0) p) P D g k ∧
      w.closeTan merB (para (startZ w.lt y) 0) 1 = (if w.lt n then -1 else 1) * (P * (y p).snd) ∧
      w.closeTan merB (para (startZ w.lt y) 0) 2 = 0 := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  obtain ⟨P, D, g, k, hs, -⟩ := w.exists_state h i le_rfl
  have hz : (startZ w.lt y).fst = startZ w.lt fun i => (y i).fst := by
    unfold startZ; split_ifs <;> simp
  have hb := hs.base
  have hl := w.lev_map merB (para (startZ w.lt y) 0) base (i + 1)
  rw [base_merB, base_para, hz, TrivSqZeroExt.fst_zero] at hl
  rw [← hl, h0] at hb
  rw [w.closeTan_eq hp]
  exact ⟨_, _, _, _, hb, hs.tan_close h0 (w.lt n)⟩

end Word

end QOU.Core.OctahedralGluing
