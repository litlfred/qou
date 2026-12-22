import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.BlockMovers
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolCommute
import HeckeTemperleyLieb.CableBraidBlocks

/-!
# The monodromy of small blocks is the monodromy of the block residues

Residues `Ω` on the strands `Fin (m+1) × Fin (k+1)` (`m+1` blocks of `k+1` strands) satisfying the
4T relations and permuted by `ρ`. Let `Ψ` be the flat section of the KZ connection of all
`(m+1)(k+1)` strands (`psiOf`), and suppose that the residue of the collision of the strands in
their blocks, `D = κ Σ_{in-block x ≠ y} Ω_xy`, is non-resonant.

**`exists_conj_block`**: there is one unit `C` such that for every `j`, `a`, `i`

* `Ψ(w_j) = C · θ_B(σ_j) · C⁻¹ · Ψ(1)`, where `w_j` exchanges the blocks `j` and `j+1`, and `θ_B` is the
  KZ representation on `m+1` strands with the block residues `B(P,Q) = Σ Ω_{(P,i),(Q,j)}`;
* `Ψ(s) = C · θ_a(σ_i) · C⁻¹ · Ψ(1)`, where `s` exchanges the strands `i`, `i+1` of block `a`, and
  `θ_a` is the KZ representation on the `k+1` strands of block `a`.

The coefficient of the KZ equation along `outerMover j` at cluster size `0` is the KZ form of the
block residues along the half-turn (`outer_coef_zero`); along `innerMover a i` it is the KZ form of the
residues of block `a` (`inner_coef_zero`). Both commute with `D`
(`MathlibExt.KZHolonomy.ClusterResidueCommute`).
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.CableBraid (len)

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

variable {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

omit [CompleteSpace A] in
theorem clusterResidue_block (κ : ℂ) :
    clusterResidue bk (strands Ω) κ = κ • General.clusterSum Prod.fst Ω := by
  unfold clusterResidue General.kzOpOf General.clusterSum
  congr 1
  rw [← finProdFinEquiv.sum_comp]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← finProdFinEquiv.sum_comp]
  refine Finset.sum_congr rfl fun q _ => ?_
  simp only [bk_mk, strands, Equiv.symm_apply_apply, EmbeddingLike.apply_eq_iff_eq]
  by_cases h : p.1 = q.1 <;> by_cases h' : p = q <;> simp [h, h']

