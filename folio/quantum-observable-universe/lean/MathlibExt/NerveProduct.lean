import MathlibExt.HomologyBialgebra
import MathlibExt.HomologyConjugate
import MathlibExt.HurewiczPrimitive
import MathlibExt.PrimitiveElementary

/-!
# The product on the homology of `GL(R)` and of `E(R)`

Let `μ : G × G →* G` be a homomorphism that is associative and has the unit as a two-sided unit, up
to a conjugation that may depend on a finite set of elements. Then `μ` makes the homology of the
nerve of `G` an algebra (`groupHomology.homologyProduct`).

This applies to the block sum of matrices on the groups `GL(R)` and `E(R)`
(`KTheory.BlockGroup.product`): two block sums are conjugate on every finite set by an elementary
matrix. For the same reason the product is commutative (`KTheory.BlockGroup.finConj_swap`).
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct SSet

universe u

namespace groupHomology

variable {G H K : Type u} [Group G] [Group H] [Group K]

/-- Two homomorphisms that are conjugate on every finite set. -/
def FinConj (F F' : G →* H) : Prop :=
  ∀ S : Set G, S.Finite → ∃ h : H, ∀ s ∈ S, F' s = h * F s * h⁻¹

variable (k : Type u) [CommRing k]

/-- The nerves of two homomorphisms that are conjugate on every finite set agree on homology. -/
theorem Hmap_eq_of_finConj {F F' : G →* H} (h : FinConj F F') (n : ℕ) :
    Hmap k (nmap F') n = Hmap k (nmap F) n := by
  have nat (f : G →* H) : HomologicalComplex.homologyMap ((SSet.chains k).map (nmap f)) n =
      HomologicalComplex.homologyMap (nerveIso k G).hom n ≫
        HomologicalComplex.homologyMap (chainsMap f (trivialMap k f)) n ≫
          HomologicalComplex.homologyMap (nerveIso k H).inv n := by
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
      ← Category.assoc, ← nerveIso_naturality, Category.assoc, Iso.hom_inv_id, Category.comp_id]
  have e : HomologicalComplex.homologyMap (chainsMap F' (trivialMap k F')) n =
      HomologicalComplex.homologyMap (chainsMap F (trivialMap k F)) n :=
    ModuleCat.hom_ext (KTheory.homologyMap_eq_of_conj k F F' h n)
  refine congrArg ModuleCat.Hom.hom ?_
  rw [nat, nat, e]

theorem HTmap_eq_of_finConj {F F' : G →* H} (h : FinConj F F') :
    HTmap k (nmap F') = HTmap k (nmap F) :=
  HT_hom_ext fun n x => by rw [HTmap_ι, HTmap_ι, Hmap_eq_of_finConj k h]

theorem nmap_comp (f : G →* H) (g : H →* K) : nmap (g.comp f) = nmap f ≫ nmap g := by
  refine NatTrans.ext (funext fun ⟨m⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction m using SimplexCategory.rec with
  | _ m =>
  refine bar_injective ?_
  change _ = bar ((nmap g).app _ ((nmap f).app _ x))
  rw [bar_map, bar_map, bar_map]
  rfl

theorem nmap_id : nmap (MonoidHom.id G) = 𝟙 (N G) := by
  refine NatTrans.ext (funext fun ⟨m⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction m using SimplexCategory.rec with
  | _ m =>
  refine bar_injective ?_
  rw [bar_map]
  rfl

instance : Subsingleton ((N G) _⦋0⦌) :=
  ⟨fun _ _ => bar_injective (funext fun i => i.elim0)⟩

variable (G) in
/-- The vertex of the nerve. -/
noncomputable def vertex : (N G) _⦋0⦌ := (bar_surjective (G := G) (n := 0) fun i => i.elim0).choose

/-- The trivial homomorphism is constant on nerves. -/
theorem nmap_one_app (n : ℕ) (x : (N G) _⦋n⦌) :
    (nmap (1 : G →* H)).app _ x = pt (vertex H) n := by
  have h : (nmap (1 : G →* PUnit.{u + 1})).app _ x = pt (vertex PUnit.{u + 1}) n :=
    bar_injective (funext fun _ => rfl)
  have e : nmap (1 : G →* H) = nmap (1 : G →* PUnit.{u + 1}) ≫ nmap (1 : PUnit.{u + 1} →* H) :=
    nmap_comp (1 : G →* PUnit.{u + 1}) (1 : PUnit.{u + 1} →* H)
  rw [e]
  refine (congrArg ((nmap (1 : PUnit.{u + 1} →* H)).app _) h).trans ?_
  rw [app_pt]
  exact congrArg (pt · n) (Subsingleton.elim _ _)

theorem atRight_eq : atRight (N G) (vertex H) = nmap (MonoidHom.inl G H) ≫ prodNerve G H := by
  refine NatTrans.ext (funext fun ⟨m⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction m using SimplexCategory.rec with
  | _ m =>
  refine Prod.ext ?_ ?_
  · exact (congrArg (fun f => f.app _ x) ((nmap_comp (MonoidHom.inl G H) (MonoidHom.fst G H)).symm.trans
      nmap_id)).symm
  · exact ((congrArg (fun f => f.app _ x)
      (nmap_comp (MonoidHom.inl G H) (MonoidHom.snd G H)).symm).trans (nmap_one_app m x)).symm

theorem atLeft_eq : atLeft (N H) (vertex G) = nmap (MonoidHom.inr G H) ≫ prodNerve G H := by
  refine NatTrans.ext (funext fun ⟨m⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction m using SimplexCategory.rec with
  | _ m =>
  refine Prod.ext ?_ ?_
  · exact ((congrArg (fun f => f.app _ x)
      (nmap_comp (MonoidHom.inr G H) (MonoidHom.fst G H)).symm).trans (nmap_one_app m x)).symm
  · exact (congrArg (fun f => f.app _ x) ((nmap_comp (MonoidHom.inr G H) (MonoidHom.snd G H)).symm.trans
      nmap_id)).symm

/-- The product on the nerve given by a homomorphism `G × G →* G`. -/
noncomputable def nerveMul (μ : G × G →* G) : N G ⊗ N G ⟶ N G := inv (prodNerve G G) ≫ nmap μ

variable (μ : G × G →* G)

theorem nerveMul_left : prodNerve (G × G) G ≫ (prodNerve G G ⊗ₘ 𝟙 _) ≫ (nerveMul μ ⊗ₘ 𝟙 _) ≫
    nerveMul μ = nmap (μ.comp (μ.prodMap (MonoidHom.id G))) := by
  have e : (prodNerve G G ⊗ₘ 𝟙 (N G)) ≫ (nerveMul μ ⊗ₘ 𝟙 _) = nmap μ ⊗ₘ nmap (MonoidHom.id G) := by
    rw [tensorHom_comp_tensorHom, nerveMul, IsIso.hom_inv_id_assoc, Category.comp_id, nmap_id]
  rw [← Category.assoc (prodNerve G G ⊗ₘ 𝟙 _), e, ← Category.assoc, ← prodNerve_naturality, nerveMul,
    Category.assoc, IsIso.hom_inv_id_assoc, nmap_comp]

/-- The associativity isomorphism of groups. -/
def assocHom (G : Type u) [Group G] : (G × G) × G →* G × (G × G) := MulEquiv.prodAssoc.toMonoidHom

theorem prodNerve_assoc : prodNerve (G × G) G ≫ (prodNerve G G ⊗ₘ 𝟙 _) ≫ prodAssoc _ _ _ =
    nmap (assocHom G) ≫ prodNerve G (G × G) ≫ (𝟙 _ ⊗ₘ prodNerve G G) := by
  refine NatTrans.ext (funext fun ⟨m⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction m using SimplexCategory.rec with
  | _ m =>
  have h₁ : (nmap (MonoidHom.fst G (G × G))).app _ ((nmap (assocHom G)).app _ x) =
      (nmap (MonoidHom.fst G G)).app _ ((nmap (MonoidHom.fst (G × G) G)).app _ x) :=
    congrArg (fun f => f.app _ x) ((nmap_comp (assocHom G) (MonoidHom.fst G (G × G))).symm.trans
      (nmap_comp (MonoidHom.fst (G × G) G) (MonoidHom.fst G G)))
  have h₂ : (nmap (MonoidHom.fst G G)).app _ ((nmap (MonoidHom.snd G (G × G))).app _
      ((nmap (assocHom G)).app _ x)) =
      (nmap (MonoidHom.snd G G)).app _ ((nmap (MonoidHom.fst (G × G) G)).app _ x) :=
    congrArg (fun f => f.app _ x)
      (((congrArg (nmap (assocHom G) ≫ ·) (nmap_comp (MonoidHom.snd G (G × G)) (MonoidHom.fst G G))).symm.trans
        (nmap_comp (assocHom G) ((MonoidHom.fst G G).comp (MonoidHom.snd G (G × G)))).symm).trans
      (nmap_comp (MonoidHom.fst (G × G) G) (MonoidHom.snd G G)))
  have h₃ : (nmap (MonoidHom.snd G G)).app _ ((nmap (MonoidHom.snd G (G × G))).app _
      ((nmap (assocHom G)).app _ x)) = (nmap (MonoidHom.snd (G × G) G)).app _ x :=
    congrArg (fun f => f.app _ x)
      ((congrArg (nmap (assocHom G) ≫ ·) (nmap_comp (MonoidHom.snd G (G × G)) (MonoidHom.snd G G))).symm.trans
        (nmap_comp (assocHom G) ((MonoidHom.snd G G).comp (MonoidHom.snd G (G × G)))).symm)
  exact Prod.ext h₁.symm (Prod.ext h₂.symm h₃.symm)

theorem nerveMul_right : prodNerve (G × G) G ≫ (prodNerve G G ⊗ₘ 𝟙 _) ≫ prodAssoc _ _ _ ≫
    (𝟙 _ ⊗ₘ nerveMul μ) ≫ nerveMul μ =
      nmap ((μ.comp ((MonoidHom.id G).prodMap μ)).comp (assocHom G)) := by
  have e : (𝟙 (N G) ⊗ₘ prodNerve G G) ≫ (𝟙 _ ⊗ₘ nerveMul μ) = nmap (MonoidHom.id G) ⊗ₘ nmap μ := by
    rw [tensorHom_comp_tensorHom, nerveMul, IsIso.hom_inv_id_assoc, Category.comp_id, nmap_id]
  have a := congrArg (· ≫ (𝟙 (N G) ⊗ₘ nerveMul μ) ≫ nerveMul μ) (prodNerve_assoc (G := G))
  simp only [Category.assoc] at a
  rw [a, ← Category.assoc (𝟙 (N G) ⊗ₘ prodNerve G G), e, ← Category.assoc (prodNerve G (G × G)),
    ← prodNerve_naturality, nerveMul, Category.assoc, IsIso.hom_inv_id_assoc, nmap_comp, nmap_comp]

variable {k μ}

/-- **The product on the homology of a group**, from a homomorphism `μ : G × G →* G` that is
associative and unital up to conjugation on finite sets. -/
noncomputable def homologyProduct
    (h₁ : FinConj ((μ.comp ((MonoidHom.id G).prodMap μ)).comp (assocHom G))
      (μ.comp (μ.prodMap (MonoidHom.id G))))
    (h₂ : FinConj (MonoidHom.id G) (μ.comp (MonoidHom.inr G G)))
    (h₃ : FinConj (MonoidHom.id G) (μ.comp (MonoidHom.inl G G))) : HomologyProduct k (N G) where
  μ := nerveMul μ
  e := vertex G
  assoc x := by
    let P := prodNerve (G × G) G ≫ (prodNerve G G ⊗ₘ 𝟙 (N G))
    obtain ⟨y, rfl⟩ : ∃ y, HTmap k P y = x :=
      ⟨HTmap k (inv P) x, by rw [← HTmap_comp, IsIso.inv_hom_id, HTmap_id]⟩
    rw [← HTmap_comp, ← HTmap_comp]
    have a : P ≫ (nerveMul μ ⊗ₘ 𝟙 _) ≫ nerveMul μ = _ := (Category.assoc _ _ _).trans (nerveMul_left μ)
    have b : P ≫ prodAssoc _ _ _ ≫ (𝟙 _ ⊗ₘ nerveMul μ) ≫ nerveMul μ = _ :=
      (Category.assoc _ _ _).trans (nerveMul_right μ)
    rw [a, b, HTmap_eq_of_finConj k h₁]
  one_mul x := by
    rw [crossT_point_left, ← HTmap_comp, atLeft_eq, nerveMul, Category.assoc, IsIso.hom_inv_id_assoc,
      ← nmap_comp, HTmap_eq_of_finConj k h₂, nmap_id, HTmap_id]
  mul_one x := by
    rw [crossT_point_right, ← HTmap_comp, atRight_eq, nerveMul, Category.assoc,
      IsIso.hom_inv_id_assoc, ← nmap_comp, HTmap_eq_of_finConj k h₃, nmap_id, HTmap_id]

end groupHomology

namespace KTheory

open groupHomology

variable (R : Type u) [Ring R]

/-- Even and odd indices. -/
def evenOdd (i : Fin 2) (a : ℕ) : ℕ := 2 * a + i

theorem injective_evenOdd : Function.Injective fun x : Fin 2 × ℕ => evenOdd x.1 x.2 := fun x y h => by
  have h : 2 * x.2 + (x.1 : ℕ) = 2 * y.2 + (y.1 : ℕ) := h
  have h1 := x.1.2
  have h2 := y.1.2
  exact Prod.ext (Fin.ext (by omega)) (by omega)

/-- A group over `GL(R)` that contains `E(R)`, with the two maps that put a matrix in the even and
in the odd places. -/
structure BlockGroup (Γ : Type u) [Group Γ] where
  /-- The matrix of an element. -/
  coe : Γ →* stableGL R
  coe_injective : Function.Injective coe
  elementary_le : elementaryGL R ≤ coe.range
  /-- The two block embeddings. -/
  place : Fin 2 → Γ →* Γ
  coe_place (i : Fin 2) (x : Γ) : coe (place i x) = pushGL (injective_block injective_evenOdd i) (coe x)

/-- `GL(R)`, with the blocks of even and of odd indices. -/
noncomputable def stableBlocks : BlockGroup R (stableGL R) where
  coe := MonoidHom.id _
  coe_injective := Function.injective_id
  elementary_le x _ := ⟨x, rfl⟩
  place i := pushGL (injective_block injective_evenOdd i)
  coe_place _ _ := rfl

/-- `E(R)`, with the blocks of even and of odd indices. -/
noncomputable def elementaryBlocks : BlockGroup R (elementaryGL R) where
  coe := (elementaryGL R).subtype
  coe_injective := Subtype.val_injective
  elementary_le x hx := ⟨⟨x, hx⟩, rfl⟩
  place i := pushE (injective_block injective_evenOdd i)
  coe_place _ _ := rfl

/-- The indices of the three blocks of `(a ⊕ b) ⊕ c`. -/
def leftBlocks : Fin 3 → ℕ → ℕ := ![fun a => 2 * (2 * a), fun a => 2 * (2 * a + 1), fun a => 2 * a + 1]

/-- The indices of the three blocks of `a ⊕ (b ⊕ c)`. -/
def rightBlocks : Fin 3 → ℕ → ℕ := ![fun a => 2 * a, fun a => 2 * (2 * a) + 1, fun a => 2 * (2 * a + 1) + 1]

theorem injective_leftBlocks : Function.Injective fun x : Fin 3 × ℕ => leftBlocks x.1 x.2 := by
  rintro ⟨i, a⟩ ⟨j, b⟩ h
  fin_cases i <;> fin_cases j <;> simp [leftBlocks] at h ⊢ <;> omega

theorem injective_rightBlocks : Function.Injective fun x : Fin 3 × ℕ => rightBlocks x.1 x.2 := by
  rintro ⟨i, a⟩ ⟨j, b⟩ h
  fin_cases i <;> fin_cases j <;> simp [rightBlocks] at h ⊢ <;> omega

variable {R} in
theorem pushGL_comp {e e' : ℕ → ℕ} (he : Function.Injective e) (he' : Function.Injective e')
    (g : stableGL R) : pushGL he (pushGL he' g) = pushGL (he.comp he') g := by
  have h₁ : blockIn R e * blockIn R e' = blockIn R (e ∘ e') :=
    LinearMap.ext fun v => (Finsupp.mapDomain_comp (v := v)).symm
  have h₂ : blockOut R e' he' * blockOut R e he = blockOut R (e ∘ e') (he.comp he') :=
    LinearMap.ext fun v => Finsupp.ext fun i => rfl
  refine Subtype.ext (Units.ext ?_)
  change push he (push he' (g.1 : StableEnd R)) = push (he.comp he') (g.1 : StableEnd R)
  rw [push_apply, push_apply, push_apply, add_sub_cancel_left, ← h₁, ← h₂]
  simp only [mul_assoc]

variable {R} in
theorem blockSum_three {e : Fin 3 → ℕ → ℕ} (he : Function.Injective fun x : Fin 3 × ℕ => e x.1 x.2)
    (a b c : stableGL R) : blockSum R he ![a, b, c] = pushGL (injective_block he 0) a *
      pushGL (injective_block he 1) b * pushGL (injective_block he 2) c := by
  have h : (![a, b, c] : Fin 3 → stableGL R) =
      Pi.mulSingle 0 a * Pi.mulSingle 1 b * Pi.mulSingle 2 c := by
    funext i
    fin_cases i <;> simp [Pi.mulSingle, Function.update]
  rw [h, map_mul, map_mul, blockSum_mulSingle, blockSum_mulSingle, blockSum_mulSingle]

/-- The odd and the even indices. -/
def oddEven (i : Fin 2) (a : ℕ) : ℕ := 2 * a + (1 - i)

theorem injective_oddEven : Function.Injective fun x : Fin 2 × ℕ => oddEven x.1 x.2 := fun x y h => by
  have h : 2 * x.2 + (1 - (x.1 : ℕ)) = 2 * y.2 + (1 - (y.1 : ℕ)) := h
  have h1 := x.1.2
  have h2 := y.1.2
  exact Prod.ext (Fin.ext (by omega)) (by omega)

variable {R} in
theorem blockSum_two {e : Fin 2 → ℕ → ℕ} (he : Function.Injective fun x : Fin 2 × ℕ => e x.1 x.2)
    (a b : stableGL R) : blockSum R he ![a, b] =
      pushGL (injective_block he 0) a * pushGL (injective_block he 1) b := by
  have h : (![a, b] : Fin 2 → stableGL R) = Pi.mulSingle 0 a * Pi.mulSingle 1 b := by
    funext i
    fin_cases i <;> simp [Pi.mulSingle, Function.update]
  rw [h, map_mul, blockSum_mulSingle, blockSum_mulSingle]

namespace BlockGroup

variable {R} {Γ : Type u} [Group Γ] (B : BlockGroup R Γ)

theorem commute_place (x y : Γ) : Commute (B.place 0 x) (B.place 1 y) := B.coe_injective <| by
  rw [map_mul, map_mul, B.coe_place, B.coe_place]
  exact commute_block injective_evenOdd (by decide : (0 : Fin 2) ≠ 1) _ _

/-- The block sum. -/
noncomputable def mul : Γ × Γ →* Γ where
  toFun x := B.place 0 x.1 * B.place 1 x.2
  map_one' := by rw [Prod.fst_one, Prod.snd_one, map_one, map_one, one_mul]
  map_mul' x y := by
    rw [Prod.fst_mul, Prod.snd_mul, map_mul, map_mul]
    exact (B.commute_place y.1 x.2).mul_mul_mul_comm _ _

theorem coe_mul (x y : Γ) : B.coe (B.mul (x, y)) =
    pushGL (injective_block injective_evenOdd 0) (B.coe x) *
      pushGL (injective_block injective_evenOdd 1) (B.coe y) := by
  rw [← B.coe_place, ← B.coe_place, ← map_mul]
  rfl

theorem coe_mul_left (a b c : Γ) : B.coe (B.mul (B.mul (a, b), c)) =
    blockSum R injective_leftBlocks ![B.coe a, B.coe b, B.coe c] := by
  rw [coe_mul, coe_mul, blockSum_three, MonoidHom.map_mul, pushGL_comp, pushGL_comp]
  rfl

theorem coe_mul_right (a b c : Γ) : B.coe (B.mul (a, B.mul (b, c))) =
    blockSum R injective_rightBlocks ![B.coe a, B.coe b, B.coe c] := by
  rw [coe_mul, coe_mul, blockSum_three, MonoidHom.map_mul, pushGL_comp, pushGL_comp, ← mul_assoc]
  rfl

/-- Homomorphisms to `Γ` that are conjugate in `GL(R)` by an elementary matrix on every finite
set are conjugate in `Γ`. -/
theorem finConj_of_coe {G : Type u} [Group G] {F F' : G →* Γ}
    (h : ∀ S : Set G, S.Finite → ∃ h ∈ elementaryGL R, ∀ s ∈ S, B.coe (F' s) = h * B.coe (F s) * h⁻¹) :
    FinConj F F' := fun S hS => by
  obtain ⟨h, hh, H⟩ := h S hS
  obtain ⟨g, rfl⟩ := B.elementary_le hh
  exact ⟨g, fun s hs => B.coe_injective <| by rw [H s hs, map_mul, map_mul, map_inv]⟩

theorem finConj_assoc : FinConj ((B.mul.comp ((MonoidHom.id _).prodMap B.mul)).comp (assocHom _))
    (B.mul.comp (B.mul.prodMap (MonoidHom.id _))) := B.finConj_of_coe fun S hS => by
  obtain ⟨h, hh, H⟩ := exists_blockSum_conj (R := R) injective_rightBlocks injective_leftBlocks
    (hS.image fun t => ![B.coe t.1.1, B.coe t.1.2, B.coe t.2])
  refine ⟨h, hh, fun s hs => ?_⟩
  exact (B.coe_mul_left s.1.1 s.1.2 s.2).trans ((H _ ⟨s, hs, rfl⟩).trans
    (congrArg (h * · * h⁻¹) (B.coe_mul_right s.1.1 s.1.2 s.2).symm))

theorem finConj_swap : FinConj B.mul (B.mul.comp (MulEquiv.prodComm (M := Γ) (N := Γ)).toMonoidHom) :=
  B.finConj_of_coe fun S hS => by
  obtain ⟨h, hh, H⟩ := exists_blockSum_conj (R := R) injective_evenOdd injective_oddEven
    (hS.image fun t => ![B.coe t.1, B.coe t.2])
  refine ⟨h, hh, fun s hs => ?_⟩
  have e := H _ ⟨s, hs, rfl⟩
  rw [blockSum_two, blockSum_two] at e
  refine (B.coe_mul s.2 s.1).trans (Eq.trans ?_ (e.trans (congrArg (h * · * h⁻¹) (B.coe_mul s.1 s.2).symm)))
  exact commute_block injective_evenOdd (by decide : (0 : Fin 2) ≠ 1) _ _

theorem finConj_place (i : Fin 2) : FinConj (MonoidHom.id Γ) (B.place i) :=
  B.finConj_of_coe fun S hS => by
  obtain ⟨h, hh, H⟩ := exists_pushGL_conj (injective_block injective_evenOdd i) (hS.image B.coe)
  refine ⟨h⁻¹, inv_mem hh, fun s hs => ?_⟩
  have e := H (B.coe s) ⟨s, hs, rfl⟩
  rw [B.coe_place]
  conv_rhs => rw [MonoidHom.id_apply, e]
  group

variable (k : Type u) [CommRing k]

/-- **The product on homology from the block sum of matrices.** -/
noncomputable def product : HomologyProduct k (N Γ) :=
  homologyProduct B.finConj_assoc
    (by
      have e : B.mul.comp (MonoidHom.inr _ _) = B.place 1 := MonoidHom.ext fun x =>
        (congrArg (· * B.place 1 x) (map_one (B.place 0))).trans (one_mul _)
      rw [e]; exact B.finConj_place 1)
    (by
      have e : B.mul.comp (MonoidHom.inl _ _) = B.place 0 := MonoidHom.ext fun x =>
        (congrArg (B.place 0 x * ·) (map_one (B.place 1))).trans (mul_one _)
      rw [e]; exact B.finConj_place 0)

end BlockGroup

end KTheory

