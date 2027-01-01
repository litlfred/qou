import CompactQuantumMetrics.RibbonHopfUniverse
import MathlibExt.DualQuasiBialgebra.ProductCrossing
import MathlibExt.DualQuasiBialgebra.ProductIntegral
import MathlibExt.DualQuasiBialgebra.FactorStrand

/-!
# The product of a finite family of Hopf algebras with crossing and time

`B` is a finite family of Hopf algebras with crossing and time over a commutative ring `R` (`RibbonHopf`).

* `RibbonHopf.prod`, `RibbonHopf.base`, `RibbonHopf.total B`: the product of two, the empty product, and the product of the
  family. Different factors cross by the plain exchange.
* `RibbonHopf.line`: the lines with charges in a commutative group.
* `incl B j`, `proj B j`: the inclusion of a factor, which keeps crossing and time, and the projection to it.
* `independent_proj`: the projections are independent.
* `separated_total`: strands of different factors are separated by the unit object, if `R` is a principal ideal domain and
  the product is flat.
* `totalIntegral`, `observability_total`: invariant integrals that detect every element, one on each factor, give W0 and W1
  for the comodules of the product, if the factors are free modules.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt.StrandsSplit

universe u

namespace HopfTransmutation.RibbonHopf

variable {R : Type u} [CommRing R]

/-- **The product of two Hopf algebras with crossing and time.** -/
noncomputable def prod (B C : RibbonHopf R) : RibbonHopf R where
  H := B.H ⊗[R] C.H
  crossing := B.crossing.prod C.crossing
  time := B.time.prod C.time
  time_antipode := boxF_antipode B.time_antipode C.time_antipode

/-- **The lines** with charges in a commutative group `G`: crossing `χ` and time `t`. -/
noncomputable def line {G : Type u} [CommGroup G] (χ : G → G → Rˣ) (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) (t : G → Rˣ) (h1 : t 1 = 1)
    (ht : ∀ g h, t (g * h) = t g * t h * (χ h g * χ g h)) (hi : ∀ g, t g⁻¹ = t g) : RibbonHopf R where
  H := MonoidAlgebra R G
  crossing := .line χ hl hr
  time := lineBalancing hl hr t h1 ht
  time_antipode := units₁_antipode t hi

variable (R) in
/-- The ring itself: the empty product. -/
noncomputable def base : RibbonHopf R where
  H := R
  crossing := .ofQuasitriangular (Crossed.unit R).crossing
    { comul_S := fun a => by simpa using (TensorProduct.smul_tmul a (1 : R) (1 : R)).symm
      counit_S := fun a => by simp
      left := HopfAlgebra.mul_antipode_rTensor_comul_apply, right := HopfAlgebra.mul_antipode_lTensor_comul_apply }
    CharacterBalancing.coefficientsSpan_base
  time := (Crossed.unit R).turn
  time_antipode := fun a => by simp

/-- **The product of a finite family.** -/
noncomputable def total : ∀ {n : ℕ}, (Fin n → RibbonHopf R) → RibbonHopf R
  | 0, _ => base R
  | _ + 1, B => (B 0).prod (total fun j => B j.succ)

section Maps

variable (H K : Type u) [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]

/-- The inclusion of the first factor, as a map of bialgebras. -/
noncomputable def inclLHom : H →ₐc[R] H ⊗[R] K :=
  { inclL R H K with map_one' := inclL_one, map_mul' := inclL_mul }

/-- The inclusion of the second factor, as a map of bialgebras. -/
noncomputable def inclRHom : K →ₐc[R] H ⊗[R] K :=
  { inclR R H K with map_one' := inclR_one, map_mul' := inclR_mul }

end Maps

/-- **The inclusion of a factor.** -/
noncomputable def incl : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (j : Fin n), (B j).H →ₐc[R] (total B).H
  | 0, _, j => j.elim0
  | _ + 1, B, j => Fin.cases (motive := fun j => (B j).H →ₐc[R] (total B).H) (inclLHom (B 0).H _)
      (fun j => (inclRHom (B 0).H (total fun j => B j.succ).H).comp (incl (fun j => B j.succ) j)) j

