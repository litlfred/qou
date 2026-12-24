import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.RingTheory.Noetherian.Orzech
import Mathlib.LinearAlgebra.Projection
import Mathlib.Algebra.FreeAlgebra
import Mathlib.RingTheory.Artinian.Module

/-!
# Cancellation of a summand of finite length

**`DirectSumCancellation.cancel`**: if `X ⊕ M ≅ Y ⊕ M` as modules over a ring and `M` has finite length, then `X ≅ Y`. The modules `X`, `Y`
are arbitrary.

**`cancel_ops`**: the same for modules with families of operators over a commutative ring.

*Proof.* If `M` splits as a sum of two non-zero summands, cancel them one after the other. Otherwise every endomorphism of `M` is a unit or
nilpotent (Fitting). Write the isomorphism as a matrix `(a b; c d)`. If `d` is a unit then `x ↦ a x − b d⁻¹ c x` is an isomorphism `X ≅ Y`
(`cancel_of_unit`). If `d` is not a unit, the inverse matrix `(a' b'; c' d')` gives `c b' + d d' = 1`, where `d d'` is not a unit and so is nilpotent;
so `c b'` is a unit, and so is `d + c b'`. The latter is the lower right entry after the shear `(x, m) ↦ (x + b' m, m)`. ∎

-- Ref: the Krull–Remak–Schmidt theorem; E. G. Evans, Krull–Schmidt and cancellation over local rings, Pacific J. Math. 46 (1973).
-/

set_option autoImplicit false

universe u

namespace DirectSumCancellation

open Function

variable {A X Y M : Type*} [Ring A] [AddCommGroup X] [Module A X] [AddCommGroup Y] [Module A Y] [AddCommGroup M] [Module A M]

theorem cancel_of_unit (φ : (X × M) ≃ₗ[A] Y × M) (h : Bijective (LinearMap.snd A Y M ∘ₗ φ.toLinearMap ∘ₗ LinearMap.inr A X M)) :
    Nonempty (X ≃ₗ[A] Y) := by
  let e := LinearEquiv.ofBijective _ h
  have he : ∀ m, e m = (φ (0, m)).2 := fun m => rfl
  let c : X →ₗ[A] M := LinearMap.snd A Y M ∘ₗ φ.toLinearMap ∘ₗ LinearMap.inl A X M
  have hc : ∀ x, c x = (φ (x, 0)).2 := fun x => rfl
  let g : X →ₗ[A] X × M := LinearMap.prod LinearMap.id (-(e.symm.toLinearMap ∘ₗ c))
  have hg : ∀ x, g x = (x, -e.symm (c x)) := fun x => rfl
  have h2 : ∀ x m, (φ (x, m)).2 = c x + e m := fun x m => by
    rw [hc, he, ← Prod.snd_add, ← map_add, Prod.mk_add_mk, add_zero, zero_add]
  have h0 : ∀ x, (φ (g x)).2 = 0 := fun x => by rw [hg, h2, map_neg, e.apply_symm_apply, add_neg_cancel]
  refine ⟨LinearEquiv.ofBijective (LinearMap.fst A Y M ∘ₗ φ.toLinearMap ∘ₗ g) ⟨(injective_iff_map_eq_zero _).2 fun x hx => ?_, fun y => ?_⟩⟩
  · have : φ (g x) = 0 := Prod.ext hx (h0 x)
    rw [φ.map_eq_zero_iff, hg] at this
    exact congrArg Prod.fst this
  · refine ⟨(φ.symm (y, 0)).1, ?_⟩
    have h3 := h2 (φ.symm (y, 0)).1 (φ.symm (y, 0)).2
    rw [Prod.mk.eta, φ.apply_symm_apply] at h3
    have h4 : g (φ.symm (y, 0)).1 = φ.symm (y, 0) := by
      rw [hg]; refine Prod.ext rfl ?_
      change -e.symm _ = _
      rw [neg_eq_iff_eq_neg, e.symm_apply_eq, map_neg]
      exact eq_neg_of_add_eq_zero_left h3.symm
    change (φ (g _)).1 = y
    rw [h4, φ.apply_symm_apply]

