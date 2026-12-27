import QOU.BraidsAndKnots.CupRingKoszulTail
import QOU.BraidsAndKnots.CupChangeOfGenerators
import Mathlib.RingTheory.LocalRing.Module
import Mathlib.RingTheory.LocalProperties.Projective
import Mathlib.RingTheory.Localization.BaseChange

/-!
# Zhang's Hilbert series over a local ring

`A_E = R⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)`, `n = m + 2`, with an invertible coefficient table `E`
(a table `F` with `E F = 1`). Over a local ring `R` every graded piece `Q E d` is free, of rank
the coefficient `h_d` of `1/(1 − n t + t²)` (`free_and_rank`).

The proof runs Zhang's sequence `Q_d → Q_{d+1}ⁿ → Q_{d+2} → 0`, exact over every commutative
ring (`CupRingKoszulTail.exact_ψ_φ`), up the degrees. If `Q_d` and `Q_{d+1}` are free of ranks
`h_d`, `h_{d+1}`, tensor the sequence with the residue field `κ`. Over `κ` the last term has
dimension at most `h_{d+2} = n h_{d+1} − h_d`, because it is a quotient of the degree-`(d+2)`
piece of the residue algebra (`CupRingKoszulTail.baseChange_surjective`), whose dimension is
`h_{d+2}` by Zhang's theorem over a field
(`CupChangeOfGenerators.cupHilbert_hilb_of_rightInv`). Counting dimensions, the first map is
injective after tensoring with `κ`, and Mathlib's local criterion
(`Module.free_of_lTensor_residueField_injective`) makes `Q_{d+2}` free.

Reference: J. J. Zhang, *Non-Noetherian regular rings of dimension 2*,
Proc. AMS 126 (1998), the field case.
-/

namespace QOU.BraidsAndKnots.CupRingDetUnit

open QOU.BraidsAndKnots.CupRingKoszulTail QOU.BraidsAndKnots.CupChangeOfGenerators
  QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.BraidsAndKnots.CupRingPiece TensorProduct Module

variable {m : ℕ} {R : Type*} [CommRing R]

section Local

variable [IsLocalRing R] [DecidableEq (AlgebraicClosure (IsLocalRing.ResidueField R))]
  (E F : Fin (m + 2) → Fin (m + 2) → R)

local notation "κ" => IsLocalRing.ResidueField R

/-- The Hilbert function of the residue algebra. -/
noncomputable def hres (d : ℕ) : ℤ :=
  hilb (fun i j => algebraMap R κ (E i j)) d

variable {E F} in
theorem cupHilbert_hres (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) :
    CupHilbert ((m + 2 : ℕ) : ℤ) (hres E) := by
  refine cupHilbert_hilb_of_rightInv _ (fun i j => algebraMap R κ (F i j)) fun i l => ?_
  simp only [← map_mul, ← map_sum, hEF]
  split_ifs <;> simp

omit [DecidableEq (AlgebraicClosure κ)] in
/-- Over the residue field, the degree-`d` piece has dimension at most `h_d`. -/
theorem finrank_tensor_le (d : ℕ) :
    (finrank κ (κ ⊗[R] Q E d) : ℤ) ≤ hres E d := by
  have h := LinearMap.finrank_range_le (baseChange (S := κ) E d)
  rw [LinearMap.range_eq_top.2 (baseChange_surjective E d), finrank_top] at h
  rw [hres, hilb, ← (qEquivPiece _ d).finrank_eq]
  exact_mod_cast h

variable {E F} in
/-- **One step up the degrees.** -/
theorem step (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) (d : ℕ)
    [Module.Free R (Q E d)] [Module.Free R (Q E (d + 1))]
    (rM : (finrank R (Q E d) : ℤ) = hres E d)
    (rN : (finrank R (Q E (d + 1)) : ℤ) = hres E (d + 1)) :
    Module.Free R (Q E (d + 2)) ∧ (finrank R (Q E (d + 2)) : ℤ) = hres E (d + 2) := by
  have hst := (cupHilbert_hres hEF).step d
  have hex := exact_ψ_φ E d
  have hg := φ_surjective E d
  have hexk : Function.Exact ((ψ E d).baseChange κ) ((φ E d).baseChange κ) := by
    rw [LinearMap.baseChange_eq_ltensor, LinearMap.baseChange_eq_ltensor]
    exact lTensor_exact κ hex hg
  have hgk : Function.Surjective ((φ E d).baseChange κ) := by
    rw [LinearMap.baseChange_eq_ltensor]
    exact LinearMap.lTensor_surjective κ hg
  have dM : finrank κ (κ ⊗[R] Q E d) = finrank R (Q E d) := finrank_baseChange
  have dN : finrank κ (κ ⊗[R] (Fin (m + 2) → Q E (d + 1))) =
      (m + 2) * finrank R (Q E (d + 1)) := by
    rw [finrank_baseChange, finrank_pi_fintype]
    simp
  have dP := finrank_tensor_le E (d + 2)
  have h1 := LinearMap.finrank_range_add_finrank_ker ((ψ E d).baseChange κ)
  have h2 := LinearMap.finrank_range_add_finrank_ker ((φ E d).baseChange κ)
  rw [LinearMap.range_eq_top.2 hgk, finrank_top, hexk.linearMap_ker_eq] at h2
  rw [dM] at h1
  rw [dN] at h2
  zify at h1 h2
  rw [rM] at h1
  rw [rN] at h2
  push_cast at hst h2
  have hk : finrank κ (LinearMap.ker ((ψ E d).baseChange κ)) = 0 := by
    have : (finrank κ (LinearMap.ker ((ψ E d).baseChange κ)) : ℤ) ≤ 0 := by linarith
    omega
  have hinj : Function.Injective ((ψ E d).lTensor κ) := by
    rw [← LinearMap.baseChange_eq_ltensor, ← LinearMap.ker_eq_bot]
    exact Submodule.finrank_eq_zero.1 hk
  have hfree : Module.Free R (Q E (d + 2)) :=
    Module.free_of_lTensor_residueField_injective (ψ E d) (φ E d) hg hex hinj
  refine ⟨hfree, ?_⟩
  rw [← finrank_baseChange (R := κ)]
  linarith

