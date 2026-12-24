import MathlibExt.QuantumKoszul.ProjectiveDimension
import MathlibExt.RigidDual.InducedExt

/-!
# Injective dimension of modules over a Hopf algebra with a regular triple

`A` is a Hopf algebra over a commutative ring `R`, projective as a module, with a right regular `q`-normal triple
`b, c, a` that generates the kernel of the counit, and `B` is an algebra isomorphic to `A`.

* `koszul_exact₁`, `koszul_exact₂`, `koszul_injective`: the Koszul complex
  `0 → B ⊗ M → (B ⊗ M)³ → (B ⊗ M)³ → B ⊗ M → M → 0` is exact for every `B`-module `M`. For a module that is projective
  over `R` this is `deltaOp_regular`. For the others we take a free cover with kernel `K` and move up one degree at a
  time.
* `ext_eq_zero_of_ground`: if `Extⁱ (M, W) = 0` over `R` for `i > n`, then `Extⁱ (M, W) = 0` over `B` for `i > n + 3`.
* `injectiveDimension_hopf_iff`: a `B`-module has finite injective dimension over `B` if and only if it has finite
  injective dimension over `R`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite HopfAlgebra Coalgebra CategoryTheory Abelian MathlibExt.RigidDual

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u w w'

section Naturality

