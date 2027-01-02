import QOU.Transcendental.PillowSolid.Inversion
import QOU.Transcendental.SimplexGluing.PillowCompact
import QOU.Transcendental.SimplexGluing.PillowTopology

/-!
# The bridge space is space with a point at infinity, with explicit coordinates

The product of the pillowcase with `[0, 1]`, with the curves of one slope collapsed at each end, is space with a point at infinity. The level `t` is the
boundary of a flat pillow. For `t = 0` it is a segment, for `(L + 1) t` between `1` and `L` it is the boundary of the pillow with half widths `(L + 1) t`,
and then the pillows get longer in one direction until for `t = 1` they are a segment through infinity.

* `bridge_space`: the homeomorphism, for the slopes `(0, 1)` at the start and `(0, 1)` or `(1, 0)` at the end.

Archimedean step: T3 `bridge_space`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- Exchange the first two coordinates. -/
def swapSpace (X : Fin 3 → ℝ) : Fin 3 → ℝ := ![X 1, X 0, X 2]

/-- The pillows near the end `t = 1`, before the inversion. -/
noncomputable def endMap (c : Bool) (s : ℝ) (z : Pillowcase ℝ) : Fin 3 → ℝ :=
  if c then swapSpace (solidMap (s / (2 - s) ^ 2) (1 / (2 - s)) (pillowSwap z)) else solidMap (s / (2 - s) ^ 2) (1 / (2 - s)) z

/-- **The coordinates of the bridge space.** -/
noncomputable def bridgeSpace (L : ℝ) (c : Bool) (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)) : OnePoint (Fin 3 → ℝ) :=
  if (L + 1) * x.1.2 ≤ L then
    ((solidMap ((L + 1) * x.1.2) (max ((L + 1) * x.1.2) ((1 + (L + 1) * x.1.2) / 2)) x.1.1 : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ))
  else invPoint L (endMap c ((L + 1) * (1 - x.1.2)) x.1.1)

