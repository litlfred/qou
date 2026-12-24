import Leitner2005.Thesis.DistAffineTorsion
import Leitner2005.Thesis.DistDvps
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.Flat.Basic

/-!
# Normal forms on `Dist(G)` and flatness

Two different specialisations of `Dist(G)` occur, and the normal-form basis settles only one.

**Change of base ring.** `Dist(G)` is free on the divided-power monomials `δ_I` for every formal
group law `G` over every commutative ring `R`, so it is flat, and for an `R`-algebra `S`

  `S ⊗_R Dist(G) ≃ Dist(G_S)`,   `1 ⊗ δ_I ↦ δ_I`   (`baseChangeEquiv`).

No Gröbner–Shirshov basis is needed.

**The family `B_λ` of Proposition 6.2.9.** Here the commutator relations of `Dist(G)` are scaled by
`λ`. The relations of `Dist(G)` itself, at `λ = 1`, always form a Gröbner–Shirshov basis
(`DistPresentationFull.dist_presentation`), but this does not pass to the family:

* `blam_flat_tfae`: over `R[[λ]]` the scaled relations form a Gröbner–Shirshov basis, exactly when
  the `δ^I_<` are linearly independent in `B_λ`, exactly when `B_λ` is free, exactly when it is
  flat, exactly when it has no `λ`-torsion.
* `affine_blam_not_flat`: for the affine group none of these holds.

So a normal-form basis of `Dist(G)` does not imply that `B_λ` is flat, and the criterion for
flatness is the Gröbner–Shirshov property of the scaled relations.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.9, Def. 2.1.4.
-- Ref: [bergman1978] G. M. Bergman, The diamond lemma for ring theory, Theorem 1.2.
-/

namespace Leitner2005.Thesis.DistFlatness

open MvPowerSeries FormalGroups FormalGroups.FormalGroupLaw Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis Leitner2005.Thesis.DistCommutativeModel
  Leitner2005.Thesis.DistSkewPoisson Leitner2005.Thesis.DistWeakFamily
  Leitner2005.Thesis.DistAffineTorsion Leitner2005.DistPresentation
  UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.BlockSplay
open Leitner2005.Thesis.DistPresentationFull hiding coords
open scoped TensorProduct

noncomputable section

set_option linter.unusedSectionVars false

/-! ### Change of base ring -/

section BaseChange

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] (G : FormalGroupLaw R ι)

/-- The basis `δ_I` of `Dist(G)`. -/
def deltaBasis : Module.Basis (ι →₀ ℕ) R (DistConvAlg G) :=
  .ofRepr (LinearEquiv.refl R (Dist R ι))

lemma deltaBasis_apply (I : ι →₀ ℕ) : deltaBasis G I = ofDist G (Finsupp.single I 1) := rfl

instance : Module.Free R (DistConvAlg G) := .of_basis (deltaBasis G)

/-- `Dist(G)` is flat over the base ring. -/
theorem dist_flat : Module.Flat R (DistConvAlg G) := inferInstance

variable (S : Type*) [CommRing S] [Algebra R S]

lemma repr_mul (H : FormalGroupLaw S ι) (I J K : ι →₀ ℕ) :
    (deltaBasis H).repr (deltaBasis H I * deltaBasis H J) K =
      coeff (pairIdx I J) (powF H K) :=
  conv_single_single_apply H I J K

/-- The structure constants of `Dist(G_S)` are the images of those of `Dist(G)`. -/
lemma repr_mul_map (I J K : ι →₀ ℕ) :
    (deltaBasis (G.map (algebraMap R S))).repr
        (deltaBasis (G.map (algebraMap R S)) I * deltaBasis (G.map (algebraMap R S)) J) K =
      algebraMap R S ((deltaBasis G).repr (deltaBasis G I * deltaBasis G J) K) := by
  rw [repr_mul, repr_mul, ← coeff_map]
  congr 1
  simp only [powF, Finsupp.prod, map_prod, map_pow]
  rfl

