import HeckeTemperleyLieb.GarsiaProcesiFlags
import Mathlib.RepresentationTheory.Basic

/-!
# The top degree of the Garsia–Procesi ring is the dual Specht module

Let `R_μ` be the Garsia–Procesi ring of `μ ⊢ n` over a commutative ring. A tabloid of shape `μ` is
the monomial `∏ x_l^{row of l}`, of degree `n(μ)`. So a monomial is a linear form on the permutation
module `M^μ`, and by restriction on the Specht module `S^μ` (`toDualPoly`).

* `toDualPoly_J`: these linear forms on `S^μ` satisfy Tanisaki's relations. For `e_r(S)` and a
  polytabloid `e_t`, either the terms cancel in pairs under a transposition of two entries of one
  column of `t`, or every term vanishes, since the set `S` contains whole columns of `t` with at
  least `|S| - r + 1` cells.
* `topEquiv`: over every non-zero commutative ring, `R_μ^{n(μ)}` is the dual of `S^μ`,
  equivariantly. It is onto because the standard polytabloids are unitriangular, and the ranks are
  equal by `finrank_top_deg`.

This is the statement of De Concini and Procesi that the top cohomology of the Springer fibre is
irreducible, for the algebraic model and over the integers, where the dual cannot be replaced by
`S^μ` itself.
-/

open scoped BigOperators
open Module QOU.Mathlib GarsiaProcesi MvPolynomial
open QOU.BraidKnot.Specht QOU.BraidKnot.SpechtDominanceCore QOU.BraidKnot.SpechtStandardBasis
open QOU.BraidKnot.SpechtClassification QOU.BraidKnot.SpechtSign
open Equiv (Perm)

namespace QOU.Springer

/-! ### Two lemmas -/

/-- A sum of `m` column lengths is at most the sum of the first `m`. -/
lemma sum_le_csum {c : ℕ → ℕ} (hc : Antitone c) (T : Finset ℕ) :
    ∑ j ∈ T, c j ≤ csum c T.card := by
  induction T using Finset.induction_on_max with
  | empty => simp
  | insert a s h ih =>
    have ha : a ∉ s := fun h' => lt_irrefl _ (h a h')
    rw [Finset.sum_insert ha, Finset.card_insert_of_notMem ha, csum_succ, add_comm]
    have h1 : s.card ≤ a := by
      have := Finset.card_le_card (show s ⊆ Finset.range a from fun x hx =>
        Finset.mem_range.2 (h x hx))
      rwa [Finset.card_range] at this
    exact Nat.add_le_add ih (hc h1)

lemma csum_mono (c : ℕ → ℕ) : Monotone (csum c) := fun _ _ h =>
  Finset.sum_le_sum_of_subset (Finset.range_mono h)

/-- A unitriangular family of vectors can be given any values by a linear form. -/
lemma exists_form {ι α R : Type*} [Fintype ι] [Fintype α] [LinearOrder α] [CommRing R]
    {v : ι → α →₀ R} {lead : ι → α} (h : Triangular v lead) (φ : ι → R) :
    ∃ w : α → R, ∀ i, ∑ a, w a * v i a = φ i := by
  haveI : DecidableEq ι := h.lead_inj.decidableEq
  have key : ∀ s : Finset ι, ∃ w : α → R, ∀ i ∈ s, ∑ a, w a * v i a = φ i := by
    intro s
    induction s using Finset.induction_on_max_value lead with
    | empty => exact ⟨0, by simp⟩
    | insert i s hi hmax ih =>
      obtain ⟨w, hw⟩ := ih
      obtain ⟨u, hu⟩ := h.diag_unit i
      refine ⟨fun a => w a + if a = lead i then ((u⁻¹ : Rˣ) : R) * (φ i - ∑ a, w a * v i a) else 0,
        fun j hj => ?_⟩
      simp only [add_mul, Finset.sum_add_distrib, ite_mul, zero_mul, Finset.sum_ite_eq',
        Finset.mem_univ, if_true]
      rcases Finset.mem_insert.1 hj with rfl | hj
      · rw [← hu, mul_right_comm, Units.inv_mul, one_mul, add_sub_cancel]
      · have hlt : lead j < lead i := lt_of_le_of_ne (hmax j hj) fun e =>
          hi (h.lead_inj e ▸ hj)
        have h0 : v j (lead i) = 0 := Finsupp.notMem_support_iff.1 fun hm =>
          absurd (h.supp_le j _ hm) (not_le.2 hlt)
        rw [h0, mul_zero, add_zero, hw j hj]
  obtain ⟨w, hw⟩ := key Finset.univ
  exact ⟨w, fun i => hw i (Finset.mem_univ i)⟩

