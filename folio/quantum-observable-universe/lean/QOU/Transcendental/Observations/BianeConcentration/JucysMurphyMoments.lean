/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Observations.BianeConcentration.ContentVectorShape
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

/-- `S_q` as the stabiliser of the last point in `S_{q+1}`. -/
noncomputable def incl (q : ℕ) : Perm (Fin q) →* Perm (Fin (q + 1)) :=
  Perm.viaEmbeddingHom (Fin.castSuccEmb : Fin q ↪ Fin (q + 1))

theorem incl_castSucc {q : ℕ} (σ : Perm (Fin q)) (i : Fin q) :
    incl q σ i.castSucc = (σ i).castSucc :=
  Perm.viaEmbedding_apply σ (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) i

theorem incl_last {q : ℕ} (σ : Perm (Fin q)) : incl q σ (Fin.last q) = Fin.last q := by
  refine Perm.viaEmbedding_apply_of_notMem σ (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) _ ?_
  rintro ⟨i, hi⟩
  exact (Fin.castSucc_lt_last i).ne hi

theorem incl_injective (q : ℕ) : Function.Injective (incl q) :=
  Perm.viaEmbeddingHom_injective _

theorem incl_swap {q : ℕ} (i j : Fin q) : incl q (swap i j) = swap i.castSucc j.castSucc := by
  refine Equiv.ext fun x => ?_
  refine Fin.lastCases ?_ (fun x => ?_) x
  · rw [incl_last, swap_apply_of_ne_of_ne (Fin.castSucc_lt_last i).ne' (Fin.castSucc_lt_last j).ne']
  · rw [incl_castSucc]
    simp only [swap_apply_def, Fin.castSucc_inj]
    split_ifs <;> rfl

variable {k : Type} [Field k] [CharZero k]

/-- The embedding of group algebras. -/
noncomputable def inclAlg (q : ℕ) : MonoidAlgebra k (Perm (Fin q)) →ₐ[k] MonoidAlgebra k (Perm (Fin (q + 1))) :=
  mapDomainAlgHom k k (incl q)

omit [CharZero k] in
theorem inclAlg_single {q : ℕ} (g : Perm (Fin q)) (r : k) :
    inclAlg q (single g r) = single (incl q g) r :=
  Finsupp.mapDomain_single

omit [CharZero k] in
theorem inclAlg_jucysMurphy {q : ℕ} (i : Fin q) :
    inclAlg (k := k) q (jucysMurphy q i) = jucysMurphy (q + 1) i.castSucc := by
  rw [jucysMurphy, jucysMurphy, map_sum]
  have h1 : ∀ j : Fin q, inclAlg (k := k) q (single (swap j i) 1) =
      single (swap j.castSucc i.castSucc) 1 := fun j => by
    rw [inclAlg_single, incl_swap]
  simp only [h1]
  refine sum_nbij Fin.castSucc ?_ (Fin.castSucc_injective q).injOn ?_ fun _ _ => rfl
  · intro j hj
    simpa using hj
  · intro j hj
    have hj' : j.val < i.val := by simpa using hj
    exact ⟨⟨j.val, by omega⟩, by simpa using hj', rfl⟩

/-! ### A diagonal element that isolates one content vector -/

