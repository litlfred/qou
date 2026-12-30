import MathlibExt.QuantumSL2.KauffmanSquare
import MathlibExt.QuantumSL2.PlanarOverRing
import MathlibExt.QuantumSL2.StrandTower

/-!
# The noncrossing diagrams are a basis of the maps between strands

Let `X` be an object of a monoidal category with a coform and a form that satisfy one snake identity, and let `F` be a monoidal
functor to the modules over a commutative ring `R` for which `F X` is free of rank two. Each noncrossing diagram `D` that joins
`n + m` ends in pairs gives a map `diagramHom D` from `n` to `m` strands.

* `linearIndependent_diagramHom`: the images of these maps are independent.
* `mem_span_diagramHom`: let the category be braided, let the image of the braiding of `X` be `a + s (form ≫ coform)`, and let
  `δ² - 4` and some values of Chebyshev polynomials at the loop value `δ` not be zero divisors. Then the image of every map from
  `n` to `m` strands is a combination of the images of the diagrams.
* `exists_basis_diagramHom`: if also `F` is linear and injective, the diagrams are a basis of the maps from `n` to `m` strands.
* `strandMap_eq_zero_of_odd`: for an odd number of ends the image is zero.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal Polynomial

namespace MathlibExt.QuantumSL2

universe v₁ u₁ u

section Diagrams

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] {X : C}

/-- The map of a noncrossing diagram with `m` ends and `k` strands that pass: the coform at each arc. -/
def arcHom (coev : 𝟙_ C ⟶ X ⊗ X) : ∀ {m k : ℕ}, Arc m k → (strands X k ⟶ strands X m)
  | _, _, .nil => 𝟙 _
  | _, _, .keep D => arcHom coev D ▷ X
  | _, _, .close D => strandCup coev _ ≫ arcHom coev D ▷ X

/-- The map from `n` to `m` strands of a noncrossing diagram that joins `N = n + m` ends in pairs: the last `n` ends are bent
with the form. -/
def diagramHom (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C) : ∀ (n m N : ℕ), n + m = N → Arc N 0 → (strands X n ⟶ strands X m)
  | 0, _, _, h, D => arcHom coev (cast (by rw [← h, Nat.zero_add]) D)
  | n + 1, m, N, h, D => (diagramHom coev ev n (m + 1) N (by omega) D) ▷ X ≫ strandCap ev m

variable {R : Type u} [CommRing R] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (b : Module.Basis (Fin 2) R (F.obj X))

theorem strandCup_eq_cupMap {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y) (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y)
    {w : Fin 2 × Fin 2 → R} (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) (m : ℕ) :
    (strandCup g m).hom = (strandTower b).cupMap w m := by
  refine LinearMap.ext fun v => (strandCup_apply b g hw m v).trans ?_
  rw [TensorTower.cupMap_apply]
  simp only [Fin.sum_univ_two, ← add_assoc]
  rfl

theorem strandCap_eq_capMap {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y) (e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R)) (m : ℕ) :
    (strandCap e m).hom = (strandTower b).capMap (fun x => e.hom (b x.1 ⊗ₜ[R] b x.2)) m := by
  let T := strandTower b
  have key : ∀ k l v, (strandCap e m).hom (putLast b (StrandMod Y (m + 1)) l (putLast b (StrandMod Y m) k v)) =
      (e.hom (b k ⊗ₜ[R] b l) : R) • v := fun k l v => strandCap_apply b e m k l v
  have k0 : ∀ v, (strandCap e m).hom (T.i₀ (m + 1) (T.i₀ m v)) = (e.hom (b 0 ⊗ₜ[R] b 0) : R) • v := key 0 0
  have k1 : ∀ v, (strandCap e m).hom (T.i₁ (m + 1) (T.i₀ m v)) = (e.hom (b 0 ⊗ₜ[R] b 1) : R) • v := key 0 1
  have k2 : ∀ v, (strandCap e m).hom (T.i₀ (m + 1) (T.i₁ m v)) = (e.hom (b 1 ⊗ₜ[R] b 0) : R) • v := key 1 0
  have k3 : ∀ v, (strandCap e m).hom (T.i₁ (m + 1) (T.i₁ m v)) = (e.hom (b 1 ⊗ₜ[R] b 1) : R) • v := key 1 1
  refine LinearMap.ext fun v => ?_
  conv_lhs => rw [← T.sum_eq (m + 1) v, ← T.sum_eq m (T.p₀ (m + 1) v), ← T.sum_eq m (T.p₁ (m + 1) v)]
  rw [TensorTower.capMap_apply]
  simp only [map_add, k0, k1, k2, k3]
  abel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
