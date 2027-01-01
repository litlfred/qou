import BraidKnotOctonion.VacuumRingArray
import CompactQuantumMetrics.OqSLVacuumStrand
import MathlibExt.BilinearFormScale
import Mathlib.RingTheory.Flat.Basic

-- Lean v4.35 port: unfold at default transparency, as `CompactQuantumMetrics.OqSL` does.
set_option backward.isDefEq.respectTransparency false

/-!
# The Hopf algebra of `V` over the vacuum ring becomes quantum `SL₂` once `q` is added

`K` is the vacuum ring, with `δ`, and `A = K[x]/(x² - δ x + 1)` the aether ring, with `q = x`. `vacuumHopf v hv` is the Hopf
algebra over `K` that preserves the form of `V`. Here `δ + 2` and `δ² - 4` are units.

* `vacuumIso`: **this Hopf algebra is `VacuumSL`, the elements of `O_q(SL_2)` that the involution fixes.**
* `vacuumHopf_baseChange`: **adding `q` to it gives `O_q(SL_2)`**, as bialgebras.
* `vacuum_ring_quantum_sl_every_item`: the form of `O_q(SL_n)` over `K`, its strand, volume form and hook, and the case of `V`,
  in one statement.
-/

set_option autoImplicit false

open TensorProduct

namespace BraidKnotOctonion.VacuumRingStrand

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt
open QOU.AlgebraicSubstrate.OqMat MathlibExt.QuadraticDescent MathlibExt.TensorBialgebra MathlibExt.BilinearFormHopf

universe u

variable {K : Type u} [CommRing K] {δ t v : K} (ht : (δ ^ 2 - 4) * t = 1) (hv : (δ + 2) * v = 1)

/-- `V` is the strand of two letters over the vacuum ring, by `x ↦ (x̄, x)`. -/
def strandV : AetherExt K δ ≃ₗ[K] strandFix (aetherQuad δ t ht) 2 where
  toFun x := ⟨![deck K δ x, x], (mem_strandFix _).mpr fun i => by
    fin_cases i
    · rfl
    · exact deck_deck x⟩
  map_add' x y := Subtype.ext (funext fun i => by
    fin_cases i
    · exact map_add (deck K δ) x y
    · rfl)
  map_smul' k x := Subtype.ext (funext fun i => by
    fin_cases i
    · change deck K δ (k • x) = k • deck K δ x
      ext
      · simp [deck]; ring
      · simp [deck]
    · rfl)
  invFun v := v.1 1
  left_inv _ := rfl
  right_inv v := Subtype.ext (funext fun i => by
    fin_cases i
    · exact (mem_strandFix _).mp v.2 0
    · rfl)

/-- `O_q(SL_2)` over the aether ring. -/
abbrev SLA := OqSL (AetherExt K δ) (aetherQuad δ t ht).q 2

/-- Its form over the vacuum ring. -/
abbrev SLK := VacuumSL (aetherQuad δ t ht) 2

/-- The inclusion. -/
noncomputable abbrev valK : SLK ht →ₐ[K] SLA ht := (vacuumDatum (aetherQuad δ t ht) 2).form.val

/-- The `k`-th coordinate of an element of `A² ⊗ O_q(SL_2)`. -/
noncomputable def coord (k : Fin 2) : (Fin 2 → AetherExt K δ) ⊗[AetherExt K δ] SLA ht →ₗ[AetherExt K δ] SLA ht :=
  coef (LinearMap.proj k)