theorem exists_separating (q : ℕ) (t : ℕ → ℤ) (S : List (ℕ → ℤ)) :
    ∃ (y : MonoidAlgebra k (Perm (Fin q))) (φ : (ℕ → ℤ) → k), ActsBy q y φ ∧
      ActsBy (q + 1) (inclAlg q y) φ ∧ φ t = 1 ∧ (∀ a b, (∀ i < q, a i = b i) → φ a = φ b) ∧
      ∀ s ∈ S, (∃ i < q, s i ≠ t i) → φ s = 0 := by
  induction S with
  | nil =>
    refine ⟨1, 1, actsBy_one q, ?_, rfl, fun _ _ _ => rfl, fun s hs => absurd hs List.not_mem_nil⟩
    rw [map_one]; exact actsBy_one _
  | cons s S ih =>
    obtain ⟨y, φ, h1, h2, h3, h4, h5⟩ := ih
    by_cases hs : ∃ i < q, s i ≠ t i
    · obtain ⟨i, hi, hne⟩ := hs
      have hne' : ((t i : k) - s i) ≠ 0 := by
        rw [sub_ne_zero]; exact_mod_cast hne.symm
      let a : k := ((t i : k) - s i)⁻¹
      refine ⟨a • (jucysMurphy q ⟨i, hi⟩ - algebraMap k _ (s i : k)) * y,
        (fun c => a * ((c i : k) - s i)) * φ, ((actsBy_jucysMurphy ⟨i, hi⟩).affine a _).mul h1,
        ?_, ?_, fun b c hbc => ?_, fun r hr hrt => ?_⟩
      · rw [map_mul, map_smul, map_sub, AlgHom.commutes, inclAlg_jucysMurphy]
        exact ((actsBy_jucysMurphy (Fin.castSucc ⟨i, hi⟩)).affine a _).mul h2
      · rw [Pi.mul_apply, h3, mul_one]; exact inv_mul_cancel₀ hne'
      · rw [Pi.mul_apply, Pi.mul_apply, h4 b c hbc, hbc i hi]
      · rw [Pi.mul_apply]
        rcases List.mem_cons.1 hr with rfl | hr
        · rw [sub_self, mul_zero, zero_mul]
        · rw [h5 r hr hrt, mul_zero]
    · refine ⟨y, φ, h1, h2, h3, h4, fun r hr hrt => ?_⟩
      rcases List.mem_cons.1 hr with rfl | hr
      · exact absurd hrt hs
      · exact h5 r hr hrt

/-! ### Restriction to `S_q` -/

/-- Restriction of functions from `S_{q+1}` to `S_q`. -/
noncomputable def restr (q : ℕ) (z : MonoidAlgebra k (Perm (Fin (q + 1)))) :
    MonoidAlgebra k (Perm (Fin q)) :=
  ∑ σ : Perm (Fin q), single σ (z (incl q σ))

omit [CharZero k] in
theorem restr_apply {q : ℕ} (z : MonoidAlgebra k (Perm (Fin (q + 1)))) (σ : Perm (Fin q)) :
    restr q z σ = z (incl q σ) := by
  rw [restr, Finsupp.finset_sum_apply, sum_eq_single σ]
  · exact Finsupp.single_eq_same
  · exact fun τ _ h => Finsupp.single_eq_of_ne h.symm
  · exact fun h => absurd (mem_univ _) h

omit [CharZero k] in
theorem coeff_one_inclAlg_mul {q : ℕ} (y : MonoidAlgebra k (Perm (Fin q)))
    (z : MonoidAlgebra k (Perm (Fin (q + 1)))) : (inclAlg q y * z) 1 = (y * restr q z) 1 := by
  induction y using MonoidAlgebra.induction_linear with
  | zero => rw [map_zero, zero_mul, zero_mul]; rfl
  | add a b ha hb =>
    rw [map_add, add_mul, add_mul]
    exact congrArg₂ (· + ·) ha hb
  | single g r =>
    rw [inclAlg_single, single_mul_apply, single_mul_apply,
      restr_apply, map_mul (incl q), map_inv (incl q), map_one (incl q)]

omit [CharZero k] in
theorem conj_jucysMurphy_last {q : ℕ} (τ : Perm (Fin q)) :
    single (incl q τ) (1 : k) * jucysMurphy (q + 1) (Fin.last q) =
      jucysMurphy (q + 1) (Fin.last q) * single (incl q τ) 1 := by
  rw [jucysMurphy, mul_sum, sum_mul]
  have hu : (univ.filter fun j : Fin (q + 1) => j.val < (Fin.last q).val) =
      univ.map (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) := by
    ext j
    simp only [mem_filter, mem_univ, true_and, mem_map]
    refine ⟨fun h => ⟨⟨j.val, h⟩, rfl⟩, ?_⟩
    rintro ⟨i, rfl⟩
    exact i.2
  rw [hu, sum_map, sum_map]
  refine Fintype.sum_equiv τ _ _ fun j => ?_
  rw [single_mul_single, single_mul_single]
  congr 1
  change incl q τ * swap j.castSucc (Fin.last q) = swap (τ j).castSucc (Fin.last q) * incl q τ
  have h := Equiv.swap_apply_apply (incl q τ) j.castSucc (Fin.last q)
  rw [incl_castSucc, incl_last] at h
  rw [h, inv_mul_cancel_right]

