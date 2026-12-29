import MathlibExt.FibreIsom
import MathlibExt.FibreExact
import Mathlib.RingTheory.Flat.EquationalCriterion
import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Two exact fibre functors are locally isomorphic

Let `C` be an abelian `R`-linear monoidal category over a commutative ring `R`, and let `F`, `G` be exact
fibre functors. A symbol `t_X(ψ, x)` vanishes in `Iso F G` exactly when `x` comes from an object on whose
image `ψ` is zero (`tc_eq_zero_iff`). It follows that `Iso F G` is flat (`flat`), and faithfully flat if `G`
is faithful (`faithfullyFlat`). No hypothesis on the ring `R` is needed.

The pairs `(Z, z)` with `z ∈ G Z` form a cofiltered category (`FibreExact`), and a relation between symbols
can be read over one such pair.
-/

set_option autoImplicit false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits TensorProduct Module FibreCoend

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [Abelian C]
  [Linear R C] {F G : FibreFunctor.{w, v, u} R C}

/-! ## Presentations over one vector -/

variable (F) in
/-- The symbols `t_X(ψ, x)` together with a morphism that carries `z` to `x`. -/
abbrev Over {Z : C} (z : G.obj Z) := Σ s : Sym F G, {g : Z ⟶ s.1 // G.map g z = s.2.2}

/-- The functional on `F Z` of a symbol over `z`. -/
def Over.val {Z : C} {z : G.obj Z} (o : Over F z) : Dual R (F.obj Z) := o.1.2.1 ∘ₗ F.map o.2.1

/-- A linear combination of symbols is *trivial* if all its vectors come from one vector `z ∈ G Z` in
such a way that the combination of the functionals on `F Z` is zero. -/
def Trivial (s : Sym F G →₀ R) : Prop :=
  ∃ (Z : C) (z : G.obj Z) (σ : Over F z →₀ R),
    σ.mapDomain Sigma.fst = s ∧ Finsupp.linearCombination R Over.val σ = 0

/-- Pull back along a morphism. -/
def Over.pull {Z W : C} {z : G.obj Z} {w : G.obj W} (p : W ⟶ Z) (hp : G.map p w = z) (o : Over F z) :
    Over F w := ⟨o.1, p ≫ o.2.1, by rw [G.map_comp, hp, o.2.2]⟩

omit [Abelian C] [Linear R C] in
theorem linearCombination_pull {Z W : C} {z : G.obj Z} {w : G.obj W} (p : W ⟶ Z)
    (hp : G.map p w = z) (σ : Over F z →₀ R) :
    Finsupp.linearCombination R Over.val (σ.mapDomain (Over.pull p hp)) =
      (Finsupp.linearCombination R Over.val σ) ∘ₗ F.map p := by
  rw [Finsupp.linearCombination_mapDomain]
  induction σ using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, ha, hb, LinearMap.add_comp]
  | single o r =>
    simp only [Finsupp.linearCombination_single, LinearMap.smul_comp, Function.comp_apply]
    congr 1
    exact LinearMap.ext fun x => congrArg o.1.2.1 (F.map_comp _ _ x)

omit [Abelian C] [Linear R C] in
theorem mapDomain_pull {Z W : C} {z : G.obj Z} {w : G.obj W} (p : W ⟶ Z)
    (hp : G.map p w = z) (σ : Over F z →₀ R) :
    (σ.mapDomain (Over.pull p hp)).mapDomain Sigma.fst = σ.mapDomain Sigma.fst := by
  rw [← Finsupp.mapDomain_comp]; rfl

section

variable (hF : F.IsExact) (hG : G.IsExact)

include hF hG