/-- The two values that define an array are the two coordinates on the strand. -/
theorem ev_coord (s : AetherExt K δ ⊗[K] SLK ht) :
    ev (qiRoot δ) ((valK ht).toLinearMap.lTensor _ s) = coord ht 0
      (tens (A := AetherExt K δ) (strandFix (aetherQuad δ t ht) 2).subtype (vacuumDatum (aetherQuad δ t ht) 2).incl
        ((strandV ht).toLinearMap.rTensor _ s)) ∧
    ev (qRoot δ) ((valK ht).toLinearMap.lTensor _ s) = coord ht 1
      (tens (A := AetherExt K δ) (strandFix (aetherQuad δ t ht) 2).subtype (vacuumDatum (aetherQuad δ t ht) 2).incl
        ((strandV ht).toLinearMap.rTensor _ s)) := by
  induction s using TensorProduct.inductionOn with
  | tmul x h =>
    have h1 : ∀ p : AetherExt K δ, ev p (x ⊗ₜ[K] (h : SLA ht)) =
        (ofBase K δ x.fst + p * ofBase K δ x.snd) • (h : SLA ht) := fun p => by
      rw [ev_eq, coef_tmul, coef_tmul, add_smul, mul_smul]
      exact congrArg₂ (fun a b => a + p • b) (algebraMap_smul (AetherExt K δ) x.fst (h : SLA ht)).symm
        (algebraMap_smul (AetherExt K δ) x.snd (h : SLA ht)).symm
    constructor
    · refine (h1 _).trans (Eq.trans ?_ (coef_tmul _ _ _).symm)
      congr 1
      change _ = deck K δ x
      ext
      · simp [ofBase, qiRoot, deck]
      · simp [ofBase, qiRoot, deck]
    · refine (h1 _).trans (Eq.trans ?_ (coef_tmul _ _ _).symm)
      congr 1
      change _ = x
      ext <;> simp [ofBase, qRoot]
  | add s t hs ht' =>
    simp only [map_add]
    rw [← hs.1, ← hs.2, ← ht'.1, ← ht'.2]
    simp only [ev_eq, map_add, smul_add]
    constructor <;> abel

/-- The coaction of `O_q(SL_2)` on `A²`, in coordinates. -/
theorem coord_strandρ (k : Fin 2) (v : Fin 2 → AetherExt K δ) : coord ht k (strandρ _ (aetherQuad δ t ht).q 2 v) =
    v 0 • slx _ _ 2 k 0 + v 1 • slx _ _ 2 k 1 := by
  have hb : v = ∑ j, v j • Pi.basisFun (AetherExt K δ) (Fin 2) j := ((Pi.basisFun _ (Fin 2)).sum_repr v).symm
  have h1 : ∀ j, coord ht k (strandρ _ (aetherQuad δ t ht).q 2 (Pi.basisFun (AetherExt K δ) (Fin 2) j)) =
      slx _ _ 2 k j := fun j => by
    rw [strandρ_basis, map_sum, Finset.sum_eq_single k]
    · refine (coef_tmul _ _ _).trans ?_
      simp [Pi.basisFun_apply]
    · intro i _ hi
      refine (coef_tmul _ _ _).trans ?_
      simp [Pi.basisFun_apply, hi.symm]
    · exact fun h => absurd (Finset.mem_univ k) h
  conv_lhs => rw [hb]
  rw [map_sum, map_sum, Fin.sum_univ_two, map_smul, map_smul, map_smul, map_smul, h1, h1]

/-- **`V` is a comodule of the form of `O_q(SL_2)` over `K`**, with the generators as its array. -/
theorem exists_coaction_V : ∃ M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] SLK ht,
    IsArray (push (valK ht) M) (slx (AetherExt K δ) (aetherQuad δ t ht).q 2) ∧
      push (Bialgebra.comulAlgHom K (SLK ht)) M = compose M M ∧
      push (Bialgebra.counitAlgHom K (SLK ht)) M = scalar K LinearMap.id := by
  obtain ⟨ψ, h1, h2, h3⟩ := exists_strand_coaction (aetherQuad δ t ht) 2
  have hg : ∀ s : strandFix (aetherQuad δ t ht) 2 ⊗[K] SLK ht,
      (strandV ht).toLinearMap.rTensor _ ((strandV ht).symm.toLinearMap.rTensor _ s) = s := fun s => by
    rw [← LinearMap.rTensor_comp_apply, LinearEquiv.comp_symm, LinearMap.rTensor_id, LinearMap.id_apply]
  refine ⟨(strandV ht).symm.toLinearMap.rTensor _ ∘ₗ ψ ∘ₗ (strandV ht).toLinearMap, fun x => ?_, ?_, ?_⟩
  · have h4 := ev_coord ht ((strandV ht).symm.toLinearMap.rTensor _ (ψ (strandV ht x)))
    rw [hg, h1, coord_strandρ, coord_strandρ] at h4
    exact h4
  · refine LinearMap.ext fun x => ?_
    have h4 := congrArg ((strandV ht).symm.toLinearMap.rTensor _) (h2 (strandV ht x))
    refine Eq.trans ?_ (h4.symm.trans ?_)
    · exact lTensor_rTensor_comm _ _ _
    · generalize hs : ψ (strandV ht x) = s
      change _ = TensorProduct.assoc K _ _ _ (LinearMap.rTensor _ _ ((strandV ht).symm.toLinearMap.rTensor _ (ψ (strandV ht x))))
      rw [hs]
      clear hs h4
      induction s using TensorProduct.inductionOn with
      | add s t hs ht' => simp only [map_add, hs, ht']
      | tmul y h =>
        rw [LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul]
        change _ = TensorProduct.assoc K _ _ _
          (((strandV ht).symm.toLinearMap.rTensor _ (ψ (strandV ht ((strandV ht).symm y)))) ⊗ₜ[K] h)
        rw [LinearEquiv.apply_symm_apply]
        generalize ψ y = r
        induction r using TensorProduct.inductionOn with
        | add s t hs ht' => simp only [map_add, add_tmul, hs, ht']
        | tmul a b => rfl
  · refine LinearMap.ext fun x => (TensorProduct.rid K (AetherExt K δ)).injective ?_
    have h4 := congrArg (strandV ht).symm (h3 (strandV ht x))
    rw [LinearEquiv.symm_apply_apply] at h4
    refine Eq.trans ?_ (h4.trans ((TensorProduct.rid_tmul x (1 : K)).trans (one_smul K x)).symm)
    change TensorProduct.rid K _ (LinearMap.lTensor _ _ ((strandV ht).symm.toLinearMap.rTensor _ (ψ (strandV ht x)))) = _
    generalize ψ (strandV ht x) = s
    induction s using TensorProduct.inductionOn with
    | add s t hs ht' => simp only [map_add, hs, ht']
    | tmul y h =>
      rw [LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, LinearMap.lTensor_tmul, TensorProduct.rid_tmul,
        TensorProduct.rid_tmul, map_smul (strandV ht).symm]
      rfl

