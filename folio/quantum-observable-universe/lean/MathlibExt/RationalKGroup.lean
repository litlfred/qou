import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality
import MathlibExt.AlgebraicKOneEuclidean

/-!
# Rational K-groups as primitive homology classes of `GL(R)`

For a group `G` and a commutative ring `k`, a class `x ∈ H_n(G; k)` is *primitive* when the
diagonal `G → G × G` sends it to `(i₁)_* x + (i₂)_* x`, where `i₁, i₂ : G → G × G` are the two
inclusions.  Over a field the Künneth formula turns this into the usual condition
`Δ x = x ⊗ 1 + 1 ⊗ x`; the definition below needs no Künneth formula.

The rational K-group `K_n(R)_ℚ` of a commutative ring is defined here as the primitive part of
`H_n(GL(R); ℚ)`, for `n ≥ 1`.

## Main definitions and results

* `KTheory.primitiveHomology k G n`: the primitive submodule of `H_n(G; k)`.
* `KTheory.map_mem_primitiveHomology`: group homomorphisms preserve primitive classes.
* `KTheory.primitiveHomology_one`: every class of degree 1 is primitive.
* `KTheory.primitiveKOneEquiv`: for any coefficients `k`, the degree 1 part for `GL(R)` is
  `K_1(R) ⊗ k`.
* `KTheory.RationalK R n`: the primitive part of `H_n(GL(R); ℚ)`.
* `KTheory.rationalKOneEquiv`: `K_1(R)_ℚ ≃ K_1(R) ⊗ ℚ`, with `K_1(R) = GL(R) / E(R)`.
* `KTheory.rationalKOneEquivUnits`: `K_1(E)_ℚ ≃ Eˣ ⊗ ℚ` for a Euclidean domain `E`.

## What is cited, not proved

For `n ≥ 2`, Quillen defines `K_n(R)` as `π_n(BGL(R)⁺)`.  The isomorphism between
`K_n(R) ⊗ ℚ` and the primitive part of `H_n(GL(R); ℚ)` is the theorem of Milnor and Moore on
rational H-spaces, applied to `BGL(R)⁺`, which has the homology of `GL(R)`.  Neither the plus
construction nor that theorem is formalised here.

References:
- Milnor, Moore (1965), *On the structure of Hopf algebras*, Ann. of Math. 81, 211-264.
- Borel (1974), *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7, 235-272.
-/

open CategoryTheory groupHomology TensorProduct

namespace KTheory

universe u

variable (k : Type u) [CommRing k]

section Homology

variable {G H K : Type u} [Group G] [Group H] [Group K]

/-- The map `H_n(G; k) → H_n(H; k)` induced by a group homomorphism, for trivial coefficients. -/
noncomputable def homologyMap (f : G →* H) (n : ℕ) :
    groupHomology (Rep.trivial k G k) n →ₗ[k] groupHomology (Rep.trivial k H k) n :=
  (groupHomology.map (A := Rep.trivial k G k) (B := Rep.trivial k H k) f
    (𝟙 (Rep.trivial k G k)) n).hom

theorem homologyMap_comp (f : G →* H) (g : H →* K) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k (g.comp f) n x = homologyMap k g n (homologyMap k f n x) := by
  have h := groupHomology.map_comp (A := Rep.trivial k G k) (B := Rep.trivial k H k)
    (C := Rep.trivial k K k) f g (𝟙 (Rep.trivial k G k)) (𝟙 (Rep.trivial k H k)) n
  exact congrArg (fun φ => φ.hom x) h

variable (G) in
/-- The primitive part of `H_n(G; k)`: the classes `x` with `Δ_* x = (i₁)_* x + (i₂)_* x`. -/
noncomputable def primitiveHomology (n : ℕ) :
    Submodule k (groupHomology (Rep.trivial k G k) n) :=
  LinearMap.eqLocus (homologyMap k ((MonoidHom.id G).prod (MonoidHom.id G)) n)
    (homologyMap k (MonoidHom.inl G G) n + homologyMap k (MonoidHom.inr G G) n)

theorem mem_primitiveHomology {n : ℕ} {x : groupHomology (Rep.trivial k G k) n} :
    x ∈ primitiveHomology k G n ↔
      homologyMap k ((MonoidHom.id G).prod (MonoidHom.id G)) n x =
        homologyMap k (MonoidHom.inl G G) n x + homologyMap k (MonoidHom.inr G G) n x :=
  Iff.rfl

theorem homologyMap_prodMap_diag (f : G →* H) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k (f.prodMap f) n (homologyMap k ((MonoidHom.id G).prod (MonoidHom.id G)) n x) =
      homologyMap k ((MonoidHom.id H).prod (MonoidHom.id H)) n (homologyMap k f n x) := by
  rw [← homologyMap_comp, ← homologyMap_comp]; rfl

theorem homologyMap_prodMap_inl (f : G →* H) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k (f.prodMap f) n (homologyMap k (MonoidHom.inl G G) n x) =
      homologyMap k (MonoidHom.inl H H) n (homologyMap k f n x) := by
  have h : (f.prodMap f).comp (MonoidHom.inl G G) = (MonoidHom.inl H H).comp f := by
    ext g <;> simp
  rw [← homologyMap_comp, ← homologyMap_comp, h]

theorem homologyMap_prodMap_inr (f : G →* H) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k (f.prodMap f) n (homologyMap k (MonoidHom.inr G G) n x) =
      homologyMap k (MonoidHom.inr H H) n (homologyMap k f n x) := by
  have h : (f.prodMap f).comp (MonoidHom.inr G G) = (MonoidHom.inr H H).comp f := by
    ext g <;> simp
  rw [← homologyMap_comp, ← homologyMap_comp, h]

