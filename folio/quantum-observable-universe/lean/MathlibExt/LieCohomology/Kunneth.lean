import Mathlib.LinearAlgebra.Alternating.DomCoprod
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import MathlibExt.LieCohomology.ChevalleyEilenberg

/-!
# Alternating forms on a product

For modules `P`, `Q`, `M` over a commutative ring `R`,

  `Altⁿ(P × Q; M) ≃ ∏_{p + q = n} Altᵖ(P; Alt^q(Q; M))`   (`kunnethEquiv`),

by restricting to `p` arguments in `P` and `q` in `Q`. The inverse is the exterior product. No
finiteness or freeness is needed, because the coefficients of the first factor are the forms on the
second.
-/

set_option autoImplicit false

namespace LieCohomology

open Function Equiv Equiv.Perm

variable {R P Q M : Type*} [CommRing R] [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]
variable [AddCommGroup M] [Module R M] {n p q : ℕ}

/-- The family with `p` arguments in `P` and `q` arguments in `Q`. -/
def mixed (x : Fin p → P) (y : Fin q → Q) : Fin p ⊕ Fin q → P × Q :=
  Sum.elim (fun i => (x i, 0)) fun i => (0, y i)

theorem mixed_update_left [DecidableEq (Fin p)] (e : Fin p ⊕ Fin q ≃ Fin n) (x : Fin p → P)
    (y : Fin q → Q) (i : Fin p) (c : P) : mixed (update x i c) y ∘ e.symm =
      update (mixed x y ∘ e.symm) (e (Sum.inl i)) (c, 0) := by
  funext k
  obtain ⟨k, rfl⟩ := e.surjective k
  rcases k with k | k
  · rcases eq_or_ne k i with rfl | hk
    · simp [mixed]
    · simp [mixed, hk]
  · simp [mixed]

theorem mixed_update_right [DecidableEq (Fin q)] (e : Fin p ⊕ Fin q ≃ Fin n) (x : Fin p → P)
    (y : Fin q → Q) (i : Fin q) (c : Q) : mixed x (update y i c) ∘ e.symm =
      update (mixed x y ∘ e.symm) (e (Sum.inr i)) (0, c) := by
  funext k
  obtain ⟨k, rfl⟩ := e.surjective k
  rcases k with k | k
  · simp [mixed]
  · rcases eq_or_ne k i with rfl | hk
    · simp [mixed]
    · simp [mixed, hk]