omit hF in
theorem Trivial.add {s t : Sym F G →₀ R} (hs : Trivial s) (ht : Trivial t) : Trivial (s + t) := by
  obtain ⟨Z, z, σ, rfl, h1⟩ := hs
  obtain ⟨W, w, τ, rfl, h2⟩ := ht
  obtain ⟨u, hz, hw⟩ := hG.exists_biprod z w
  refine ⟨_, u, σ.mapDomain (Over.pull _ hz) + τ.mapDomain (Over.pull _ hw), ?_, ?_⟩
  · rw [Finsupp.mapDomain_add, mapDomain_pull, mapDomain_pull]
  · rw [map_add, linearCombination_pull, linearCombination_pull, h1, h2, LinearMap.zero_comp,
      LinearMap.zero_comp, add_zero]

omit hF hG [Abelian C] [Linear R C] in
theorem Trivial.smul {s : Sym F G →₀ R} (r : R) (hs : Trivial s) : Trivial (r • s) := by
  obtain ⟨Z, z, σ, rfl, h1⟩ := hs
  exact ⟨Z, z, r • σ, Finsupp.mapDomain_smul _ _, by rw [map_smul, h1, smul_zero]⟩

theorem trivial_of_rel {s : Sym F G →₀ R} (hs : Rel F G s) : Trivial s := by
  cases hs with
  | add_left X ψ φ x =>
    refine ⟨X, x, .single ⟨⟨X, ψ + φ, x⟩, 𝟙 X, G.map_id _ _⟩ 1 -
      (.single ⟨⟨X, ψ, x⟩, 𝟙 X, G.map_id _ _⟩ 1 + .single ⟨⟨X, φ, x⟩, 𝟙 X, G.map_id _ _⟩ 1), ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val]
  | smul_left X r ψ x =>
    refine ⟨X, x, .single ⟨⟨X, r • ψ, x⟩, 𝟙 X, G.map_id _ _⟩ 1 -
      r • .single ⟨⟨X, ψ, x⟩, 𝟙 X, G.map_id _ _⟩ 1, ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val]
  | add_right X ψ x y =>
    obtain ⟨z, hx, hy⟩ := hG.exists_biprod x y
    refine ⟨_, z, .single ⟨⟨X, ψ, x + y⟩, biprod.fst + biprod.snd, by rw [hG.map_add, hx, hy]⟩ 1 -
      (.single ⟨⟨X, ψ, x⟩, biprod.fst, hx⟩ 1 + .single ⟨⟨X, ψ, y⟩, biprod.snd, hy⟩ 1), ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val, hF.map_add]
  | smul_right X r ψ x =>
    refine ⟨X, x, .single ⟨⟨X, ψ, r • x⟩, r • 𝟙 X, by rw [hG.map_smul, G.map_id]⟩ 1 -
      r • .single ⟨⟨X, ψ, x⟩, 𝟙 X, G.map_id _ _⟩ 1, ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val, hF.map_smul]
  | dinat f ψ x =>
    refine ⟨_, x, .single ⟨⟨_, ψ ∘ₗ F.map f, x⟩, 𝟙 _, G.map_id _ _⟩ 1 -
      .single ⟨⟨_, ψ, G.map f x⟩, f, rfl⟩ 1, ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val, F.map_id]

/-- A combination of symbols that vanishes in the coend is trivial. -/
theorem trivial_of_mem {s : Sym F G →₀ R} (hs : s ∈ Submodule.span R {a | Rel F G a}) : Trivial s := by
  induction hs using Submodule.span_induction with
  | mem s hs => exact trivial_of_rel hF hG hs
  | zero => exact ⟨𝟙_ C, 0, 0, by simp, by simp⟩
  | add s t _ _ hs ht => exact hs.add hG ht
  | smul r s _ hs => exact hs.smul r