/-- The `S`-linear map `S ⊗ Dist(G) → Dist(G_S)`, `1 ⊗ δ_I ↦ δ_I`. -/
def baseChangeLin : S ⊗[R] DistConvAlg G ≃ₗ[S] DistConvAlg (G.map (algebraMap R S)) :=
  ((deltaBasis G).baseChange S).equiv (deltaBasis (G.map (algebraMap R S))) (Equiv.refl _)

lemma baseChangeLin_tmul_basis (I : ι →₀ ℕ) :
    baseChangeLin G S (1 ⊗ₜ deltaBasis G I) = deltaBasis (G.map (algebraMap R S)) I := by
  rw [← Module.Basis.baseChange_apply, baseChangeLin, Module.Basis.equiv_apply, Equiv.refl_apply]

lemma baseChangeLin_tmul (x : DistConvAlg G) (K : ι →₀ ℕ) :
    (deltaBasis (G.map (algebraMap R S))).repr (baseChangeLin G S (1 ⊗ₜ x)) K =
      algebraMap R S ((deltaBasis G).repr x K) := by
  classical
  induction (deltaBasis G).mem_span x using Submodule.span_induction with
  | zero => simp
  | add x y _ _ hx hy => rw [TensorProduct.tmul_add, map_add, map_add, Finsupp.add_apply, hx, hy,
      map_add, Finsupp.add_apply, map_add]
  | smul r x _ hx =>
    rw [TensorProduct.tmul_smul, ← algebraMap_smul S r, map_smul, map_smul, Finsupp.smul_apply, hx,
      map_smul, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul, map_mul]
  | mem x hx =>
    obtain ⟨I, rfl⟩ := hx
    rw [baseChangeLin_tmul_basis, Module.Basis.repr_self, Module.Basis.repr_self,
      Finsupp.single_apply, Finsupp.single_apply]
    split_ifs <;> simp

/-- **`Dist(G)` commutes with change of base ring:** `S ⊗_R Dist(G) ≃ Dist(G_S)` as
`S`-algebras, with `1 ⊗ δ_I ↦ δ_I`. -/
def baseChangeEquiv : S ⊗[R] DistConvAlg G ≃ₐ[S] DistConvAlg (G.map (algebraMap R S)) :=
  AlgEquiv.ofLinearEquiv (baseChangeLin G S) (baseChangeLin_tmul_basis G S 0) <| by
    have h : (LinearMap.mul S (S ⊗[R] DistConvAlg G)).compr₂ (baseChangeLin G S).toLinearMap =
        (LinearMap.mul S (DistConvAlg (G.map (algebraMap R S)))).compl₁₂
          (baseChangeLin G S).toLinearMap (baseChangeLin G S).toLinearMap := by
      refine ((deltaBasis G).baseChange S).ext fun I => ((deltaBasis G).baseChange S).ext fun J => ?_
      simp only [LinearMap.compr₂_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply',
        LinearEquiv.coe_coe, Module.Basis.baseChange_apply, Algebra.TensorProduct.tmul_mul_tmul,
        one_mul, baseChangeLin_tmul_basis]
      refine (deltaBasis (G.map (algebraMap R S))).repr.injective (Finsupp.ext fun K => ?_)
      rw [baseChangeLin_tmul, repr_mul_map]
    exact fun x y => LinearMap.congr_fun₂ h x y

theorem baseChangeEquiv_delta (I : ι →₀ ℕ) :
    baseChangeEquiv G S (1 ⊗ₜ deltaBasis G I) = deltaBasis (G.map (algebraMap R S)) I :=
  baseChangeLin_tmul_basis G S I

end BaseChange

/-! ### Independence of the normal words is the Gröbner–Shirshov property -/

section Independent

