import MathlibExt.ConfigurationComparison
import MathlibExt.PlaneBlochImage

/-!
# The Bloch map with rational coefficients

Let `R` be a commutative ring with many units and `k` a `ℚ`-algebra.

* `PlaneBlochMap.ratBloch`: the map `H_3(GL₂(R); k) → k ⊗ P(R)` given by the cross-ratio of four lines.
* `PlaneBlochMap.ratBloch_scalarMap`: on classes with integral coefficients it is the Bloch map.
* `PlaneBlochMap.range_ratBloch`: its image is the kernel of `[u] ↦ u ∧ (1 - u)`.
-/

open CategoryTheory TensorProduct AlternatingChains Config Submodule Module groupHomology Finsupp LineConfiguration
  PlaneBloch PlaneCrossRatio PlaneBlochImage CrossRatioAlternating ConfigurationComparison MathlibExt.PlaneConfiguration
  MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace PlaneBlochMap

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

variable {R : Type u} [CommRing R]

/-- The empty configuration. -/
theorem nil_mem (x : Fin 0 → Submodule R (Fin 2 → R)) : x ∈ (lines R (Fin 2 → R) 2).S 0 := fun _ _ =>
  ⟨Pi.basisFun R (Fin 2), fun _ => 0, fun i => i.elim0, fun i => i.elim0⟩

variable (R) in
/-- Vectors to lines. -/
def comparison : Comparison (G := GL R (Fin 2 → R)) (configurations R) (lines R (Fin 2 → R) 2) where
  pt v := R ∙ v
  pt_smul g v := (smul_span_singleton g v).symm
  mem {l} hl := by
    match l, hl with
    | [], _ => exact nil_mem _
    | [u], hl =>
      obtain ⟨v, hv⟩ := hl.1 u (List.mem_singleton_self u)
      have h := lines_mem (R := R) (n := 2) le_rfl (v := ![u, v]) fun i j hij => by
        fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact hv | exact isBasis_symm hv
      have h' := (lines R (Fin 2 → R) 2).face_mem 1 h
      refine (congrArg (· ∈ (lines R (Fin 2 → R) 2).S 1) (funext fun i => ?_)).mp h'
      rw [Subsingleton.elim i 0]; rfl
    | u :: v :: l, hl =>
      refine lines_mem (Nat.le_add_left 2 l.length) (v := (u :: v :: l).get) fun i j hij => ?_
      rcases lt_or_gt_of_ne hij with h | h
      · exact List.pairwise_iff_get.1 hl.2 i j h
      · exact isBasis_symm (List.pairwise_iff_get.1 hl.2 j i h)

variable [ManyUnits R] (k : Type u) [CommRing k] [Algebra ℚ k]

/-- **The Bloch map with coefficients in `k`.** -/
def ratBloch : groupHomology (Rep.trivial k (GL R (Fin 2 → R)) k) 3 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R :=
  toBloch R k ∘ₗ con k (genPos R) 2 0 ∘ₗ con k (genPos R) 1 1 ∘ₗ con k (genPos R) 0 2 ∘ₗ
    hmap (unit k (nil_mem (R := R) fun i => i.elim0)) 3

