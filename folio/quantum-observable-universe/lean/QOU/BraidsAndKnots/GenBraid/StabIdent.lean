/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabCut
import QOU.BraidsAndKnots.GenBraid.WordSlab
import QOU.BraidsAndKnots.GenBraid.StabLift
import QOU.BraidsAndKnots.GenBraid.ZeroPieces

set_option autoImplicit false

/-!
# The cut stabilised closure is the closure of the old word

After the cut chain (`GenBraid.reaches_cut`) the component of the stabilised closure through the
crossing has lost the kink. Here it is matched, vertex by vertex, with the closure of the old
braid `w` with its last breakpoint repeated twice (`GenBraid.BO`), which has the same number of
pieces as the stabilised braid. The old strands keep their positions; the strand `Q` that ended
where the new strand crossed now runs straight on to the closing arc of the new strand, which
sits at the level of `Q`'s old end.

## What is a DEFINITION here

* `GenBraid.BOst`, `GenBraid.BO` — the old braid with its last breakpoint repeated twice.
* `GenBraid.qO` — the strand `Q` as a strand of the old braid.

## What is a THEOREM here

* `GenBraid.pt_old` — an old strand has the same vertices in both braids, away from the kink.
* `GenBraid.pow_castSucc` — the passes through the crossing, in both braids.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

lemma ext3 {a c : Fin 3 → ℝ} (h0 : a 0 = c 0) (h1 : a 1 = c 1) (h2 : a 2 = c 2) : a = c := by
  funext i; fin_cases i
  · exact h0
  · exact h1
  · exact h2

