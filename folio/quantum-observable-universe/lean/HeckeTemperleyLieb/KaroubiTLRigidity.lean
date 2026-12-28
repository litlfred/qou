import HeckeTemperleyLieb.KaroubiTLWedderburn
import Mathlib.Algebra.DualNumber

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Rigidity of the Temperley–Lieb algebra at generic `q`: `HH¹ = HH² = 0`

When the quantum integers `[1], [2], …` are units in the commutative ring `K`, the Temperley–Lieb
algebra `TL_{n+1}(δ)` is **separable**: it carries elements `xᵢ, yᵢ` with `∑ xᵢ yᵢ = 1` whose tensor
`∑ xᵢ ⊗ yᵢ ∈ TL ⊗_K TL` commutes with the algebra. Separability kills Hochschild cohomology in
positive degrees, so every derivation is inner (`HH¹ = 0`) and every Hochschild 2-cocycle is a
coboundary (`HH² = 0`): the algebra has no nontrivial first-order deformation.

## Main statements

* `tlWedderburnAlg hg n : TL_{n+1}(δ) ≃ₐ[K] ∏ₜ End_K(K^{m(t)})`: the Wedderburn isomorphism of
  `KaroubiTLWedderburn` fixes the scalars (`tlWedderburn_algebraMap`), so it is `K`-linear.
* `SepFamily`: a separability family; `SepFamily.hh2` and `SepFamily.hh1`: the vanishing, for any
  `K`-algebra that has one (the coboundary is `g(b) = ∑ xᵢ f(yᵢ, b)`).
* `SepFamily.matrix`: `End_K(K^W)` has one over every commutative ring (matrix units
  `E_{j w₀} ⊗ E_{w₀ j}`); `SepFamily.pi`: finite products; `SepFamily.map`: algebra isomorphisms.
* `SepFamily.hh2_bimod`, `SepFamily.hh1_bimod`: the same with coefficients in any bimodule
  (`K`-compatible left action, commuting right action `op a • m`).
* `tl_hh2_eq_zero hg n`, `tl_hh1_eq_zero hg n` (coefficients in `TL`) and `tl_hh2_bimod_eq_zero`,
  `tl_hh1_bimod_eq_zero` (any bimodule): the Temperley–Lieb statements. No hypothesis on
  `K` beyond commutativity and the units `[k]`: the vanishing holds over every such ring, not only
  over a field.
* `tl2_zero_hh2_ne_zero K`: the unit hypothesis cannot be dropped. At `δ = 0` (`q = i`,
  `[2] = 0`), `TL₂(0)` maps onto the dual numbers `K[ε]` (`e ↦ ε`), and `f(a, b) = ε(a) ε(b)` is a
  2-cocycle with values in `K[ε]` that is not a coboundary, over every nontrivial `K`.
* Non-vacuity at `δ = 5/2` over `ℚ`.

## Not proved here

* Other roots of unity and more strands: the failure of rigidity is shown only for `TL₂` at
  `δ = 0` (`tl2_zero_hh2_ne_zero`), with coefficients in the dual numbers. Which `HH²(TL_{n+1}(δ))`
  vanish when some `[k]` is zero is not settled here.

No `sorry`, no axiom, no `native_decide`.

-- Ref: [goodman-delaharpe-jones1989] Goodman, de la Harpe, Jones, Coxeter Graphs and Towers of Algebras, MSRI Publ. 14 (1989), chapter 2 (Temperley–Lieb tower, generic semisimplicity)
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.KaroubiTLRigidity

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open QOU.HeckeTemperleyLieb.KaroubiTLDecomp QOU.HeckeTemperleyLieb.KaroubiTLWedderburn
open QOU.HeckeTemperleyLieb.KaroubiTLFusion
open RTL

variable {K : Type u} [CommRing K] {δ : K}

section Scalar

/-- The scalar endomorphism `c · p` of an object `(X, p)` of `Karoubi (TLCat)`. -/
noncomputable def scal (P : Karoubi (TLCat K δ)) (c : K) : P ⟶ P :=
  ⟨c • P.p, by rw [Linear.smul_comp, Linear.comp_smul, P.idem, P.idem]⟩

theorem scal_comp_f {P Q : Karoubi (TLCat K δ)} (c : K) (g : P ⟶ Q) :
    (scal P c ≫ g).f = c • g.f := by
  show (c • P.p) ≫ g.f = c • g.f
  rw [Linear.smul_comp, Karoubi.p_comp]