/-- **A matrix coefficient vanishes exactly when `x` comes from an object on which `ψ` is zero.** -/
theorem tc_eq_zero_iff {X : C} {ψ : Dual R (F.obj X)} {x : G.obj X} :
    tc X ψ x = 0 ↔ ∃ (Z : C) (p : Z ⟶ X) (z : G.obj Z), G.map p z = x ∧ ψ ∘ₗ F.map p = 0 := by
  constructor
  swap
  · rintro ⟨Z, p, z, rfl, h⟩
    rw [← tc_dinat, h, map_zero, LinearMap.zero_apply]
  intro h
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact ⟨X, 𝟙 X, x, G.map_id _ _, LinearMap.ext fun _ => Subsingleton.elim _ _⟩
  obtain ⟨Z, z, σ, hσ, h0⟩ := trivial_of_mem hF hG ((Submodule.Quotient.mk_eq_zero _).1 h)
  -- equalise the morphisms that belong to the same symbol
  obtain ⟨W, p, w, hw, hp⟩ := hG.exists_equalize z (σ.support ×ˢ σ.support)
    (fun o => o.2.1 = o.1.1) (fun o => o.1.1.1) (fun o _ => o.1.2.1)
    (fun o h => o.2.2.1 ≫ eqToHom (by rw [h])) (by
      rintro ⟨⟨s, g, hg⟩, ⟨t, g', hg'⟩⟩ h -
      obtain rfl : t = s := h
      beta_reduce
      rw [eqToHom_refl, Category.comp_id, hg, hg'])
  -- after that the functional depends only on the symbol
  have hu : ∀ o ∈ σ.support, ∀ o' ∈ σ.support, o.1 = o'.1 →
      (Over.pull p hw o).val = (Over.pull p hw o').val := by
    rintro ⟨s, g, hg⟩ ho ⟨s', g', hg'⟩ ho' h
    obtain rfl : s = s' := h
    have := hp (⟨s, g, hg⟩, ⟨s, g', hg'⟩) rfl (Finset.mem_product.2 ⟨ho, ho'⟩)
    simp only [eqToHom_refl, Category.comp_id] at this
    simp only [Over.val, Over.pull, this]
  let φ : Sym F G → Dual R (F.obj W) :=
    Function.extend (fun o : σ.support => o.1.1) (fun o => (Over.pull p hw o.1).val) 0
  have hφ : ∀ o ∈ σ.support, (Over.pull p hw o).val = φ o.1 := fun o ho =>
    (Function.FactorsThrough.extend_apply (f := fun o : σ.support => o.1.1)
      (g := fun o : σ.support => (Over.pull p hw o.1).val)
      (fun a b hab => hu a.1 a.2 b.1 b.2 hab) 0 ⟨o, ho⟩).symm
  have h1 : Finsupp.linearCombination R φ (σ.mapDomain Sigma.fst) = 0 := by
    have h2 := linearCombination_pull p hw σ
    rw [h0, LinearMap.zero_comp, Finsupp.linearCombination_mapDomain] at h2
    rw [Finsupp.linearCombination_mapDomain, ← h2, Finsupp.linearCombination_apply,
      Finsupp.linearCombination_apply]
    exact Finsupp.sum_congr fun o ho => by rw [Function.comp_apply, Function.comp_apply, hφ o ho]
  rw [hσ, Finsupp.linearCombination_single, one_smul] at h1
  -- the symbol occurs, because its coefficient is `1`
  have h3 : ∃ o ∈ σ.support, o.1 = ⟨X, ψ, x⟩ := by
    by_contra hc
    push_neg at hc
    have h5 : (σ.mapDomain Sigma.fst) ⟨X, ψ, x⟩ = 0 := by
      rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum]
      exact Finset.sum_eq_zero fun o ho => Finsupp.single_eq_of_ne' (hc o ho)
    rw [hσ, Finsupp.single_eq_same] at h5
    exact one_ne_zero h5
  obtain ⟨⟨s, g, hg⟩, ho, rfl⟩ := h3
  refine ⟨W, p ≫ g, w, by rw [G.map_comp, hw, hg], ?_⟩
  exact (hφ _ ho).trans h1

/-- Finitely many functionals at once. -/
theorem exists_of_forall_tc_eq_zero {X : C} {ι : Type*} (S : Finset ι) (ψ : ι → Dual R (F.obj X))
    {x : G.obj X} (h : ∀ i ∈ S, tc X (ψ i) x = 0) :
    ∃ (Z : C) (p : Z ⟶ X) (z : G.obj Z), G.map p z = x ∧ ∀ i ∈ S, ψ i ∘ₗ F.map p = 0 := by
  induction S using Finset.cons_induction with
  | empty => exact ⟨X, 𝟙 X, x, G.map_id _ _, by simp⟩
  | cons i S hS ih =>
    obtain ⟨Z, p, z, hz, hp⟩ := ih fun j hj => h j (Finset.mem_cons_of_mem hj)
    have h1 : tc Z (ψ i ∘ₗ F.map p) z = 0 := by
      rw [tc_dinat, hz, h i (Finset.mem_cons_self i S)]
    obtain ⟨W, r, w, hw, hr⟩ := (tc_eq_zero_iff hF hG).1 h1
    refine ⟨W, r ≫ p, w, by rw [G.map_comp, hw, hz], fun j hj => LinearMap.ext fun y => ?_⟩
    simp only [LinearMap.comp_apply, F.map_comp, LinearMap.zero_apply]
    rcases Finset.mem_cons.1 hj with rfl | hj
    · exact LinearMap.congr_fun hr y
    · exact LinearMap.congr_fun (hp j hj) _

omit hF in
/-- Every element is one symbol. -/
theorem exists_tc (a : Iso F G) : ∃ (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X), tc X ψ x = a := by
  induction a using induction with
  | h0 => exact ⟨𝟙_ C, 0, 0, by simp⟩
  | h X ψ x => exact ⟨X, ψ, x, rfl⟩
  | ha a b ha hb =>
    obtain ⟨X, ψ, x, rfl⟩ := ha
    obtain ⟨Y, φ, y, rfl⟩ := hb
    obtain ⟨z, hx, hy⟩ := hG.exists_biprod x y
    refine ⟨X ⊞ Y, ψ ∘ₗ F.map biprod.fst + φ ∘ₗ F.map biprod.snd, z, ?_⟩
    rw [map_add, LinearMap.add_apply, tc_dinat, tc_dinat, hx, hy]

omit hF in
/-- Finitely many elements are symbols with one object and one vector. -/
theorem exists_tc_family {n : ℕ} (a : Fin n → Iso F G) :
    ∃ (X : C) (ψ : Fin n → Dual R (F.obj X)) (x : G.obj X), ∀ i, tc X (ψ i) x = a i := by
  induction n with
  | zero => exact ⟨𝟙_ C, fun _ => 0, 0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨X, ψ, x, h⟩ := ih fun i => a i.castSucc
    obtain ⟨Y, φ, y, hy⟩ := exists_tc hG (a (Fin.last n))
    obtain ⟨z, hz1, hz2⟩ := hG.exists_biprod x y
    refine ⟨X ⊞ Y, Fin.lastCases (φ ∘ₗ F.map biprod.snd) fun i => ψ i ∘ₗ F.map biprod.fst, z,
      fun i => ?_⟩
    beta_reduce
    induction i using Fin.lastCases with
    | last => rw [Fin.lastCases_last, tc_dinat, hz2, hy]
    | cast i => rw [Fin.lastCases_castSucc, tc_dinat, hz1, h]

/-- **The algebra of isomorphisms of two exact fibre functors is a flat module**, over every
commutative ring. -/
theorem flat : Module.Flat R (Iso F G) := by
  refine Module.Flat.of_forall_isTrivialRelation fun {l f a} h => ?_
  obtain ⟨X, ψ, x, hx⟩ := exists_tc_family hG a
  have h0 : tc X (∑ i, f i • ψ i) x = 0 := by
    rw [← h]; simp [hx]
  obtain ⟨Z, p, z, rfl, hp⟩ := (tc_eq_zero_iff hF hG).1 h0
  let e := Fintype.equivFin (F.idx Z)
  refine ⟨_, fun i j => ψ i (F.map p (F.e Z (e.symm j))), fun j => tc Z (F.e' Z (e.symm j)) z,
    fun i => ?_, fun j => ?_⟩
  · rw [← hx, ← tc_dinat, ← F.sum_e' Z (ψ i ∘ₗ F.map p), ← e.symm.sum_comp]
    simp
  · simpa using LinearMap.congr_fun hp (F.e Z (e.symm j))

omit hF in
/-- An element of `𝔪 · Iso F G` is a symbol whose functional has values in `𝔪`. -/
theorem exists_tc_of_mem_smul (I : Ideal R) {a : Iso F G}
    (ha : a ∈ I • (⊤ : Submodule R (Iso F G))) :
    ∃ (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X), (∀ y, ψ y ∈ I) ∧ tc X ψ x = a := by
  refine Submodule.smul_induction_on (p := fun a => ∃ (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X),
    (∀ y, ψ y ∈ I) ∧ tc X ψ x = a) ha (fun r hr a _ => ?_) (fun a b ha hb => ?_)
  · obtain ⟨X, ψ, x, rfl⟩ := exists_tc hG a
    exact ⟨X, r • ψ, x, fun y => I.mul_mem_right _ hr, by rw [map_smul, LinearMap.smul_apply]⟩
  · obtain ⟨X, ψ, x, hψ, rfl⟩ := ha
    obtain ⟨Y, φ, y, hφ, rfl⟩ := hb
    obtain ⟨z, hx, hy⟩ := hG.exists_biprod x y
    refine ⟨X ⊞ Y, ψ ∘ₗ F.map biprod.fst + φ ∘ₗ F.map biprod.snd, z,
      fun y => I.add_mem (hψ _) (hφ _), ?_⟩
    rw [map_add, LinearMap.add_apply, tc_dinat, tc_dinat, hx, hy]

/-- **The algebra of isomorphisms of two exact fibre functors is faithfully flat**, if `G` is
faithful. -/
theorem faithfullyFlat (hf : ∀ {X Y : C} (f g : X ⟶ Y), (∀ x, G.map f x = G.map g x) → f = g) :
    Module.FaithfullyFlat R (Iso F G) := by
  haveI := flat hF hG
  refine ⟨fun m hm htop => ?_⟩
  have h1m : (1 : Iso F G) ∈ m • (⊤ : Submodule R (Iso F G)) := by rw [htop]; trivial
  obtain ⟨X, ψ, x, hψ, h1⟩ := exists_tc_of_mem_smul (F := F) hG m h1m
  obtain ⟨y, hy, hx⟩ := hG.exists_biprod (G.unit 1) x
  have h0 : tc (F := F) (𝟙_ C ⊞ X)
      (F.unit.symm.toLinearMap ∘ₗ F.map biprod.fst - ψ ∘ₗ F.map biprod.snd) y = 0 := by
    rw [map_sub, LinearMap.sub_apply, tc_dinat, tc_dinat, hy, hx, h1, one_def, sub_self]
  obtain ⟨Z, p, z, hz, hp⟩ := (tc_eq_zero_iff hF hG).1 h0
  have h2 : G.map (p ≫ biprod.fst) z = G.unit 1 := by rw [G.map_comp, hz, hy]
  haveI : Epi (p ≫ biprod.fst) := Preadditive.epi_of_cancel_zero _ fun {W} g hg => hf _ _ fun u => by
    obtain ⟨r, rfl⟩ := G.unit.surjective u
    have h3 : G.unit r = r • G.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
    rw [h3, map_smul, ← h2, ← G.map_comp, hg, hG.map_zero, hG.map_zero, smul_zero]
  obtain ⟨v, hv⟩ := hF.surjective (p ≫ biprod.fst) (F.unit 1)
  have h4 := LinearMap.congr_fun hp v
  simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.zero_apply, sub_eq_zero,
    ← F.map_comp, hv, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at h4
  exact hm.ne_top ((Ideal.eq_top_iff_one m).2 (h4 ▸ hψ _))

end

end MathlibExt.FibreIsom