/-- The generators of `O_q(SL_2)` satisfy the standard relations. -/
theorem std_slx : Std (aetherQuad δ t ht).q (slx (AetherExt K δ) (aetherQuad δ t ht).q 2) :=
  (std_iff _).mpr ⟨isFRT_slx, det_slx⟩

/-- **The coaction of the form of `O_q(SL_2)` preserves the form of `V`.** -/
theorem carries_V {M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] SLK ht}
    (hM : IsArray (push (valK ht) M) (slx (AetherExt K δ) (aetherQuad δ t ht).q 2)) :
    Carries (dualForm v hv).tensors (dualForm v hv).tensors M := fun j x => by
  have h1 := carries_of_std hv ht hM (std_slx ht) j x
  rw [hat_push, hat_push, ← lTensor_rTensor_comm] at h1
  exact Module.Flat.lTensor_preserves_injective_linearMap (M := TensorAlgebra K (AetherExt K δ)) (valK ht).toLinearMap
    Subtype.val_injective h1

/-- A `K`-algebra map to `O_q(SL_2)`, extended to `A ⊗`. -/
noncomputable def extend {H : Type u} [Ring H] [Algebra K H] (f : H →ₐ[K] SLA ht) :
    AetherExt K δ ⊗[K] H →ₐ[AetherExt K δ] SLA ht :=
  Algebra.TensorProduct.lift (Algebra.ofId (AetherExt K δ) (SLA ht)) f fun a _ => Algebra.commutes a _

/-- The extension agrees with the map on `1 ⊗ a`. -/
theorem extend_one {H : Type u} [Ring H] [Algebra K H] (f : H →ₐ[K] SLA ht) (a : H) : extend ht f (1 ⊗ₜ[K] a) = f a := by
  refine (Algebra.TensorProduct.lift_tmul (Algebra.ofId (AetherExt K δ) (SLA ht)) f
    (fun a _ => Algebra.commutes a _) (1 : AetherExt K δ) a).trans ?_
  rw [map_one, one_mul]

