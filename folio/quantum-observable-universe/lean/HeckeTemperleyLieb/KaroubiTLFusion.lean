import HeckeTemperleyLieb.TLRectCategory
import HeckeTemperleyLieb.KaroubiTLJW

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The fusion rule `p₁ ⊗ pₙ ≅ pₙ₊₁ ⊕ pₙ₋₁` across strand counts (milestone M5)

`KaroubiTLJW.lean` proves the fusion rule inside one algebra: in the Karoubi envelope of
`TL_{n+2}`, `ι(pₙ) ≅ pₙ₊₁ ⊞ sₙ` with `sₙ = δ⁻¹ ι(ι(pₙ₋₁)) e_{n+1}` (`fusionIso`). The summand
`sₙ` lives on `n + 2` strands, while `pₙ₋₁` lives on `n` strands, so `sₙ ≅ pₙ₋₁` can only be
stated in the rectangular category `TLCat K δ` (`TLRectCategory.lean`), where the cup
`n ⟶ n + 2` and the cap `n + 2 ⟶ n` are morphisms. This file proves it.

## Main statements

Write `n = m + 1` (the case `n = 0` has no `pₙ₋₁`).

* `kar n : Karoubi (SingleObj (TLFin K δ n)) ⥤ Karoubi (TLCat K δ)`: the functor induced by the
  algebra map `toEnd : TL_{n+1} → End(n + 1)`. It carries the one-algebra results of
  `KaroubiTLJW` into the rectangular category.
* `capIsoJW δ m hg : (kar (m+2)).obj (capObj δ (m+1) hg) ≅ (kar m).obj (jwObj δ m _)`: the
  summand `s_{m+1}` on `m + 3` strands is isomorphic to `p_m` on `m + 1` strands. The maps are
  `f = p_m ≫ cup` and `g = δ⁻¹ (cap ≫ p_m)`; the proof uses only `cup ≫ cap = δ`, the formula
  `s = δ⁻¹ (cap ≫ cup ≫ ι²(p_m))` (`cap_eq_succ`, `capH_cupH`), and naturality of the cup and
  the cap with respect to `TL_{m+1}` acting on the first `m + 1` strands.
* `fusionIsoRect δ m hg : ι(p_{m+1}) ≅ p_{m+2} ⊞ p_m` in `Karoubi (TLCat K δ)`, with
  `ι(p_{m+1})` and `p_{m+2}` on `m + 3` strands and `p_m` on `m + 1` strands. This is the fusion
  rule `V₁ ⊗ Vₙ ≅ Vₙ₊₁ ⊕ Vₙ₋₁` in the form available without a monoidal structure: `ι(pₙ)` is
  `pₙ ⊗ p₁`, the projector with one extra free strand.
* Non-vacuity: at `δ = 5/2` over `ℚ` the hypotheses hold at every `m`.

Hypothesis: `[k]` a unit for `1 ≤ k ≤ m + 3`. Ring-first: `K` a commutative ring, `δ⁻¹` is
`Ring.inverse δ`, no field, no division.

## Not proved here

No monoidal structure on `TLCat` or on its Karoubi envelope (M4b), so `p₁ ⊗ pₙ` is represented
by `ι(pₙ)`, its explicit form. The bijectivity of `toEnd` (M4c) is not used and not proved.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.KaroubiTLFusion

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-! ## Transport from one algebra to the rectangular category -/

section Kar