/-- **Fitting's lemma for a module without a proper direct summand.** -/
theorem unit_or_nilpotent [IsNoetherian A M] [IsArtinian A M] (hM : ∀ p q : Submodule A M, IsCompl p q → p = ⊥ ∨ q = ⊥)
    (f : Module.End A M) : IsUnit f ∨ IsNilpotent f := by
  obtain ⟨n, hn⟩ := Filter.eventually_atTop.1 f.eventually_isCompl_ker_pow_range_pow
  rcases hM _ _ (hn (n + 1) (Nat.le_succ n)) with h | h
  · left
    have h1 : Injective (f ^ (n + 1)) := LinearMap.ker_eq_bot.1 h
    rw [pow_succ] at h1
    exact (Module.End.isUnit_iff _).2 (IsArtinian.bijective_of_injective_endomorphism f (Injective.of_comp (f := (f ^ n : Module.End A M)) h1))
  · exact Or.inr ⟨n + 1, LinearMap.range_eq_bot.1 h⟩

theorem cancel_indecomposable [IsNoetherian A M] [IsArtinian A M] (hM : ∀ p q : Submodule A M, IsCompl p q → p = ⊥ ∨ q = ⊥)
    (φ : (X × M) ≃ₗ[A] Y × M) : Nonempty (X ≃ₗ[A] Y) := by
  rcases subsingleton_or_nontrivial (Module.End A M) with hs | hs
  · refine cancel_of_unit φ ((Module.End.isUnit_iff _).1 ?_)
    rw [Subsingleton.elim (LinearMap.snd A Y M ∘ₗ φ.toLinearMap ∘ₗ LinearMap.inr A X M) (1 : Module.End A M)]; exact isUnit_one
  let d : Module.End A M := LinearMap.snd A Y M ∘ₗ φ.toLinearMap ∘ₗ LinearMap.inr A X M
  let c : X →ₗ[A] M := LinearMap.snd A Y M ∘ₗ φ.toLinearMap ∘ₗ LinearMap.inl A X M
  let b' : M →ₗ[A] X := LinearMap.fst A X M ∘ₗ φ.symm.toLinearMap ∘ₗ LinearMap.inr A Y M
  let d' : Module.End A M := LinearMap.snd A X M ∘ₗ φ.symm.toLinearMap ∘ₗ LinearMap.inr A Y M
  let u : Module.End A M := c ∘ₗ b'
  have h1 : u + d * d' = 1 := LinearMap.ext fun m => by
    change (φ ((φ.symm (0, m)).1, 0)).2 + (φ (0, (φ.symm (0, m)).2)).2 = m
    rw [← Prod.snd_add, ← map_add, Prod.mk_add_mk, add_zero, zero_add, Prod.mk.eta, φ.apply_symm_apply]
  have hF := unit_or_nilpotent hM
  by_cases hd : IsUnit d
  · exact cancel_of_unit φ ((Module.End.isUnit_iff _).1 hd)
  -- a one-sided factor of a unit is a unit
  have hr : ∀ f g : Module.End A M, IsUnit (f * g) → IsUnit f := fun f g h => by
    rw [Module.End.isUnit_iff] at h ⊢
    exact ⟨IsNoetherian.injective_of_surjective_endomorphism f (Surjective.of_comp h.2), Surjective.of_comp h.2⟩
  have hl : ∀ f g : Module.End A M, IsUnit (f * g) → IsUnit g := fun f g h => by
    rw [Module.End.isUnit_iff] at h ⊢
    exact IsArtinian.bijective_of_injective_endomorphism g (Injective.of_comp h.1)
  have hu : IsUnit u := by
    rw [eq_sub_of_add_eq h1]
    exact ((hF (d * d')).resolve_left fun h => hd (hr _ _ h)).isUnit_one_sub
  have hdu : IsUnit (d + u) := by
    refine (hF (d + u)).resolve_right fun hn => hd ?_
    obtain ⟨v, hv⟩ := hu
    have h2 : (↑v⁻¹ : Module.End A M) * (d + u) = ↑v⁻¹ * d + 1 := by rw [mul_add, ← hv, v.inv_mul]
    have h3 : IsNilpotent ((↑v⁻¹ : Module.End A M) * (d + u)) := (hF _).resolve_left fun h => hn.not_isUnit (hl _ _ h)
    have h4 : IsUnit ((↑v⁻¹ : Module.End A M) * d) := by
      rw [eq_sub_of_add_eq h2.symm, ← neg_sub]
      exact h3.isUnit_one_sub.neg
    exact hl _ _ h4
  let S : (X × M) ≃ₗ[A] X × M :=
    { toFun := fun x => (x.1 + b' x.2, x.2)
      invFun := fun x => (x.1 - b' x.2, x.2)
      map_add' := fun x y => Prod.ext (by change _ + b' (x.2 + y.2) = _; rw [map_add]; exact add_add_add_comm _ _ _ _) rfl
      map_smul' := fun r x => Prod.ext (by change _ + b' (r • x.2) = _; rw [map_smul]; exact (smul_add _ _ _).symm) rfl
      left_inv := fun x => Prod.ext (add_sub_cancel_right _ _) rfl
      right_inv := fun x => Prod.ext (sub_add_cancel _ _) rfl }
  refine cancel_of_unit (S.trans φ) ((Module.End.isUnit_iff _).1 ?_)
  convert hdu using 1
  refine LinearMap.ext fun m => ?_
  change (φ (0 + b' m, m)).2 = (φ (0, m)).2 + (φ (b' m, 0)).2
  rw [← Prod.snd_add, ← map_add, Prod.mk_add_mk, add_zero]

/-- **Cancellation of a summand of finite length.** -/
theorem cancel {A : Type*} [Ring A] {X Y M : Type u} [AddCommGroup X] [Module A X] [AddCommGroup Y] [Module A Y] [AddCommGroup M]
    [Module A M] [IsNoetherian A M] [IsArtinian A M] (φ : (X × M) ≃ₗ[A] Y × M) : Nonempty (X ≃ₗ[A] Y) := by
  suffices H : ∀ (N : Submodule A M) (X Y : Type u) [AddCommGroup X] [Module A X] [AddCommGroup Y] [Module A Y],
      ((X × N) ≃ₗ[A] Y × N) → Nonempty (X ≃ₗ[A] Y) from
    H ⊤ X Y (((LinearEquiv.refl A X).prodCongr Submodule.topEquiv).trans (φ.trans ((LinearEquiv.refl A Y).prodCongr Submodule.topEquiv.symm)))
  intro N
  induction N using WellFoundedLT.induction with
  | _ N ih =>
    intro X Y _ _ _ _ φ
    by_cases hM : ∀ p q : Submodule A N, IsCompl p q → p = ⊥ ∨ q = ⊥
    · exact cancel_indecomposable hM φ
    push_neg at hM
    obtain ⟨p, q, hpq, hp, hq⟩ := hM
    have hlt : ∀ r s : Submodule A N, IsCompl r s → s ≠ ⊥ → r.map N.subtype < N := fun r s hrs hs => by
      refine lt_of_le_of_ne (Submodule.map_subtype_le N r) fun h => hs ?_
      have h1 : r = ⊤ := Submodule.map_injective_of_injective N.injective_subtype (h.trans (Submodule.map_subtype_top N).symm)
      rw [h1] at hrs
      exact eq_bot_of_isCompl_top hrs.symm
    let P := p.map N.subtype
    let Q := q.map N.subtype
    let e : (P × Q) ≃ₗ[A] N := ((Submodule.equivSubtypeMap N p).symm.prodCongr (Submodule.equivSubtypeMap N q).symm).trans
      (Submodule.prodEquivOfIsCompl p q hpq)
    obtain ⟨ψ⟩ := ih Q (hlt q p hpq.symm hp) (X × P) (Y × P)
      (((LinearEquiv.prodAssoc A X P Q).trans ((LinearEquiv.refl A X).prodCongr e)).trans
        (φ.trans ((LinearEquiv.prodAssoc A Y P Q).trans ((LinearEquiv.refl A Y).prodCongr e)).symm))
    exact ih P (hlt p q hpq hq) X Y ψ

/-- **Cancellation for families of operators.** If `f ⊕ h` and `g ⊕ h` are conjugate and the module of `h` has finite length, then `f` and `g` are
conjugate. -/
theorem cancel_ops {K J : Type*} [CommRing K] {X Y M : Type u} [AddCommGroup X] [Module K X] [AddCommGroup Y] [Module K Y] [AddCommGroup M]
    [Module K M] [IsNoetherian K M] [IsArtinian K M] {f : J → Module.End K X} {g : J → Module.End K Y} {h : J → Module.End K M}
    (φ : (X × M) ≃ₗ[K] Y × M) (hφ : ∀ j x m, φ (f j x, h j m) = (g j (φ (x, m)).1, h j (φ (x, m)).2)) :
    ∃ ψ : X ≃ₗ[K] Y, ∀ j x, ψ (f j x) = g j (ψ x) := by
  let A := FreeAlgebra K J
  letI : Module A X := Module.compHom X (FreeAlgebra.lift K f).toRingHom
  letI : Module A Y := Module.compHom Y (FreeAlgebra.lift K g).toRingHom
  letI : Module A M := Module.compHom M (FreeAlgebra.lift K h).toRingHom
  have tX : ∀ (c : K) (x : X), (algebraMap K A c) • x = c • x := fun c x => LinearMap.congr_fun ((FreeAlgebra.lift K f).commutes c) x
  have tY : ∀ (c : K) (x : Y), (algebraMap K A c) • x = c • x := fun c x => LinearMap.congr_fun ((FreeAlgebra.lift K g).commutes c) x
  have tM : ∀ (c : K) (x : M), (algebraMap K A c) • x = c • x := fun c x => LinearMap.congr_fun ((FreeAlgebra.lift K h).commutes c) x
  have oX : ∀ (j : J) (x : X), (FreeAlgebra.ι K j : A) • x = f j x := fun j x => LinearMap.congr_fun (FreeAlgebra.lift_ι_apply f j) x
  have oY : ∀ (j : J) (x : Y), (FreeAlgebra.ι K j : A) • x = g j x := fun j x => LinearMap.congr_fun (FreeAlgebra.lift_ι_apply g j) x
  have oM : ∀ (j : J) (x : M), (FreeAlgebra.ι K j : A) • x = h j x := fun j x => LinearMap.congr_fun (FreeAlgebra.lift_ι_apply h j) x
  haveI : IsScalarTower K A M := ⟨fun c z x => by rw [Algebra.smul_def, mul_smul, tM]⟩
  haveI : IsNoetherian A M := isNoetherian_of_tower K inferInstance
  haveI : IsArtinian A M := isArtinian_of_tower K inferInstance
  have key : ∀ (z : A) (x : X × M), φ (z • x) = z • φ x := fun z => by
    induction z using FreeAlgebra.induction with
    | grade0 c =>
      intro x
      have h1 : (algebraMap K (FreeAlgebra K J) c : A) • x = c • x := Prod.ext (tX _ _) (tM _ _)
      have h2 : ∀ y : Y × M, (algebraMap K (FreeAlgebra K J) c : A) • y = c • y := fun y => Prod.ext (tY _ _) (tM _ _)
      rw [h1, h2, φ.map_smul]
    | grade1 j =>
      intro x
      have h1 : (FreeAlgebra.ι K j : A) • x = (f j x.1, h j x.2) := Prod.ext (oX _ _) (oM _ _)
      rw [h1, hφ]; exact Prod.ext (oY _ _).symm (oM _ _).symm
    | mul a b ha hb => intro x; rw [mul_smul, ha, hb, mul_smul]
    | add a b ha hb => intro x; rw [add_smul, map_add, ha, hb, add_smul]
  obtain ⟨ψ⟩ := cancel (A := A) (X := X) (Y := Y) (M := M) { φ with map_smul' := key }
  refine ⟨{ ψ with map_smul' := fun c x => ?_ }, fun j x => ?_⟩
  · have := ψ.map_smul (algebraMap K A c) x
    rwa [tX, tY] at this
  · have := ψ.map_smul (FreeAlgebra.ι K j : A) x
    rwa [oX, oY] at this

end DirectSumCancellation