/-- The component of a form on `P × Q` with `p` arguments in `P` and `q` in `Q`. -/
def component (e : Fin p ⊕ Fin q ≃ Fin n) :
    ((P × Q) [⋀^Fin n]→ₗ[R] M) →ₗ[R] P [⋀^Fin p]→ₗ[R] (Q [⋀^Fin q]→ₗ[R] M) where
  toFun f :=
    { toFun := fun x =>
        { toFun := fun y => f (mixed x y ∘ e.symm)
          map_update_add' := fun y i c c' => by
            rw [mixed_update_right, mixed_update_right, mixed_update_right, ← f.map_update_add,
              Prod.mk_add_mk, add_zero]
          map_update_smul' := fun y i r c => by
            rw [mixed_update_right, mixed_update_right, ← f.map_update_smul, Prod.smul_mk,
              smul_zero]
          map_eq_zero_of_eq' := fun y i i' h hi =>
            f.map_eq_zero_of_eq (i := e (Sum.inr i)) (j := e (Sum.inr i')) _
              (by simp [mixed, h]) (by simpa using hi) }
      map_update_add' := fun x i c c' => AlternatingMap.ext fun y => by
        change f _ = f _ + f _
        rw [mixed_update_left, mixed_update_left, mixed_update_left, ← f.map_update_add,
          Prod.mk_add_mk, add_zero]
      map_update_smul' := fun x i r c => AlternatingMap.ext fun y => by
        change f _ = r • f _
        rw [mixed_update_left, mixed_update_left, ← f.map_update_smul, Prod.smul_mk, smul_zero]
      map_eq_zero_of_eq' := fun x i i' h hi => AlternatingMap.ext fun y =>
        f.map_eq_zero_of_eq (i := e (Sum.inl i)) (j := e (Sum.inl i')) _
          (by simp [mixed, h]) (by simpa using hi) }
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem component_apply (e : Fin p ⊕ Fin q ≃ Fin n) (f : (P × Q) [⋀^Fin n]→ₗ[R] M)
    (x : Fin p → P) (y : Fin q → Q) : component e f x y = f (mixed x y ∘ e.symm) := rfl

/-- The standard way to split `n` arguments. -/
def splitEquiv (h : p + q = n) : Fin p ⊕ Fin q ≃ Fin n := finSumFinEquiv.trans (finCongr h)

/-- A form all of whose components vanish is zero. -/
theorem eq_zero_of_component {f : (P × Q) [⋀^Fin n]→ₗ[R] M}
    (h : ∀ p q (hpq : p + q = n), component (splitEquiv hpq) f = 0) : f = 0 := by
  ext v
  have hv : v = (fun i => ((v i).1, 0)) + fun i => (0, (v i).2) := by
    funext i; simp
  rw [hv]
  refine (f.toMultilinearMap.map_add_univ _ _).trans (Finset.sum_eq_zero fun s _ => ?_)
  -- enumerate `s` and its complement
  have hc : s.card + sᶜ.card = n := by rw [Finset.card_add_card_compl, Fintype.card_fin]
  let e : Fin s.card ⊕ Fin sᶜ.card ≃ Fin n :=
    (Equiv.sumCongr (s.equivFin).symm ((sᶜ).equivFin).symm).trans
      ((Equiv.sumCongr (Equiv.refl _) (Equiv.subtypeEquivRight fun i => Finset.mem_compl)).trans
        (Equiv.sumCompl fun i => i ∈ s))
  have hl : ∀ i, e (Sum.inl i) = ((s.equivFin).symm i : Fin n) := fun _ => rfl
  have hr : ∀ i, e (Sum.inr i) = (((sᶜ).equivFin).symm i : Fin n) := fun _ => rfl
  have hw : s.piecewise (fun i => ((v i).1, 0)) (fun i => (0, (v i).2)) =
      mixed (fun i => (v (e (Sum.inl i))).1) (fun i => (v (e (Sum.inr i))).2) ∘ e.symm := by
    funext k
    obtain ⟨k, rfl⟩ := e.surjective k
    rcases k with k | k
    · have : e (Sum.inl k) ∈ s := by rw [hl]; exact ((s.equivFin).symm k).2
      simp [mixed, this]
    · have : e (Sum.inr k) ∉ s := by
        rw [hr]; exact Finset.mem_compl.mp (((sᶜ).equivFin).symm k).2
      simp [mixed, this]
  change f _ = 0
  rw [hw]
  have hp := f.map_perm (mixed (fun i => (v (e (Sum.inl i))).1) (fun i => (v (e (Sum.inr i))).2) ∘
    (splitEquiv hc).symm) (e.symm.trans (splitEquiv hc))
  have h₀ := DFunLike.congr_fun (DFunLike.congr_fun (h _ _ hc) fun i => (v (e (Sum.inl i))).1)
    fun i => (v (e (Sum.inr i))).2
  rw [component_apply] at h₀
  rw [h₀] at hp
  refine Eq.trans (congrArg f (funext fun i => ?_)) (hp.trans (smul_zero _))
  simp

/-- The exterior product of the universal forms of degree `p` on `P` and `q` on `Q`, with the linear
map given by `g` applied. -/
noncomputable def wedge (g : P [⋀^Fin p]→ₗ[R] (Q [⋀^Fin q]→ₗ[R] M)) :
    (P × Q) [⋀^Fin p ⊕ Fin q]→ₗ[R] M :=
  (TensorProduct.lift (exteriorPower.alternatingMapLinearEquiv
    ((exteriorPower.alternatingMapLinearEquiv (R := R) (M := Q) (N := M) (n := q)).toLinearMap
      |>.compAlternatingMap g))).compAlternatingMap
    (((exteriorPower.ιMulti R p).compLinearMap (LinearMap.fst R P Q)).domCoprod
      ((exteriorPower.ιMulti R q).compLinearMap (LinearMap.snd R P Q)))

/-- The value of one shuffle. -/
theorem lift_tmul (g : P [⋀^Fin p]→ₗ[R] (Q [⋀^Fin q]→ₗ[R] M)) (x : Fin p → P) (y : Fin q → Q) :
    TensorProduct.lift (exteriorPower.alternatingMapLinearEquiv
      ((exteriorPower.alternatingMapLinearEquiv (R := R) (M := Q) (N := M) (n := q)).toLinearMap
        |>.compAlternatingMap g)) (TensorProduct.tmul R (exteriorPower.ιMulti R p x)
          (exteriorPower.ιMulti R q y)) = g x y := by
  rw [TensorProduct.lift.tmul, exteriorPower.alternatingMapLinearEquiv_apply_ιMulti]
  exact exteriorPower.alternatingMapLinearEquiv_apply_ιMulti _ _

theorem wedge_apply (g : P [⋀^Fin p]→ₗ[R] (Q [⋀^Fin q]→ₗ[R] M)) (v : Fin p ⊕ Fin q → P × Q) :
    ∃ F : Perm.ModSumCongr (Fin p) (Fin q) → M, wedge g v = ∑ s, F s ∧
      ∀ σ : Perm (Fin p ⊕ Fin q), F (Quotient.mk'' σ) =
        sign σ • g (fun i => (v (σ (Sum.inl i))).1) fun i => (v (σ (Sum.inr i))).2 := by
  refine ⟨fun s => TensorProduct.lift (exteriorPower.alternatingMapLinearEquiv
    ((exteriorPower.alternatingMapLinearEquiv (R := R) (M := Q) (N := M) (n := q)).toLinearMap
      |>.compAlternatingMap g)) (AlternatingMap.domCoprod.summand
        ((exteriorPower.ιMulti R p).compLinearMap (LinearMap.fst R P Q))
        ((exteriorPower.ιMulti R q).compLinearMap (LinearMap.snd R P Q)) s v), ?_, fun σ => ?_⟩
  · rw [wedge, LinearMap.compAlternatingMap_apply, AlternatingMap.domCoprod_apply,
      MultilinearMap.sum_apply, map_sum]
  · dsimp only
    rw [AlternatingMap.domCoprod.summand_mk'', MultilinearMap.smul_apply]
    have h := lift_tmul g (fun i => (v (σ (Sum.inl i))).1) fun i => (v (σ (Sum.inr i))).2
    rcases Int.units_eq_one_or (sign σ) with hs | hs
    · rw [hs, one_smul, one_smul]; exact h
    · rw [hs, Units.neg_smul, one_smul, ← h, ← map_neg]
      refine congrArg _ ?_
      exact neg_one_smul ℤ (M := TensorProduct R (⋀[R]^p P) (⋀[R]^q Q)) _

/-- The wedge of `g` has component `g`. -/
theorem wedge_mixed (g : P [⋀^Fin p]→ₗ[R] (Q [⋀^Fin q]→ₗ[R] M)) (x : Fin p → P) (y : Fin q → Q) :
    wedge g (mixed x y) = g x y := by
  obtain ⟨F, hF, hσ⟩ := wedge_apply g (mixed x y)
  let o : Perm.ModSumCongr (Fin p) (Fin q) := Quotient.mk'' 1
  have key : ∀ s, s ≠ o → F s = 0 := ?_
  · refine hF.trans ((Fintype.sum_eq_single o key).trans ((hσ 1).trans ?_))
    rw [sign_one, one_smul]; rfl
  · intro s hs
    induction s using Quotient.inductionOn' with | h σ => ?_
    rw [hσ]
    by_cases h : ∀ i, ∃ i', σ (Sum.inl i) = Sum.inl i'
    · refine absurd (Quotient.sound' ?_) hs
      rw [QuotientGroup.leftRel_apply, mul_one, inv_mem_iff]
      exact mem_sumCongrHom_range_of_perm_mapsTo_inl (by
        rintro _ ⟨i, rfl⟩
        obtain ⟨i', hi⟩ := h i
        exact ⟨i', hi.symm⟩)
    · push_neg at h
      obtain ⟨i, hi⟩ := h
      rcases hs' : σ (Sum.inl i) with k | k
      · exact absurd hs' (hi k)
      · rw [g.map_coord_zero i (by rw [hs']; rfl), AlternatingMap.zero_apply, smul_zero]

/-- The wedge of `g` has no other component. -/
theorem wedge_mixed_eq_zero (g : P [⋀^Fin p]→ₗ[R] (Q [⋀^Fin q]→ₗ[R] M)) {p' q' : ℕ}
    (hp : p' ≠ p) (e : Fin p ⊕ Fin q ≃ Fin p' ⊕ Fin q') (x : Fin p' → P) (y : Fin q' → Q) :
    wedge g (mixed x y ∘ e) = 0 := by
  obtain ⟨F, hF, hσ⟩ := wedge_apply g (mixed x y ∘ e)
  rw [hF]
  refine Finset.sum_eq_zero fun s _ => ?_
  induction s using Quotient.inductionOn' with | h σ => ?_
  rw [hσ]
  by_cases h : ∀ i, ∃ i', e (σ (Sum.inl i)) = Sum.inl i'
  · by_cases h' : ∀ i, ∃ i', e (σ (Sum.inr i)) = Sum.inr i'
    · exfalso
      choose a ha using h
      choose c hc using h'
      have h₁ : p ≤ p' := by
        simpa using Fintype.card_le_of_injective a fun i k hik => by
          have := (ha i).trans ((congrArg Sum.inl hik).trans (ha k).symm)
          simpa using this
      have h₂ : q ≤ q' := by
        simpa using Fintype.card_le_of_injective c fun i k hik => by
          have := (hc i).trans ((congrArg Sum.inr hik).trans (hc k).symm)
          simpa using this
      have h₃ := Fintype.card_congr e
      simp only [Fintype.card_sum, Fintype.card_fin] at h₃
      omega
    · push_neg at h'
      obtain ⟨i, hi⟩ := h'
      rcases hs' : e (σ (Sum.inr i)) with k | k
      · rw [AlternatingMap.map_coord_zero _ i (by rw [comp_apply, hs']; rfl), smul_zero]
      · exact absurd hs' (hi k)
  · push_neg at h
    obtain ⟨i, hi⟩ := h
    rcases hs' : e (σ (Sum.inl i)) with k | k
    · exact absurd hs' (hi k)
    · rw [g.map_coord_zero i (by rw [comp_apply, hs']; rfl), AlternatingMap.zero_apply, smul_zero]

variable (R P Q M n) in
/-- All components of a form on `P × Q`. -/
def components : ((P × Q) [⋀^Fin n]→ₗ[R] M) →ₗ[R]
    ((a : Finset.antidiagonal n) → P [⋀^Fin a.1.1]→ₗ[R] (Q [⋀^Fin a.1.2]→ₗ[R] M)) :=
  LinearMap.pi fun a => component (splitEquiv (Finset.mem_antidiagonal.mp a.2))

theorem components_bijective : Bijective (components R P Q M n) := by
  constructor
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    exact fun f hf => eq_zero_of_component fun p q hpq =>
      congrFun hf ⟨(p, q), Finset.mem_antidiagonal.mpr hpq⟩
  · intro g
    refine ⟨∑ a, (wedge (g a)).domDomCongr (splitEquiv (Finset.mem_antidiagonal.mp a.2)),
      funext fun a => ?_⟩
    rw [map_sum, Finset.sum_apply, Finset.sum_eq_single a]
    · ext x y
      change wedge (g a) ((mixed x y ∘ _) ∘ _) = _
      rw [comp_assoc, Equiv.symm_comp_self, comp_id, wedge_mixed]
    · intro c _ hc
      ext x y
      refine wedge_mixed_eq_zero (g c) (fun h => hc (Subtype.ext ?_))
        ((splitEquiv (Finset.mem_antidiagonal.mp c.2)).trans
          (splitEquiv (Finset.mem_antidiagonal.mp a.2)).symm) x y
      exact (Finset.HasAntidiagonal.antidiagonal_congr a.2 c.2).mpr h |>.symm
    · simp

variable (R P Q M n) in
/-- **Alternating forms on a product.** -/
noncomputable def kunnethEquiv : ((P × Q) [⋀^Fin n]→ₗ[R] M) ≃ₗ[R]
    ((a : Finset.antidiagonal n) → P [⋀^Fin a.1.1]→ₗ[R] (Q [⋀^Fin a.1.2]→ₗ[R] M)) :=
  LinearEquiv.ofBijective _ components_bijective

end LieCohomology
