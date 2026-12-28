import QOU.MathlibExt.BringGenus.WeierstrassValues

/-! # The 60 Weierstrass points of Bring's curve

`IsBring.weierstrass_points`: let `F` be the function field of Bring's curve over an algebraically
closed field `k` in which `30 ≠ 0`. A point of the curve is a normalised discrete valuation of `F`
that is trivial on `k`. It is a Weierstrass point exactly when its coordinates are a permutation of
`[1 : 1 : α : β : γ]`, with `α, β, γ` the roots of `X³ + 2X² + 3X + 4`; each
of these permutations is the point of exactly one valuation; and there are exactly 60 Weierstrass
points.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 3.3.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

/-- The points of the curve with function field `F / k`: the normalised discrete valuations of `F`
that are trivial on `k` (with the value `0` at `0`, which carries no information). -/
def curvePoints (k F : Type*) [CommRing k] [IsDomain k] [Field F] [Algebra k F] : Set (F → ℤ) :=
  {ν | IsNormVal ν ∧ ν 0 = 0 ∧ ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0}

/-- `ν` is a **Weierstrass point** of a curve of genus `g`: some nonconstant function has its only
pole at `ν`, of order at most `g`. -/
def IsWeierstrassPoint (k : Type*) {F : Type*} [Field k] [Field F] [Algebra k F] (g : ℕ)
    (ν : F → ℤ) : Prop :=
  ∃ f : F, f ∉ Set.range (algebraMap k F) ∧ -(g : ℤ) ≤ ν f ∧
    ∀ ν' ∈ curvePoints k F, ν' ≠ ν → 0 ≤ ν' f

section model

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem pord_zero (p : Place (chart₁ k F) (chart₂ k F)) : pord p (0 : F) = 0 := by
  rcases p with v | v <;>
    exact (congrArg _ (FractionalIdeal.spanSingleton_zero)).trans (FractionalIdeal.count_zero F v)

theorem pord_mem_curvePoints (p : Place (chart₁ k F) (chart₂ k F)) :
    (pord p : F → ℤ) ∈ curvePoints k F :=
  ⟨isNormVal_pord p, pord_zero p, pord_const' p⟩

/-- The points of the curve are the places. -/
theorem mem_curvePoints_iff {ν : F → ℤ} :
    ν ∈ curvePoints k F ↔ ∃ p : Place (chart₁ k F) (chart₂ k F), ν = pord p := by
  refine ⟨fun ⟨h, h0, hk⟩ => ?_, fun ⟨p, hp⟩ => hp ▸ pord_mem_curvePoints p⟩
  obtain ⟨p, hp⟩ := exists_place_eq (k := k) h hk
  refine ⟨p, funext fun x => ?_⟩
  by_cases hx : x = 0
  · rw [hx, h0, pord_zero]
  · exact hp x hx

