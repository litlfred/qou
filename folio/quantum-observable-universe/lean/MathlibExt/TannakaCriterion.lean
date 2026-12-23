import MathlibExt.FibreCoendFunctional
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Homology.ShortComplex.Abelian
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.RingTheory.Flat.EquationalCriterion

/-!
# When a matrix coefficient vanishes

Let `C` be an abelian `R`-linear monoidal category and `F` an exact linear fibre functor
(`FibreFunctor.IsExact`). A matrix coefficient `t_X(ψ, x)` of the coend vanishes only for the evident
reason: there is a morphism `p : Z ⟶ X` such that `x` comes from `F Z` and `ψ` is zero on the image
of `F Z` (`coeff_eq_zero_iff`). It follows that the coend is a flat module (`flat`).

The proof uses that the pairs `(Z, z)` with `z ∈ F Z` form a cofiltered category: two pairs are
dominated by their direct sum, and two morphisms that agree on `z` are equalised by a kernel. No
hypothesis on the commutative ring `R` is needed.
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory Limits TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [Abelian C]
  [Linear R C] (F : FibreFunctor.{w, v, u} R C)

/-- The fibre functor is linear and exact. -/
structure FibreFunctor.IsExact : Prop where
  map_add : ∀ {X Y : C} (f g : X ⟶ Y) (x : F.obj X), F.map (f + g) x = F.map f x + F.map g x
  map_smul : ∀ {X Y : C} (r : R) (f : X ⟶ Y) (x : F.obj X), F.map (r • f) x = r • F.map f x
  exact : ∀ S : ShortComplex C, S.Exact → Function.Exact (F.map S.f) (F.map S.g)

variable {F}

namespace FibreFunctor.IsExact

variable (hF : F.IsExact)

include hF

theorem map_zero {X Y : C} (x : F.obj X) : F.map (0 : X ⟶ Y) x = 0 := by
  have h := hF.map_smul (0 : R) (0 : X ⟶ Y) x
  rwa [zero_smul, zero_smul] at h

theorem map_neg {X Y : C} (f : X ⟶ Y) (x : F.obj X) : F.map (-f) x = -F.map f x := by
  have h := hF.map_add f (-f) x
  rw [add_neg_cancel, hF.map_zero] at h
  exact (neg_eq_of_add_eq_zero_right h.symm).symm

theorem map_sub {X Y : C} (f g : X ⟶ Y) (x : F.obj X) : F.map (f - g) x = F.map f x - F.map g x := by
  rw [sub_eq_add_neg, hF.map_add, hF.map_neg, sub_eq_add_neg]

theorem exists_kernel {X Y : C} (f : X ⟶ Y) {x : F.obj X} (hx : F.map f x = 0) :
    ∃ k, F.map (kernel.ι f) k = x :=
  (hF.exact (ShortComplex.mk (kernel.ι f) f (kernel.condition f))
    (ShortComplex.exact_of_f_is_kernel _ (kernelIsKernel f)) x).1 hx

theorem injective {X Y : C} (f : X ⟶ Y) [Mono f] : Function.Injective (F.map f) := by
  have h := hF.exact (ShortComplex.mk (0 : X ⟶ X) f zero_comp)
    ((ShortComplex.exact_iff_mono _ rfl).2 ‹_›)
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  obtain ⟨y, hy⟩ := (h x).1 hx
  rw [← hy]
  exact hF.map_zero y

theorem surjective {X Y : C} (f : X ⟶ Y) [Epi f] : Function.Surjective (F.map f) := fun y =>
  (hF.exact (ShortComplex.mk f (0 : Y ⟶ Y) comp_zero)
    ((ShortComplex.exact_iff_epi _ rfl).2 ‹_›) y).1 (hF.map_zero y)

