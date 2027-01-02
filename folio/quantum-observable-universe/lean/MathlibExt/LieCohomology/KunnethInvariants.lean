import Mathlib.RingTheory.PowerSeries.Basic
import MathlibExt.LieCohomology.Kunneth

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Invariant alternating forms on a product

Let `D` be a set of endomorphisms of `P`, acting on forms as derivations, and `A` a set of
endomorphisms acting by substitution. `invAlt S D A n M` is the module of alternating maps
`Pⁿ → M` killed by `D` and fixed by `A`. For a product of two such data,

  `invAlt(P × Q)ⁿ(M) ≃ ∏_{p + q = n} invAlt(P)ᵖ(invAlt(Q)^q(M))`   (`invAltKunneth`).

`HasCount S D A N φ` says that for `n ≤ N` and every coefficient module `M` the invariant forms of
degree `n` are the sum of `c` copies of `M`, where `c` is the coefficient of `Xⁿ` in the power
series `φ`. Then the power series of a finite product of data is the product of the power series
(`HasCount.prod`, `HasCount.pi`).
-/

set_option autoImplicit false

namespace LieCohomology

open Function

universe u

section Defs

variable {R P : Type*} (S : Type*) [CommRing R] [CommRing S] [Algebra R S] [AddCommGroup P]
variable [Module R P]

instance isScalarTower_alternatingMap_base {M ι : Type*} [AddCommGroup M] [Module R M]
    [Module S M] [IsScalarTower R S M] :
    IsScalarTower R S (P [⋀^ι]→ₗ[R] M) :=
  ⟨fun r s f => AlternatingMap.ext fun v => smul_assoc r s (f v)⟩

theorem sumUpdate_zero {M : Type*} [AddCommGroup M] [Module R M] {n : ℕ} (f : P [⋀^Fin n]→ₗ[R] M) :
    sumUpdate (0 : P →ₗ[R] P) f = 0 := by
  ext v
  rw [sumUpdate_apply]
  exact Finset.sum_eq_zero fun i _ => f.map_update_zero _ _