variable (δ) in
/-- **The transport functor.** An idempotent of `TL_{n+1}` gives an idempotent endomorphism of
the object `n + 1` of `TLCat` through `toEnd`, and a morphism `q f p = f` of the one-object
Karoubi envelope gives one of `TLCat`'s Karoubi envelope. Functoriality is
`toEnd (g f) = toEnd f ≫ toEnd g`. -/
noncomputable def kar (n : ℕ) : Karoubi (SingleObj (TLFin K δ n)) ⥤ Karoubi (TLCat K δ) where
  obj P := ⟨obj δ (n + 1), (toEnd δ n P.p).asHom, by
    have h := P.idem
    rw [SingleObj.comp_as_mul] at h
    show (toEnd δ n P.p).asHom ≫ (toEnd δ n P.p).asHom = (toEnd δ n P.p).asHom
    rw [← toEnd_mul, h]⟩
  map {P Q} f := ⟨(toEnd δ n f.f).asHom, by
    have h := f.comm
    rw [SingleObj.comp_as_mul, SingleObj.comp_as_mul] at h
    show (toEnd δ n P.p).asHom ≫ (toEnd δ n f.f).asHom ≫ (toEnd δ n Q.p).asHom = (toEnd δ n f.f).asHom
    rw [← toEnd_mul, ← toEnd_mul, h]⟩
  map_id P := Karoubi.hom_ext _ _ rfl
  map_comp f g := Karoubi.hom_ext _ _ (by
    show (toEnd δ n (f.f ≫ g.f)).asHom = (toEnd δ n f.f).asHom ≫ (toEnd δ n g.f).asHom
    rw [SingleObj.comp_as_mul]
    exact toEnd_mul δ n _ _)

theorem kar_map_f (n : ℕ) {P Q : Karoubi (SingleObj (TLFin K δ n))} (f : P ⟶ Q) :
    ((kar δ n).map f).f = (toEnd δ n f.f).asHom := rfl

theorem kar_obj_p (n : ℕ) (P : Karoubi (SingleObj (TLFin K δ n))) :
    ((kar δ n).obj P).p = (toEnd δ n P.p).asHom := rfl

theorem kar_map_add (n : ℕ) {P Q : Karoubi (SingleObj (TLFin K δ n))} (f g : P ⟶ Q) :
    (kar δ n).map (f + g) = (kar δ n).map f + (kar δ n).map g :=
  Karoubi.hom_ext _ _ (congrArg End.asHom (map_add (toEnd δ n) f.f g.f))

theorem kar_map_zero (n : ℕ) {P Q : Karoubi (SingleObj (TLFin K δ n))} :
    (kar δ n).map (0 : P ⟶ Q) = 0 :=
  Karoubi.hom_ext _ _ (congrArg End.asHom (map_zero (toEnd δ n)))

/-- A binary biproduct bicone of the one-algebra Karoubi envelope, carried into the rectangular
one. Its maps are the images of the original maps. -/
noncomputable def karBicone (n : ℕ) {X Y : Karoubi (SingleObj (TLFin K δ n))}
    (b : BinaryBicone X Y) : BinaryBicone ((kar δ n).obj X) ((kar δ n).obj Y) where
  pt := (kar δ n).obj b.pt
  fst := (kar δ n).map b.fst
  snd := (kar δ n).map b.snd
  inl := (kar δ n).map b.inl
  inr := (kar δ n).map b.inr
  inl_fst := by rw [← CategoryTheory.Functor.map_comp, b.inl_fst, CategoryTheory.Functor.map_id]
  inl_snd := by rw [← CategoryTheory.Functor.map_comp, b.inl_snd, kar_map_zero]
  inr_fst := by rw [← CategoryTheory.Functor.map_comp, b.inr_fst, kar_map_zero]
  inr_snd := by rw [← CategoryTheory.Functor.map_comp, b.inr_snd, CategoryTheory.Functor.map_id]

/-- The carried bicone is again a biproduct: the identity `fst ≫ inl + snd ≫ inr = 𝟙` is
carried by the additive functor `kar`. -/
noncomputable def karBicone_isBilimit (n : ℕ) {X Y : Karoubi (SingleObj (TLFin K δ n))}
    {b : BinaryBicone X Y} (hb : b.IsBilimit) : (karBicone n b).IsBilimit :=
  isBinaryBilimitOfTotal _ (by
    show (kar δ n).map b.fst ≫ (kar δ n).map b.inl + (kar δ n).map b.snd ≫ (kar δ n).map b.inr
      = 𝟙 _
    rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, ← kar_map_add,
      IsBilimit.binary_total hb, CategoryTheory.Functor.map_id])

