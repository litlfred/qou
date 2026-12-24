import MathlibExt.RelativeCycles

/-!
# Change of coefficients in relative homology

Let `f : k₀ → k` be a homomorphism of commutative rings, `Y` an affine simplicial set and `A` a sieve
on it. Applying `f` to coefficients gives an additive, `f`-semilinear map
`H_i(C/C^A; k₀) → H_i(C/C^A; k)` (`cbH`), compatible with enlarging `A` (`relH_cbH`).

**Theorem** (`span_range_cbH`). If `H_i(C/C^A; k₀) = 0` for all `i < N`, then `H_N(C/C^A; k)` is spanned
over `k` by the image of `H_N(C/C^A; k₀)`.

**Why.** This is the part of the universal coefficient theorem that needs no `Tor`, and it holds for any
base ring because the chains are free on simplices. Since the relative homology over `k₀` vanishes
below `N`, one can choose, simplex by simplex and degree by degree, a relative cycle `z σ` over `k₀` for
each `N`-simplex `σ` such that every relative cycle `y` equals `Σ y(σ) z σ` modulo `C^A`
(`exists_cycle_basis`). The choice involves only `k₀`, and the identity persists after applying `f`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CoefficientChange

open CategoryTheory Finsupp MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains MathlibExt.TripleChains
  MathlibExt.RelativeMayerVietoris MathlibExt.RelativeCycles

universe u

variable {k₀ k : Type u} [CommRing k₀] [CommRing k] (f : k₀ →+* k) {Y : AffineSimplicial.{u}}

/-- Apply `f` to the coefficients of a chain. -/
def cb (n : ℕ) : SC Y k₀ n →ₛₗ[f] SC Y k n where
  toFun := mapRange f (map_zero f)
  map_add' := mapRange_add (map_add f)
  map_smul' r y := by ext σ; simp

theorem cb_single {n : ℕ} (σ : Y.S n) (r : k₀) : cb f n (single σ r) = single σ (f r) :=
  mapRange_single (hf := map_zero f)