variable {R : Type} [CommRing R] {μ : YoungDiagram}

/-! ### Monomials as linear forms -/

/-- The coefficient at the tabloid with row pattern `e`, and `0` if there is none. -/
noncomputable def atRow (R : Type) [CommRing R] (e : Fin (nOf μ) → ℕ) :
    Mtab (k := R) μ →ₗ[R] R :=
  ∑ d : Tabloid μ, if tabloidRowPattern d = e then Finsupp.lapply d else 0

lemma atRow_single (e : Fin (nOf μ) → ℕ) (d : Tabloid μ) (a : R) :
    atRow R e (Finsupp.single d a) = if tabloidRowPattern d = e then a else 0 := by
  rw [atRow, LinearMap.sum_apply, Finset.sum_eq_single d]
  · split_ifs
    · exact Finsupp.single_eq_same
    · rfl
  · intro d' _ hd
    split_ifs
    · exact Finsupp.single_eq_of_ne (by tauto)
    · rfl
  · exact fun h => absurd (Finset.mem_univ d) h

lemma atRow_pattern (d : Tabloid μ) (v : Mtab (k := R) μ) :
    atRow R (tabloidRowPattern d) v = v d := by
  rw [atRow, LinearMap.sum_apply, Finset.sum_eq_single d]
  · rw [if_pos rfl]; rfl
  · intro d' _ hd
    rw [if_neg fun h => hd (tabloidRowPattern_injective h)]; rfl
  · exact fun h => absurd (Finset.mem_univ d) h

lemma pattern_smul (σ : Perm (Fin (nOf μ))) (d : Tabloid μ) :
    tabloidRowPattern (σ • d) = tabloidRowPattern d ∘ σ.symm := by
  obtain ⟨t, rfl⟩ := Quotient.exists_rep d
  exact rowPattern_smul σ t

lemma atRow_rep (e : Fin (nOf μ) → ℕ) (σ : Perm (Fin (nOf μ))) (v : Mtab (k := R) μ) :
    atRow R e (Mtab.rep μ σ v) = atRow R (e ∘ σ) v := by
  have h : atRow R e ∘ₗ Mtab.rep μ σ = atRow R (e ∘ σ) := by
    refine Finsupp.lhom_ext fun d a => ?_
    rw [LinearMap.comp_apply, Mtab.rep_single, atRow_single, atRow_single, pattern_smul]
    refine if_congr ⟨fun h => ?_, fun h => ?_⟩ rfl rfl
    · rw [← h]; funext i; simp
    · rw [h]; funext i; simp
  exact LinearMap.congr_fun h v

/-- A pattern at which a polytabloid does not vanish is that of a column permutation. -/
lemma exists_of_atRow_ne {e : Fin (nOf μ) → ℕ} {t : Tableau μ}
    (h : atRow R e (polytabloid t) ≠ 0) :
    ∃ u : Tableau μ, colPattern u = colPattern t ∧ rowPattern u = e := by
  by_contra hno
  push_neg at hno
  refine h ?_
  rw [polytabloid, map_sum]
  refine Finset.sum_eq_zero fun π _ => ?_
  rw [map_zsmul, Mtab.of, atRow_single, if_neg, smul_zero]
  exact hno _ (by rw [colPattern_smul]; exact mem_colStab.1 π.2)