end Kar

/-! ## The cap summand is `p_{n−1}` on `n` strands -/

section CapIso

variable (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1)))

include hg in
theorem hg_m : ∀ k ≤ m, IsUnit (qint δ (k + 1)) := fun k hk => hg k (by omega)

include hg in
theorem inv_delta : Ring.inverse δ * δ = 1 := by
  have h := hg 1 (by omega)
  rw [show (1 + 1 : ℕ) = 2 from rfl, qint_two] at h
  exact Ring.inverse_mul_cancel _ h

variable (δ) in
/-- `p_m` on `m + 1` strands, as an object of `Karoubi (TLCat)`. -/
noncomputable abbrev jwR (m : ℕ) (hm : ∀ k ≤ m, IsUnit (qint δ (k + 1))) : Karoubi (TLCat K δ) :=
  (kar δ m).obj (jwObj δ m hm)

/-- Shorthands: `φ = p_m` on `m + 1` strands, `Φ = ι²(p_m)` on `m + 3` strands. -/
local notation "φ" => End.asHom (toEnd δ m (jw δ m))
local notation "Φ" => End.asHom (toEnd δ (m + 2) (incl2 m (jw δ m)))
local notation "cup" => cupH (δ := δ) (m + 1)
local notation "cap" => capH (δ := δ) (m + 1)

include hg in
theorem φ_idem : φ ≫ φ = φ := by rw [← toEnd_mul, jw_idem m (hg_m m hg)]

include hg in
theorem φ_idem' {Z : TLCat K δ} (h : obj δ (m + 1) ⟶ Z) : φ ≫ φ ≫ h = φ ≫ h := by
  rw [← Category.assoc, φ_idem m hg]

include hg in
theorem Φ_idem : Φ ≫ Φ = Φ := by rw [← toEnd_mul, ← map_mul, jw_idem m (hg_m m hg)]

theorem φ_cup : φ ≫ cup = cup ≫ Φ := toEnd_comp_cupH m (jw δ m)

theorem φ_cup' {Z : TLCat K δ} (h : obj δ (m + 3) ⟶ Z) : φ ≫ cup ≫ h = cup ≫ Φ ≫ h := by
  rw [← Category.assoc, φ_cup, Category.assoc]

theorem Φ_cap : Φ ≫ cap = cap ≫ φ := toEnd_comp_capH m (jw δ m)

theorem Φ_cap' {Z : TLCat K δ} (h : obj δ (m + 1) ⟶ Z) : Φ ≫ cap ≫ h = cap ≫ φ ≫ h := by
  rw [← Category.assoc, Φ_cap, Category.assoc]

theorem cup_cap' {Z : TLCat K δ} (h : obj δ (m + 1) ⟶ Z) : cup ≫ cap ≫ h = δ • h := by
  rw [← Category.assoc, cupH_capH, Linear.smul_comp, Category.id_comp]

include hg in
/-- **The cap idempotent in the rectangular category.** `s_{m+1} = δ⁻¹ ι²(p_m) e_{m+2}` becomes
`δ⁻¹ • (cap ≫ cup ≫ ι²(p_m))`: the generator `e_{m+2}` is cap-then-cup on the last two strands. -/
theorem toEnd_capI :
    (toEnd δ (m + 2) (capI (δ := δ) (m + 1))).asHom = Ring.inverse δ • (cap ≫ cup ≫ Φ) := by
  rw [cap_eq_succ m hg, map_smul, End.smul_asHom, toEnd_mul]
  congr 1
  rw [show gL (δ := δ) (m + 1) = e K δ adjFin (Fin.last (m + 1)) from rfl, ← capH_cupH,
    Category.assoc]
  rfl

variable (δ) in
/-- The cap summand `s_{m+1}` on `m + 3` strands, carried into `Karoubi (TLCat)`. -/
noncomputable abbrev capR : Karoubi (TLCat K δ) := (kar δ (m + 2)).obj (capObj δ (m + 1) hg)