/-- If a `K`-algebra map from the Hopf algebra of the form to `O_q(SL_2)` has the generators as its array, then
`A ⊗` it is bijective. -/
theorem bijective_of_array {f : (dualForm v hv).Alg →ₐ[K] SLA ht}
    (hf : IsArray (push f (gen (dualForm v hv).tensors)) (slx (AetherExt K δ) (aetherQuad δ t ht).q 2)) :
    Function.Bijective (extend ht f) := by
  let T := (dualForm v hv).tensors
  let Φ : AetherExt K δ ⊗[K] (dualForm v hv).Alg →ₐ[AetherExt K δ] SLA ht :=
    extend ht f
  let ι₂ : (dualForm v hv).Alg →ₐ[K] AetherExt K δ ⊗[K] (dualForm v hv).Alg := Algebra.TensorProduct.includeRight
  have hΦ : (Φ.restrictScalars K).comp ι₂ = f := AlgHom.ext fun a => extend_one ht f a
  obtain ⟨z, hz⟩ := exists_array ht (push ι₂ (gen T))
  have hs := (std_iff z).mp (std_of_carries hv ht hz ((carries_gen T).push ι₂))
  let Ψ : SLA ht →ₐ[AetherExt K δ] AetherExt K δ ⊗[K] (dualForm v hv).Alg :=
    slLift (QOU.AlgebraicSubstrate.OqMat.lift z hs.1) (by
      refine (minor_map _ (x (AetherExt K δ) (aetherQuad δ t ht).q 2) _ _).trans ?_
      simp only [lift_x]
      exact hs.2)
  have hΨ : ∀ i j, Ψ (slx _ _ 2 i j) = z i j := fun i j => (slLift_toSL _ _ _).trans (lift_x _ _ i j)
  have h1 : ∀ i j, Φ (z i j) = slx _ _ 2 i j := by
    have h2 := hz.push Φ
    rw [← push_comp, hΦ] at h2
    exact h2.unique ht hf
  have h3 : Φ.comp Ψ = AlgHom.id _ _ := slHom_ext fun i j => by
    rw [AlgHom.comp_apply, hΨ, h1, AlgHom.id_apply]
  have h4 : Ψ.comp Φ = AlgHom.id _ _ := by
    refine Algebra.TensorProduct.ext (by ext) ?_
    refine algHom_ext T ?_
    have h5 := hf.push Ψ
    simp only [hΨ] at h5
    have h6 := h5.ext ht hz
    rw [← push_comp] at h6
    refine Eq.trans (congrArg (fun g => push g (gen T)) ?_) h6
    exact AlgHom.ext fun a => congrArg Ψ (AlgHom.congr_fun hΦ a)
  exact ⟨fun a b h => by
    rw [← AlgHom.id_apply (R := AetherExt K δ) a, ← AlgHom.id_apply (R := AetherExt K δ) b, ← h4]
    exact congrArg Ψ h, fun b => ⟨Ψ b, AlgHom.congr_fun h3 b⟩⟩

/-- **The Hopf algebra of the form of `V` is the form of `O_q(SL_2)` over the vacuum ring**: there is an isomorphism of
bialgebras over `K` between them. -/
theorem nonempty_vacuumIso : Nonempty ((dualForm v hv).Alg ≃ₐc[K] SLK ht) := by
  obtain ⟨M, hM, hco, hcu⟩ := exists_coaction_V ht
  let T := (dualForm v hv).tensors
  let φ : (dualForm v hv).Alg →ₐ[K] SLK ht := MathlibExt.TensorBialgebra.lift T M (carries_V ht hv hM)
  have hφ : push φ (gen T) = M := push_lift T M _
  let f := (valK ht).comp φ
  have hf : IsArray (push f (gen T)) (slx (AetherExt K δ) (aetherQuad δ t ht).q 2) := by
    rw [push_comp, hφ]; exact hM
  have hb : IsBaseChange (AetherExt K δ) f.toLinearMap :=
    IsBaseChange.of_equiv (LinearEquiv.ofBijective (extend ht f).toLinearMap (bijective_of_array ht hv hf))
      fun a => extend_one ht f a
  have hbij : Function.Bijective φ := by
    constructor
    · intro a b h
      exact injective_of_isBaseChange (aetherQuad δ t ht) hb (congrArg (valK ht) h)
    · intro b
      obtain ⟨a, ha⟩ := mem_range_of_fixed (D := aetherQuad δ t ht) hb
        (σ := (flip (aetherQuad δ t ht) 2).toAddMonoidHom) (flip_smul _) (fun a => (φ a).2) (m := (b : SLA ht)) b.2
      exact ⟨a, Subtype.ext ha⟩
  refine ⟨BialgEquiv.ofBijective (BialgHom.ofAlgHom φ ?_ ?_) hbij⟩
  · refine algHom_ext T ?_
    rw [push_comp, hφ, hcu]
    exact (push_counit T).symm
  · refine algHom_ext T ?_
    rw [push_comp, push_comp, hφ, hco]
    have h1 : Algebra.TensorProduct.map φ φ =
        (Algebra.TensorProduct.map φ (AlgHom.id K _)).comp (Algebra.TensorProduct.map (AlgHom.id K _) φ) :=
      Algebra.TensorProduct.ext' fun _ _ => rfl
    rw [show push (Bialgebra.comulAlgHom K (dualForm v hv).Alg) (gen T) = compose (gen T) (gen T) from push_comul T, h1,
      push_comp, push_map_right, push_map_left, hφ]

