import Leitner2005.Thesis.DistSkewPoisson
import Leitner2005.Thesis.Errata
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Proposition 6.2.9: the family `B_λ`

Setting and notation of Proposition 6.2.5 (`DistSkewPoisson`). For a commutative `R`-algebra `S`
and `t ∈ S` put

  `B_{S,t} = S⟨X⟩ / (η^p − R_<(η), η ζ − ζ η − t ι_<(π_<(η, ζ)) : η > ζ)`     (`Fam G p S t`).

The family `B_λ` is `B_{S,λ}` for `S = R[[λ]]` (weak formal deformations, Def. 2.1.4) or
`S = R[λ]` (evaluation at `λ = 1`). The free algebra is not completed: `B_λ` is an
`R[[λ]]`-algebra, as Def. 2.1.4 asks, and in the `λ`-adic completion the `δ^I_<`, which are
infinite in number, span only a dense submodule.

* `span_famBasis`: (1) the classes of the `δ^I_<` span `B_{S,t}` over `S`, for every `S`, `t`.
* `famWeakDeformation`: (2) `B_λ` is a weak formal deformation of `C_x`; the map
  `B_λ → C_x` has kernel `λ B_λ`.
* `famWeakDeformation_data`: (3) if `λ c = 0` implies `c ∈ λ B_λ`, the first order data of `B_λ`
  is `(a, b) ↦ π_<(a, b) − π_<(b, a)`. On letters `η > ζ` it is `π_<(η, ζ)`. It is
  antisymmetric, being the class of a commutator, so it is not `π_<` itself, which vanishes on
  increasing pairs.
* `famEvalOne`: (4) `B_{R[λ],λ} / (λ − 1) ≅ Dist(G)`.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.9, errata E6.18, E2.6.
-/

namespace Leitner2005.Thesis.DistWeakFamily

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis Leitner2005.Thesis.DistPresentationFull
  Leitner2005.Thesis.DistCommutativeModel Leitner2005.Thesis.DistSkewPoisson
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay

noncomputable section

set_option linter.unusedSectionVars false

/-! ### Normal-form words span the presented algebra -/

section Span

variable {X : Type*} [DecidableEq X] {S : Type*} [CommRing S] [Nontrivial S]
  {β : Type*} [LinearOrder β] [WellFoundedLT β] (P : DistPresentationData X S β)