theorem capR_p : (capR δ m hg).p = Ring.inverse δ • (cap ≫ cup ≫ Φ) := toEnd_capI m hg

/-- The map `p_m ⟶ s_{m+1}`: `p_m` then the cup. -/
noncomputable def capIsoInv : jwR δ m (hg_m m hg) ⟶ capR δ m hg where
  f := φ ≫ cup
  comm := by
    show φ ≫ (φ ≫ cup) ≫ (capR δ m hg).p = φ ≫ cup
    rw [capR_p]
    simp only [Linear.comp_smul, Category.assoc, φ_idem' m hg, cup_cap', smul_smul,
      inv_delta m hg, one_smul]
    rw [φ_cup' m, Φ_idem m hg, φ_cup m]

/-- The map `s_{m+1} ⟶ p_m`: `δ⁻¹ (cap ≫ p_m)`. -/
noncomputable def capIsoHom : capR δ m hg ⟶ jwR δ m (hg_m m hg) where
  f := Ring.inverse δ • (cap ≫ φ)
  comm := by
    show (capR δ m hg).p ≫ (Ring.inverse δ • (cap ≫ φ)) ≫ φ = Ring.inverse δ • (cap ≫ φ)
    rw [capR_p]
    simp only [Linear.comp_smul, Linear.smul_comp, Category.assoc, φ_idem m hg, Φ_cap' m,
      cup_cap' m, smul_smul, inv_delta m hg, mul_one]

variable (δ) in
/-- **M5, the complement across strand counts.** The cap summand `s_{m+1}` of `ι(p_{m+1})`, on
`m + 3` strands, is isomorphic to the Jones–Wenzl projector `p_m` on `m + 1` strands. With
`f = p_m ≫ cup` and `g = δ⁻¹ (cap ≫ p_m)`: `f ≫ g = δ⁻¹ p_m (cup ≫ cap) p_m = p_m` because a
closed loop is `δ`, and `g ≫ f = δ⁻¹ cap ≫ p_m ≫ cup = δ⁻¹ cap ≫ cup ≫ ι²(p_m) = s_{m+1}` because
`p_m` slides through the cup. -/
noncomputable def capIsoJW : capR δ m hg ≅ jwR δ m (hg_m m hg) where
  hom := capIsoHom m hg
  inv := capIsoInv m hg
  hom_inv_id := by
    apply Karoubi.hom_ext
    show (Ring.inverse δ • (cap ≫ φ)) ≫ (φ ≫ cup) = (capR δ m hg).p
    rw [capR_p]
    simp only [Linear.smul_comp, Category.assoc, φ_idem' m hg]
    rw [φ_cup m]
  inv_hom_id := by
    apply Karoubi.hom_ext
    show (φ ≫ cup) ≫ (Ring.inverse δ • (cap ≫ φ)) = φ
    simp only [Linear.comp_smul, Category.assoc, cup_cap' m, φ_idem m hg, smul_smul,
      inv_delta m hg, one_smul]

end CapIso

/-! ## The fusion rule in `Karoubi (TLCat)` -/

section Fusion

variable (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1)))

variable (δ) in
/-- `ι(p_{m+1}) = p_{m+1} ⊗ p_1` on `m + 3` strands, in `Karoubi (TLCat)`. -/
noncomputable abbrev iPR : Karoubi (TLCat K δ) := (kar δ (m + 2)).obj (iPObj δ (m + 1) hg)

variable (δ) in
/-- `p_{m+2}` on `m + 3` strands, in `Karoubi (TLCat)`. -/
noncomputable abbrev jwR2 : Karoubi (TLCat K δ) := (kar δ (m + 2)).obj (jwObj δ (m + 2) hg)

variable (δ) in
/-- The fusion bicone `p_{m+2} ← ι(p_{m+1}) → p_m` across strand counts: the M3 bicone carried
into `TLCat`, with its cap leg composed with `capIsoJW`. -/
noncomputable def fusionBiconeRect : BinaryBicone (jwR2 δ m hg) (jwR δ m (hg_m m hg)) where
  pt := iPR δ m hg
  fst := (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).fst
  snd := (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).snd ≫ (capIsoJW δ m hg).hom
  inl := (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inl
  inr := (capIsoJW δ m hg).inv ≫ (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inr
  inl_fst := (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inl_fst
  inl_snd := by
    rw [← Category.assoc, (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inl_snd,
      Limits.zero_comp]
  inr_fst := by
    rw [Category.assoc, (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inr_fst,
      Limits.comp_zero]
  inr_snd := by
    rw [Category.assoc, ← Category.assoc (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inr,
      (karBicone (m + 2) (fusionBiconeCap δ (m + 1) hg)).inr_snd, Category.id_comp,
      Iso.inv_hom_id]

/-- The fusion bicone across strand counts is a biproduct bicone. -/
noncomputable def fusionBiconeRect_isBilimit : (fusionBiconeRect δ m hg).IsBilimit :=
  isBinaryBilimitOfTotal _ (by
    have h := IsBilimit.binary_total
      (karBicone_isBilimit (m + 2) (fusionBiconeCap_isBilimit (m + 1) hg))
    simp only [fusionBiconeRect, Category.assoc, Iso.hom_inv_id_assoc]
    exact h)

instance fusionRectHasBiprod : HasBinaryBiproduct (jwR2 δ m hg) (jwR δ m (hg_m m hg)) :=
  HasBinaryBiproduct.mk ⟨_, fusionBiconeRect_isBilimit m hg⟩

variable (δ) in
/-- **M5, the fusion rule `p₁ ⊗ pₙ ≅ pₙ₊₁ ⊕ pₙ₋₁`** (with `n = m + 1`), in the Karoubi envelope
of the rectangular Temperley–Lieb category: `ι(p_{m+1})` on `m + 3` strands is the biproduct
of `p_{m+2}` on `m + 3` strands and `p_m` on `m + 1` strands. The first summand and the
orthogonal splitting `ι(p_{m+1}) = p_{m+2} + r_{m+1}` are M3; the complement `r_{m+1}` is
isomorphic to the cap summand `s_{m+1}` (M3, Murray–von Neumann), and `s_{m+1} ≅ p_m` through
the cup and the cap (`capIsoJW`). -/
noncomputable def fusionIsoRect : iPR δ m hg ≅ jwR2 δ m hg ⊞ jwR δ m (hg_m m hg) :=
  biprod.uniqueUpToIso _ _ (fusionBiconeRect_isBilimit m hg)

end Fusion

/-! ## Non-vacuity -/

section NonVacuity

/-- **Non-vacuity.** At `δ = 5/2` (`q = 2`) every `[k]`, `k ≥ 1`, is a unit, so the fusion
isomorphism across strand counts exists at every `m`. -/
noncomputable example (m : ℕ) :
    iPR (5 / 2 : ℚ) m (fun k _ => isUnit_qint_succ _ (by norm_num) k) ≅
      jwR2 (5 / 2 : ℚ) m (fun k _ => isUnit_qint_succ _ (by norm_num) k) ⊞
        jwR (5 / 2 : ℚ) m (fun k _ => isUnit_qint_succ _ (by norm_num) k) :=
  fusionIsoRect _ m _

/-- The cup-cap relation is not degenerate at `δ = 5/2`: `cup ≫ cap = (5/2) • 𝟙 ≠ 0` on the
empty object, so the rectangular category is not the zero category there. -/
example : cupH (δ := (5 / 2 : ℚ)) 0 ≫ capH 0 ≠ 0 := by
  rw [cupH_capH]
  intro h
  have := congrFun h (RTL.TLDiagram.id 0)
  rw [hom_smul_apply, TLRect.id_def] at this
  have h0 : (0 : obj (5 / 2 : ℚ) 0 ⟶ obj (5 / 2 : ℚ) 0) (RTL.TLDiagram.id 0) = 0 := rfl
  rw [h0] at this
  norm_num [RTL.idHom] at this

end NonVacuity

end QOU.HeckeTemperleyLieb.KaroubiTLFusion
