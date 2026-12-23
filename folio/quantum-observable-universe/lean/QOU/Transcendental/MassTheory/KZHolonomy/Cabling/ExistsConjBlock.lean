import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsConjMovers
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.OuterMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.InnerMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.OuterCoefZero
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.InnerCoefZero
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CommuteOuter
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CommuteInner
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
(`commute_outer`, `commute_inner`).

Archimedean step: T3 `exists_conj_block`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.CableBraid (len)

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A} [CompleteSpace A]

/-- **The monodromy of small blocks.** -/
theorem exists_conj_block (hΩ : General.PairFourT Ω) (hρ : General.Equivariant ρ Ω) (κ : ℂ)
    (hD : NonResonant (κ • General.clusterSum Prod.fst Ω)) :
    ∃ C : Aˣ,
      (∀ j : Fin m, psiOf (m := len m k) (strandRep ρ) (strands Ω) κ (outerPerm (adjSwap j)) =
        C * (kzBraidRepOf (General.blockSum_fourT hΩ) κ (General.blockSum_equivariant hρ) (σ j) : A) *
          (C⁻¹ : Aˣ) * psiOf (m := len m k) (strandRep ρ) (strands Ω) κ 1) ∧
      (∀ (a : Fin (m + 1)) (i : Fin k),
        psiOf (m := len m k) (strandRep ρ) (strands Ω) κ (innerPermAt a (adjSwap i)) =
        C * (kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) : A) *
          (C⁻¹ : Aˣ) * psiOf (m := len m k) (strandRep ρ) (strands Ω) κ 1) ∧
      ∀ Y : A, (∀ x y, Commute Y (Ω x y)) → Commute Y (C : A) := by
  have hD' : NonResonant (κ • clusterSum bk (strands Ω)) := by rwa [clusterSum_strands]
  have hz : Chamber (basePt (1 : Equiv.Perm (Fin (len m k + 1)))) :=
    fun x y hxy => by simpa [basePt] using hxy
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
  obtain ⟨C, hC, hCc⟩ := exists_conj_movers (strands_fourT hΩ) (strands_equivariant hρ) κ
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
      rw [clusterSum_strands]
      rintro (j | ⟨a, i⟩)
      · show Commute (strandRep ρ (outerPerm (adjSwap j)) * genFundOf (General.blockSum_fourT hΩ) κ j 1) _
        rw [eo]
        exact (commute_outer hΩ hρ κ j).symm.smul_right κ
      · show Commute (strandRep ρ (innerPermAt a (adjSwap i)) * genFundOf (innerRes_fourT hΩ a) κ i 1) _
        rw [ei]
        exact (commute_inner hΩ hρ κ a i).symm.smul_right κ)
    hz
  refine ⟨C, fun j => ?_, fun a i => ?_, fun Y hY => hCc Y fun _ _ => hY _ _⟩
  · rw [← eo]; exact hC (Sum.inl j)
  · rw [← ei]; exact hC (Sum.inr (a, i))

end KZHolonomy.Cabling
