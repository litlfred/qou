import MathlibExt.DualQuasiBialgebra.BraidedIntegral
import MathlibExt.DualQuasiBialgebra.DegreeAlong
import MathlibExt.DualQuasiBialgebra.GroupAlgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# The integral on the part of a Hopf algebra with degrees in a subgroup

`H` is a Hopf algebra with degrees in a group `Γ`: a map of bialgebras `c : H → R[Γ]`. Let `Λ` be a subgroup.

* `part`: the projection of `H` to the elements with degrees in `Λ`.
* `part_mul`, `part_part`: `part (part a * b) = part a * part b`, so the fixed elements are closed under products, and `part` is
  linear over them.
* `integral_part`: an invariant integral does not see the other degrees.
* `detects_part`: **if the integral detects every element of `H`, it detects every element with degrees in `Λ` by testing with
  such elements alone.**
* `part_coefficient`: the coefficients of a comodule whose degree is in `Λ` are fixed.
-/

set_option autoImplicit false
set_option backward.isDefEq.respectTransparency false

open TensorProduct DualQuasiBialgebra HopfTransmutation

namespace DualQuasiBialgebra.DegreePart

universe u

variable {R H : Type u} [CommRing R] [Ring H] [HopfAlgebra R H] {Γ : Type*} [Group Γ] (c : H →ₐc[R] MonoidAlgebra R Γ)
  (Λ : Subgroup Γ)

/-- One on `Λ`, zero elsewhere. -/
noncomputable def ind : MonoidAlgebra R Γ →ₗ[R] R := linExt (Set.indicator (Λ : Set Γ) 1)

variable {Λ} in
theorem ind_δ (g : Γ) : ind (R := R) Λ (δ R g) = Set.indicator (Λ : Set Γ) 1 g := by
  simp [ind, linExt, δ]

variable {Λ} in
theorem ind_mem {g : Γ} (h : g ∈ Λ) : ind (R := R) Λ (δ R g) = 1 :=
  (ind_δ g).trans (Set.indicator_of_mem h _)

variable {Λ} in
theorem ind_notMem {g : Γ} (h : g ∉ Λ) : ind (R := R) Λ (δ R g) = 0 :=
  (ind_δ g).trans (Set.indicator_of_notMem h _)

/-- **The part with degrees in `Λ`.** -/
noncomputable def part : H →ₗ[R] H :=
  (TensorProduct.rid R H).toLinearMap ∘ₗ TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)) ∘ₗ Coalgebra.comul

/-- The coproduct of the part. -/
theorem comul_part (a : H) : Coalgebra.comul (R := R) (part c Λ a) =
    TensorProduct.map .id (part c Λ) (Coalgebra.comul (R := R) a) := by
  have key : ∀ t : H ⊗[R] H, Coalgebra.comul (R := R)
      (TensorProduct.rid R H (TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)) t)) =
      TensorProduct.map .id ((TensorProduct.rid R H).toLinearMap ∘ₗ
        TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)))
        (TensorProduct.assoc R H H H (TensorProduct.map Coalgebra.comul .id t)) := fun t => by
    induction t with
    | tmul x y =>
      have h : ∀ s : H ⊗[R] H, (ind Λ (c y) : R) • s = TensorProduct.map .id ((TensorProduct.rid R H).toLinearMap ∘ₗ
          TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ))) (TensorProduct.assoc R H H H (s ⊗ₜ[R] y)) := fun s => by
        induction s with
        | tmul x x' => exact (TensorProduct.tmul_smul _ _ _).symm
        | add a b ha hb => simp only [smul_add, TensorProduct.add_tmul, map_add, ha, hb]
      exact (map_smul _ _ _).trans (h _)
    | add a b ha hb => simp only [map_add, ha, hb]
  refine (key _).trans ?_
  have h1 := LinearMap.congr_fun (Coalgebra.coassoc (R := R) (A := H)) a
  have h2 : TensorProduct.assoc R H H H (TensorProduct.map Coalgebra.comul .id (Coalgebra.comul (R := R) a)) =
      TensorProduct.map .id Coalgebra.comul (Coalgebra.comul (R := R) a) := h1
  rw [h2, ← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.id_comp]
  rfl

/-- The part of the group algebra. -/
noncomputable def gpart : MonoidAlgebra R Γ →ₗ[R] MonoidAlgebra R Γ :=
  (TensorProduct.rid R _).toLinearMap ∘ₗ TensorProduct.map .id (ind Λ) ∘ₗ Coalgebra.comul