/-- The isomorphism. -/
noncomputable def vacuumIso : (dualForm v hv).Alg ≃ₐc[K] SLK ht := (nonempty_vacuumIso ht hv).some

/-- **Adding `q` to the Hopf algebra of the form of `V` gives `O_q(SL_2)`** over the aether ring. -/
theorem vacuumHopf_baseChange :
    Nonempty (AetherExt K δ ⊗[K] (dualForm v hv).Alg ≃ₐc[AetherExt K δ] SLA ht) := by
  let e := vacuumIso ht hv
  let g := Bialgebra.TensorProduct.map (BialgHom.id (AetherExt K δ) (AetherExt K δ)) e.toBialgHom
  have hg : Function.Bijective g := by
    have h := (TensorProduct.congr (LinearEquiv.refl K (AetherExt K δ)) (BialgEquivClass.toBialgEquiv e).toLinearEquiv).bijective
    have h2 : ∀ s, g s = TensorProduct.congr (LinearEquiv.refl K (AetherExt K δ)) (BialgEquivClass.toBialgEquiv e).toLinearEquiv s := fun s => by
      induction s using TensorProduct.inductionOn with
      | tmul a b => rfl
      | add s t hs ht' => rw [map_add, map_add, hs, ht']
    rw [show ⇑g = _ from funext h2]; exact h
  exact ⟨(BialgEquiv.ofBijective g hg).trans (vacuumEquiv (aetherQuad δ t ht) 2)⟩