/-- **The projection to a factor.** -/
noncomputable def proj : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (j : Fin n), (total B).H →ₐc[R] (B j).H
  | 0, _, j => j.elim0
  | _ + 1, B, j => Fin.cases (motive := fun j => (total B).H →ₐc[R] (B j).H) (Comod.projL R (B 0).H _)
      (fun j => (proj (fun j => B j.succ) j).comp (Comod.projR R (B 0).H (total fun j => B j.succ).H)) j

/-- **The inclusion of a factor keeps the crossing.** -/
theorem incl_crossing : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (j : Fin n) (a b : (B j).H),
    (total B).crossing.u.1 (incl B j a ⊗ₜ[R] incl B j b) = (B j).crossing.u.1 (a ⊗ₜ[R] b)
  | 0, _, j, _, _ => j.elim0
  | n + 1, B, j, a, b => by
    induction j using Fin.cases with
    | zero => exact prod_r_inclL (quasitriangular (B 0).crossing) (quasitriangular (total fun j => B j.succ).crossing) a b
    | succ j =>
      exact (prod_r_inclR (quasitriangular (B 0).crossing) (quasitriangular (total fun j => B j.succ).crossing)
        (incl (fun j => B j.succ) j a) (incl (fun j => B j.succ) j b)).trans (incl_crossing (fun j => B j.succ) j a b)

/-- **The inclusion of a factor keeps the time.** -/
theorem incl_time : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (j : Fin n) (a : (B j).H),
    (total B).time.θ.1 (incl B j a) = (B j).time.θ.1 a
  | 0, _, j, _ => j.elim0
  | n + 1, B, j, a => by
    induction j using Fin.cases with
    | zero => exact prod_θ_inclL (B 0).time (total fun j => B j.succ).time a
    | succ j =>
      exact (prod_θ_inclR (B 0).time (total fun j => B j.succ).time (incl (fun j => B j.succ) j a)).trans
        (incl_time (fun j => B j.succ) j a)

/-- The projection to a factor does not see the other factors. -/
theorem proj_incl_ne : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (j l : Fin n), j ≠ l → ∀ a,
    proj B j (incl B l a) = algebraMap R (B j).H (Coalgebra.counit a)
  | 0, _, j, _, _, _ => j.elim0
  | n + 1, B, j, l, h, a => by
    induction j using Fin.cases with
    | zero =>
      induction l using Fin.cases with
      | zero => exact absurd rfl h
      | succ l =>
        refine (Comod.projL_tmul (1 : (B 0).H) (incl (fun j => B j.succ) l a)).trans ?_
        rw [CoalgHomClass.counit_comp_apply, Algebra.algebraMap_eq_smul_one]
    | succ j =>
      induction l using Fin.cases with
      | zero =>
        refine (congrArg (proj (fun j => B j.succ) j) (Comod.projR_tmul a (1 : (total fun j => B j.succ).H))).trans ?_
        rw [map_smul, map_one, Algebra.algebraMap_eq_smul_one]
      | succ l =>
        refine (congrArg (proj (fun j => B j.succ) j) (Comod.projR_tmul (1 : (B 0).H) (incl (fun j => B j.succ) l a))).trans ?_
        rw [Bialgebra.counit_one, one_smul]
        exact proj_incl_ne (fun j => B j.succ) j l (fun e => h (congrArg Fin.succ e)) a

/-- The projections, as quotients of the product. -/
noncomputable def quot {n : ℕ} (B : Fin n → RibbonHopf R) (j : Fin n) : Comod.Quotient.{u, u, u} R (total B).H :=
  ⟨(B j).H, proj B j⟩

/-- **The projections to the factors are independent.** -/
theorem independent_quot : ∀ {n : ℕ} (B : Fin n → RibbonHopf R), Comod.Independent (quot B)
  | 0, _ => fun X v _ => by
    have h := X.coaction.rid_counit v
    have key : ∀ t : X.carrier ⊗[R] R,
        t = TensorProduct.rid R X.carrier (TensorProduct.map .id Coalgebra.counit t) ⊗ₜ[R] (1 : R) := fun t => by
      induction t with
      | add a b ha hb => rw [map_add, map_add, TensorProduct.add_tmul, ← ha, ← hb]
      | tmul x c => exact (congrArg (x ⊗ₜ[R] ·) (_root_.mul_one c).symm).trans (TensorProduct.smul_tmul c x (1 : R)).symm
    exact (key _).trans (congrArg (· ⊗ₜ[R] (1 : R)) h)
  | n + 1, B => fun X v h => (Comod.independent_id.prod (independent_quot fun j => B j.succ)) X v fun i =>
      match i with
      | .inl _ => h 0
      | .inr j => h j.succ