/-- The map given by the cross-ratio of four vectors is the map given by the cross-ratio of four lines. -/
theorem ratBloch_scalarMap' (k₀ : Type u) [CommRing k₀] [Algebra k₀ k] {M₀ : Type u} [AddCommGroup M₀] [Module k₀ M₀]
    {ψ₀ : List (Fin 2 → R) → M₀} (h₀ : OrderedClique.IsCocycle k₀ (GL R (Fin 2 → R)) (configurations R) 3 ψ₀)
    (τ : M₀ →+ k ⊗[ℤ] PreBlochGroup₂ R) (hτ : ∀ (c : k₀) m, τ (c • m) = algebraMap k₀ k c • τ m)
    (hψ : ∀ l, τ (ψ₀ l) = 1 ⊗ₜ crossClass l) (hn : [] ∈ configurations R) (x) :
    ratBloch k (Comparison.scalarMap k₀ k (GL R (Fin 2 → R)) 3 x) =
      τ (OrderedClique.classMap configurations_sublistClosed configurations_smul h₀
        (fun i _ => acyc_configurations k₀ i) hn x) := by
  let P := comparison R
  have hv := P.value_coeffMap k₀ k configurations_smul configurations_sublistClosed τ hτ h₀ (isCocycle_lineClass k) (genPos R)
    (acyc_configurations k₀ 3) (acyc_configurations k₀ 4) (fun l hl => by
      obtain ⟨⟨h₁, h₂⟩, hl⟩ := hl
      rw [hψ]
      refine Eq.trans ?_ (lineClass_apply k (v := fun i => l.get (i.cast hl.symm)) fun i j hij => ?_).symm
      · obtain ⟨a, b, c, d, rfl⟩ := List.length_eq_four.1 hl
        rfl
      · have hij' : i.cast hl.symm ≠ j.cast hl.symm := fun h => hij (Fin.cast_injective _ h)
        rcases lt_or_gt_of_ne hij' with h | h
        · exact List.pairwise_iff_get.1 h₂ _ _ h
        · exact isBasis_symm (List.pairwise_iff_get.1 h₂ _ _ h))
  refine Eq.trans ?_ (hv _)
  refine congrArg (toBloch R k) ?_
  have e₀ := P.coeffMap_nil k₀ k configurations_smul (nil_mem (R := R) fun i => i.elim0) hn 3 x
  have e₁ := P.coeffMap_δ_cyc k₀ k configurations_smul configurations_sublistClosed (acyc_configurations k₀ 0) (genPos R) 2
    (hmap (OrderedClique.nilHom k₀ configurations_smul hn) 3 x)
  rw [e₀] at e₁
  have e₂ := P.coeffMap_δ_cyc k₀ k configurations_smul configurations_sublistClosed (acyc_configurations k₀ 1) (genPos R) 1
    ((δ (OrderedClique.cycSequence_shortExact k₀ configurations_sublistClosed configurations_smul
      (acyc_configurations k₀ 0)) 3 2 rfl).hom (hmap (OrderedClique.nilHom k₀ configurations_smul hn) 3 x))
  rw [e₁] at e₂
  have e₃ := P.coeffMap_δ_cyc k₀ k configurations_smul configurations_sublistClosed (acyc_configurations k₀ 2) (genPos R) 0
    ((δ (OrderedClique.cycSequence_shortExact k₀ configurations_sublistClosed configurations_smul
      (acyc_configurations k₀ 1)) 2 1 rfl).hom
        ((δ (OrderedClique.cycSequence_shortExact k₀ configurations_sublistClosed configurations_smul
          (acyc_configurations k₀ 0)) 3 2 rfl).hom (hmap (OrderedClique.nilHom k₀ configurations_smul hn) 3 x)))
  rw [e₂] at e₃
  exact e₃.symm

omit [ManyUnits R] [Algebra ℚ k] in
theorem isCocycle_tmul : OrderedClique.IsCocycle k (GL R (Fin 2 → R)) (configurations R) 3
    fun l => (1 : k) ⊗ₜ[ℤ] crossClass l where
  smul g l hl := by
    obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, b, c, d, rfl⟩ := List.length_eq_four.1 hl
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, -⟩, ⟨hbc, hbd, -⟩, ⟨hcd, -⟩, -⟩ := h
    change 1 ⊗ₜ crossClass [g • a, g • b, g • c, g • d] = _
    rw [crossClass_apply (hab.smul g) (hac.smul g) (had.smul g) (hbc.smul g) (hbd.smul g)
      (hcd.smul g), crossRatio_smul, crossClass_apply hab hac had hbc hbd hcd]
  bdry l hl := by
    obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, l, rfl⟩ := List.exists_cons_of_length_eq_add_one hl
    obtain ⟨b, c, d, e, rfl⟩ := List.length_eq_four.1 (Nat.succ_injective hl)
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, hae, -⟩, ⟨hbc, hbd, hbe, -⟩, ⟨hcd, hce, -⟩, ⟨hde, -⟩, -⟩ := h
    have h := congrArg (fun p => (1 : k) ⊗ₜ[ℤ] p) (crossClass_five hab hac had hae hbc hbd hbe hcd hce hde)
    simp only [tmul_add, tmul_sub, tmul_zero] at h
    rw [← h]
    simp only [OrderedClique.bdryList, map_sub, OrderedClique.app_single, linearCombination_single, one_smul, List.cons_append,
      List.nil_append, map_zero]
    abel

