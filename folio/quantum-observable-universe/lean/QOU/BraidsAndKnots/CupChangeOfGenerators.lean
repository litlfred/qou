import QOU.BraidsAndKnots.CupCongruence
import Mathlib.FieldTheory.IsAlgClosed.Basic
import UGB.GrobnerShirshov.AlgOps

/-!
# The cup algebra's Hilbert function does not depend on the choice of generators

`hilb E d` is the rank of the degree-`d` piece of `A_E = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)`, defined
on Mathlib's free algebra with no rewriting system and no word order. Two facts:

* `finrank_degPart_eq_hilb`: when the cup has an off-diagonal unit leading term, the rewriting
  system `CupAlgebraHilbertInstance.cupData` computes it.
* `hilb_congr`: an invertible linear change of generators `P` turns the cup of a bilinear form
  `B` into the cup of `B(P ·, P ·)` and leaves the Hilbert function unchanged.
-/

namespace QOU.BraidsAndKnots.CupChangeOfGenerators

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic QOU.GrobnerShirshov.HomogeneousGrading
  QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.BraidsAndKnots.CupAlgebraHilbertInstance QOU.BraidsAndKnots.CupCongruence Finset

variable {n : ℕ} {k : Type*} [Field k]


/-- The degree-`d` piece of `A_E`. -/
noncomputable def piece (E : Fin n → Fin n → k) (d : ℕ) :
    Submodule k (MA (Fin n) k ⧸ cupIdeal E) :=
  (degW d).map (cupIdeal E).mkQ

/-- **The Hilbert function of the cup algebra.** -/
noncomputable def hilb (E : Fin n → Fin n → k) (d : ℕ) : ℕ := Module.finrank k (piece E d)

/-- Rescaling a relation by a unit does not change its two-sided ideal; over any commutative ring. -/
theorem ctxSpan_singleton_smul {R : Type*} [CommRing R] (x : MA (Fin n) R) (c : Rˣ) :
    ctxSpan {(c : R) • x} = ctxSpan ({x} : Set (MA (Fin n) R)) := by
  have key : ∀ (c : R) (y : MA (Fin n) R), ctxSpan {c • y} ≤ ctxSpan ({y} : Set (MA (Fin n) R)) := by
    intro c y
    refine Submodule.span_le.2 ?_
    rintro _ ⟨_, rfl, a, b, rfl⟩
    rw [mul_smul_comm, smul_mul_assoc]
    exact Submodule.smul_mem _ c (Submodule.subset_span ⟨y, rfl, a, b, rfl⟩)
  refine le_antisymm (key c x) ?_
  have := key (↑c⁻¹ : R) ((c : R) • x)
  rwa [smul_smul, Units.inv_mul, one_smul] at this

section Bridge

variable [DecidableEq k] (ord : AdmissibleOrder (Fin n)) (E : Fin n → Fin n → k) (a b : Fin n)
  (u : kˣ) (hu : (u : k) = E a b)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

omit [DecidableEq k] in
include hu in
theorem sysRels_cupData :
    sysRels (cupData ord E a b u hlead).sys = {(↑u⁻¹ : k) • cup E} := by
  ext x
  constructor
  · rintro ⟨r, ⟨p, rfl⟩, rfl⟩
    obtain ⟨⟨x', y'⟩, hp⟩ := p
    have hp' : (x', y') = (a, b) := hp
    obtain ⟨rfl, rfl⟩ := Prod.mk.injEq _ _ _ _ ▸ hp'
    rw [Set.mem_singleton_iff, QuadData.toMA_rule]
    exact relMA_eq ord E x' y' u hu hlead
  · rintro rfl
    refine ⟨_, ⟨⟨(a, b), rfl⟩, rfl⟩, ?_⟩
    rw [QuadData.toMA_rule]
    exact (relMA_eq ord E a b u hu hlead).symm

include hu in
/-- **The rewriting system computes the Hilbert function.** -/
theorem finrank_degPart_eq_hilb (d : ℕ) :
    Module.finrank k (degPart (cupData ord E a b u hlead).sys d) = hilb E d := by
  have hI : (systemIdeal (cupData ord E a b u hlead).sys).map
      (freeAlgEquivMA (G := Fin n) (k := k)).toLinearMap = cupIdeal E := by
    rw [systemIdeal_map, sysRels_cupData ord E a b u hu hlead, cupIdeal,
      ctxSpan_singleton_smul _ u⁻¹]
  let e := Submodule.Quotient.equiv _ _ (freeAlgEquivMA (G := Fin n) (k := k)) hI
  have hmap : (degPart (cupData ord E a b u hlead).sys d).map e.toLinearMap = piece E d := by
    rw [degPart, Submodule.map_span, piece, degW, Submodule.map_span, ← Set.range_comp,
      ← Set.range_comp]
    refine congrArg (Submodule.span k) (congrArg Set.range (funext fun w => ?_))
    show e (Submodule.Quotient.mk (word w.val)) = _
    rw [Submodule.Quotient.equiv_apply]
    show Submodule.Quotient.mk (freeAlgEquivMA (FreeAlg.mk _)) = _
    rw [freeAlgEquivMA_mk, toMA_single]
    rfl
  rw [hilb, ← hmap, LinearEquiv.finrank_map_eq]