/-- Two vectors come from one vector of the direct sum. -/
theorem exists_biprod {X Y : C} (x : F.obj X) (y : F.obj Y) : ∃ z : F.obj (X ⊞ Y),
    F.map biprod.fst z = x ∧ F.map biprod.snd z = y := by
  refine ⟨F.map biprod.inl x + F.map biprod.inr y, ?_, ?_⟩ <;>
    simp [← F.map_comp, F.map_id, hF.map_zero]

/-- Finitely many pairs of morphisms that agree on `z` are equalised by one morphism whose image
contains `z`. The pairs are given under a condition `P i`. -/
theorem exists_equalize {Z : C} (z : F.obj Z) {ι : Type*} (S : Finset ι) (P : ι → Prop) (X : ι → C)
    (a b : ∀ i, P i → (Z ⟶ X i)) (h : ∀ i hi, i ∈ S → F.map (a i hi) z = F.map (b i hi) z) :
    ∃ (W : C) (p : W ⟶ Z) (w : F.obj W), F.map p w = z ∧ ∀ i hi, i ∈ S → p ≫ a i hi = p ≫ b i hi := by
  induction S using Finset.cons_induction with
  | empty => exact ⟨Z, 𝟙 Z, z, F.map_id _ _, by simp⟩
  | cons i S hS ih =>
    obtain ⟨W, p, w, hw, hp⟩ := ih fun j hj hjS => h j hj (Finset.mem_cons_of_mem hjS)
    by_cases hi : P i
    · obtain ⟨k, hk⟩ := hF.exists_kernel (p ≫ a i hi - p ≫ b i hi) (x := w) (by
        rw [hF.map_sub, F.map_comp, F.map_comp, hw, h i hi (Finset.mem_cons_self i S), sub_self])
      refine ⟨kernel (p ≫ a i hi - p ≫ b i hi), kernel.ι (p ≫ a i hi - p ≫ b i hi) ≫ p, k,
        by rw [F.map_comp, hk, hw], fun j hj hjS => ?_⟩
      rcases Finset.mem_cons.1 hjS with rfl | hjS
      · have hk := kernel.condition (p ≫ a j hj - p ≫ b j hj)
        rw [Preadditive.comp_sub] at hk
        rw [Category.assoc, Category.assoc]
        exact sub_eq_zero.1 hk
      · rw [Category.assoc, Category.assoc, hp j hj hjS]
    · refine ⟨W, p, w, hw, fun j hj hjS => ?_⟩
      rcases Finset.mem_cons.1 hjS with rfl | hjS
      · exact absurd hj hi
      · exact hp j hj hjS

end FibreFunctor.IsExact

/-! ## Presentations over one vector -/