/-- **The bridge space is space with a point at infinity.** -/
theorem bridge_space {L : ℝ} (hL : 1 ≤ L) (c : Bool) {k : ℤ × ℤ} (hk : k = if c then (1, 0) else (0, 1)) :
    ∃ e : Bridge ℝ 0 1 k.1 k.2 ≃ₜ OnePoint (Fin 3 → ℝ), ∀ x, e (Quotient.mk _ x) = bridgeSpace L c x := by
  have L0 : 0 < L := by linarith
  obtain ⟨cc, -, -, -, -, s10, sw, -⟩ := pillowCoord_props
  obtain ⟨cI, iI, I1, I2, I3, I4, cN, -, Ns⟩ := invPoint_props L0
  have csw : Continuous pillowSwap := continuous_quot_lift _ (pillow_topology.1.comp continuous_swap)
  have ss : ∀ z, pillowSwap (pillowSwap z) = z := by rintro ⟨x⟩; rfl
  have SS : ∀ X, swapSpace (swapSpace X) = X := fun X => by funext i; fin_cases i <;> rfl
  have cS : Continuous swapSpace := by
    refine continuous_pi fun i => ?_
    fin_cases i
    exacts [continuous_apply 1, continuous_apply 0, continuous_apply 2]
  have NS : ∀ X, solidNorm (swapSpace X) = solidNorm X := fun X => max_comm _ _
  -- the pillows inside
  obtain ⟨A1, A2, A3⟩ := solid_levels (a := fun s => s) (b := fun s => max s ((1 + s) / 2)) L0 rfl (by norm_num) continuousOn_id
    (by fun_prop) (fun s _ s' _ h => h) (fun s _ s' _ h => max_lt_max h (by linarith)) (max_eq_left (by linarith)).symm
  -- the pillows outside, before the inversion
  have B : (∀ z z' : Pillowcase ℝ, ∀ s ∈ Icc (0 : ℝ) 1, ∀ s' ∈ Icc (0 : ℝ) 1, solidMap (s / (2 - s) ^ 2) (1 / (2 - s)) z =
      solidMap (s' / (2 - s') ^ 2) (1 / (2 - s')) z' ↔ s = s' ∧ (z = z' ∨ s = 0 ∧ Pillowcase.slopeSetoid ℝ 0 1 z z')) ∧
      (∀ z, ∀ s ∈ Icc (0 : ℝ) 1, solidNorm (solidMap (s / (2 - s) ^ 2) (1 / (2 - s)) z) ≤ 1 ∧
        (solidNorm (solidMap (s / (2 - s) ^ 2) (1 / (2 - s)) z) = 1 ↔ s = 1)) ∧
      ∀ X, solidNorm X ≤ 1 → ∃ z, ∃ s ∈ Icc (0 : ℝ) 1, solidMap (s / (2 - s) ^ 2) (1 / (2 - s)) z = X := by
    have p : ∀ {s : ℝ}, s ∈ Icc (0 : ℝ) 1 → 0 < 2 - s := fun h => by linarith [h.2]
    have := solid_levels (a := fun s => s / (2 - s) ^ 2) (b := fun s => 1 / (2 - s)) one_pos (by norm_num) (by norm_num)
      (continuousOn_id.div (by fun_prop) fun s h => (pow_pos (p h) 2).ne') (continuousOn_const.div (by fun_prop) fun s h => (p h).ne')
      (fun s h s' h' l => by
        have := p h
        have := p h'
        refine div_lt_div₀ l (pow_le_pow_left₀ this.le (by linarith) 2) (h.1.trans l.le) (pow_pos this 2))
      (fun s h s' h' l => one_div_lt_one_div_of_lt (p h') (by linarith)) (by norm_num)
    have e : (1 : ℝ) / (2 - 1) ^ 2 = 1 := by norm_num
    rw [e] at this
    exact this
  have C1 : ∀ z z' : Pillowcase ℝ, ∀ s ∈ Icc (0 : ℝ) 1, ∀ s' ∈ Icc (0 : ℝ) 1, endMap c s z = endMap c s' z' ↔
      s = s' ∧ (z = z' ∨ s = 0 ∧ Pillowcase.slopeSetoid ℝ k.1 k.2 z z') := by
    intro z z' s hs s' hs'
    cases c
    · subst hk; exact B.1 z z' s hs s' hs'
    · subst hk
      change swapSpace _ = swapSpace _ ↔ _
      rw [(Function.LeftInverse.injective SS).eq_iff, B.1 _ _ s hs s' hs', (Function.LeftInverse.injective ss).eq_iff]
      have : Pillowcase.slopeSetoid ℝ 0 1 (pillowSwap z) (pillowSwap z') ↔ Pillowcase.slopeSetoid ℝ 1 0 z z' := by
        constructor
        · rintro ⟨x, x', h, h', e⟩
          exact ⟨x.swap, x'.swap, by rw [← ss z, h]; rfl, by rw [← ss z', h']; rfl, by simpa using e⟩
        · rintro ⟨x, x', rfl, rfl, h⟩
          exact ⟨x.swap, x'.swap, rfl, rfl, by simpa using h⟩
      rw [this]
  have C2 : ∀ z, ∀ s ∈ Icc (0 : ℝ) 1, solidNorm (endMap c s z) ≤ 1 ∧ (solidNorm (endMap c s z) = 1 ↔ s = 1) := by
    intro z s hs
    cases c
    · exact B.2.1 z s hs
    · change solidNorm (swapSpace _) ≤ 1 ∧ (solidNorm (swapSpace _) = 1 ↔ _)
      rw [NS]; exact B.2.1 _ s hs
  have C3 : ∀ X, solidNorm X ≤ 1 → ∃ z, ∃ s ∈ Icc (0 : ℝ) 1, endMap c s z = X := by
    intro X hX
    cases c
    · exact B.2.2 X hX
    · obtain ⟨z, s, hs, h⟩ := B.2.2 (swapSpace X) (by rwa [NS])
      refine ⟨pillowSwap z, s, hs, ?_⟩
      change swapSpace (solidMap _ _ (pillowSwap (pillowSwap z))) = X
      rw [ss, h, SS]
  have C4 : ∀ z, L • endMap c 1 z = solidMap L L z := by
    intro z
    have e1 : (1 : ℝ) / (2 - 1) ^ 2 = 1 := by norm_num
    have e2 : (1 : ℝ) / (2 - 1) = 1 := by norm_num
    cases c
    · change L • solidMap _ _ z = _
      rw [e1, e2]
      funext i
      fin_cases i <;> simp [solidMap]
    · change L • swapSpace (solidMap _ _ (pillowSwap z)) = _
      rw [e1, e2]
      unfold solidMap
      rw [sw]
      funext i
      fin_cases i <;> simp [swapSpace]
  have ms : ∀ {a b : ℝ → ℝ} {U : Set (Pillowcase ℝ × ℝ)}, ContinuousOn a (Prod.snd '' U) → ContinuousOn b (Prod.snd '' U) →
      ContinuousOn (fun p : Pillowcase ℝ × ℝ => solidMap (a p.2) (b p.2) p.1) U := by
    intro a b U ha hb
    have a' := ha.comp continuousOn_snd (mapsTo_image _ U)
    have b' := hb.comp continuousOn_snd (mapsTo_image _ U)
    have c' : ContinuousOn (fun p : Pillowcase ℝ × ℝ => pillowCoord p.1) U := (cc.comp continuous_fst).continuousOn
    refine continuousOn_pi.2 fun i => ?_
    fin_cases i
    exacts [a'.mul c'.fst, b'.mul c'.snd.fst, a'.mul c'.snd.snd]
  -- the map is continuous
  have cF : Continuous (bridgeSpace L c) := by
    have ct : Continuous fun x : Under fun _ : Pillowcase ℝ => (1 : ℝ) => (L + 1) * x.1.2 :=
      continuous_const.mul (continuous_snd.comp continuous_subtype_val)
    refine continuous_if_le ct continuous_const ?_ ?_ fun x hx => ?_
    · refine OnePoint.continuous_coe.comp_continuousOn (Continuous.continuousOn ?_)
      have := ms (U := univ) (a := fun s => s) (b := fun s => max s ((1 + s) / 2)) (by fun_prop) (by fun_prop)
      exact (continuousOn_univ.1 this).comp ((continuous_fst.comp continuous_subtype_val).prodMk ct)
    · refine cI.comp_continuousOn ?_
      have ct' : Continuous fun x : Under fun _ : Pillowcase ℝ => (1 : ℝ) => (L + 1) * (1 - x.1.2) :=
        continuous_const.mul (continuous_const.sub (continuous_snd.comp continuous_subtype_val))
      have hb : ∀ x : Under fun _ : Pillowcase ℝ => (1 : ℝ), L ≤ (L + 1) * x.1.2 → (L + 1) * (1 - x.1.2) ≤ 1 := fun x h => by linarith
      have m := ms (U := {p | p.2 ≤ 1}) (a := fun s => s / (2 - s) ^ 2) (b := fun s => 1 / (2 - s))
        (continuousOn_id.div (by fun_prop) fun s ⟨p, h, e⟩ => by
          have : s ≤ 1 := e ▸ h
          exact (pow_pos (by linarith) 2).ne')
        (continuousOn_const.div (by fun_prop) fun s ⟨p, h, e⟩ => by
          have : s ≤ 1 := e ▸ h
          exact (by linarith : (0 : ℝ) < 2 - s).ne')
      cases c
      · exact m.comp ((continuous_fst.comp continuous_subtype_val).prodMk ct').continuousOn fun x hx => hb x hx
      · exact cS.comp_continuousOn (m.comp
          ((csw.comp (continuous_fst.comp continuous_subtype_val)).prodMk ct').continuousOn fun x hx => hb x hx)
    · have e : (L + 1) * (1 - x.1.2) = 1 := by linarith
      rw [hx, e, I1 _ ((C2 _ 1 ⟨zero_le_one, le_rfl⟩).2.2 rfl), C4, max_eq_left (by linarith)]
  have lev : ∀ x : Under fun _ : Pillowcase ℝ => (1 : ℝ), 0 ≤ (L + 1) * x.1.2 ∧ 0 ≤ (L + 1) * (1 - x.1.2) := fun x =>
    ⟨mul_nonneg (by linarith) x.2.1, mul_nonneg (by linarith) (sub_nonneg.2 x.2.2)⟩
  -- the fibres
  have fib : ∀ x y, bridgeSpace L c x = bridgeSpace L c y ↔ strandSetoid (R := ℝ) (fun _ => False) (Pillowcase.slopeSetoid ℝ 0 1)
      (Pillowcase.slopeSetoid ℝ k.1 k.2) x y := by
    intro x y
    have L1 : (0 : ℝ) < L + 1 := by linarith
    have mix : ∀ {x y : Under fun _ : Pillowcase ℝ => (1 : ℝ)}, (L + 1) * x.1.2 ≤ L → ¬(L + 1) * y.1.2 ≤ L → bridgeSpace L c x ≠ bridgeSpace L c y := by
      intro x y hx hy e
      rw [bridgeSpace, bridgeSpace, if_pos hx, if_neg hy] at e
      have hs : (L + 1) * (1 - y.1.2) ∈ Icc (0 : ℝ) 1 := ⟨(lev y).2, by linarith⟩
      obtain ⟨h1, h2⟩ := I2 _ _ (C2 _ _ hs).1 e.symm
      have := (C2 _ _ hs).2.1 (h2 (le_antisymm (A2 _ _ ⟨(lev x).1, hx⟩).1 h1))
      exact hy (by linarith)
    have triv : ∀ {B D : Setoid (Pillowcase ℝ)} {x : Under fun _ : Pillowcase ℝ => (1 : ℝ)}, ¬OnStrand (fun _ => False) B D x := by
      rintro B D x (h | ⟨-, _, h, -⟩ | ⟨-, _, h, -⟩) <;> exact h
    have pe : ∀ {x y : Under fun _ : Pillowcase ℝ => (1 : ℝ)}, x.1.1 = y.1.1 → x.1.2 = y.1.2 → x = y := fun h h' =>
      Subtype.ext (Prod.ext h h')
    constructor
    · intro e
      by_cases hx : (L + 1) * x.1.2 ≤ L <;> by_cases hy : (L + 1) * y.1.2 ≤ L
      · rw [bridgeSpace, bridgeSpace, if_pos hx, if_pos hy] at e
        obtain ⟨h1, h2⟩ := (A1 _ _ _ ⟨(lev x).1, hx⟩ _ ⟨(lev y).1, hy⟩).1 (OnePoint.coe_injective e)
        have h1 := mul_left_cancel₀ L1.ne' h1
        rcases h2 with h2 | ⟨h2, h3⟩
        · exact .inl (pe h2 h1)
        · have : x.1.2 = 0 := (mul_eq_zero.1 h2).resolve_left L1.ne'
          exact .inr (.inl ⟨h3, this, h1 ▸ this⟩)
      · exact absurd e (mix hx hy)
      · exact absurd e.symm (mix hy hx)
      · rw [bridgeSpace, bridgeSpace, if_neg hx, if_neg hy] at e
        obtain ⟨h1, h2⟩ := (C1 _ _ _ ⟨(lev x).2, by linarith⟩ _ ⟨(lev y).2, by linarith⟩).1 (iI e)
        have h1 : x.1.2 = y.1.2 := by linarith [mul_left_cancel₀ L1.ne' h1]
        rcases h2 with h2 | ⟨h2, h3⟩
        · exact .inl (pe h2 h1)
        · have : x.1.2 = 1 := by linarith [(mul_eq_zero.1 h2).resolve_left L1.ne']
          exact .inr (.inr (.inl ⟨h3, this, h1 ▸ this⟩))
    · rintro (rfl | ⟨h, hx, hy⟩ | ⟨h, hx, hy⟩ | ⟨h, -⟩)
      · rfl
      · rw [bridgeSpace, bridgeSpace, hx, hy, mul_zero, if_pos L0.le, if_pos L0.le]
        exact congrArg _ ((A1 _ _ 0 ⟨le_rfl, L0.le⟩ 0 ⟨le_rfl, L0.le⟩).2 ⟨rfl, .inr ⟨rfl, h⟩⟩)
      · rw [bridgeSpace, bridgeSpace, hx, hy, mul_one, if_neg (by linarith), if_neg (by linarith), sub_self, mul_zero]
        exact congrArg _ ((C1 _ _ 0 ⟨le_rfl, zero_le_one⟩ 0 ⟨le_rfl, zero_le_one⟩).2 ⟨rfl, .inr ⟨rfl, h⟩⟩)
      · exact absurd h triv
  have sur : Function.Surjective (bridgeSpace L c) := by
    have L1 : (0 : ℝ) < L + 1 := by linarith
    have out : ∀ Y, solidNorm Y ≤ 1 → ∃ x, bridgeSpace L c x = invPoint L Y := by
      intro Y hY
      obtain ⟨z, s, hs, h⟩ := C3 Y hY
      have hs' : s / (L + 1) ≤ 1 := (div_le_one L1).2 (by linarith [hs.2])
      have h0 : 0 ≤ s / (L + 1) := div_nonneg hs.1 L1.le
      have e1 : (L + 1) * (1 - s / (L + 1)) = L + 1 - s := by rw [mul_sub, mul_one, mul_div_cancel₀ _ L1.ne']
      have m0 : 0 ≤ 1 - s / (L + 1) := by linarith
      have m1 : 1 - s / (L + 1) ≤ 1 := by linarith
      refine ⟨⟨(z, 1 - s / (L + 1)), m0, m1⟩, ?_⟩
      unfold bridgeSpace
      dsimp only
      rw [sub_sub_cancel, mul_div_cancel₀ _ L1.ne', e1]
      split_ifs with h'
      · obtain rfl : s = 1 := le_antisymm hs.2 (by linarith)
        rw [add_sub_cancel_right, max_eq_left (by linarith), ← C4 z, h, I1]
        rw [← h]; exact (C2 z 1 hs).2.2 rfl
      · rw [h]
    intro X
    induction X using OnePoint.rec with
    | infty => 
      obtain ⟨x, hx⟩ := out 0 (by simp [solidNorm])
      exact ⟨x, hx.trans I4⟩
    | coe X =>
      rcases le_total (solidNorm X) L with h | h
      · obtain ⟨z, s, hs, h⟩ := A3 X h
        have e1 : (L + 1) * (s / (L + 1)) = s := mul_div_cancel₀ _ L1.ne'
        refine ⟨⟨(z, s / (L + 1)), div_nonneg hs.1 L1.le, (div_le_one L1).2 (by linarith [hs.2])⟩, ?_⟩
        unfold bridgeSpace
        dsimp only
        rw [e1, if_pos hs.2, h]
      · obtain ⟨Y, hY, e⟩ := I3 X h
        obtain ⟨x, hx⟩ := out Y hY
        exact ⟨x, hx.trans e⟩
  let F : Bridge ℝ 0 1 k.1 k.2 → OnePoint (Fin 3 → ℝ) := Quotient.lift (bridgeSpace L c) fun x y h => (fib x y).2 h
  have cF' : Continuous F := cF.quotient_lift _
  have bF : Function.Bijective F := by
    constructor
    · rintro ⟨x⟩ ⟨y⟩ h
      exact Quotient.sound ((fib x y).1 h)
    · intro X
      obtain ⟨x, hx⟩ := sur X
      exact ⟨Quotient.mk _ x, hx⟩
  haveI : CompactSpace (Under fun _ : Pillowcase ℝ => (1 : ℝ)) := by
    refine isCompact_iff_compactSpace.1 ?_
    have : IsCompact {x : Pillowcase ℝ × ℝ | 0 ≤ x.2 ∧ x.2 ≤ 1} := by
      have e : {x : Pillowcase ℝ × ℝ | 0 ≤ x.2 ∧ x.2 ≤ 1} = univ ×ˢ Icc (0 : ℝ) 1 := by ext x; simp
      rw [e]; exact isCompact_univ.prod isCompact_Icc
    exact this
  haveI : CompactSpace (Bridge ℝ 0 1 k.1 k.2) := inferInstanceAs (CompactSpace (Quotient _))
  exact ⟨(cF'.isClosedEmbedding bF.1).isEmbedding.toHomeomorphOfSurjective bF.2, fun x => rfl⟩

end QOU.Core.SimplexGluing
