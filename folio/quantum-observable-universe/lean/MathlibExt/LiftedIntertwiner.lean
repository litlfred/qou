import MathlibExt.SaturatedReduction
import MathlibExt.InjectiveIntertwiner
import MathlibExt.GenericIntertwiner
import Mathlib.LinearAlgebra.Dimension.Free

/-!
# An invertible intertwiner over a discrete valuation ring

Let `O` be a principal ideal domain that contains a field `k`, with a homomorphism `π : O → k` over `k` with kernel `(h)`, such that every `x` with `π x ≠ 0` is a unit. For example `O = k⟦h⟧`.
Let `A_j`, `B_j` be endomorphisms of `O^ι`.

**`exists_lift`**: suppose that some `X` with `X A_j = B_j X` has `det X ≠ 0`. Suppose that there are operators `a_i` on `k^ι` such that

* an operator over `k` that commutes with all `a_i` commutes with all `A_j`;
* every subspace of `k^ι` stable under all `a_i` is the image of a projection that commutes with them;
* there are operators `b_i` such that every `Y` with `Y A_j = B_j Y` has a reduction `y` with `y a_i = b_i y`.

Then there is an invertible `U` with `U A_j = B_j U`. So `X` is replaced by an intertwiner that is still invertible at `h = 0`.

*Proof.* The `Y` with `Y A_j = B_j Y` form a saturated submodule `L`. For a projection `c` that commutes with the `a_i`, the elements `X d`, `d c = d`, are independent
elements of `L c`. By `card_le_finrank` the reduction of `L c` has at least the dimension of the space of these `d`. By `exists_injective` some element of `L` has an
injective reduction. ∎

Base ring: a discrete valuation ring that contains its residue field.
-/

set_option autoImplicit false

namespace SaturatedReduction

open GenericSolution

variable {O k ι J I : Type*} [CommRing O] [IsDomain O] [IsPrincipalIdealRing O] [Field k] [Algebra k O] [Fintype ι] [DecidableEq ι]

/-- A basis of a subspace, as vectors of the space. -/
theorem exists_independent {k V : Type*} [Field k] [AddCommGroup V] [Module k V] [FiniteDimensional k V] (D : Submodule k V) :
    ∃ d : Fin (Module.finrank k D) → V, (∀ i, d i ∈ D) ∧ LinearIndependent k d :=
  ⟨fun i => Module.finBasis k D i, fun i => (Module.finBasis k D i).2,
    (Module.finBasis k D).linearIndependent.map' D.subtype D.ker_subtype⟩