/-- The symbols `t_X(ψ, x)` together with a morphism that carries `z` to `x`. -/
abbrev Over {Z : C} (z : F.obj Z) := Σ s : Sym F, {g : Z ⟶ s.1 // F.map g z = s.2.2}

/-- The functional on `F Z` of a symbol over `z`. -/
def Over.val {Z : C} {z : F.obj Z} (o : Over z) : Dual R (F.obj Z) := o.1.2.1 ∘ₗ F.map o.2.1

/-- A linear combination of symbols is *trivial* if all its vectors come from one vector `z ∈ F Z` in
such a way that the combination of the functionals on `F Z` is zero. -/
def Trivial (s : Sym F →₀ R) : Prop :=
  ∃ (Z : C) (z : F.obj Z) (σ : Over z →₀ R),
    σ.mapDomain Sigma.fst = s ∧ Finsupp.linearCombination R Over.val σ = 0

/-- Pull back along a morphism. -/
def Over.pull {Z W : C} {z : F.obj Z} {w : F.obj W} (p : W ⟶ Z) (hp : F.map p w = z) (o : Over z) :
    Over w := ⟨o.1, p ≫ o.2.1, by rw [F.map_comp, hp, o.2.2]⟩

omit [Abelian C] [Linear R C] in
theorem linearCombination_pull {Z W : C} {z : F.obj Z} {w : F.obj W} (p : W ⟶ Z)
    (hp : F.map p w = z) (σ : Over z →₀ R) :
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
theorem mapDomain_pull {Z W : C} {z : F.obj Z} {w : F.obj W} (p : W ⟶ Z)
    (hp : F.map p w = z) (σ : Over z →₀ R) :
    (σ.mapDomain (Over.pull p hp)).mapDomain Sigma.fst = σ.mapDomain Sigma.fst := by
  rw [← Finsupp.mapDomain_comp]; rfl

section

variable (hF : F.IsExact)

include hF

theorem Trivial.add {s t : Sym F →₀ R} (hs : Trivial s) (ht : Trivial t) : Trivial (s + t) := by
  obtain ⟨Z, z, σ, rfl, h1⟩ := hs
  obtain ⟨W, w, τ, rfl, h2⟩ := ht
  obtain ⟨u, hz, hw⟩ := hF.exists_biprod z w
  refine ⟨_, u, σ.mapDomain (Over.pull _ hz) + τ.mapDomain (Over.pull _ hw), ?_, ?_⟩
  · rw [Finsupp.mapDomain_add, mapDomain_pull, mapDomain_pull]
  · rw [map_add, linearCombination_pull, linearCombination_pull, h1, h2, LinearMap.zero_comp,
      LinearMap.zero_comp, add_zero]

omit hF [Abelian C] [Linear R C] in
theorem Trivial.smul {s : Sym F →₀ R} (r : R) (hs : Trivial s) : Trivial (r • s) := by
  obtain ⟨Z, z, σ, rfl, h1⟩ := hs
  exact ⟨Z, z, r • σ, Finsupp.mapDomain_smul _ _, by rw [map_smul, h1, smul_zero]⟩

theorem trivial_of_rel {s : Sym F →₀ R} (hs : Rel F s) : Trivial s := by
  cases hs with
  | add_left X ψ φ x =>
    refine ⟨X, x, .single ⟨⟨X, ψ + φ, x⟩, 𝟙 X, F.map_id _ _⟩ 1 -
      (.single ⟨⟨X, ψ, x⟩, 𝟙 X, F.map_id _ _⟩ 1 + .single ⟨⟨X, φ, x⟩, 𝟙 X, F.map_id _ _⟩ 1), ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val]
  | smul_left X r ψ x =>
    refine ⟨X, x, .single ⟨⟨X, r • ψ, x⟩, 𝟙 X, F.map_id _ _⟩ 1 -
      r • .single ⟨⟨X, ψ, x⟩, 𝟙 X, F.map_id _ _⟩ 1, ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val]
  | add_right X ψ x y =>
    obtain ⟨z, hx, hy⟩ := hF.exists_biprod x y
    refine ⟨_, z, .single ⟨⟨X, ψ, x + y⟩, biprod.fst + biprod.snd, by rw [hF.map_add, hx, hy]⟩ 1 -
      (.single ⟨⟨X, ψ, x⟩, biprod.fst, hx⟩ 1 + .single ⟨⟨X, ψ, y⟩, biprod.snd, hy⟩ 1), ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val, hF.map_add]
  | smul_right X r ψ x =>
    refine ⟨X, x, .single ⟨⟨X, ψ, r • x⟩, r • 𝟙 X, by rw [hF.map_smul, F.map_id]⟩ 1 -
      r • .single ⟨⟨X, ψ, x⟩, 𝟙 X, F.map_id _ _⟩ 1, ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val, hF.map_smul]
  | dinat f ψ x =>
    refine ⟨_, x, .single ⟨⟨_, ψ ∘ₗ F.map f, x⟩, 𝟙 _, F.map_id _ _⟩ 1 -
      .single ⟨⟨_, ψ, F.map f x⟩, f, rfl⟩ 1, ?_, ?_⟩
    · simp [sub_eq_add_neg, Finsupp.mapDomain_add, ← Finsupp.single_neg]
    · ext y; simp [Over.val, F.map_id]