end Bridge

section Change

instance degW_finite (d : ℕ) : Module.Finite k (degW d : Submodule k (MA (Fin n) k)) := by
  have : Finite {w : Monomial (Fin n) // w.length = d} :=
    inferInstanceAs (Finite (List.Vector (Fin n) d))
  exact Module.Finite.iff_fg.2 (Submodule.fg_span (Set.finite_range _))

instance piece_finite (E : Fin n → Fin n → k) (d : ℕ) : Module.Finite k (piece E d) :=
  Module.Finite.iff_fg.2 (Submodule.FG.map _ (Module.Finite.iff_fg.1 (degW_finite d)))

/-- One direction of the invariance: a change of generators with a right inverse does not lower
the Hilbert function. -/
theorem hilb_le (P Q : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k))
    (hPQ : P * Q = 1) (d : ℕ) :
    hilb (coef B) d ≤ hilb (coef (B.compl₁₂ P P)) d := by
  set B' := B.compl₁₂ P P
  have hE : B'.compl₁₂ Q Q = B := by
    rw [CupCongruence.compl_compl, hPQ]
    ext x y
    simp
  let Φ := (cupIdeal (coef B)).mapQ (cupIdeal (coef B')) (subst P).toLinearMap (subst_cupIdeal P B)
  let Ψ := (cupIdeal (coef B')).mapQ (cupIdeal (coef B)) (subst Q).toLinearMap
    (hE ▸ subst_cupIdeal Q B')
  have hΨΦ : ∀ x, Ψ (Φ x) = x := by
    intro x
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      show Submodule.Quotient.mk (subst Q (subst P y)) = Submodule.Quotient.mk y
      rw [← AlgHom.comp_apply, subst_comp, hPQ, subst_one]
      rfl
  have hinj : Function.Injective Φ := fun x y h => by rw [← hΨΦ x, ← hΨΦ y, h]
  have hle : (piece (coef B) d).map Φ ≤ piece (coef B') d := by
    rw [piece, piece, ← Submodule.map_comp, Submodule.mapQ_mkQ, Submodule.map_comp]
    exact Submodule.map_mono (subst_degW P d)
  calc hilb (coef B) d = Module.finrank k ((piece (coef B) d).map Φ) :=
        (Submodule.equivMapOfInjective Φ hinj (piece (coef B) d)).finrank_eq
    _ ≤ hilb (coef B') d := Submodule.finrank_mono hle

/-- **The Hilbert function is invariant under an invertible change of generators.** -/
theorem hilb_congr (P Q : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k))
    (hPQ : P * Q = 1) (d : ℕ) :
    hilb (coef (B.compl₁₂ P P)) d = hilb (coef B) d := by
  refine le_antisymm ?_ (hilb_le P Q B hPQ d)
  have hQP : Q * P = 1 := LinearMap.mul_eq_one_comm.1 hPQ
  have h := hilb_le Q P (B.compl₁₂ P P) hQP d
  rwa [CupCongruence.compl_compl, hPQ, show B.compl₁₂ (1 : Module.End k (Fin n → k)) 1 = B by ext; simp] at h

end Change

section Normalise

variable {m : ℕ}

/-- With `E₀₀ = 0`, a transposition of generators makes `E₀₁ ≠ 0`. -/
theorem step_offdiag (B : LinearMap.BilinForm k (Fin (m + 2) → k)) (hB : B.SeparatingLeft)
    (h00 : coef B 0 0 = 0) :
    ∃ B' : LinearMap.BilinForm k (Fin (m + 2) → k),
      (∀ d, hilb (coef B') d = hilb (coef B) d) ∧ coef B' 0 0 = 0 ∧ coef B' 0 1 ≠ 0 := by
  obtain ⟨j, hj⟩ := exists_row_ne B hB
  have hj0 : j ≠ 0 := by rintro rfl; exact hj h00
  have h01 : (0 : Fin (m + 2)) ≠ 1 := by simp
  have hσ0 : (Equiv.swap (1 : Fin (m + 2)) j).symm 0 = 0 := by
    rw [Equiv.symm_swap]; exact Equiv.swap_apply_of_ne_of_ne h01 hj0.symm
  refine ⟨B.compl₁₂ (perm (Equiv.swap 1 j)) (perm (Equiv.swap 1 j)),
    fun d => hilb_congr _ _ B (perm_swap_mul 1 j) d, ?_, ?_⟩
  · rw [perm_congr, hσ0, h00]
  · rw [perm_congr, hσ0, Equiv.symm_swap, Equiv.swap_apply_left]; exact hj

/-- **Normal form over an algebraically closed field.** Every left-separating `B` is congruent,
by an invertible change of generators, to one with `B(e₀, e₀) = 0` and `B(e₀, e₁) ≠ 0`. The step
that needs the field to be algebraically closed is an isotropic vector `e₀ + t e₁`. -/
theorem exists_normal [IsAlgClosed k] (B : LinearMap.BilinForm k (Fin (m + 2) → k))
    (hB : B.SeparatingLeft) :
    ∃ B' : LinearMap.BilinForm k (Fin (m + 2) → k),
      (∀ d, hilb (coef B') d = hilb (coef B) d) ∧ coef B' 0 0 = 0 ∧ coef B' 0 1 ≠ 0 := by
  by_cases h00 : coef B 0 0 = 0
  · exact step_offdiag B hB h00
  by_cases h11 : coef B 1 1 = 0
  · have hP := perm_swap_mul (R := k) (0 : Fin (m + 2)) 1
    have hE1 : coef (B.compl₁₂ (perm (Equiv.swap (0 : Fin (m + 2)) 1))
        (perm (Equiv.swap 0 1))) 0 0 = 0 := by
      rw [perm_congr, Equiv.symm_swap, Equiv.swap_apply_left]; exact h11
    obtain ⟨B', hd, h0, h1'⟩ := step_offdiag _ (separatingLeft_compl _ _ B hP (LinearMap.mul_eq_one_comm.1 hP) hB) hE1
    exact ⟨B', fun d => (hd d).trans (hilb_congr _ _ B hP d), h0, h1'⟩
  · open Polynomial in
    have hdeg : (C (coef B 1 1) * X ^ 2 + C (coef B 0 1 + coef B 1 0) * X +
        C (coef B 0 0)).degree = 2 := degree_quadratic h11
    obtain ⟨t, ht⟩ := IsAlgClosed.exists_root
      (Polynomial.C (coef B 1 1) * Polynomial.X ^ 2 +
        Polynomial.C (coef B 0 1 + coef B 1 0) * Polynomial.X + Polynomial.C (coef B 0 0))
      (by rw [hdeg]; norm_num)
    have ht' : coef B 0 0 + t * (coef B 0 1 + coef B 1 0) + t ^ 2 * coef B 1 1 = 0 := by
      simp only [Polynomial.IsRoot, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_pow, Polynomial.eval_X] at ht
      linear_combination ht
    have hP := shear_mul_shear (m := m) t
    have hE1 : coef (B.compl₁₂ (shear t) (shear t)) 0 0 = 0 := by
      rw [shear_congr_zero]; exact ht'
    obtain ⟨B', hd, h0, h1'⟩ := step_offdiag _ (separatingLeft_compl _ _ B hP (LinearMap.mul_eq_one_comm.1 hP) hB) hE1
    exact ⟨B', fun d => (hd d).trans (hilb_congr _ _ B hP d), h0, h1'⟩

/-- **Zhang's Hilbert series, over an algebraically closed field.** For every nondegenerate
(left-separating) bilinear form `B` on `kⁿ`, `n ≥ 2`, the cup algebra
`A_B = k⟨x₁,…,xₙ⟩ / (Σ B(e_i, e_j) x_i x_j)` has graded ranks satisfying the recursion of
`1/(1 − n t + t²)` (Zhang 1998, Thm 0.1; Dubois-Violette–Launer). -/
theorem cupHilbert_hilb [IsAlgClosed k] [DecidableEq k]
    (B : LinearMap.BilinForm k (Fin (m + 2) → k)) (hB : B.SeparatingLeft) :
    CupHilbert ((m + 2 : ℕ) : ℤ) (fun d => (hilb (coef B) d : ℤ)) := by
  obtain ⟨B', hd, h0, h1⟩ := exists_normal B hB
  let rank : Fin (m + 2) → ℕ := fun i => m + 2 - i.val
  have hinj : Function.Injective rank := fun a b h => by
    have := a.isLt; have := b.isLt
    exact Fin.ext (by simp only [rank] at h; omega)
  let ord := mkDegLexOrder rank hinj
  let u := Units.mk0 (coef B' 0 1) h1
  have hlead : ∀ i j, coef B' i j ≠ 0 → (i, j) ≠ (0, 1) → ord.lt [i, j] [0, 1] := by
    intro i j hij hne
    right
    refine ⟨rfl, ?_⟩
    by_cases hi : i = 0
    · subst hi
      have hj0 : j.val ≠ 0 := fun h => hij (by rw [show j = 0 from Fin.ext h]; exact h0)
      have hj1 : j.val ≠ 1 := fun h => hne (by rw [show j = 1 from Fin.ext (by simp [h])])
      have := j.isLt
      refine List.Lex.cons (List.Lex.rel ?_)
      simp only [rank, Fin.val_one]
      omega
    · have hi0 : i.val ≠ 0 := fun h => hi (Fin.ext h)
      have := i.isLt
      refine List.Lex.rel ?_
      simp only [rank, Fin.val_zero]
      omega
  have key := cupHilbert ord (coef B') 0 1 u hlead (by simp)
  have heq : (fun d => (hilb (coef B) d : ℤ)) =
      fun d => (Module.finrank k (degPart (cupData ord (coef B') 0 1 u hlead).sys d) : ℤ) :=
    funext fun d => by rw [finrank_degPart_eq_hilb ord (coef B') 0 1 u rfl hlead, hd]
  rw [heq]
  exact key

end Normalise

end QOU.BraidsAndKnots.CupChangeOfGenerators