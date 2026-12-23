import MathlibExt.LieCohomology.PairCount

/-!
# Products of symmetric pairs

A finite product of symmetric pairs `(L i, K i, P i, σ i)` is a symmetric pair
(`isSymmetricPair_pi`), and its count of relative cohomology is the product of the counts of the
factors (`hasCount_pi`). The same is proved for a product of two pairs, which may be of different
kinds (`isSymmetricPair_prod`, `hasCount_prod`).
-/

set_option autoImplicit false

namespace LieCohomology

universe u

/-! ## Products of Lie algebras -/

section LiePi

variable {ι : Type*} {L : ι → Type*} [∀ i, LieRing (L i)]

/-- The componentwise bracket on a product of Lie rings. -/
instance piLieRing : LieRing (∀ i, L i) where
  bracket x y i := ⁅x i, y i⁆
  add_lie _ _ _ := funext fun _ => add_lie ..
  lie_add _ _ _ := funext fun _ => lie_add ..
  lie_self _ := funext fun _ => lie_self _
  leibniz_lie _ _ _ := funext fun _ => leibniz_lie ..

@[simp] theorem pi_lie_apply (x y : ∀ i, L i) (i : ι) : ⁅x, y⁆ i = ⁅x i, y i⁆ := rfl

instance piLieAlgebra {R : Type*} [CommRing R] [∀ i, LieAlgebra R (L i)] :
    LieAlgebra R (∀ i, L i) where
  lie_smul _ _ _ := funext fun _ => lie_smul ..

end LiePi

section LieProd

variable {L L' : Type*} [LieRing L] [LieRing L']

