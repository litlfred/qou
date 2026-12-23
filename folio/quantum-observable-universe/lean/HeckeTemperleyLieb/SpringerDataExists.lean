import HeckeTemperleyLieb.SpringerCorrespondenceProof
import HeckeTemperleyLieb.SpechtFinrankWired

/-!
# Springer data with the right point counts exist

`exists_pointCounts`: over every algebraically closed `k`, there are Springer data satisfying
`PointCounts`. So `springerThm21_of_pointCounts` is not vacuous, and the two counting hypotheses
are consistent with each other and with every field of `SpringerData`. The data are
`H^{2 n(μ)} = S^μ` for `x ∈ O_μ`, and `0` in every other degree; the point counts are then
theorems about flags (`card_fullFlag`, `flagCount_cols`, `eq_of_strictFlag`).

These data are not the étale cohomology of the Springer fibres, which has classes in lower
degrees; they agree with it in the top degree.
-/

open scoped BigOperators

namespace QOU.Springer

open Module QOU.Mathlib QOU.BraidKnot.Specht QOU.BraidKnot.SpechtSign
open QOU.BraidKnot.SpechtClassification
open Equiv (Perm)

variable {k : Type} [Field k] {n : ℕ}

/-- The type is unique. -/
theorem hasJordanType_unique {x : Unipotent k n} {μ ν : YoungDiagram} (hμ : HasJordanType x μ)
    (hν : HasJordanType x ν) : μ = ν := by
  have a := ((hasJordanType_iff x μ).1 hμ).2
  have b := ((hasJordanType_iff x ν).1 hν).2
  apply YoungDiagram.ext
  ext ⟨i, j⟩
  have : μ.colLen j = ν.colLen j := by have := a.2 j; have := b.2 j; omega
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
    YoungDiagram.mem_iff_lt_colLen, this]

/-- The type of `x`. -/
noncomputable def ty (x : Unipotent k n) : YoungDiagram := (exists_hasJordanType x).choose

lemma ty_spec (x : Unipotent k n) : HasJordanType x (ty x) := (exists_hasJordanType x).choose_spec

lemma ty_conj (g : GLn k n) (x : Unipotent k n) : ty (conjU g x) = ty x :=
  hasJordanType_unique (ty_spec _) (hasJordanType_conj g (ty_spec x))

/-- The type of the identity is one column. -/
lemma nStat_ty_one : nStat (ty (Unipotent.one : Unipotent k n)) = n * (n - 1) / 2 := by
  set μ := ty (Unipotent.one : Unipotent k n) with hμ
  obtain ⟨hc, hJ⟩ := (hasJordanType_iff (Unipotent.one : Unipotent k n) μ).1 (ty_spec _)
  have hnil : nil (Unipotent.one : Unipotent k n) = 0 := by
    show ((1 : GLn k n) : End k (Fin n → k)) - 1 = 0
    rw [Units.val_one, sub_self]
  have h0 := jType_finrank hJ 1
  rw [Finset.sum_range_one, pow_one, hnil, Submodule.map_zero, finrank_bot, zero_add,
    finrank_top, finrank_fin_fun] at h0
  rw [nStat_eq_choose μ (r := n + 1) (by omega), Finset.sum_range_succ', h0,
    Nat.choose_two_right, Finset.sum_eq_zero, zero_add]
  intro j _
  have h1 := sum_colLen_all μ (r := n + 1 + j + 1) (by omega)
  have h2 : μ.colLen 0 + μ.colLen (j + 1) ≤ ∑ i ∈ Finset.range (n + 1 + j + 1), μ.colLen i := by
    rw [← Finset.sum_pair (f := μ.colLen) (Nat.succ_ne_zero j).symm]
    exact Finset.sum_le_sum_of_subset fun i hi => by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      rw [Finset.mem_range]; omega
  rw [show μ.colLen (j + 1) = 0 by omega]; rfl

variable (C : Type) [Field C] [CharZero C]

/-- `S^μ` in degree `2 n(μ)`, `0` elsewhere. -/
def Deg (μ : YoungDiagram) (i : ℕ) : Submodule C (SpechtSubmodule (k := C) μ) :=
  if i = 2 * nStat μ then ⊤ else ⊥

omit [CharZero C] in
lemma deg_stable {μ : YoungDiagram} (h : nOf μ = n) (i : ℕ) (g : Perm (Fin n))
    (v : SpechtSubmodule (k := C) μ) (hv : v ∈ Deg C μ i) :
    spechtRepAt (k := C) h g v ∈ Deg C μ i := by
  unfold Deg at *
  split_ifs at * with hi
  · exact Submodule.mem_top
  · rw [(Submodule.mem_bot C).1 hv, map_zero]; exact Submodule.zero_mem _