/-- The part in the group algebra. -/
theorem map_part (a : H) : c (part c Λ a) = gpart Λ (c a) := by
  have h1 : Coalgebra.comul (R := R) (c a) = TensorProduct.map (c : H →ₗ[R] _) (c : H →ₗ[R] _) (Coalgebra.comul (R := R) a) :=
    (CoalgHomClass.map_comp_comul_apply c a).symm
  change _ = TensorProduct.rid R _ (TensorProduct.map .id (ind Λ) (Coalgebra.comul (R := R) (c a)))
  rw [h1]
  have key : ∀ t : H ⊗[R] H, c (TensorProduct.rid R H (TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)) t)) =
      TensorProduct.rid R _ (TensorProduct.map .id (ind Λ)
        (TensorProduct.map (c : H →ₗ[R] _) (c : H →ₗ[R] _) t)) := fun t => by
    induction t with
    | tmul x y => exact map_smul c _ _
    | add a b ha hb => simp only [map_add, ha, hb]
  exact key _

theorem part_δ (g : Γ) : gpart (R := R) Λ (δ R g) = (ind Λ (δ R g) : R) • δ R g := by
  change TensorProduct.rid R _ (TensorProduct.map .id (ind Λ) (Coalgebra.comul (R := R) (δ R g))) = _
  rw [(groupLike_δ g).1]; rfl

/-- On products the indicator of `Λ` is multiplicative, once one factor has its degrees in `Λ`. -/
theorem ind_part_mul (x y : MonoidAlgebra R Γ) :
    ind Λ (gpart Λ x * y) = (ind Λ x * ind Λ y : R) := by
  refine LinearMap.congr_fun (f := ind Λ ∘ₗ LinearMap.mulRight R y ∘ₗ gpart Λ)
    (g := LinearMap.mulRight R (ind Λ y : R) ∘ₗ ind Λ) (δ_ext fun g => ?_) x
  refine LinearMap.congr_fun (f := ind Λ ∘ₗ LinearMap.mulLeft R (gpart Λ (δ R g)))
    (g := LinearMap.mulLeft R (ind Λ (δ R g) : R) ∘ₗ ind Λ) (δ_ext fun g' => ?_) y
  change ind Λ (gpart Λ (δ R g) * δ R g') = (ind Λ (δ R g) * ind Λ (δ R g') : R)
  have e : δ R g * δ R g' = δ R (g * g') := by simp [δ, MonoidAlgebra.single_mul_single]
  rw [part_δ, smul_mul_assoc, map_smul, smul_eq_mul, e]
  by_cases h : g ∈ Λ
  · rw [ind_mem h, _root_.one_mul, _root_.one_mul]
    by_cases h' : g' ∈ Λ
    · rw [ind_mem h', ind_mem (mul_mem h h')]
    · rw [ind_notMem h', ind_notMem fun h2 => h' ((Subgroup.mul_mem_cancel_left _ h).1 h2)]
  · rw [ind_notMem h, zero_mul, zero_mul]