/-- A combination of symbols that vanishes in the coend is trivial. -/
theorem trivial_of_mem {s : Sym F →₀ R} (hs : s ∈ Submodule.span R {a | Rel F a}) : Trivial s := by
  induction hs using Submodule.span_induction with
  | mem s hs => exact trivial_of_rel hF hs
  | zero => exact ⟨𝟙_ C, 0, 0, by simp, by simp⟩
  | add s t _ _ hs ht => exact hs.add hF ht
  | smul r s _ hs => exact hs.smul r

/-- **A matrix coefficient vanishes exactly when `x` comes from an object on which `ψ` is zero.** -/
theorem coeff_eq_zero_iff {X : C} {ψ : Dual R (F.obj X)} {x : F.obj X} :
    coeff X ψ x = 0 ↔ ∃ (Z : C) (p : Z ⟶ X) (z : F.obj Z), F.map p z = x ∧ ψ ∘ₗ F.map p = 0 := by
  constructor
  swap
  · rintro ⟨Z, p, z, rfl, h⟩
    rw [← coeff_dinat, h, map_zero, LinearMap.zero_apply]
  intro h
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact ⟨X, 𝟙 X, x, F.map_id _ _, LinearMap.ext fun _ => Subsingleton.elim _ _⟩
  obtain ⟨Z, z, σ, hσ, h0⟩ := trivial_of_mem hF ((Submodule.Quotient.mk_eq_zero _).1 h)
  -- equalise the morphisms that belong to the same symbol
  obtain ⟨W, p, w, hw, hp⟩ := hF.exists_equalize z (σ.support ×ˢ σ.support)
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
  let φ : Sym F → Dual R (F.obj W) :=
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
  refine ⟨W, p ≫ g, w, by rw [F.map_comp, hw, hg], ?_⟩
  exact (hφ _ ho).trans h1

/-- Finitely many functionals at once. -/
theorem exists_of_forall_coeff_eq_zero {X : C} {ι : Type*} (S : Finset ι) (ψ : ι → Dual R (F.obj X))
    {x : F.obj X} (h : ∀ i ∈ S, coeff X (ψ i) x = 0) :
    ∃ (Z : C) (p : Z ⟶ X) (z : F.obj Z), F.map p z = x ∧ ∀ i ∈ S, ψ i ∘ₗ F.map p = 0 := by
  induction S using Finset.cons_induction with
  | empty => exact ⟨X, 𝟙 X, x, F.map_id _ _, by simp⟩
  | cons i S hS ih =>
    obtain ⟨Z, p, z, hz, hp⟩ := ih fun j hj => h j (Finset.mem_cons_of_mem hj)
    have h1 : coeff Z (ψ i ∘ₗ F.map p) z = 0 := by
      rw [coeff_dinat, hz, h i (Finset.mem_cons_self i S)]
    obtain ⟨W, r, w, hw, hr⟩ := (coeff_eq_zero_iff hF).1 h1
    refine ⟨W, r ≫ p, w, by rw [F.map_comp, hw, hz], fun j hj => LinearMap.ext fun y => ?_⟩
    simp only [LinearMap.comp_apply, F.map_comp, LinearMap.zero_apply]
    rcases Finset.mem_cons.1 hj with rfl | hj
    · exact LinearMap.congr_fun hr y
    · exact LinearMap.congr_fun (hp j hj) _

/-- Every element of the coend is one matrix coefficient. -/
theorem exists_coeff (a : Coend F) : ∃ (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X), coeff X ψ x = a := by
  induction a using coend_induction with
  | h0 => exact ⟨𝟙_ C, 0, 0, by simp⟩
  | h X ψ x => exact ⟨X, ψ, x, rfl⟩
  | ha a b ha hb =>
    obtain ⟨X, ψ, x, rfl⟩ := ha
    obtain ⟨Y, φ, y, rfl⟩ := hb
    obtain ⟨z, hx, hy⟩ := hF.exists_biprod x y
    refine ⟨X ⊞ Y, ψ ∘ₗ F.map biprod.fst + φ ∘ₗ F.map biprod.snd, z, ?_⟩
    rw [map_add, LinearMap.add_apply, coeff_dinat, coeff_dinat, hx, hy]