omit [CharZero k] in
/-- Powers of the last Jucys–Murphy element are invariant under conjugation by `S_q`. -/
theorem pow_jucysMurphy_last_conj {q : ℕ} (l : ℕ) (τ σ : Perm (Fin q)) :
    (jucysMurphy (k := k) (q + 1) (Fin.last q) ^ l) (incl q (τ * σ * τ⁻¹)) =
      (jucysMurphy (k := k) (q + 1) (Fin.last q) ^ l) (incl q σ) := by
  have h : Commute (single (incl q τ) (1 : k)) (jucysMurphy (q + 1) (Fin.last q) ^ l) :=
    Commute.pow_right (conj_jucysMurphy_last τ) l
  have h1 := congrArg (fun f : MonoidAlgebra k _ => f (incl q τ * incl q σ)) h.eq
  simp only [single_mul_apply, mul_single_apply, one_mul, mul_one, inv_mul_cancel_left] at h1
  rw [map_mul (incl q), map_mul (incl q), map_inv, h1]

/-! ### The moment identity -/

open MathlibExt.CharacterSecondMoment (nchar)

theorem finrank_specht_ne_zero (μ : YoungDiagram) :
    (finrank ℂ (SpechtSubmodule (k := ℂ) μ) : ℂ) ≠ 0 := by
  haveI := spechtSubmodule_nontrivial (k := ℂ) μ
  exact Nat.cast_ne_zero.2 finrank_pos.ne'

/-- A class function acts on `S^ν` by a scalar. -/
theorem trace_mul_central {q : ℕ} (ν : PartitionIndex q) (y f : MonoidAlgebra ℂ (Perm (Fin q)))
    (hf : ∀ τ σ, f (τ * σ * τ⁻¹) = f σ) :
    LinearMap.trace ℂ _ ((spechtRepAt (k := ℂ) ν.2).asAlgebraHom (y * f)) =
      (∑ σ, f σ * nchar (spechtRepAt (k := ℂ) ν.2) σ) *
        LinearMap.trace ℂ _ ((spechtRepAt (k := ℂ) ν.2).asAlgebraHom y) := by
  set ρ := spechtRepAt (k := ℂ) ν.2
  haveI := spechtSubmodule_nontrivial (k := ℂ) ν.1
  have hfs : ρ.asAlgebraHom f = ∑ σ, f σ • ρ σ := by
    rw [Representation.asAlgebraHom_def, MonoidAlgebra.lift_apply, Finsupp.sum_fintype]
    exact fun _ => zero_smul _ _
  have hG : (Fintype.card (Perm (Fin q)) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  have h1 : (Fintype.card (Perm (Fin q)) : ℂ) • ρ.asAlgebraHom f =
      (Fintype.card (Perm (Fin q)) : ℂ) • (∑ σ, f σ * nchar ρ σ) • 1 := by
    calc _ = ∑ τ : Perm (Fin q), ∑ σ, f σ • ρ (τ * σ * τ⁻¹) := by
          rw [Nat.cast_smul_eq_nsmul, ← card_univ, ← sum_const]
          refine sum_congr rfl fun τ _ => ?_
          rw [hfs]
          exact Fintype.sum_equiv (MulAut.conj τ⁻¹).toEquiv _ _ fun σ => by
            have h2 : (MulAut.conj τ⁻¹).toEquiv σ = τ⁻¹ * σ * τ := by simp
            have h3 : τ * (τ⁻¹ * σ * τ) * τ⁻¹ = σ := by group
            have h4 : f (τ⁻¹ * σ * τ) = f σ := by simpa using hf τ⁻¹ σ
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
        ∑ σ : Perm (Fin q), (jucysMurphy (k := ℂ) (q + 1) (Fin.last q) ^ l) (incl q σ) *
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
  have hcen : ∀ τ σ, restr q (J ^ l) (τ * σ * τ⁻¹) = restr q (J ^ l) σ := fun τ σ => by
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
  rw [Fintype.sum_congr _ _ h5, ← sum_mul, hsum ⟨eraseCorner L.1 c.1 c.2, he⟩]
  change _ = ite _ _ _
  have h6 : addCellOrSelf (eraseCorner L.1 c.1 c.2) c.1 = L.1 := by
    rw [addCellOrSelf_of (isAddableCell_eraseCorner c.1 c.2), addCell_eraseCorner]
  simp only [Equiv.refl_apply]
  split_ifs with h7
  · rw [one_mul, h6]
  · rw [zero_mul, mul_zero]

end QOU.BraidKnot.GelfandZetlinTrace