omit [ManyUnits R] [Algebra ℚ k] in
theorem scalarMap_self (q : ℕ) (x) : Comparison.scalarMap k k (GL R (Fin 2 → R)) q x = x := by
  obtain ⟨z, hz, rfl⟩ := exists_cycClass x
  refine (coeffMap_cycClass _ _ _ hz).trans (cycClass_congr (Finsupp.ext fun g => ?_) _ _)
  rfl

/-- **The Bloch map takes its values in the kernel of `[u] ↦ u ∧ (1 - u)`.** -/
theorem dehnSuslin_ratBloch (x) : dehnSuslin R k (ratBloch k x) = 0 := by
  have hn : [] ∈ configurations R := ⟨by simp, List.Pairwise.nil⟩
  have e := ratBloch_scalarMap' k k (isCocycle_tmul (R := R) k) (AddMonoidHom.id _) (fun _ _ => rfl) (fun _ => rfl) hn x
  rw [scalarMap_self] at e
  rw [e]
  refine OrderedClique.map_classMap (n := 2) configurations_sublistClosed configurations_smul
    (dehnSuslin R k) (fun l => (1 : k) ⊗ₜ[ℤ] triangleClass l) (fun g l hl => ?_) (isCocycle_tmul k)
    (fun l hl => ?_) (fun i _ => acyc_configurations k i) hn x
  · obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, b, c, rfl⟩ := List.length_eq_three.1 hl
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, -⟩, ⟨hbc, -⟩, -⟩ := h
    exact congrArg (1 ⊗ₜ ·) (triangleClass_smul g hab hac hbc)
  · obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, b, c, d, rfl⟩ := List.length_eq_four.1 hl
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, -⟩, ⟨hbc, hbd, -⟩, ⟨hcd, -⟩, -⟩ := h
    refine (LinearMap.baseChange_tmul _ _ _).trans
      ((congrArg (1 ⊗ₜ[ℤ] ·) (dehnSuslin_crossClass hab hac had hbc hbd hcd)).trans ?_)
    simp only [tmul_add, tmul_sub, OrderedClique.bdryList, map_sub, OrderedClique.app_single, linearCombination_single,
      one_smul, List.cons_append, List.nil_append, map_zero]
    abel

variable (R) in
/-- **The image of the Bloch map with rational coefficients.** -/
theorem range_ratBloch [DecidableEq R] : LinearMap.range (ratBloch (R := R) k) = LinearMap.ker (dehnSuslin R k) := by
  refine le_antisymm ?_ fun b hb => ?_
  · rintro _ ⟨x, rfl⟩
    exact dehnSuslin_ratBloch k x
  · obtain ⟨x, hx⟩ := exists_of_dehnSuslin_eq_zero k (nil_mem (R := R) fun i => i.elim0) hb
    exact ⟨x, (congrArg (toBloch R k) hx).trans (toBloch_ofBloch k b)⟩

end

section Integral

variable {R : Type} [CommRing R] [ManyUnits R] (k : Type) [CommRing k] [Algebra ℚ k]

/-- **On integral classes the map is the Bloch map.** -/
theorem ratBloch_scalarMap (x) : ratBloch k (Comparison.scalarMap ℤ k (GL R (Fin 2 → R)) 3 x) = 1 ⊗ₜ blochMap x :=
  ratBloch_scalarMap' k ℤ isCocycle_crossClass (TensorProduct.mk ℤ k (PreBlochGroup₂ R) 1).toAddMonoidHom
    (fun c m => by
      change (1 : k) ⊗ₜ[ℤ] (c • m) = _
      rw [tmul_smul, algebraMap_smul]
      rfl) (fun _ => rfl) ⟨by simp, List.Pairwise.nil⟩ x

end Integral

end PlaneBlochMap