open MathlibExt.RegularRank QOU.AlgebraicSubstrate MathlibExt.RegularRank in
/-- **Every item of the proposition on the form of `O_q(SL_n)` over the vacuum ring.** `δ² - 4` is a unit, with inverse `t`. -/
theorem vacuum_ring_quantum_sl_every_item :
    -- 1. the involution
    (∀ n : ℕ, (∀ i j, OqMat.flip (aetherQuad δ t ht) n (slx _ _ n i j) = slx _ _ n (Fin.rev i) (Fin.rev j)) ∧
      (∀ a b, OqMat.flip (aetherQuad δ t ht) n (a • b) = deck K δ a • OqMat.flip (aetherQuad δ t ht) n b) ∧
      (∀ b, OqMat.flip (aetherQuad δ t ht) n (OqMat.flip (aetherQuad δ t ht) n b) = b) ∧
      (∀ b, tw (aetherQuad δ t ht) (OqMat.flip (aetherQuad δ t ht) n) (flip_smul _) (Coalgebra.comul (R := AetherExt K δ) b) =
        Coalgebra.comul (R := AetherExt K δ) (OqMat.flip (aetherQuad δ t ht) n b)) ∧
      (∀ b, deck K δ (Coalgebra.counit (R := AetherExt K δ) b) =
        Coalgebra.counit (R := AetherExt K δ) (OqMat.flip (aetherQuad δ t ht) n b)) ∧
      ∀ b, OqMat.flip (aetherQuad δ t ht) n (HopfAlgebra.antipode (AetherExt K δ) b) =
        HopfAlgebra.antipode (AetherExt K δ) (OqMat.flip (aetherQuad δ t ht) n b)) ∧
    -- 2. the fixed elements are a form over `K`
    (∀ n : ℕ, (∀ b, b ∈ (vacuumDatum (aetherQuad δ t ht) n).form ↔ OqMat.flip (aetherQuad δ t ht) n b = b) ∧
      ∃ e : AetherExt K δ ⊗[K] VacuumSL (aetherQuad δ t ht) n ≃ₐc[AetherExt K δ] OqSL (AetherExt K δ) (aetherQuad δ t ht).q n,
        ∀ a (x : VacuumSL (aetherQuad δ t ht) n), e (a ⊗ₜ x) = a • (x : OqSL (AetherExt K δ) (aetherQuad δ t ht).q n)) ∧
    -- 3. the strand
    (∀ n : ℕ, (∀ v, v ∈ strandFix (aetherQuad δ t ht) n ↔ ∀ i, deck K δ (v (Fin.rev i)) = v i) ∧
      IsBaseChange (AetherExt K δ) (strandFix (aetherQuad δ t ht) n).subtype ∧
      ∃ ψ : strandFix (aetherQuad δ t ht) n →ₗ[K] strandFix (aetherQuad δ t ht) n ⊗[K] VacuumSL (aetherQuad δ t ht) n,
        (∀ p, tens (A := AetherExt K δ) (strandFix (aetherQuad δ t ht) n).subtype (vacuumDatum (aetherQuad δ t ht) n).incl
          (ψ p) = strandρ _ (aetherQuad δ t ht).q n p) ∧
        (∀ p, TensorProduct.assoc K _ _ _ (ψ.rTensor _ (ψ p)) =
          (Coalgebra.comul (R := K) (A := VacuumSL (aetherQuad δ t ht) n)).lTensor _ (ψ p)) ∧
        ∀ p, TensorProduct.rid K _
          ((Coalgebra.counit (R := K) (A := VacuumSL (aetherQuad δ t ht) n)).lTensor _ (ψ p)) = p) ∧
    Nonempty (strandFix (aetherQuad δ t ht) 2 ≃ₗ[K] AetherExt K δ) ∧
    Nonempty (strandFix (aetherQuad δ t ht) 3 ≃ₗ[K] AetherExt K δ × K) ∧
    -- 4. the volume form
    (IsUnit (1 - qiRoot δ) ∧ ∀ (n : ℕ) (v : Fin n → strandFix (aetherQuad δ t ht) n), ∃ k : K,
      algebraMap K (AetherExt K δ) k = ∑ w : Fin n → Fin n, (1 - qiRoot δ) ^ inversions (Fin.rev : Fin n → Fin n) *
        quantumForm (fun _ _ => (aetherQuad δ t ht).q) (List.ofFn w) * ∏ i, (v i).1 (w i)) ∧
    -- 5. the crossing and the hook
    (∀ (n : ℕ) (s : Fin n → Fin n → AetherExt K δ),
      (∀ i k, barOp (aetherQuad δ t ht) (crossOp (aetherQuad δ t ht).q s) i k =
        crossOp (aetherQuad δ t ht).q (barOp (aetherQuad δ t ht) s) i k +
          (qRoot δ - qiRoot δ) * barOp (aetherQuad δ t ht) s i k) ∧
      (∀ i k, crossOp (aetherQuad δ t ht).q (crossOp (aetherQuad δ t ht).q s) i k +
        (qRoot δ - qiRoot δ) * crossOp (aetherQuad δ t ht).q s i k = s i k) ∧
      (barOp (aetherQuad δ t ht) s = s →
        barOp (aetherQuad δ t ht) (hookOp (aetherQuad δ t ht).q s) = hookOp (aetherQuad δ t ht).q s)) ∧
    -- 6. the strand `V`
    (∃ v : K, ∃ hv : (δ + 2) * v = 1, Nonempty ((dualForm v hv).Alg ≃ₐc[K] SLK ht) ∧
      Nonempty (AetherExt K δ ⊗[K] (dualForm v hv).Alg ≃ₐc[AetherExt K δ] SLA ht) ∧
      ∀ (c : K) (D : DualForm K (AetherExt K δ)), IsUnit c → D.E = c • (dualForm v hv).E →
        Nonempty ((dualForm v hv).Alg ≃ₐc[K] D.Alg)) :=
  ⟨fun n => ⟨flip_slx _, flip_smul _, flip_flip _, flip_comul _, flip_counit _, flip_antipode _⟩,
    fun n => ⟨fun _ => Iff.rfl, vacuumEquiv _ n, fun a x => (vacuumDatum (aetherQuad δ t ht) n).baseChangeEquiv_tmul a x⟩,
    fun n => ⟨fun _ => mem_strandFix _, strandFix_isBaseChange _ n, exists_strand_coaction _ n⟩,
    ⟨strandTwo _⟩, ⟨(strandThree _).symm⟩, ⟨isUnit_one_sub (aetherQuad δ t ht), fun _ v => volume_mem _ v⟩,
    fun _ s => ⟨crossOp_bar _ s, crossOp_inverse _ s, hookOp_mem _⟩,
    ⟨(δ - 2) * t, by linear_combination ht, nonempty_vacuumIso ht _, vacuumHopf_baseChange ht _,
      fun _ _ hc h => nonempty_scaleEquiv hc h⟩⟩

end BraidKnotOctonion.VacuumRingStrand