/-- The action of `S_n` on the graded pieces. -/
noncomputable def degRep {μ : YoungDiagram} (h : nOf μ = n) (i : ℕ) :
    Representation C (Perm (Fin n)) (Deg C μ i) where
  toFun g := (spechtRepAt (k := C) h g).restrict (deg_stable C h i g)
  map_one' := by ext v; simp
  map_mul' g g' := by ext v; simp

omit [CharZero C] in
lemma degRep_top {μ : YoungDiagram} (h : nOf μ = n) :
    ∃ e : Deg C μ (2 * nStat μ) ≃ₗ[C] SpechtSubmodule (k := C) μ,
      ∀ g v, e (degRep C h (2 * nStat μ) g v) = spechtRepAt (k := C) h g (e v) := by
  have ht : Deg C μ (2 * nStat μ) = ⊤ := if_pos rfl
  exact ⟨LinearEquiv.ofTop _ ht, fun _ _ => rfl⟩

omit [CharZero C] in
lemma degRep_congr {μ ν : YoungDiagram} (hμ : nOf μ = n) (hν : nOf ν = n) (h : μ = ν) (i : ℕ) :
    RepEquivalent (C := C) (V := Deg C μ i) (W := Deg C ν i) (degRep C hμ i)
      (degRep C hν i) := by
  subst h
  exact ⟨LinearEquiv.refl C (Deg C μ i), fun _ _ => rfl⟩

omit [CharZero C] in
/-- Sign vectors transport along isomorphisms. -/
lemma finrank_signVec_congr {V W : Type} [AddCommGroup V] [Module C V] [AddCommGroup W]
    [Module C W] {ρ : Representation C (Perm (Fin n)) V} {σ : Representation C (Perm (Fin n)) W}
    (e : V ≃ₗ[C] W) (he : ∀ g v, e (ρ g v) = σ g (e v)) (f : Fin n → ℕ) :
    finrank C (signVec ρ f) = finrank C (signVec σ f) := by
  have : (signVec ρ f).map e.toLinearMap = signVec σ f := by
    ext w
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact map_signVec e.toLinearMap he hv
    · intro hw
      refine ⟨e.symm w, map_signVec e.symm.toLinearMap (fun g v => ?_) hw, e.apply_symm_apply w⟩
      show e.symm (σ g v) = ρ g (e.symm v)
      rw [LinearEquiv.symm_apply_eq, he, LinearEquiv.apply_symm_apply]
  rw [← this]
  exact (LinearEquiv.finrank_map_eq e _).symm

