/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.ContentVectorShape
import BraidKnotOctonion.YoungDiagramCornerReindex
import MathlibExt.CharacterSecondMoment

/-!
# Moments of the last Jucys–Murphy element

Let `J = Σ_{j < q} (j q)` be the last Jucys–Murphy element of `S_{q+1}` and let `E` be the restriction
of functions on `S_{q+1}` to `S_q`. For `μ ⊢ q`,

`(q + 1) · Σ_{σ ∈ S_q} J^l(σ) tr S^μ(σ) = Σ_s dim S^{μ + s} · c(s)^l`,

where `s` runs over the cells that can be added to `μ` and `c(s)` is the content.

The proof takes a polynomial `y` in the Jucys–Murphy elements of `S_q` that projects onto one vector
of the Gelfand–Zetlin basis of `S^μ`, and computes the coefficient of the identity in `y J^l` from
the characters of `S_{q+1}` and, since `E(J^l)` is central, from those of `S_q`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.GelfandZetlinTrace

open Equiv Finset Module MonoidAlgebra QOU.Mathlib
open QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (jucysMurphy cellContent)

/-! ### The embedding `S_q → S_{q+1}` -/

/-! ### The moment identity -/

open MathlibExt.CharacterSecondMoment (nchar)

theorem finrank_specht_ne_zero (μ : YoungDiagram) :
    (finrank ℂ (SpechtSubmodule (k := ℂ) μ) : ℂ) ≠ 0 := by
  haveI := spechtSubmodule_nontrivial (k := ℂ) μ
  exact Nat.cast_ne_zero.2 finrank_pos.ne'