/-- Exchanging two entries of a column changes the sign. -/
lemma atRow_swap {t : Tableau μ} {s s' : Fin (nOf μ)} (hne : s ≠ s')
    (hc : colPattern t s = colPattern t s') (e : Fin (nOf μ) → ℕ) :
    atRow R (e ∘ Equiv.swap s s') (polytabloid t) = -atRow R e (polytabloid t) := by
  have hm : Equiv.swap s s' ∈ colStab t := by
    rw [mem_colStab]
    funext i
    rw [arrow_smul_apply, Equiv.symm_swap]
    rcases eq_or_ne i s with rfl | h1
    · rw [Equiv.swap_apply_left, hc]
    · rcases eq_or_ne i s' with rfl | h2
      · rw [Equiv.swap_apply_right, hc]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
  rw [← atRow_rep, rep_polytabloid_of_mem_colStab t hm, map_zsmul, Equiv.Perm.sign_swap hne]
  simp

/-- `e` plus the indicator of `A`. -/
def bump (e : Fin (nOf μ) → ℕ) (A : Finset (Fin (nOf μ))) (i : Fin (nOf μ)) : ℕ :=
  e i + if i ∈ A then 1 else 0

/-- **Tanisaki's relations for the coefficients of a polytabloid.** -/
theorem sum_bump_eq_zero (t : Tableau μ) (e : Fin (nOf μ) → ℕ) {S : Finset (Fin (nOf μ))} {r : ℕ}
    (hr : csum μ.colLen (nOf μ - S.card) < r + (nOf μ - S.card)) :
    ∑ A ∈ S.powersetCard r, atRow R (bump e A) (polytabloid t) = 0 := by
  by_cases h : ∃ s ∈ S, ∃ s' ∈ S, s ≠ s' ∧ colPattern t s = colPattern t s' ∧ e s = e s'
  · -- cancel in pairs
    obtain ⟨s, hs, s', hs', hne, hc, he⟩ := h
    have hw : ∀ i, Equiv.swap s s' i ∈ S ↔ i ∈ S := by
      intro i
      rcases eq_or_ne i s with rfl | h1
      · rw [Equiv.swap_apply_left]; exact iff_of_true hs' hs
      · rcases eq_or_ne i s' with rfl | h2
        · rw [Equiv.swap_apply_right]; exact iff_of_true hs hs'
        · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
    have hew : ∀ i, e (Equiv.swap s s' i) = e i := by
      intro i
      rcases eq_or_ne i s with rfl | h1
      · rw [Equiv.swap_apply_left, he]
      · rcases eq_or_ne i s' with rfl | h2
        · rw [Equiv.swap_apply_right, he]
        · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
    have hmem : ∀ (A : Finset (Fin (nOf μ))) i,
        i ∈ A.map (Equiv.swap s s').toEmbedding ↔ Equiv.swap s s' i ∈ A := by
      intro A i
      rw [Finset.mem_map_equiv, Equiv.symm_swap]
    have hb : ∀ A, bump e (A.map (Equiv.swap s s').toEmbedding) = bump e A ∘ Equiv.swap s s' := by
      intro A
      funext i
      simp only [bump, Function.comp_apply, hew, hmem]
    refine Finset.sum_involution (fun A _ => A.map (Equiv.swap s s').toEmbedding) ?_ ?_ ?_ ?_
    · intro A _
      rw [hb, atRow_swap hne hc, add_neg_cancel]
    · intro A _ hA hfix
      obtain ⟨u, hu1, hu2⟩ := exists_of_atRow_ne hA
      have h1 : bump e A s = bump e A s' := by
        have := congrFun (hb A) s
        rw [show A.map (Equiv.swap s s').toEmbedding = A from hfix, Function.comp_apply,
          Equiv.swap_apply_left] at this
        exact this
      refine hne (u.injective (Subtype.ext (Prod.ext ?_ ?_)))
      · exact (congrFun hu2 s).trans (h1.trans (congrFun hu2 s').symm)
      · exact (congrFun hu1 s).trans (hc.trans (congrFun hu1 s').symm)
    · intro A hA
      rw [Finset.mem_powersetCard] at hA ⊢
      refine ⟨fun i hi => (hw i).1 (hA.1 ((hmem A i).1 hi)), by rw [Finset.card_map]; exact hA.2⟩
    · intro A _
      ext i
      rw [hmem, hmem, Equiv.swap_apply_self]
  · -- every term vanishes
    push_neg at h
    refine Finset.sum_eq_zero fun A hA => ?_
    rw [Finset.mem_powersetCard] at hA
    by_contra hne
    obtain ⟨u, hu1, hu2⟩ := exists_of_atRow_ne hne
    -- the labels whose column is not contained in `S`
    set T : Finset ℕ := Sᶜ.image (colPattern t) with hT
    set W : Finset (Fin (nOf μ)) := Finset.univ.filter fun i => colPattern t i ∈ T with hW
    have hWc : W.card ≤ csum μ.colLen (nOf μ - S.card) := by
      have h1 : W.card = ∑ j ∈ T, μ.colLen j := by
        rw [Finset.card_eq_sum_card_fiberwise (f := colPattern t) (s := W) (t := T)
          (fun i hi => (Finset.mem_filter.1 hi).2)]
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [← card_col_labels t j]
        congr 1
        ext i
        simp only [hW, Finset.mem_filter, Finset.mem_univ, true_and, and_iff_right_iff_imp]
        rintro rfl
        exact hj
      rw [h1]
      refine (sum_le_csum (fun _ _ h => μ.colLen_anti _ _ h) T).trans (csum_mono _ ?_)
      refine Finset.card_image_le.trans ?_
      rw [Finset.card_compl, Fintype.card_fin]
    have hcW : Sᶜ ⊆ W := fun i hi =>
      Finset.mem_filter.2 ⟨Finset.mem_univ i, Finset.mem_image_of_mem _ hi⟩
    -- `A` contains a label of a column contained in `S`
    have hiAW : ∃ i ∈ A, i ∉ W := by
      by_contra hno
      push_neg at hno
      have h1 : A ⊆ W \ Sᶜ := fun i hi => Finset.mem_sdiff.2
        ⟨hno i hi, fun h => (Finset.mem_compl.1 h) (hA.1 hi)⟩
      have h2 := Finset.card_le_card h1
      rw [Finset.card_sdiff_of_subset hcW, Finset.card_compl, Fintype.card_fin, hA.2] at h2
      have h3 := Finset.card_le_card hcW
      rw [Finset.card_compl, Fintype.card_fin] at h3
      omega
    -- the highest such label in its column
    obtain ⟨i₀, hi₀A, hi₀W⟩ := hiAW
    obtain ⟨i, hi, hmin⟩ := (A.filter fun i' =>
      colPattern t i' = colPattern t i₀).exists_min_image (rowPattern u)
        ⟨i₀, Finset.mem_filter.2 ⟨hi₀A, rfl⟩⟩
    obtain ⟨hi1, hi2⟩ := Finset.mem_filter.1 hi
    have hv : rowPattern u i = e i + 1 := by rw [hu2, bump, if_pos hi1]
    -- the label above it
    have hcell : (e i, colPattern u i) ∈ μ.cells := by
      have h1 : ((u i : ℕ × ℕ).1, (u i : ℕ × ℕ).2) ∈ μ := (YoungDiagram.mem_cells _).1 (u i).2
      exact (YoungDiagram.mem_cells _).2
        (μ.up_left_mem (by have : (u i : ℕ × ℕ).1 = e i + 1 := hv; omega) le_rfl h1)
    set i' := u.symm ⟨_, hcell⟩ with hi'
    have hr' : rowPattern u i' = e i := by
      show ((u (u.symm _) : μ.cells) : ℕ × ℕ).1 = _
      rw [Equiv.apply_symm_apply]
    have hc' : colPattern u i' = colPattern u i := by
      show ((u (u.symm _) : μ.cells) : ℕ × ℕ).2 = _
      rw [Equiv.apply_symm_apply]
    rw [hu1] at hc'
    have hiA' : i' ∉ A := fun h => by
      have := hmin i' (Finset.mem_filter.2 ⟨h, hc'.trans hi2⟩)
      omega
    have hii : i ≠ i' := fun h => hiA' (h ▸ hi1)
    have hS' : i' ∈ S := by
      by_contra h
      refine hi₀W (Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩)
      rw [← hi2, ← hc']
      exact Finset.mem_image_of_mem _ (Finset.mem_compl.2 h)
    refine h i (hA.1 hi1) i' hS' hii hc'.symm ?_
    have h1 := congrFun hu2 i'
    rw [bump, if_neg hiA', hr'] at h1
    exact h1

/-! ### The map to the dual Specht module -/

/-- A polynomial as a linear form on the Specht module. -/
noncomputable def toDualPoly (R : Type) [CommRing R] (μ : YoungDiagram) :
    MvPolynomial (Fin (nOf μ)) R →ₗ[R] Dual R (SpechtSubmodule (k := R) μ) :=
  (basisMonomials (Fin (nOf μ)) R).constr R fun e =>
    atRow R (e : Fin (nOf μ) → ℕ) ∘ₗ (SpechtSubmodule (k := R) μ).subtype

lemma toDualPoly_monomial (e : Fin (nOf μ) →₀ ℕ) (v : SpechtSubmodule (k := R) μ) :
    toDualPoly R μ (monomial e 1) v = atRow R e (v : Mtab (k := R) μ) := by
  have h := (basisMonomials (Fin (nOf μ)) R).constr_basis R (fun e : Fin (nOf μ) →₀ ℕ =>
    atRow R (e : Fin (nOf μ) → ℕ) ∘ₗ (SpechtSubmodule (k := R) μ).subtype) e
  rw [coe_basisMonomials] at h
  exact LinearMap.congr_fun h v

lemma spechtForm_ext {φ ψ : Dual R (SpechtSubmodule (k := R) μ)}
    (h : ∀ t, φ (poly R t) = ψ (poly R t)) : φ = ψ := by
  refine LinearMap.ext_on_range (v := fun t : Tableau μ => poly R t) ?_ h
  apply Submodule.map_injective_of_injective (SpechtSubmodule (k := R) μ).injective_subtype
  rw [Submodule.map_span, ← Set.range_comp, Submodule.map_subtype_top]
  rfl

/-- **The linear forms satisfy Tanisaki's relations.** -/
theorem toDualPoly_J {p : MvPolynomial (Fin (nOf μ)) R} (hp : p ∈ J R μ.colLen Finset.univ) :
    toDualPoly R μ p = 0 := by
  refine J_le (P := LinearMap.ker (toDualPoly R μ)) (fun e S r hS => ?_) hp
  rw [LinearMap.mem_ker]
  refine spechtForm_ext fun t => ?_
  have hr : csum μ.colLen (nOf μ - S.card) < r + (nOf μ - S.card) := by
    have := hS.2
    rwa [Finset.card_univ, Fintype.card_fin] at this
  have hm : ∀ A : Finset (Fin (nOf μ)), monomial e (1 : R) * ∏ i ∈ A, X i =
      monomial (e + ∑ i ∈ A, Finsupp.single i 1) 1 := by
    intro A
    rw [show ∏ i ∈ A, (X i : MvPolynomial (Fin (nOf μ)) R) =
      monomial (∑ i ∈ A, Finsupp.single i 1) 1 from (monomial_sum_one A (R := R) _).symm,
      monomial_mul, one_mul]
  have hb : ∀ A : Finset (Fin (nOf μ)),
      ((e + ∑ i ∈ A, Finsupp.single i 1 : Fin (nOf μ) →₀ ℕ) : Fin (nOf μ) → ℕ) = bump e A := by
    intro A
    funext i
    rw [Finsupp.add_apply, Finsupp.finset_sum_apply, bump]
    simp [Finsupp.single_apply]
  rw [E, Finset.mul_sum, map_sum, LinearMap.sum_apply]
  simp only [hm, toDualPoly_monomial, hb]
  exact sum_bump_eq_zero t e hr

/-- Renaming the variables is the action on linear forms. -/
lemma toDualPoly_rename (σ : Perm (Fin (nOf μ))) (p : MvPolynomial (Fin (nOf μ)) R) :
    toDualPoly R μ (rename σ p) = (spechtRep (k := R) μ).dual σ (toDualPoly R μ p) := by
  induction p using MvPolynomial.induction_on' with
  | monomial e a =>
    rw [show monomial e a = a • monomial e (1 : R) by rw [smul_monomial, smul_eq_mul, mul_one]]
    simp only [map_smul]
    congr 1
    rw [rename_monomial]
    refine LinearMap.ext fun v => ?_
    rw [toDualPoly_monomial]
    show _ = toDualPoly R μ (monomial e 1) (spechtRep μ σ⁻¹ v)
    rw [toDualPoly_monomial, spechtRep_apply_coe, atRow_rep]
    congr 2
    funext i
    have := Finsupp.mapDomain_apply_of_injective (f := σ) σ.injective e (σ⁻¹ i)
    rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
    exact this
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add, map_add]

/-- The number of cells above the entries of a tableau. -/
lemma sum_pattern (d : Tabloid μ) : ∑ i, tabloidRowPattern d i = nStat μ := by
  obtain ⟨t, rfl⟩ := Quotient.exists_rep d
  show ∑ i, (t i : ℕ × ℕ).1 = _
  rw [Equiv.sum_comp t fun x : μ.cells => (x : ℕ × ℕ).1, nStat, ← Finset.sum_coe_sort μ.cells]

/-- Every linear form on the Specht module comes from the top degree. -/
theorem toDualPoly_surjective (φ : Dual R (SpechtSubmodule (k := R) μ)) :
    ∃ p, p.IsHomogeneous (nStat μ) ∧ toDualPoly R μ p = φ := by
  obtain ⟨_inst, htri⟩ := QOU.BraidKnot.SpechtStandardBasis.standardPolytabloid_triangular
    (k := R) (μ := μ)
  haveI : Finite (QOU.BraidKnot.StandardYoungTableau μ) := Finite.of_injective _ htri.lead_inj
  haveI := Fintype.ofFinite (QOU.BraidKnot.StandardYoungTableau μ)
  obtain ⟨w, hw⟩ := exists_form htri fun T => φ (standardPolytabloidS T)
  let e : Tabloid μ → Fin (nOf μ) →₀ ℕ := fun d => Finsupp.equivFunOnFinite.symm
    (tabloidRowPattern d)
  refine ⟨∑ d, w d • monomial (e d) 1, ?_, ?_⟩
  · refine (mem_homogeneousSubmodule _ _).1 (Submodule.sum_mem _ fun d _ =>
      Submodule.smul_mem _ _ ((mem_homogeneousSubmodule _ _).2 (isHomogeneous_monomial 1 ?_)))
    rw [Finsupp.degree_eq_sum]
    exact sum_pattern d
  · refine (QOU.BraidKnot.SpechtCharFreeStandardBasis.standardBasis_charFree
      (k := R) (μ := μ)).ext fun T => ?_
    rw [QOU.BraidKnot.SpechtCharFreeStandardBasis.standardBasis_charFree, Basis.mk_apply, ← hw T,
      map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [map_smul, LinearMap.smul_apply, toDualPoly_monomial, smul_eq_mul]
    exact congrArg (w d * ·) (atRow_pattern d _)

/-! ### The top degree -/

/-- The map from the ring to the dual Specht module. -/
noncomputable def toDual (R : Type) [CommRing R] (μ : YoungDiagram) :
    GP (nOf μ) R μ.colLen →ₗ[R] Dual R (SpechtSubmodule (k := R) μ) :=
  Submodule.liftQ ((tanisaki (nOf μ) R μ.colLen).restrictScalars R) (toDualPoly R μ)
      (fun _ hp => toDualPoly_J (mem_tanisaki.1 hp)) ∘ₗ
    (Submodule.Quotient.restrictScalarsEquiv R (tanisaki (nOf μ) R μ.colLen)).symm.toLinearMap

lemma toDual_mk (p : MvPolynomial (Fin (nOf μ)) R) :
    toDual R μ (GP.mk R μ.colLen p) = toDualPoly R μ p := rfl

lemma toDual_rep (σ : Perm (Fin (nOf μ))) (x : GP (nOf μ) R μ.colLen) :
    toDual R μ (GP.rep R μ.colLen σ x) = (spechtRep (k := R) μ).dual σ (toDual R μ x) := by
  obtain ⟨p, rfl⟩ := GP.mk_surjective x
  exact toDualPoly_rename σ p

/-- **The top degree of the Garsia–Procesi ring is the dual Specht module**, over every non-zero
commutative ring. -/
theorem toDual_top_bijective [Nontrivial R] :
    Function.Bijective (toDual R μ ∘ₗ (GP.deg R μ.colLen (nStat μ)).subtype) := by
  have hc := isCols μ
  haveI := GP.free_deg (R := R) hc (nStat μ)
  haveI := GP.finite_deg (R := R) hc (nStat μ)
  have hs : Function.Surjective (toDual R μ ∘ₗ (GP.deg R μ.colLen (nStat μ)).subtype) := fun φ => by
    obtain ⟨p, hp, rfl⟩ := toDualPoly_surjective φ
    exact ⟨⟨GP.mk R μ.colLen p, p, hp, rfl⟩, rfl⟩
  have hd : finrank R (Dual R (SpechtSubmodule (k := R) μ)) =
      finrank R (GP.deg (n := nOf μ) R μ.colLen (nStat μ)) := by
    rw [show finrank R (Dual R (SpechtSubmodule (k := R) μ)) =
      finrank R (SpechtSubmodule (k := R) μ) from Module.finrank_linearMap_self R R (SpechtSubmodule (k := R) μ),
      finrank_top_deg R rfl,
      QOU.BraidKnot.SpechtCharFreeStandardBasis.specht_finrank_eq_numSYT_charFree]
    exact QOU.BraidKnot.numSYT_eq_numStandardYoungTableaux μ
  let q := LinearEquiv.ofFinrankEq _ _ hd
  have hi := OrzechProperty.injective_of_surjective_endomorphism
    (q.toLinearMap ∘ₗ (toDual R μ ∘ₗ (GP.deg R μ.colLen (nStat μ)).subtype))
    (q.surjective.comp hs)
  exact ⟨fun x y h => hi (congrArg q h), hs⟩

end QOU.Springer
