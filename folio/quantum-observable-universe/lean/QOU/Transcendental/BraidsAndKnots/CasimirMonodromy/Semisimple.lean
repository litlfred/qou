import BraidKnotOctonion.MatrixWeightCommute
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsFour
import BraidKnotOctonion.MatrixForm
import BraidKnotOctonion.RowsSeparate
import MathlibExt.StableProjection

/-!
# Complete reducibility for the Tits lifts and the residues

Let `V` be a finite-dimensional complex module of `𝔰𝔩_{m+1}`.

`exists_commuting_proj`: every subspace of `V` stable under the Tits lifts `S_j` and the residues `Ω_j = E_j F_j + F_j E_j` is the image of a projection that commutes with them.

*Proof.* Embed `V` in a finite sum of modules of polynomials in a matrix (`exists_separating`). The invariant form (`form_mE`, `form_titsM`) gives a Hermitian form on `V` for which
`Ω_j` is self-adjoint and the adjoint of `S_j` is `S_j⁻¹ = S_j³`. Use `exists_proj`. ∎

Archimedean step: T3 `exists_commuting_proj`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

variable {m : ℕ}

/-- The Tits lifts `S_j` and the residues `Ω_{j,j+1}`. -/
noncomputable def liftsAndResidues {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] (x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V) :
    Fin m ⊕ Fin m → Module.End ℂ V := Sum.elim (titsEnd x) fun j => casimirK x j.castSucc j.succ

/-- The conjugate of a polynomial. -/
noncomputable abbrev cc {m n : ℕ} : MFock ℂ m n →+ MFock ℂ m n := cmap (starRingEnd ℂ)