/-- Finitely many elements of the coend are matrix coefficients of one vector. -/
theorem exists_coeff_family {n : ℕ} (a : Fin n → Coend F) :
    ∃ (X : C) (ψ : Fin n → Dual R (F.obj X)) (x : F.obj X), ∀ i, coeff X (ψ i) x = a i := by
  induction n with
  | zero => exact ⟨𝟙_ C, fun _ => 0, 0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨X, ψ, x, h⟩ := ih fun i => a i.castSucc
    obtain ⟨Y, φ, y, hy⟩ := exists_coeff hF (a (Fin.last n))
    obtain ⟨z, hz1, hz2⟩ := hF.exists_biprod x y
    refine ⟨X ⊞ Y, Fin.lastCases (φ ∘ₗ F.map biprod.snd) fun i => ψ i ∘ₗ F.map biprod.fst, z,
      fun i => ?_⟩
    beta_reduce
    induction i using Fin.lastCases with
    | last => rw [Fin.lastCases_last, coeff_dinat, hz2, hy]
    | cast i => rw [Fin.lastCases_castSucc, coeff_dinat, hz1, h]

/-- Every finite matrix over the coend consists of the coefficients of finitely many functionals and
vectors of one object. -/
theorem exists_coeff_matrix {n m : ℕ} (a : Fin n → Fin m → Coend F) :
    ∃ (X : C) (ψ : Fin n → Dual R (F.obj X)) (x : Fin m → F.obj X),
      ∀ i j, coeff X (ψ i) (x j) = a i j := by
  induction m with
  | zero => exact ⟨𝟙_ C, fun _ => 0, fun _ => 0, fun _ j => j.elim0⟩
  | succ m ih =>
    obtain ⟨X, ψ, x, h⟩ := ih fun i j => a i j.castSucc
    obtain ⟨Y, φ, y, hy⟩ := exists_coeff_family hF fun i => a i (Fin.last m)
    refine ⟨X ⊞ Y, fun i => ψ i ∘ₗ F.map biprod.fst + φ i ∘ₗ F.map biprod.snd,
      Fin.lastCases (F.map biprod.inr y) fun j => F.map biprod.inl (x j), fun i j => ?_⟩
    beta_reduce
    rw [map_add, LinearMap.add_apply, coeff_dinat, coeff_dinat]
    induction j using Fin.lastCases with
    | last => simp [← F.map_comp, F.map_id, hF.map_zero, hy]
    | cast j => simp [← F.map_comp, F.map_id, hF.map_zero, h]

/-- **The coend of an exact fibre functor is a flat module**, over every commutative ring. -/
theorem flat : Module.Flat R (Coend F) := by
  refine Module.Flat.of_forall_isTrivialRelation fun {l f a} h => ?_
  obtain ⟨X, ψ, x, hx⟩ := exists_coeff_family hF a
  have h0 : coeff X (∑ i, f i • ψ i) x = 0 := by
    rw [← h]; simp [hx]
  obtain ⟨Z, p, z, rfl, hp⟩ := (coeff_eq_zero_iff hF).1 h0
  let e := Fintype.equivFin (F.idx Z)
  refine ⟨_, fun i j => ψ i (F.map p (F.e Z (e.symm j))), fun j => coeff Z (F.e' Z (e.symm j)) z,
    fun i => ?_, fun j => ?_⟩
  · rw [← hx, ← coeff_dinat, ← F.sum_e' Z (ψ i ∘ₗ F.map p), ← e.symm.sum_comp]
    simp
  · simpa using LinearMap.congr_fun hp (F.e Z (e.symm j))

end

end MathlibExt.FibreCoend