/-- A group homomorphism sends primitive classes to primitive classes. -/
theorem map_mem_primitiveHomology (f : G →* H) {n : ℕ}
    {x : groupHomology (Rep.trivial k G k) n} (hx : x ∈ primitiveHomology k G n) :
    homologyMap k f n x ∈ primitiveHomology k H n := by
  rw [mem_primitiveHomology, ← homologyMap_prodMap_diag, (mem_primitiveHomology k).1 hx, map_add,
    homologyMap_prodMap_inl, homologyMap_prodMap_inr]

/-- The class `[g] ⊗ a` in `H_1(G; k)`. -/
noncomputable def classOne (g : G) (a : k) : groupHomology (Rep.trivial k G k) 1 :=
  mkH1OfIsTrivial (Rep.trivial k G k) (Additive.ofMul (Abelianization.of g)) a

theorem classOne_mul (g h : G) (a : k) :
    classOne k (g * h) a = classOne k g a + classOne k h a := by
  simp only [classOne, map_mul, ofMul_mul, map_add]
  rfl

theorem homologyMap_classOne (f : G →* H) (g : G) (a : k) :
    homologyMap k f 1 (classOne k g a) = classOne k (f g) a := by
  rw [classOne, classOne, mkH1OfIsTrivial_apply, mkH1OfIsTrivial_apply]
  have h := H1π_comp_map_apply (A := Rep.trivial k G k) (B := Rep.trivial k H k) f
    (𝟙 (Rep.trivial k G k)) ((cycles₁IsoOfIsTrivial (Rep.trivial k G k)).inv (.single g a))
  refine h.trans (congrArg (H1π (Rep.trivial k H k)) (Subtype.ext ?_))
  refine (coe_mapCycles₁ (A := Rep.trivial k G k) (B := Rep.trivial k H k) f _ _).trans ?_
  simp [cycles₁IsoOfIsTrivial]

/-- The classes `[g] ⊗ a` generate `H_1(G; k)`. -/
theorem classOne_induction {C : groupHomology (Rep.trivial k G k) 1 → Prop}
    (zero : C 0) (add : ∀ x y, C x → C y → C (x + y)) (cls : ∀ g a, C (classOne k g a))
    (x : groupHomology (Rep.trivial k G k) 1) : C x := by
  induction x using H1_induction_on with
  | h x =>
    obtain ⟨y, rfl⟩ : ∃ y, x = (cycles₁IsoOfIsTrivial (Rep.trivial k G k)).inv y := ⟨x.1, rfl⟩
    induction y using Finsupp.induction_linear with
    | zero => simpa using zero
    | add y z hy hz => simpa using add _ _ hy hz
    | single g a => exact cls g a

variable (G) in
/-- Every class of degree 1 is primitive, because `(g, g) = (g, 1) (1, g)`. -/
theorem primitiveHomology_one : primitiveHomology k G 1 = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  induction x using classOne_induction with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem (hx trivial) (hy trivial)
  | cls g a =>
    rw [mem_primitiveHomology, homologyMap_classOne, homologyMap_classOne,
      homologyMap_classOne, ← classOne_mul]
    simp

end Homology

section Ring

/-- In degree 1 the primitive part of `H_1(GL(R); k)` is `K_1(R) ⊗ k`, for every commutative ring
`R` and every commutative ring of coefficients `k`. -/
noncomputable def primitiveKOneEquiv (R : Type u) [CommRing R] :
    primitiveHomology k (stableGL R) 1 ≃+ Additive (KOne R) ⊗[ℤ] k :=
  ((LinearEquiv.ofEq _ _ (primitiveHomology_one k (stableGL R))).trans
      Submodule.topEquiv).toAddEquiv.trans <|
    (H1AddEquivOfIsTrivial (Rep.trivial k (stableGL R) k)).trans
      (TensorProduct.congr
        (MulEquiv.toAdditive (kOneEquivAbelianization R).symm).toIntLinearEquiv
        (LinearEquiv.refl ℤ k)).toAddEquiv

variable (R : Type) [CommRing R]

/-- The rational K-group `K_n(R)_ℚ` for `n ≥ 1`: the primitive part of `H_n(GL(R); ℚ)`.
Its identification with `π_n(BGL(R)⁺) ⊗ ℚ` is cited (Milnor and Moore), not proved. -/
abbrev RationalK (n : ℕ) : Type := primitiveHomology ℚ (stableGL R) n

/-- In degree 1 the definition agrees with `K_1(R) = GL(R) / E(R)`, tensored with `ℚ`. -/
noncomputable def rationalKOneEquiv : RationalK R 1 ≃+ Additive (KOne R) ⊗[ℤ] ℚ :=
  primitiveKOneEquiv ℚ R

/-- For a Euclidean domain the rational `K_1` is the unit group tensored with `ℚ`. -/
noncomputable def rationalKOneEquivUnits (E : Type) [EuclideanDomain E] [DecidableEq E] :
    RationalK E 1 ≃+ Additive Eˣ ⊗[ℤ] ℚ :=
  (rationalKOneEquiv E).trans
    (TensorProduct.congr (MulEquiv.toAdditive (kOneEquivUnits E).symm).toIntLinearEquiv
      (LinearEquiv.refl ℤ ℚ)).toAddEquiv

end Ring

end KTheory