/-- In `TX / I` the classes of the normal-form words span, whether or not the relations form a
Gröbner–Shirshov basis. -/
theorem presentedAlg_span :
    Submodule.span S (Set.range fun m : {m : Monomial X // NormalFormMonomial P.ord P.sys m} =>
      RingQuot.mkAlgHom S P.PresRel (ofW m.1)) = ⊤ := by
  classical
  let π : MA X S →ₗ[S] P.PresentedAlg := (RingQuot.mkAlgHom S P.PresRel).toLinearMap
  have hker : ctxSpan (sysRels P.sys) ≤ LinearMap.ker π := fun z hz =>
    (P.mkAlgHom_eq_zero_iff_mem_ctxSpan z).mpr hz
  let e : QuotAlg P.sys ≃ₗ[S] MA X S ⧸ ctxSpan (sysRels P.sys) :=
    Submodule.Quotient.equiv _ _ freeAlgEquivMA (systemIdeal_map P.sys)
  let φ : QuotAlg P.sys →ₗ[S] P.PresentedAlg :=
    ((ctxSpan (sysRels P.sys)).liftQ π hker).comp e.toLinearMap
  have hφ : ∀ m : {m : Monomial X // NormalFormMonomial P.ord P.sys m},
      φ (NFBasis.nfVec m) = RingQuot.mkAlgHom S P.PresRel (ofW m.1) := by
    intro m
    simp only [φ, e, π, NFBasis.nfVec, toQuot, Submodule.mkQ_apply, LinearMap.comp_apply,
      LinearEquiv.coe_toLinearMap, Submodule.Quotient.equiv_apply, Submodule.mapQ_apply,
      freeAlgEquivMA_mk, toMA_single, Submodule.liftQ_apply, AlgHom.toLinearMap_apply]
  rw [eq_top_iff]
  rintro x -
  obtain ⟨z, rfl⟩ := RingQuot.mkAlgHom_surjective S P.PresRel x
  have hx : φ (e.symm (Submodule.Quotient.mk z)) = RingQuot.mkAlgHom S P.PresRel z := by
    simp only [φ, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, LinearEquiv.apply_symm_apply]
    exact Submodule.liftQ_apply _ _ _
  rw [← hx]
  have h := Submodule.mem_map_of_mem (f := φ)
    (nfVec_span_of_unit_lc P.lc_isUnit (Submodule.mem_top (x := e.symm (Submodule.Quotient.mk z))))
  rw [Submodule.map_span, ← Set.range_comp] at h
  exact (Submodule.span_mono (Set.range_subset_range_iff_exists_comp.mpr
    ⟨id, funext fun m => hφ m⟩)) h

end Span

/-! ### The family -/

section Family

variable {R : Type*} [CommRing R] {X : Type*} (S : Type*) [CommRing S] [Algebra R S]

/-- Extension of scalars `R⟨X⟩ → S⟨X⟩`. -/
def extMA : MA X R →ₐ[R] MA X S := MonoidAlgebra.lift R _ _ (MonoidAlgebra.of S (FreeMonoid X))

lemma extMA_ofW (w : List X) : extMA (R := R) S (ofW w) = ofW w := by
  rw [extMA, ofW, MonoidAlgebra.lift_single, one_smul]; rfl

lemma extMA_apply (z : MA X R) (w : FreeMonoid X) :
    (extMA S z).coeff w = algebraMap R S (z.coeff w) := by
  classical
  induction z using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [map_add, MonoidAlgebra.coeff_add, MonoidAlgebra.coeff_add, Finsupp.add_apply,
      Finsupp.add_apply, ha, hb, map_add]
  | single v r =>
    rw [extMA, MonoidAlgebra.lift_single, MonoidAlgebra.of_apply, MonoidAlgebra.smul_single,
      Algebra.smul_def, mul_one, MonoidAlgebra.coeff_single, MonoidAlgebra.coeff_single,
      Finsupp.single_apply, Finsupp.single_apply]
    split_ifs <;> simp

lemma mem_support_extMA {z : MA X R} {w : FreeMonoid X} (h : w ∈ (extMA S z).coeff.support) :
    w ∈ z.coeff.support := by
  rw [Finsupp.mem_support_iff, extMA_apply] at h
  exact Finsupp.mem_support_iff.mpr fun h0 => h (by rw [h0, map_zero])

variable {ι : Type*} [LinearOrder ι] [Fintype ι] [Nonempty ι] (G : FormalGroupLaw R ι) (p : ℕ)
  [hp : Fact p.Prime] [CharP R p] [Nontrivial R] (t : S)

/-- The presentation of `B_{S,t}`: the `p`-power relations of `Dist(G)`, and its commutator
relations with right-hand side multiplied by `t`. -/
def famData : DistPresentationData (ι × ℕ) S (Lex (ι × ℕ)) where
  inhabited := inferInstance
  p := p
  hp := hp.out.two_le
  wt x := p ^ x.2
  wt_pos _ := pow_pos hp.out.pos _
  rank := toLex
  rank_inj := toLex.injective
  Fpow η := extMA S ((presData G p).Fpow η)
  Fpow_wt η w hw := (presData G p).Fpow_wt η w (mem_support_extMA S hw)
  πtilde η ζ := t • extMA S ((presData G p).πtilde η ζ)
  πtilde_wt η ζ h w hw :=
    (presData G p).πtilde_wt η ζ h w (mem_support_extMA S (Finsupp.support_smul hw))

/-- The `S`-algebra `B_{S,t}`; the family `B_λ` is `Fam G p R⟦X⟧ X`. -/
abbrev Fam : Type _ := (famData S G p t).PresentedAlg

/-- The quotient map `S⟨X⟩ → B_{S,t}`. -/
abbrev qF : MA (ι × ℕ) S →ₐ[S] Fam S G p t := RingQuot.mkAlgHom S (famData S G p t).PresRel

/-- The class of `δ^I_<` in `B_{S,t}`. -/
def famBasis (I : ι →₀ ℕ) : Fam S G p t := qF S G p t (ofW (word p I))

/-- **Proposition 6.2.9 (1).** `B_{S,t}` is spanned over `S` by the `δ^I_<`. -/
theorem span_famBasis [Nontrivial S] :
    Submodule.span S (Set.range (famBasis S G p t)) = ⊤ := by
  rw [← presentedAlg_span (famData S G p t)]
  congr 1
  ext x
  constructor
  · rintro ⟨I, rfl⟩
    refine ⟨⟨word p I, ?_⟩, rfl⟩
    have h := nf_word G p I
    rw [DistPresentationData.normalFormMonomial_iff] at h ⊢
    exact h
  · rintro ⟨⟨m, hm⟩, rfl⟩
    refine ⟨idx p m, ?_⟩
    have h : word p (idx p m) = m := by
      refine word_idx_of_nf G p ?_
      rw [DistPresentationData.normalFormMonomial_iff] at hm ⊢
      exact hm
    rw [famBasis, h]

/-! ### Specialisation -/

section Eval

variable {S} {D : Type*} [Ring D] [Algebra R D] (g : ι × ℕ → D) (ε : S →ₐ[R] R)

/-- The map `S⟨X⟩ → D` that is `ε` on scalars and `g` on letters. -/
def evF : MA (ι × ℕ) S →ₐ[R] D :=
  MonoidAlgebra.liftNCAlgHom ((Algebra.ofId R D).comp ε) (FreeMonoid.lift g)
    fun _ _ => Algebra.commutes _ _

lemma evF_single (w : FreeMonoid (ι × ℕ)) (s : S) :
    evF g ε (MonoidAlgebra.single w s) = ε s • FreeMonoid.lift g w := by
  rw [evF]; erw [MonoidAlgebra.coe_liftNCAlgHom, MonoidAlgebra.liftNC_single]; rw [Algebra.smul_def]
  rfl

lemma evF_smul (s : S) (z : MA (ι × ℕ) S) : evF g ε (s • z) = ε s • evF g ε z := by
  induction z using MonoidAlgebra.induction_linear with
  | zero => rw [smul_zero, map_zero, smul_zero]
  | add a b ha hb => rw [smul_add, map_add, map_add, ha, hb, smul_add]
  | single w r =>
    have h1 := evF_single g ε w (s * r)
    have h2 := evF_single g ε w r
    rw [MonoidAlgebra.smul_single, smul_eq_mul]
    exact h1.trans (by rw [map_mul, mul_smul, ← h2])

lemma evF_extMA (z : MA (ι × ℕ) R) :
    evF g ε (extMA S z) = DistPresentationData.evalMA R g z := by
  have : (evF g ε).comp (extMA S) = DistPresentationData.evalMA R g := by
    refine MonoidAlgebra.algHom_ext (fun w => ?_) (Subsingleton.elim _ _)
    rw [AlgHom.comp_apply, extMA, MonoidAlgebra.lift_single, one_smul, MonoidAlgebra.of_apply,
      evF_single, map_one, one_smul, DistPresentationData.evalMA, MonoidAlgebra.lift_single, one_smul]
  exact congrArg (fun f => f z) this

lemma evF_ofW (w : List (ι × ℕ)) :
    evF g ε (ofW w) = DistPresentationData.evalMA R g (ofW w) := by
  rw [← extMA_ofW (R := R) S, evF_extMA]

variable
  (hpow : ∀ η, DistPresentationData.evalMA R g (ofW (List.replicate p η)) =
    DistPresentationData.evalMA R g ((presData G p).Fpow η))
  (hcomm : ∀ η ζ, toLex ζ < toLex η → DistPresentationData.evalMA R g (ofW [η, ζ]) =
    DistPresentationData.evalMA R g (ofW [ζ, η]) +
      ε t • DistPresentationData.evalMA R g ((presData G p).πtilde η ζ))

/-- The specialisation `B_{S,t} → D` along `ε : S → R`, for an algebra `D` in which the relations
of `B_{R,ε(t)}` hold. -/
def famEval : Fam S G p t →ₐ[R] D :=
  RingQuot.liftAlgHom R ⟨evF g ε, by
    intro a b h
    cases h with
    | pow η =>
      change evF g ε (ofW (List.replicate p η)) = evF g ε (extMA S _)
      rw [evF_extMA, evF_ofW, hpow]
    | comm η ζ h =>
      change evF g ε _ = evF g ε (_ + t • extMA S _)
      rw [map_add, evF_smul, evF_extMA, evF_ofW, evF_ofW, hcomm η ζ h]⟩

lemma famEval_qF (z : MA (ι × ℕ) S) :
    famEval G p t g ε hpow hcomm (qF S G p t z) = evF g ε z := by
  have h : qF S G p t z = RingQuot.mkAlgHom R (famData S G p t).PresRel z := by
    simp [RingQuot.mkAlgHom_def, RingQuot.mkRingHom_def]
  rw [h]
  exact RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _

lemma famEval_smul (s : S) (b : Fam S G p t) :
    famEval G p t g ε hpow hcomm (s • b) = ε s • famEval G p t g ε hpow hcomm b := by
  obtain ⟨z, rfl⟩ := RingQuot.mkAlgHom_surjective S _ b
  rw [← map_smul, famEval_qF, famEval_qF, evF_smul]

variable (B : Module.Basis (ι →₀ ℕ) R D)
  (hB : ∀ I, B I = DistPresentationData.evalMA R g (ofW (word p I)))

include hB in
lemma famEval_famBasis (I : ι →₀ ℕ) :
    famEval G p t g ε hpow hcomm (famBasis S G p t I) = B I := by
  rw [famBasis, famEval_qF, evF_ofW, hB]

include hB in
lemma famEval_surjective : Function.Surjective (famEval G p t g ε hpow hcomm) := by
  intro d
  refine ⟨(B.repr d).sum fun I c => c • famBasis S G p t I, ?_⟩
  rw [map_finsuppSum]
  simp only [map_smul, famEval_famBasis G p t g ε hpow hcomm B hB]
  exact B.linearCombination_repr d

include hB in
/-- If `ker ε = u S`, the specialisation `B_{S,t} → D` has kernel `u B_{S,t}`. -/
theorem famEval_eq_zero_iff [Nontrivial S] {u : S} (hu : ∀ s, ε s = 0 ↔ ∃ s', s = u * s')
    (b : Fam S G p t) :
    famEval G p t g ε hpow hcomm b = 0 ↔ ∃ c, b = u • c := by
  constructor
  · intro h
    have hb : b ∈ Submodule.span S (Set.range (famBasis S G p t)) := by
      rw [span_famBasis]; trivial
    rw [Finsupp.mem_span_range_iff_exists_finsupp] at hb
    obtain ⟨c, rfl⟩ := hb
    rw [map_finsuppSum] at h
    simp only [famEval_smul, famEval_famBasis G p t g ε hpow hcomm B hB] at h
    have h0 : ∀ I ∈ c.support, ε (c I) = 0 :=
      linearIndependent_iff'.mp B.linearIndependent c.support (fun I => ε (c I)) h
    choose! d hd using fun I hI => (hu (c I)).mp (h0 I hI)
    refine ⟨∑ I ∈ c.support, d I • famBasis S G p t I, ?_⟩
    rw [Finset.smul_sum]
    exact Finset.sum_congr rfl fun I hI => by rw [smul_smul, ← hd I hI]
  · rintro ⟨c, rfl⟩
    rw [famEval_smul, (hu u).mpr ⟨1, (mul_one u).symm⟩, zero_smul]

end Eval

/-! ### The specialisation to `C_x` and the commutators -/

section ToCx

variable {S} (ε : S →ₐ[R] R)

lemma evalMA_cgen (z : MA (ι × ℕ) R) :
    DistPresentationData.evalMA R (cgen G p) z = qC G p z := by
  have : DistPresentationData.evalMA R (cgen G p) = qC G p := by
    refine MonoidAlgebra.algHom_ext (fun w => ?_) (Subsingleton.elim _ _)
    rw [DistPresentationData.evalMA, MonoidAlgebra.lift_single, one_smul]
    exact (FreeMonoid.lift_apply _ _).trans (qC_ofW G p w.toList).symm
  exact congrArg (fun f => f z) this

/-- The specialisation `B_{S,t} → C_x` along `ε : S → R` with `ε(t) = 0`. -/
def famToCx (hε : ε t = 0) : Fam S G p t →ₐ[R] Cx G p :=
  famEval G p t (cgen G p) ε
    (fun η => by
      rw [evalMA_cgen, evalMA_cgen]
      exact RingQuot.mkAlgHom_rel R (CRel.pow (G := G) (p := p) η))
    fun η ζ _ => by
      rw [hε, zero_smul, add_zero, evalMA_cgen, evalMA_cgen]
      exact RingQuot.mkAlgHom_rel R (CRel.comm (G := G) (p := p) η ζ)

variable (hε : ε t = 0)

lemma famToCx_qF_ofW (w : List (ι × ℕ)) :
    famToCx G p t ε hε (qF S G p t (ofW w)) = cmon G p (cnt w) := by
  rw [famToCx, famEval_qF, evF_ofW, evalMA_cgen, qC_ofW_eq_cmon]

lemma famToCx_smul_t (c : Fam S G p t) : famToCx G p t ε hε (t • c) = 0 := by
  rw [famToCx, famEval_smul, hε, zero_smul]

variable {G} {G' : FormalGroupLaw R ι} (hgeo : DistCommutativeModel.IsOneGeometric G G')
  (hc : ∀ μ ν : Dist R ι, conv G' μ ν = conv G' ν μ)

/-- The antisymmetrisation of the lift of `π_<` to polynomials. -/
def skewLift (a b : MvPolynomial (ι × ℕ) R) : Cx G p :=
  psi G p (liftBider p hgeo hc a b) - psi G p (liftBider p hgeo hc b a)

lemma skewLift_mul_left (a a' b : MvPolynomial (ι × ℕ) R) :
    skewLift p hgeo hc (a * a') b =
      psi G p a * skewLift p hgeo hc a' b + skewLift p hgeo hc a b * psi G p a' := by
  simp only [skewLift, PoissonAlgebra.polyBider_mul_left, PoissonAlgebra.polyBider_mul_right,
    map_add, map_mul]
  ring

lemma skewLift_swap (a b : MvPolynomial (ι × ℕ) R) :
    skewLift p hgeo hc a b = -skewLift p hgeo hc b a := (neg_sub _ _).symm

lemma skewLift_one_left (b : MvPolynomial (ι × ℕ) R) : skewLift p hgeo hc 1 b = 0 := by
  have h := skewLift_mul_left p hgeo hc 1 1 b
  rw [one_mul, map_one, one_mul, mul_one] at h
  simpa using h

/-- `x y − y x = t c` for some `c` with image `u` in `C_x`. -/
def CommClass (x y : Fam S G p t) (u : Cx G p) : Prop :=
  ∃ c, x * y - y * x = t • c ∧ famToCx G p t ε hε c = u

variable {p t ε hε}

lemma CommClass.symm {x y : Fam S G p t} {u : Cx G p} (h : CommClass p t ε hε x y u) :
    CommClass p t ε hε y x (-u) := by
  obtain ⟨c, h, rfl⟩ := h
  exact ⟨-c, by rw [smul_neg, ← h, neg_sub], map_neg _ _⟩

lemma CommClass.mul_left {x x' y : Fam S G p t} {u u' : Cx G p}
    (h : CommClass p t ε hε x y u) (h' : CommClass p t ε hε x' y u') :
    CommClass p t ε hε (x * x') y
      (famToCx G p t ε hε x * u' + u * famToCx G p t ε hε x') := by
  obtain ⟨c, h, rfl⟩ := h
  obtain ⟨c', h', rfl⟩ := h'
  refine ⟨x * c' + c * x', ?_, by rw [map_add, map_mul, map_mul]⟩
  rw [smul_add, ← mul_smul_comm, ← smul_mul_assoc, ← h, ← h']
  simp only [mul_sub, sub_mul, mul_assoc]; abel

lemma CommClass.add_left {x x' y : Fam S G p t} {u u' : Cx G p}
    (h : CommClass p t ε hε x y u) (h' : CommClass p t ε hε x' y u') :
    CommClass p t ε hε (x + x') y (u + u') := by
  obtain ⟨c, h, rfl⟩ := h
  obtain ⟨c', h', rfl⟩ := h'
  refine ⟨c + c', ?_, map_add _ _ _⟩
  rw [smul_add, ← h, ← h']
  noncomm_ring

lemma CommClass.smul_left {x y : Fam S G p t} {u : Cx G p} (r : R)
    (h : CommClass p t ε hε x y u) : CommClass p t ε hε (r • x) y (r • u) := by
  obtain ⟨c, h, rfl⟩ := h
  refine ⟨r • c, ?_, map_smul _ _ _⟩
  rw [smul_mul_assoc, mul_smul_comm, ← algebraMap_smul S r (x * y), ← algebraMap_smul S r (y * x),
    ← smul_sub, h, ← algebraMap_smul S r c, smul_smul, smul_smul, mul_comm]

lemma commClass_zero_left (y : Fam S G p t) : CommClass p t ε hε 0 y 0 :=
  ⟨0, by simp, map_zero _⟩

variable (p t ε hε)

/-- Two letters: the relation `G_{η,ζ,λ}`. -/
lemma commClass_letters (η ζ : ι × ℕ) :
    CommClass p t ε hε (qF S G p t (ofW [η])) (qF S G p t (ofW [ζ]))
      (piGenC G p η ζ - piGenC G p ζ η) := by
  have key : ∀ η ζ : ι × ℕ, toLex ζ < toLex η →
      CommClass p t ε hε (qF S G p t (ofW [η])) (qF S G p t (ofW [ζ]))
        (piGenC G p η ζ - piGenC G p ζ η) := by
    intro η ζ h
    refine ⟨qF S G p t (extMA S ((presData G p).πtilde η ζ)), ?_, ?_⟩
    · have h1 := RingQuot.mkAlgHom_rel S
        (DistPresentationData.PresRel.comm (P := famData S G p t) η ζ h)
      rw [← map_mul, ← map_mul, ← ofW_append, ← ofW_append, ← map_smul]
      refine sub_eq_iff_eq_add'.mpr (h1.trans (map_add _ _ _))
    · rw [famToCx, famEval_qF, evF_extMA, evalMA_cgen, piGenC, piGenC, if_pos h,
        if_neg (not_lt_of_gt h), sub_zero]
  rcases lt_trichotomy (toLex ζ) (toLex η) with h | h | h
  · exact key η ζ h
  · obtain rfl : ζ = η := toLex.injective h
    rw [sub_self]
    exact ⟨0, by simp, map_zero _⟩
  · have := (key ζ η h).symm
    rwa [neg_sub] at this

/-- The polynomial monomial of a word. -/
abbrev wmon (w : List (ι × ℕ)) : MvPolynomial (ι × ℕ) R := MvPolynomial.monomial (cnt w) 1

lemma wmon_cons (x : ι × ℕ) (w : List (ι × ℕ)) :
    (wmon (x :: w) : MvPolynomial (ι × ℕ) R) = MvPolynomial.X x * wmon w := by
  rw [wmon, cnt_cons, MvPolynomial.X, MvPolynomial.monomial_mul, one_mul]

lemma commClass_of_letters {y : Fam S G p t} {b : MvPolynomial (ι × ℕ) R}
    (h : ∀ x : ι × ℕ, CommClass p t ε hε (qF S G p t (ofW [x])) y
      (skewLift p hgeo hc (MvPolynomial.X x) b)) (w : List (ι × ℕ)) :
    CommClass p t ε hε (qF S G p t (ofW w)) y (skewLift p hgeo hc (wmon w) b) := by
  induction w with
  | nil =>
    rw [ofW_nil, map_one, wmon, cnt_nil, show (MvPolynomial.monomial 0 (1 : R)) = 1 from rfl,
      skewLift_one_left]
    exact ⟨0, by simp, map_zero _⟩
  | cons x w ih =>
    have := (h x).mul_left ih
    rw [famToCx_qF_ofW, famToCx_qF_ofW, ← map_mul, ← ofW_append] at this
    rw [wmon_cons, skewLift_mul_left]
    convert this using 3
    all_goals first | rfl | rw [cnt_cons, cnt_nil, add_zero, cmon_single, psi, MvPolynomial.aeval_X]

/-- The commutator of two words is `t c`, where `c` maps to the antisymmetrisation of `π_<`. -/
lemma commClass_words (v w : List (ι × ℕ)) :
    CommClass p t ε hε (qF S G p t (ofW v)) (qF S G p t (ofW w))
      (skewLift p hgeo hc (wmon v) (wmon w)) := by
  refine commClass_of_letters p t ε hε hgeo hc (fun x => ?_) v
  rw [skewLift_swap]
  refine (commClass_of_letters p t ε hε hgeo hc (fun y => ?_) w).symm
  have h := commClass_letters (G := G) p t ε hε y x
  rwa [skewLift, PoissonAlgebra.polyBider_X_X, PoissonAlgebra.polyBider_X_X, psi_liftPoly,
    psi_liftPoly]

/-- The lift `ι_< : C_x → B_{S,t}`, `δ^I_< ↦ δ^I_<`. -/
def famIota : Cx G p →ₗ[R] Fam S G p t := (cxBasis p hgeo hc).constr R (famBasis S G p t)

lemma famIota_basis (I : ι →₀ ℕ) :
    famIota p t hgeo hc (cxBasis p hgeo hc I) = famBasis S G p t I :=
  Module.Basis.constr_basis _ _ _ _

lemma famToCx_famIota (a : Cx G p) : famToCx G p t ε hε (famIota p t hgeo hc a) = a := by
  have : (famToCx G p t ε hε).toLinearMap ∘ₗ famIota p t hgeo hc = LinearMap.id :=
    (cxBasis p hgeo hc).ext fun I => by
      rw [LinearMap.comp_apply, famIota_basis, AlgHom.toLinearMap_apply, LinearMap.id_apply,
        famBasis, famToCx_qF_ofW, cxBasis_eq_cmon, dig]
  exact congrArg (fun f => f a) this

/-- **The commutator of `B_{S,t}` to first order**, with no torsion hypothesis: for
`a, b ∈ C_x`, `ι(a) ι(b) − ι(b) ι(a) = t c` with `c ↦ π_<(a, b) − π_<(b, a)`. -/
theorem commClass_famIota (a b : Cx G p) :
    CommClass p t ε hε (famIota p t hgeo hc a) (famIota p t hgeo hc b)
      (piLt p hgeo hc a b - piLt p hgeo hc b a) := by
  have main : ∀ I J, CommClass p t ε hε (famIota p t hgeo hc (cxBasis p hgeo hc I))
      (famIota p t hgeo hc (cxBasis p hgeo hc J))
      (piLt p hgeo hc (cxBasis p hgeo hc I) (cxBasis p hgeo hc J) -
        piLt p hgeo hc (cxBasis p hgeo hc J) (cxBasis p hgeo hc I)) := by
    intro I J
    rw [famIota_basis, famIota_basis, piLt_apply, piLt_apply, liftPoly_basis, liftPoly_basis]
    exact commClass_words p t ε hε hgeo hc _ _
  have left : ∀ (y : Cx G p), (∀ I, CommClass p t ε hε
      (famIota p t hgeo hc (cxBasis p hgeo hc I)) (famIota p t hgeo hc y)
      (piLt p hgeo hc (cxBasis p hgeo hc I) y - piLt p hgeo hc y (cxBasis p hgeo hc I))) →
      ∀ x, CommClass p t ε hε (famIota p t hgeo hc x) (famIota p t hgeo hc y)
        (piLt p hgeo hc x y - piLt p hgeo hc y x) := by
    intro y hy x
    have hx : x ∈ Submodule.span R (Set.range (cxBasis p hgeo hc)) := by
      rw [(cxBasis p hgeo hc).span_eq]; trivial
    induction hx using Submodule.span_induction with
    | zero => simpa using commClass_zero_left (hε := hε) (famIota p t hgeo hc y)
    | mem x hx => obtain ⟨I, rfl⟩ := hx; exact hy I
    | add x x' _ _ h h' =>
      convert h.add_left h' using 1
      · rw [map_add]
      · rw [map_add, map_add, LinearMap.add_apply]; ring
    | smul r x _ h =>
      convert h.smul_left r using 1
      · rw [map_smul]
      · rw [map_smul, map_smul, LinearMap.smul_apply, smul_sub]
  refine left b (fun I => ?_) a
  have h := (left (cxBasis p hgeo hc I) (fun J => main J I) b).symm
  rwa [neg_sub] at h

end ToCx

/-! ### Proposition 6.2.9 -/

section Main

variable {G} {G' : FormalGroupLaw R ι} (hgeo : DistCommutativeModel.IsOneGeometric G G')
  (hc : ∀ μ ν : Dist R ι, conv G' μ ν = conv G' ν μ)

variable (R) in
/-- Reduction modulo `λ`, `R[[λ]] → R`. -/
def modLam : PowerSeries R →ₐ[R] R :=
  { PowerSeries.constantCoeff (R := R) with
    commutes' := fun r => by
      rw [PowerSeries.algebraMap_eq]; exact PowerSeries.constantCoeff_C r }

lemma modLam_X : modLam R PowerSeries.X = 0 := PowerSeries.constantCoeff_X

variable (G) in
/-- The family `B_λ` over `R[[λ]]`. -/
abbrev BLam : Type _ := Fam (PowerSeries R) G p PowerSeries.X

/-- **Proposition 6.2.9 (2).** `B_λ` is a weak formal deformation of `C_x` (Def. 2.1.4), for the
basis `δ^I_<` and the lift `ι_<`; in particular `B_λ / λ B_λ ≅ C_x`. -/
def famWeakDeformation : WeakFormalDeformation (Cx G p) (BLam G p) (cxBasis p hgeo hc) where
  q := famToCx G p PowerSeries.X (modLam R) modLam_X
  q_surjective a := ⟨_, famToCx_famIota p PowerSeries.X (modLam R) modLam_X hgeo hc a⟩
  ker_q b := by
    refine famEval_eq_zero_iff G p _ _ _ _ _ (cxBasis p hgeo hc) (fun I => ?_) (fun s => ?_) b
    · rw [evalMA_cgen, cxBasis_eq_qC]
    · exact PowerSeries.X_dvd_iff.symm
  ι := famIota p PowerSeries.X hgeo hc
  span_eq_top := by
    simp only [famIota_basis]
    exact span_famBasis (PowerSeries R) G p PowerSeries.X
  q_ι a := famToCx_famIota p PowerSeries.X (modLam R) modLam_X hgeo hc a

/-- The antisymmetrisation `(a, b) ↦ π_<(a, b) − π_<(b, a)` of the skew bracket. -/
def piAnti : Cx G p →ₗ[R] Cx G p →ₗ[R] Cx G p := piLt p hgeo hc - (piLt p hgeo hc).flip

/-- On letters `η > ζ`, the antisymmetrisation is `π_<(η, ζ)`. -/
lemma piAnti_cgen {η ζ : ι × ℕ} (h : toLex ζ < toLex η) :
    piAnti p hgeo hc (cgen G p η) (cgen G p ζ) = piLt p hgeo hc (cgen G p η) (cgen G p ζ) := by
  rw [piAnti, LinearMap.sub_apply, LinearMap.sub_apply, LinearMap.flip_apply, piLt_cgen, piLt_cgen,
    piGenC, piGenC, if_neg (not_lt_of_gt h), sub_zero]

/-- **Proposition 6.2.9 (3).** The commutator of `B_λ` is `λ` times the antisymmetrisation of
`π_<`, modulo `λ²`. This needs no hypothesis on torsion. -/
theorem famWeakDeformation_comm (a b : Cx G p) : ∃ c : BLam G p,
    (famWeakDeformation p hgeo hc).ι a * (famWeakDeformation p hgeo hc).ι b -
      (famWeakDeformation p hgeo hc).ι b * (famWeakDeformation p hgeo hc).ι a =
        (PowerSeries.X : PowerSeries R) • c ∧
    (famWeakDeformation p hgeo hc).q c = piAnti p hgeo hc a b :=
  commClass_famIota p PowerSeries.X (modLam R) modLam_X hgeo hc a b

/-- **Proposition 6.2.9 (3), first order data.** The antisymmetrisation of `π_<` is the first
order data of `B_λ` (Def. 2.1.5) if and only if `λ c = 0` implies `c ∈ λ B_λ`. -/
theorem famWeakDeformation_data_iff :
    IsWeakDeformationData (famWeakDeformation p hgeo hc) (piAnti p hgeo hc) ↔
      ∀ c : BLam G p, (PowerSeries.X : PowerSeries R) • c = 0 →
        ∃ c', c = (PowerSeries.X : PowerSeries R) • c' := by
  constructor
  · intro h c hc0
    refine ((famWeakDeformation p hgeo hc).ker_q c).mp ?_
    have := h 0 0 c (by rw [hc0]; simp)
    rw [this]; simp
  · intro h a b c hab
    obtain ⟨c', h1, h2⟩ := famWeakDeformation_comm p hgeo hc a b
    rw [← h2]
    exact (famWeakDeformation p hgeo hc).q_eq_of_smul_eq
      (fun d hd => ((famWeakDeformation p hgeo hc).ker_q d).mpr (h d hd)) (hab.symm.trans h1)

variable (G) in
/-- **Proposition 6.2.9 (4).** Evaluation at `λ = 1`: the `R[λ]`-form of `B_λ` maps onto
`Dist(G)`. -/
def famEvalOne : Fam (Polynomial R) G p Polynomial.X →ₐ[R] DistConvAlg G :=
  letI := Classical.decEq R
  famEval G p Polynomial.X (gen G p) (Polynomial.aeval 1) (presData_hpow G p) fun η ζ _ => by
    rw [Polynomial.aeval_X, one_smul, ← map_add]
    exact presData_hcomm G p η ζ

variable (G) in
lemma famEvalOne_famBasis (I : ι →₀ ℕ) :
    famEvalOne G p (famBasis (Polynomial R) G p Polynomial.X I) = ofDist G (mbasis G p I) :=
  famEval_famBasis (D := DistConvAlg G) G p _ _ _ _ _ (mbasis G p)
    (fun I => (mbasis_apply G p I).trans (evalMA_word G p I).symm) I

variable (G) in
theorem famEvalOne_surjective : Function.Surjective (famEvalOne G p) :=
  famEval_surjective (D := DistConvAlg G) G p _ _ _ _ _ (mbasis G p)
    (fun I => (mbasis_apply G p I).trans (evalMA_word G p I).symm)

variable (G) in
/-- The kernel of evaluation at `λ = 1` is `(λ − 1) B_λ`. -/
theorem famEvalOne_eq_zero_iff (b : Fam (Polynomial R) G p Polynomial.X) :
    famEvalOne G p b = 0 ↔ ∃ c, b = (Polynomial.X - 1 : Polynomial R) • c :=
  famEval_eq_zero_iff (D := DistConvAlg G) G p _ _ _ _ _ (mbasis G p)
    (fun I => (mbasis_apply G p I).trans (evalMA_word G p I).symm)
    (fun s => by
      rw [← Polynomial.C_1]
      exact Polynomial.dvd_iff_isRoot.symm) b

/-- **Proposition 6.2.9.** For `G` as in Proposition 6.2.5 and `B_λ` the `R[[λ]]`-algebra on the
letters `η` with relations `η^p = R_<(η)`, `η ζ − ζ η = λ ι_<(π_<(η, ζ))` for `η > ζ`:

1. `B_λ` is spanned over `R[[λ]]` by the `δ^I_<`;
2. `B_λ` is a weak formal deformation `W` of `C_x`, with `W.ι` sending `δ^I_<` to `δ^I_<`;
3. commutators in `B_λ` are `λ (π_<(a, b) − π_<(b, a))` modulo `λ²`, and this bracket is the first
   order data of `W` if and only if `λ c = 0` implies `c ∈ λ B_λ`;
4. evaluation at `λ = 1` of the `R[λ]`-form of `B_λ` is a surjection onto `Dist(G)` with kernel
   `(λ − 1) B_λ`, sending `δ^I_<` to `δ^I_<`. -/
theorem weak_deformation_family :
    Submodule.span (PowerSeries R) (Set.range (famBasis (PowerSeries R) G p PowerSeries.X)) = ⊤ ∧
    (∃ W : WeakFormalDeformation (Cx G p) (BLam G p) (cxBasis p hgeo hc),
      (∀ I, W.ι (cxBasis p hgeo hc I) = famBasis (PowerSeries R) G p PowerSeries.X I) ∧
      (∀ a b, ∃ c, W.ι a * W.ι b - W.ι b * W.ι a = (PowerSeries.X : PowerSeries R) • c ∧
        W.q c = piLt p hgeo hc a b - piLt p hgeo hc b a) ∧
      (IsWeakDeformationData W (piAnti p hgeo hc) ↔
        ∀ c : BLam G p, (PowerSeries.X : PowerSeries R) • c = 0 →
          ∃ c', c = (PowerSeries.X : PowerSeries R) • c')) ∧
    ∃ e : Fam (Polynomial R) G p Polynomial.X →ₐ[R] DistConvAlg G,
      (∀ I, e (famBasis (Polynomial R) G p Polynomial.X I) = ofDist G (mbasis G p I)) ∧
      Function.Surjective e ∧
      ∀ b, e b = 0 ↔ ∃ c, b = (Polynomial.X - 1 : Polynomial R) • c :=
  ⟨span_famBasis (PowerSeries R) G p PowerSeries.X,
    ⟨famWeakDeformation p hgeo hc, famIota_basis p PowerSeries.X hgeo hc,
      famWeakDeformation_comm p hgeo hc, famWeakDeformation_data_iff p hgeo hc⟩,
    famEvalOne G p, famEvalOne_famBasis G p, famEvalOne_surjective G p,
    famEvalOne_eq_zero_iff G p⟩

end Main

end Family

end

end Leitner2005.Thesis.DistWeakFamily