/-- A subspace that is stable under the `S_j` and the `Ω_{j,j+1}`, and under the projections to the weights in a set `s`, has a projection that commutes with all these
operators. -/
theorem exists_commuting_proj {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ V)) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (U : Submodule ℂ V) (hU : ∀ i, ∀ v ∈ U, liftsAndResidues x i v ∈ U) (s : Set (Fin m → ℤ)) (hs : ∀ μ ∈ s, ∀ v ∈ U, ρ.P μ v ∈ U) :
    ∃ e : Module.End ℂ V, (∀ i, Commute e (liftsAndResidues x i)) ∧ (∀ μ ∈ s, Commute e (ρ.P μ)) ∧ (∀ v, e v ∈ U) ∧ ∀ v ∈ U, e v = v := by
  obtain ⟨k, ν, f, hf, hsep⟩ := exists_separating ρ
  let F : ∀ i, V →ₗ[ℂ] MFock ℂ m m := fun i => (rows ℂ m (ν i)).subtype ∘ₗ f i
  let c : (Σ i : Fin k, rowSet m (ν i)) → ℝ := fun p => fac p.2.1
  let l : (Σ i : Fin k, rowSet m (ν i)) → V →ₗ[ℂ] ℂ := fun p => Finsupp.lapply p.2.1 ∘ₗ F p.1
  have hc : ∀ p, 0 < c p := fun p => Nat.cast_pos.2 (Finset.prod_pos fun a _ => Finset.prod_pos fun b _ => Nat.factorial_pos _)
  have hl : ∀ v, (∀ p, l p v = 0) → v = 0 := fun v hv => hsep v fun i => Subtype.ext (Finsupp.ext fun M => by
    by_cases hM : M ∈ rowSet m (ν i)
    · exact hv ⟨i, M, hM⟩
    · exact (Finsupp.mem_supported' ℂ _).1 (f i v).2 M hM)
  have hform : ∀ v w, StableProjection.herm c l v w = ∑ i, form ℂ m m (cc (F i v)) (F i w) := fun v w => by
    rw [StableProjection.herm, Fintype.sum_sigma]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hmem : cc (F i v) ∈ rows ℂ m (ν i) := (Finsupp.mem_supported' ℂ _).2 fun M hM => by
      rw [cmap_apply, show F i v M = 0 from (Finsupp.mem_supported' ℂ _).1 (f i v).2 M hM, map_zero]
    rw [form_rows hmem]
    refine Finset.sum_congr rfl fun M _ => ?_
    change ((fac M.1 : ℝ) : ℂ) * _ * _ = _
    rw [Complex.ofReal_natCast]; rfl
  have hEi : ∀ (i : Fin k) (j : Fin m) (v : V), F i (x j.castSucc j.succ v) = mE ℂ m m j.castSucc j.succ (F i v) := fun i j v => by rw [← hE]; exact congrArg Subtype.val ((hf i).E j v)
  have hFi : ∀ (i : Fin k) (j : Fin m) (v : V), F i (x j.succ j.castSucc v) = mE ℂ m m j.succ j.castSucc (F i v) := fun i j v => by rw [← hF]; exact congrArg Subtype.val ((hf i).F j v)
  have hS : ∀ (i : Fin k) (j : Fin m) (v : V), F i (titsEnd x j v) = titsM ℂ m m j.castSucc j.succ (F i v) := fun i j v => by
    have h1 := titsEnd_intertwine (x := x) (y := rE ℂ m (ν i)) (L := f i) (j := j) (fun v => by rw [← hE]; exact (hf i).E j v)
      (fun v => by rw [← hF]; exact (hf i).F j v) v
    exact (congrArg Subtype.val h1).trans (LinearMap.congr_fun (tits_rows (ν i) j) (f i v))
  suffices h : ∃ e : Module.End ℂ V, (∀ i, Commute e (Sum.elim (liftsAndResidues x) (fun μ : s => ρ.P μ) i)) ∧ (∀ v, e v ∈ U) ∧ ∀ v ∈ U, e v = v by
    obtain ⟨e, h1, h2, h3⟩ := h
    exact ⟨e, fun i => h1 (Sum.inl i), fun μ hμ => h1 (Sum.inr ⟨μ, hμ⟩), h2, h3⟩
  refine StableProjection.exists_proj hc hl (a := Sum.elim (liftsAndResidues x) fun μ : s => ρ.P μ) (fun i => ?_) U
    (Sum.rec hU fun μ => hs μ.1 μ.2)
  rcases i with (j | j) | μ
  · refine ⟨3, fun v w => ?_⟩
    rw [hform, hform]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h3 : ((Sum.elim (liftsAndResidues x) (fun μ : s => ρ.P μ) (Sum.inl (Sum.inl j))) ^ 3) w = titsEnd x j (titsEnd x j (titsEnd x j w)) := rfl
    have h4 : F i w = titsM ℂ m m j.castSucc j.succ (F i (titsEnd x j (titsEnd x j (titsEnd x j w)))) := by rw [← hS, titsEnd_four ρ hE hF]
    change form ℂ m m (cc (F i (titsEnd x j v))) (F i w) = _
    rw [h3, hS, compat_titsM (starRingEnd ℂ) _ _ (F i v), h4, form_titsM]
  · refine ⟨1, fun v w => ?_⟩
    rw [hform, hform, pow_one]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hK : ∀ v, F i (Sum.elim (liftsAndResidues x) (fun μ : s => ρ.P μ) (Sum.inl (Sum.inr j)) v) = mE ℂ m m j.castSucc j.succ (mE ℂ m m j.succ j.castSucc (F i v)) +
        mE ℂ m m j.succ j.castSucc (mE ℂ m m j.castSucc j.succ (F i v)) := fun v => by
      change F i (x j.castSucc j.succ (x j.succ j.castSucc v) + x j.succ j.castSucc (x j.castSucc j.succ v)) = _
      rw [map_add, hEi, hFi, hFi, hEi]
    rw [hK, hK, map_add, map_add, map_add, LinearMap.add_apply, compat_mE (starRingEnd ℂ), compat_mE (starRingEnd ℂ), compat_mE (starRingEnd ℂ),
      compat_mE (starRingEnd ℂ), form_mE, form_mE, form_mE, form_mE]
  · refine ⟨1, fun v w => ?_⟩
    rw [hform, hform, pow_one]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hP : ∀ v, F i (ρ.P μ.1 v) = wtP ℂ m m μ.1 (F i v) := fun v => congrArg Subtype.val ((hf i).P μ.1 v)
    change form ℂ m m (cc (F i (ρ.P μ.1 v))) (F i w) = form ℂ m m (cc (F i v)) (F i (ρ.P μ.1 w))
    rw [hP, hP, compat_wtP (starRingEnd ℂ), form_wtP]

end KZHolonomy
