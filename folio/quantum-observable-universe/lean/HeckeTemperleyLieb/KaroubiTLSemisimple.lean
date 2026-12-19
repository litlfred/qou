import HeckeTemperleyLieb.TLRectBridge
import HeckeTemperleyLieb.KaroubiTLFusion

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Semisimplicity data for `Karoubi (TLCat)` at generic `q` (milestone M6, partial)

With the bridge `toEnd : TL_{n+1}(δ) ≃ₐ[K] End_{TLCat}(n + 1)` (`TLRectBridge.lean`, M4c), the
one-algebra results of `KaroubiTLJW.lean` transfer to the Karoubi envelope of the rectangular
Temperley–Lieb category, and the Jones–Wenzl projectors on different strand counts become
orthogonal.

## Main statements

Hypothesis: `[k]` a unit for `1 ≤ k ≤ n + 1` (resp. `m + 1`), as `∀ k ≤ n, IsUnit (qint δ (k + 1))`.
Ring-first: `K` a commutative ring, no field, no division.

* `karFullyFaithful δ n`: the transport functor `kar : Karoubi(TL_{n+1}) ⥤ Karoubi(TLCat)`
  (`KaroubiTLFusion.lean`) is fully faithful, because `toEnd` is bijective.
* `endJWRectEquiv δ n hg : End (jwR δ n hg) ≃+* K`: `End(pₙ) ≅ K` in `Karoubi (TLCat)`.
* `hom_jwR_eq_zero`: `Hom(pₙ, pₘ) = 0` for `n ≠ m`. A morphism is a combination of diagrams
  sandwiched between `pₙ` and `pₘ`. A diagram `n + 1 → m + 1` with `n > m` has a cap on two
  neighbouring bottom points (`rect_exists_bot_cap`); the generator `Uₐ` under that cap closes a
  loop, so `δ (pₙ ≫ d) = pₙ ≫ Uₐ ≫ d = 0` because `pₙ` kills every `eₐ` (`JWSpec`); `δ` is a unit.
  For `n < m` the same holds with a cup on top and `pₘ`.
* `jwR_id_ne_zero`, `jwR_not_iso`: over a nontrivial ring the `pₙ` are nonzero and pairwise
  non-isomorphic.
* Non-vacuity at `δ = 5/2` over `ℚ`.

## Not proved here

The decomposition of `(n, 𝟙)` into `pₖ`'s with ballot-number multiplicities is proved in
`KaroubiTLDecomp.lean`, using the strand-adding functor of `TLRectAddStrand.lean`.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.KaroubiTLSemisimple

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open QOU.HeckeTemperleyLieb.KaroubiTLFusion
open RTL

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-! ## The transport functor is fully faithful -/

section FullyFaithful

variable (δ) (n : ℕ)

/-- The preimage of a morphism of `Karoubi (TLCat)` between transported objects: pull its
underlying endomorphism back along the bijection `toEnd`; the idempotent sandwich condition pulls
back because `toEnd` is injective and multiplicative. -/
noncomputable def karPreimage {P Q : Karoubi (SingleObj (TLFin K δ n))}
    (g : (kar δ n).obj P ⟶ (kar δ n).obj Q) : P ⟶ Q where
  f := (toEndEquiv δ n).symm (End.of g.f)
  comm := by
    rw [SingleObj.comp_as_mul, SingleObj.comp_as_mul]
    apply toEnd_injective δ n
    have h1 : toEnd δ n ((toEndEquiv δ n).symm (End.of g.f)) = End.of g.f :=
      (toEndEquiv δ n).apply_symm_apply (End.of g.f)
    apply End.ext
    rw [toEnd_mul, toEnd_mul, h1]
    exact g.comm

