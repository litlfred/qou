import HeckeTemperleyLieb.SpechtClassification
import HeckeTemperleyLieb.SpechtFinrankWired
import HeckeTemperleyLieb.SpechtIrreducible
import Mathlib.RepresentationTheory.Maschke

/-!
# A Specht module is determined by its dimension and by sign vectors of Young subgroups

For `f : Fin n → ℕ` let `S_f` be the group of permutations that preserve `f`. A sign vector of
`f` in a representation `ρ` of `S_n` is a `v` with `ρ π v = sgn π • v` for all `π ∈ S_f`
(`signVec`). Over a field of characteristic zero:

* `exists_specht_quotient`: a non-zero vector survives in some Specht quotient of `V`;
* `dom_of_signVec`: if `S^ν` has a non-zero sign vector for the columns of `λ`, then `λ ⊵ ν`;
* `finrank_signVec_specht_self`: for the columns of `λ` itself the sign vectors of `S^λ` form a
  line, spanned by the polytabloid;
* `isRepIso_specht_of_signVec`: if `V` has a non-zero sign vector for the columns of `λ`, no
  non-zero sign vector for the columns of any `ν ◁ λ`, and `dim V = dim S^λ`, then `V ≅ S^λ`.

-- Ref: [james1984representation] G. James, A. Kerber, *The representation theory of the
--   symmetric group*, §1.5, §2.1.
-/

open scoped BigOperators

namespace QOU.BraidKnot.SpechtSign

open Equiv (Perm)
open Specht SpechtClassification

variable {k : Type} [Field k] [CharZero k] {n : ℕ}

/-- The sign vectors of `f`: `ρ π v = sgn π • v` for every `π` with `f ∘ π = f`. -/
def signVec {V : Type} [AddCommGroup V] [Module k V] (ρ : Representation k (Perm (Fin n)) V)
    (f : Fin n → ℕ) : Submodule k V where
  carrier := {v | ∀ π : Perm (Fin n), (∀ i, f (π i) = f i) → ρ π v = (Perm.sign π : ℤ) • v}
  add_mem' hv hw π hπ := by rw [map_add, hv π hπ, hw π hπ, smul_add]
  zero_mem' π _ := by rw [map_zero, smul_zero]
  smul_mem' c v hv π hπ := by rw [map_smul, hv π hπ, smul_comm]

omit [CharZero k] in
lemma map_signVec {V W : Type} [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]
    {ρ : Representation k (Perm (Fin n)) V} {σ : Representation k (Perm (Fin n)) W}
    (θ : V →ₗ[k] W) (hθ : ∀ g v, θ (ρ g v) = σ g (θ v)) {f : Fin n → ℕ} {v : V}
    (hv : v ∈ signVec ρ f) : θ v ∈ signVec σ f := fun π hπ => by
  rw [← hθ, hv π hπ, map_zsmul]

/-- A stable subspace has a stable complement (Maschke). -/
lemma exists_stable_compl {V : Type} [AddCommGroup V] [Module k V]
    (ρ : Representation k (Perm (Fin n)) V) (U : Submodule k V)
    (hU : ∀ g v, v ∈ U → ρ g v ∈ U) :
    ∃ U' : Submodule k V, (∀ g v, v ∈ U' → ρ g v ∈ U') ∧ IsCompl U U' := by
  haveI : NeZero ((Nat.card (Perm (Fin n)) : k)) := ⟨by
    rw [Nat.card_eq_fintype_card]; exact Nat.cast_ne_zero.mpr Fintype.card_ne_zero⟩
  have hmem : U ∈ ρ.invtSubmodule := by
    rw [Representation.mem_invtSubmodule]
    exact fun g => (Module.End.mem_invtSubmodule (ρ g)).mpr (fun v hv => hU g v hv)
  obtain ⟨q, hq⟩ := exists_isCompl (ρ.mapSubmodule ⟨U, hmem⟩)
  refine ⟨(ρ.mapSubmodule.symm q).1, fun g v hv => ?_, ?_⟩
  · have := (Representation.mem_invtSubmodule ρ).1 (ρ.mapSubmodule.symm q).2 g
    exact (Module.End.mem_invtSubmodule (ρ g)).1 this hv
  · have h := (ρ.mapSubmodule.symm.isCompl_iff).1 hq
    rw [OrderIso.symm_apply_apply] at h
    constructor
    · rw [disjoint_iff]
      exact congrArg Subtype.val (disjoint_iff.1 h.disjoint)
    · rw [codisjoint_iff]
      exact congrArg Subtype.val (codisjoint_iff.1 h.codisjoint)