/-- A class function acts on `S^ν` by a scalar. -/
theorem trace_mul_central {q : ℕ} (ν : PartitionIndex q) (y f : MonoidAlgebra ℂ (Perm (Fin q)))
    (hf : ∀ τ σ, f.coeff (τ * σ * τ⁻¹) = f.coeff σ) :
    LinearMap.trace ℂ _ ((spechtRepAt (k := ℂ) ν.2).asAlgebraHom (y * f)) =
      (∑ σ, f.coeff σ * nchar (spechtRepAt (k := ℂ) ν.2) σ) *
        LinearMap.trace ℂ _ ((spechtRepAt (k := ℂ) ν.2).asAlgebraHom y) := by
  set ρ := spechtRepAt (k := ℂ) ν.2
  haveI := spechtSubmodule_nontrivial (k := ℂ) ν.1
  have hfs : ρ.asAlgebraHom f = ∑ σ, f.coeff σ • ρ σ := by
    rw [Representation.asAlgebraHom_def, MonoidAlgebra.lift_apply, Finsupp.sum_fintype]
    exact fun _ => zero_smul _ _
  have hG : (Fintype.card (Perm (Fin q)) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  have h1 : (Fintype.card (Perm (Fin q)) : ℂ) • ρ.asAlgebraHom f =
      (Fintype.card (Perm (Fin q)) : ℂ) • (∑ σ, f.coeff σ * nchar ρ σ) • 1 := by
    calc _ = ∑ τ : Perm (Fin q), ∑ σ, f.coeff σ • ρ (τ * σ * τ⁻¹) := by
          rw [Nat.cast_smul_eq_nsmul, ← card_univ, ← sum_const]
          refine sum_congr rfl fun τ _ => ?_
          rw [hfs]
          exact Fintype.sum_equiv (MulAut.conj τ⁻¹).toEquiv _ _ fun σ => by
            have h2 : (MulAut.conj τ⁻¹).toEquiv σ = τ⁻¹ * σ * τ := by simp
            have h3 : τ * (τ⁻¹ * σ * τ) * τ⁻¹ = σ := by group
            have h4 : f.coeff (τ⁻¹ * σ * τ) = f.coeff σ := by simpa using hf τ⁻¹ σ
            rw [h2, h3, h4]
      _ = _ := by
          rw [sum_comm]
          simp only [← smul_sum]
          simp only [MathlibExt.CharacterSecondMoment.sum_conj_eq_smul ρ (spechtRepAt_stable ν.2)]
          rw [sum_smul, smul_sum]
          exact sum_congr rfl fun σ _ => by rw [smul_smul, smul_smul]; congr 1; ring
  have h2 := smul_right_injective (End ℂ (SpechtSubmodule (k := ℂ) ν.1)) hG h1
  rw [map_mul, h2, mul_smul_comm, mul_one, map_smul, smul_eq_mul]

/-- **Moments of the last Jucys–Murphy element.** -/
theorem moment_jucysMurphy_last (q l : ℕ) (μ : PartitionIndex q) :
    ((q : ℂ) + 1) * finrank ℂ (SpechtSubmodule (k := ℂ) μ.1) *
        ∑ σ : Perm (Fin q), (jucysMurphy (k := ℂ) (q + 1) (Fin.last q) ^ l).coeff (incl q σ) *
          nchar (spechtRepAt (k := ℂ) μ.2) σ =
      ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
        (finrank ℂ (SpechtSubmodule (k := ℂ) (addCell μ.1 s.1 s.2)) : ℂ) *
          (cellContent s.1 : ℂ) ^ l := by
  set J := jucysMurphy (k := ℂ) (q + 1) (Fin.last q)
  -- the reference tableau and the projector
  haveI hne : Nonempty (SYT μ.1) := by
    haveI := spechtSubmodule_nontrivial (k := ℂ) μ.1
    exact (exists_basis (k := ℂ) μ.1).choose.index_nonempty
  obtain ⟨T⟩ := hne
  let S : List (ℕ → ℤ) :=
    (univ : Finset (Σ ν : PartitionIndex q, SYT ν.1)).toList.map fun x => contentVec x.2
  obtain ⟨y, φ, hy, hy', ht, hφ, hS⟩ := exists_separating (k := ℂ) q (contentVec T) S
  have hsum : ∀ ν : PartitionIndex q, ∑ R : SYT ν.1, φ (contentVec R) = if ν = μ then 1 else 0 := by
    intro ν
    have hz : ∀ R : SYT ν.1, (∃ i < q, contentVec R i ≠ contentVec T i) → φ (contentVec R) = 0 :=
      fun R => hS _ (List.mem_map.2 ⟨⟨ν, R⟩, mem_toList.2 (mem_univ _), rfl⟩)
    have hcard : ν.1.cells.card = μ.1.cells.card := ν.2.trans μ.2.symm
    have heq : ∀ R : SYT ν.1, (¬ ∃ i < q, contentVec R i ≠ contentVec T i) →
        ∃ e : ν.1 = μ.1, e ▸ R = T := fun R hR => by
      push_neg at hR
      exact eq_of_contentVec_eq hcard R T fun i hi => hR i (hi.trans_eq ν.2)
    split_ifs with h
    · subst h
      rw [sum_eq_single T, ht]
      · intro R _ hRT
        refine hz R (by_contra fun hR => ?_)
        obtain ⟨_, h2⟩ := heq R hR
        exact hRT h2
      · exact fun h => absurd (mem_univ _) h
    · refine sum_eq_zero fun R _ => hz R (by_contra fun hR => ?_)
      obtain ⟨e, -⟩ := heq R hR
      exact h (Subtype.ext e)
  -- the coefficient of the identity from `S_q`
  have h1 := factorial_mul_coeff_one q (y * restr q (J ^ l))
  have hcen : ∀ τ σ, (restr q (J ^ l)).coeff (τ * σ * τ⁻¹) = (restr q (J ^ l)).coeff σ := fun τ σ => by
    rw [restr_apply, restr_apply]; exact pow_jucysMurphy_last_conj l τ σ
  simp only [trace_mul_central _ y _ hcen, hy.trace, hsum, mul_ite, mul_one, mul_zero,
    sum_ite_eq', mem_univ, if_true, restr_apply] at h1
  -- the coefficient of the identity from `S_{q+1}`
  have h2 := factorial_mul_coeff_one (q + 1) (inclAlg q y * J ^ l)
  have hJ : ActsBy (q + 1) (inclAlg q y * J ^ l) (φ * (fun c => (c q : ℂ)) ^ l) :=
    hy'.mul ((actsBy_jucysMurphy (Fin.last q)).pow l)
  simp only [hJ.trace] at h2
  rw [coeff_one_inclAlg_mul, Nat.factorial_succ, Nat.cast_mul, mul_assoc, h1] at h2
  push_cast at h2
  rw [← mul_assoc] at h2
  refine h2.trans ?_
  classical
  let f : {ν : YoungDiagram // ν.cells.card = q} → (ℕ × ℕ) → ℂ := fun ν s =>
    if ν = μ then (finrank ℂ (SpechtSubmodule (k := ℂ) (addCellOrSelf ν.1 s)) : ℂ) *
      (cellContent s : ℂ) ^ l else 0
  have h3 := sum_corner_eq_sum_addable q f
  have h4 : ∑ ν : {ν : YoungDiagram // ν.cells.card = q},
      ∑ s : {s : ℕ × ℕ // IsAddableCell ν.1 s}, f ν s.1 =
      ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
        (finrank ℂ (SpechtSubmodule (k := ℂ) (addCell μ.1 s.1 s.2)) : ℂ) *
          (cellContent s.1 : ℂ) ^ l := by
    refine (Fintype.sum_eq_single μ fun ν hν => sum_eq_zero fun s _ => if_neg hν).trans ?_
    refine sum_congr rfl fun s _ => (if_pos rfl).trans ?_
    have hs : addCellOrSelf μ.1 s.1 = addCell μ.1 s.1 s.2 := addCellOrSelf_of s.2
    rw [hs]
  rw [← h4, ← h3]
  refine Fintype.sum_equiv (Equiv.refl _) _ _ fun L => ?_
  have hL : L.1.cells.card = q + 1 := L.2
  let b := Equiv.ofBijective _
    ⟨branchInv_injective (μ := L.1), branchInv_surjective (by omega)⟩
  rw [← b.sum_comp, Fintype.sum_sigma, mul_sum]
  refine Fintype.sum_equiv (Equiv.refl _) _ _ fun c => ?_
  have he : (eraseCorner L.1 c.1 c.2).cells.card = q := by
    have := card_eraseCorner L.1 c.1 c.2; omega
  have h5 : ∀ R : SYT (eraseCorner L.1 c.1 c.2),
      (φ * (fun c : ℕ → ℤ => (c q : ℂ)) ^ l) (contentVec (b ⟨c, R⟩)) =
        φ (contentVec R) * (cellContent c.1 : ℂ) ^ l := fun R => by
    rw [Pi.mul_apply, Pi.pow_apply]
    congr 1
    · exact hφ _ _ fun i hi => contentVec_insertMax c.1 c.2 R (by omega)
    · exact congrArg (fun z : ℤ => (z : ℂ) ^ l) (contentVec_insertMax_top c.1 c.2 R hL.symm)
  have h8 := hsum ⟨eraseCorner L.1 c.1 c.2, he⟩
  rw [Fintype.sum_congr _ _ h5, ← sum_mul]
  change _ = ite _ _ _
  have h6 : addCellOrSelf (eraseCorner L.1 c.1 c.2) c.1 = L.1 := by
    rw [addCellOrSelf_of (isAddableCell_eraseCorner c.1 c.2), addCell_eraseCorner]
  have h6' := congrArg (fun ν => (finrank ℂ (SpechtSubmodule (k := ℂ) ν) : ℂ)) h6
  by_cases h7 : (⟨eraseCorner L.1 c.1 c.2, he⟩ : PartitionIndex q) = μ
  · refine Eq.trans ?_ (if_pos h7).symm
    rw [h8.trans (if_pos h7), one_mul]
    exact congrArg (· * (cellContent c.1 : ℂ) ^ l) h6'.symm
  · refine Eq.trans ?_ (if_neg h7).symm
    rw [h8.trans (if_neg h7), zero_mul, mul_zero]

end QOU.BraidKnot.GelfandZetlinTrace
