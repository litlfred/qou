import MathlibExt.DGBimodule.Regular

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Homogeneous cocycles and quasi-isomorphisms

A map of complexes is a quasi-isomorphism if it is so on homogeneous cocycles, and a homogeneous coboundary is the
differential of a homogeneous element. The shift preserves quasi-isomorphisms.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {X Y Z : BiCpx 𝒮 𝒯}

namespace BiCpx

theorem d_mem' (X : BiCpx 𝒮 𝒯) {p q : ℤ} (h : p + 1 = q) {g : G} {x : X.X} (hx : x ∈ X.gr (p, g)) : X.d x ∈ X.gr (q, g) :=
  h ▸ X.d_mem hx

theorem proj_d (X : BiCpx 𝒮 𝒯) (p : ℤ) (g : G) (x : X.X) :
    proj X.internal (p, g) (X.d x) = X.d (proj X.internal (p - 1, g) x) := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := proj X.internal (p, g) ∘ₗ X.d)
    (g := X.d ∘ₗ proj X.internal (p - 1, g)) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply]
  by_cases hi : i = (p - 1, g)
  · subst hi
    rw [proj_same _ hx, proj_same _ (X.d_mem' (sub_add_cancel p 1) hx)]
  · rw [proj_ne _ hi hx, map_zero]
    refine proj_ne _ (fun e => hi ?_) (X.d_mem (p := i.1) (g := i.2) hx)
    rw [Prod.mk.injEq] at e
    exact Prod.ext (eq_sub_of_add_eq e.1) e.2

theorem proj_cocycle {x : X.X} (hx : X.d x = 0) (i : ℤ × G) : X.d (proj X.internal i x) = 0 := by
  have := X.proj_d (i.1 + 1) i.2 x
  rw [hx, map_zero, add_sub_cancel_right] at this
  exact this.symm

theorem proj_hom (φ : Hom X Y) (i : ℤ × G) (x : X.X) : proj Y.internal i (φ.f x) = φ.f (proj X.internal i x) := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := proj Y.internal i ∘ₗ φ.f) (g := φ.f ∘ₗ proj X.internal i)
    fun j x hx => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply]
  by_cases hj : j = i
  · subst hj; rw [proj_same _ hx, proj_same _ (φ.mem hx)]
  · rw [proj_ne _ hj hx, proj_ne _ hj (φ.mem hx), map_zero]

/-- A homogeneous coboundary is the differential of a homogeneous element. -/
theorem exists_homogeneous {p : ℤ} {g : G} {x : X.X} (hx : x ∈ X.gr (p, g)) (h : ∃ w, x = X.d w) :
    ∃ w ∈ X.gr (p - 1, g), x = X.d w := by
  obtain ⟨w, rfl⟩ := h
  exact ⟨proj X.internal (p - 1, g) w, proj_mem _ _ _, by rw [← proj_d, proj_same _ hx]⟩

/-- The criterion on homogeneous elements. -/
theorem Hom.isQuasiIso_of_homogeneous (φ : Hom X Y)
    (h1 : ∀ i, ∀ y ∈ Y.gr i, Y.d y = 0 → ∃ x, X.d x = 0 ∧ ∃ z, y = φ.f x + Y.d z)
    (h2 : ∀ i, ∀ x ∈ X.gr i, X.d x = 0 → (∃ z, φ.f x = Y.d z) → ∃ w, x = X.d w) : φ.IsQuasiIso where
  surj y hy := by
    choose a ha b hb using fun i => h1 i _ (proj_mem Y.internal i y) (proj_cocycle hy i)
    obtain ⟨s, hs⟩ := exists_sum Y.internal y
    refine ⟨∑ i ∈ s, a i, by rw [map_sum]; exact Finset.sum_eq_zero fun i _ => ha i, ∑ i ∈ s, b i, ?_⟩
    rw [map_sum, map_sum, ← Finset.sum_add_distrib]
    exact hs.trans (Finset.sum_congr rfl fun i _ => hb i)
  inj x hx := by
    rintro ⟨z, hz⟩
    choose w hw using fun i => h2 i _ (proj_mem X.internal i x) (proj_cocycle hx i)
      ⟨proj Y.internal (i.1 - 1, i.2) z, by rw [← proj_d, ← hz, proj_hom]⟩
    obtain ⟨s, hs⟩ := exists_sum X.internal x
    refine ⟨∑ i ∈ s, w i, ?_⟩
    rw [map_sum]
    exact hs.trans (Finset.sum_congr rfl fun i _ => hw i)

/-- On homogeneous cocycles, a quasi-isomorphism is onto up to homogeneous coboundaries. -/
theorem Hom.IsQuasiIso.surj_homogeneous {φ : Hom X Y} (h : φ.IsQuasiIso) {p : ℤ} {g : G} {y : Y.X} (hy : y ∈ Y.gr (p, g))
    (hd : Y.d y = 0) : ∃ x ∈ X.gr (p, g), X.d x = 0 ∧ ∃ z ∈ Y.gr (p - 1, g), y = φ.f x + Y.d z := by
  obtain ⟨x, hx, z, hz⟩ := h.surj y hd
  refine ⟨proj X.internal (p, g) x, proj_mem _ _ _, proj_cocycle hx _, proj Y.internal (p - 1, g) z, proj_mem _ _ _, ?_⟩
  rw [← proj_hom, ← proj_d, ← map_add, ← hz, proj_same _ hy]

/-- The identity. -/
@[simps] def Hom.id (X : BiCpx 𝒮 𝒯) : Hom X X := ⟨LinearMap.id, fun _ _ => rfl, fun _ _ => rfl, fun h => h, fun _ => rfl⟩