theorem strandMap_arcHom (coev : 𝟙_ C ⟶ X ⊗ X) {w : Fin 2 × Fin 2 → R}
    (hw : (fibreCoform F X coev).hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) : ∀ {m k : ℕ} (D : Arc m k),
    (strandMap F X (arcHom coev D)).hom = (strandTower b).arcMap w D
  | _, _, .nil => by rw [arcHom, strandMap_id]; rfl
  | _, _, .keep D => by rw [arcHom, strandMap_whisker, whiskerRight_eq b, strandMap_arcHom coev hw D]; rfl
  | _, _, .close D => by
    rw [arcHom, strandMap_comp, strandMap_whisker, strandMap_cup, ModuleCat.hom_comp, whiskerRight_eq b,
      strandMap_arcHom coev hw D, strandCup_eq_cupMap b _ hw]
    rfl

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
theorem strandMap_diagramHom (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C) {w : Fin 2 × Fin 2 → R}
    (hw : (fibreCoform F X coev).hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) :
    ∀ (n m N : ℕ) (h : n + m = N) (D : Arc N 0), (strandMap F X (diagramHom coev ev n m N h D)).hom =
      (strandTower b).bendMap w (fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2)) n m N h D
  | 0, _, _, _, _ => strandMap_arcHom F b coev hw _
  | n + 1, m, N, h, D => by
    refine (congrArg ModuleCat.Hom.hom (strandMap_comp F X (a := n + 1) (b := m + 1 + 1)
      (diagramHom coev ev n (m + 1) N (by omega) D ▷ X) (strandCap ev m))).trans ?_
    rw [strandMap_whisker, strandMap_cap, ModuleCat.hom_comp, whiskerRight_eq b,
      strandMap_diagramHom coev ev hw n (m + 1) N, strandCap_eq_capMap b]
    rfl

/-- The matrices of the image of a coform and of a form with one snake identity are inverse to each other. -/
theorem inv_of_snake (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {w : Fin 2 × Fin 2 → R}
    (hw : (fibreCoform F X coev).hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) :
    TensorTower.Inv w fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2) :=
  .of_snake (sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw)

include b in
/-- **The noncrossing diagrams are independent.** Let `F` be a monoidal functor to the modules over a commutative ring, let
`F X` be free of rank two, and let a coform and a form on `X` satisfy a snake identity. Then the images of the maps of the
noncrossing diagrams from `n` to `m` strands are independent. -/
theorem linearIndependent_diagramHom (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) (n m : ℕ) :
    LinearIndependent R fun D => (strandMap F X (diagramHom coev ev n m (n + m) rfl D)).hom := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  simp only [strandMap_diagramHom F b coev ev hw]
  exact TensorTower.linearIndependent_bendMap (inv_of_snake F b coev ev h hw) n m (n + m) rfl

end Diagrams

section Braided

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] {X : C} (b : Module.Basis (Fin 2) R (F.obj X))

/-- The data for the theorems on `TensorTower`: the operators of a further strand, for the braiding and for its inverse. -/
theorem exists_isPass (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s δ : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev))
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) {w : Fin 2 × Fin 2 → R}
    (hw : (fibreCoform F X coev).hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) :
    letI e : Fin 2 × Fin 2 → R := fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2)
    a * s = 1 ∧ δ = -(a ^ 2 + s ^ 2) ∧
      w (0, 0) * e (0, 0) + w (0, 1) * e (0, 1) + w (1, 0) * e (1, 0) + w (1, 1) * e (1, 1) = δ ∧
      (strandTower b).IsPass (kauffman a s w e) (passCoeff b (fibreEnd F X (β_ X X).hom)) ∧
      (strandTower b).IsPass (kauffman s a w e) (passCoeff b (fibreEnd F X (β_ X X).inv)) := by
  obtain ⟨e, he⟩ : ∃ e : Fin 2 × Fin 2 → R, e = fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2) := ⟨_, rfl⟩
  have hp := pairCoeff_add_smul b a s (fibreCoform F X coev) (fibreForm F X ev) w hw
  obtain ⟨h1, h2⟩ := mul_eq_one_of_braiding F X b coev ev h hc
  have h5 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
  have hd : δ = -(a ^ 2 + s ^ 2) := by rw [← h5 δ, ← hδ, h2, h5]
  have hd' : ∑ x, w x * e x = δ := by
    have h6 : ε F ≫ F.map (coev ≫ ev) ≫ η F = fibreCoform F X coev ≫ fibreForm F X ev := by simp [fibreCoform, fibreForm]
    rw [h6, coform_comp_form b _ _ w hw] at hδ
    rw [he, ← h5 δ, ← hδ, h5]
  rw [← he] at hp ⊢
  have hi : pairCoeff b (fibreEnd F X (β_ X X).inv) = kauffman s a w e := by
    obtain ⟨n, hn⟩ := pairCoeff_surjective b (kauffman s a w e)
    have h6 := comp_eq_id_of_kauffman b h1 (hd'.trans hd) ((congrArg _ hc).trans hp) hn
    rw [← hn, ← Category.id_comp n, ← fibreEnd_braiding_inv_comp F X, Category.assoc, h6, Category.comp_id]
  refine ⟨h1, hd, ?_, ?_, hi ▸ isPass_passCoeff b _⟩
  · rw [← hd', Fintype.sum_prod_type]; simp only [Fin.sum_univ_two, add_assoc]
  · rw [← hp, ← hc]; exact isPass_passCoeff b _

include b in
/-- **Every map between strands is a combination of noncrossing diagrams.** Let the image of the braiding of `X` be
`a + s (form ≫ coform)`, and let `δ² - 4` not be a zero divisor for the loop value `δ`. Let `n + m = 2l`, and let `Sⱼ₊₁(δ)`
not be a zero divisor for `j ≥ 0` with `2 (j + 2) ≤ l + 1`. -/
theorem mem_span_diagramHom (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s δ : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev))
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) {n m l : ℕ} (hl : n + m = 2 * l)
    (hS : ∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval δ ∈ nonZeroDivisors R) (f : strands X n ⟶ strands X m) :
    (strandMap F X f).hom ∈ Submodule.span R (Set.range fun D => (strandMap F X (diagramHom coev ev n m (n + m) rfl D)).hom) := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  obtain ⟨h1, h2, h3, p, p'⟩ := exists_isPass F b coev ev h hc hδ hw
  simp only [strandMap_diagramHom F b coev ev hw]
  exact TensorTower.mem_span_of_isPass (inv_of_snake F b coev ev h hw) h1 h3 h2 h4 p p' hl hS
    (passCoeff_comm b (strandMap_natural F X f)) (passCoeff_comm b (strandMap_natural_inv F X f))