lemma castK_x {n K K' : ℕ} (h : K = K') (B : GenBraid n K) (j : Fin (K' + 1)) :
    (castK h B).x j = B.x (Fin.cast (by omega) j) := by
  subst h; rfl

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

section Old

/-- **The old braid with its last breakpoint repeated twice.** -/
noncomputable def BOst : GenBraid (k + 1) (2 * w.length + 2) where
  x j := (j.val : ℝ) / 2
  x_strictMono := fun a c h => by
    have : (a.val : ℝ) < c.val := by exact_mod_cast h
    simp only; linarith
  x_zero := by simp
  pos p i := (geomBraid w).pos p (stutIdx (2 * w.length) le_rfl 2 i)
  perm := endPerm w
  pos_zero p := by
    have : stutIdx (2 * w.length) le_rfl 2 (0 : Fin (2 * w.length + 2 + 1)) = 0 :=
      Fin.ext (by rw [stutIdx_val]; simp)
    show (geomBraid w).pos p _ = _
    rw [this]; exact (geomBraid w).pos_zero p
  pos_last p := by
    have : stutIdx (2 * w.length) le_rfl 2 (Fin.last (2 * w.length + 2)) = Fin.last _ :=
      Fin.ext (by rw [stutIdx_val]; simp only [Fin.val_last]; split_ifs <;> omega)
    show (geomBraid w).pos p _ = _
    rw [this]; exact (geomBraid w).pos_last p
  pos_fst_le p j := (geomBraid w).pos_fst_le _ _

lemma BOst_distinct : (BOst w).Distinct := by
  by_cases hw : w = []
  · subst hw
    refine distinct_of_const _ fun p i => ?_
    show (geomBraid ([] : BraidWord (k + 1))).pos p _ = _
    have : stutIdx (2 * ([] : BraidWord (k + 1)).length) le_rfl 2 i = 0 := Fin.ext (by
      have h := (stutIdx (2 * ([] : BraidWord (k + 1)).length) le_rfl 2 i).isLt
      have hl : ([] : BraidWord (k + 1)).length = 0 := rfl
      rw [Fin.val_zero]; omega)
    rw [this]
    exact (geomBraid ([] : BraidWord (k + 1))).pos_zero p
  · exact (distinct_iff _).2 (distinctPos_stutter (geomBraid w) (geomBraid_distinct w)
      (by have := List.length_pos_of_ne_nil hw; omega) (2 * w.length) le_rfl 2)

/-- The old braid with as many pieces as the stabilised braid. -/
noncomputable def BO : GenBraid (k + 1) (KS w b) := castK (KS_eq w b).symm (BOst w)

/-- The lifted old braid. -/
noncomputable abbrev BZ : GenBraidZ (k + 1) (KS w b) := (BO w b).toZ

lemma BZ_perm : (BZ w b).perm = endPerm w := by
  show (castK _ (BOst w)).perm = _
  rw [castK_perm]; rfl

lemma BZ_x (j : Fin (KS w b + 1)) : (BZ w b).x j = (j.val : ℝ) / 2 := by
  show (castK _ (BOst w)).x j = _
  rw [castK_x]; rfl

lemma BZ_x_last : (BZ w b).x (Fin.last _) = (w.length : ℝ) + 1 := by
  rw [BZ_x]; simp [KS]

lemma BZ_ζ (r : Fin (k + 1)) : (BZ w b).ζ r = 0 := rfl

lemma BZ_pos (p : Fin (k + 1)) (i : Fin (KS w b + 1)) :
    (BZ w b).pos p i = wordPos w p (min i.val (2 * w.length)) := by
  show (castK _ (BOst w)).pos p i = _
  rw [castK_pos]
  show (geomBraid w).pos p _ = _
  rw [geomBraid_pos, stutIdx_val]
  have := i.isLt
  simp only [Fin.coe_cast]
  congr 1
  split_ifs <;> simp only [KS, stabW_length] at * <;> omega

lemma wordPos_end (p : Fin (k + 1)) : wordPos w p (2 * w.length) = (-lvl (endPerm w p), 0) :=
  wordPos_two_mul w p w.length

/-- The strand `Q` as a strand of the old braid. -/
def qO : Fin (k + 1) := (qS w).castPred (qS_ne_nN w)

lemma castSucc_qO : Fin.castSucc (qO w) = qS w := Fin.castSucc_castPred _ _

lemma lvl_last : lvl (Fin.last k) = (k : ℝ) + 1 := by
  show lvl (Fin.castSucc (Fin.last k)) = _
  exact lvl_nLo

lemma endOld_castSucc (p : Fin (k + 1)) : endOld w (Fin.castSucc p) = Fin.castSucc (endPerm w p) :=
  endPerm_inclW_castSucc w p

lemma endPerm_qO : endPerm w (qO w) = Fin.last k := by
  apply Fin.castSucc_injective
  rw [← endOld_castSucc, castSucc_qO, endOld_qS]

lemma castSucc_ne_qS_iff (p : Fin (k + 1)) : Fin.castSucc p ≠ qS w ↔ endPerm w p ≠ Fin.last k := by
  rw [Ne, Ne, eq_qS_iff, endOld_castSucc]
  exact not_congr ⟨fun h => Fin.castSucc_injective _ h, fun h => by rw [h]⟩

/-- **The end permutations agree on an old strand that does not end at the crossing.** -/
lemma B1_perm_castSucc {p : Fin (k + 1)} (h : Fin.castSucc p ≠ qS w) :
    (B1 w b).perm (Fin.castSucc p) = Fin.castSucc (endPerm w p) := by
  rw [B1_perm_apply, endOld_castSucc]
  have h1 : Fin.castSucc (endPerm w p) ≠ nLo := fun e =>
    (castSucc_ne_qS_iff w p).1 h (Fin.castSucc_injective _ e)
  exact Equiv.swap_apply_of_ne_of_ne h1 (Fin.castSucc_lt_last _).ne

/-- **An old strand has the same vertices in both braids, away from the kink.** -/
theorem pt_old (p : Fin (k + 1)) (r : ℕ) (h : Fin.castSucc p ≠ qS w ∨ r ≤ 2 * w.length) :
    (B1 w b).pt (Fin.castSucc p) r 0 = (BZ w b).pt p r 0 := by
  have hp : Fin.castSucc p ≠ nN := (Fin.castSucc_lt_last _).ne
  by_cases hA : r < KS w b
  · have hx : (B1 w b).xlerp ⟨r, hA⟩ 0 = (BZ w b).xlerp ⟨r, hA⟩ 0 := by
      simp only [GenBraidZ.xlerp_zero]
      rw [B1_x, BZ_x]
    have hyz : (B1 w b).lerpYZ (Fin.castSucc p) ⟨r, hA⟩ 0 = (BZ w b).lerpYZ p ⟨r, hA⟩ 0 := by
      simp only [GenBraidZ.lerpYZ_zero]
      rw [BZ_pos]
      show stabPos w b 1 (Fin.castSucc p) r = _
      rcases le_or_gt r (2 * w.length) with hr | hr
      · rw [stabPos_old_le w b 1 hp hr, wordPos_stabW_le w b _ hr, wordPos_inclW_castSucc,
          Fin.coe_castSucc, min_eq_left hr]
      · have hq : Fin.castSucc p ≠ qS w := h.resolve_right (by omega)
        have hq' : endOld w (Fin.castSucc p) ≠ nLo := fun e => hq ((eq_qS_iff w _).2 e)
        obtain ⟨i, rfl⟩ : ∃ i, r = 2 * w.length + i := ⟨r - 2 * w.length, by omega⟩
        rw [stabPos_other w b 1 hp hq' i (by rw [KS_eq] at hA; omega), Fin.coe_castSucc,
          min_eq_right (Nat.le_add_right _ _), wordPos_end, endOld_castSucc, lvl_castSucc]
    refine ext3 ?_ ?_ ?_
    · rw [GenBraidZ.pt_strip_zero _ _ hA, GenBraidZ.pt_strip_zero _ _ hA, hx]
    · rw [GenBraidZ.pt_strip_one _ _ hA, GenBraidZ.pt_strip_one _ _ hA, hyz]
    · rw [GenBraidZ.pt_strip_two _ _ hA, GenBraidZ.pt_strip_two _ _ hA, hyz]
  · have hq : Fin.castSucc p ≠ qS w := h.resolve_right (by rw [KS_eq] at hA; omega)
    have hperm := B1_perm_castSucc w b hq
    refine ext3 ?_ ?_ ?_
    · rw [GenBraidZ.pt_arc_zero _ _ hA, GenBraidZ.pt_arc_zero _ _ hA, B1_x_last, BZ_x_last, hperm,
        BZ_perm, lvl_castSucc]
    · rw [GenBraidZ.pt_arc_one _ _ hA, GenBraidZ.pt_arc_one _ _ hA, B1_x_last, BZ_x_last, hperm,
        BZ_perm, lvl_castSucc]
    · rw [GenBraidZ.pt_arc_two _ _ hA, GenBraidZ.pt_arc_two _ _ hA, hperm, B1_ζ, BZ_ζ,
        if_neg (Fin.castSucc_lt_last _).ne]

/-- **The arc of the new strand is the arc of `Q` in the old braid.** -/
theorem pt_arcN {r : ℕ} (hA : ¬ r < KS w b) : (B1 w b).pt nN r 0 = (BZ w b).pt (qO w) r 0 := by
  refine ext3 ?_ ?_ ?_
  · rw [GenBraidZ.pt_arc_zero _ _ hA, GenBraidZ.pt_arc_zero _ _ hA, B1_x_last, BZ_x_last,
      B1_perm_nN, BZ_perm, endPerm_qO, lvl_nLo, lvl_last]
  · rw [GenBraidZ.pt_arc_one _ _ hA, GenBraidZ.pt_arc_one _ _ hA, B1_x_last, BZ_x_last,
      B1_perm_nN, BZ_perm, endPerm_qO, lvl_nLo, lvl_last]
  · rw [GenBraidZ.pt_arc_two _ _ hA, GenBraidZ.pt_arc_two _ _ hA, B1_perm_nN, B1_ζ, BZ_ζ,
      if_neg nLo_ne_nN]

/-- **The midpoint put back is the repeated breakpoint of `Q`.** -/
theorem midS_eq :
    midS ((B1 w b).pt (qS w) (2 * w.length) 0) ((B1 w b).pt nN (KS w b) 0) =
      (BZ w b).pt (qO w) (2 * w.length + 1) 0 := by
  have hA : 2 * w.length + 1 < KS w b := by rw [KS_eq]; omega
  obtain ⟨y0, y1, y2⟩ := Q0_coords w b 0
  obtain ⟨x0, x1, x2⟩ := C0_coords w b
  have hyz : (BZ w b).lerpYZ (qO w) ⟨2 * w.length + 1, hA⟩ 0 = (-((k : ℝ) + 1), 0) := by
    rw [GenBraidZ.lerpYZ_zero, BZ_pos]
    simp only [Fin.coe_castSucc]
    rw [min_eq_right (by omega), wordPos_end, endPerm_qO, lvl_last]
  refine ext3 ?_ ?_ ?_
  · rw [GenBraidZ.pt_strip_zero _ _ hA, GenBraidZ.xlerp_zero, BZ_x]
    simp only [midS, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.coe_castSucc]
    rw [y0, x0]; push_cast; ring
  · rw [GenBraidZ.pt_strip_one _ _ hA, hyz]
    simp only [midS, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [y1, x1]; ring
  · rw [GenBraidZ.pt_strip_two _ _ hA, hyz]
    simp only [midS, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [y2, x2]; ring

end Old

/-! ## The cycles -/

section Cycles

/-- **The passes through the crossing**: up to `Q`, the stabilised braid runs through old strands
in the order of the old braid. -/
theorem pow_nLo {q : ℕ} (hq : q ≤ period (B1 w b).perm nLo - 2) :
    ((B1 w b).perm ^ q) nLo = Fin.castSucc ((endPerm w ^ q) (Fin.last k)) := by
  induction q with
  | zero => rfl
  | succ q ih =>
    have ih' := ih (by omega)
    have hne := (pow_ne_of_lt w b (s := q) (by omega)).2
    rw [ih'] at hne
    rw [pow_succ', Equiv.Perm.mul_apply, ih', B1_perm_castSucc w b hne, pow_succ',
      Equiv.Perm.mul_apply]

lemma pow_last_qO : (endPerm w ^ (period (B1 w b).perm nLo - 2)) (Fin.last k) = qO w := by
  apply Fin.castSucc_injective
  rw [castSucc_qO, ← pow_nLo w b le_rfl, pow_period_sub_two]

/-- **The cycle of the old braid through the crossing is one pass shorter.** -/
theorem period_last : period (endPerm w) (Fin.last k) = period (B1 w b).perm nLo - 1 := by
  have hP := two_le_period w b
  have h1 : (endPerm w ^ (period (B1 w b).perm nLo - 1)) (Fin.last k) = Fin.last k := by
    rw [show period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 by omega,
      pow_succ', Equiv.Perm.mul_apply, pow_last_qO, endPerm_qO]
  apply le_antisymm
  · show Function.minimalPeriod _ _ ≤ _
    refine Function.IsPeriodicPt.minimalPeriod_le (by omega) ?_
    show (endPerm w)^[_] _ = _
    rw [Equiv.Perm.iterate_eq_pow]; exact h1
  · by_contra hc
    push_neg at hc
    have hm0 := period_pos (endPerm w) (Fin.last k)
    have hm := pow_period (endPerm w) (Fin.last k)
    have e := pow_nLo w b (q := period (endPerm w) (Fin.last k)) (by omega)
    rw [hm] at e
    have := pow_eq_of_period (σ := (B1 w b).perm) (r := nLo) (a := period (endPerm w) (Fin.last k))
      (b := 0) (by omega) (period_pos _ _) (by rw [e]; rfl)
    omega

lemma sameCycle_last_of_eq {p : Fin (k + 1)} {q : ℕ} (h : (endPerm w ^ q) p = Fin.last k) :
    (endPerm w).SameCycle p (Fin.last k) := by
  rw [← h]; exact Equiv.Perm.sameCycle_pow_right.2 (Equiv.Perm.SameCycle.refl _ _)

/-- **A cycle of the old braid away from the crossing is a cycle of the stabilised braid.** -/
theorem pow_castSucc_of_not {p : Fin (k + 1)} (hp : ¬ (endPerm w).SameCycle p (Fin.last k))
    (q : ℕ) : ((B1 w b).perm ^ q) (Fin.castSucc p) = Fin.castSucc ((endPerm w ^ q) p) := by
  induction q with
  | zero => rfl
  | succ q ih =>
    have hne : Fin.castSucc ((endPerm w ^ q) p) ≠ qS w := by
      rw [castSucc_ne_qS_iff]
      intro e
      rw [← Equiv.Perm.mul_apply, ← pow_succ'] at e
      exact hp (sameCycle_last_of_eq w e)
    rw [pow_succ', Equiv.Perm.mul_apply, ih, B1_perm_castSucc w b hne, pow_succ',
      Equiv.Perm.mul_apply]

lemma castSucc_ne_qS_of_not {p : Fin (k + 1)} (hp : ¬ (endPerm w).SameCycle p (Fin.last k)) :
    Fin.castSucc p ≠ qS w := by
  rw [castSucc_ne_qS_iff]
  intro e
  exact hp (sameCycle_last_of_eq w (q := 1) (by rw [pow_one]; exact e))

theorem period_castSucc_of_not {p : Fin (k + 1)} (hp : ¬ (endPerm w).SameCycle p (Fin.last k)) :
    period (B1 w b).perm (Fin.castSucc p) = period (endPerm w) p := by
  show Function.minimalPeriod _ _ = Function.minimalPeriod _ _
  rw [Function.minimalPeriod_eq_minimalPeriod_iff]
  intro n
  show (B1 w b).perm^[n] _ = _ ↔ (endPerm w)^[n] _ = _
  rw [Equiv.Perm.iterate_eq_pow, Equiv.Perm.iterate_eq_pow, pow_castSucc_of_not w b hp]
  exact ⟨fun h => Fin.castSucc_injective _ h, fun h => by rw [h]⟩

/-- **The vertices of a component away from the crossing.** -/
theorem ofFn_old {p : Fin (k + 1)} (hp : ¬ (endPerm w).SameCycle p (Fin.last k)) :
    List.ofFn ((B1 w b).verts (B1 w b).perm (Fin.castSucc p)) =
      List.ofFn ((BZ w b).verts (BZ w b).perm p) := by
  apply List.ext_getElem
  · simp only [List.length_ofFn, vertN_add]
    rw [period_castSucc_of_not w b hp, BZ_perm]
  · intro i h1 h2
    rw [List.getElem_ofFn, List.getElem_ofFn]
    simp only [GenBraidZ.verts, GenBraidZ.compVerts]
    rw [BZ_perm, pow_castSucc_of_not w b hp]
    refine pt_old w b _ _ (Or.inl ?_)
    refine castSucc_ne_qS_of_not w (fun h => hp ?_)
    exact (Equiv.Perm.sameCycle_pow_right.2 (Equiv.Perm.SameCycle.refl _ _)).trans h

end Cycles

/-! ## The component through the crossing -/

section Crossing

/-- The vertices of the old component through the crossing. -/
noncomputable abbrev lB : List (Fin 3 → ℝ) :=
  List.ofFn ((BZ w b).verts (BZ w b).perm (Fin.last k))

lemma lB_length : (lB w b).length = (period (B1 w b).perm nLo - 1) * (KS w b + 5) := by
  simp only [lB, List.length_ofFn, vertN_add]
  rw [BZ_perm, period_last]

lemma lB_get {i : ℕ} (h : i < (lB w b).length) :
    (lB w b)[i] = (BZ w b).pt ((endPerm w ^ (i / (KS w b + 5))) (Fin.last k)) (i % (KS w b + 5)) 0 := by
  simp only [lB, List.getElem_ofFn, GenBraidZ.verts, GenBraidZ.compVerts]
  rw [BZ_perm]

/-- **The cut component is the old component, started at the arc of `Q`.** -/
theorem lB_rotate {T R : ℕ}
    (hT : T = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b) (hR : R = T + (KS w b + 5))
    (hRl5 : R + 5 = (lN w b).length) :
    (lB w b).rotate T = (lN w b)[R] :: (((lN w b).drop (R + 1) ++
      (lN w b).take (T - 2)) ++ [(lN w b)[T - 2]'(by omega),
        midS ((lN w b)[T - 2]'(by omega)) ((lN w b)[R]'(by omega))]) := by
  have hP := two_le_period w b
  have hKS := KS_eq w b
  obtain ⟨X, hX⟩ : ∃ X, X = (period (B1 w b).perm nLo - 2) * (KS w b + 5) := ⟨_, rfl⟩
  have hPX : (period (B1 w b).perm nLo - 1) * (KS w b + 5) = X + (KS w b + 5) := by
    rw [hX, ← add_one_mul]; congr 1; omega
  have hlen : (lB w b).length = T + 5 := by rw [lB_length, hPX, hT, ← hX]; ring
  rw [← hX] at hT
  have hRl : R < (lN w b).length := by omega
  -- the vertices before the kink agree
  have hF : ∀ i (h : i < T - 1), (lB w b)[i]'(by omega) = (lN w b)[i]'(by omega) := by
    intro i h
    have hdm := (Nat.div_add_mod' i (KS w b + 5)).symm
    have hr := Nat.mod_lt i (show 0 < KS w b + 5 by omega)
    have hq : i / (KS w b + 5) ≤ period (B1 w b).perm nLo - 2 := by
      by_contra hc
      have : (period (B1 w b).perm nLo - 2 + 1) * (KS w b + 5) ≤ i / (KS w b + 5) * (KS w b + 5) :=
        Nat.mul_le_mul_right _ (by omega)
      rw [add_one_mul, ← hX] at this
      omega
    rw [lB_get, lN_get_of_eq w b hdm hr, pow_nLo w b hq]
    refine (pt_old w b _ _ ?_).symm
    rcases lt_or_eq_of_le hq with hlt | heq
    · left
      have := (pow_ne_of_lt w b hlt).2
      rwa [pow_nLo w b hq] at this
    · right
      rw [heq, ← hX] at hdm
      omega
  -- the arc
  have hA : (lB w b).drop T = (lN w b).drop R := by
    apply List.ext_getElem
    · simp only [List.length_drop]; omega
    · intro i h1 h2
      simp only [List.length_drop] at h1 h2
      rw [List.getElem_drop, List.getElem_drop, lB_get]
      obtain ⟨hq, hr⟩ := divmod_of_eq (i := T + i) (q := period (B1 w b).perm nLo - 2)
        (r := KS w b + i) (M := KS w b + 5) (by rw [hT, hX]; ring) (by omega)
      rw [hq, hr, pow_last_qO]
      rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 1) (r := KS w b + i)
        (by
          have e : period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 := by omega
          rw [hR, hT, e, hX]; ring) (by omega), pow_period_sub_one]
      exact (pt_arcN w b (by omega)).symm
  -- the kink
  have hy2 : (lN w b)[T - 2]'(by omega) = (B1 w b).pt (qS w) (2 * w.length) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 2) (r := 2 * w.length)
      (by rw [hT, hX]; omega) (by omega), pow_period_sub_two]
  have hx : (lN w b)[R] = (B1 w b).pt nN (KS w b) 0 := by
    rw [lN_get_of_eq w b (q := period (B1 w b).perm nLo - 1) (r := KS w b)
      (by
        have e : period (B1 w b).perm nLo - 1 = (period (B1 w b).perm nLo - 2) + 1 := by omega
        rw [hR, hT, e, hX]; ring) (by omega), pow_period_sub_one]
  have hM : (lB w b)[T - 1]'(by omega) =
      midS ((lN w b)[T - 2]'(by omega)) ((lN w b)[R]'(by omega)) := by
    rw [hy2, hx, midS_eq, lB_get]
    obtain ⟨hq, hr⟩ := divmod_of_eq (i := T - 1) (q := period (B1 w b).perm nLo - 2)
      (r := 2 * w.length + 1) (M := KS w b + 5) (by rw [hT]; omega) (by omega)
    rw [hq, hr, pow_last_qO]
  have hTk : (lB w b).take T = (lN w b).take (T - 2) ++ [(lN w b)[T - 2]'(by omega),
      midS ((lN w b)[T - 2]'(by omega)) ((lN w b)[R]'(by omega))] := by
    rw [take_split_two (lB w b) (by omega) (by omega), hM, hF (T - 2) (by omega)]
    congr 1
    apply List.ext_getElem
    · simp only [List.length_take]; omega
    · intro i h1 h2
      simp only [List.length_take] at h1 h2
      rw [List.getElem_take, List.getElem_take]
      exact hF i (by omega)
  rw [List.rotate_eq_drop_append_take (by omega), hA, hTk,
    List.drop_eq_getElem_cons hRl]
  simp only [List.cons_append, List.append_assoc]

end Crossing

/-! ## Matching the components -/

section Relabel

open PolygonalLink

lemma sameCycle_nLo_of {p : Fin (k + 1)} (h : (endPerm w).SameCycle p (Fin.last k)) :
    (B1 w b).perm.SameCycle (Fin.castSucc p) nLo := by
  have hP := two_le_period w b
  obtain ⟨j, -, hj⟩ := h.symm.exists_pow_eq'
  rw [← GenBraidZ.pow_mod_period] at hj
  have hlt := Nat.mod_lt j (period_pos (endPerm w) (Fin.last k))
  rw [period_last w b] at hlt
  have e := pow_nLo w b (q := j % period (endPerm w) (Fin.last k)) (by
    rw [period_last w b]; omega)
  rw [hj] at e
  rw [← e]
  exact (Equiv.Perm.sameCycle_pow_right.2 (Equiv.Perm.SameCycle.refl _ _)).symm

lemma not_sameCycle_nLo_of {p : Fin (k + 1)} (h : ¬ (endPerm w).SameCycle p (Fin.last k)) :
    ¬ (B1 w b).perm.SameCycle (Fin.castSucc p) nLo := by
  intro hc
  obtain ⟨j, -, hj⟩ := hc.exists_pow_eq'
  rw [pow_castSucc_of_not w b h] at hj
  exact h (sameCycle_last_of_eq w (Fin.castSucc_injective _ hj))

lemma sameCycle_castSucc {u v : Fin (k + 1)} (h : (endPerm w).SameCycle u v) :
    (B1 w b).perm.SameCycle (Fin.castSucc u) (Fin.castSucc v) := by
  by_cases hu : (endPerm w).SameCycle u (Fin.last k)
  · exact (sameCycle_nLo_of w b hu).trans (sameCycle_nLo_of w b (h.symm.trans hu)).symm
  · obtain ⟨j, -, hj⟩ := h.exists_pow_eq'
    rw [← hj, ← pow_castSucc_of_not w b hu]
    exact Equiv.Perm.sameCycle_pow_right.2 (Equiv.Perm.SameCycle.refl _ _)

lemma sameCycle_of_castSucc {u v : Fin (k + 1)}
    (h : (B1 w b).perm.SameCycle (Fin.castSucc u) (Fin.castSucc v)) :
    (endPerm w).SameCycle u v := by
  by_cases hu : (endPerm w).SameCycle u (Fin.last k)
  · have hv : (endPerm w).SameCycle v (Fin.last k) := by
      by_contra hv
      exact not_sameCycle_nLo_of w b hv (h.symm.trans (sameCycle_nLo_of w b hu))
    exact hu.trans hv.symm
  · obtain ⟨j, -, hj⟩ := h.exists_pow_eq'
    rw [pow_castSucc_of_not w b hu] at hj
    rw [← Fin.castSucc_injective _ hj]
    exact Equiv.Perm.sameCycle_pow_right.2 (Equiv.Perm.SameCycle.refl _ _)

lemma sameCycle_BZ (x y : Fin (k + 1)) :
    (BZ w b).perm.SameCycle x y ↔ (endPerm w).SameCycle x y := by rw [BZ_perm]

/-- **The component of the stabilised closure for a component of the old closure.** -/
noncomputable def φS (a : Fin (reps (BZ w b).perm).card) : Fin (reps (B1 w b).perm).card :=
  (exists_rep (B1 w b).perm (Fin.castSucc (repOf (BZ w b).perm a))).choose

lemma φS_spec (a : Fin (reps (BZ w b).perm).card) :
    (B1 w b).perm.SameCycle (repOf (B1 w b).perm (φS w b a)) (Fin.castSucc (repOf (BZ w b).perm a)) :=
  (exists_rep (B1 w b).perm (Fin.castSucc (repOf (BZ w b).perm a))).choose_spec

lemma φS_bijective : Function.Bijective (φS w b) := by
  constructor
  · intro a a' h
    apply rep_eq_of_sameCycle (BZ w b).perm
    rw [sameCycle_BZ]
    apply sameCycle_of_castSucc w b
    have h2 := φS_spec w b a'
    rw [← h] at h2
    exact (φS_spec w b a).symm.trans h2
  · intro c
    obtain ⟨p, hp⟩ : ∃ p : Fin (k + 1),
        (B1 w b).perm.SameCycle (repOf (B1 w b).perm c) (Fin.castSucc p) := by
      by_cases hx : repOf (B1 w b).perm c = nN
      · refine ⟨Fin.last k, ?_⟩
        rw [hx]
        have := (Equiv.Perm.sameCycle_apply_right (f := (B1 w b).perm) (x := nN) (y := nN)).2
          (Equiv.Perm.SameCycle.refl _ _)
        rwa [B1_perm_nN] at this
      · exact ⟨(repOf (B1 w b).perm c).castPred hx, by
          rw [Fin.castSucc_castPred]⟩
    obtain ⟨a, ha⟩ := exists_rep (BZ w b).perm p
    refine ⟨a, rep_eq_of_sameCycle (B1 w b).perm ?_⟩
    have h3 := sameCycle_castSucc w b (u := repOf (BZ w b).perm a) (v := p) ((sameCycle_BZ w b _ _).1 ha)
    exact ((φS_spec w b a).trans h3).trans hp.symm

lemma φS_eq_mS_iff (a : Fin (reps (BZ w b).perm).card) :
    φS w b a = mS w b ↔ (endPerm w).SameCycle (repOf (BZ w b).perm a) (Fin.last k) := by
  constructor
  · intro h
    by_contra hn
    apply not_sameCycle_nLo_of w b hn
    have h1 := φS_spec w b a
    rw [h] at h1
    exact h1.symm.trans (mS_spec w b)
  · intro h
    apply rep_eq_of_sameCycle (B1 w b).perm
    exact ((φS_spec w b a).trans (sameCycle_nLo_of w b h)).trans (mS_spec w b).symm

lemma BZ_distinct : (BZ w b).Distinct :=
  GenBraid.distinct_toZ _ (castK_distinct _ (BOst_distinct w))

/-- **The stabilised closure is Δ-equivalent to the closure of the old braid.** -/
theorem deltaEquiv_LS_BZ :
    DeltaEquiv (LS w b) ((BZ w b).genClosure (BZ_distinct w b)) := by
  have hP := two_le_period w b
  obtain ⟨X, hX⟩ : ∃ X, X = (period (B1 w b).perm nLo - 2) * (KS w b + 5) := ⟨_, rfl⟩
  have hlen : (lN w b).length = X + 2 * (KS w b + 5) := by
    rw [lN_length, hX]
    have e : period (B1 w b).perm nLo = (period (B1 w b).perm nLo - 2) + 2 := by omega
    conv_lhs => rw [e]
    ring
  have hT : X + KS w b = (period (B1 w b).perm nLo - 2) * (KS w b + 5) + KS w b := by rw [hX]
  have hR : X + KS w b + (KS w b + 5) = (X + KS w b) + (KS w b + 5) := rfl
  have hRl5 : X + KS w b + (KS w b + 5) + 5 = (lN w b).length := by rw [hlen]; ring
  obtain ⟨L', hd, hk, hc⟩ := reaches_cut w b hT hR hRl5
  have hrot := lB_rotate w b hT hR hRl5
  refine Relation.EqvGen.trans _ _ _ hd (Relation.EqvGen.symm _ _ ?_)
  have key : ∀ a : Fin (reps (BZ w b).perm).card, ∃ r : ℕ,
      L'.comp (Fin.cast hk (φS w b a)) =
        (((BZ w b).genClosure (BZ_distinct w b)).comp a).rotateBy r := by
    intro a
    erw [hc]; rw [GenBraidZ.genClosure_comp, GenBraidZ.comp, polyOf_eq_ofList]
    by_cases h : (endPerm w).SameCycle (repOf (BZ w b).perm a) (Fin.last k)
    · erw [(φS_eq_mS_iff w b a).2 h, Function.update_self]
      obtain ⟨s, -, hs⟩ := ((sameCycle_BZ w b _ _).2 h).exists_pow_eq'
      refine ⟨s * (KS w b + 5) + (X + KS w b), ?_⟩
      rw [Polygon.ofList_rotateBy]
      refine Polygon.ofList_congr _ ?_
      rw [← List.rotate_rotate, GenBraidZ.ofFn_verts_rotate, hs]
      exact hrot.symm
    · have hne : φS w b a ≠ mS w b := fun e => h ((φS_eq_mS_iff w b a).1 e)
      erw [Function.update_of_ne hne]
      obtain ⟨s, -, hs⟩ := (φS_spec w b a).symm.exists_pow_eq'
      refine ⟨s * (KS w b + 5), ?_⟩
      rw [Polygon.ofList_rotateBy]
      show (B1 w b).comp (B1 w b).perm (repOf (B1 w b).perm (φS w b a)) = _
      rw [GenBraidZ.comp, polyOf_eq_ofList]
      refine Polygon.ofList_congr _ ?_
      rw [← ofFn_old w b h, GenBraidZ.ofFn_verts_rotate, hs]
  choose r hr using key
  exact Relation.EqvGen.rel _ _ (Move.relabel _ L'
    ((Equiv.ofBijective _ (φS_bijective w b)).trans (finCongr hk)) r (fun a => hr a))

/-- **Markov stabilisation (S3f)**: the closure of `w σ_k^{±1}` is Δ-equivalent to the closure
of `w`. -/
theorem deltaEquiv_closureLink_stabW :
    DeltaEquiv (closureLink (stabW w b)) (closureLink w) := by
  have h1 := closureLink_stab_lift w b
  have h2 := deltaEquiv_LS_BZ w b
  have h3 := deltaEquiv_stutter_all (geomBraid w) (geomBraid_distinct w) (2 * w.length) le_rfl 2
    (BOst w) (BOst_distinct w) (fun _ _ => rfl) rfl
  have e1 : (BZ w b).genClosure (BZ_distinct w b) = (BOst w).genClosure (BOst_distinct w) :=
    (genClosure_toZ _ _).trans (genClosure_castK _ _ _)
  rw [e1] at h2
  rw [closureLink_eq_genClosure w]
  exact Relation.EqvGen.trans _ _ _ h1 (Relation.EqvGen.trans _ _ _ h2 (Relation.EqvGen.symm _ _ h3))

end Relabel

end GenBraid

end QOU.MathlibExt.PL