/-- Composition. -/
@[simps] def Hom.comp (ψ : Hom Y Z) (φ : Hom X Y) : Hom X Z where
  f := ψ.f ∘ₗ φ.f
  left a x := by rw [LinearMap.comp_apply, LinearMap.comp_apply, φ.left, ψ.left]
  right a x := by rw [LinearMap.comp_apply, LinearMap.comp_apply, φ.right, ψ.right]
  mem h := ψ.mem (φ.mem h)
  comm x := by rw [LinearMap.comp_apply, LinearMap.comp_apply, φ.comm, ψ.comm]

theorem Hom.IsQuasiIso.comp {ψ : Hom Y Z} {φ : Hom X Y} (hψ : ψ.IsQuasiIso) (hφ : φ.IsQuasiIso) :
    (ψ.comp φ).IsQuasiIso where
  surj z hz := by
    obtain ⟨y, hy, w, rfl⟩ := hψ.surj z hz
    obtain ⟨x, hx, w', rfl⟩ := hφ.surj y hy
    exact ⟨x, hx, ψ.f w' + w, by rw [Hom.comp_f, LinearMap.comp_apply, map_add, map_add, ψ.comm, add_assoc]⟩
  inj x hx := by
    rintro ⟨z, hz⟩
    exact hφ.inj x hx (hψ.inj _ (by rw [← φ.comm, hx, map_zero]) ⟨z, hz⟩)

/-- The shift of a map. -/
@[simps] def Hom.shift (φ : Hom X Y) (n : ℤ) : Hom (X.shift n) (Y.shift n) where
  f := φ.f
  left := φ.left
  right := φ.right
  mem h := φ.mem h
  comm x := by
    change φ.f (eps (R := R) n • X.d x) = eps (R := R) n • Y.d (φ.f x)
    rw [map_smul, φ.comm]

theorem shift_d_eq_zero (n : ℤ) (x : X.X) : (X.shift n).d x = 0 ↔ X.d x = 0 := by
  change eps (R := R) n • X.d x = 0 ↔ _
  refine ⟨fun h => ?_, fun h => by rw [h, smul_zero]⟩
  rw [← one_smul R (X.d x), ← eps_mul_self n, mul_smul, h, smul_zero]

theorem shift_coboundary (n : ℤ) (x : X.X) : (∃ w, x = (X.shift n).d w) ↔ ∃ w, x = X.d w := by
  constructor
  · rintro ⟨w, rfl⟩
    exact ⟨eps (R := R) n • w, (map_smul X.d _ _).symm⟩
  · rintro ⟨w, rfl⟩
    refine ⟨eps (R := R) n • w, ?_⟩
    change _ = eps (R := R) n • X.d (eps (R := R) n • w)
    rw [map_smul, smul_smul, eps_mul_self, one_smul]

theorem Hom.IsQuasiIso.shift {φ : Hom X Y} (h : φ.IsQuasiIso) (n : ℤ) : (φ.shift n).IsQuasiIso where
  surj y hy := by
    obtain ⟨x, hx, z, hz⟩ := h.surj y ((shift_d_eq_zero (X := Y) n y).1 hy)
    obtain ⟨w, hw⟩ := (shift_coboundary (X := Y) n (Y.d z)).2 ⟨z, rfl⟩
    exact ⟨x, (shift_d_eq_zero (X := X) n x).2 hx, w, by rw [← hw]; exact hz⟩
  inj x hx hz := (shift_coboundary (X := X) n x).2 (h.inj x ((shift_d_eq_zero (X := X) n x).1 hx)
    ((shift_coboundary (X := Y) n (φ.f x)).1 hz))

theorem QIso.of_quasiIso (φ : Hom X Y) (h : φ.IsQuasiIso) : QIso X Y := Relation.EqvGen.rel _ _ ⟨φ, h⟩
theorem QIso.refl (X : BiCpx 𝒮 𝒯) : QIso X X := Relation.EqvGen.refl X
theorem QIso.symm (h : QIso X Y) : QIso Y X := Relation.EqvGen.symm _ _ h
theorem QIso.trans (h : QIso X Y) (h' : QIso Y Z) : QIso X Z := Relation.EqvGen.trans _ _ _ h h'

/-- A construction that takes quasi-isomorphisms to quasi-isomorphisms preserves isomorphism in the derived category. -/
theorem QIso.map {S' T' : Type u} {G' : Type*} [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] [AddCommGroup G']
    [DecidableEq G'] {𝒮' : G' → Submodule R S'} {𝒯' : G' → Submodule R T'} (Φ : BiCpx 𝒮 𝒯 → BiCpx 𝒮' 𝒯')
    (hΦ : ∀ (X Y : BiCpx 𝒮 𝒯) (φ : Hom X Y), φ.IsQuasiIso → ∃ ψ : Hom (Φ X) (Φ Y), ψ.IsQuasiIso) (h : QIso X Y) :
    QIso (Φ X) (Φ Y) := by
  induction h with
  | rel X Y h => obtain ⟨φ, h⟩ := h; exact Relation.EqvGen.rel _ _ (hΦ X Y φ h)
  | refl X => exact QIso.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

theorem QIso.shift (h : QIso X Y) (n : ℤ) : QIso (X.shift n) (Y.shift n) :=
  h.map (fun X => X.shift n) fun _ _ φ hφ => ⟨φ.shift n, hφ.shift n⟩

end BiCpx

end MathlibExt.DGBimodule
