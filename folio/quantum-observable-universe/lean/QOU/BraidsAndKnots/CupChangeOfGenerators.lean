import QOU.BraidsAndKnots.CupCongruence
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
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
  QOU.GrobnerShirshov.Quadratic MathlibExt.GrobnerShirshov.HomogeneousGrading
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
    degRank (cupData ord E a b u hlead).sys d = hilb E d := by
  rw [degRank]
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
      fun d => (degRank (cupData ord (coef B') 0 1 u hlead).sys d : ℤ) :=
    funext fun d => by rw [finrank_degPart_eq_hilb ord (coef B') 0 1 u rfl hlead, hd]
  rw [heq]
  exact key

end Normalise


section BaseChange

/-! ## Zhang over every field, by extending to the algebraic closure

The Hilbert function of `A_E` is a difference of ranks of two finite spans in the free algebra:
the words of length `d`, and the words-in-context `a · cup · b` of length `d`
(`degW_inf_cupIdeal`). Ranks of finite spans do not change when the coefficients are pushed into
a field extension (`finrank_span_map`), so neither does the Hilbert function
(`hilb_map`). Over the algebraic closure the normal form exists, which gives Zhang's series over
any field (`cupHilbert_hilb_field`). -/

open Module

/-- **Linear independence survives a field extension.** Coordinates are taken over the
extension field with no change. -/
theorem linearIndependent_algebraMap {ι W : Type*} {v : ι → W → k}
    (hv : LinearIndependent k v) :
    LinearIndependent (AlgebraicClosure k)
      (fun i w => algebraMap k (AlgebraicClosure k) (v i w)) := by
  rw [linearIndependent_iff'] at hv ⊢
  intro s g hg i hi
  let b := Module.Free.chooseBasis k (AlgebraicClosure k)
  have key : ∀ j, ∀ i ∈ s, b.repr (g i) j = 0 := by
    intro j
    apply hv s (fun i => b.repr (g i) j)
    funext w
    have h1 := congrArg (fun z => b.repr z j) (congrFun hg w)
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, map_sum, map_zero,
      Finsupp.coe_finset_sum, Finsupp.coe_zero] at h1 ⊢
    rw [← h1]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [mul_comm (g x), ← Algebra.smul_def, map_smul, Finsupp.smul_apply, smul_eq_mul, mul_comm]
  have : b.repr (g i) = 0 := Finsupp.ext fun j => key j i hi
  simpa using congrArg b.repr.symm this

/-- Pushing coefficients into the algebraic closure. -/
noncomputable abbrev φ : MA (Fin n) k →+* MA (Fin n) (AlgebraicClosure k) :=
  MonoidAlgebra.mapRangeRingHom (FreeMonoid (Fin n)) (algebraMap k (AlgebraicClosure k))

theorem φ_smul (c : k) (x : MA (Fin n) k) :
    φ (c • x) = algebraMap k (AlgebraicClosure k) c • φ x := by
  ext m
  simp [Algebra.smul_def]

theorem φ_ofW (w : Monomial (Fin n)) : φ (ofW w : MA (Fin n) k) = ofW w := by
  simp [ofW]

/-- **Rank of a finite span is unchanged by the extension.** -/
theorem finrank_span_map (S : Set (MA (Fin n) k)) (hS : S.Finite) :
    finrank (AlgebraicClosure k) (Submodule.span (AlgebraicClosure k) (φ '' S)) =
      finrank k (Submodule.span k S) := by
  obtain ⟨T, hTS, hspan, hT⟩ := exists_linearIndependent k S
  have hTf : T.Finite := hS.subset hTS
  haveI : Fintype T := hTf.fintype
  have h1 : finrank k (Submodule.span k S) = Fintype.card T := by
    rw [← hspan, ← finrank_span_eq_card hT, Subtype.range_coe]
  have hφT : LinearIndependent (AlgebraicClosure k) (fun t : T => φ (t : MA (Fin n) k)) := by
    have hc : LinearIndependent k (fun t : T => ((t : MA (Fin n) k) : FreeMonoid (Fin n) → k)) :=
      hT.map' (Finsupp.lcoeFun) (LinearMap.ker_eq_bot.mpr fun f g h => Finsupp.ext fun a => congrFun h a)
    have h2 := linearIndependent_algebraMap hc
    refine LinearIndependent.of_comp (Finsupp.lcoeFun (R := AlgebraicClosure k)) ?_
    convert h2 using 1
    funext t
    funext m
    exact MonoidAlgebra.mapRangeRingHom_apply _ _ _
  have h3 : Submodule.span (AlgebraicClosure k) (Set.range fun t : T => φ (t : MA (Fin n) k)) =
      Submodule.span (AlgebraicClosure k) (φ '' S) := by
    apply le_antisymm
    · apply Submodule.span_mono
      rintro _ ⟨t, rfl⟩
      exact ⟨t, hTS t.2, rfl⟩
    · rw [Submodule.span_le]
      rintro _ ⟨s, hs, rfl⟩
      have hs' : s ∈ Submodule.span k T := hspan ▸ Submodule.subset_span hs
      clear hs
      induction hs' using Submodule.span_induction with
      | mem x hx => exact Submodule.subset_span ⟨⟨x, hx⟩, rfl⟩
      | zero => simp
      | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
      | smul c x _ hx => rw [φ_smul]; exact Submodule.smul_mem _ _ hx
  rw [h1, ← h3, finrank_span_eq_card hφT]

/-- Length projection on the free algebra. -/
noncomputable def lenProj (d : ℕ) : MA (Fin n) k →ₗ[k] MA (Fin n) k :=
  Finsupp.lsum k fun w : FreeMonoid (Fin n) =>
    if FreeMonoid.length w = d then Finsupp.lsingle w else 0

theorem lenProj_ofW (d : ℕ) (w : Monomial (Fin n)) :
    lenProj d (ofW w : MA (Fin n) k) = if w.length = d then ofW w else 0 := by
  unfold lenProj ofW
  rw [show (MonoidAlgebra.single (FreeMonoid.ofList w) (1 : k) : MA (Fin n) k) =
    Finsupp.single (FreeMonoid.ofList w) 1 from rfl]
  erw [Finsupp.lsum_single]
  by_cases h : w.length = d
  · rw [if_pos (show FreeMonoid.length (FreeMonoid.ofList w) = d from h), if_pos h]; rfl
  · rw [if_neg (show ¬FreeMonoid.length (FreeMonoid.ofList w) = d from h), if_neg h]; rfl

theorem lenProj_of_mem (d : ℕ) {x : MA (Fin n) k} (hx : x ∈ degW d) : lenProj d x = x := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨⟨w, hw⟩, rfl⟩ := hy
    rw [lenProj_ofW, if_pos hw]
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, hx, hy]
  | smul c x _ hx => rw [map_smul, hx]

theorem ofW_cup_ofW (E : Fin n → Fin n → k) (a b : Monomial (Fin n)) :
    ofW a * cup E * ofW b = ∑ p : Fin n × Fin n, E p.1 p.2 • ofW (a ++ [p.1, p.2] ++ b) := by
  rw [cup, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, ofW_append, ofW_append]

theorem lenProj_ctx (E : Fin n → Fin n → k) (d : ℕ) (a b : Monomial (Fin n)) :
    lenProj d (ofW a * cup E * ofW b) =
      if a.length + b.length + 2 = d then ofW a * cup E * ofW b else 0 := by
  rw [ofW_cup_ofW, map_sum]
  split_ifs with h
  · refine Finset.sum_congr rfl fun p _ => ?_
    rw [map_smul, lenProj_ofW, if_pos (by simp; omega)]
  · refine Finset.sum_eq_zero fun p _ => ?_
    rw [map_smul, lenProj_ofW, if_neg (by simp; omega), smul_zero]

theorem finite_length_le' (d : ℕ) : {w : List (Fin n) | w.length ≤ d}.Finite :=
  (Set.finite_range fun p : Σ i : Fin (d + 1), Fin i → Fin n => List.ofFn p.2).subset
    fun w hw => ⟨⟨⟨w.length, Nat.lt_succ_of_le hw⟩, w.get⟩, List.ofFn_get w⟩

/-- The words-in-context of length `d`. -/
def ctxSet (E : Fin n → Fin n → k) (d : ℕ) : Set (MA (Fin n) k) :=
  {y | ∃ a b : Monomial (Fin n), a.length + b.length + 2 = d ∧ y = ofW a * cup E * ofW b}

/-- The words of length `d`. -/
def wordSet (d : ℕ) : Set (MA (Fin n) k) := {y | ∃ w : Monomial (Fin n), w.length = d ∧ y = ofW w}

theorem ctxSet_finite (E : Fin n → Fin n → k) (d : ℕ) : (ctxSet E d).Finite := by
  have hf := (finite_length_le' (n := n) d).prod (finite_length_le' (n := n) d)
  refine (hf.image fun p => ofW p.1 * cup E * ofW p.2).subset ?_
  rintro _ ⟨a, b, h, rfl⟩
  exact ⟨(a, b), ⟨by simp; omega, by simp; omega⟩, rfl⟩

theorem wordSet_finite (d : ℕ) : (wordSet d : Set (MA (Fin n) k)).Finite := by
  refine ((finite_length_le' (n := n) d).image fun w => (ofW w : MA (Fin n) k)).subset ?_
  rintro _ ⟨w, h, rfl⟩
  exact ⟨w, by simp; omega, rfl⟩

theorem degW_eq_span (d : ℕ) : (degW d : Submodule k (MA (Fin n) k)) = Submodule.span k (wordSet d) := by
  unfold degW
  congr 1
  ext y
  constructor
  · rintro ⟨⟨w, hw⟩, rfl⟩; exact ⟨w, hw, rfl⟩
  · rintro ⟨w, hw, rfl⟩; exact ⟨⟨w, hw⟩, rfl⟩

theorem cup_mem_degW (E : Fin n → Fin n → k) : cup E ∈ (degW 2 : Submodule k (MA (Fin n) k)) :=
  Submodule.sum_mem _ fun p _ => Submodule.smul_mem _ _ (ofW_mem_degW [p.1, p.2])

/-- **The degree-`d` part of the cup ideal is spanned by the words-in-context of length `d`.** -/
theorem degW_inf_cupIdeal (E : Fin n → Fin n → k) (d : ℕ) :
    degW d ⊓ cupIdeal E = Submodule.span k (ctxSet E d) := by
  apply le_antisymm
  · rintro x ⟨hxd, hxI⟩
    rw [← lenProj_of_mem d hxd]
    clear hxd
    induction hxI using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨c, hc, a, b, rfl⟩ := hy
      rw [Set.mem_singleton_iff.mp hc, lenProj_ctx]
      split_ifs with h
      · exact Submodule.subset_span ⟨a, b, h, rfl⟩
      · exact zero_mem _
    | zero => simp
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | smul c x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx
  · rw [Submodule.span_le]
    rintro _ ⟨a, b, h, rfl⟩
    refine ⟨?_, Submodule.subset_span ⟨cup E, rfl, a, b, rfl⟩⟩
    have := degW_mul (degW_mul (ofW_mem_degW (R := k) a) (cup_mem_degW E)) (ofW_mem_degW b)
    rwa [show a.length + 2 + b.length = d by omega] at this

/-- **The Hilbert function as a difference of two ranks.** -/
theorem hilb_add_finrank_ctx (E : Fin n → Fin n → k) (d : ℕ) :
    hilb E d + finrank k (Submodule.span k (ctxSet E d)) =
      finrank k (Submodule.span k (wordSet d) : Submodule k (MA (Fin n) k)) := by
  have h := LinearMap.finrank_range_add_finrank_ker ((cupIdeal E).mkQ.domRestrict (degW d))
  have hker : LinearMap.ker ((cupIdeal E).mkQ.domRestrict (degW d)) =
      (degW d ⊓ cupIdeal E).comap (degW d).subtype := by
    rw [LinearMap.ker_domRestrict, Submodule.ker_mkQ, Submodule.comap_inf,
      Submodule.comap_subtype_self, top_inf_eq]
  rw [LinearMap.range_domRestrict, hker,
    (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq, degW_inf_cupIdeal] at h
  rw [hilb, piece, h, degW_eq_span]


theorem φ_cup (E : Fin n → Fin n → k) :
    φ (cup E) = cup (fun i j => algebraMap k (AlgebraicClosure k) (E i j)) := by
  simp only [cup, map_sum, φ_smul, φ_ofW]

theorem image_ctxSet (E : Fin n → Fin n → k) (d : ℕ) :
    φ '' ctxSet E d = ctxSet (fun i j => algebraMap k (AlgebraicClosure k) (E i j)) d := by
  ext y
  constructor
  · rintro ⟨_, ⟨a, b, h, rfl⟩, rfl⟩
    exact ⟨a, b, h, by rw [map_mul, map_mul, φ_ofW, φ_ofW, φ_cup]⟩
  · rintro ⟨a, b, h, rfl⟩
    exact ⟨_, ⟨a, b, h, rfl⟩, by rw [map_mul, map_mul, φ_ofW, φ_ofW, φ_cup]⟩

theorem image_wordSet (d : ℕ) :
    φ '' (wordSet d : Set (MA (Fin n) k)) = wordSet d := by
  ext y
  constructor
  · rintro ⟨_, ⟨w, h, rfl⟩, rfl⟩
    exact ⟨w, h, φ_ofW w⟩
  · rintro ⟨w, h, rfl⟩
    exact ⟨_, ⟨w, h, rfl⟩, φ_ofW w⟩

/-- **The Hilbert function does not change when the coefficients are extended to the
algebraic closure.** -/
theorem hilb_map (E : Fin n → Fin n → k) (d : ℕ) :
    hilb (fun i j => algebraMap k (AlgebraicClosure k) (E i j)) d = hilb E d := by
  have h1 := hilb_add_finrank_ctx E d
  have h2 := hilb_add_finrank_ctx (fun i j => algebraMap k (AlgebraicClosure k) (E i j)) d
  rw [← image_ctxSet, ← image_wordSet, finrank_span_map _ (ctxSet_finite E d),
    finrank_span_map _ (wordSet_finite d)] at h2
  omega

/-- The rows of the coefficient table of a left-separating form are linearly independent. -/
theorem rows_linearIndependent (B : LinearMap.BilinForm k (Fin n → k)) (hB : B.SeparatingLeft) :
    LinearIndependent k (fun i j => coef B i j) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have hx : (∑ i, g i • e i : Fin n → k) = 0 := by
    apply hB
    intro y
    have hj : ∀ j, B (∑ i, g i • e i) (e j) = 0 := by
      intro j
      have := congrFun hg j
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
      simpa [map_sum, map_smul, coef] using this
    generalize (∑ i, g i • e i : Fin n → k) = z at hj ⊢
    conv_lhs => rw [vec_eq_sum y]
    simp only [map_sum, map_smul, hj, smul_zero, Finset.sum_const_zero]
  intro i
  simpa [Finset.sum_apply, Pi.single_apply] using congrFun hx i

/-- The form over the algebraic closure with the same coefficient table. -/
noncomputable def extForm (c : Fin n → Fin n → k) :
    LinearMap.BilinForm (AlgebraicClosure k) (Fin n → AlgebraicClosure k) :=
  ∑ p : Fin n × Fin n, (LinearMap.proj p.1).smulRight
    (algebraMap k (AlgebraicClosure k) (c p.1 p.2) • LinearMap.proj (R := AlgebraicClosure k)
      (φ := fun _ : Fin n => AlgebraicClosure k) p.2)

theorem extForm_apply (c : Fin n → Fin n → k) (x y : Fin n → AlgebraicClosure k) :
    extForm c x y = ∑ p : Fin n × Fin n,
      x p.1 * (algebraMap k (AlgebraicClosure k) (c p.1 p.2) * y p.2) := by
  simp only [extForm, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.smul_apply,
    LinearMap.proj_apply, smul_eq_mul]

theorem coef_extForm (c : Fin n → Fin n → k) :
    coef (extForm c) = fun i j => algebraMap k (AlgebraicClosure k) (c i j) := by
  funext i j
  rw [coef, extForm_apply, Fintype.sum_prod_type]
  simp [Pi.single_apply]

theorem extForm_separatingLeft (B : LinearMap.BilinForm k (Fin n → k)) (hB : B.SeparatingLeft) :
    (extForm (coef B)).SeparatingLeft := by
  intro x hx
  have hli := linearIndependent_algebraMap (rows_linearIndependent B hB)
  rw [Fintype.linearIndependent_iff] at hli
  funext i
  refine hli x ?_ i
  funext j
  have := hx (e j)
  rw [extForm_apply, Fintype.sum_prod_type] at this
  simpa [Finset.sum_apply, Pi.single_apply] using this

/-- **Zhang's Hilbert series over every field.** For any field `k` and any left-separating
bilinear form on `k^{m+2}`, the Hilbert function of `A_B` is `1/(1 - (m+2)t + t²)`. The
isotropic vector that the normal form needs exists after extending to the algebraic closure,
and the extension changes no rank. Any decidable-equality instance on the closure will do;
it is taken as an argument so that the proof itself makes no classical choice. -/
theorem cupHilbert_hilb_field {m : ℕ} [DecidableEq (AlgebraicClosure k)] (B : LinearMap.BilinForm k (Fin (m + 2) → k))
    (hB : B.SeparatingLeft) :
    CupHilbert ((m + 2 : ℕ) : ℤ) (fun d => (hilb (coef B) d : ℤ)) := by
  have h := cupHilbert_hilb (extForm (coef B)) (extForm_separatingLeft B hB)
  simpa only [coef_extForm, hilb_map] using h

end BaseChange

end QOU.BraidsAndKnots.CupChangeOfGenerators