/-- **The projection is linear over the elements that it fixes.** -/
theorem part_mul (a b : H) : part c Λ (part c Λ a * b) = part c Λ a * part c Λ b := by
  change TensorProduct.rid R H (TensorProduct.map .id _ (Coalgebra.comul (R := R) (part c Λ a * b))) = _
  rw [Bialgebra.comul_mul, comul_part]
  change _ = TensorProduct.rid R H (TensorProduct.map .id _ (Coalgebra.comul (R := R) a)) *
    TensorProduct.rid R H (TensorProduct.map .id _ (Coalgebra.comul (R := R) b))
  have key : ∀ s t : H ⊗[R] H, TensorProduct.rid R H (TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ))
      (TensorProduct.map .id (part c Λ) s * t)) =
      TensorProduct.rid R H (TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)) s) *
      TensorProduct.rid R H (TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)) t) := fun s t => by
    induction s with
    | tmul x y =>
      induction t with
      | tmul x' y' =>
        have h : (ind Λ (c (part c Λ y * y')) : R) = ind Λ (c y) * ind Λ (c y') := by
          rw [map_mul, map_part, ind_part_mul]
        rw [TensorProduct.map_tmul, Algebra.TensorProduct.tmul_mul_tmul]
        change (ind Λ (c (part c Λ y * y')) : R) • (x * x') = ((ind Λ (c y) : R) • x) * ((ind Λ (c y') : R) • x')
        rw [h, smul_mul_smul_comm]
      | add a b ha hb => simp only [map_add, _root_.mul_add, ha, hb]
    | add a b ha hb => simp only [map_add, _root_.add_mul, ha, hb]
  exact key _ _

theorem part_one : part c Λ 1 = 1 := by
  change TensorProduct.rid R H (TensorProduct.map .id _ (Coalgebra.comul (R := R) (1 : H))) = _
  rw [Bialgebra.comul_one]
  change (ind Λ (c 1) : R) • (1 : H) = 1
  rw [map_one c, show (1 : MonoidAlgebra R Γ) = δ R 1 from rfl, ind_mem Λ.one_mem, one_smul]

theorem part_part (a : H) : part c Λ (part c Λ a) = part c Λ a := by
  have h := part_mul c Λ a 1
  rwa [_root_.mul_one, part_one, _root_.mul_one] at h

/-- **The integral does not see the other degrees.** -/
theorem integral_part {h : H →ₗ[R] R} (hh : Integral h) (a : H) : h (part c Λ a) = h a := by
  have key : ∀ t : H ⊗[R] H, h (TensorProduct.rid R H (TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)) t)) =
      ind Λ (c (TensorProduct.lid R H (TensorProduct.map h .id t))) := fun t => by
    induction t with
    | tmul x y =>
      change h ((ind Λ (c y) : R) • x) = ind Λ (c (h x • y))
      rw [map_smul, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]
    | add a b ha hb => simp only [map_add, ha, hb]
  refine (key _).trans ?_
  rw [hh.right, map_smul, map_smul, map_one c, show (1 : MonoidAlgebra R Γ) = δ R 1 from rfl, ind_mem Λ.one_mem, smul_eq_mul,
    _root_.mul_one]

/-- **The integral detects the elements with degrees in `Λ`** by testing with such elements alone. -/
theorem detects_part {h : H →ₗ[R] R} (hh : Integral h) (hd : Detects h) {a : H} (ha : part c Λ a = a)
    (H0 : ∀ b, part c Λ b = b → h (a * b) = 0) : a = 0 := hd a fun b => by
  rw [← integral_part c Λ hh, ← ha, part_mul, ha]
  exact H0 _ (part_part c Λ b)

/-- **The coefficients of a comodule with degree in `Λ`** are fixed by the projection. -/
theorem part_coefficient {X : Comod (ofBialgebra R H)} {g : Γ} (hg : g ∈ Λ) (hX : Comod.DegreeAlong c (δ R g) X)
    (f : X.carrier →ₗ[R] R) (v : X.carrier) :
    part c Λ (TensorProduct.lid R H (TensorProduct.map f .id (X.coaction.ρ v))) =
      TensorProduct.lid R H (TensorProduct.map f .id (X.coaction.ρ v)) := by
  have h1 : ∀ t : X.carrier ⊗[R] H, part c Λ (TensorProduct.lid R H (TensorProduct.map f .id t)) =
      TensorProduct.lid R H (TensorProduct.map f ((TensorProduct.rid R H).toLinearMap ∘ₗ
        TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ))) (TensorProduct.map .id Coalgebra.comul t)) := fun t => by
    induction t with
    | tmul x a => exact map_smul _ _ _
    | add a b ha hb => simp only [map_add, ha, hb]
  have h2 : TensorProduct.assoc R X.carrier H H (TensorProduct.map X.coaction.ρ .id (X.coaction.ρ v)) =
      TensorProduct.map .id Coalgebra.comul (X.coaction.ρ v) := X.coaction.coassoc v
  rw [h1, ← h2]
  have h3 : ∀ t : X.carrier ⊗[R] H, TensorProduct.lid R H (TensorProduct.map f ((TensorProduct.rid R H).toLinearMap ∘ₗ
      TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ)))
        (TensorProduct.assoc R X.carrier H H (TensorProduct.map X.coaction.ρ .id t))) =
      TensorProduct.lid R H (TensorProduct.map f .id (X.coaction.ρ (TensorProduct.rid R X.carrier
        (TensorProduct.map .id (ind Λ) (TensorProduct.map .id (c : H →ₗ[R] MonoidAlgebra R Γ) t))))) := fun t => by
    induction t with
    | tmul x a =>
      have h4 : ∀ s : X.carrier ⊗[R] H, TensorProduct.lid R H (TensorProduct.map f ((TensorProduct.rid R H).toLinearMap ∘ₗ
          TensorProduct.map .id (ind Λ ∘ₗ (c : H →ₗ[R] MonoidAlgebra R Γ))) (TensorProduct.assoc R X.carrier H H (s ⊗ₜ[R] a))) =
          (ind Λ (c a) : R) • TensorProduct.lid R H (TensorProduct.map f .id s) := fun s => by
        induction s with
        | tmul x b => exact smul_comm _ _ _
        | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, smul_add, ha, hb]
      refine (h4 _).trans ?_
      change _ = TensorProduct.lid R H (TensorProduct.map f .id (X.coaction.ρ ((ind Λ (c a) : R) • x)))
      rw [map_smul, map_smul, map_smul]
    | add a b ha hb => simp only [map_add, ha, hb]
  rw [h3, hX v]
  change TensorProduct.lid R H (TensorProduct.map f .id (X.coaction.ρ ((ind Λ (δ R g) : R) • v))) = _
  rw [ind_mem hg, one_smul]

end DualQuasiBialgebra.DegreePart