variable {R E V V' : Type*} [CommRing R] [Ring E] [Algebra R E] [AddCommGroup V] [Module E V] [Module R V]
  [IsScalarTower R E V] [AddCommGroup V'] [Module E V'] [Module R V'] [IsScalarTower R E V'] {q : Rˣ} {l : R}
  {b c d : V →ₗ[E] V} {b' c' d' : V' →ₗ[E] V'}

/-- A homomorphism on each of three summands. -/
def triple (f : V →ₗ[E] V') : (V × V × V) →ₗ[E] (V' × V' × V') := f.prodMap (f.prodMap f)

theorem shiftOp_natural (f : V →ₗ[E] V') (hd : ∀ v, f (d v) = d' (f v)) (r : R) (v : V) :
    f (shiftOp d r v) = shiftOp d' r (f v) := by
  rw [shiftOp_apply, shiftOp_apply, map_sub, hd, LinearMap.map_smul_of_tower]

theorem o₁_natural (f : V →ₗ[E] V') (hb : ∀ v, f (b v) = b' (f v)) (hc : ∀ v, f (c v) = c' (f v))
    (hd : ∀ v, f (d v) = d' (f v)) (v : V × V × V) : f (o₁ l b c d v) = o₁ l b' c' d' (triple f v) := by
  rw [o₁_apply, o₁_apply, map_add, map_add, hb, hc, shiftOp_natural f hd]; rfl

theorem o₂_natural (f : V →ₗ[E] V') (hb : ∀ v, f (b v) = b' (f v)) (hc : ∀ v, f (c v) = c' (f v))
    (hd : ∀ v, f (d v) = d' (f v)) (v : V × V × V) :
    triple f (o₂ q l b c d v) = o₂ q l b' c' d' (triple f v) := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · change f (shiftOp d (q * l) v.2.1 - c v.1) = shiftOp d' (q * l) (f v.2.1) - c' (f v.1)
    rw [map_sub, hc, shiftOp_natural f hd]
  · change f (b v.1 + shiftOp d (q * l) v.2.2) = b' (f v.1) + shiftOp d' (q * l) (f v.2.2)
    rw [map_add, hb, shiftOp_natural f hd]
  · change f (-((q : R) • (b v.2.1 + c v.2.2))) = -((q : R) • (b' (f v.2.1) + c' (f v.2.2)))
    rw [map_neg, LinearMap.map_smul_of_tower, map_add, hb, hc]

theorem o₃_natural (f : V →ₗ[E] V') (hb : ∀ v, f (b v) = b' (f v)) (hc : ∀ v, f (c v) = c' (f v))
    (hd : ∀ v, f (d v) = d' (f v)) (v : V) : triple f (o₃ q l b c d v) = o₃ q l b' c' d' (f v) := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · exact shiftOp_natural f hd _ _
  · change f ((q : R) • c v) = (q : R) • c' (f v)
    rw [LinearMap.map_smul_of_tower, hc]
  · change f (-((q : R) • b v)) = -((q : R) • b' (f v))
    rw [map_neg, LinearMap.map_smul_of_tower, hb]

theorem triple_surjective {f : V →ₗ[E] V'} (h : Function.Surjective f) : Function.Surjective (triple f) :=
  h.prodMap (h.prodMap h)

theorem triple_injective {f : V →ₗ[E] V'} (h : Function.Injective f) : Function.Injective (triple f) :=
  h.prodMap (h.prodMap h)

theorem triple_exact {V'' : Type*} [AddCommGroup V''] [Module E V''] {f : V →ₗ[E] V'} {g : V' →ₗ[E] V''}
    (h : Function.Exact f g) (y : V' × V' × V') (hy : triple g y = 0) : ∃ x, triple f x = y := by
  obtain ⟨x₁, h₁⟩ := (h _).1 (congrArg Prod.fst hy)
  obtain ⟨x₂, h₂⟩ := (h _).1 (congrArg (fun v => v.2.1) hy)
  obtain ⟨x₃, h₃⟩ := (h _).1 (congrArg (fun v => v.2.2) hy)
  exact ⟨(x₁, x₂, x₃), Prod.ext h₁ (Prod.ext h₂ h₃)⟩

end Naturality

theorem exists_decidableEq (M : Type*) : Nonempty (DecidableEq M) :=
  haveI (a b : M) : Nonempty (Decidable (a = b)) := by
    by_cases h : a = b
    · exact ⟨isTrue h⟩
    · exact ⟨isFalse h⟩
  ⟨fun a b => (this a b).some⟩

variable {R A B : Type u} [CommRing R] [Ring A] [HopfAlgebra R A] [Ring B] [Algebra R B] (e : A ≃ₐ[R] B)

/-- The operators `v ↦ v · δ (x)` commute with the homomorphisms `B ⊗ f`. -/
theorem deltaOp_natural {M N : Type u} [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M]
    [AddCommGroup N] [Module R N] [Module B N] [IsScalarTower R B N] (f : M →ₗ[B] N) (x : A) (v : B ⊗[R] M) :
    induce (L := B) (f.restrictScalars R) (deltaOp e x v) = deltaOp e x (induce (f.restrictScalars R) v) := by
  induction v with
  | zero => simp only [map_zero]
  | add v v' h h' => simp only [map_add, h, h']
  | tmul y m =>
    have r := Repr.arbitrary R x
    change _ = deltaOp e x (y ⊗ₜ f m)
    rw [deltaOp_eq e r, deltaOp_eq e r, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    exact congrArg (TensorProduct.tmul R (y * e (r.left i))) (map_smul f (e (antipode R (r.right i))) m)

variable {q : Rˣ} {l : R} {b c a : A}

theorem moduleAug_natural {M N : Type u} [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M] [AddCommGroup N]
    [Module R N] [Module B N] [IsScalarTower R B N] (f : M →ₗ[B] N) (v : B ⊗[R] M) : moduleAug B N (induce (f.restrictScalars R) v) = f (moduleAug B M v) := by
  induction v with
  | zero => simp only [map_zero]
  | add v v' h h' => simp only [map_add, h, h']
  | tmul y m => exact (map_smul f y m).symm

/-- The differentials of the Koszul complex on `B ⊗ M`. -/
def kos₁ (l : R) (b c a : A) (M : Type u) [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M] :
    (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M) →ₗ[B] B ⊗[R] M := o₁ l (deltaOp e b) (deltaOp e c) (deltaOp e a)

@[inherit_doc kos₁]
def kos₂ (q : Rˣ) (l : R) (b c a : A) (M : Type u) [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M] :
    (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M) →ₗ[B] (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M) :=
  o₂ q l (deltaOp e b) (deltaOp e c) (deltaOp e a)

@[inherit_doc kos₁]
def kos₃ (q : Rˣ) (l : R) (b c a : A) (M : Type u) [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M] :
    B ⊗[R] M →ₗ[B] (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M) := o₃ q l (deltaOp e b) (deltaOp e c) (deltaOp e a)

section KosNatural

variable {M N : Type u} [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M] [AddCommGroup N] [Module R N]
  [Module B N] [IsScalarTower R B N] (f : M →ₗ[B] N)

theorem kos₁_natural (v) :
    induce (f.restrictScalars R) (kos₁ e l b c a M v) = kos₁ e l b c a N (triple (induce (f.restrictScalars R)) v) :=
  o₁_natural _ (deltaOp_natural e f b) (deltaOp_natural e f c) (deltaOp_natural e f a) v

theorem kos₂_natural (v) : triple (induce (f.restrictScalars R)) (kos₂ e q l b c a M v) =
    kos₂ e q l b c a N (triple (induce (f.restrictScalars R)) v) :=
  o₂_natural _ (deltaOp_natural e f b) (deltaOp_natural e f c) (deltaOp_natural e f a) v

theorem kos₃_natural (v) : triple (induce (f.restrictScalars R)) (kos₃ e q l b c a M v) =
    kos₃ e q l b c a N (induce (f.restrictScalars R) v) :=
  o₃_natural _ (deltaOp_natural e f b) (deltaOp_natural e f c) (deltaOp_natural e f a) v

end KosNatural

section Cover

variable [Module.Projective R A] (h : QTriple q b c a) (hr : RightRegular l b c a) (hg : GeneratesLeft l b c a)

include h hr in
/-- The three operators are regular on a free module. -/
theorem free_regular (ι : Type u) :
    OpRegular (V := B ⊗[R] (ι →₀ B)) q l (deltaOp e b) (deltaOp e c) (deltaOp e a) := by
  haveI : Module.Projective R B := Module.Projective.of_equiv e.toLinearEquiv
  haveI : Module.Projective R (ι →₀ B) := finsupp_projective ι
  obtain ⟨_⟩ := exists_decidableEq (ι →₀ B)
  exact deltaOp_regular e h hr

section Step

variable {K F M : Type u} [AddCommGroup K] [Module R K] [Module B K] [IsScalarTower R B K] [AddCommGroup F]
  [Module R F] [Module B F] [IsScalarTower R B F] [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M]
  {i : K →ₗ[B] F} {π : F →ₗ[B] M} (hi : Function.Injective i) (hπ : Function.Surjective π) (hex : Function.Exact i π)
  (hF : OpRegular (V := B ⊗[R] F) q l (deltaOp e b) (deltaOp e c) (deltaOp e a))

include e hi in
theorem inducedInjective : Function.Injective (induce (L := B) (i.restrictScalars R)) := by
  haveI : Module.Projective R B := Module.Projective.of_equiv e.toLinearEquiv
  exact induce_injective hi

include hπ in
theorem inducedSurjective : Function.Surjective (induce (L := B) (π.restrictScalars R)) := induce_surjective hπ

include hπ hex in
theorem inducedExact : Function.Exact (induce (L := B) (i.restrictScalars R)) (induce (π.restrictScalars R)) :=
  induce_exact (i := i.restrictScalars R) (π := π.restrictScalars R) hex hπ

include hπ hex in
theorem tripleExact (y) (hy : triple (induce (L := B) (π.restrictScalars R)) y = 0) :
    ∃ x, triple (induce (i.restrictScalars R)) x = y := triple_exact (inducedExact hπ hex) y hy

include hπ hex in
theorem triple_comp (x) :
    triple (induce (L := B) (π.restrictScalars R)) (triple (induce (i.restrictScalars R)) x) = 0 :=
  have hz := (inducedExact (R := R) hπ hex).apply_apply_eq_zero
  Prod.ext (hz _) (Prod.ext (hz _) (hz _))

omit [Module.Projective R A] in
include hπ hF in
theorem kos₁_kos₂_of_cover (v) : kos₁ e l b c a M (kos₂ e q l b c a M v) = 0 := by
  obtain ⟨w, rfl⟩ := triple_surjective (inducedSurjective (R := R) hπ) v
  have h₀ : kos₁ e l b c a F (kos₂ e q l b c a F w) = 0 := o₁_o₂ hF w
  rw [← kos₂_natural, ← kos₁_natural, h₀, map_zero]

omit [Module.Projective R A] in
include hπ hF in
theorem kos₂_kos₃_of_cover (v) : kos₂ e q l b c a M (kos₃ e q l b c a M v) = 0 := by
  obtain ⟨w, rfl⟩ := inducedSurjective (R := R) hπ v
  have h₀ : kos₂ e q l b c a F (kos₃ e q l b c a F w) = 0 := o₂_o₃ hF w
  rw [← kos₃_natural, ← kos₂_natural, h₀, map_zero]

omit [Module.Projective R A] in
include hg hi hπ hex hF in
theorem exact₁_of_cover (v) (hv : kos₁ e l b c a M v = 0) : ∃ w, kos₂ e q l b c a M w = v := by
  obtain ⟨y, rfl⟩ := triple_surjective (inducedSurjective (R := R) hπ) v
  obtain ⟨x, hx⟩ := (inducedExact (R := R) hπ hex (kos₁ e l b c a F y)).1 (by rw [kos₁_natural, hv])
  obtain ⟨z, rfl⟩ : ∃ z, kos₁ e l b c a K z = x := by
    refine (koszul_exact₀ e hg x).1 (hi ?_)
    rw [map_zero, ← moduleAug_natural (R := R) i x]
    exact (koszul_exact₀ e hg _).2 ⟨y, hx.symm⟩
  obtain ⟨t, ht⟩ : ∃ t, kos₂ e q l b c a F t = y - triple (induce (i.restrictScalars R)) z :=
    op_exact₁ hF _ (by
      change kos₁ e l b c a F _ = 0
      rw [map_sub, ← kos₁_natural, hx, sub_self])
  exact ⟨triple (induce (π.restrictScalars R)) t, by rw [← kos₂_natural, ht, map_sub, triple_comp hπ hex, sub_zero]⟩

include hi hπ hex hF in
theorem exact₂_of_cover (hK : ∀ x, kos₁ e l b c a K x = 0 → ∃ w, kos₂ e q l b c a K w = x) (v)
    (hv : kos₂ e q l b c a M v = 0) : ∃ w, kos₃ e q l b c a M w = v := by
  obtain ⟨y, rfl⟩ := triple_surjective (inducedSurjective (R := R) hπ) v
  obtain ⟨x, hx⟩ := tripleExact (R := R) hπ hex (kos₂ e q l b c a F y) (by rw [kos₂_natural, hv])
  have h₀ : kos₁ e l b c a F (kos₂ e q l b c a F y) = 0 := o₁_o₂ hF y
  obtain ⟨z, rfl⟩ := hK x (inducedInjective (R := R) e hi (by rw [kos₁_natural, hx, h₀, map_zero]))
  obtain ⟨t, ht⟩ : ∃ t, kos₃ e q l b c a F t = y - triple (induce (i.restrictScalars R)) z :=
    op_exact₂ hF _ (by
      change kos₂ e q l b c a F _ = 0
      rw [map_sub, ← kos₂_natural, hx, sub_self])
  exact ⟨induce (π.restrictScalars R) t, by rw [← kos₃_natural, ht, map_sub, triple_comp hπ hex, sub_zero]⟩

include hi hπ hex hF in
theorem injective_of_cover (hK : ∀ x, kos₂ e q l b c a K x = 0 → ∃ w, kos₃ e q l b c a K w = x) :
    Function.Injective (kos₃ e q l b c a M) := by
  refine (injective_iff_map_eq_zero _).2 fun v hv => ?_
  obtain ⟨y, rfl⟩ := inducedSurjective (R := R) hπ v
  obtain ⟨x, hx⟩ := tripleExact (R := R) hπ hex (kos₃ e q l b c a F y) (by rw [kos₃_natural, hv])
  have h₀ : kos₂ e q l b c a F (kos₃ e q l b c a F y) = 0 := o₂_o₃ hF y
  obtain ⟨z, rfl⟩ := hK x (triple_injective (inducedInjective (R := R) e hi) (by rw [kos₂_natural, hx, h₀, map_zero]))
  have ht : y = induce (i.restrictScalars R) z := o₃_injective hF (by
    change kos₃ e q l b c a F _ = kos₃ e q l b c a F _
    rw [← kos₃_natural, hx])
  rw [ht]
  exact (inducedExact (R := R) hπ hex).apply_apply_eq_zero z

end Step

variable (M : Type u) [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M]

include h hr in
theorem kos₁_kos₂ (v) : kos₁ e l b c a M (kos₂ e q l b c a M v) = 0 :=
  kos₁_kos₂_of_cover e (Finsupp.linearCombination_id_surjective B M) (free_regular e h hr M) v

include h hr in
theorem kos₂_kos₃ (v) : kos₂ e q l b c a M (kos₃ e q l b c a M v) = 0 :=
  kos₂_kos₃_of_cover e (Finsupp.linearCombination_id_surjective B M) (free_regular e h hr M) v

include h hr hg in
/-- Exactness at the first `(B ⊗ M)³`. -/
theorem koszul_exact₁ (v) (hv : kos₁ e l b c a M v = 0) : ∃ w, kos₂ e q l b c a M w = v :=
  exact₁_of_cover e hg (LinearMap.ker (Finsupp.linearCombination B (id : M → M))).injective_subtype
    (Finsupp.linearCombination_id_surjective B M) (LinearMap.exact_subtype_ker_map _) (free_regular e h hr M) v hv

include h hr hg in
/-- Exactness at the second `(B ⊗ M)³`. -/
theorem koszul_exact₂ (v) (hv : kos₂ e q l b c a M v = 0) : ∃ w, kos₃ e q l b c a M w = v :=
  exact₂_of_cover e (LinearMap.ker (Finsupp.linearCombination B (id : M → M))).injective_subtype
    (Finsupp.linearCombination_id_surjective B M) (LinearMap.exact_subtype_ker_map _) (free_regular e h hr M)
    (koszul_exact₁ e h hr hg _) v hv

include h hr hg in
/-- The last differential is injective. -/
theorem koszul_injective : Function.Injective (kos₃ e q l b c a M) :=
  injective_of_cover e (LinearMap.ker (Finsupp.linearCombination B (id : M → M))).injective_subtype
    (Finsupp.linearCombination_id_surjective B M) (LinearMap.exact_subtype_ker_map _) (free_regular e h hr M)
    (koszul_exact₂ e h hr hg _)

/-- The `Ext` groups of `V × V × V` vanish if those of `V` do. -/
theorem ext_triple_eq_zero {S V W : Type u} [Ring S] [AddCommGroup V] [Module S V] [AddCommGroup W] [Module S W]
    [HasExt.{w} (ModuleCat.{u} S)] {i : ℕ} (H : ∀ x : Ext (ModuleCat.of S V) (ModuleCat.of S W) i, x = 0)
    (x : Ext (ModuleCat.of S (V × V × V)) (ModuleCat.of S W) i) : x = 0 := by
  let p₁ : ModuleCat.of S (V × V × V) ⟶ ModuleCat.of S V := ModuleCat.ofHom (LinearMap.fst S V (V × V))
  let p₂ : ModuleCat.of S (V × V × V) ⟶ ModuleCat.of S V :=
    ModuleCat.ofHom (LinearMap.fst S V V ∘ₗ LinearMap.snd S V (V × V))
  let p₃ : ModuleCat.of S (V × V × V) ⟶ ModuleCat.of S V :=
    ModuleCat.ofHom (LinearMap.snd S V V ∘ₗ LinearMap.snd S V (V × V))
  let i₁ : ModuleCat.of S V ⟶ ModuleCat.of S (V × V × V) := ModuleCat.ofHom (LinearMap.inl S V (V × V))
  let i₂ : ModuleCat.of S V ⟶ ModuleCat.of S (V × V × V) :=
    ModuleCat.ofHom (LinearMap.inr S V (V × V) ∘ₗ LinearMap.inl S V V)
  let i₃ : ModuleCat.of S V ⟶ ModuleCat.of S (V × V × V) :=
    ModuleCat.ofHom (LinearMap.inr S V (V × V) ∘ₗ LinearMap.inr S V V)
  have hid : 𝟙 (ModuleCat.of S (V × V × V)) = p₁ ≫ i₁ + (p₂ ≫ i₂ + p₃ ≫ i₃) := by
    refine ModuleCat.hom_ext (LinearMap.ext fun v => ?_)
    change v = (v.1, 0, 0) + ((0, v.2.1, 0) + (0, 0, v.2.2))
    exact Prod.ext (by simp) (Prod.ext (by simp) (by simp))
  have hz : ∀ (p : ModuleCat.of S (V × V × V) ⟶ ModuleCat.of S V) (j : ModuleCat.of S V ⟶ ModuleCat.of S (V × V × V)),
      (Ext.mk₀ (p ≫ j)).comp x (zero_add i) = 0 := fun p j => by
    rw [← Ext.mk₀_comp_mk₀, Ext.comp_assoc (Ext.mk₀ p) (Ext.mk₀ j) x (zero_add 0) (zero_add i) (by omega),
      H ((Ext.mk₀ j).comp x (zero_add i)), Ext.comp_zero]
  rw [← Ext.mk₀_id_comp x, hid, Ext.mk₀_add, Ext.mk₀_add, Ext.add_comp, Ext.add_comp, hz, hz, hz, add_zero, add_zero]

include e h hr hg in
/-- **If `Extⁱ (M, W) = 0` over `R` for `i > n`, then `Extⁱ (M, W) = 0` over `B` for `i > n + 3`.** -/
theorem ext_eq_zero_of_ground [HasExt.{w} (ModuleCat.{u} B)] [HasExt.{w'} (ModuleCat.{u} R)] (W : Type u)
    [AddCommGroup W] [Module R W] [Module B W] [IsScalarTower R B W] (n : ℕ)
    (H : ∀ (i : ℕ) (x : Ext (ModuleCat.of R M) (ModuleCat.of R W) (n + i + 1)), x = 0) (i : ℕ)
    (x : Ext (ModuleCat.of B M) (ModuleCat.of B W) (n + i + 3 + 1)) : x = 0 := by
  haveI : Module.Projective R B := Module.Projective.of_equiv e.toLinearEquiv
  have hV : ∀ (i : ℕ) (x : Ext (ModuleCat.of B (B ⊗[R] M)) (ModuleCat.of B W) (n + i + 1)), x = 0 := fun i =>
    (ext_induced_eq_zero_iff (L := B) W (n + i) M).2 (H i)
  have hV3 := fun i => ext_triple_eq_zero (hV i)
  let g₁ : (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M) →ₗ[B] LinearMap.ker (moduleAug (R := R) B M) :=
    (kos₁ e l b c a M).codRestrict _ fun v => (koszul_exact₀ e hg _).2 ⟨v, rfl⟩
  let g₂ : (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M) →ₗ[B] LinearMap.ker (kos₁ e l b c a M) :=
    (kos₂ e q l b c a M).codRestrict _ (kos₁_kos₂ e h hr M)
  have s₁ := shortExact_ker (moduleAug (R := R) B M) moduleAug_surjective
  have e₂ : Function.Exact (LinearMap.ker (kos₁ e l b c a M)).subtype g₁ := fun y =>
    ⟨fun hy => ⟨⟨y, congrArg Subtype.val hy⟩, rfl⟩, fun ⟨z, hz⟩ => Subtype.ext (hz ▸ z.2)⟩
  have p₂ : Function.Surjective g₁ := fun y => by
    obtain ⟨v, hv⟩ := (koszul_exact₀ e hg y.1).1 y.2
    exact ⟨v, Subtype.ext hv⟩
  have e₃ : Function.Exact (kos₃ e q l b c a M) g₂ := fun y =>
    ⟨fun hy => koszul_exact₂ e h hr hg M y (congrArg Subtype.val hy),
      fun ⟨z, hz⟩ => Subtype.ext (hz ▸ kos₂_kos₃ e h hr M z)⟩
  have p₃ : Function.Surjective g₂ := fun y => by
    obtain ⟨v, hv⟩ := koszul_exact₁ e h hr hg M y.1 y.2
    exact ⟨v, Subtype.ext hv⟩
  have s₂ := shortExact_of_exact (K := LinearMap.ker (kos₁ e l b c a M))
    (F := (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M)) (M := LinearMap.ker (moduleAug (R := R) B M)) _ g₁ e₂
    (LinearMap.ker (kos₁ e l b c a M)).injective_subtype p₂
  have s₃ := shortExact_of_exact (K := B ⊗[R] M) (F := (B ⊗[R] M) × (B ⊗[R] M) × (B ⊗[R] M))
    (M := LinearMap.ker (kos₁ e l b c a M)) _ g₂ e₃ (koszul_injective e h hr hg M) p₃
  exact ext_quotient_eq_zero s₁ (ext_quotient_eq_zero s₂ (ext_quotient_eq_zero s₃ (hV i) (hV3 (i + 1))) (hV3 (i + 2)))
    (hV (i + 3)) x

include e h hr hg in
/-- **A `B`-module has finite injective dimension over `B` if and only if it does over `R`.** -/
theorem injectiveDimension_hopf_iff (W : Type u) [AddCommGroup W] [Module R W] [Module B W] [IsScalarTower R B W] :
    (∃ n, HasInjectiveDimensionLT (ModuleCat.of B W) n) ↔ ∃ n, HasInjectiveDimensionLT (ModuleCat.of R W) n := by
  haveI : Module.Projective R B := Module.Projective.of_equiv e.toLinearEquiv
  refine ⟨injectiveDimension_ground W, fun ⟨n, hn⟩ => ?_⟩
  letI := HasExt.standard (ModuleCat.{u} B)
  letI := HasExt.standard (ModuleCat.{u} R)
  refine ⟨n + 4, HasInjectiveDimensionLT.mk (X := ModuleCat.of B W) (n := n + 4) fun i hi Y x => ?_⟩
  obtain ⟨i, rfl⟩ : ∃ j, i = n + j + 3 + 1 := ⟨i - (n + 4), by omega⟩
  letI : Module R Y := Module.compHom Y (algebraMap R B)
  haveI : IsScalarTower R B Y := ⟨fun r b m => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  exact ext_eq_zero_of_ground e h hr hg Y W n
    (fun i x => x.eq_zero_of_hasInjectiveDimensionLT n (by omega)) i x

end Cover

end MathlibExt.QuantumKoszul