include b in
/-- If `n + m` is odd, and `Sⱼ₊₁(δ) - Sⱼ(δ)` is not a zero divisor for `j ≥ 0` with `3 (2 j + 3) ≤ n + m + 2`, the image is zero. -/
theorem strandMap_eq_zero_of_odd (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s δ : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev))
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) {n m : ℕ} (hl : (n + m) % 2 = 1)
    (hS : ∀ j : ℕ, 3 * (2 * j + 3) ≤ n + m + 2 →
      (Chebyshev.S R (j + 1)).eval δ - (Chebyshev.S R j).eval δ ∈ nonZeroDivisors R) (f : strands X n ⟶ strands X m) :
    strandMap F X f = 0 := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  obtain ⟨h1, h2, h3, p, p'⟩ := exists_isPass F b coev ev h hc hδ hw
  exact ModuleCat.hom_ext (TensorTower.eq_zero_of_isPass (inv_of_snake F b coev ev h hw) h1 h3 h2 h4 p p' hl
    (fun j hj => hS j (by omega)) (passCoeff_comm b (strandMap_natural F X f)) (passCoeff_comm b (strandMap_natural_inv F X f)))

variable [Preadditive C] [Linear R C] [F.Additive] [F.Linear R]

include b in
/-- **The noncrossing diagrams are a basis of the maps between strands**, if also the category and `F` are linear and `F` is
injective on the maps from `n` to `m` strands. -/
theorem exists_basis_diagramHom (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s δ : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev))
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) {n m l : ℕ} (hl : n + m = 2 * l)
    (hS : ∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval δ ∈ nonZeroDivisors R)
    (hF : ∀ f g : strands X n ⟶ strands X m, F.map f = F.map g → f = g) :
    ∃ B : Module.Basis (Arc (n + m) 0) R (strands X n ⟶ strands X m), ∀ D, B D = diagramHom coev ev n m (n + m) rfl D := by
  let Φ : (strands X n ⟶ strands X m) →ₗ[R] (StrandMod (F.obj X) n →ₗ[R] StrandMod (F.obj X) m) :=
    { toFun := fun f => (strandMap F X f).hom
      map_add' := fun f g => by simp [strandMap]
      map_smul' := fun r f => by rw [strandMap_smul]; rfl }
  have hΦ : Function.Injective Φ := fun f g hfg => hF f g (by
    have := congrArg (fun t => (strandsIso F X n).hom ≫ t ≫ (strandsIso F X m).inv)
      (ModuleCat.hom_ext (show (strandMap F X f).hom = (strandMap F X g).hom from hfg))
    simpa [strandMap] using this)
  refine ⟨.mk (LinearIndependent.of_comp Φ (linearIndependent_diagramHom F b coev ev h n m)) fun f _ => ?_, fun D => ?_⟩
  · obtain ⟨t, ht⟩ := (Submodule.mem_span_range_iff_exists_fun R).1 (mem_span_diagramHom F b coev ev h hc hδ h4 hl hS f)
    refine (Submodule.mem_span_range_iff_exists_fun R).2 ⟨t, hΦ ?_⟩
    rw [map_sum]
    simp only [map_smul]
    exact ht
  · exact Module.Basis.mk_apply _ _ _

end Braided

end MathlibExt.QuantumSL2