omit [IsDomain O] [IsPrincipalIdealRing O] in
/-- Vectors that are independent over `k` are independent over `O`. -/
theorem independent_mapEnd {s : Type*} [Fintype s] [DecidableEq s] {d : s → Module.End k (ι → k)} (hd : LinearIndependent k d) (o : s → O)
    (h : ∑ i, o i • mapEnd (algebraMap k O) (d i) = 0) (l : s) : o l = 0 := by
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective (Fintype.linearCombination k d) (LinearMap.ker_eq_bot.2 hd.fintypeLinearCombination_injective)
  let φ : Module.End k (ι → k) →ₗ[k] k := LinearMap.proj l ∘ₗ g
  have hφ : ∀ i, φ (d i) = if i = l then 1 else 0 := fun i => by
    have h1 := LinearMap.congr_fun hg (Pi.single i 1)
    rw [LinearMap.comp_apply, Fintype.linearCombination_apply_single, one_smul] at h1
    change g (d i) l = _
    rw [h1, LinearMap.id_apply, Pi.single_apply]; simp only [eq_comm]
  let E : ι → ι → Module.End k (ι → k) := fun a b => ofEnt fun a' b' => if a' = a ∧ b' = b then 1 else 0
  have hE : ∀ T : Module.End k (ι → k), φ T = ∑ a, ∑ b, ent T a b * φ (E a b) := fun T => by
    conv_lhs => rw [show T = ∑ a, ∑ b, ent T a b • E a b from ext_ent fun a' b' => by
      have h2 : ∀ (S : Finset ι) (f : ι → Module.End k (ι → k)), ent (∑ a ∈ S, f a) a' b' = ∑ a ∈ S, ent (f a) a' b' := fun S f => by
        rw [ent, LinearMap.sum_apply, Finset.sum_apply]; rfl
      rw [h2]; simp only [h2]
      have h3 : ∀ a b, ent (ent T a b • E a b) a' b' = if a' = a ∧ b' = b then ent T a b else 0 := fun a b => by
        change ent T a b * ent (E a b) a' b' = _
        rw [ent_ofEnt, mul_ite, mul_one, mul_zero]
      simp only [h3]
      rw [Finset.sum_eq_single a' (fun a _ ha => Finset.sum_eq_zero fun b _ => if_neg fun e => ha e.1.symm) fun h => absurd (Finset.mem_univ _) h,
        Finset.sum_eq_single b' (fun b _ hb => if_neg fun e => hb e.2.symm) fun h => absurd (Finset.mem_univ _) h, if_pos ⟨rfl, rfl⟩]]
    simp only [map_sum, map_smul, smul_eq_mul]
  have h4 : ∀ a b, ∑ i, o i * algebraMap k O (ent (d i) a b) = 0 := fun a b => by
    have h5 := congrArg (fun T => ent T a b) h
    have h6 : ent (∑ i, o i • mapEnd (algebraMap k O) (d i)) a b = ∑ i, o i * algebraMap k O (ent (d i) a b) := by
      rw [ent, LinearMap.sum_apply, Finset.sum_apply]
      exact Finset.sum_congr rfl fun i _ => congrArg (o i * ·) (ent_mapEnd _ (d i) a b)
    exact h6.symm.trans h5
  have h7 : ∑ i, o i * algebraMap k O (φ (d i)) = 0 := by
    refine (Finset.sum_congr rfl fun i _ => congrArg (fun x => o i * algebraMap k O x) (hE (d i))).trans ?_
    simp only [map_sum, map_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun a _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun b _ => ?_
    have := congrArg (· * algebraMap k O (φ (E a b))) (h4 a b)
    simp only [Finset.sum_mul, zero_mul, mul_assoc] at this
    exact this
  simp only [hφ, apply_ite (algebraMap k O), map_one, map_zero, mul_ite, mul_one, mul_zero] at h7
  rwa [Finset.sum_ite_eq' Finset.univ l, if_pos (Finset.mem_univ _)] at h7

omit [IsPrincipalIdealRing O] in
theorem injective_of_det {X : Module.End O (ι → O)} (hX : LinearMap.det X ≠ 0) : Function.Injective X := (injective_iff_map_eq_zero _).2 fun v hv => by
  let φ := algebraMap O (FractionRing O)
  have hφ : Function.Injective φ := IsFractionRing.injective O _
  have h1 : IsUnit (mapEnd φ X) := (LinearMap.isUnit_iff_isUnit_det _).2 (by
    rw [det_mapEnd]; exact isUnit_iff_ne_zero.2 fun h => hX (hφ (h.trans (map_zero φ).symm)))
  have h2 := mapEnd_apply φ X v
  rw [hv] at h2
  have h3 : (fun b => φ (v b)) = 0 := ((Module.End.isUnit_iff _).1 h1).1 (h2.trans ((funext fun _ => map_zero φ).trans (map_zero _).symm))
  exact funext fun b => hφ ((congrFun h3 b).trans (map_zero φ).symm)

variable {π : O →+* k} {h : O} {A B : J → Module.End O (ι → O)} {a b : I → Module.End k (ι → k)}

/-- The reduction as a semilinear map. -/
def redL (π : O →+* k) : Module.End O (ι → O) →ₛₗ[π] Module.End k (ι → k) := { mapEnd π with map_smul' := mapEnd_smul π }

/-- The intertwiners `Y` with `Y ĉ = Y`. -/
def interL (A B : J → Module.End O (ι → O)) (c : Module.End O (ι → O)) : Submodule O (Module.End O (ι → O)) where
  carrier := {Y | (∀ j, Y * A j = B j * Y) ∧ Y * c = Y}
  zero_mem' := ⟨fun j => by rw [zero_mul, mul_zero], zero_mul c⟩
  add_mem' h h' := ⟨fun j => by rw [add_mul, mul_add, h.1, h'.1], by rw [add_mul, h.2, h'.2]⟩
  smul_mem' t Y h := ⟨fun j => by rw [smul_mul_assoc, mul_smul_comm, h.1], by rw [smul_mul_assoc, h.2]⟩

/-- **An intertwiner that is invertible over the fraction field gives an invertible one.** -/
theorem exists_lift (hπ : ∀ x, π (algebraMap k O x) = x) (hker : ∀ c, π c = 0 → h ∣ c) (h0 : h ≠ 0) (hh : π h = 0) (hunit : ∀ c, π c ≠ 0 → IsUnit c)
    {X : Module.End O (ι → O)} (hX : LinearMap.det X ≠ 0) (hXA : ∀ j, X * A j = B j * X)
    (hcomm : ∀ c ∈ commutant a, ∀ j, Commute (mapEnd (algebraMap k O) c) (A j))
    (hss : ∀ K : Submodule k (ι → k), (∀ i, ∀ v ∈ K, a i v ∈ K) → ∃ c ∈ commutant a, (∀ v, c v ∈ K) ∧ ∀ v ∈ K, c v = v)
    (hb : ∀ Y : Module.End O (ι → O), (∀ j, Y * A j = B j * Y) → ∀ i, mapEnd π Y * a i = b i * mapEnd π Y) :
    ∃ U : (Module.End O (ι → O))ˣ, ∀ j, (U : Module.End O (ι → O)) * A j = B j * U := by
  let κ : Module.End k (ι → k) →+* Module.End O (ι → O) := mapEnd (algebraMap k O)
  have hκ : ∀ T, mapEnd π (κ T) = T := fun T => ext_ent fun a b => by rw [ent_mapEnd, ent_mapEnd, hπ]
  have hκc : ∀ (t : k) (T : Module.End O (ι → O)), mapEnd π (algebraMap k O t • T) = t • mapEnd π T := fun t T => by rw [mapEnd_smul, hπ]
  let L : Submodule k (Module.End k (ι → k)) :=
    { carrier := {f | ∃ Y, (∀ j, Y * A j = B j * Y) ∧ mapEnd π Y = f}
      zero_mem' := ⟨0, fun j => by rw [zero_mul, mul_zero], map_zero _⟩
      add_mem' := by
        rintro _ _ ⟨Y, h1, rfl⟩ ⟨Z, h2, rfl⟩
        exact ⟨Y + Z, fun j => by rw [add_mul, mul_add, h1, h2], map_add _ _ _⟩
      smul_mem' := by
        rintro t _ ⟨Y, h1, rfl⟩
        exact ⟨algebraMap k O t • Y, fun j => by rw [smul_mul_assoc, mul_smul_comm, h1], hκc t Y⟩ }
  have hdim : ∀ c ∈ commutant a, c ∘ₗ c = c → Module.finrank k (cutBy (commutant a) c) ≤ Module.finrank k (cutBy L c) := fun c hc _ => by
    obtain ⟨e, he, hei⟩ := exists_independent (cutBy (commutant a) c)
    have hs : ∀ y, redL (ι := ι) π y = 0 → ∃ z, y = h • z := fun y hy => by
      choose g hg using fun a b => hker (ent y a b) (by
        rw [← ent_mapEnd]; exact congrArg (fun T => ent T a b) (show mapEnd π y = 0 from hy))
      exact ⟨ofEnt g, ext_ent fun a b => (hg a b).trans (congrArg (h * ·) (ent_ofEnt g a b).symm)⟩
    have hsm : Function.Injective fun T : Module.End O (ι → O) => h • T := fun S T e =>
      ext_ent fun a b => mul_left_cancel₀ h0 (congrArg (fun T => ent T a b) e)
    have h2 := card_le_finrank (red := redL (ι := ι) π) (h := h) (fun x => ⟨_, hπ x⟩) hh hs (L := interL A B (κ c)) (fun y hy =>
        ⟨fun j => hsm (by have := hy.1 j; rwa [smul_mul_assoc, mul_smul_comm] at this), hsm (by have := hy.2; rwa [smul_mul_assoc] at this)⟩)
      (D := cutBy L c) (fun y hy => ⟨⟨y, hy.1, rfl⟩, by
        have := congrArg (mapEnd π) hy.2
        rwa [map_mul, hκ] at this⟩) (v := fun i => X * κ (e i)) (fun i => ⟨fun j => by
          rw [mul_assoc, (hcomm _ (he i).1 j).eq, ← mul_assoc, hXA, mul_assoc], by
          rw [mul_assoc, ← map_mul]; exact congrArg (fun T => X * κ T) (he i).2⟩)
      (Fintype.linearIndependent_iff.2 fun o ho => independent_mapEnd hei o (by
        have h3 : X * ∑ i, o i • κ (e i) = 0 := by
          rw [← ho, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => mul_smul_comm _ _ _
        exact LinearMap.ext fun v => injective_of_det hX ((LinearMap.congr_fun h3 v).trans (map_zero X).symm)))
    rwa [Fintype.card_fin] at h2
  obtain ⟨f, ⟨Y, hY, rfl⟩, hinj⟩ := exists_injective (a := a) (b := b) hss L (by rintro _ ⟨Y, h1, rfl⟩ i; exact hb Y h1 i)
    (by
      rintro _ ⟨Y, h1, rfl⟩ c hc
      refine ⟨Y * κ c, fun j => ?_, by rw [map_mul, hκ]; rfl⟩
      rw [mul_assoc, (hcomm c hc j).eq, ← mul_assoc, h1, mul_assoc]) hdim
  have h1 : IsUnit (LinearMap.det Y) := hunit _ (by
    rw [← det_mapEnd]
    exact ((LinearEquiv.ofInjectiveEndo _ hinj).isUnit_det').ne_zero)
  exact ⟨(LinearMap.isUnit_iff_isUnit_det Y |>.2 h1).unit, hY⟩

end SaturatedReduction