/-- The componentwise bracket on a product of two Lie rings. -/
instance prodLieRing : LieRing (L × L') where
  bracket x y := (⁅x.1, y.1⁆, ⁅x.2, y.2⁆)
  add_lie _ _ _ := Prod.ext (add_lie ..) (add_lie ..)
  lie_add _ _ _ := Prod.ext (lie_add ..) (lie_add ..)
  lie_self _ := Prod.ext (lie_self _) (lie_self _)
  leibniz_lie _ _ _ := Prod.ext (leibniz_lie ..) (leibniz_lie ..)

theorem prod_lie (x y : L × L') : ⁅x, y⁆ = (⁅x.1, y.1⁆, ⁅x.2, y.2⁆) := rfl

instance prodLieAlgebra {R : Type*} [CommRing R] [LieAlgebra R L] [LieAlgebra R L'] :
    LieAlgebra R (L × L') where
  lie_smul _ _ _ := Prod.ext (lie_smul ..) (lie_smul ..)

end LieProd

variable {R : Type*} [CommRing R] {S : Type*} [CommRing S] [Algebra R S] {N : ℕ}

/-! ## Finite products of pairs -/

section Pi

variable {ι : Type} {L : ι → Type u} [∀ i, LieRing (L i)] [∀ i, LieAlgebra R (L i)]
variable {G : ι → Type*}

/-- The product of Lie subalgebras. -/
def piSubalgebra (K : ∀ i, LieSubalgebra R (L i)) : LieSubalgebra R (∀ i, L i) where
  __ := Submodule.pi Set.univ fun i => (K i).toSubmodule
  lie_mem' hx hy i hi := (K i).lie_mem (hx i hi) (hy i hi)

theorem mem_piSubalgebra {K : ∀ i, LieSubalgebra R (L i)} {x : ∀ i, L i} :
    x ∈ piSubalgebra K ↔ ∀ i, x i ∈ K i :=
  ⟨fun h i => h i trivial, fun h i _ => h i⟩

/-- The product of the parts `P i`. -/
abbrev piPart (P : ∀ i, Submodule R (L i)) : Submodule R (∀ i, L i) := Submodule.pi Set.univ P

/-- The symmetries of a product, acting on each factor. -/
def piSymm (σ : ∀ i, G i → L i →ₗ⁅R⁆ L i) (g : ∀ i, G i) : (∀ i, L i) →ₗ⁅R⁆ ∀ i, L i where
  __ := LinearMap.pi fun i => (σ i (g i) : L i →ₗ[R] L i) ∘ₗ LinearMap.proj i
  map_lie' {_ _} := funext fun i => (σ i (g i)).map_lie _ _

theorem piSymm_apply (σ : ∀ i, G i → L i →ₗ⁅R⁆ L i) (g : ∀ i, G i) (x : ∀ i, L i) (i : ι) :
    piSymm σ g x i = σ i (g i) (x i) := rfl

variable {K : ∀ i, LieSubalgebra R (L i)} {P : ∀ i, Submodule R (L i)}

/-- **A product of symmetric pairs is a symmetric pair.** -/
theorem isSymmetricPair_pi {M : Type*} [AddCommGroup M] [Module R M]
    [∀ i, LieRingModule (L i) M] [LieRingModule (∀ i, L i) M]
    {T : ∀ i, Symmetries R (L i) M (G i)} {T' : Symmetries R (∀ i, L i) M (∀ i, G i)}
    (h : ∀ i, IsSymmetricPair (K i) (P i) (T i)) (hT : T'.onLie = piSymm fun i => (T i).onLie) :
    IsSymmetricPair (piSubalgebra K) (piPart P) T' where
  isCompl := by
    refine ⟨Submodule.disjoint_def.mpr fun x hx hx' => funext fun i =>
      Submodule.disjoint_def.mp (h i).isCompl.disjoint _ (hx i trivial) (hx' i trivial),
      codisjoint_iff.mpr (eq_top_iff.mpr fun x _ => ?_)⟩
    refine Submodule.mem_sup.mpr ⟨fun i => x i - (h i).proj (x i), fun i _ => (h i).sub_proj_mem _,
      fun i => (h i).proj (x i), fun i _ => ((h i).proj (x i)).2, funext fun i =>
      sub_add_cancel ..⟩
  lie_KP x hx y hy i hi := (h i).lie_KP _ (hx i hi) _ (hy i hi)
  lie_PP x hx y hy i hi := (h i).lie_PP _ (hx i hi) _ (hy i hi)
  symm_K g x hx i hi := by rw [hT]; exact (h i).symm_K _ _ (hx i hi)
  symm_P g x hx i hi := by rw [hT]; exact (h i).symm_P _ _ (hx i hi)

variable (P) in
/-- The product of the `P i`, as a submodule and as a type of families. -/
def piPartEquiv : piPart P ≃ₗ[R] ∀ i, P i where
  toFun x i := ⟨x.1 i, x.2 i trivial⟩
  invFun x := ⟨fun i => x i, fun i _ => (x i).2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- An endomorphism of the product of the `P i` that acts on each factor by some map of `L i` comes
from endomorphisms of the `P i`. -/
theorem exists_piSet [DecidableEq ι] (E : ∀ i, Set (P i →ₗ[R] P i)) (d : piPart P →ₗ[R] piPart P)
    (t : ∀ i, L i → L i) (hd : ∀ y i, (d y : ∀ i, L i) i = t i ((y : ∀ i, L i) i))
    (hE : ∀ i (e : P i →ₗ[R] P i), (∀ y, (e y : L i) = t i y) → e ∈ E i) :
    ∃ d' ∈ piSet E, (piPartEquiv P).toLinearMap ∘ₗ d = d' ∘ₗ (piPartEquiv P).toLinearMap := by
  let e : ∀ i, P i →ₗ[R] P i := fun i => LinearMap.proj i ∘ₗ (piPartEquiv P).toLinearMap ∘ₗ d ∘ₗ
    (piPartEquiv P).symm.toLinearMap ∘ₗ LinearMap.single R (fun i => P i) i
  have he : ∀ i y, (e i y : L i) = t i y := fun i y => (hd _ i).trans (congrArg (t i) (by
    change ((Pi.single i y : ∀ i, P i) i : L i) = y
    rw [Pi.single_eq_same]))
  exact ⟨_, ⟨e, fun i => hE i _ (he i), rfl⟩, LinearMap.ext fun y => funext fun i =>
    Subtype.ext ((hd y i).trans (he i (piPartEquiv P y i)).symm)⟩

/-- **The count for a finite product of pairs is the product of the counts.** Each set of
symmetries has to contain the identity, as a group does. -/
theorem hasCount_pi [Fintype ι] [DecidableEq ι] {σ : ∀ i, G i → L i →ₗ⁅R⁆ L i}
    {φ : ι → PowerSeries ℕ}
    (h : ∀ i, HasCount S (pairDer (K i) (P i)) (pairSubst (σ i) (P i)) N (φ i))
    (hσ : ∀ i, ∃ g, ∀ x, σ i g x = x) :
    HasCount S (pairDer (piSubalgebra K) (piPart P)) (pairSubst (piSymm σ) (piPart P)) N
      (∏ i, φ i) := by
  refine (HasCount.pi h (fun i => zero_mem_pairDer _ _) fun i =>
    id_mem_pairSubst _ (hσ i).choose_spec).congr (piPartEquiv P) ?_ ?_ ?_ ?_
  · rintro _ ⟨e, he, rfl⟩
    choose x hx hxe using he
    exact ⟨(piPartEquiv P).symm.toLinearMap ∘ₗ (LinearMap.pi fun i => e i ∘ₗ LinearMap.proj i) ∘ₗ
      (piPartEquiv P).toLinearMap, ⟨x, fun i _ => hx i, fun y => funext fun i => hxe i _⟩, rfl⟩
  · rintro d ⟨x, hx, hd⟩
    exact exists_piSet _ d (fun i y => ⁅x i, y⁆) (fun y i => congrFun (hd y) i)
      fun i e he => ⟨x i, hx i trivial, he⟩
  · rintro _ ⟨e, he, rfl⟩
    choose g hg using he
    exact ⟨(piPartEquiv P).symm.toLinearMap ∘ₗ (LinearMap.pi fun i => e i ∘ₗ LinearMap.proj i) ∘ₗ
      (piPartEquiv P).toLinearMap, ⟨g, fun y => funext fun i => hg i _⟩, rfl⟩
  · rintro d ⟨g, hd⟩
    exact exists_piSet _ d (fun i y => σ i (g i) y) (fun y i => congrFun (hd y) i)
      fun i e he => ⟨g i, he⟩

end Pi

/-! ## The product of two pairs -/

section Prod

variable {L L' : Type u} [LieRing L] [LieRing L'] [LieAlgebra R L] [LieAlgebra R L']
variable {G G' : Type*}

/-- The product of two Lie subalgebras. -/
def prodSubalgebra (K : LieSubalgebra R L) (K' : LieSubalgebra R L') : LieSubalgebra R (L × L') where
  __ := K.toSubmodule.prod K'.toSubmodule
  lie_mem' hx hy := ⟨K.lie_mem hx.1 hy.1, K'.lie_mem hx.2 hy.2⟩

theorem mem_prodSubalgebra {K : LieSubalgebra R L} {K' : LieSubalgebra R L'} {x : L × L'} :
    x ∈ prodSubalgebra K K' ↔ x.1 ∈ K ∧ x.2 ∈ K' := Iff.rfl

/-- The symmetries of a product of two Lie algebras. -/
def prodSymm (σ : G → L →ₗ⁅R⁆ L) (σ' : G' → L' →ₗ⁅R⁆ L') (g : G × G') : L × L' →ₗ⁅R⁆ L × L' where
  __ := (σ g.1 : L →ₗ[R] L).prodMap (σ' g.2 : L' →ₗ[R] L')
  map_lie' {_ _} := Prod.ext ((σ g.1).map_lie _ _) ((σ' g.2).map_lie _ _)

theorem prodSymm_apply (σ : G → L →ₗ⁅R⁆ L) (σ' : G' → L' →ₗ⁅R⁆ L') (g : G × G') (x : L × L') :
    prodSymm σ σ' g x = (σ g.1 x.1, σ' g.2 x.2) := rfl

variable {K : LieSubalgebra R L} {K' : LieSubalgebra R L'} {P : Submodule R L} {P' : Submodule R L'}

/-- **The product of two symmetric pairs is a symmetric pair.** -/
theorem isSymmetricPair_prod {M : Type*} [AddCommGroup M] [Module R M] [LieRingModule L M]
    [LieRingModule L' M] [LieRingModule (L × L') M]
    {T : Symmetries R L M G} {T' : Symmetries R L' M G'} {T'' : Symmetries R (L × L') M (G × G')}
    (h : IsSymmetricPair K P T) (h' : IsSymmetricPair K' P' T')
    (hT : T''.onLie = prodSymm T.onLie T'.onLie) :
    IsSymmetricPair (prodSubalgebra K K') (P.prod P') T'' where
  isCompl := by
    refine ⟨Submodule.disjoint_def.mpr fun x hx hx' => Prod.ext
      (Submodule.disjoint_def.mp h.isCompl.disjoint _ hx.1 hx'.1)
      (Submodule.disjoint_def.mp h'.isCompl.disjoint _ hx.2 hx'.2),
      codisjoint_iff.mpr (eq_top_iff.mpr fun x _ => ?_)⟩
    exact Submodule.mem_sup.mpr ⟨(x.1 - h.proj x.1, x.2 - h'.proj x.2),
      ⟨h.sub_proj_mem _, h'.sub_proj_mem _⟩, (h.proj x.1, h'.proj x.2),
      ⟨(h.proj x.1).2, (h'.proj x.2).2⟩, Prod.ext (sub_add_cancel ..) (sub_add_cancel ..)⟩
  lie_KP x hx y hy := ⟨h.lie_KP _ hx.1 _ hy.1, h'.lie_KP _ hx.2 _ hy.2⟩
  lie_PP x hx y hy := ⟨h.lie_PP _ hx.1 _ hy.1, h'.lie_PP _ hx.2 _ hy.2⟩
  symm_K g x hx := by rw [hT]; exact ⟨h.symm_K _ _ hx.1, h'.symm_K _ _ hx.2⟩
  symm_P g x hx := by rw [hT]; exact ⟨h.symm_P _ _ hx.1, h'.symm_P _ _ hx.2⟩

variable (P P') in
/-- `P × P'`, as a submodule and as a type of pairs. -/
def prodPartEquiv : P.prod P' ≃ₗ[R] P × P' where
  toFun x := (⟨x.1.1, x.2.1⟩, ⟨x.1.2, x.2.2⟩)
  invFun x := ⟨(x.1, x.2), x.1.2, x.2.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- An endomorphism of `P × P'` that acts on each factor by some map comes from endomorphisms of
`P` and `P'`. -/
theorem exists_image2 (E : Set (P →ₗ[R] P)) (E' : Set (P' →ₗ[R] P'))
    (d : P.prod P' →ₗ[R] P.prod P') (t : L → L) (t' : L' → L')
    (hd : ∀ y, (d y : L × L') = (t (y : L × L').1, t' (y : L × L').2))
    (hE : ∀ e : P →ₗ[R] P, (∀ y, (e y : L) = t y) → e ∈ E)
    (hE' : ∀ e : P' →ₗ[R] P', (∀ y, (e y : L') = t' y) → e ∈ E') :
    ∃ d' ∈ Set.image2 LinearMap.prodMap E E',
      (prodPartEquiv P P').toLinearMap ∘ₗ d = d' ∘ₗ (prodPartEquiv P P').toLinearMap := by
  let c := (prodPartEquiv P P').toLinearMap ∘ₗ d ∘ₗ (prodPartEquiv P P').symm.toLinearMap
  let e : P →ₗ[R] P := LinearMap.fst R P P' ∘ₗ c ∘ₗ LinearMap.inl R P P'
  let e' : P' →ₗ[R] P' := LinearMap.snd R P P' ∘ₗ c ∘ₗ LinearMap.inr R P P'
  have he : ∀ y, (e y : L) = t y := fun y => congrArg Prod.fst (hd _)
  have he' : ∀ y, (e' y : L') = t' y := fun y => congrArg Prod.snd (hd _)
  exact ⟨_, ⟨e, hE e he, e', hE' e' he', rfl⟩, LinearMap.ext fun y => Prod.ext
    (Subtype.ext ((congrArg Prod.fst (hd y)).trans (he (prodPartEquiv P P' y).1).symm))
    (Subtype.ext ((congrArg Prod.snd (hd y)).trans (he' (prodPartEquiv P P' y).2).symm))⟩

/-- **The count for a product of two pairs is the product of the counts.** -/
theorem hasCount_prod {σ : G → L →ₗ⁅R⁆ L} {σ' : G' → L' →ₗ⁅R⁆ L'} {φ ψ : PowerSeries ℕ}
    (h : HasCount S (pairDer K P) (pairSubst σ P) N φ)
    (h' : HasCount S (pairDer K' P') (pairSubst σ' P') N ψ)
    (hσ : ∃ g, ∀ x, σ g x = x) (hσ' : ∃ g, ∀ x, σ' g x = x) :
    HasCount S (pairDer (prodSubalgebra K K') (P.prod P')) (pairSubst (prodSymm σ σ') (P.prod P'))
      N (φ * ψ) := by
  obtain ⟨g₁, h₁⟩ := hσ
  obtain ⟨g₂, h₂⟩ := hσ'
  refine (h.prod h' (zero_mem_pairDer _ _) (zero_mem_pairDer _ _) (id_mem_pairSubst _ h₁)
    (id_mem_pairSubst _ h₂)).congr (prodPartEquiv P P') ?_ ?_ ?_ ?_
  · rintro _ ⟨e, ⟨x, hx, he⟩, e', ⟨x', hx', he'⟩, rfl⟩
    exact ⟨(prodPartEquiv P P').symm.toLinearMap ∘ₗ e.prodMap e' ∘ₗ
      (prodPartEquiv P P').toLinearMap,
      ⟨(x, x'), ⟨hx, hx'⟩, fun y => Prod.ext (he _) (he' _)⟩, rfl⟩
  · rintro d ⟨x, hx, hd⟩
    exact exists_image2 _ _ d (fun y => ⁅x.1, y⁆) (fun y => ⁅x.2, y⁆) hd
      (fun e he => ⟨x.1, hx.1, he⟩) fun e he => ⟨x.2, hx.2, he⟩
  · rintro _ ⟨e, ⟨g, he⟩, e', ⟨g', he'⟩, rfl⟩
    exact ⟨(prodPartEquiv P P').symm.toLinearMap ∘ₗ e.prodMap e' ∘ₗ
      (prodPartEquiv P P').toLinearMap,
      ⟨(g, g'), fun y => Prod.ext (he _) (he' _)⟩, rfl⟩
  · rintro d ⟨g, hd⟩
    exact exists_image2 _ _ d (fun y => σ g.1 y) (fun y => σ' g.2 y) hd
      (fun e he => ⟨g.1, he⟩) fun e he => ⟨g.2, he⟩

end Prod

end LieCohomology