/-- Change of coefficients commutes with the boundary. -/
theorem sbd_cb (n : ℕ) (y : SC Y k₀ (n + 1)) : sbd n (cb f (n + 1) y) = cb f n (sbd n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add y z hy hz => simp only [map_add, hy, hz]
  | single σ r =>
    have h1 : single σ r = r • single σ (1 : k₀) := by simp
    have h2 : single σ (f r) = f r • single σ (1 : k) := by simp
    rw [cb_single, h1, h2, map_smul, map_smul, LinearMap.map_smulₛₗ, sbd_single, sbd_single, map_sum]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [LinearMap.map_smulₛₗ, cb_single, map_pow, map_neg, map_one]

theorem cb_mem {A : Sieve Y} {n : ℕ} {y : SC Y k₀ n} (hy : y ∈ onSet A n) :
    cb f n y ∈ onSet (k := k) A n :=
  (mem_supported k _).2 fun _ hσ => (mem_supported k₀ _).1 hy (support_mapRange (hf := map_zero f) hσ)

theorem cb_mem_relCycles {A : Sieve Y} : ∀ {i : ℕ} {y : SC Y k₀ i},
    y ∈ relCycles (onSetCpx k₀ A) i → cb f i y ∈ relCycles (onSetCpx k A) i
  | 0, _, _ => Submodule.mem_top
  | j + 1, y, hy => by
    change sbd j (cb f (j + 1) y) ∈ onSet A j
    rw [sbd_cb]
    exact cb_mem f hy

/-- Change of coefficients on relative cycles. -/
def cbCyc (A : Sieve Y) (i : ℕ) : relCycles (onSetCpx k₀ A) i →ₛₗ[f] relCycles (onSetCpx k A) i where
  toFun y := ⟨cb f i y, cb_mem_relCycles f y.2⟩
  map_add' _ _ := Subtype.ext (map_add _ _ _)
  map_smul' _ _ := Subtype.ext (LinearMap.map_smulₛₗ _ _ _)

theorem cls_cbCyc_eq_zero {A : Sieve Y} {i : ℕ} {y : relCycles (onSetCpx k₀ A) i}
    (hy : cls (onSetCpx k₀ A) i y = 0) : cls (onSetCpx k A) i (cbCyc f A i y) = 0 := by
  obtain ⟨w, hw⟩ := (cls_eq_zero_iff _ y).1 hy
  refine (cls_eq_zero_iff _ _).2 ⟨cb f (i + 1) w, ?_⟩
  change cb f i y - sbd i (cb f (i + 1) w) ∈ onSet A i
  rw [sbd_cb, ← map_sub]
  exact cb_mem f hw

/-- **Change of coefficients in relative homology.** -/
def cbH (A : Sieve Y) (i : ℕ) : (relCpx (onSetCpx k₀ A) (topCpx k₀ Y)).homology i →ₛₗ[f]
    (relCpx (onSetCpx k A) (topCpx k Y)).homology i :=
  ((LinearMap.ker (cls (onSetCpx k₀ A) i)).liftQ
    ((cls (onSetCpx k A) i).comp (cbCyc f A i)) fun _ hy => cls_cbCyc_eq_zero f hy).comp
      ((cls (onSetCpx k₀ A) i).quotKerEquivOfSurjective (cls_surjective _ i)).symm.toLinearMap

theorem cbH_cls (A : Sieve Y) {i : ℕ} (y : relCycles (onSetCpx k₀ A) i) :
    cbH f A i (cls (onSetCpx k₀ A) i y) = cls (onSetCpx k A) i (cbCyc f A i y) := by
  have : ((cls (onSetCpx k₀ A) i).quotKerEquivOfSurjective (cls_surjective _ i)).symm
      (cls (onSetCpx k₀ A) i y) = Submodule.Quotient.mk y :=
    (LinearEquiv.symm_apply_eq _).2 rfl
  rw [cbH, LinearMap.comp_apply, LinearEquiv.coe_coe, this]
  rfl

/-- Change of coefficients commutes with enlarging the sieve. -/
theorem relH_cbH {A B : Sieve Y} (h₀ : Le (onSetCpx k₀ A) (onSetCpx k₀ B))
    (h : Le (onSetCpx k A) (onSetCpx k B)) (i : ℕ)
    (α : (relCpx (onSetCpx k₀ A) (topCpx k₀ Y)).homology i) :
    relH h (le_refl' (topCpx k Y)) i (cbH f A i α) =
      cbH f B i (relH h₀ (le_refl' (topCpx k₀ Y)) i α) := by
  obtain ⟨y, rfl⟩ := cls_surjective _ i α
  rw [cbH_cls, relH_cls, relH_cls, cbH_cls]
  rfl

/-- Extend a function on simplices linearly, after a change of coefficients. -/
def lin {n m : ℕ} (z : Y.S n → SC Y k₀ m) : SC Y k n →ₗ[k] SC Y k m :=
  linearCombination k fun σ => cb f m (z σ)

theorem lin_single {n m : ℕ} (z : Y.S n → SC Y k₀ m) (σ : Y.S n) :
    lin f z (single σ (1 : k)) = cb f m (z σ) := by
  simp [lin]

theorem lin_mem {A : Sieve Y} {n m : ℕ} {z : Y.S n → SC Y k₀ m}
    (hz : ∀ σ, A.P σ → z σ ∈ onSet A m) {y : SC Y k n} (hy : y ∈ onSet A n) :
    lin f z y ∈ onSet (k := k) A m :=
  map_mem_Csm _ (fun σ hσ => by rw [lin_single]; exact cb_mem f (hz σ hσ)) hy

theorem cb_id {n : ℕ} (y : SC Y k₀ n) : cb (RingHom.id k₀) n y = y := by
  ext σ; rfl

theorem sbd_lin {n m : ℕ} (z : Y.S n → SC Y k₀ (m + 1)) (y : SC Y k n) :
    sbd m (lin f z y) = lin f (fun σ => sbd m (z σ)) y := by
  have : (sbd m).comp (lin f z) = lin f fun σ => sbd m (z σ) :=
    Finsupp.lhom_ext' fun σ => LinearMap.ext_ring (by
      simp only [LinearMap.comp_apply, lsingle_apply, lin_single, sbd_cb])
  exact LinearMap.congr_fun this y

/-- `Σ y(σ) (z σ - z' σ)` lies in `C^A` if each `z σ - z' σ` does. -/
theorem lin_sub_mem {A : Sieve Y} {n m : ℕ} {z z' : Y.S n → SC Y k₀ m}
    (h : ∀ σ, z σ - z' σ ∈ onSet A m) (y : SC Y k n) :
    lin f z y - lin f z' y ∈ onSet (k := k) A m := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add y y' hy hy' =>
    rw [map_add, map_add, add_sub_add_comm]
    exact Submodule.add_mem _ hy hy'
  | single σ r =>
    rw [show single σ r = r • single σ (1 : k) by simp, map_smul, map_smul, ← smul_sub, lin_single,
      lin_single, ← map_sub]
    exact Submodule.smul_mem _ _ (cb_mem f (h σ))

variable (k₀) in
/-- **Relative cycles have a basis-like description over any extension of the base.** If the relative
homology over `k₀` vanishes below degree `N`, there are relative cycles `z σ` over `k₀`, one for each
`N`-simplex, such that `y = Σ y(σ) z σ` modulo `C^A` for every relative cycle `y` over every
`k₀`-algebra. -/
theorem exists_cycle_basis (A : Sieve Y) : ∀ N : ℕ,
    (∀ i < N, ∀ α : (relCpx (onSetCpx k₀ A) (topCpx k₀ Y)).homology i, α = 0) →
    ∃ z : Y.S N → SC Y k₀ N, (∀ σ, A.P σ → z σ ∈ onSet A N) ∧
      (∀ σ, z σ ∈ relCycles (onSetCpx k₀ A) N) ∧
      ∀ (k : Type u) [CommRing k] (f : k₀ →+* k), ∀ y ∈ relCycles (onSetCpx k A) N,
        y - lin f z y ∈ onSet A N
  | 0, _ => ⟨fun σ => single σ 1, fun _ h => single_mem_supported k₀ _ h,
      fun _ => Submodule.mem_top, fun k _ f y _ => by
        have : lin f (fun σ : Y.S 0 => single σ (1 : k₀)) = LinearMap.id :=
          Finsupp.lhom_ext' fun σ => LinearMap.ext_ring (by
            simp only [LinearMap.comp_apply, lsingle_apply, lin_single, cb_single, map_one]
            rfl)
        rw [this, LinearMap.id_apply, sub_self]
        exact Submodule.zero_mem _⟩
  | N + 1, hz => by
    obtain ⟨z, hzA, hzc, hzy⟩ := exists_cycle_basis A N fun i hi => hz i (hi.trans N.lt_succ_self)
    have hw : ∀ σ : Y.S N, ∃ w : SC Y k₀ (N + 1), z σ - sbd N w ∈ onSet A N ∧
        (A.P σ → w ∈ onSet A (N + 1)) := fun σ => by
      by_cases hσ : A.P σ
      · exact ⟨0, by rw [map_zero, sub_zero]; exact hzA σ hσ, fun _ => Submodule.zero_mem _⟩
      · obtain ⟨w, hw⟩ := (cls_eq_zero_iff _ ⟨z σ, hzc σ⟩).1 (hz N N.lt_succ_self _)
        exact ⟨w, hw, fun h => absurd h hσ⟩
    choose w hw hwA using hw
    have hform : ∀ (k : Type u) [CommRing k] (f : k₀ →+* k) (y : SC Y k (N + 1)),
        lin f (fun σ => single σ 1 - lin (RingHom.id k₀) w (sbd N (single σ 1))) y =
          y - lin f w (sbd N y) := fun k _ f y => by
      have : lin f (fun σ => single σ 1 - lin (RingHom.id k₀) w (sbd N (single σ 1))) =
          LinearMap.id - (lin f w).comp (sbd N) :=
        Finsupp.lhom_ext' fun σ => LinearMap.ext_ring (by
          simp only [LinearMap.comp_apply, lsingle_apply, lin_single, map_sub, cb_single, map_one,
            LinearMap.sub_apply, LinearMap.id_apply, sbd_single, map_sum, map_smul,
            LinearMap.map_smulₛₗ, cb_id, map_pow, map_neg])
      exact LinearMap.congr_fun this y
    refine ⟨fun σ => single σ 1 - lin (RingHom.id k₀) w (sbd N (single σ 1)), fun σ hσ => ?_,
      fun σ => ?_, fun k _ f y hy => ?_⟩
    · have hs : single σ (1 : k₀) ∈ onSet A (N + 1) := single_mem_supported k₀ _ hσ
      exact Submodule.sub_mem _ hs (lin_mem _ hwA (sbd_mem_onSet A N _ hs))
    · change sbd N _ ∈ onSet A N
      rw [map_sub, sbd_lin]
      have h1 := hzy k₀ (RingHom.id k₀) _ (sbd_mem_relCycles (onSetCpx k₀ A) N (single σ 1))
      have h2 := lin_sub_mem (RingHom.id k₀) hw (sbd N (single σ (1 : k₀)))
      have := Submodule.add_mem _ h1 h2
      rwa [sub_add_sub_cancel] at this
    · rw [hform, sub_sub_cancel]
      exact lin_mem f hwA hy

/-- **Change of coefficients spans the lowest degree.** If the relative homology over `k₀` vanishes
below degree `N`, its image spans the relative homology of degree `N` over `k`. -/
theorem span_range_cbH (A : Sieve Y) {N : ℕ}
    (hz : ∀ i < N, ∀ α : (relCpx (onSetCpx k₀ A) (topCpx k₀ Y)).homology i, α = 0) :
    Submodule.span k (Set.range (cbH f A N)) = ⊤ := by
  obtain ⟨z, -, hzc, hzy⟩ := exists_cycle_basis k₀ A N hz
  refine eq_top_iff.2 fun α _ => ?_
  obtain ⟨y, rfl⟩ := cls_surjective _ N α
  let y' : relCycles (onSetCpx k A) N :=
    linearCombination k (fun σ => cbCyc f A N ⟨z σ, hzc σ⟩) (y : SC Y k N)
  have hy' : (y' : SC Y k N) = lin f z y := by
    change (relCycles (onSetCpx k A) N).subtype (linearCombination k _ _) = _
    rw [Finsupp.apply_linearCombination]
    rfl
  have h : cls (onSetCpx k A) N y = cls (onSetCpx k A) N y' := by
    rw [← sub_eq_zero, ← map_sub]
    refine cls_eq_zero_of_mem _ _ ?_
    change (y : SC Y k N) - y' ∈ onSet A N
    rw [hy']
    exact hzy k f y y.2
  rw [h, Finsupp.apply_linearCombination, linearCombination_apply]
  refine Submodule.sum_mem _ fun σ _ => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
  exact ⟨cls (onSetCpx k₀ A) N ⟨z σ, hzc σ⟩, cbH_cls f A _⟩

end MathlibExt.CoefficientChange

end