/-- **A non-zero vector survives in a Specht quotient.** -/
theorem exists_specht_quotient {V : Type} [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (ρ : Representation k (Perm (Fin n)) V) {v : V} (hv : v ≠ 0) :
    ∃ (μ : YoungDiagram) (h : nOf μ = n) (θ : V →ₗ[k] SpechtSubmodule (k := k) μ),
      (∀ g x, θ (ρ g x) = spechtRepAt (k := k) h g (θ x)) ∧ θ v ≠ 0 := by
  suffices H : ∀ (m : ℕ) (V : Type) [AddCommGroup V] [Module k V] [FiniteDimensional k V]
      (ρ : Representation k (Perm (Fin n)) V) (v : V), v ≠ 0 → Module.finrank k V = m →
      ∃ (μ : YoungDiagram) (h : nOf μ = n) (θ : V →ₗ[k] SpechtSubmodule (k := k) μ),
        (∀ g x, θ (ρ g x) = spechtRepAt (k := k) h g (θ x)) ∧ θ v ≠ 0 from H _ V ρ v hv rfl
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro V _ _ _ ρ v hv hm
  by_cases hs : ∀ p : Submodule k V, (∀ g x, x ∈ p → ρ g x ∈ p) → p = ⊥ ∨ p = ⊤
  · -- `V` is simple
    haveI : Nontrivial V := ⟨v, 0, hv⟩
    haveI : IsSimpleModule (MonoidAlgebra k (Perm (Fin n))) ρ.asModule := by
      haveI : Nontrivial (Submodule (MonoidAlgebra k (Perm (Fin n))) ρ.asModule) := by
        rw [Submodule.nontrivial_iff]
        exact ‹Nontrivial V›
      refine { eq_bot_or_eq_top := fun q => ?_ }
      have hst := (Representation.mem_invtSubmodule ρ).1 (ρ.mapSubmodule.symm q).2
      rcases hs (ρ.mapSubmodule.symm q).1 (fun g x hx =>
        (Module.End.mem_invtSubmodule (ρ g)).1 (hst g) hx) with h | h
      · left
        have : ρ.mapSubmodule.symm q = ⊥ := Subtype.ext h
        rw [← ρ.mapSubmodule.apply_symm_apply q, this, map_bot]
      · right
        have : ρ.mapSubmodule.symm q = ⊤ := Subtype.ext h
        rw [← ρ.mapSubmodule.apply_symm_apply q, this, map_top]
    obtain ⟨μ, h, ⟨e, he⟩⟩ := specht_exhausts_irreducibles (k := k) ρ this
    exact ⟨μ, h, e.toLinearMap, he, by simpa using hv⟩
  · push_neg at hs
    obtain ⟨U, hU, hb, ht⟩ := hs
    obtain ⟨U', hU', hc⟩ := exists_stable_compl ρ U hU
    -- one of the two components of `v` is not zero
    have step : ∀ (A B : Submodule k V) (hAs : ∀ g x, x ∈ A → ρ g x ∈ A)
        (hBs : ∀ g x, x ∈ B → ρ g x ∈ B) (hAB : IsCompl A B), A ≠ ⊤ →
        Submodule.linearProjOfIsCompl A B hAB v ≠ 0 →
        ∃ (μ : YoungDiagram) (h : nOf μ = n) (θ : V →ₗ[k] SpechtSubmodule (k := k) μ),
          (∀ g x, θ (ρ g x) = spechtRepAt (k := k) h g (θ x)) ∧ θ v ≠ 0 := by
      intro A B hAs hBs hAB hAt hne
      let σ : Representation k (Perm (Fin n)) A :=
        { toFun := fun g => (ρ g).restrict (hAs g)
          map_one' := by ext x; simp
          map_mul' := fun g h => by ext x; simp }
      have hσ : ∀ g (x : A), ((σ g x : A) : V) = ρ g x := fun _ _ => rfl
      have hproj : ∀ g x, Submodule.linearProjOfIsCompl A B hAB (ρ g x) =
          σ g (Submodule.linearProjOfIsCompl A B hAB x) := by
        intro g x
        obtain ⟨a, b, rfl⟩ : ∃ (a : A) (b : B), x = a + b := by
          obtain ⟨a, ha, b, hb, h⟩ := Submodule.mem_sup.1
            (hAB.sup_eq_top ▸ Submodule.mem_top : x ∈ A ⊔ B)
          exact ⟨⟨a, ha⟩, ⟨b, hb⟩, h.symm⟩
        have h1 : ρ g ((a : V) + b) = ((σ g a : A) : V) + ((⟨ρ g b, hBs g b b.2⟩ : B) : V) := by
          rw [map_add]; rfl
        rw [h1, map_add, map_add, Submodule.linearProjOfIsCompl_apply_left,
          Submodule.linearProjOfIsCompl_apply_left, Submodule.linearProjOfIsCompl_apply_right,
          Submodule.linearProjOfIsCompl_apply_right, add_zero, add_zero]
      obtain ⟨μ, h, θ, hθ, hθv⟩ := ih _ (hm ▸ Submodule.finrank_lt hAt) A σ _ hne rfl
      exact ⟨μ, h, θ ∘ₗ Submodule.linearProjOfIsCompl A B hAB, fun g x => by
        rw [LinearMap.comp_apply, hproj, hθ]; rfl, hθv⟩
    have hU't : U' ≠ ⊤ := fun h => hb (by
      have := hc.disjoint; rw [h, disjoint_top] at this; exact this)
    by_cases h1 : Submodule.linearProjOfIsCompl U U' hc v = 0
    · refine step U' U hU' hU hc.symm hU't fun h2 => hv ?_
      have a1 : v ∈ U' := (Submodule.linearProjOfIsCompl_apply_eq_zero_iff hc).1 h1
      have a2 : v ∈ U := (Submodule.linearProjOfIsCompl_apply_eq_zero_iff hc.symm).1 h2
      exact (Submodule.disjoint_def.1 hc.disjoint) v a2 a1
    · exact step U U' hU hU' hc ht h1

/-! ### Sign vectors of Specht modules -/

/-- The column function of a tableau, on `Fin n`. -/
def colFn {μ : YoungDiagram} (h : nOf μ = n) (t : Tableau μ) : Fin n → ℕ :=
  fun i => colPattern t (finCongr h.symm i)

/-- **Sign vectors force dominance**: a non-zero sign vector of `S^ν` for the columns of `μ`
gives `μ ⊵ ν`. -/
theorem dom_of_signVec {μ ν : YoungDiagram} (hμ : nOf μ = n) (hν : nOf ν = n) (t : Tableau μ)
    {v : SpechtSubmodule (k := k) ν} (hv : v ∈ signVec (spechtRepAt (k := k) hν) (colFn hμ t))
    (h0 : v ≠ 0) : partitionDom μ ν := by
  subst hμ
  have h : nOf μ = nOf ν := hν.symm
  have hπ : ∀ π : colStab t, Mtab.rep ν (SpechtCrossKappa.transportPerm h
      (π : Perm (Fin (nOf μ)))) (v : Mtab (k := k) ν) =
      (Perm.sign (π : Perm (Fin (nOf μ))) : ℤ) • (v : Mtab (k := k) ν) := by
    intro π
    have hc : ∀ i, colFn rfl t ((π : Perm (Fin (nOf μ))) i) = colFn rfl t i := by
      intro i
      have := congrFun (mem_colStab.1 π.2) ((π : Perm (Fin (nOf μ))) i)
      rw [arrow_smul_apply, Equiv.symm_apply_apply] at this
      exact this.symm
    have := congrArg Subtype.val (hv _ hc)
    exact this
  have hkap : SpechtCrossKappa.kapCross (k := k) h t (v : Mtab (k := k) ν) =
      (Fintype.card (colStab t)) • (v : Mtab (k := k) ν) := by
    rw [SpechtCrossKappa.kapCross_apply]
    simp only [hπ, smul_smul]
    rw [Finset.sum_congr rfl fun π _ => by
      rw [show ((Perm.sign (π : Perm (Fin (nOf μ))) : ℤ) * (Perm.sign (π : Perm (Fin (nOf μ))) : ℤ))
        = 1 by rcases Int.units_eq_one_or (Perm.sign (π : Perm (Fin (nOf μ)))) with h | h <;>
          simp [h], one_smul]]
    rw [Finset.sum_const, Finset.card_univ]
  have hne : SpechtCrossKappa.kapCross (k := k) h t (v : Mtab (k := k) ν) ≠ 0 := by
    rw [hkap]
    haveI : Nonempty (colStab t) := ⟨1⟩
    intro hz
    rw [← Nat.cast_smul_eq_nsmul (R := k)] at hz
    rcases smul_eq_zero.mp hz with hc | hv'
    · exact (Nat.cast_ne_zero.mpr Fintype.card_ne_zero) hc
    · exact h0 (Subtype.ext hv')
  by_contra hdom
  refine hne ?_
  have hall : SpechtCrossKappa.kapCross (k := k) h t = 0 := by
    refine Finsupp.lhom_ext (fun d c => ?_)
    obtain ⟨s, rfl⟩ := Quotient.exists_rep d
    have hs : SpechtCrossKappa.kapCross (k := k) h t (Mtab.of s) = 0 := by
      by_contra hs
      exact hdom (SpechtCrossKappa.dominance_of_kapCross_ne_zero (k := k) h t s hs)
    have hsingle : (Finsupp.single (Tabloid.mk s) c : Mtab (k := k) ν) = c • Mtab.of s := by
      rw [Mtab.of, Finsupp.smul_single, smul_eq_mul, mul_one]
    show SpechtCrossKappa.kapCross (k := k) h t (Finsupp.single (Tabloid.mk s) c) = _
    rw [hsingle, map_smul, hs, smul_zero, LinearMap.zero_apply]
  rw [hall, LinearMap.zero_apply]

lemma exists_tableau {ν : YoungDiagram} (_ : nOf ν = n) : ∃ _ : Tableau ν, True :=
  ⟨Fintype.equivOfCardEq (by simp [nOf]), trivial⟩

omit [CharZero k] in
/-- The polytabloid is a sign vector for the columns of its tableau. -/
theorem polytabloid_mem_signVec {ν : YoungDiagram} (hν : nOf ν = n) (t : Tableau ν) :
    (⟨polytabloid t, polytabloid_mem_specht t⟩ : SpechtSubmodule (k := k) ν) ∈
      signVec (spechtRepAt (k := k) hν) (colFn hν t) := by
  subst hν
  intro π hπ
  have hm : π⁻¹ ∈ colStab t := by
    rw [mem_colStab]
    funext i
    rw [arrow_smul_apply]
    have := hπ i
    simpa [colFn] using this
  have hm' : π ∈ colStab t := by simpa using (colStab t).inv_mem hm
  apply Subtype.ext
  show Mtab.rep ν π (polytabloid t) = (Perm.sign π : ℤ) • polytabloid t
  unfold polytabloid
  rw [map_sum, Finset.smul_sum]
  refine Fintype.sum_equiv (Equiv.mulLeft (⟨π, hm'⟩ : colStab t)) _ _ fun τ => ?_
  rw [map_zsmul, Mtab.rep_of, smul_smul, smul_smul]
  congr 1
  show ((Perm.sign (τ : Perm (Fin (nOf ν))) : ℤˣ) : ℤ) =
    (Perm.sign π : ℤ) * (Perm.sign (π * (τ : Perm (Fin (nOf ν)))) : ℤ)
  rw [Perm.sign_mul, Units.val_mul, ← mul_assoc]
  rcases Int.units_eq_one_or (Perm.sign π) with h | h <;> simp [h]

/-- **The sign vectors of `S^ν` for the columns of `ν` form a line**, that of the polytabloid. -/
theorem finrank_signVec_specht_self {ν : YoungDiagram} (hν : nOf ν = n) (t : Tableau ν) :
    Module.finrank k (signVec (spechtRepAt (k := k) hν) (colFn hν t)) = 1 := by
  have he := polytabloid_mem_signVec (k := k) hν t
  subst hν
  have hne : (⟨polytabloid t, polytabloid_mem_specht t⟩ : SpechtSubmodule (k := k) ν) ≠ 0 :=
    fun hz => SpechtCrossKappa.polytabloid_ne_zero (K := k) ν t (congrArg Subtype.val hz)
  have hspan : signVec (spechtRepAt (k := k) (rfl : nOf ν = nOf ν)) (colFn rfl t) =
      Submodule.span k {⟨polytabloid t, polytabloid_mem_specht t⟩} := by
    refine le_antisymm (fun v hv => ?_) ((Submodule.span_singleton_le_iff_mem _ _).2 he)
    have hπ : ∀ π : colStab t, Mtab.rep ν (π : Perm (Fin (nOf ν))) (v : Mtab (k := k) ν) =
        (Perm.sign (π : Perm (Fin (nOf ν))) : ℤ) • (v : Mtab (k := k) ν) := fun π =>
      congrArg Subtype.val (hv _ fun i => by
        have := congrFun (mem_colStab.1 π.2) ((π : Perm (Fin (nOf ν))) i)
        rw [arrow_smul_apply, Equiv.symm_apply_apply] at this
        exact this.symm)
    have hkap : SpechtIrreducible.kapL (k := k) ν t (v : Mtab (k := k) ν) =
        (Fintype.card (colStab t) : k) • (v : Mtab (k := k) ν) := by
      rw [SpechtIrreducible.kapL_apply, Finset.sum_congr rfl fun π _ => by
        rw [hπ, smul_smul, show ((Perm.sign (π : Perm (Fin (nOf ν))) : ℤ) *
          (Perm.sign (π : Perm (Fin (nOf ν))) : ℤ)) = 1 by
            rcases Int.units_eq_one_or (Perm.sign (π : Perm (Fin (nOf ν)))) with h | h <;> simp [h],
          one_smul], Finset.sum_const, Finset.card_univ, Nat.cast_smul_eq_nsmul]
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.1
      (SpechtIrreducible.kapL_mem_line (k := k) ν t (v : Mtab (k := k) ν))
    haveI : Nonempty (colStab t) := ⟨1⟩
    have hc : (Fintype.card (colStab t) : k) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
    refine Submodule.mem_span_singleton.2 ⟨(Fintype.card (colStab t) : k)⁻¹ * a, Subtype.ext ?_⟩
    show ((Fintype.card (colStab t) : k)⁻¹ * a) • polytabloid (k := k) t = _
    rw [mul_smul, ha, hkap, smul_smul, inv_mul_cancel₀ hc, one_smul]
  rw [hspan]
  exact finrank_span_singleton hne

/-- **Sign vectors lift along surjections** (average over the Young subgroup). -/
theorem exists_signVec_lift {V W : Type} [AddCommGroup V] [Module k V] [AddCommGroup W]
    [Module k W] {ρ : Representation k (Perm (Fin n)) V} {σ : Representation k (Perm (Fin n)) W}
    (θ : V →ₗ[k] W) (hθ : ∀ g v, θ (ρ g v) = σ g (θ v)) (hs : Function.Surjective θ)
    (f : Fin n → ℕ) {w : W} (hw : w ∈ signVec σ f) (h0 : w ≠ 0) :
    ∃ v ∈ signVec ρ f, v ≠ 0 := by
  classical
  obtain ⟨v, rfl⟩ := hs w
  let G : Finset (Perm (Fin n)) := Finset.univ.filter fun π => ∀ i, f (π i) = f i
  have hsg : ∀ π : Perm (Fin n), (Perm.sign π : ℤ) * (Perm.sign π : ℤ) = 1 := fun π => by
    rcases Int.units_eq_one_or (Perm.sign π) with h | h <;> simp [h]
  refine ⟨∑ π ∈ G, (Perm.sign π : ℤ) • ρ π v, ?_, fun hz => ?_⟩
  · intro π hπ
    rw [map_sum, Finset.smul_sum]
    refine Finset.sum_equiv (Equiv.mulLeft π) (fun τ => ?_) fun τ _ => ?_
    · simp only [G, Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulLeft,
        Perm.mul_apply, hπ]
    · rw [map_zsmul, smul_smul, Equiv.coe_mulLeft]
      beta_reduce
      rw [map_mul, map_mul, Units.val_mul, ← mul_assoc, hsg, one_mul]
      rfl
  · have := congrArg θ hz
    rw [map_sum, map_zero, Finset.sum_congr rfl fun π hπ => by
      rw [map_zsmul, hθ, hw π (Finset.mem_filter.1 hπ).2, smul_smul, hsg, one_smul],
      Finset.sum_const, ← Nat.cast_smul_eq_nsmul k] at this
    rcases smul_eq_zero.1 this with h | h
    · exact (Finset.card_ne_zero_of_mem (Finset.mem_filter.2
        ⟨Finset.mem_univ (1 : Perm (Fin n)), fun _ => rfl⟩)) (Nat.cast_eq_zero.1 h)
    · exact h0 h

/-- **Recognition of a Specht module.** Let `V` have the dimension of `S^μ`, a non-zero sign
vector for the columns of `μ`, and none for the columns of any `ν ≠ μ` dominated by `μ`. Then
`V ≅ S^μ`. -/
theorem iso_specht_of_signVec {V : Type} [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (ρ : Representation k (Perm (Fin n)) V) {μ : YoungDiagram} (h : nOf μ = n) (t : Tableau μ)
    (h1 : signVec ρ (colFn h t) ≠ ⊥)
    (h2 : ∀ (ν : YoungDiagram) (hν : nOf ν = n) (s : Tableau ν), ν ≠ μ → partitionDom μ ν →
      signVec ρ (colFn hν s) = ⊥)
    (hd : Module.finrank k V = Module.finrank k (SpechtSubmodule (k := k) μ)) :
    ∃ e : V ≃ₗ[k] SpechtSubmodule (k := k) μ,
      ∀ g v, e (ρ g v) = spechtRepAt (k := k) h g (e v) := by
  obtain ⟨v, hv, h0⟩ := (Submodule.ne_bot_iff _).1 h1
  obtain ⟨ν, hν, θ, hθ, hθv⟩ := exists_specht_quotient ρ h0
  have hdom := dom_of_signVec h hν t (map_signVec θ hθ hv) hθv
  have hsurj : Function.Surjective θ := by
    rw [← LinearMap.range_eq_top]
    refine (spechtRepAt_stable (k := k) hν (LinearMap.range θ) ?_).resolve_left fun hb => hθv ?_
    · rintro g _ ⟨x, rfl⟩
      exact ⟨ρ g x, hθ g x⟩
    · rw [LinearMap.range_eq_bot.1 hb, LinearMap.zero_apply]
  obtain rfl : ν = μ := by
    by_contra hne
    obtain ⟨s, _⟩ := exists_tableau hν
    obtain ⟨w, hw, hw0⟩ := exists_signVec_lift θ hθ hsurj _
      (polytabloid_mem_signVec (k := k) hν s)
      (fun hz => SpechtCrossKappa.polytabloid_ne_zero (K := k) ν s (congrArg Subtype.val hz))
    rw [h2 ν hν s hne hdom] at hw
    exact hw0 ((Submodule.mem_bot k).1 hw)
  exact ⟨LinearEquiv.ofBijective θ
    ⟨(LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).2 hsurj, hsurj⟩, hθ⟩

end QOU.BraidKnot.SpechtSign