variable {X : Type*} [DecidableEq X] {S : Type*} [CommRing S] [DecidableEq S] [Nontrivial S]
  {β : Type*} [LinearOrder β] [WellFoundedLT β] (P : DistPresentationData X S β)

/-- The relations form a Gröbner–Shirshov basis if and only if the classes of the normal words are
linearly independent in `TX / I`. -/
theorem isGS_iff_linearIndependent :
    IsGrobnerShirshovBasis X S P.ord P.sys ↔
      LinearIndependent S (fun m : {m : Monomial X // NormalFormMonomial P.ord P.sys m} =>
        RingQuot.mkAlgHom S P.PresRel (ofW m.1)) := by
  constructor
  · intro h
    obtain ⟨B, hB⟩ := DistDvps.exists_presBasis P h
    rw [show (fun m : {m : Monomial X // NormalFormMonomial P.ord P.sys m} =>
      RingQuot.mkAlgHom S P.PresRel (ofW m.1)) = ⇑B from funext fun m => (hB m).symm]
    exact B.linearIndependent
  · intro h
    let π : MA X S →ₗ[S] P.PresentedAlg := (RingQuot.mkAlgHom S P.PresRel).toLinearMap
    have hker : ctxSpan (sysRels P.sys) ≤ LinearMap.ker π := fun z hz =>
      (P.mkAlgHom_eq_zero_iff_mem_ctxSpan z).mpr hz
    let e : QuotAlg P.sys ≃ₗ[S] MA X S ⧸ ctxSpan (sysRels P.sys) :=
      Submodule.Quotient.equiv _ _ freeAlgEquivMA (systemIdeal_map P.sys)
    let φ : QuotAlg P.sys →ₗ[S] P.PresentedAlg :=
      ((ctxSpan (sysRels P.sys)).liftQ π hker).comp e.toLinearMap
    refine isGrobnerShirshovBasis_of_linearIndependent P.lc_isUnit (LinearIndependent.of_comp φ ?_)
    convert h using 1
    funext m
    simp only [Function.comp_apply, φ, e, π, NFBasis.nfVec, toQuot, Submodule.mkQ_apply,
      LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, Submodule.Quotient.equiv_apply,
      Submodule.mapQ_apply, freeAlgEquivMA_mk, toMA_single, Submodule.liftQ_apply,
      AlgHom.toLinearMap_apply]

end Independent

/-! ### The family `B_λ` -/

/-- A nonzerodivisor of the base ring acts injectively on a flat module. -/
lemma eq_zero_of_smul_eq_zero_of_flat {S M : Type*} [CommRing S] [AddCommGroup M] [Module S M]
    [Module.Flat S M] {x : S} (hx : ∀ a b : S, x * a = x * b → a = b) {c : M} (h : x • c = 0) :
    c = 0 := by
  have hinj := Module.Flat.rTensor_preserves_injective_linearMap (M := M)
    (LinearMap.toSpanSingleton S S x) (fun a b h => hx a b (by simpa [mul_comm] using h))
  have h1 : (1 : S) ⊗ₜ[S] c = 0 := hinj (by
    rw [map_zero, LinearMap.rTensor_tmul, LinearMap.toSpanSingleton_apply, one_smul,
      ← mul_one x, ← smul_eq_mul, TensorProduct.smul_tmul, h, TensorProduct.tmul_zero])
  simpa using congrArg (TensorProduct.lid S M) h1

section Family

variable {R : Type*} [CommRing R] [Nontrivial R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  [Nonempty ι] {G G' : FormalGroupLaw R ι} (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- The scaled relations form a Gröbner–Shirshov basis if and only if the `δ^I_<` are linearly
independent in `B_{S,t}`. -/
theorem famData_isGS_iff (S : Type*) [CommRing S] [Algebra R S] [Nontrivial S] [DecidableEq S]
    (t : S) :
    IsGrobnerShirshovBasis (ι × ℕ) S (famData S G p t).ord (famData S G p t).sys ↔
      LinearIndependent S (famBasis S G p t) := by
  rw [isGS_iff_linearIndependent]
  have hnf : ∀ m, NormalFormMonomial (famData S G p t).ord (famData S G p t).sys m ↔
      NormalFormMonomial (presData G p).ord (presData G p).sys m := fun m => by
    rw [DistPresentationData.normalFormMonomial_iff, DistPresentationData.normalFormMonomial_iff]
    rfl
  let e : (ι →₀ ℕ) ≃ {m : Monomial (ι × ℕ) //
      NormalFormMonomial (famData S G p t).ord (famData S G p t).sys m} :=
    (wordEquiv G p).trans (Equiv.subtypeEquivRight fun m => (hnf m).symm)
  exact (linearIndependent_equiv e).symm

variable (hgeo : DistCommutativeModel.IsOneGeometric G G')
  (hc : ∀ μ ν : Dist R ι, conv G' μ ν = conv G' ν μ)

local notation "λₛ" => (PowerSeries.X : PowerSeries R)

include hgeo hc in
/-- If `B_λ` has no `λ`-torsion, the `δ^I_<` are linearly independent over `R[[λ]]`: divide a
relation by the largest power of `λ` that divides its coefficients and reduce modulo `λ`. -/
theorem linearIndependent_of_torsionFree (htf : ∀ c : BLam G p, λₛ • c = 0 → c = 0) :
    LinearIndependent (PowerSeries R) (famBasis (PowerSeries R) G p λₛ) := by
  have hpow : ∀ (n : ℕ) (c : BLam G p), λₛ ^ n • c = 0 → c = 0 := by
    intro n
    induction n with
    | zero => intro c h; simpa using h
    | succ n ih => intro c h; rw [pow_succ, mul_smul] at h; exact htf c (ih _ h)
  -- every coefficient of a relation is divisible by every power of `λ`
  have key : ∀ (n : ℕ) (l : (ι →₀ ℕ) →₀ PowerSeries R),
      Finsupp.linearCombination _ (famBasis (PowerSeries R) G p λₛ) l = 0 → ∀ I, λₛ ^ n ∣ l I := by
    intro n
    induction n with
    | zero => intro l _ I; simp
    | succ n ih =>
      intro l hl
      have h1 : ∀ I, λₛ ∣ l I := by
        have h := congrArg (famToCx G p λₛ (modLam R) modLam_X) hl
        rw [Finsupp.linearCombination_apply, Finsupp.sum, map_sum, map_zero] at h
        have hb : ∀ I ∈ l.support, famToCx G p λₛ (modLam R) modLam_X
            (l I • famBasis (PowerSeries R) G p λₛ I) = modLam R (l I) • cxBasis p hgeo hc I := by
          intro I _
          rw [famToCx, famEval_smul]
          congr 1
          rw [← famIota_basis p λₛ hgeo hc]
          exact famToCx_famIota p λₛ (modLam R) modLam_X hgeo hc _
        rw [Finset.sum_congr rfl hb] at h
        intro I
        by_cases hI : I ∈ l.support
        · exact PowerSeries.X_dvd_iff.mpr
            (linearIndependent_iff'.mp (cxBasis p hgeo hc).linearIndependent _ _ h I hI)
        · rw [Finsupp.notMem_support_iff.mp hI]; exact dvd_zero _
      choose q hq using h1
      have hq0 : ∀ I, l I = 0 → q I = 0 := fun I h => by
        rw [hq I] at h
        exact PowerSeries.X_mul_cancel (h.trans (mul_zero _).symm)
      let l' : (ι →₀ ℕ) →₀ PowerSeries R :=
        Finsupp.onFinset l.support q fun I h => by
          rw [Finsupp.mem_support_iff]; exact fun h0 => h (hq0 I h0)
      have hl' : l = λₛ • l' := Finsupp.ext fun I => hq I
      have h2 : Finsupp.linearCombination _ (famBasis (PowerSeries R) G p λₛ) l' = 0 := by
        rw [hl', map_smul] at hl
        exact htf _ hl
      intro I
      rw [hq I, pow_succ']
      exact mul_dvd_mul_left _ (ih l' h2 I)
  rw [linearIndependent_iff]
  intro l hl
  ext I n
  exact PowerSeries.X_pow_dvd_iff.mp (key (n + 1) l hl I) n (Nat.lt_succ_self n)

include hgeo hc in
/-- **Flatness of the family `B_λ` is the Gröbner–Shirshov property of its relations.** For `G` in
1-geometric coordinates with commutative model, the following are equivalent:
(1) the relations `η^p − R_<(η)`, `η ζ − ζ η − λ π_<(η, ζ)` form a Gröbner–Shirshov basis over
`R[[λ]]`; (2) the `δ^I_<` are linearly independent; (3) `B_λ` is free; (4) `B_λ` is flat;
(5) `B_λ` has no `λ`-torsion. -/
theorem blam_flat_tfae [DecidableEq (PowerSeries R)] : List.TFAE [
    IsGrobnerShirshovBasis (ι × ℕ) (PowerSeries R) (famData (PowerSeries R) G p λₛ).ord
      (famData (PowerSeries R) G p λₛ).sys,
    LinearIndependent (PowerSeries R) (famBasis (PowerSeries R) G p λₛ),
    Module.Free (PowerSeries R) (BLam G p),
    Module.Flat (PowerSeries R) (BLam G p),
    ∀ c : BLam G p, λₛ • c = 0 → c = 0] := by
  tfae_have 1 ↔ 2 := famData_isGS_iff p (PowerSeries R) λₛ
  tfae_have 2 → 3 := fun h =>
    .of_basis (Module.Basis.mk h (span_famBasis (PowerSeries R) G p λₛ).ge)
  tfae_have 3 → 4 := fun _ => inferInstance
  tfae_have 4 → 5 := fun _ c hc0 => eq_zero_of_smul_eq_zero_of_flat
    (fun a b h => PowerSeries.X_mul_cancel h) hc0
  tfae_have 5 → 2 := linearIndependent_of_torsionFree p hgeo hc
  tfae_finish

end Family

/-! ### The affine group -/

section Affine

variable {R : Type*} [CommRing R] [Nontrivial R] (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- **The family of the affine group is not flat**, although `Dist(G)` is free on the same normal
words. -/
theorem affine_blam_not_flat : ¬ Module.Flat (PowerSeries R) (BLam (affine (R := R)) p) := by
  classical
  intro h
  have h5 := ((blam_flat_tfae p (affine_isOneGeometric (R := R)) conv_mulAdd_comm).out 3 4).mp h
  refine affine_torsion_not_mem (R := R) p ⟨0, ?_⟩
  rw [smul_zero]
  exact h5 _ (affine_torsion p)

/-- For the affine group the relations of `Dist(G)` form a Gröbner–Shirshov basis, and the
relations with commutators scaled by `λ` do not. -/
theorem affine_isGS_and_not_isGS [DecidableEq R] [DecidableEq (PowerSeries R)] :
    IsGrobnerShirshovBasis (Fin 2 × ℕ) R (presData (affine (R := R)) p).ord
        (presData (affine (R := R)) p).sys ∧
      ¬ IsGrobnerShirshovBasis (Fin 2 × ℕ) (PowerSeries R)
        (famData (PowerSeries R) (affine (R := R)) p PowerSeries.X).ord
        (famData (PowerSeries R) (affine (R := R)) p PowerSeries.X).sys :=
  ⟨(dist_presentation affine p).2.1, fun h => affine_blam_not_flat (R := R) p
    (((blam_flat_tfae p (affine_isOneGeometric (R := R)) conv_mulAdd_comm).out 0 3).mp h)⟩

end Affine

end

end Leitner2005.Thesis.DistFlatness