/-- **The transport functor `Karoubi(TL_{n+1}) ⥤ Karoubi(TLCat)` is fully faithful**, because the
bridge `toEnd : TL_{n+1} → End(n + 1)` is bijective (M4c). -/
noncomputable def karFullyFaithful : (kar δ n).FullyFaithful where
  preimage g := karPreimage δ n g
  map_preimage g := Karoubi.hom_ext _ _
    (congrArg End.asHom ((toEndEquiv δ n).apply_symm_apply (End.of g.f)))
  preimage_map f := Karoubi.hom_ext _ _ ((toEndEquiv δ n).symm_apply_apply f.f)

end FullyFaithful

/-! ## `End(pₙ) ≅ K` in `Karoubi (TLCat)` -/

section EndJW

variable (δ) (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1)))

/-- **M6, `End(pₙ) ≅ K` in the rectangular category.** The transport functor is fully faithful
and additive, so it identifies the endomorphism rings of `pₙ` in `Karoubi(TL_{n+1})` and in
`Karoubi(TLCat)`; the first is `K` (M2, `endJWEquiv`). -/
noncomputable def endJWRectEquiv : End (jwR δ n hg) ≃+* K :=
  (RingEquiv.symm
    { (karFullyFaithful δ n).mulEquivEnd (jwObj δ n hg) with
      map_add' := fun f g => End.ext (kar_map_add n f.asHom g.asHom) }).trans (endJWEquiv δ n hg)

end EndJW

/-! ## `Hom(pₙ, pₘ) = 0` for `n ≠ m` -/

section Orth

variable (δ)

/-- A stacking with one closed loop is `δ` times the composite diagram. -/
theorem dg_comp1 {a b c : ℕ} {d1 : TLDiagram a b} {d2 : TLDiagram b c} {e : TLDiagram a c}
    (h : d1.comp d2 = some (e, 1)) : dg (δ := δ) d1 ≫ dg d2 = δ • dg e := by
  rw [dg_comp h, pow_one]

/-- `δ = [2]` is a unit when `[1], …, [n+1]` are and `n ≥ 1`. -/
theorem isUnit_delta {n : ℕ} (hn : 1 ≤ n) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) : IsUnit δ := by
  have := hg 1 hn; rwa [show (1 + 1 : ℕ) = 2 from rfl, qint_two] at this

/-- **The Jones–Wenzl projector kills every cap.** If a diagram `d` out of `n + 1` strands has a
cap on two neighbouring bottom points, then `pₙ ≫ d = 0`: the generator `Uₐ` under the cap closes
one loop, so `δ (pₙ ≫ d) = pₙ ≫ Uₐ ≫ d`, and `pₙ ≫ Uₐ = toEnd(eₐ pₙ) = 0`. -/
theorem jw_comp_cap {n m : ℕ} (hn : 1 ≤ n) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1)))
    (d : TLDiagram (n + 1) m) {a : ℕ} (ha : a + 1 < n + 1) (hcap : partner d.w a = a + 1) :
    (toEnd δ n (jw δ n)).asHom ≫ dg (δ := δ) d = 0 := by
  have hU : (toEnd δ n (jw δ n)).asHom ≫ Uh (n + 1) a ha = 0 := by
    have h0 := (jw_spec_of_isUnit (δ := δ) n hg).2.1 ⟨a, by omega⟩
    rw [show Uh (δ := δ) (n + 1) a ha = (toEnd δ n (e K δ adjFin ⟨a, by omega⟩)).asHom from
      congrArg End.asHom (toEnd_e δ n ⟨a, by omega⟩).symm, ← toEnd_mul, h0, map_zero]
    try rfl
  have hloop := dg_comp1 δ (comp_U_left_loop d ha hcap)
  have : δ • ((toEnd δ n (jw δ n)).asHom ≫ dg (δ := δ) d) = 0 := by
    rw [← Linear.comp_smul, ← hloop, ← Category.assoc, hU, Limits.zero_comp]
  have hinv := Ring.inverse_mul_cancel δ (isUnit_delta δ hn hg)
  rw [← one_smul K ((toEnd δ n (jw δ n)).asHom ≫ dg (δ := δ) d), ← hinv, mul_smul, this, smul_zero]