/-- The definition by Riemann–Roch spaces and the definition by functions agree. -/
theorem isWeierstrass_iff (hcl : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (hinj : Function.Injective (pord : Place (chart₁ k F) (chart₂ k F) → F → ℤ))
    (p : Place (chart₁ k F) (chart₂ k F)) :
    IsWeierstrass k F p ↔ IsWeierstrassPoint k (genus k F) (pord p : F → ℤ) := by
  have hmem : ∀ f : F, f ≠ 0 → (f ∈ L k F (pointDiv k F p (genus k F)) ↔
      -(genus k F : ℤ) ≤ pord p f ∧ ∀ ν' ∈ curvePoints k F, ν' ≠ pord p → 0 ≤ ν' f) := by
    intro f hf
    rw [mem_L_iff_pord hf]
    constructor
    · intro h
      refine ⟨by simpa [pointDiv, dcoeff_divEquiv] using h p, fun ν' hν' hne => ?_⟩
      obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν'
      have hq : q ≠ p := fun e => hne (by rw [e])
      have := h q
      rwa [pointDiv, dcoeff_divEquiv, Finsupp.single_eq_of_ne hq, neg_zero] at this
    · rintro ⟨h1, h2⟩ q
      rw [pointDiv, dcoeff_divEquiv]
      by_cases hq : q = p
      · rw [hq, Finsupp.single_eq_same]; exact h1
      · rw [Finsupp.single_eq_of_ne hq, neg_zero]
        exact h2 _ (pord_mem_curvePoints q) (hinj.ne hq)
  haveI : FiniteDimensional k (L k F (pointDiv k F p (genus k F))) := (riemann k F _).1
  have h1 : (1 : F) ∈ L k F (pointDiv k F p (genus k F)) := by
    refine (hmem 1 one_ne_zero).2 ⟨?_, fun ν' hν' _ => ?_⟩
    · have := pord_const' p (1 : k) one_ne_zero
      rw [map_one] at this
      rw [this]; omega
    · have := hν'.2.2 1 one_ne_zero
      rw [map_one] at this
      rw [this]
  have hne : (⟨1, h1⟩ : L k F (pointDiv k F p (genus k F))) ≠ 0 := fun h =>
    one_ne_zero (congrArg Subtype.val h)
  haveI : Nontrivial (L k F (pointDiv k F p (genus k F))) := ⟨_, _, hne⟩
  have hpos : 0 < Module.finrank k (L k F (pointDiv k F p (genus k F))) := Module.finrank_pos
  have hone := finrank_eq_one_iff_of_nonzero' (K := k) _ hne
  constructor
  · intro hw
    have hn : ¬ Module.finrank k (L k F (pointDiv k F p (genus k F))) = 1 := fun h => by
      rw [IsWeierstrass] at hw; omega
    rw [hone] at hn
    push_neg at hn
    obtain ⟨⟨f, hf⟩, hfc⟩ := hn
    have hr : f ∉ Set.range (algebraMap k F) := by
      rintro ⟨c, rfl⟩
      exact hfc c (Subtype.ext (by
        change c • (1 : F) = _; rw [Algebra.smul_def, mul_one]))
    have hf0 : f ≠ 0 := fun h => hr ⟨0, by rw [h, map_zero]⟩
    exact ⟨f, hr, ((hmem f hf0).1 hf).1, ((hmem f hf0).1 hf).2⟩
  · rintro ⟨f, hr, h2, h3⟩
    have hf0 : f ≠ 0 := fun h => hr ⟨0, by rw [h, map_zero]⟩
    have hf := (hmem f hf0).2 ⟨h2, h3⟩
    have hn : ¬ Module.finrank k (L k F (pointDiv k F p (genus k F))) = 1 := fun h => by
      obtain ⟨c, hc⟩ := hone.1 h ⟨f, hf⟩
      refine hr ⟨c, ?_⟩
      have := congrArg Subtype.val hc
      change c • (1 : F) = f at this
      rwa [Algebra.smul_def, mul_one] at this
    rw [IsWeierstrass]; omega

variable [IsAlgClosed k] {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
  (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) (hg : genus k F = 4)
  {l : F} (hl : l ≠ 0) {z : Fin 5 → F}
  (hz : ∀ i, z i = l * bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t i)

include hm hζ h30 hl hz in
/-- A point with two equal coordinates is the point of exactly one place. -/
theorem existsUnique_place {P : Fin 5 → k} (hB : OnBring P) (hP : P ≠ 0)
    (hij : ∃ i j, i ≠ j ∧ P i = P j) :
    ∃! p : Place (chart₁ k F) (chart₂ k F), HasPoint (pord p) z P := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  obtain ⟨hx, -, -, ht⟩ := hm.ne_zero h2
  obtain ⟨c, b, d, hc0, hc1, hc2, hb0, hd, hb, hPd, hv⟩ := point_data hζ h30 hB hP hij
  obtain ⟨v, -, h1, h3, huniq⟩ := place_of_point hm hζ h2 h5 hc0 hc1 hc2 hb
  refine ⟨Sum.inl v, ?_, fun q hq => ?_⟩
  · have hν := isNormVal_pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F))
    exact (hasPoint_of_values hν (pord_const' _) hl hz (.inr h1.ge) h3).smul hν hd hPd
      (pord_const' _)
  · obtain ⟨h4, h6⟩ := values_of_hasPoint (isNormVal_pord q) (pord_const' q) hl hz (cyclo_five hζ)
      h5 hx ht hq hb0 hd hv
    exact huniq q h4 h6

include hm hζ h30 hg hl hz in
/-- The Weierstrass points are the places of the points with two equal coordinates. -/
theorem weierstrass_iff_point {α β γ : k} (hR : IsRoots 1 α β γ)
    (p : Place (chart₁ k F) (chart₂ k F)) : IsWeierstrass k F p ↔
      ∃ τ : Equiv.Perm (Fin 5), HasPoint (pord p) z fun i => doublePoint 1 α β γ (τ i) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have hs := cyclo_five hζ
  have hν := isNormVal_pord p
  have hk := pord_const' (k := k) (F := F) p
  have hp := placeDeg_eq_one p
  obtain ⟨hx, -, -, ht⟩ := hm.ne_zero h2
  constructor
  · intro hw
    obtain ⟨c, b, hc, hb, hrel, hij⟩ := exists_values_of_weierstrass hm hζ h30 hg hp hw
    have hP0 : bl ζ (eig c b) ≠ 0 := fun h0 => by
      have := sum_cf hs (eig c b) 0
      rw [h0] at this
      simp only [Pi.zero_apply, mul_zero, Finset.sum_const_zero] at this
      exact mul_ne_zero h5 (one_ne_zero : eig c b 0 ≠ 0) this.symm
    have hB : OnBring (bl ζ (eig c b)) := onBring_model hs hrel
    obtain ⟨d, τ, hd, hτ⟩ := ((hyperflexes h30 hR).1 _ hP0 hB).1
      ((isHyperflex_iff h30 hP0 hB).2 hij)
    refine ⟨τ⁻¹, (hasPoint_of_values hν hk hl hz hc hb).smul hν (inv_ne_zero hd) (fun i => ?_) hk⟩
    have := hτ (τ⁻¹ i)
    rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
    rw [this, inv_mul_cancel_left₀ hd]
    rfl
  · rintro ⟨τ, hτ⟩
    have hB := (hyperflexes h30 hR).2.1 τ
    have hP : (fun i => doublePoint 1 α β γ (τ i)) ≠ 0 := fun h0 => by
      have := congrFun h0 (τ⁻¹ 0)
      simp [doublePoint] at this
    have hij : ∃ i j, i ≠ j ∧ doublePoint 1 α β γ (τ i) = doublePoint 1 α β γ (τ j) :=
      ⟨τ⁻¹ 0, τ⁻¹ 1, fun h => by simpa using τ⁻¹.injective h, by simp [doublePoint]⟩
    obtain ⟨c, b, d, hc0, hc1, hc2, hb0, hd, hb, hPd, hv⟩ := point_data hζ h30 hB hP hij
    obtain ⟨h4, h6⟩ := values_of_hasPoint hν hk hl hz hs h5 hx ht hτ hb0 hd hv
    refine (weierstrass_generic hm hζ h30 hg hp hc0 hc1 hc2 hb h4 h6).2 ?_
    obtain ⟨i, j, hne, h⟩ := hij
    refine ⟨i, j, hne, mul_left_cancel₀ hd ?_⟩
    rw [← hPd, ← hPd]
    exact h

end model

/-- Two families that identify the same indices have equally many values. -/
theorem ncard_range_eq {ι A B : Type*} {f : ι → A} {g : ι → B} (h : ∀ i j, f i = f j ↔ g i = g j) :
    (Set.range f).ncard = (Set.range g).ncard := by
  have e : Setoid.ker f = Setoid.ker g := Setoid.ext fun i j => h i j
  rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq,
    ← Nat.card_congr (Setoid.quotientKerEquivRange f),
    ← Nat.card_congr (Setoid.quotientKerEquivRange g), e]

/-- **The Weierstrass points of Bring's curve** (Braden and Disney-Hogg, Proposition 3.3). -/
theorem IsBring.weierstrass_points {k : Type*} [Field k] [IsAlgClosed k] {F : Type*} [Field F]
    [Algebra k F] {z : Fin 5 → F} (h : IsBring k z) (h30 : (30 : k) ≠ 0) {α β γ : k}
    (hR : IsRoots 1 α β γ) :
    (∀ ν ∈ curvePoints k F, IsWeierstrassPoint k 4 ν ↔
      ∃ τ : Equiv.Perm (Fin 5), HasPoint ν z fun i => doublePoint 1 α β γ (τ i)) ∧
    (∀ τ : Equiv.Perm (Fin 5), ∃! ν : F → ℤ, ν ∈ curvePoints k F ∧
      HasPoint ν z fun i => doublePoint 1 α β γ (τ i)) ∧
    {ν ∈ curvePoints k F | IsWeierstrassPoint k 4 ν}.ncard = 60 := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : k, IsPrimitiveRoot ζ 5 := by
    obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (cyclotomic 5 k)
      (by rw [degree_cyclotomic]; decide)
    exact ⟨ζ, isRoot_cyclotomic_iff.1 hr⟩
  have hcl := h.closed' h2 h5
  obtain ⟨x, t, hm, hr⟩ := h.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨l, hl, hz⟩ : ∃ l : F, l ≠ 0 ∧
      ∀ i, z i = l * bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t i := by
    obtain ⟨i, j, hij⟩ := h.trans
    have hj : z j ≠ 0 := fun h0 => hij (by rw [h0, div_zero]; exact isAlgebraic_zero)
    have hi : z i ≠ 0 := fun h0 => hij (by rw [h0, zero_div]; exact isAlgebraic_zero)
    have hj' : bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t j ≠ 0 := fun h0 => by
      have := hr i j
      rw [h0, div_zero] at this
      exact div_ne_zero hi hj this
    refine ⟨z j / bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t j, div_ne_zero hj hj',
      fun a => ?_⟩
    have := hr a j
    rw [div_eq_div_iff hj hj'] at this
    rw [div_mul_eq_mul_div, eq_div_iff hj']
    linear_combination this
  have hinj : Function.Injective (pord : Place (chart₁ k F) (chart₂ k F) → F → ℤ) :=
      fun p q e => place_unique fun x _ => congrFun e x
  have hW : ∀ ν ∈ curvePoints k F, IsWeierstrassPoint k 4 ν ↔
      ∃ τ : Equiv.Perm (Fin 5), HasPoint ν z fun i => doublePoint 1 α β γ (τ i) := by
    intro ν hν
    obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 hν
    rw [← hg, ← isWeierstrass_iff hcl hinj p]
    exact weierstrass_iff_point hm hζ h30 hg hl hz hR p
  have hP0 : ∀ τ : Equiv.Perm (Fin 5), (fun i => doublePoint 1 α β γ (τ i)) ≠ 0 := fun τ h0 => by
    have := congrFun h0 (τ⁻¹ 0)
    simp [doublePoint] at this
  have hU : ∀ τ : Equiv.Perm (Fin 5), ∃! ν : F → ℤ, ν ∈ curvePoints k F ∧
      HasPoint ν z fun i => doublePoint 1 α β γ (τ i) := by
    intro τ
    obtain ⟨p, hp, hu⟩ := existsUnique_place hm hζ h30 hl hz ((hyperflexes h30 hR).2.1 τ) (hP0 τ)
      ⟨τ⁻¹ 0, τ⁻¹ 1, fun h => by simpa using τ⁻¹.injective h, by simp [doublePoint]⟩
    refine ⟨pord p, ⟨pord_mem_curvePoints p, hp⟩, ?_⟩
    rintro ν ⟨hν, hq⟩
    obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν
    rw [hu q hq]
  refine ⟨hW, hU, ?_⟩
  obtain ⟨g', hg'⟩ := fin_choice fun j => hU ((Fintype.equivFin (Equiv.Perm (Fin 5))).symm j)
  let g : Equiv.Perm (Fin 5) → F → ℤ := fun τ => g' (Fintype.equivFin _ τ)
  have hgU : ∀ τ, (g τ ∈ curvePoints k F ∧
      HasPoint (g τ) z fun i => doublePoint 1 α β γ (τ i)) ∧ ∀ ν, (ν ∈ curvePoints k F ∧
        HasPoint ν z fun i => doublePoint 1 α β γ (τ i)) → ν = g τ := fun τ => by
    have := hg' (Fintype.equivFin _ τ)
    rwa [Equiv.symm_apply_apply] at this
  have hg1 := fun τ => (hgU τ).1
  have hg2 := fun τ => (hgU τ).2
  have hT : {ν ∈ curvePoints k F | IsWeierstrassPoint k 4 ν} = Set.range g := by
    ext ν
    constructor
    · rintro ⟨hν, hw⟩
      obtain ⟨τ, hτ⟩ := (hW ν hν).1 hw
      exact ⟨τ, (hg2 τ ν ⟨hν, hτ⟩).symm⟩
    · rintro ⟨τ, rfl⟩
      exact ⟨(hg1 τ).1, (hW _ (hg1 τ).1).2 ⟨τ, (hg1 τ).2⟩⟩
  rw [hT, ← (hyperflexes h30 hR).2.2.1]
  refine ncard_range_eq fun τ τ' => ⟨fun e => ?_, fun e => ?_⟩
  · have h1 := hg1 τ
    have h3 := (hg1 τ').2
    rw [← e] at h3
    obtain ⟨c, -, hc⟩ := HasPoint.unique h1.1.1 h1.1.2.2 h1.2 h3 (hP0 τ) (hP0 τ')
    have hc1 := (hyperflexes h30 hR).2.2.2 c τ τ' hc
    funext i
    have := hc i
    rw [hc1, one_mul] at this
    exact this.symm
  · refine (hg2 τ' (g τ) ⟨(hg1 τ).1, ?_⟩)
    have := (hg1 τ).2
    rw [show (fun i => doublePoint 1 α β γ (τ i)) = fun i => doublePoint 1 α β γ (τ' i) from e]
      at this
    exact this

end RiemannRoch
