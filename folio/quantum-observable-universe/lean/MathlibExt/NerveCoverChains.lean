import MathlibExt.NerveCover
import MathlibExt.RelativeChains

/-!
# Homology of the covering of the nerve

Let `π : P →* Q` be surjective with kernel `N`. The nerve of `N` maps to the covering of the nerve of
`P` given by `π`, with the label `1` on every vertex, and this map is an isomorphism on homology
(`SSet.nerveCover.quasiIso_ofKer`). The proof is a simplicial homotopy that multiplies the arrows by
the values of a section of `π`.
-/

open CategoryTheory Opposite Simplicial ChainComplex MonoidalCategory

universe u

namespace SSet

variable {P Q : Type u} [Group P] [Group Q]

/-- A simplex of the nerve, from its arrows. -/
def nerveMk (m : SimplexCategoryᵒᵖ) (g : ∀ i j : Fin (m.unop.len + 1), i ≤ j → P)
    (h₁ : ∀ i, g i i le_rfl = 1)
    (h₂ : ∀ i j l (h : i ≤ j) (h' : j ≤ l), g i l (h.trans h') = g j l h' * g i j h) :
    (nerve (SingleObj P)).obj m where
  obj _ := SingleObj.star P
  map f := g _ _ (leOfHom f)
  map_id i := h₁ i
  map_comp f f' := h₂ _ _ _ (leOfHom f) (leOfHom f')

theorem nerveArrow_self {m : SimplexCategoryᵒᵖ} (x : (nerve (SingleObj P)).obj m)
    (i : Fin (m.unop.len + 1)) : nerveArrow x (le_refl i) = 1 := x.map_id i

theorem nerve_ext {m : SimplexCategoryᵒᵖ} {x y : (nerve (SingleObj P)).obj m}
    (h : ∀ i j (hij : i ≤ j), nerveArrow x hij = nerveArrow y hij) : x = y := by
  refine CategoryTheory.Functor.ext (fun _ => rfl) fun i j f => ?_
  exact (h i j (leOfHom f)).trans (by simp; rfl)

namespace nerveCover

variable (π : P →* Q)

/-- The nerve of the kernel in the covering. -/
def ofKer : nerve (SingleObj π.ker) ⟶ nerveCover π where
  app m := TypeCat.ofHom fun x => ⟨⟨(nerveMap (SingleObj.mapHom _ P π.ker.subtype)).app m x, fun _ => 1⟩, fun i j h => by
    rw [mul_one]
    exact (nerveArrow x h).2.symm⟩
  naturality _ _ _ := rfl

variable {π} (σ : Q → P) (hσ : ∀ q, π (σ q) = q)

/-- Multiply the arrows of a simplex by a function on the vertices. -/
def twist {m : SimplexCategoryᵒᵖ} (z : (nerveCover π).obj m) (c : Fin (m.unop.len + 1) → P) :
    (nerveCover π).obj m :=
  ⟨⟨nerveMk m (fun i j h => (c j)⁻¹ * nerveArrow z.1.1 h * c i)
      (fun i => by rw [nerveArrow_self]; group)
      (fun i j l h h' => by rw [nerveArrow_trans _ h h']; group),
    fun i => (π (c i))⁻¹ * z.1.2 i⟩, fun i j h => by
    change (π (c j))⁻¹ * z.1.2 j = π ((c j)⁻¹ * nerveArrow z.1.1 h * c i) * ((π (c i))⁻¹ * z.1.2 i)
    rw [z.2 i j h, map_mul, map_mul, map_inv]; group⟩

theorem twist_one {m : SimplexCategoryᵒᵖ} (z : (nerveCover π).obj m) : twist z (fun _ => 1) = z := by
  refine Subtype.ext (Prod.ext (nerve_ext fun i j h => ?_) (funext fun i => ?_))
  · change (1 : P)⁻¹ * nerveArrow z.1.1 h * 1 = _
    group
  · change (π 1)⁻¹ * z.1.2 i = _
    rw [map_one]; group

/-- The simplices with trivial labels come from the kernel. -/
def toKer {m : SimplexCategoryᵒᵖ} (z : (nerveCover π).obj m) (h : ∀ i, z.1.2 i = 1) :
    (nerve (SingleObj π.ker)).obj m :=
  nerveMk m (fun i j hij => ⟨nerveArrow z.1.1 hij, by
      have := z.2 i j hij
      rw [h, h, mul_one] at this
      exact this.symm⟩)
    (fun i => Subtype.ext (nerveArrow_self _ i))
    (fun i j l h h' => Subtype.ext (nerveArrow_trans _ h h'))

include hσ in
theorem twist_label {m : SimplexCategoryᵒᵖ} (z : (nerveCover π).obj m) (i : Fin (m.unop.len + 1)) :
    (twist z fun i => σ (z.1.2 i)).1.2 i = 1 := by
  change (π (σ (z.1.2 i)))⁻¹ * z.1.2 i = 1
  rw [hσ, inv_mul_cancel]

/-- The retraction to the nerve of the kernel. -/
def retract : nerveCover π ⟶ nerve (SingleObj π.ker) where
  app _ := TypeCat.ofHom fun z => toKer (twist z fun i => σ (z.1.2 i)) (twist_label σ hσ z)
  naturality _ _ _ := rfl

theorem ofKer_retract (h₁ : σ 1 = 1) : ofKer π ≫ retract σ hσ = 𝟙 _ := by
  refine NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun x => ?_)
  refine nerve_ext fun i j h => Subtype.ext ?_
  change (σ 1)⁻¹ * ((nerveArrow x h : π.ker) : P) * σ 1 = nerveArrow x h
  rw [h₁]; group

/-- The homotopy from the identity to the retraction. -/
def homotopy : nerveCover π ⊗ Δ[1] ⟶ nerveCover π where
  app _ := TypeCat.ofHom fun w => twist w.1 fun i => if stdSimplex.asOrderHom w.2 i = 0 then σ (w.1.1.2 i) else 1
  naturality _ _ _ := rfl

variable {k : Type u} [Ring k]

include hσ in
theorem quasiIso_ofKer' (h₁ : σ 1 = 1) : QuasiIso ((chains k).map (ofKer π)) := by
  have e₀ : cylinderEnd (nerveCover π) 0 ≫ homotopy σ = retract σ hσ ≫ ofKer π := by
    refine NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun z => ?_)
    refine Subtype.ext (Prod.ext rfl (funext fun i => twist_label σ hσ z i))
  have e₁ : cylinderEnd (nerveCover π) 1 ≫ homotopy σ = 𝟙 _ :=
    NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun z => twist_one z)
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have H := homologyMap_eq_of_homotopy (k := k) (homotopy (π := π) σ) i
  rw [e₀, e₁] at H
  refine ⟨HomologicalComplex.homologyMap ((chains k).map (retract σ hσ)) i, ?_, ?_⟩
  · rw [← HomologicalComplex.homologyMap_comp, ← Functor.map_comp, ofKer_retract σ hσ h₁,
      CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]
  · rw [← HomologicalComplex.homologyMap_comp, ← Functor.map_comp, H,
      CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]

/-- **The covering of the nerve of `P` given by a surjection `π` has the homology of the kernel.** -/
theorem quasiIso_ofKer (hπ : Function.Surjective π) : QuasiIso ((chains k).map (ofKer π)) := by
  choose s hs using hπ
  exact quasiIso_ofKer' (fun q => s q * (s 1)⁻¹)
    (fun q => by rw [map_mul, map_inv, hs, hs]; group) (mul_inv_cancel _)

end nerveCover

end SSet