omit [CompleteSpace A] in
theorem outer_coef_zero (κ : ℂ) (j : Fin m) (t : ℝ) :
    (outerMover (k := k) j).coef (strands Ω) κ t 0 =
      kzFormOf (General.blockSum Ω) κ (genPath j t) (genPath' j t) := by
  have hd : ∀ x y, (outerMover (k := k) j).dlog 0 t x y =
      dlogPair (genPath j t) (genPath' j t) (bk x) (bk y) := fun x y => by
    unfold Mover.dlog dlogPair
    split_ifs with h
    · simp [outerMover, h]
    · simp [Mover.path, Mover.path', outerMover]
  rw [kzFormOf_apply, Mover.coef]
  congr 1
  simp only [General.kzOpOf, hd, General.blockSum, Finset.smul_sum]
  rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun P _ => ?_
  rw [Finset.sum_comm]
  rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun Q _ => ?_
  rw [Finset.sum_comm]
  simp only [bk_mk, strands, Equiv.symm_apply_apply]

omit [CompleteSpace A] in
theorem inner_coef_zero (κ : ℂ) (a : Fin (m + 1)) (i : Fin k) (t : ℝ) :
    (innerMover a i).coef (strands Ω) κ t 0 =
      kzFormOf (innerRes Ω a) κ (genPath i t) (genPath' i t) := by
  have hd : ∀ x y, (innerMover a i).dlog 0 t x y = if bk x = a then if bk y = a then
      dlogPair (genPath i t) (genPath' i t) (ps x) (ps y) else 0 else 0 := fun x y => by
    unfold Mover.dlog dlogPair
    split_ifs with h1 h2 h3 h4 h5 <;>
      simp_all [Mover.path', innerMover]
  rw [kzFormOf_apply, Mover.coef]
  congr 1
  simp only [General.kzOpOf, hd]
  rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type, Finset.sum_eq_single a ?_ (by simp)]
  · refine Finset.sum_congr rfl fun s _ => ?_
    rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type, Finset.sum_eq_single a ?_ (by simp)]
    · simp [strands, innerRes]
    · intro b _ hb
      simp [hb]
  · intro b _ hb
    simp [hb]

theorem commute_outer (hΩ : General.PairFourT Ω) (hρ : General.Equivariant ρ Ω) (κ : ℂ)
    (j : Fin m) :
    Commute (General.clusterSum Prod.fst Ω)
      (kzBraidRepOf (General.blockSum_fourT hΩ) κ (General.blockSum_equivariant hρ) (σ j) : A) := by
  rw [kzBraidRepOf_σ]
  refine Commute.mul_right (General.commute_clusterSum_perm hρ (π := General.blockPerm (adjSwap j))
    fun x y => (adjSwap j).injective.eq_iff).symm
    (IsFundSol.commute (continuousOn_genCoeffOf (General.blockSum_fourT hΩ) κ j)
      (genFundOf_spec (General.blockSum_fourT hΩ) κ j) (fun t _ => ?_) 1 ⟨zero_le_one, le_rfl⟩)
  rw [kzFormOf_apply]
  refine (Commute.sum_right _ _ _ fun P _ => Commute.sum_right _ _ _ fun Q _ => ?_).smul_right κ
  by_cases h : P = Q
  · subst h; simp [dlogPair]
  · exact (General.commute_clusterSum_blockSum hΩ h).smul_right _

theorem commute_inner (hΩ : General.PairFourT Ω) (hρ : General.Equivariant ρ Ω) (κ : ℂ)
    (a : Fin (m + 1)) (i : Fin k) :
    Commute (General.clusterSum Prod.fst Ω)
      (kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) : A) := by
  rw [kzBraidRepOf_σ]
  refine Commute.mul_right (General.commute_clusterSum_perm hρ (π := innerHom a (adjSwap i))
    fun x y => by simp only [innerHom_apply]).symm
    (IsFundSol.commute (continuousOn_genCoeffOf (innerRes_fourT hΩ a) κ i)
      (genFundOf_spec (innerRes_fourT hΩ a) κ i) (fun t _ => ?_) 1 ⟨zero_le_one, le_rfl⟩)
  rw [kzFormOf_apply]
  refine (Commute.sum_right _ _ _ fun s _ => Commute.sum_right _ _ _ fun u _ => ?_).smul_right κ
  by_cases h : s = u
  · subst h; simp [dlogPair]
  · exact (General.commute_clusterSum_of_same (b := Prod.fst) (s := (a, s)) (t := (a, u)) hΩ rfl
      (by simp [h])).symm.smul_right _

theorem chamber_basePt (n : ℕ) : Chamber (basePt (1 : Equiv.Perm (Fin (n + 1)))) :=
  fun x y hxy => by simpa [basePt] using hxy

/-- **The monodromy of small blocks.** -/
theorem exists_conj_block (hΩ : General.PairFourT Ω) (hρ : General.Equivariant ρ Ω) (κ : ℂ)
    (hD : NonResonant (κ • General.clusterSum Prod.fst Ω)) :
    ∃ C : Aˣ,
      (∀ j : Fin m, psiOf (m := len m k) (strandRep ρ) (strands Ω) κ (outerPerm (adjSwap j)) =
        C * (kzBraidRepOf (General.blockSum_fourT hΩ) κ (General.blockSum_equivariant hρ) (σ j) : A) *
          (C⁻¹ : Aˣ) * psiOf (m := len m k) (strandRep ρ) (strands Ω) κ 1) ∧
      ∀ (a : Fin (m + 1)) (i : Fin k),
        psiOf (m := len m k) (strandRep ρ) (strands Ω) κ (innerPermAt a (adjSwap i)) =
        C * (kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) : A) *
          (C⁻¹ : Aˣ) * psiOf (m := len m k) (strandRep ρ) (strands Ω) κ 1 := by
  have hD' : NonResonant (clusterResidue bk (strands Ω) κ) := by rwa [clusterResidue_block]
  let μ : Fin m ⊕ (Fin (m + 1) × Fin k) → Mover (bk (m := m) (k := k)) off :=
    Sum.elim outerMover fun p => innerMover p.1 p.2
  let U : Fin m ⊕ (Fin (m + 1) × Fin k) → ℝ → A :=
    Sum.elim (genFundOf (General.blockSum_fourT hΩ) κ)
      fun p => genFundOf (innerRes_fourT hΩ p.1) κ p.2
  have eo : ∀ j, strandRep ρ (outerPerm (adjSwap j)) *
      genFundOf (General.blockSum_fourT hΩ) κ j 1 =
      (kzBraidRepOf (General.blockSum_fourT hΩ) κ (General.blockSum_equivariant hρ) (σ j) : A) :=
    fun j => by rw [strandRep_outer, kzBraidRepOf_σ]; rfl
  have ei : ∀ a i, strandRep ρ (innerPermAt a (adjSwap i)) *
      genFundOf (innerRes_fourT hΩ a) κ i 1 =
      (kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) : A) :=
    fun a i => by rw [kzBraidRepOf_σ]; rfl
  obtain ⟨C, hC⟩ := exists_conj_movers (strands_fourT hΩ) (strands_equivariant hρ) κ
    isClustering_block hD' μ (U₀ := U)
    (by
      rintro (j | ⟨a, i⟩)
      · exact outer_mem_region j
      · exact inner_mem_region a i)
    (by
      rintro (j | ⟨a, i⟩)
      · show IsFundSol (fun t => (outerMover j).coef (strands Ω) κ t 0) _
        simp only [outer_coef_zero]
        exact genFundOf_spec (General.blockSum_fourT hΩ) κ j
      · show IsFundSol (fun t => (innerMover a i).coef (strands Ω) κ t 0) _
        simp only [inner_coef_zero]
        exact genFundOf_spec (innerRes_fourT hΩ a) κ i)
    (by
      rw [clusterResidue_block]
      rintro (j | ⟨a, i⟩)
      · show Commute (strandRep ρ (outerPerm (adjSwap j)) * genFundOf (General.blockSum_fourT hΩ) κ j 1) _
        rw [eo]
        exact (commute_outer hΩ hρ κ j).symm.smul_right κ
      · show Commute (strandRep ρ (innerPermAt a (adjSwap i)) * genFundOf (innerRes_fourT hΩ a) κ i 1) _
        rw [ei]
        exact (commute_inner hΩ hρ κ a i).symm.smul_right κ)
    (chamber_basePt (len m k))
  refine ⟨C, fun j => ?_, fun a i => ?_⟩
  · rw [← eo]; exact hC (Sum.inl j)
  · rw [← ei]; exact hC (Sum.inr (a, i))

end KZHolonomy.Cabling