variable {hg : ∀ k, IsUnit (qint δ (k + 1))}

theorem endS_scal (t : ℕ) (c : K) : endS hg t (End.of (scal (S hg t) c)) = c := by
  cases t with
  | zero =>
    show (c • (𝟙 (obj δ 0))) (TLDiagram.id 0) = c
    rw [hom_smul_apply, id_eq_dg]
    simp [dg]
  | succ s =>
    show KaroubiTLSemisimple.endJWRectEquiv δ s (hgB hg s) (End.of (scal _ c)) = c
    have h : End.of (scal (jwR δ s (hgB hg s)) c) =
        (KaroubiTLSemisimple.endJWRectEquiv δ s (hgB hg s)).symm c := by
      apply End.ext
      apply Karoubi.hom_ext
      show c • (toEnd δ s (jw δ s)).asHom = (toEnd δ s (c • jw δ s)).asHom
      rw [map_smul, End.smul_asHom]
    rw [h, RingEquiv.apply_symm_apply]

theorem coef_of_f_eq_smul {a b : ℕ} (c : K) (g g' : S hg a ⟶ S hg b) (h : g'.f = c • g.f) :
    coef g' = c * coef g := by
  have : g' = scal (S hg a) c ≫ g := Karoubi.hom_ext _ _ (by rw [scal_comp_f, h])
  rw [this, coef_comp, coef_self, endS_scal]

end Scalar


section Linear

variable {hg : ∀ k, IsUnit (qint δ (k + 1))}

