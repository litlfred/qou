import QOU.BraidsAndKnots.CupRingPiece
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import UGB.GrobnerShirshov.AlgOps
import MathlibExt.BraidedExteriorSelfDual

/-!
# The cup algebra's Hilbert function does not depend on the choice of generators

`hilb E d` is the rank, over a field `k`, of the degree-`d` piece `CupRingPiece.piece E d` of
`A_E = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)`. The ring-level facts are in `CupRingPiece`; here:

* `finrank_degPart_eq_hilb`: when the cup has an off-diagonal unit leading term, the rewriting
  system `CupAlgebraHilbertInstance.cupData` computes it.
* `hilb_congr`: an invertible linear change of generators leaves it unchanged
  (`CupRingPiece.pieceEquiv`).
* `cupHilbert_hilb_field`: for a left-separating form over any field, it is Zhang's series.
-/

namespace QOU.BraidsAndKnots.CupChangeOfGenerators

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic MathlibExt.GrobnerShirshov.HomogeneousGrading
  QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.BraidsAndKnots.CupAlgebraHilbertInstance QOU.BraidsAndKnots.CupCongruence
  QOU.BraidsAndKnots.CupRingPiece Finset

variable {n : ℕ} {k : Type*} [Field k]


/-- **The Hilbert function of the cup algebra**: the ranks of the graded pieces
`CupRingPiece.piece`. -/
noncomputable def hilb (E : Fin n → Fin n → k) (d : ℕ) : ℕ := Module.finrank k (piece E d)

section Bridge

variable [DecidableEq k] (ord : AdmissibleOrder (Fin n)) (E : Fin n → Fin n → k) (a b : Fin n)
  (u : kˣ) (hu : (u : k) = E a b)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

include hu in
/-- **The rewriting system computes the Hilbert function.** -/
theorem finrank_degPart_eq_hilb (d : ℕ) :
    degRank (cupData ord E a b u hlead).sys d = hilb E d :=
  (degPartEquivPiece ord E a b u hu hlead d).finrank_eq

end Bridge

section Change

instance degW_finite (d : ℕ) : Module.Finite k (degW d : Submodule k (MA (Fin n) k)) := by
  have : Finite {w : Monomial (Fin n) // w.length = d} :=
    inferInstanceAs (Finite (List.Vector (Fin n) d))
  exact Module.Finite.iff_fg.2 (Submodule.fg_span (Set.finite_range _))

instance piece_finite (E : Fin n → Fin n → k) (d : ℕ) : Module.Finite k (piece E d) :=
  Module.Finite.iff_fg.2 (Submodule.FG.map _ (Module.Finite.iff_fg.1 (degW_finite d)))

/-- **The Hilbert function is invariant under an invertible change of generators.** -/
theorem hilb_congr (P Q : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k))
    (hPQ : P * Q = 1) (d : ℕ) :
    hilb (coef (B.compl₁₂ P P)) d = hilb (coef B) d :=
  (pieceEquiv P Q B hPQ (mul_eq_one_comm.1 hPQ) d).finrank_eq.symm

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
    obtain ⟨B', hd, h0, h1'⟩ := step_offdiag _ (separatingLeft_compl _ _ B hP (mul_eq_one_comm.1 hP) hB) hE1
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
    obtain ⟨B', hd, h0, h1'⟩ := step_offdiag _ (separatingLeft_compl _ _ B hP (mul_eq_one_comm.1 hP) hB) hE1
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
  MonoidAlgebra.mapRingHom (M := FreeMonoid (Fin n)) (algebraMap k (AlgebraicClosure k))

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
    let cf : MA (Fin n) k →ₗ[k] (FreeMonoid (Fin n) → k) :=
      Finsupp.lcoeFun ∘ₗ (MonoidAlgebra.coeffLinearEquiv k).toLinearMap
    have hcf : LinearMap.ker cf = ⊥ := LinearMap.ker_eq_bot.mpr fun f g h =>
      (MonoidAlgebra.coeffLinearEquiv k).injective (Finsupp.ext fun a => congrFun h a)
    have hc0 : LinearIndependent k (cf ∘ fun t : T => (t : MA (Fin n) k)) := hT.map' cf hcf
    have hc : LinearIndependent k (fun t : T => fun m => (t : MA (Fin n) k).coeff m) := hc0
    have h2 := linearIndependent_algebraMap hc
    refine LinearIndependent.of_comp (Finsupp.lcoeFun (R := AlgebraicClosure k) ∘ₗ
      (MonoidAlgebra.coeffLinearEquiv (AlgebraicClosure k)).toLinearMap) ?_
    convert h2 using 1
    funext t
    funext m
    simp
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

