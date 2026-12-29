import QOU.BraidsAndKnots.CupCongruence
import QOU.BraidsAndKnots.CupKoszul

/-!
# The graded pieces of the cup algebra over a commutative ring

`A_E = R⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)` over a commutative ring `R`. `piece E d` is its degree-`d`
piece, the image of the words of length `d`.

* `degPartEquivPiece`: when the cup has an off-diagonal unit leading term, the degree-`d` piece of
  the rewriting system `CupAlgebraHilbertInstance.cupData` is `piece E d`.
* `piece_free`, `finrank_piece`: then `piece E d` is free, of rank the number of words of length
  `d` with no factor `x_a x_b`.
* `piece_free_isotropic`, `cupHilbert_isotropic`: for a bilinear form with `B(e_a, e_a) = 0` and
  `B(e_a, e_b)` a unit (`a ≠ b`), every graded piece is free and the ranks are the coefficients of
  `1/(1 − n t + t²)` (Zhang's Hilbert series), over every nontrivial commutative ring.
-/

namespace QOU.BraidsAndKnots.CupRingPiece

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic MathlibExt.GrobnerShirshov.HomogeneousGrading
  QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.BraidsAndKnots.CupAlgebraHilbertInstance
  QOU.BraidsAndKnots.CupCongruence Finset

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The degree-`d` piece of `A_E`. -/
noncomputable def piece (E : Fin n → Fin n → R) (d : ℕ) :
    Submodule R (MA (Fin n) R ⧸ cupIdeal E) :=
  (degW d).map (cupIdeal E).mkQ

/-- Rescaling a relation by a unit does not change its two-sided ideal. -/
theorem ctxSpan_singleton_smul (x : MA (Fin n) R) (c : Rˣ) :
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

variable [Nontrivial R] (ord : AdmissibleOrder (Fin n)) (E : Fin n → Fin n → R) (a b : Fin n)
  (u : Rˣ) (hu : (u : R) = E a b)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

include hu in
theorem sysRels_cupData :
    sysRels (cupData ord E a b u hlead).sys = {(↑u⁻¹ : R) • cup E} := by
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

variable [DecidableEq R]

/-- **The rewriting system's degree-`d` piece is the cup algebra's.** -/
noncomputable def degPartEquivPiece (d : ℕ) :
    degPart (cupData ord E a b u hlead).sys d ≃ₗ[R] piece E d := by
  have hI : (systemIdeal (cupData ord E a b u hlead).sys).map
      (freeAlgEquivMA (G := Fin n) (k := R)).toLinearMap = cupIdeal E := by
    rw [systemIdeal_map, sysRels_cupData ord E a b u hu hlead, cupIdeal,
      ctxSpan_singleton_smul _ u⁻¹]
  let e := Submodule.Quotient.equiv _ _ (freeAlgEquivMA (G := Fin n) (k := R)) hI
  have hmap : (degPart (cupData ord E a b u hlead).sys d).map e.toLinearMap = piece E d := by
    rw [degPart, Submodule.map_span, piece, degW, Submodule.map_span, ← Set.range_comp,
      ← Set.range_comp]
    refine congrArg (Submodule.span R) (congrArg Set.range (funext fun w => ?_))
    show e (Submodule.Quotient.mk (word w.val)) = _
    rw [Submodule.Quotient.equiv_apply]
    show Submodule.Quotient.mk (freeAlgEquivMA (FreeAlg.mk _)) = _
    rw [freeAlgEquivMA_mk, toMA_single]
    rfl
  exact (e.submoduleMap _).trans (LinearEquiv.ofEq _ _ hmap)

include hu hlead in
/-- **Each graded piece is free** when the cup has an off-diagonal unit leading term. -/
theorem piece_free (hab : a ≠ b) (d : ℕ) : Module.Free R (piece E d) := by
  obtain ⟨B⟩ := exists_degPart_basis (homogeneous ord E a b u hlead)
    (CupOneRelationBasis.normalFormBasis_one (cupData ord E a b u hlead) hab rfl) d
  exact Module.Free.of_basis (B.map (degPartEquivPiece ord E a b u hu hlead d))

include hu hlead in
/-- **The rank of each graded piece** is the number of words of length `d` with no factor
`x_a x_b`. -/
theorem finrank_piece (hab : a ≠ b) (d : ℕ) :
    (Module.finrank R (piece E d) : ℤ) = CupNormalWordCount.cnt a b d := by
  rw [← degRank_cupData ord E a b u hlead hab d, degRank,
    (degPartEquivPiece ord E a b u hu hlead d).finrank_eq]

end Bridge

section Isotropic

variable [DecidableEq R] [Nontrivial R] (B : LinearMap.BilinForm R (Fin n → R)) (a b : Fin n)
  (u : Rˣ) (hu : (u : R) = coef B a b)

include hu in
/-- **Over any nontrivial commutative ring**, if `B(e_a, e_a) = 0` and `B(e_a, e_b)` is a unit
(`a ≠ b`), every graded piece of the cup algebra of `B` is free. -/
theorem piece_free_isotropic (hab : a ≠ b) (haa : coef B a a = 0) (d : ℕ) :
    Module.Free R (piece (coef B) d) :=
  piece_free (CupKoszul.pairOrder a b) (coef B) a b u hu
    (CupKoszul.pair_hlead (coef B) a b haa hab) hab d

include hu in
/-- **Zhang's Hilbert series over a commutative ring.** If `B(e_a, e_a) = 0` and `B(e_a, e_b)` is
a unit (`a ≠ b`), the ranks of the graded pieces of the cup algebra of `B` are the coefficients of
`1/(1 − n t + t²)`. -/
theorem cupHilbert_isotropic (hab : a ≠ b) (haa : coef B a a = 0) :
    CupHilbert (n : ℤ) (fun d => (Module.finrank R (piece (coef B) d) : ℤ)) := by
  rw [show (fun d => (Module.finrank R (piece (coef B) d) : ℤ)) = CupNormalWordCount.cnt a b from
    funext (finrank_piece (CupKoszul.pairOrder a b) (coef B) a b u hu
      (CupKoszul.pair_hlead (coef B) a b haa hab) hab)]
  exact CupNormalWordCount.cnt_cupHilbert a b hab

end Isotropic

section Change

/-- The map on `A_B` induced by a change of generators `P`. -/
noncomputable def changeMap (P : Module.End R (Fin n → R)) (B : LinearMap.BilinForm R (Fin n → R)) :
    (MA (Fin n) R ⧸ cupIdeal (coef B)) →ₗ[R] (MA (Fin n) R ⧸ cupIdeal (coef (B.compl₁₂ P P))) :=
  (cupIdeal (coef B)).mapQ (cupIdeal (coef (B.compl₁₂ P P))) (subst P).toLinearMap
    (subst_cupIdeal P B)

theorem changeMap_piece (P : Module.End R (Fin n → R)) (B : LinearMap.BilinForm R (Fin n → R))
    (d : ℕ) : (piece (coef B) d).map (changeMap P B) ≤ piece (coef (B.compl₁₂ P P)) d := by
  rw [piece, piece, ← Submodule.map_comp, changeMap, Submodule.mapQ_mkQ, Submodule.map_comp]
  exact Submodule.map_mono (subst_degW P d)

/-- **An invertible change of generators is an isomorphism of graded pieces**, over any
commutative ring: `P Q = Q P = 1` identifies the degree-`d` piece of the cup algebra of
`B(P ·, P ·)` with that of `B`. -/
noncomputable def pieceEquiv (P Q : Module.End R (Fin n → R)) (B : LinearMap.BilinForm R (Fin n → R))
    (hPQ : P * Q = 1) (hQP : Q * P = 1) (d : ℕ) :
    piece (coef B) d ≃ₗ[R] piece (coef (B.compl₁₂ P P)) d := by
  set B' := B.compl₁₂ P P
  have hE : B'.compl₁₂ Q Q = B := by
    rw [CupCongruence.compl_compl, hPQ]
    ext x y
    simp
  have hΨ : cupIdeal (coef B') ≤ (cupIdeal (coef B)).comap (subst Q).toLinearMap := by
    have := subst_cupIdeal Q B'
    rwa [hE] at this
  let Ψ : (MA (Fin n) R ⧸ cupIdeal (coef B')) →ₗ[R] (MA (Fin n) R ⧸ cupIdeal (coef B)) :=
    (cupIdeal (coef B')).mapQ (cupIdeal (coef B)) (subst Q).toLinearMap hΨ
  have hΨle : (piece (coef B') d).map Ψ ≤ piece (coef B) d := by
    rw [piece, piece, ← Submodule.map_comp, Submodule.mapQ_mkQ, Submodule.map_comp]
    exact Submodule.map_mono (subst_degW Q d)
  have hinv : ∀ (S T : Module.End R (Fin n → R)), S * T = 1 → ∀ (I J : Submodule R (MA (Fin n) R))
      (hS : I ≤ J.comap (subst S).toLinearMap) (hT : J ≤ I.comap (subst T).toLinearMap) x,
      J.mapQ I (subst T).toLinearMap hT (I.mapQ J (subst S).toLinearMap hS x) = x := by
    intro S T hST I J hS hT x
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      show Submodule.Quotient.mk (subst T (subst S y)) = Submodule.Quotient.mk y
      rw [← AlgHom.comp_apply, subst_comp, hST, subst_one]
      rfl
  refine
    { toFun := fun x => ⟨changeMap P B x, changeMap_piece P B d ⟨x, x.2, rfl⟩⟩
      invFun := fun y => ⟨Ψ y, hΨle ⟨y, y.2, rfl⟩⟩
      map_add' := fun x y => by ext; simp
      map_smul' := fun c x => by ext; simp
      left_inv := fun x => Subtype.ext (hinv P Q hPQ _ _ (subst_cupIdeal P B) hΨ x.1)
      right_inv := fun y => Subtype.ext (hinv Q P hQP _ _ hΨ (subst_cupIdeal P B) y.1) }

end Change

section Degree

/-! ## The degree-`d` part of the cup ideal -/

/-- Length projection on the free algebra. -/
noncomputable def lenProj (d : ℕ) : MA (Fin n) R →ₗ[R] MA (Fin n) R :=
  (MonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap ∘ₗ
    (Finsupp.lsum R fun w : FreeMonoid (Fin n) =>
      if FreeMonoid.length w = d then Finsupp.lsingle w else 0) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

theorem lenProj_ofW (d : ℕ) (w : Monomial (Fin n)) :
    lenProj d (ofW w : MA (Fin n) R) = if w.length = d then ofW w else 0 := by
  unfold lenProj ofW
  by_cases h : w.length = d
  · have h' : (FreeMonoid.ofList w).length = d := h
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe, Finsupp.lsum_single,
      MonoidAlgebra.coeffLinearEquiv_apply, MonoidAlgebra.coeffLinearEquiv_symm_apply,
      MonoidAlgebra.coeff_single, if_pos h', h, ite_true]
    rfl
  · have h' : ¬(FreeMonoid.ofList w).length = d := h
    simp [h, h']

theorem lenProj_of_mem (d : ℕ) {x : MA (Fin n) R} (hx : x ∈ degW d) : lenProj d x = x := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨⟨w, hw⟩, rfl⟩ := hy
    rw [lenProj_ofW, if_pos hw]
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, hx, hy]
  | smul c x _ hx => rw [map_smul, hx]

theorem ofW_cup_ofW (E : Fin n → Fin n → R) (a b : Monomial (Fin n)) :
    ofW a * cup E * ofW b = ∑ p : Fin n × Fin n, E p.1 p.2 • ofW (a ++ [p.1, p.2] ++ b) := by
  rw [cup, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, ofW_append, ofW_append]

theorem lenProj_ctx (E : Fin n → Fin n → R) (d : ℕ) (a b : Monomial (Fin n)) :
    lenProj d (ofW a * cup E * ofW b) =
      if a.length + b.length + 2 = d then ofW a * cup E * ofW b else 0 := by
  rw [ofW_cup_ofW, map_sum]
  split_ifs with h
  · refine Finset.sum_congr rfl fun p _ => ?_
    rw [map_smul, lenProj_ofW, if_pos (by simp; omega)]
  · refine Finset.sum_eq_zero fun p _ => ?_
    rw [map_smul, lenProj_ofW, if_neg (by simp; omega), smul_zero]

/-- The words-in-context of length `d`. -/
def ctxSet (E : Fin n → Fin n → R) (d : ℕ) : Set (MA (Fin n) R) :=
  {y | ∃ a b : Monomial (Fin n), a.length + b.length + 2 = d ∧ y = ofW a * cup E * ofW b}

theorem cup_mem_degW (E : Fin n → Fin n → R) : cup E ∈ (degW 2 : Submodule R (MA (Fin n) R)) :=
  Submodule.sum_mem _ fun p _ => Submodule.smul_mem _ _ (ofW_mem_degW [p.1, p.2])

/-- **The degree-`d` part of the cup ideal is spanned by the words-in-context of length `d`.** -/
theorem degW_inf_cupIdeal (E : Fin n → Fin n → R) (d : ℕ) :
    degW d ⊓ cupIdeal E = Submodule.span R (ctxSet E d) := by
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
    have := degW_mul (degW_mul (ofW_mem_degW (R := R) a) (cup_mem_degW E)) (ofW_mem_degW b)
    rwa [show a.length + 2 + b.length = d by omega] at this

end Degree

end QOU.BraidsAndKnots.CupRingPiece