/-- **The Jones–Wenzl projector kills every cup.** If a diagram `d` into `m + 1` strands has a cup
on two neighbouring top points, then `d ≫ pₘ = 0`: `d ≫ Uᵢ = δ d` (one loop) and
`Uᵢ ≫ pₘ = toEnd(pₘ eᵢ) = 0`. -/
theorem cup_comp_jw {n m : ℕ} (hm : 1 ≤ m) (hg : ∀ k ≤ m, IsUnit (qint δ (k + 1)))
    (d : TLDiagram n (m + 1)) {i : ℕ} (hi : i + 1 < m + 1)
    (hcup : partner d.w (n + (m + 1) - 1 - i) = n + (m + 1) - 2 - i) :
    dg (δ := δ) d ≫ (toEnd δ m (jw δ m)).asHom = 0 := by
  have hU : Uh (δ := δ) (m + 1) i hi ≫ (toEnd δ m (jw δ m)).asHom = 0 := by
    have h0 := (jw_spec_of_isUnit (δ := δ) m hg).1 ⟨i, by omega⟩
    rw [show Uh (δ := δ) (m + 1) i hi = (toEnd δ m (e K δ adjFin ⟨i, by omega⟩)).asHom from
      congrArg End.asHom (toEnd_e δ m ⟨i, by omega⟩).symm, ← toEnd_mul, h0, map_zero]
    try rfl
  have hloop := dg_comp1 δ (comp_U_right_loop d hi hcup)
  have : δ • (dg (δ := δ) d ≫ (toEnd δ m (jw δ m)).asHom) = 0 := by
    rw [← Linear.smul_comp, ← hloop, Category.assoc, hU, Limits.comp_zero]
  have hinv := Ring.inverse_mul_cancel δ (isUnit_delta δ hm hg)
  rw [← one_smul K (dg (δ := δ) d ≫ (toEnd δ m (jw δ m)).asHom), ← hinv, mul_smul, this, smul_zero]

/-- Every diagram `n + 1 → m + 1` with `n ≠ m` is killed by the two projectors: with `n < m` it
has a cup on two neighbouring top points (`pₘ` kills it), with `n > m` a cap on two neighbouring
bottom points (`pₙ` kills it). -/
theorem jw_dg_jw {n m : ℕ} (hnm : n ≠ m) (hgn : ∀ k ≤ n, IsUnit (qint δ (k + 1)))
    (hgm : ∀ k ≤ m, IsUnit (qint δ (k + 1))) (d : TLDiagram (n + 1) (m + 1)) :
    (toEnd δ n (jw δ n)).asHom ≫ dg (δ := δ) d ≫ (toEnd δ m (jw δ m)).asHom = 0 := by
  rcases Nat.lt_or_gt_of_ne hnm with h | h
  · obtain ⟨i, hi, hcup⟩ := rect_exists_top_cup d (by omega)
    rw [cup_comp_jw δ (by omega) hgm d hi hcup, Limits.comp_zero]
  · obtain ⟨a, ha, hcap⟩ := rect_exists_bot_cap d (by omega)
    rw [← Category.assoc, jw_comp_cap δ (by omega) hgn d ha hcap, Limits.zero_comp]