theorem finite_length_le' (d : ℕ) : {w : List (Fin n) | w.length ≤ d}.Finite :=
  (Set.finite_range fun p : Σ i : Fin (d + 1), Fin i → Fin n => List.ofFn p.2).subset
    fun w hw => ⟨⟨⟨w.length, Nat.lt_succ_of_le hw⟩, w.get⟩, List.ofFn_get w⟩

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

/-- The bilinear form on `k^n` with coefficient table `E`. -/
noncomputable def tableForm (E : Fin n → Fin n → k) : LinearMap.BilinForm k (Fin n → k) :=
  ∑ p : Fin n × Fin n, (LinearMap.proj p.1).smulRight
    (E p.1 p.2 • LinearMap.proj (R := k) (φ := fun _ : Fin n => k) p.2)

theorem tableForm_apply (E : Fin n → Fin n → k) (x y : Fin n → k) :
    tableForm E x y = ∑ p : Fin n × Fin n, x p.1 * (E p.1 p.2 * y p.2) := by
  simp only [tableForm, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.smul_apply,
    LinearMap.proj_apply, smul_eq_mul]

theorem coef_tableForm (E : Fin n → Fin n → k) : coef (tableForm E) = E := by
  funext i j
  rw [coef, tableForm_apply, Fintype.sum_prod_type]
  simp [Pi.single_apply]

/-- A coefficient table with a right inverse gives a left-separating form. -/
theorem tableForm_separatingLeft (E F : Fin n → Fin n → k)
    (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) :
    (tableForm E).SeparatingLeft := by
  intro x hx
  have hj : ∀ j, ∑ i, x i * E i j = 0 := fun j => by
    have := hx (e j)
    rw [tableForm_apply, Fintype.sum_prod_type] at this
    simpa [Pi.single_apply] using this
  funext l
  calc x l = ∑ i, x i * (if i = l then 1 else 0) := by simp
    _ = ∑ j, (∑ i, x i * E i j) * F j l := by
        simp only [← hEF, Finset.mul_sum, Finset.sum_mul, mul_assoc]
        exact Finset.sum_comm
    _ = 0 := by simp [hj]

/-- **Zhang's Hilbert series for an invertible coefficient table over a field.** -/
theorem cupHilbert_hilb_of_rightInv {m : ℕ} [DecidableEq (AlgebraicClosure k)]
    (E F : Fin (m + 2) → Fin (m + 2) → k)
    (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) :
    CupHilbert ((m + 2 : ℕ) : ℤ) (fun d => (hilb E d : ℤ)) := by
  simpa only [coef_tableForm] using
    cupHilbert_hilb_field (tableForm E) (tableForm_separatingLeft E F hEF)

open MathlibExt.BraidedExterior QuadraticDualCup in
/-- **The Koszul identity for the vacuum algebra, over a field, at every rank.** For an
invertible coefficient table `E` on `m + 2` generators, the Hilbert series of
`A_E = k⟨x⟩/(Σ E_ij x_i x_j)` (Zhang, `cupHilbert_hilb_of_rightInv`) and the graded ranks
`1, m + 2, 1` of its quadratic dual `A_E^!` (the braided exterior algebra of a self-dual
object, `MathlibExt.BraidedExterior.ranks`) satisfy `h_A(t) · h_{A^!}(−t) = 1`. -/
theorem koszul_identity_of_rightInv {m : ℕ} [DecidableEq (AlgebraicClosure k)]
    (E F : Fin (m + 2) → Fin (m + 2) → k)
    (hEF : ∀ i l, ∑ j, E i j * F j l = if i = l then 1 else 0) :
    PowerSeries.mk (fun d => (hilb E d : ℤ)) *
      PowerSeries.mk (fun d => (-1 : ℤ) ^ d * (dualRank E d : ℤ)) = 1 := by
  have h := cupHilbert_hilb_of_rightInv E F hEF
  have hFE := right_inv_of_left_inv F E hEF
  refine koszul_identity (DualData.ofInverse E F hFE hEF 0 1 (fun h01 => absurd (congrArg Fin.val h01) (by simp))) _ h.zero ?_ ?_
  · simpa using h.one
  · simpa using h.step

end BaseChange

end QOU.BraidsAndKnots.CupChangeOfGenerators