/-- The strands of the factors in `I`: finite free comodules of one factor, seen over the product. -/
def FactorStrands {n : ℕ} (B : Fin n → RibbonHopf R) (I : Set (Fin n)) (A : (total B).Cat) : Prop :=
  ∃ j ∈ I, ∃ Y : (B j).Cat, Module.Finite R Y.carrier ∧ Module.Free R Y.carrier ∧ A = Comod.along (incl B j) Y

/-- **Strands of different factors are separated by the unit object.** -/
theorem separated_total [IsDomain R] [IsPrincipalIdealRing R] {n : ℕ} (B : Fin n → RibbonHopf R)
    [Module.Flat R (total B).H] {I J : Set (Fin n)} (hIJ : Disjoint I J) :
    Separated R (FactorStrands B I) (FactorStrands B J) :=
  Comod.separated_factors (K := fun j => (B j).H) (incl B) (independent_quot B) (fun j l h => proj_incl_ne B j l h) hIJ

theorem flat_total : ∀ {n : ℕ} (B : Fin n → RibbonHopf R), (∀ j, Module.Flat R (B j).H) → Module.Flat R (total B).H
  | 0, _, _ => inferInstanceAs (Module.Flat R R)
  | _ + 1, B, h => by
    have := h 0
    have := flat_total (fun j => B j.succ) fun j => h j.succ
    exact inferInstanceAs (Module.Flat R ((B 0).H ⊗[R] (total fun j => B j.succ).H))

/-! ### The integral -/

theorem free_total : ∀ {n : ℕ} (B : Fin n → RibbonHopf R), (∀ j, Module.Free R (B j).H) → Module.Free R (total B).H
  | 0, _, _ => inferInstanceAs (Module.Free R R)
  | _ + 1, B, h => by
    have := h 0
    have := free_total (fun j => B j.succ) fun j => h j.succ
    exact inferInstanceAs (Module.Free R ((B 0).H ⊗[R] (total fun j => B j.succ).H))

/-- The product of functionals on the factors. -/
noncomputable def totalIntegral : ∀ {n : ℕ} (B : Fin n → RibbonHopf R), (∀ j, (B j).H →ₗ[R] R) → ((total B).H →ₗ[R] R)
  | 0, _, _ => (LinearMap.id : R →ₗ[R] R)
  | _ + 1, B, h => prodIntegral (h 0) (totalIntegral (fun j => B j.succ) fun j => h j.succ)

theorem integral_base : Integral (R := R) (H := R) (.id : R →ₗ[R] R) where
  left a := by simp
  right a := by simp

theorem integral_total : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (h : ∀ j, (B j).H →ₗ[R] R), (∀ j, Integral (h j)) →
    Integral (totalIntegral B h)
  | 0, _, _, _ => integral_base
  | _ + 1, B, h, hh => integral_prod (hh 0) (integral_total (fun j => B j.succ) (fun j => h j.succ) fun j => hh j.succ)

theorem detects_total : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (h : ∀ j, (B j).H →ₗ[R] R), (∀ j, Module.Free R (B j).H) →
    (∀ j, Detects (h j)) → Detects (totalIntegral B h)
  | 0, _, _, _, _ => fun (a : R) ha => (_root_.mul_one a).symm.trans (ha (1 : R))
  | _ + 1, B, h, hf, hh => by
    have := free_total (fun j => B j.succ) fun j => hf j.succ
    exact detects_prod (hh 0) (detects_total (fun j => B j.succ) (fun j => h j.succ) (fun j => hf j.succ) fun j => hh j.succ)

/-- **W0 and W1 for the product of a family**, from an invariant integral that detects every element on each factor. -/
theorem observability_total {n : ℕ} (B : Fin n → RibbonHopf R) (h : ∀ j, (B j).H →ₗ[R] R)
    (hf : ∀ j, Module.Free R (B j).H) (hh : ∀ j, Integral (h j)) (hd : ∀ j, Detects (h j)) :
    QOU.Core.FunctorialModels.Observability (total B).model :=
  (total B).observability (integral_total B h hh) (detects_total B h hf hd)

end HopfTransmutation.RibbonHopf