/-- The alternating maps `Pⁿ → M` killed by the derivations `D` and fixed by the substitutions
`A`. -/
def invAlt (D A : Set (P →ₗ[R] P)) (n : ℕ) (M : Type*) [AddCommGroup M] [Module R M] [Module S M]
    [IsScalarTower R S M] : Submodule S (P [⋀^Fin n]→ₗ[R] M) where
  carrier := {f | (∀ d ∈ D, sumUpdate d f = 0) ∧ ∀ a ∈ A, f.compLinearMap a = f}
  add_mem' := by
    rintro f f' ⟨h₁, h₂⟩ ⟨h₁', h₂'⟩
    refine ⟨fun d hd => ?_, fun a ha => ?_⟩
    · ext v
      have a := DFunLike.congr_fun (h₁ d hd) v
      have b := DFunLike.congr_fun (h₁' d hd) v
      simp only [sumUpdate_apply, AlternatingMap.add_apply, Finset.sum_add_distrib] at a b ⊢
      rw [a, b]; exact add_zero _
    · rw [AlternatingMap.add_compLinearMap, h₂ a ha, h₂' a ha]
  zero_mem' := ⟨fun d _ => by ext v; simp [sumUpdate_apply], fun a _ => by ext v; simp⟩
  smul_mem' := by
    rintro c f ⟨h₁, h₂⟩
    refine ⟨fun d hd => ?_, fun a ha => ?_⟩
    · ext v
      have a := DFunLike.congr_fun (h₁ d hd) v
      simp only [sumUpdate_apply, AlternatingMap.smul_apply, ← Finset.smul_sum] at a ⊢
      rw [a]; exact smul_zero _
    · ext v
      have b := DFunLike.congr_fun (h₂ a ha) v
      simp only [AlternatingMap.compLinearMap_apply, AlternatingMap.smul_apply] at b ⊢
      rw [b]

end Defs

section Components

variable {R P Q M : Type*} [CommRing R] [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]
variable [AddCommGroup M] [Module R M] {n p q : ℕ}

theorem component_compLinearMap (e : Fin p ⊕ Fin q ≃ Fin n) (f : (P × Q) [⋀^Fin n]→ₗ[R] M)
    (a : P →ₗ[R] P) (c : Q →ₗ[R] Q) (x : Fin p → P) (y : Fin q → Q) :
    component e (f.compLinearMap (a.prodMap c)) x y =
      component e f (fun i => a (x i)) fun i => c (y i) := by
  refine congrArg f (funext fun k => ?_)
  obtain ⟨k, rfl⟩ := e.surjective k
  rcases k with k | k <;> simp [mixed]

theorem component_sumUpdate (e : Fin p ⊕ Fin q ≃ Fin n) (f : (P × Q) [⋀^Fin n]→ₗ[R] M)
    (d : P →ₗ[R] P) (c : Q →ₗ[R] Q) (x : Fin p → P) (y : Fin q → Q) :
    component e (sumUpdate (d.prodMap c) f) x y =
      sumUpdate d (component e f) x y + sumUpdate c (component e f x) y := by
  rw [component_apply, sumUpdate_apply, sumUpdate_apply, sumUpdate_apply, ← e.sum_comp,
    Fintype.sum_sum_type]
  have hs : ∀ (g : Fin p → Q [⋀^Fin q]→ₗ[R] M), (∑ i, g i) y = ∑ i, g i y := fun g =>
    map_sum (⟨⟨fun h : Q [⋀^Fin q]→ₗ[R] M => h y, rfl⟩, fun _ _ => rfl⟩ :
      (Q [⋀^Fin q]→ₗ[R] M) →+ M) g _
  rw [hs]
  refine congrArg₂ _ (Finset.sum_congr rfl fun i _ => ?_) (Finset.sum_congr rfl fun i _ => ?_)
  · rw [component_apply, mixed_update_left]
    refine congrArg (fun z => f (update _ _ z)) ?_
    simp [mixed]
  · rw [component_apply, mixed_update_right]
    refine congrArg (fun z => f (update _ _ z)) ?_
    simp [mixed]

end Components

section Kunneth

variable {R P Q M : Type*} (S : Type*) [CommRing R] [CommRing S] [Algebra R S] [AddCommGroup P]
variable [Module R P] [AddCommGroup Q] [Module R Q] [AddCommGroup M] [Module R M] [Module S M]
variable [IsScalarTower R S M] {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)}

/-- Invariance on a product, by components. -/
theorem mem_invAlt_prod (hD : 0 ∈ D) (hD' : 0 ∈ D') (hA : LinearMap.id ∈ A)
    (hA' : LinearMap.id ∈ A') {n : ℕ} (f : (P × Q) [⋀^Fin n]→ₗ[R] M) :
    f ∈ invAlt S (Set.image2 LinearMap.prodMap D D') (Set.image2 LinearMap.prodMap A A') n M ↔
      ∀ a, (components R P Q M n f a ∈ invAlt S D A a.1.1 (Q [⋀^Fin a.1.2]→ₗ[R] M)) ∧
        ∀ x, components R P Q M n f a x ∈ invAlt S D' A' a.1.2 M := by
  constructor
  · rintro ⟨h₁, h₂⟩ a
    refine ⟨⟨fun d hd => ?_, fun c hc => ?_⟩, fun x => ⟨fun d hd => ?_, fun c hc => ?_⟩⟩
    · ext x y
      have := component_sumUpdate (splitEquiv (Finset.mem_antidiagonal.mp a.2)) f d 0 x y
      rw [h₁ _ ⟨d, hd, 0, hD', rfl⟩, sumUpdate_zero, AlternatingMap.zero_apply, add_zero] at this
      exact this.symm
    · ext x y
      have := component_compLinearMap (splitEquiv (Finset.mem_antidiagonal.mp a.2)) f c
        LinearMap.id x y
      rw [h₂ _ ⟨c, hc, _, hA', rfl⟩] at this
      exact this.symm
    · ext y
      have := component_sumUpdate (splitEquiv (Finset.mem_antidiagonal.mp a.2)) f 0 d x y
      rw [h₁ _ ⟨0, hD, d, hd, rfl⟩, sumUpdate_zero, AlternatingMap.zero_apply, AlternatingMap.zero_apply,
        zero_add] at this
      exact this.symm
    · ext y
      have := component_compLinearMap (splitEquiv (Finset.mem_antidiagonal.mp a.2)) f
        LinearMap.id c x y
      rw [h₂ _ ⟨_, hA, c, hc, rfl⟩] at this
      exact this.symm
  · intro h
    refine ⟨?_, ?_⟩
    · rintro _ ⟨d, hd, c, hc, rfl⟩
      refine components_bijective.injective (funext fun a => ?_)
      obtain ⟨⟨h₁, -⟩, h₂⟩ := h a
      ext x y
      refine (component_sumUpdate (splitEquiv (Finset.mem_antidiagonal.mp a.2)) f d c x y).trans ?_
      have a₁ := DFunLike.congr_fun (DFunLike.congr_fun (h₁ d hd) x) y
      have a₂ := DFunLike.congr_fun ((h₂ x).1 c hc) y
      exact (congrArg₂ _ a₁ a₂).trans (add_zero _)
    · rintro _ ⟨b, hb, c, hc, rfl⟩
      refine components_bijective.injective (funext fun a => ?_)
      obtain ⟨⟨-, h₁⟩, h₂⟩ := h a
      ext x y
      refine (component_compLinearMap (splitEquiv (Finset.mem_antidiagonal.mp a.2)) f b c x
        y).trans ?_
      have a₁ := DFunLike.congr_fun ((h₂ fun i => b (x i)).2 c hc) y
      have a₂ := DFunLike.congr_fun (DFunLike.congr_fun (h₁ b hb) x) y
      exact a₁.trans a₂

/-- The components of an invariant form on a product. -/
def invAltComponents (hD : 0 ∈ D) (hD' : 0 ∈ D') (hA : LinearMap.id ∈ A)
    (hA' : LinearMap.id ∈ A') (n : ℕ) :
    invAlt S (Set.image2 LinearMap.prodMap D D') (Set.image2 LinearMap.prodMap A A') n M →ₗ[R]
      ((a : Finset.antidiagonal n) → invAlt S D A a.1.1 (invAlt S D' A' a.1.2 M)) where
  toFun f a := ⟨AlternatingMap.codRestrict (components R P Q M n f.1 a)
      ((invAlt S D' A' a.1.2 M).restrictScalars R)
      (((mem_invAlt_prod S hD hD' hA hA' f.1).mp f.2 a).2), by
    obtain ⟨⟨h₁, h₂⟩, -⟩ := (mem_invAlt_prod S hD hD' hA hA' f.1).mp f.2 a
    refine ⟨fun d hd => ?_, fun c hc => ?_⟩
    · ext1 x
      refine Subtype.ext ?_
      have := DFunLike.congr_fun (h₁ d hd) x
      rw [sumUpdate_apply] at this ⊢
      exact (map_sum (Submodule.subtype _) _ _).trans this
    · ext1 x
      exact Subtype.ext (DFunLike.congr_fun (h₂ c hc) x)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **Invariant forms on a product.** -/
noncomputable def invAltKunneth (hD : 0 ∈ D) (hD' : 0 ∈ D') (hA : LinearMap.id ∈ A)
    (hA' : LinearMap.id ∈ A') (n : ℕ) :
    invAlt S (Set.image2 LinearMap.prodMap D D') (Set.image2 LinearMap.prodMap A A') n M ≃ₗ[R]
      ((a : Finset.antidiagonal n) → invAlt S D A a.1.1 (invAlt S D' A' a.1.2 M)) :=
  LinearEquiv.ofBijective (invAltComponents S hD hD' hA hA' n) <| by
    constructor
    · intro f g h
      refine Subtype.ext (components_bijective.injective (funext fun a => ?_))
      ext1 x
      exact congrArg Subtype.val (DFunLike.congr_fun (congrArg Subtype.val (congrFun h a)) x)
    · intro g
      let g' : (a : Finset.antidiagonal n) → P [⋀^Fin a.1.1]→ₗ[R] (Q [⋀^Fin a.1.2]→ₗ[R] M) :=
        fun a => ((invAlt S D' A' a.1.2 M).restrictScalars R).subtype.compAlternatingMap (g a).1
      obtain ⟨f, hf⟩ := components_bijective.surjective g'
      refine ⟨⟨f, (mem_invAlt_prod S hD hD' hA hA' f).mpr fun a => ?_⟩, funext fun a => ?_⟩
      · rw [hf]
        obtain ⟨h₁, h₂⟩ := (g a).2
        refine ⟨⟨fun d hd => ?_, fun c hc => ?_⟩, fun x => ((g a).1 x).2⟩
        · ext1 x
          have := congrArg Subtype.val (DFunLike.congr_fun (h₁ d hd) x)
          rw [sumUpdate_apply] at this ⊢
          exact ((map_sum (Submodule.subtype _) _ _).symm).trans this
        · ext1 x
          exact congrArg Subtype.val (DFunLike.congr_fun (h₂ c hc) x)
      · refine Subtype.ext ?_
        ext1 x
        exact Subtype.ext (DFunLike.congr_fun (congrFun hf a) x)

end Kunneth

/-! ## Counting -/

section Count

variable {R : Type*} (S : Type*) [CommRing R] [CommRing S] [Algebra R S]

/-- For `n ≤ N` and every `M`, the invariant forms of degree `n` are a sum of `c` copies of `M`,
where `c` is the coefficient of `Xⁿ` in `φ`. -/
def HasCount {P : Type u} [AddCommGroup P] [Module R P] (D A : Set (P →ₗ[R] P)) (N : ℕ)
    (φ : PowerSeries ℕ) : Prop :=
  ∀ n ≤ N, ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M],
    Nonempty (invAlt S D A n M ≃ₗ[R] (Fin (PowerSeries.coeff n φ) → M))

variable {S} {N : ℕ}

/-- The power series of a product is the product of the power series. -/
theorem HasCount.prod {P Q : Type u} [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]
    {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} {φ ψ : PowerSeries ℕ}
    (h : HasCount S D A N φ) (h' : HasCount S D' A' N ψ) (hD : 0 ∈ D) (hD' : 0 ∈ D')
    (hA : LinearMap.id ∈ A) (hA' : LinearMap.id ∈ A') :
    HasCount S (Set.image2 LinearMap.prodMap D D') (Set.image2 LinearMap.prodMap A A') N
      (φ * ψ) := by
  intro n hn M _ _ _ _
  have e : ∀ a : Finset.antidiagonal n, Nonempty (invAlt S D A a.1.1 (invAlt S D' A' a.1.2 M) ≃ₗ[R]
      (Fin (PowerSeries.coeff a.1.1 φ) × Fin (PowerSeries.coeff a.1.2 ψ) → M)) := fun a => by
    have ha := Finset.mem_antidiagonal.mp a.2
    obtain ⟨e₁⟩ := h a.1.1 (by omega) (invAlt S D' A' a.1.2 M)
    obtain ⟨e₂⟩ := h' a.1.2 (by omega) M
    exact ⟨e₁.trans ((LinearEquiv.piCongrRight fun _ => e₂).trans
      (LinearEquiv.curry R M _ _).symm)⟩
  have hc : Fintype.card ((a : Finset.antidiagonal n) × (Fin (PowerSeries.coeff a.1.1 φ) ×
      Fin (PowerSeries.coeff a.1.2 ψ))) = PowerSeries.coeff n (φ * ψ) := by
    rw [Fintype.card_sigma, PowerSeries.coeff_mul]
    simp only [Fintype.card_prod, Fintype.card_fin]
    exact Finset.sum_coe_sort _ fun p : ℕ × ℕ =>
      PowerSeries.coeff p.1 φ * PowerSeries.coeff p.2 ψ
  exact ⟨(invAltKunneth S hD hD' hA hA' n).trans
    ((LinearEquiv.piCongrRight fun a => (e a).some).trans
      ((LinearEquiv.piCurry R fun (a : Finset.antidiagonal n)
          (_ : Fin (PowerSeries.coeff a.1.1 φ) × Fin (PowerSeries.coeff a.1.2 ψ)) => M).symm.trans
        (LinearEquiv.funCongrLeft R M (Fintype.equivFinOfCardEq hc).symm)))⟩

/-- Invariant forms under a linear equivalence that matches the data. -/
theorem nonempty_invAlt_congr {P Q M : Type*} [AddCommGroup P] [Module R P] [AddCommGroup Q]
    [Module R Q] [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
    {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} (r : Q ≃ₗ[R] P)
    (hD : ∀ d ∈ D, ∃ d' ∈ D', r.toLinearMap ∘ₗ d' = d ∘ₗ r.toLinearMap)
    (hD' : ∀ d' ∈ D', ∃ d ∈ D, r.toLinearMap ∘ₗ d' = d ∘ₗ r.toLinearMap)
    (hA : ∀ a ∈ A, ∃ a' ∈ A', r.toLinearMap ∘ₗ a' = a ∘ₗ r.toLinearMap)
    (hA' : ∀ a' ∈ A', ∃ a ∈ A, r.toLinearMap ∘ₗ a' = a ∘ₗ r.toLinearMap) (n : ℕ) :
    Nonempty (invAlt S D' A' n M ≃ₗ[R] invAlt S D A n M) := by
  -- pulling back along `r` intertwines the actions
  have hsum : ∀ (f : P [⋀^Fin n]→ₗ[R] M) (d : P →ₗ[R] P) (d' : Q →ₗ[R] Q),
      r.toLinearMap ∘ₗ d' = d ∘ₗ r.toLinearMap →
        sumUpdate d' (f.compLinearMap r.toLinearMap) =
          (sumUpdate d f).compLinearMap r.toLinearMap := fun f d d' hd => by
    ext v
    rw [AlternatingMap.compLinearMap_apply, sumUpdate_apply, sumUpdate_apply]
    refine Finset.sum_congr rfl fun i _ => congrArg f (funext fun k => ?_)
    rcases eq_or_ne k i with rfl | hk
    · simpa using LinearMap.congr_fun hd (v k)
    · simp [hk]
  have hinj : Injective fun f : P [⋀^Fin n]→ₗ[R] M => f.compLinearMap r.toLinearMap :=
    fun f g hfg => by
      ext v
      have := DFunLike.congr_fun hfg fun i => r.symm (v i)
      simpa using this
  have key : ∀ f : P [⋀^Fin n]→ₗ[R] M,
      f ∈ invAlt S D A n M ↔ f.compLinearMap r.toLinearMap ∈ invAlt S D' A' n M := fun f => by
    constructor
    · rintro ⟨h₁, h₂⟩
      refine ⟨fun d' hd' => ?_, fun a' ha' => ?_⟩
      · obtain ⟨d, hd, hr⟩ := hD' d' hd'
        rw [hsum f d d' hr, h₁ d hd]; rfl
      · obtain ⟨a, ha, hr⟩ := hA' a' ha'
        rw [AlternatingMap.compLinearMap_assoc, hr, ← AlternatingMap.compLinearMap_assoc, h₂ a ha]
    · rintro ⟨h₁, h₂⟩
      refine ⟨fun d hd => hinj ?_, fun a ha => hinj ?_⟩
      · obtain ⟨d', hd', hr⟩ := hD d hd
        exact (hsum f d d' hr).symm.trans (h₁ d' hd')
      · obtain ⟨a', ha', hr⟩ := hA a ha
        dsimp only
        rw [AlternatingMap.compLinearMap_assoc, ← hr, ← AlternatingMap.compLinearMap_assoc,
          h₂ a' ha']
  refine ⟨(LinearEquiv.ofBijective
    { toFun := fun f : invAlt S D A n M =>
        (⟨f.1.compLinearMap r.toLinearMap, (key f.1).mp f.2⟩ : invAlt S D' A' n M)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } ⟨fun f g hfg => Subtype.ext (hinj (congrArg Subtype.val hfg)),
        fun g => ?_⟩).symm⟩
  have hg : (g.1.compLinearMap r.symm.toLinearMap).compLinearMap r.toLinearMap = g.1 := by
    ext v; simp
  exact ⟨⟨g.1.compLinearMap r.symm.toLinearMap, (key _).mpr (hg.symm ▸ g.2)⟩, Subtype.ext hg⟩

/-- The count is transported by a linear equivalence that matches the data. -/
theorem HasCount.congr {P Q : Type u} [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]
    {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} {φ : PowerSeries ℕ}
    (h : HasCount S D A N φ) (r : Q ≃ₗ[R] P)
    (hD : ∀ d ∈ D, ∃ d' ∈ D', r.toLinearMap ∘ₗ d' = d ∘ₗ r.toLinearMap)
    (hD' : ∀ d' ∈ D', ∃ d ∈ D, r.toLinearMap ∘ₗ d' = d ∘ₗ r.toLinearMap)
    (hA : ∀ a ∈ A, ∃ a' ∈ A', r.toLinearMap ∘ₗ a' = a ∘ₗ r.toLinearMap)
    (hA' : ∀ a' ∈ A', ∃ a ∈ A, r.toLinearMap ∘ₗ a' = a ∘ₗ r.toLinearMap) :
    HasCount S D' A' N φ := fun n hn M _ _ _ _ => by
  obtain ⟨e⟩ := h n hn M
  obtain ⟨e'⟩ := nonempty_invAlt_congr (S := S) (M := M) r hD hD' hA hA' n
  exact ⟨e'.trans e⟩

/-- In degree `0` the invariant forms are the constants. -/
theorem nonempty_invAlt_zero {P M : Type*} [AddCommGroup P] [Module R P] (D A : Set (P →ₗ[R] P))
    [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M] :
    Nonempty (invAlt S D A 0 M ≃ₗ[R] (Fin 1 → M)) := by
  have hm : ∀ m : M, AlternatingMap.constOfIsEmpty R P (Fin 0) m ∈ invAlt S D A 0 M :=
    fun m => ⟨fun d _ => by ext v; simp [sumUpdate_apply], fun a _ => by ext v; rfl⟩
  let F : invAlt S D A 0 M →ₗ[R] M :=
    { toFun := fun f => f.1 0
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hF : Bijective F := ⟨fun f g hfg => Subtype.ext (AlternatingMap.ext fun v => by
    rw [Subsingleton.elim v 0]; exact hfg), fun m => ⟨⟨_, hm m⟩, rfl⟩⟩
  exact ⟨(LinearEquiv.ofBijective F hF).trans (LinearEquiv.funUnique (Fin 1) R M).symm⟩

/-- On the zero module only the constants survive. -/
theorem hasCount_of_subsingleton {P : Type u} [AddCommGroup P] [Module R P] [Subsingleton P]
    (D A : Set (P →ₗ[R] P)) : HasCount S D A N 1 := by
  intro n _ M _ _ _ _
  rcases eq_or_ne n 0 with rfl | hn
  · rw [show PowerSeries.coeff 0 (1 : PowerSeries ℕ) = 1 by simp]
    exact nonempty_invAlt_zero D A
  · rw [show PowerSeries.coeff n (1 : PowerSeries ℕ) = 0 by simp [PowerSeries.coeff_one, hn]]
    have : Subsingleton (invAlt S D A n M) := ⟨fun f g => Subtype.ext <| AlternatingMap.ext
      fun v => by
        rw [f.1.map_coord_zero ⟨0, Nat.pos_of_ne_zero hn⟩ (Subsingleton.elim _ _),
          g.1.map_coord_zero ⟨0, Nat.pos_of_ne_zero hn⟩ (Subsingleton.elim _ _)]⟩
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩

/-- **The power series of a line** is `1 + X`. -/
theorem hasCount_line {Z : Type u} [AddCommGroup Z] [Module R Z] (e : Z ≃ₗ[R] R) :
    HasCount S {(0 : Z →ₗ[R] Z)} {LinearMap.id} N (1 + PowerSeries.X) := by
  intro n _ M _ _ _ _
  have hv : ∀ (n : ℕ) (f : Z [⋀^Fin n]→ₗ[R] M) (v : Fin n → Z),
      f v = (∏ i, e (v i)) • f fun _ => e.symm 1 := fun n f v => by
    refine (congrArg f (funext fun i => ?_)).trans
      (f.toMultilinearMap.map_smul_univ (fun i => e (v i)) fun _ => e.symm 1)
    rw [← map_smul, smul_eq_mul, mul_one, e.symm_apply_apply]
  rcases n with _ | _ | n
  · rw [show PowerSeries.coeff 0 (1 + PowerSeries.X : PowerSeries ℕ) = 1 by simp]
    exact nonempty_invAlt_zero _ _
  · rw [show PowerSeries.coeff (0 + 1) (1 + PowerSeries.X : PowerSeries ℕ) = 1 by
      simp [PowerSeries.coeff_one]]
    let F : invAlt S {(0 : Z →ₗ[R] Z)} {LinearMap.id} 1 M →ₗ[R] M :=
      { toFun := fun f => f.1 fun _ => e.symm 1
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl }
    have hF : Bijective F := by
      refine ⟨fun f g hfg => Subtype.ext (AlternatingMap.ext fun v => ?_), fun m => ?_⟩
      · rw [hv, hv _ g.1]; exact congrArg _ hfg
      · refine ⟨⟨AlternatingMap.ofSubsingleton R Z M 0 (e.toLinearMap.smulRight m), ?_, ?_⟩, ?_⟩
        · rintro _ rfl; exact sumUpdate_zero _
        · rintro _ rfl; exact AlternatingMap.compLinearMap_id _
        · change e (e.symm 1) • m = m
          rw [e.apply_symm_apply, one_smul]
    exact ⟨(LinearEquiv.ofBijective F hF).trans (LinearEquiv.funUnique (Fin 1) R M).symm⟩
  · rw [show PowerSeries.coeff (n + 1 + 1) (1 + PowerSeries.X : PowerSeries ℕ) = 0 by
      simp [PowerSeries.coeff_one, PowerSeries.coeff_X]]
    have h0 : ∀ f : Z [⋀^Fin (n + 1 + 1)]→ₗ[R] M, f = 0 := fun f => AlternatingMap.ext fun v => by
      rw [hv, f.map_eq_zero_of_eq (i := 0) (j := 1) _ rfl Fin.zero_ne_one, smul_zero]
      rfl
    have : Subsingleton (invAlt S {(0 : Z →ₗ[R] Z)} {LinearMap.id} (n + 1 + 1) M) :=
      ⟨fun f g => Subtype.ext ((h0 _).trans (h0 _).symm)⟩
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩

/-- The endomorphisms of a product of modules that act on each factor by a given set. -/
def piSet {ι : Type*} {P : ι → Type*} [∀ i, AddCommGroup (P i)] [∀ i, Module R (P i)]
    (D : ∀ i, Set (P i →ₗ[R] P i)) : Set ((∀ i, P i) →ₗ[R] ∀ i, P i) :=
  {d | ∃ e : ∀ i, P i →ₗ[R] P i, (∀ i, e i ∈ D i) ∧ d = LinearMap.pi fun i => e i ∘ₗ LinearMap.proj i}

/-- **The power series of a finite product is the product of the power series.** -/
theorem HasCount.pi {ι : Type} [Fintype ι] {P : ι → Type u} [∀ i, AddCommGroup (P i)]
    [∀ i, Module R (P i)] {D A : ∀ i, Set (P i →ₗ[R] P i)} {φ : ι → PowerSeries ℕ}
    (h : ∀ i, HasCount S (D i) (A i) N (φ i)) (hD : ∀ i, 0 ∈ D i) (hA : ∀ i, LinearMap.id ∈ A i) :
    HasCount S (piSet D) (piSet A) N (∏ i, φ i) := by
  revert P
  refine Fintype.induction_empty_option (P := fun ι _ => ∀ {P : ι → Type u}
    [∀ i, AddCommGroup (P i)] [∀ i, Module R (P i)] {D A : ∀ i, Set (P i →ₗ[R] P i)}
    {φ : ι → PowerSeries ℕ}, (∀ i, HasCount S (D i) (A i) N (φ i)) → (∀ i, 0 ∈ D i) →
    (∀ i, LinearMap.id ∈ A i) → HasCount S (piSet D) (piSet A) N (∏ i, φ i)) ?_ ?_ ?_ ι
  · intro α β _ e ih P _ _ D A φ h hD hA
    let _ := Fintype.ofEquiv β e.symm
    have h₁ := ih (P := fun a => P (e a)) (D := fun a => D (e a)) (A := fun a => A (e a))
      (φ := fun a => φ (e a)) (fun a => h _) (fun a => hD _) fun a => hA _
    rw [Fintype.prod_equiv e _ φ fun _ => rfl] at h₁
    have h₂ : ∀ (E : ∀ i, Set (P i →ₗ[R] P i)), ∀ d ∈ piSet (fun a => E (e a)), ∃ d' ∈ piSet E,
        (LinearEquiv.piCongrLeft R P e).symm.toLinearMap ∘ₗ d' =
          d ∘ₗ (LinearEquiv.piCongrLeft R P e).symm.toLinearMap := by
      rintro E _ ⟨d, hd, rfl⟩
      obtain ⟨d', rfl⟩ := (Equiv.piCongrLeft (fun i => P i →ₗ[R] P i) e).symm.surjective d
      refine ⟨_, ⟨d', fun i => ?_, rfl⟩, rfl⟩
      obtain ⟨a, rfl⟩ := e.surjective i
      exact hd a
    have h₃ : ∀ (E : ∀ i, Set (P i →ₗ[R] P i)), ∀ d' ∈ piSet E, ∃ d ∈ piSet (fun a => E (e a)),
        (LinearEquiv.piCongrLeft R P e).symm.toLinearMap ∘ₗ d' =
          d ∘ₗ (LinearEquiv.piCongrLeft R P e).symm.toLinearMap := by
      rintro E _ ⟨d, hd, rfl⟩
      exact ⟨_, ⟨fun a => d (e a), fun a => hd _, rfl⟩, rfl⟩
    exact h₁.congr (LinearEquiv.piCongrLeft R P e).symm (h₂ D) (h₃ D) (h₂ A) (h₃ A)
  · intro P _ _ D A φ _ _ _
    simpa using hasCount_of_subsingleton (piSet D) (piSet A)
  · intro α _ ih P _ _ D A φ h hD hA
    have h₁ := (h none).prod (ih (P := fun a => P (some a)) (D := fun a => D (some a))
      (A := fun a => A (some a)) (fun a => h _) (fun a => hD _) fun a => hA _) (hD none)
      ⟨0, fun a => hD _, rfl⟩ (hA none) ⟨fun _ => LinearMap.id, fun a => hA _, rfl⟩
    rw [Fintype.prod_option]
    have h₂ : ∀ (E : ∀ i, Set (P i →ₗ[R] P i)),
        ∀ d ∈ Set.image2 LinearMap.prodMap (E none) (piSet fun a => E (some a)), ∃ d' ∈ piSet E,
          (LinearEquiv.piOptionEquivProd R).toLinearMap ∘ₗ d' =
            d ∘ₗ (LinearEquiv.piOptionEquivProd R (M := P)).toLinearMap := by
      rintro E _ ⟨d₀, h₀, _, ⟨d, hd, rfl⟩, rfl⟩
      exact ⟨_, ⟨fun i => i.rec d₀ d, fun i => by cases i; exacts [h₀, hd _], rfl⟩, rfl⟩
    have h₃ : ∀ (E : ∀ i, Set (P i →ₗ[R] P i)), ∀ d' ∈ piSet E,
        ∃ d ∈ Set.image2 LinearMap.prodMap (E none) (piSet fun a => E (some a)),
          (LinearEquiv.piOptionEquivProd R).toLinearMap ∘ₗ d' =
            d ∘ₗ (LinearEquiv.piOptionEquivProd R (M := P)).toLinearMap := by
      rintro E _ ⟨d, hd, rfl⟩
      exact ⟨_, ⟨d none, hd _, _, ⟨fun a => d (some a), fun a => hd _, rfl⟩, rfl⟩, rfl⟩
    exact h₁.congr (LinearEquiv.piOptionEquivProd R) (h₂ D) (h₃ D) (h₂ A) (h₃ A)

end Count

end LieCohomology