/-- **M6, orthogonality: `Hom(pₙ, pₘ) = 0` for `n ≠ m`** in `Karoubi (TLCat)`. A morphism is a
combination of diagrams sandwiched by the two projectors (`g = pₙ ≫ g ≫ pₘ`); a diagram between
different strand counts has two neighbouring points joined on the side with more strands, and the
projector on that side kills it (`jw_dg_jw`). -/
theorem hom_jwR_eq_zero {n m : ℕ} (hnm : n ≠ m) (hgn : ∀ k ≤ n, IsUnit (qint δ (k + 1)))
    (hgm : ∀ k ≤ m, IsUnit (qint δ (k + 1))) (g : jwR δ n hgn ⟶ jwR δ m hgm) : g = 0 := by
  apply Karoubi.hom_ext
  have hc : (toEnd δ n (jw δ n)).asHom ≫ g.f ≫ (toEnd δ m (jw δ m)).asHom = g.f := g.comm
  rw [← hc, eq_sum_dg δ g.f, Preadditive.sum_comp, Preadditive.comp_sum]
  refine (Finset.sum_eq_zero fun d _ => ?_).trans rfl
  rw [Linear.smul_comp, Linear.comp_smul, jw_dg_jw δ hnm hgn hgm d, smul_zero]

end Orth


/-! ## The projectors are nonzero and pairwise non-isomorphic -/

section Distinct

variable (δ)

/-- Over a nontrivial ring, `pₙ` is not the zero object of `Karoubi (TLCat)`: its endomorphism
ring is `K`. -/
theorem jwR_id_ne_zero [Nontrivial K] (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    (𝟙 (jwR δ n hg)) ≠ 0 := by
  intro h
  have h1 : endJWRectEquiv δ n hg (End.of (𝟙 (jwR δ n hg))) = 1 := map_one (endJWRectEquiv δ n hg)
  have h0 : End.of (𝟙 (jwR δ n hg)) = 0 := End.ext h
  rw [h0, map_zero] at h1
  exact zero_ne_one h1

/-- **The projectors `pₙ` are pairwise non-isomorphic** over a nontrivial ring: an isomorphism
`pₙ ≅ pₘ` with `n ≠ m` would have `hom = 0` (`hom_jwR_eq_zero`), so `𝟙 = hom ≫ inv = 0`. -/
theorem jwR_not_iso [Nontrivial K] {n m : ℕ} (hnm : n ≠ m) (hgn : ∀ k ≤ n, IsUnit (qint δ (k + 1)))
    (hgm : ∀ k ≤ m, IsUnit (qint δ (k + 1))) : IsEmpty (jwR δ n hgn ≅ jwR δ m hgm) := by
  refine ⟨fun i => jwR_id_ne_zero δ n hgn ?_⟩
  rw [← i.hom_inv_id, hom_jwR_eq_zero δ hnm hgn hgm i.hom, Limits.zero_comp]

end Distinct

/-! ## Non-vacuity -/

section NonVacuity

/-- At `δ = 5/2` (`q = 2`) every `[k]`, `k ≥ 1`, is a unit. -/
theorem hg52 (n : ℕ) : ∀ k ≤ n, IsUnit (qint (5 / 2 : ℚ) (k + 1)) :=
  fun k _ => isUnit_qint_succ _ (by norm_num) k

/-- `End(p₃) ≅ ℚ` in `Karoubi (TLCat)` at `δ = 5/2`. -/
noncomputable example : End (jwR (5 / 2 : ℚ) 3 (hg52 3)) ≃+* ℚ := endJWRectEquiv _ 3 (hg52 3)

/-- `Hom(p₂, p₀) = 0` at `δ = 5/2`, with the hypotheses of `hom_jwR_eq_zero` met. -/
example (g : jwR (5 / 2 : ℚ) 2 (hg52 2) ⟶ jwR (5 / 2 : ℚ) 0 (hg52 0)) : g = 0 :=
  hom_jwR_eq_zero _ (by norm_num) _ _ g

/-- `p₁ ≇ p₂` at `δ = 5/2`. -/
example : IsEmpty (jwR (5 / 2 : ℚ) 1 (hg52 1) ≅ jwR (5 / 2 : ℚ) 2 (hg52 2)) :=
  jwR_not_iso _ (by norm_num) _ _

end NonVacuity

end QOU.HeckeTemperleyLieb.KaroubiTLSemisimple