/-- The block map sends the scalar endomorphism `c · p` to the scalar `c` on every block. -/
theorem toBlocks_scal {X : Karoubi (TLCat K δ)} (D : Decomp hg X) (c : K) (F : End X)
    (hF : F.asHom.f = c • X.p) : toBlocks D F = algebraMap K _ c := by
  funext t
  apply LinearMap.pi_ext'
  intro b
  apply LinearMap.ext_ring
  funext a
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.single_apply, toBlocks_single]
  have he : D.entry F a.1 b.1 = c * D.entry 1 a.1 b.1 := by
    unfold Decomp.entry
    apply coef_of_f_eq_smul
    show (D.ι b.1).f ≫ F.asHom.f ≫ (D.π a.1).f = c • ((D.ι b.1).f ≫ (𝟙 X : X ⟶ X).f ≫ (D.π a.1).f)
    rw [hF, Linear.smul_comp, Linear.comp_smul, Karoubi.id_f]
  rw [he, D.entry_one]
  show _ = (algebraMap K (Module.End K (Block D.s t → K)) c) (Pi.single b 1) a
  rw [Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hab : a = b
  · subst hab; simp
  · rw [if_neg (fun h => hab (Subtype.ext h)), Pi.single_eq_of_ne hab]

variable (hg)

/-- **The Wedderburn isomorphism is `K`-linear**: it fixes the scalars. -/
theorem tlWedderburn_algebraMap (n : ℕ) (c : K) :
    tlWedderburn hg n (algebraMap K (TLFin K δ n) c) = algebraMap K _ c := by
  apply toBlocks_scal
  show (toEnd δ n (algebraMap K (TLFin K δ n) c)).asHom = c • 𝟙 (obj δ (n + 1))
  rw [Algebra.algebraMap_eq_smul_one, map_smul, End.smul_asHom, toEnd_one]

/-- `tlWedderburn` as an isomorphism of `K`-algebras. -/
noncomputable def tlWedderburnAlg (n : ℕ) :
    TLFin K δ n ≃ₐ[K] ∀ t : Set.range (decompT hg (n + 1)).s,
      Module.End K (Block (decompT hg (n + 1)).s t → K) :=
  AlgEquiv.ofRingEquiv (f := tlWedderburn hg n) (tlWedderburn_algebraMap hg n)

end Linear

section Separable

open TensorProduct

variable (K) (A : Type*) [Ring A] [Algebra K A]

/-- A **separability family** of a `K`-algebra `A`: elements `xᵢ, yᵢ` with `∑ xᵢ yᵢ = 1` whose
tensor `e = ∑ xᵢ ⊗ yᵢ ∈ A ⊗_K A` is central for the bimodule action, `a e = e a`. -/
structure SepFamily where
  /-- The index set. -/
  ι : Type
  [fin : Fintype ι]
  /-- The left factors. -/
  x : ι → A
  /-- The right factors. -/
  y : ι → A
  sum_mul : ∑ i, x i * y i = 1
  balanced : ∀ a : A, ∑ i, (a * x i) ⊗ₜ[K] y i = ∑ i, x i ⊗ₜ[K] (y i * a)

attribute [instance] SepFamily.fin

variable {K A}

/-- The balance condition read through any `K`-bilinear map. -/
theorem SepFamily.balanced_bilin (S : SepFamily K A) {M : Type*} [AddCommGroup M] [Module K M]
    (β : A →ₗ[K] A →ₗ[K] M) (a : A) :
    ∑ i, β (a * S.x i) (S.y i) = ∑ i, β (S.x i) (S.y i * a) := by
  have h := congrArg (TensorProduct.lift β) (S.balanced a)
  simpa only [map_sum, TensorProduct.lift.tmul] using h

/-- **`HH²(A, A) = 0` for an algebra with a separability family**: every Hochschild 2-cocycle
`f` is the coboundary of `g(b) = ∑ xᵢ f(yᵢ, b)`. -/
theorem SepFamily.hh2 (S : SepFamily K A) (f : A →ₗ[K] A →ₗ[K] A)
    (hf : ∀ a b c, a * f b c - f (a * b) c + f a (b * c) - f a b * c = 0) :
    ∃ g : A →ₗ[K] A, ∀ a b, f a b = a * g b - g (a * b) + g a * b := by
  refine ⟨∑ i, LinearMap.mulLeft K (S.x i) ∘ₗ f (S.y i), fun a b => ?_⟩
  simp only [LinearMap.sum_apply, Finset.sum_apply, LinearMap.comp_apply,
    LinearMap.mulLeft_apply]
  have h1 : a * ∑ i, S.x i * f (S.y i) b = ∑ i, S.x i * f (S.y i * a) b := by
    have := S.balanced_bilin ((LinearMap.mul K A).compl₂ (f.flip b)) a
    simp only [LinearMap.compl₂_apply, LinearMap.mul_apply', LinearMap.flip_apply] at this
    rw [Finset.mul_sum]
    simpa only [mul_assoc] using this
  have h2 : (∑ i, S.x i * f (S.y i) a) * b = ∑ i, S.x i * (f (S.y i) a * b) := by
    rw [Finset.sum_mul]; simp only [mul_assoc]
  have h3 : ∑ i, S.x i * (S.y i * f a b) = f a b := by
    simp only [← mul_assoc]; rw [← Finset.sum_mul, S.sum_mul, one_mul]
  have hsum : ∑ i, S.x i * (S.y i * f a b - f (S.y i * a) b + f (S.y i) (a * b)
      - f (S.y i) a * b) = 0 :=
    Finset.sum_eq_zero fun i _ => by rw [hf, mul_zero]
  simp only [mul_sub, mul_add, Finset.sum_sub_distrib, Finset.sum_add_distrib, h3] at hsum
  rw [h1, h2, ← sub_eq_zero, ← hsum]
  abel

/-- **`HH¹(A, A) = 0` for an algebra with a separability family**: every `K`-linear derivation is
inner, `D a = a w − w a` with `w = ∑ xᵢ D(yᵢ)`. -/
theorem SepFamily.hh1 (S : SepFamily K A) (D : A →ₗ[K] A)
    (hD : ∀ a b, D (a * b) = a * D b + D a * b) :
    ∃ w : A, ∀ a, D a = a * w - w * a := by
  refine ⟨∑ i, S.x i * D (S.y i), fun a => ?_⟩
  have h1 : a * ∑ i, S.x i * D (S.y i) = ∑ i, S.x i * D (S.y i * a) := by
    have := S.balanced_bilin ((LinearMap.mul K A).compl₂ D) a
    simp only [LinearMap.compl₂_apply, LinearMap.mul_apply'] at this
    rw [Finset.mul_sum]
    simpa only [mul_assoc] using this
  have h2 : ∑ i, S.x i * D (S.y i * a) = D a + (∑ i, S.x i * D (S.y i)) * a := by
    simp only [hD, mul_add, Finset.sum_add_distrib, ← mul_assoc, ← Finset.sum_mul, S.sum_mul,
      one_mul]
  rw [h1, h2]
  abel

/-- Separability families transport along isomorphisms of `K`-algebras. -/
noncomputable def SepFamily.map {B : Type*} [Ring B] [Algebra K B] (S : SepFamily K A)
    (e : A ≃ₐ[K] B) : SepFamily K B where
  ι := S.ι
  x i := e (S.x i)
  y i := e (S.y i)
  sum_mul := by simp only [← map_mul, ← map_sum, S.sum_mul, map_one]
  balanced b := by
    have h := congrArg (TensorProduct.map e.toLinearMap e.toLinearMap) (S.balanced (e.symm b))
    simp only [map_sum, TensorProduct.map_tmul, AlgEquiv.toLinearMap_apply, map_mul,
      AlgEquiv.apply_symm_apply] at h
    exact h

end Separable

section Families

open TensorProduct

/-- A finite product of algebras with separability families has one: the union of the factors'
families, each placed in its own coordinate. -/
noncomputable def SepFamily.pi {T : Type} [Fintype T] [DecidableEq T] {A : T → Type*}
    [∀ t, Ring (A t)] [∀ t, Algebra K (A t)] (S : ∀ t, SepFamily K (A t)) :
    SepFamily K (∀ t, A t) where
  ι := Σ t, (S t).ι
  x p := Pi.single p.1 ((S p.1).x p.2)
  y p := Pi.single p.1 ((S p.1).y p.2)
  sum_mul := by
    rw [← Finset.univ_sigma_univ, Finset.sum_sigma]
    have h : ∀ t, ∑ i, Pi.single t ((S t).x i) * Pi.single t ((S t).y i) =
        (Pi.single t 1 : ∀ t, A t) := fun t => by
      rw [← (S t).sum_mul]
      simp only [← Pi.single_mul]
      exact (map_sum (AddMonoidHom.single A t) _ _).symm
    simp only [h]
    exact Finset.univ_sum_single (1 : ∀ t, A t)
  balanced a := by
    rw [← Finset.univ_sigma_univ, Finset.sum_sigma, Finset.sum_sigma]
    refine Finset.sum_congr rfl fun t _ => ?_
    have hl : ∀ u : A t, a * Pi.single t u = Pi.single t (a t * u) := fun u => by
      funext r; rcases eq_or_ne r t with rfl | h <;> simp [*]
    have hr : ∀ u : A t, Pi.single t u * a = Pi.single t (u * a t) := fun u => by
      funext r; rcases eq_or_ne r t with rfl | h <;> simp [*]
    have h := congrArg (TensorProduct.map (LinearMap.single K A t) (LinearMap.single K A t))
      ((S t).balanced (a t))
    simp only [map_sum, TensorProduct.map_tmul, LinearMap.coe_single] at h
    simp only [hl, hr]
    exact h

variable (K) in
/-- The matrix unit `E_{kl}` of `End_K(K^W)`: `v ↦ v(l) eₖ`. -/
noncomputable def matUnit {W : Type*} [DecidableEq W] (k l : W) : Module.End K (W → K) :=
  LinearMap.single K (fun _ => K) k ∘ₗ LinearMap.proj l

theorem matUnit_apply {W : Type*} [DecidableEq W] (k l : W) (v : W → K) :
    matUnit K k l v = Pi.single k (v l) := rfl

/-- `End_K(K^W)` has a separability family, over every commutative ring: the matrix units
`xⱼ = E_{j w₀}`, `yⱼ = E_{w₀ j}` for a fixed index `w₀`. -/
noncomputable def SepFamily.matrix (W : Type) [Fintype W] [DecidableEq W] :
    SepFamily K (Module.End K (W → K)) := by
  by_cases hW : Nonempty W
  · let w₀ : W := hW.some
    exact
    { ι := W
      x := fun j => matUnit K j w₀
      y := fun j => matUnit K w₀ j
      sum_mul := by
        apply LinearMap.ext; intro v; funext m
        simp only [LinearMap.sum_apply, Finset.sum_apply, Module.End.mul_apply, matUnit_apply,
          Pi.single_eq_same, Module.End.one_apply]
        simp only [Pi.single_apply, Finset.sum_ite_eq, Finset.mem_univ, if_true]
      balanced := fun a => by
        have hl : ∀ j, a * matUnit K j w₀ = ∑ k, a (Pi.single j 1) k • matUnit K k w₀ := by
          intro j; apply LinearMap.ext; intro v; funext m
          simp only [Module.End.mul_apply, matUnit_apply, LinearMap.sum_apply, Finset.sum_apply,
            LinearMap.smul_apply]
          have hs : (Pi.single j (v w₀) : W → K) = v w₀ • (Pi.single j (1 : K) : W → K) := by
            funext r; simp [Pi.single_apply]
          rw [hs, map_smul]
          simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply, mul_ite, mul_zero,
            Finset.sum_ite_eq, Finset.mem_univ, if_true]
          exact mul_comm _ _
        have hr : ∀ j, matUnit K w₀ j * a = ∑ k, a (Pi.single k 1) j • matUnit K w₀ k := by
          intro j; apply LinearMap.ext; intro v; funext m
          simp only [Module.End.mul_apply, matUnit_apply, LinearMap.sum_apply, Finset.sum_apply,
            LinearMap.smul_apply]
          have hv : a v = ∑ c, v c • a (Pi.single c (1 : K)) := by
            conv_lhs => rw [← Finset.univ_sum_single v]
            rw [map_sum]
            refine Finset.sum_congr rfl fun c _ => ?_
            rw [← map_smul]
            congr 1
            funext r; simp [Pi.single_apply]
          rw [hv]
          simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
          split_ifs
          · exact Finset.sum_congr rfl fun c _ => mul_comm _ _
          · simp only [mul_zero, Finset.sum_const_zero]
        simp only [hl, hr, TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.smul_tmul',
          TensorProduct.tmul_smul]
        exact Finset.sum_comm }
  · haveI : IsEmpty W := not_nonempty_iff.mp hW
    haveI : Subsingleton (Module.End K (W → K)) := inferInstance
    exact
    { ι := Empty
      x := fun _ => 0
      y := fun _ => 0
      sum_mul := Subsingleton.elim _ _
      balanced := fun _ => by simp }

end Families

section Bimodule

open MulOpposite

variable {A : Type*} [Ring A] [Algebra K A]
variable {M : Type*} [AddCommGroup M] [Module K M] [Module A M] [Module Aᵐᵒᵖ M]
  [SMulCommClass A Aᵐᵒᵖ M] [IsScalarTower K A M]

/-- The bilinear map `(u, v) ↦ u • h v` used to read the balance condition into a bimodule. -/
noncomputable def lsmulComp (h : A →ₗ[K] M) : A →ₗ[K] A →ₗ[K] M :=
  LinearMap.mk₂ K (fun u v => u • h v)
    (fun u u' v => add_smul u u' (h v))
    (fun c u v => by (try dsimp only); rw [smul_assoc])
    (fun u v v' => by (try dsimp only); rw [map_add, smul_add])
    (fun c u v => by (try dsimp only); rw [map_smul, smul_comm u c (h v)])

/-- **`HH²(A, M) = 0` for every `A`-bimodule `M`**, when `A` has a separability family: every
`K`-bilinear Hochschild 2-cocycle with values in `M` is the coboundary of `g(b) = ∑ xᵢ • f(yᵢ, b)`.
The right action is `m <• a = op a • m`. -/
theorem SepFamily.hh2_bimod (S : SepFamily K A) (f : A →ₗ[K] A →ₗ[K] M)
    (hf : ∀ a b c, a • f b c - f (a * b) c + f a (b * c) - op c • f a b = 0) :
    ∃ g : A →ₗ[K] M, ∀ a b, f a b = a • g b - g (a * b) + op b • g a := by
  let g : A →ₗ[K] M :=
    { toFun := fun b => ∑ i, S.x i • f (S.y i) b
      map_add' := fun b b' => by simp only [map_add, smul_add, Finset.sum_add_distrib]
      map_smul' := fun c b => by
        simp only [map_smul, RingHom.id_apply, Finset.smul_sum]
        exact Finset.sum_congr rfl fun i _ => smul_comm _ _ _ }
  refine ⟨g, fun a b => ?_⟩
  show f a b = a • g b - g (a * b) + op b • g a
  simp only [g, LinearMap.coe_mk, AddHom.coe_mk]
  have h1 : a • ∑ i, S.x i • f (S.y i) b = ∑ i, S.x i • f (S.y i * a) b := by
    have := S.balanced_bilin (lsmulComp (f.flip b)) a
    simp only [lsmulComp, LinearMap.mk₂_apply, LinearMap.flip_apply] at this
    rw [Finset.smul_sum]
    simpa only [mul_smul] using this
  have h2 : op b • ∑ i, S.x i • f (S.y i) a = ∑ i, S.x i • (op b • f (S.y i) a) := by
    rw [Finset.smul_sum]; exact Finset.sum_congr rfl fun i _ => (smul_comm (S.x i) (op b) _).symm
  have h3 : ∑ i, S.x i • (S.y i • f a b) = f a b := by
    simp only [← mul_smul]; rw [← Finset.sum_smul, S.sum_mul, one_smul]
  have hsum : ∑ i, S.x i • (S.y i • f a b - f (S.y i * a) b + f (S.y i) (a * b)
      - op b • f (S.y i) a) = 0 :=
    Finset.sum_eq_zero fun i _ => by rw [hf, smul_zero]
  simp only [smul_sub, smul_add, Finset.sum_sub_distrib, Finset.sum_add_distrib, h3] at hsum
  rw [h1, h2, ← sub_eq_zero, ← hsum]
  abel

/-- **`HH¹(A, M) = 0` for every `A`-bimodule `M`**, when `A` has a separability family: every
`K`-linear derivation `D : A → M` is inner, `D a = a • w − w <• a` with `w = ∑ xᵢ • D(yᵢ)`. -/
theorem SepFamily.hh1_bimod (S : SepFamily K A) (D : A →ₗ[K] M)
    (hD : ∀ a b, D (a * b) = a • D b + op b • D a) :
    ∃ w : M, ∀ a, D a = a • w - op a • w := by
  refine ⟨∑ i, S.x i • D (S.y i), fun a => ?_⟩
  have h1 : a • ∑ i, S.x i • D (S.y i) = ∑ i, S.x i • D (S.y i * a) := by
    have := S.balanced_bilin (lsmulComp D) a
    simp only [lsmulComp, LinearMap.mk₂_apply] at this
    rw [Finset.smul_sum]
    simpa only [mul_smul] using this
  have h2 : ∑ i, S.x i • D (S.y i * a) = D a + op a • ∑ i, S.x i • D (S.y i) := by
    simp only [hD, smul_add, Finset.sum_add_distrib, ← mul_smul, ← Finset.sum_smul, S.sum_mul,
      one_smul, Finset.smul_sum]
    congr 1
    exact Finset.sum_congr rfl fun i _ => smul_comm (S.x i) (op a) _
  rw [h1, h2]
  abel

end Bimodule

section TL

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

/-- **`TL_{n+1}(δ)` is separable at generic `q`**, over every commutative ring in which the
quantum integers are units: a separability family, carried from the matrix units of the
Wedderburn blocks. -/
noncomputable def tlSepFamily (n : ℕ) : SepFamily K (TLFin K δ n) :=
  (SepFamily.pi fun t => SepFamily.matrix (K := K) (Block (decompT hg (n + 1)).s t)).map
    (tlWedderburnAlg hg n).symm

include hg in
/-- **`HH²(TL_{n+1}(δ)) = 0` at generic `q` (rigidity)**: every `K`-bilinear Hochschild
2-cocycle of the Temperley–Lieb algebra is a coboundary, so the algebra has no nontrivial
first-order deformations. Over every commutative ring in which `[1], [2], …` are units. -/
theorem tl_hh2_eq_zero (n : ℕ) (f : TLFin K δ n →ₗ[K] TLFin K δ n →ₗ[K] TLFin K δ n)
    (hf : ∀ a b c, a * f b c - f (a * b) c + f a (b * c) - f a b * c = 0) :
    ∃ g : TLFin K δ n →ₗ[K] TLFin K δ n, ∀ a b, f a b = a * g b - g (a * b) + g a * b :=
  (tlSepFamily hg n).hh2 f hf

include hg in
/-- **`HH¹(TL_{n+1}(δ)) = 0` at generic `q`**: every `K`-linear derivation is inner. -/
theorem tl_hh1_eq_zero (n : ℕ) (D : TLFin K δ n →ₗ[K] TLFin K δ n)
    (hD : ∀ a b, D (a * b) = a * D b + D a * b) :
    ∃ w : TLFin K δ n, ∀ a, D a = a * w - w * a :=
  (tlSepFamily hg n).hh1 D hD

include hg in
/-- **`HH²(TL_{n+1}(δ), M) = 0` at generic `q` for every bimodule `M`**: every `K`-bilinear
Hochschild 2-cocycle with values in a `TL`-bimodule is a coboundary. -/
theorem tl_hh2_bimod_eq_zero (n : ℕ) {M : Type*} [AddCommGroup M] [Module K M]
    [Module (TLFin K δ n) M] [Module (TLFin K δ n)ᵐᵒᵖ M]
    [SMulCommClass (TLFin K δ n) (TLFin K δ n)ᵐᵒᵖ M]
    [IsScalarTower K (TLFin K δ n) M] (f : TLFin K δ n →ₗ[K] TLFin K δ n →ₗ[K] M)
    (hf : ∀ a b c, a • f b c - f (a * b) c + f a (b * c) - MulOpposite.op c • f a b = 0) :
    ∃ g : TLFin K δ n →ₗ[K] M, ∀ a b, f a b = a • g b - g (a * b) + MulOpposite.op b • g a :=
  (tlSepFamily hg n).hh2_bimod f hf

include hg in
/-- **`HH¹(TL_{n+1}(δ), M) = 0` at generic `q` for every bimodule `M`**: every derivation into
a bimodule is inner. -/
theorem tl_hh1_bimod_eq_zero (n : ℕ) {M : Type*} [AddCommGroup M] [Module K M]
    [Module (TLFin K δ n) M] [Module (TLFin K δ n)ᵐᵒᵖ M]
    [SMulCommClass (TLFin K δ n) (TLFin K δ n)ᵐᵒᵖ M]
    [IsScalarTower K (TLFin K δ n) M] (D : TLFin K δ n →ₗ[K] M)
    (hD : ∀ a b, D (a * b) = a • D b + MulOpposite.op b • D a) :
    ∃ w : M, ∀ a, D a = a • w - MulOpposite.op a • w :=
  (tlSepFamily hg n).hh1_bimod D hD

end TL

/-! ## At a root of unity the vanishing fails -/

section RootOfUnity

open DualNumber TrivSqZeroExt

variable (K)

/-- `TL₂(0)` onto the dual numbers, `e ↦ ε`: at `δ = 0` (`q = i`, where `[2] = 0`) the generator
squares to zero. -/
noncomputable def toDual : TLFin K 0 1 →ₐ[K] K[ε] :=
  lift K 0 adjFin (fun _ => ε) (fun _ => by rw [eps_mul_eps, map_zero, zero_mul])
    (fun i j h => absurd h (not_adjFin_one i j))
    (fun i j _ => by obtain rfl := Subsingleton.elim i j; rfl)

/-- The `ε`-coordinate of the image in the dual numbers. -/
noncomputable def epsCoord : TLFin K 0 1 →ₗ[K] K :=
  (sndHom K K).comp (toDual K).toLinearMap

theorem epsCoord_apply (a : TLFin K 0 1) : epsCoord K a = snd (toDual K a) := rfl

/-- The 2-cochain `f(a, b) = ε(a) ε(b) · 1` with values in the dual numbers. -/
noncomputable def epsCocycle : TLFin K 0 1 →ₗ[K] TLFin K 0 1 →ₗ[K] K[ε] :=
  ((LinearMap.mul K K).compl₁₂ (epsCoord K) (epsCoord K)).compr₂ (Algebra.linearMap K K[ε])

theorem epsCocycle_apply (a b : TLFin K 0 1) :
    epsCocycle K a b = algebraMap K K[ε] (epsCoord K a * epsCoord K b) := rfl

/-- **`HH²` does not vanish at the root of unity `δ = 0`.** With coefficients in the dual
numbers, a `TL₂(0)`-bimodule through `toDual`, the cochain `f(a, b) = ε(a) ε(b)` is a Hochschild
2-cocycle and is not a coboundary: a coboundary takes the value `ε g(e) + g(e) ε ∈ K ε` at
`(e, e)`, while `f(e, e) = 1`. So the unit hypothesis on the quantum integers in
`tl_hh2_bimod_eq_zero` cannot be dropped (here `[2] = δ = 0`). Over every nontrivial `K`. -/
theorem tl2_zero_hh2_ne_zero [Nontrivial K] :
    (∀ a b c, toDual K a * epsCocycle K b c - epsCocycle K (a * b) c + epsCocycle K a (b * c)
        - epsCocycle K a b * toDual K c = 0) ∧
    ¬ ∃ g : TLFin K 0 1 →ₗ[K] K[ε], ∀ a b,
        epsCocycle K a b = toDual K a * g b - g (a * b) + g a * toDual K b := by
  have hs : ∀ a b, epsCoord K (a * b) =
      fst (toDual K a) * epsCoord K b + epsCoord K a * fst (toDual K b) := by
    intro a b
    rw [epsCoord_apply, epsCoord_apply, epsCoord_apply, map_mul, DualNumber.snd_mul]
  refine ⟨fun a b c => ?_, fun ⟨g, hg⟩ => ?_⟩
  · simp only [epsCocycle_apply, hs]
    simp only [epsCoord_apply]
    ext
    · simp only [fst_sub, fst_add, fst_mul, algebraMap_eq_inl, fst_inl, fst_zero]
      ring
    · simp only [snd_sub, snd_add, DualNumber.snd_mul, algebraMap_eq_inl, snd_inl, fst_inl,
        mul_zero, zero_mul, add_zero, zero_add, snd_zero]
      ring
  · let e1 : TLFin K 0 1 := e K 0 adjFin 0
    have he : toDual K e1 = ε := by simp [e1, toDual]
    have hee : e1 * e1 = 0 := by rw [e_sq_fin, map_zero, zero_mul]
    have h := congrArg fst (hg e1 e1)
    rw [epsCocycle_apply, hee, map_zero, he] at h
    have h1 : epsCoord K e1 = 1 := by rw [epsCoord_apply, he, snd_eps]
    simp only [h1, mul_one, map_one, fst_one, fst_add, fst_mul, fst_eps, zero_mul,
      mul_zero, sub_zero, add_zero] at h
    exact one_ne_zero h

end RootOfUnity

/-! ## Non-vacuity -/

/-- At `δ = 5/2` over `ℚ`, a Hochschild 2-cocycle of `TL_4` is a coboundary. -/
example (f : TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3)
    (hf : ∀ a b c, a * f b c - f (a * b) c + f a (b * c) - f a b * c = 0) :
    ∃ g : TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3,
      ∀ a b, f a b = a * g b - g (a * b) + g a * b :=
  tl_hh2_eq_zero hg52 3 f hf

/-- The hypotheses of `SepFamily.hh2` are met by a nonzero cocycle: the coboundary of the
identity map of `TL_4(5/2)`, `f(a, b) = a b − a b + a b = a b`, is a 2-cocycle, and it is not
zero (`f(1, 1) = 1 ≠ 0`). -/
example : ∃ f : TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3,
    (∀ a b c, a * f b c - f (a * b) c + f a (b * c) - f a b * c = 0) ∧ f 1 1 ≠ 0 := by
  refine ⟨LinearMap.mul ℚ _, fun a b c => ?_, ?_⟩
  · simp only [LinearMap.mul_apply', mul_assoc]; abel
  · simp only [LinearMap.mul_apply', mul_one]
    haveI : Nontrivial (TLFin ℚ (5 / 2 : ℚ) 3) :=
      Module.nontrivial_of_finrank_pos (by rw [TLRect.finrank_eq_catalan]; rw [catalan_succ, Fin.sum_univ_four]; simp [catalan_zero, catalan_one, catalan_two, catalan_three])
    exact one_ne_zero


/-- The bimodule statement specialises to `M = TL_4(5/2)` with its two multiplications. -/
example (f : TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3)
    (hf : ∀ a b c, a • f b c - f (a * b) c + f a (b * c) - MulOpposite.op c • f a b = 0) :
    ∃ g : TLFin ℚ (5 / 2 : ℚ) 3 →ₗ[ℚ] TLFin ℚ (5 / 2 : ℚ) 3,
      ∀ a b, f a b = a • g b - g (a * b) + MulOpposite.op b • g a :=
  tl_hh2_bimod_eq_zero hg52 3 f hf

/-- Over `ℚ`, `TL₂(0)` is not rigid. -/
example := tl2_zero_hh2_ne_zero ℚ

end QOU.HeckeTemperleyLieb.KaroubiTLRigidity