variable {E F} in
/-- **Zhang's Hilbert series over a local ring.** Every graded piece is free, of rank `h_d`. -/
theorem free_and_rank (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) (d : ℕ) :
    Module.Free R (Q E d) ∧ Module.Free R (Q E (d + 1)) ∧
      (finrank R (Q E d) : ℤ) = hres E d ∧ (finrank R (Q E (d + 1)) : ℤ) = hres E (d + 1) := by
  have hH := cupHilbert_hres hEF
  induction d with
  | zero =>
    let e0 : Q E 0 ≃ₗ[R] T (m + 2) R 0 := Submodule.quotEquivOfEqBot _ rfl
    let e1 : Q E 1 ≃ₗ[R] T (m + 2) R 1 := Submodule.quotEquivOfEqBot _ rfl
    refine ⟨Module.Free.of_equiv e0.symm, Module.Free.of_equiv e1.symm, ?_, ?_⟩
    · rw [e0.finrank_eq, finrank_finsupp_self, hH.zero]; simp
    · rw [e1.finrank_eq, finrank_finsupp_self, hH.one]; simp
  | succ d ih =>
    obtain ⟨hM, hN, rM, rN⟩ := ih
    obtain ⟨hP, rP⟩ := step hEF d rM rN
    exact ⟨hN, hP, rN, rP⟩

variable {E F} in
/-- **Zhang's Hilbert series for the cup algebra over a local ring.** Each graded piece of
`A_E` is free, and the ranks are the coefficients of `1/(1 − (m+2) t + t²)`. -/
theorem cupHilbert_local (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) :
    (∀ d, Module.Free R (piece E d)) ∧
      CupHilbert ((m + 2 : ℕ) : ℤ) (fun d => (finrank R (piece E d) : ℤ)) := by
  have hH := cupHilbert_hres hEF
  have hr : ∀ d, (finrank R (piece E d) : ℤ) = hres E d := fun d => by
    rw [← (qEquivPiece E d).finrank_eq]; exact (free_and_rank hEF d).2.2.1
  refine ⟨fun d => ?_, ⟨by rw [hr, hH.zero], by rw [hr, hH.one], fun d => by
    rw [hr, hr, hr, hH.step]⟩⟩
  haveI := (free_and_rank hEF d).1
  exact Module.Free.of_equiv (qEquivPiece E d)

end Local

section Global

variable {E F : Fin (m + 2) → Fin (m + 2) → R}

/-- **Zhang's pieces are projective over every commutative ring.** For an invertible
coefficient table, each graded piece of `A_E` is a finitely presented projective `R`-module:
its localisation at each maximal ideal is the piece over the local ring, which is free
(`free_and_rank`). The decidable-equality instances on the algebraic closures of the residue
fields are taken as an argument rather than chosen here. -/
theorem projective_piece (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0)
    (dec : ∀ (P : Ideal R) [P.IsMaximal],
      DecidableEq (AlgebraicClosure (IsLocalRing.ResidueField (Localization.AtPrime P))))
    (d : ℕ) : Module.Projective R (piece E d) := by
  suffices Module.Projective R (Q E d) from Module.Projective.of_equiv (qEquivPiece E d)
  refine Module.projective_of_localization_maximal' (fun P _ => Localization.AtPrime P)
    (fun P _ => Localization.AtPrime P ⊗[R] Q E d)
    (fun P _ => TensorProduct.mk R (Localization.AtPrime P) (Q E d) 1) fun P hP => ?_
  haveI := dec P
  have hEF' : ∀ i l, ∑ j, algebraMap R (Localization.AtPrime P) (E i j) *
      algebraMap R (Localization.AtPrime P) (F j l) = if i = l then 1 else 0 := fun i l => by
    simp only [← map_mul, ← map_sum, hEF]
    split_ifs <;> simp
  haveI := (free_and_rank hEF' d).1
  exact Module.Projective.of_equiv (baseChangeEquiv E d)

end Global

end QOU.BraidsAndKnots.CupRingDetUnit