/-- Every colouring with the class sizes of the columns of `ν` comes from a tableau. -/
lemma exists_tableau_colFn {ν : YoungDiagram} (hν : nOf ν = n) {f : Fin n → ℕ}
    (hf : Carries f ν) : ∃ t : Tableau ν, colFn hν t = f := by
  subst hν
  have e : ∀ c, Nonempty ({i // f i = c} ≃ {x : ν.cells // x.1.2 = c}) := by
    intro c
    rw [← Fintype.card_eq, Fintype.card_subtype, hf c, YoungDiagram.colLen_eq_card,
      Fintype.card_subtype]
    refine (Finset.card_bij (fun x _ => x.1) (fun x hx => ?_) (fun _ _ _ _ h => Subtype.ext h)
      fun x hx => ?_).symm
    · exact YoungDiagram.mem_col_iff.2 ⟨(YoungDiagram.mem_cells _).1 x.2,
        (Finset.mem_filter.1 hx).2⟩
    · obtain ⟨h1, h2⟩ := YoungDiagram.mem_col_iff.1 hx
      exact ⟨⟨x, (YoungDiagram.mem_cells _).2 h1⟩,
        Finset.mem_filter.2 ⟨Finset.mem_univ _, h2⟩, rfl⟩
  let e' := fun c => (e c).some
  exact ⟨Equiv.ofFiberEquiv (g := fun x : ν.cells => x.1.2) e',
    funext fun i => Equiv.ofFiberEquiv_map (g := fun x : ν.cells => x.1.2) e' i⟩

variable [IsAlgClosed k] [IsAlgClosed C]

/-- The data: `S^μ` in degree `2 n(μ)` for `x ∈ O_μ`. -/
noncomputable def modelData (ell : ℕ) (h1 : ell.Prime) (h2 : ringChar k ≠ ell) :
    SpringerData k n C where
  ell := ell
  ell_prime := h1
  ell_ne_char := h2
  dim x := nStat (ty x)
  H x i := Deg C (ty x) i
  act x i := degRep C (ty_spec x).1 i
  vanish x i hi := by
    have : Deg C (ty x) i = ⊥ := if_neg (by omega)
    rw [this]; infer_instance
  top_nontrivial x := by
    obtain ⟨e, _⟩ := degRep_top C (ty_spec x).1
    haveI := (specht_irreducible (C := C) (ty_spec x).1).1
    exact e.toEquiv.nontrivial
  dim_conj g x := by rw [ty_conj]
  conj g x i := degRep_congr C _ _ (ty_conj g x).symm i
  dim_one := nStat_ty_one

/-- **The model data have the right point counts.** -/
theorem modelData_pointCounts (ell : ℕ) (h1 : ell.Prime) (h2 : ringChar k ≠ ell) :
    PointCounts (modelData (k := k) (n := n) C ell h1 h2) where
  full x := by
    obtain ⟨L, _, hL⟩ := card_fullFlag n (ty x) (ty_spec x).1
    refine ⟨L, fun F _ _ _ _ N hN => ?_⟩
    have hc : (ty x).cells.card = n := (ty_spec x).1
    have hdim : finrank C ((modelData (k := k) (n := n) C ell h1 h2).topData.H x) =
        numStandardYoungTableaux (ty x) := by
      obtain ⟨e, _⟩ := degRep_top C (ty_spec x).1
      refine e.finrank_eq.trans ?_
      rw [QOU.BraidKnot.SpechtFinrankWired.specht_finrank_eq_numSYT_wired]
      exact QOU.BraidKnot.numSYT_eq_numStandardYoungTableaux _
    rw [hdim]
    refine hL F (Fin n → F) N ⊤ le_top ?_ (by rw [finrank_top, finrank_fin_fun])
    refine (jType_iff_rank (by rw [finrank_fin_fun, hc])).2 fun j => ?_
    have hle : ∑ i ∈ Finset.range j, (ty x).colLen i ≤ n := by
      rw [sum_colLen]; exact (Finset.card_filter_le _ _).trans hc.le
    have hj := (ty_spec x).2 j
    change finrank k (LinearMap.range (nil x ^ j)) = _ at hj
    rw [hN j, hj, finrank_fin_fun]
    omega
  sign x ν f hν hf hd := by
    have hc : (ty x).cells.card = n := (ty_spec x).1
    obtain ⟨t, rfl⟩ := exists_tableau_colFn (hν : nOf ν = n) hf
    obtain ⟨e, he⟩ := degRep_top C (ty_spec x).1
    have hJ := ((hasJordanType_iff x (ty x)).1 (ty_spec x)).2
    refine (sign_iff_finrank _ _).2 ((finrank_signVec_congr C e he _).trans ?_)
    by_cases hne : ν = ty x
    · subst hne
      rw [finrank_signVec_specht_self _ _ fun a ha => (mul_eq_zero.1 ha).resolve_left
          (Nat.cast_ne_zero.2 Fintype.card_ne_zero),
        flagCount_cols _ le_top hJ n fun i hi => colLen_eq_zero _ (hc.le.trans hi)]
    · have h0 : flagCount (nil x) ⊤ ((List.range n).map ν.colLen) = 0 := by
        unfold flagCount
        haveI : IsEmpty {l // IsStrictFlag (nil x) ⊤ ((List.range n).map ν.colLen) l} :=
          ⟨fun l => hne (eq_of_strictFlag hJ (by rw [finrank_fin_fun]; exact hν) hd hν l.2)⟩
        exact Nat.card_of_isEmpty
      rw [h0]
      refine Submodule.finrank_eq_zero.2 ((Submodule.eq_bot_iff _).2 fun v hv => ?_)
      by_contra hv0
      exact hne (eq_of_dom_of_nStat (hν.trans hc.symm)
        (dom_of_signVec hν (ty_spec x).1 t hv
          (smul_ne_zero Fintype.card_ne_zero hv0)) hd).symm

/-- **Springer data with the right point counts exist** over every algebraically closed `k`. -/
theorem exists_pointCounts (k : Type) [Field k] [IsAlgClosed k] (n : ℕ) :
    ∃ S : SpringerData k n C, PointCounts S := by
  obtain ⟨ell, h1, h2⟩ : ∃ ell : ℕ, ell.Prime ∧ ringChar k ≠ ell := by
    by_cases h : ringChar k = 2
    · exact ⟨3, Nat.prime_three, by omega⟩
    · exact ⟨2, Nat.prime_two, h⟩
  exact ⟨modelData C ell h1 h2, modelData_pointCounts C ell h1 h2⟩

end QOU.Springer
