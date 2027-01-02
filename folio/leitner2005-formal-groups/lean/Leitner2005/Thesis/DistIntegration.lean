import Leitner2005.Thesis.DistDvps
import Leitner2005.Thesis.DistMorphism
import MathlibExt.CoproductDescent

/-!
# Proposition 6.2.13: integration of skew-Poisson data

Let `H = ∏ H_i` be a product of one-dimensional commutative formal group laws over a commutative
ring of characteristic `p`, `X = {δ_{x_i^{p^r}}}` the letters, and `π : X × X → TX` a bracket on
letters (`SkewData`) which

* is filtered: `π(η, ζ)` has weight below that of `η ζ`;
* has internal symmetry: `π(η, ζ) = 0` for letters `η`, `ζ` of one `H_i`;
* satisfies the Gröbner–Shirshov condition 6.2.4.1(a): the relations `η^p = R_<(η)`,
  `η ζ − ζ η = π(η, ζ)` (`η > ζ`) form a Gröbner–Shirshov basis of the ideal `I` they generate;
* is strongly multiplicative, (6.2.7.1), modulo `I ⊗ TX + TX ⊗ I`.

**Proposition 6.2.13** (`integration`). `D = TX / I` is `Dist(G)` for a formal group law `G`, and
the coordinates of `G` are 1-geometric with one-parameter subgroups the `H_i`. The letter `η` goes
to `δ_{x_i^{p^r}}`, so in `Dist(G)` the commutator of two letters is their bracket.

Proof. The normal words of `D` are those of `Dist(H)`, so `Dist(H) → D`, `m_J ↦ w_J`, is a linear
isomorphism, and the image `b_J` of `δ_J` is the ordered product of the images of the
`δ_{x_i^{J_i}}` (`Lam_eq`). On each axis the relations of `D` are those of `Dist(H)`, which gives
homomorphisms of algebras `Dist(H) → Dist(H_i) → D` (`Theta`). The comultiplication descends to
`D` (`DeltaD`): on `η^p − R_<(η)` because `Dist(H_i)` is a bialgebra, and on the commutator
relations by Lemma 6.2.6 and strong multiplicativity. So `Δ b_J = ∑ b_A ⊗ b_B`, and `DistDvps`
gives `G`. No condition on the counit is needed.

Conversely every group in 1-geometric coordinates gives such data (`ofGroup`), so the hypotheses
are those of Prop. 6.2.5 and Remark 6.2.7, and they are not vacuous.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.13, Remark 6.2.7.
-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Thm. 3.7.
-/

namespace Leitner2005.Thesis.DistIntegration

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis Leitner2005.Thesis.DistCommutativeModel
  Leitner2005.Thesis.DistCommutator Leitner2005.Thesis.DistHom Leitner2005.Thesis.DistMorphism
  Leitner2005.Thesis.DistDvps
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay
open Leitner2005.Thesis.DistPresentationFull hiding toMA
open scoped TensorProduct

noncomputable section

set_option linter.unusedSectionVars false

/-! ### Commutators of tensors of words -/

section Commutator

variable {X : Type*} [DecidableEq X] {R : Type*} [CommRing R] [Nontrivial R]
  {β : Type*} [LinearOrder β] [WellFoundedLT β] (P : DistPresentationData X R β)

/-- `q ⊗ q : TX ⊗ TX → D ⊗ D`. -/
abbrev qq : MA X R ⊗[R] MA X R →ₐ[R] P.PresentedAlg ⊗[R] P.PresentedAlg :=
  Algebra.TensorProduct.map (qmk P) (qmk P)

/-- `(· ⊗ π̃ + π̃ ⊗ · + π̃ ⊗ π̃) ∘ (1 ⊗ τ ⊗ 1)`, where `·` is the product with the smaller letters
first (Definition 3.2.4.4, erratum E6.16). -/
def smult : MA X R ⊗[R] MA X R →ₗ[R] MA X R ⊗[R] MA X R →ₗ[R] MA X R ⊗[R] MA X R :=
  TensorProduct.curry (smOp (opMul R (MA X R)) (piTilde P) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R (MA X R) (MA X R) (MA X R) (MA X R)).toLinearMap)

lemma smult_tmul (a b c d : MA X R) : smult P (a ⊗ₜ b) (c ⊗ₜ d) =
    (c * a) ⊗ₜ piTilde P b d + piTilde P a c ⊗ₜ (d * b) + piTilde P a c ⊗ₜ piTilde P b d := by
  simp [smult, smOp]

/-- Tensors of combinations of words in the letters of `A`. -/
def wordSpan2 (A : Set X) : Submodule R (MA X R ⊗[R] MA X R) :=
  Submodule.span R {t | ∃ a ∈ wordSpan (R := R) A, ∃ b ∈ wordSpan (R := R) A, a ⊗ₜ b = t}

/-- Lemma 6.2.6 on `TX ⊗ TX`. -/
lemma qq_commutator {A B : Set X} (hAB : ∀ a ∈ A, ∀ b ∈ B, P.rank b ≤ P.rank a)
    {s t : MA X R ⊗[R] MA X R} (hs : s ∈ wordSpan2 (R := R) A) (ht : t ∈ wordSpan2 (R := R) B) :
    qq P s * qq P t - qq P t * qq P s = qq P (smult P s t) := by
  induction hs using Submodule.span_induction with
  | zero => simp
  | add s s' _ _ h h' =>
    rw [map_add, map_add, LinearMap.add_apply, map_add, ← h, ← h']; noncomm_ring
  | smul r s _ h =>
    rw [map_smul, map_smul, LinearMap.smul_apply, map_smul, ← h, smul_mul_assoc, mul_smul_comm,
      smul_sub]
  | mem s hs =>
    obtain ⟨a, ha, b, hb, rfl⟩ := hs
    induction ht using Submodule.span_induction with
    | zero => simp
    | add t t' _ _ h h' => rw [map_add, map_add, map_add, ← h, ← h']; noncomm_ring
    | smul r t _ h =>
      rw [map_smul, map_smul, map_smul, ← h, smul_mul_assoc, mul_smul_comm, smul_sub]
    | mem t ht =>
      obtain ⟨c, hc, d, hd, rfl⟩ := ht
      rw [smult_tmul, map_add, map_add]
      simp only [Algebra.TensorProduct.map_tmul, qmk_piTilde P hAB ha hc, qmk_piTilde P hAB hb hd,
        map_mul]
      exact tmul_commutator _ _ _ _

end Commutator

/-! ### The data -/

section Data

variable {R : Type*} [CommRing R] [Nontrivial R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  [Nonempty ι] (H : FormalGroupLaw R ι) (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- `ι_<`, the expansion in the multiplicative basis, as a linear map. -/
def toMAₗ : Dist R ι →ₗ[R] MA (ι × ℕ) R :=
  (Finsupp.linearCombination R fun J => (ofW (word p J) : MA (ι × ℕ) R)) ∘ₗ
    (mbasis H p).repr.toLinearMap

lemma toMAₗ_apply (μ : Dist R ι) : toMAₗ H p μ = DistPresentationFull.toMA H p μ := rfl

/-- `Δ̃ : TX → TX ⊗ TX`, the algebra map with `η ↦ (ι_< ⊗ ι_<)(Δ η)`. -/
def DeltaT : MA (ι × ℕ) R →ₐ[R] MA (ι × ℕ) R ⊗[R] MA (ι × ℕ) R :=
  DistPresentationData.evalMA R fun x =>
    TensorProduct.map (toMAₗ H p) (toMAₗ H p) (comulLin R ι (ltr p x))

/-- **Skew-Poisson data on letters** for `H = ∏ H_i`: a bracket `π : X × X → TX` as in the
objects of SPL1 (Def. 6.1.5). -/
structure SkewData where
  /-- The bracket `π(η, ζ)` of two letters, `η > ζ`. -/
  π : ι × ℕ → ι × ℕ → MA (ι × ℕ) R
  /-- `π` is filtered. -/
  filtered : ∀ η ζ, ∀ w ∈ (π η ζ).coeff.support,
    wsum (fun x : ι × ℕ => p ^ x.2) (FreeMonoid.toList w) < p ^ η.2 + p ^ ζ.2
  /-- `π` has internal symmetry. -/
  internal : ∀ η ζ, η.1 = ζ.1 → π η ζ = 0

variable {H p}

/-- The relations `η^p = R_<(η)` and `η ζ − ζ η = π(η, ζ)`. -/
def SkewData.data (S : SkewData (R := R) (ι := ι) p) (H : FormalGroupLaw R ι) :
    DistPresentationData (ι × ℕ) R (Lex (ι × ℕ)) :=
  { presData H p with
    πtilde := S.π
    πtilde_wt := fun η ζ _ => S.filtered η ζ }

variable (H) (S : SkewData (R := R) (ι := ι) p)

/-- Condition 6.2.4.1(a): the relations form a Gröbner–Shirshov basis. -/
def SkewData.IsGS : Prop :=
  IsGrobnerShirshovBasis (ι × ℕ) R (S.data H).ord (S.data H).sys

/-- **Strong multiplicativity**, (6.2.7.1), on letters `η > ζ` of different `H_i`, modulo
`I ⊗ TX + TX ⊗ I`. -/
def SkewData.IsStronglyMultiplicative : Prop :=
  ∀ η ζ : ι × ℕ, ζ.1 < η.1 → qq (S.data H) (DeltaT H p (S.π η ζ)) =
    qq (S.data H) (smult (S.data H) (DeltaT H p (ofW [η])) (DeltaT H p (ofW [ζ])))

/-! ### The maps `Dist(H_i) → D` -/

variable {H} (hH : DistProduct.IsProductLaw H) (hc : ∀ μ ν : Dist R ι, conv H μ ν = conv H ν μ)

/-- The quotient map onto `D = TX / I`. -/
abbrev SkewData.q (H : FormalGroupLaw R ι) : MA (ι × ℕ) R →ₐ[R] (S.data H).PresentedAlg :=
  qmk (S.data H)

include hH in
lemma geo_self : DistCommutativeModel.IsOneGeometric H H := ⟨hH, fun _ _ => rfl⟩

lemma evalMA_congr {X D : Type*} [DecidableEq X] [Ring D] [Algebra R D] {A : Set X} {g g' : X → D}
    (h : ∀ x ∈ A, g x = g' x) {z : MA X R} (hz : z ∈ wordSpan (R := R) A) :
    DistPresentationData.evalMA R g z = DistPresentationData.evalMA R g' z := by
  induction hz using Submodule.span_induction with
  | zero => rw [map_zero, map_zero]
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb]
  | smul r a _ ha => rw [map_smul, map_smul, ha]
  | mem z hz =>
    obtain ⟨w, hw, rfl⟩ := hz
    induction w with
    | nil => rw [ofW_nil, map_one, map_one]
    | cons x w ih =>
      rw [ofW_cons, map_mul, map_mul, ih fun a ha => hw a (List.mem_cons_of_mem _ ha),
        evalMA_letter, evalMA_letter, h x (hw x List.mem_cons_self)]

lemma evalMA_letters {X D : Type*} [DecidableEq X] [Ring D] [Algebra R D] (F : MA X R →ₐ[R] D) (z : MA X R) :
    DistPresentationData.evalMA R (fun x => F (ofW [x])) z = F z := by
  rw [← evalMA_comp]
  congr 1
  have : DistPresentationData.evalMA R (fun x : X => (ofW [x] : MA X R)) = AlgHom.id R _ := by
    refine MonoidAlgebra.algHom_ext (fun w => ?_) (Subsingleton.elim _ _)
    change DistPresentationData.evalMA R (fun x : X => (ofW [x] : MA X R)) (ofW w.toList) =
      ofW w.toList
    induction w.toList with
    | nil => rw [ofW_nil, map_one]
    | cons x w ih => rw [ofW_cons, map_mul, ih, evalMA_letter]
  exact congrArg (fun F => F z) this

/-- `evalMA_letters` for a homomorphism to a tensor product of algebras. -/
lemma evalMA_letters_tensor {X A B : Type*} [DecidableEq X] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (F : MA X R →ₐ[R] A ⊗[R] B) (z : MA X R) :
    DistPresentationData.evalMA R (fun x => F (ofW [x])) z = F z :=
  evalMA_letters F z

/-- `evalMA_comp` for a homomorphism to a tensor product of algebras. -/
lemma evalMA_comp_tensor {X D A B : Type*} [Ring D] [Algebra R D] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (g : X → D) (F : D →ₐ[R] A ⊗[R] B) (z : MA X R) :
    F (DistPresentationData.evalMA R g z) = DistPresentationData.evalMA R (fun x => F (g x)) z :=
  evalMA_comp g F z

/-- Letters of one axis commute in `D`. -/
lemma q_comm_axis {η ζ : ι × ℕ} (h : η.1 = ζ.1) :
    S.q H (ofW [η]) * S.q H (ofW [ζ]) = S.q H (ofW [ζ]) * S.q H (ofW [η]) := by
  have key : ∀ η ζ : ι × ℕ, η.1 = ζ.1 → (S.data H).rank ζ ≤ (S.data H).rank η →
      S.q H (ofW [η]) * S.q H (ofW [ζ]) = S.q H (ofW [ζ]) * S.q H (ofW [η]) := by
    intro η ζ h hr
    have := mk_comm_gen (S.data H) hr
    have h0 : piGen (S.data H) η ζ = 0 := by
      rw [piGen]; split_ifs
      · exact S.internal η ζ h
      · rfl
    rw [h0, map_zero] at this
    exact sub_eq_zero.mp this
  rcases le_total ((S.data H).rank ζ) ((S.data H).rank η) with hr | hr
  · exact key η ζ h hr
  · exact (key ζ η h.symm hr).symm

/-- The relation `η^p = R_<(η)` in `D`. -/
lemma q_pow (η : ι × ℕ) : S.q H (ofW (List.replicate p η)) =
    S.q H (DistPresentationFull.toMA H p (gen H p η ^ p)) :=
  RingQuot.mkAlgHom_rel R (DistPresentationData.PresRel.pow (P := S.data H) η)

/-- The letters of the axis `i`, as elements of `D`; the other letters go to `0`. -/
def axisLetter (H : FormalGroupLaw R ι) (i : ι) (x : ι × ℕ) : (S.data H).PresentedAlg :=
  if x.1 = i then S.q H (ofW [x]) else 0

include hH in
lemma Fpow_mem (η : ι × ℕ) : DistPresentationFull.toMA H p (gen H p η ^ p) ∈
    wordSpan (R := R) {x : ι × ℕ | x.1 = η.1} :=
  toMA_mem_wordSpan p (geo_self hH) (pow_eq_and_mem (geo_self hH) (ltr_mem (R := R) p η) p).2

lemma counit_gen (x : ι × ℕ) : counit H (gen H p x) = 0 := by
  change (Finsupp.single (Finsupp.single x.1 (p ^ x.2)) (1 : R)) 0 = 0
  rw [Finsupp.single_apply, if_neg]
  exact Finsupp.single_ne_zero.mpr (pow_pos hp.out.pos _).ne'

include hH hc in
lemma axisLetter_rel (i : ι) :
    (∀ η, DistPresentationData.evalMA R (axisLetter S H i)
        (ofW (List.replicate (presData H p).p η)) =
      DistPresentationData.evalMA R (axisLetter S H i) ((presData H p).Fpow η)) ∧
    ∀ η ζ, (presData H p).rank ζ < (presData H p).rank η →
      DistPresentationData.evalMA R (axisLetter S H i) (ofW [η, ζ]) =
        DistPresentationData.evalMA R (axisLetter S H i)
          (ofW [ζ, η] + (presData H p).πtilde η ζ) := by
  constructor
  · intro η
    change DistPresentationData.evalMA R (axisLetter S H i) (ofW (List.replicate p η)) =
      DistPresentationData.evalMA R (axisLetter S H i)
        (DistPresentationFull.toMA H p (gen H p η ^ p))
    have hrep : (ofW (List.replicate p η) : MA (ι × ℕ) R) ∈
        wordSpan (R := R) {x : ι × ℕ | x.1 = η.1} :=
      Submodule.subset_span ⟨_, fun x hx => by rw [List.eq_of_mem_replicate hx]; rfl, rfl⟩
    by_cases hi : η.1 = i
    · have hcg : ∀ x ∈ {x : ι × ℕ | x.1 = η.1}, axisLetter S H i x = S.q H (ofW [x]) :=
        fun x hx => by rw [axisLetter, if_pos ((show x.1 = η.1 from hx).trans hi)]
      rw [evalMA_congr hcg hrep, evalMA_congr hcg (Fpow_mem hH η), evalMA_letters, evalMA_letters]
      exact q_pow S η
    · have hcg : ∀ x ∈ {x : ι × ℕ | x.1 = η.1}, axisLetter S H i x =
          algebraMap R (S.data H).PresentedAlg (counit H (gen H p x)) := fun x hx => by
        rw [axisLetter, if_neg (fun h => hi ((show x.1 = η.1 from hx).symm.trans h)), counit_gen,
          map_zero]
      have hF : ∀ z, DistPresentationData.evalMA R (fun x =>
          algebraMap R (S.data H).PresentedAlg (counit H (gen H p x))) z =
          algebraMap R _ (counit H (DistPresentationData.evalMA R (gen H p) z)) := fun z =>
        (evalMA_comp (gen H p) ((Algebra.ofId R (S.data H).PresentedAlg).comp (counit H)) z).symm
      rw [evalMA_congr hcg hrep, evalMA_congr hcg (Fpow_mem hH η), hF, hF]
      congr 2
      exact presData_hpow H p η
  · intro η ζ _
    rw [presData_πtilde_eq_zero p hc, add_zero, show [η, ζ] = [η] ++ [ζ] from rfl,
      show [ζ, η] = [ζ] ++ [η] from rfl, ofW_append, ofW_append, map_mul, map_mul, evalMA_letter,
      evalMA_letter, axisLetter, axisLetter]
    split_ifs with h1 h2
    · exact q_comm_axis S (h1.trans h2.symm)
    all_goals simp only [mul_zero, zero_mul]

/-- The homomorphism `Dist(H) → Dist(H_i) → D`. -/
def Theta (i : ι) : DistConvAlg H →ₐ[R] (S.data H).PresentedAlg :=
  ((presData H p).evalQuot (axisLetter S H i) (axisLetter_rel S hH hc i).1
    (axisLetter_rel S hH hc i).2).comp (presEquiv p H).symm.toAlgHom

lemma Theta_eval (i : ι) (z : MA (ι × ℕ) R) :
    Theta S hH hc i (DistPresentationData.evalMA R (gen H p) z) =
      DistPresentationData.evalMA R (axisLetter S H i) z := by
  change (presData H p).evalQuot _ _ _ ((presEquiv p H).symm _) = _
  rw [← presEquiv_qmk, AlgEquiv.symm_apply_apply]
  exact (presData H p).evalQuot_mk _ _ _ z

lemma Theta_axis {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    Theta S hH hc i (ofDist H μ) = S.q H (toMAₗ H p μ) := by
  rw [← evalMA_toMA H p μ, Theta_eval, toMAₗ_apply,
    evalMA_congr (g' := fun x => S.q H (ofW [x]))
      (fun x hx => by rw [axisLetter, if_pos (show x.1 = i from hx)])
      (toMA_mem_wordSpan p (geo_self hH) hμ), evalMA_letters]

/-! ### The comultiplication of `D` -/

/-- `(Θ_i ⊗ Θ_i) ∘ Δ`. -/
def ThetaDelta (i : ι) : DistConvAlg H →ₐ[R] (S.data H).PresentedAlg ⊗[R] (S.data H).PresentedAlg :=
  (Algebra.TensorProduct.map (Theta S hH hc i) (Theta S hH hc i)).comp (comul H)

/-- The antidiagonal of an index on an axis stays on the axis. -/
lemma antidiagonal_axis {i : ι} {n : ℕ} {y : (ι →₀ ℕ) × (ι →₀ ℕ)}
    (hy : y.1 + y.2 = Finsupp.single i n) : y.1 ∈ axisIdx i ∧ y.2 ∈ axisIdx i := by
  constructor <;>
  · intro j hj
    have := DFunLike.congr_fun hy j
    rw [Finsupp.add_apply, Finsupp.single_eq_of_ne hj] at this
    omega

lemma comulLin_axis (i : ι) (m : ℕ) :
    comulLin R ι (Finsupp.single (Finsupp.single i m) 1) = ∑ q ∈ Finset.antidiagonal m,
      Finsupp.single (Finsupp.single i q.1) (1 : R) ⊗ₜ[R]
        Finsupp.single (Finsupp.single i q.2) (1 : R) := by
  have h := Finsupp.antidiagonal_single i m
  rw [comulLin_single]
  refine Eq.trans (Finset.sum_congr (Finset.ext fun y =>
    (@Finset.mem_antidiagonal _ _ (_) _ _).trans (@Finset.mem_antidiagonal _ _ (_) _ _).symm)
    fun _ _ => rfl) ((congrArg (fun s => Finset.sum s fun y : (ι →₀ ℕ) × (ι →₀ ℕ) =>
      Finsupp.single y.1 (1 : R) ⊗ₜ[R] Finsupp.single y.2 (1 : R)) h).trans ?_)
  rw [Finset.sum_map]
  rfl

lemma ThetaDelta_letter (x : ι × ℕ) :
    ThetaDelta S hH hc x.1 (gen H p x) = qq (S.data H) (DeltaT H p (ofW [x])) := by
  rw [DeltaT, evalMA_letter]
  change Algebra.TensorProduct.map (Theta S hH hc x.1) (Theta S hH hc x.1)
    (comulLin R ι (ltr p x)) = _
  rw [comulLin_single, map_sum, map_sum]
  refine (map_sum (Algebra.TensorProduct.map (Theta S hH hc x.1) (Theta S hH hc x.1)) _ _).trans ?_
  refine Finset.sum_congr rfl fun y hy => ?_
  obtain ⟨h1, h2⟩ := antidiagonal_axis ((@Finset.mem_antidiagonal _ _ (_) _ _).mp hy)
  rw [TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul]
  exact (Algebra.TensorProduct.map_tmul (Theta S hH hc x.1) (Theta S hH hc x.1)
    (ofDist H (Finsupp.single y.1 1)) (ofDist H (Finsupp.single y.2 1))).trans
      (congrArg₂ (· ⊗ₜ[R] ·)
    (Theta_axis S hH hc (single_mem_axisSub h1)) (Theta_axis S hH hc (single_mem_axisSub h2)))

include hH in
lemma DeltaT_letter_mem (x : ι × ℕ) :
    DeltaT H p (ofW [x]) ∈ wordSpan2 (R := R) {y : ι × ℕ | y.1 = x.1} := by
  rw [DeltaT, evalMA_letter, comulLin_single, map_sum]
  refine sum_mem fun y hy => ?_
  obtain ⟨h1, h2⟩ := antidiagonal_axis ((@Finset.mem_antidiagonal _ _ (_) _ _).mp hy)
  rw [TensorProduct.map_tmul]
  exact Submodule.subset_span ⟨_, toMA_mem_wordSpan p (geo_self hH) (single_mem_axisSub h1), _,
    toMA_mem_wordSpan p (geo_self hH) (single_mem_axisSub h2), rfl⟩

lemma evalMA_qqDelta (z : MA (ι × ℕ) R) :
    DistPresentationData.evalMA R (fun x => qq (S.data H) (DeltaT H p (ofW [x]))) z =
      qq (S.data H) (DeltaT H p z) :=
  evalMA_letters_tensor ((qq (S.data H)).comp (DeltaT H p)) z

/-- On words of one axis, `(q ⊗ q) ∘ Δ̃` is `(Θ_i ⊗ Θ_i) ∘ Δ`. -/
lemma qqDelta_axis {i : ι} {z : MA (ι × ℕ) R}
    (hz : z ∈ wordSpan (R := R) {x : ι × ℕ | x.1 = i}) : qq (S.data H) (DeltaT H p z) =
      ThetaDelta S hH hc i (DistPresentationData.evalMA R (gen H p) z) := by
  refine (evalMA_qqDelta S z).symm.trans (Eq.trans ?_ (evalMA_comp_tensor _ _ z).symm)
  refine evalMA_congr (fun x hx => ?_) hz
  obtain rfl : x.1 = i := hx
  exact (ThetaDelta_letter S hH hc x).symm

variable {S} (hm : S.IsStronglyMultiplicative H)

include hH hc hm in
lemma DeltaD_rel :
    (∀ η, DistPresentationData.evalMA R (fun x => qq (S.data H) (DeltaT H p (ofW [x])))
        (ofW (List.replicate (S.data H).p η)) =
      DistPresentationData.evalMA R (fun x => qq (S.data H) (DeltaT H p (ofW [x])))
        ((S.data H).Fpow η)) ∧
    ∀ η ζ, (S.data H).rank ζ < (S.data H).rank η →
      DistPresentationData.evalMA R (fun x => qq (S.data H) (DeltaT H p (ofW [x]))) (ofW [η, ζ]) =
        DistPresentationData.evalMA R (fun x => qq (S.data H) (DeltaT H p (ofW [x])))
          (ofW [ζ, η] + (S.data H).πtilde η ζ) := by
  constructor
  · intro η
    rw [evalMA_qqDelta, evalMA_qqDelta]
    change qq (S.data H) (DeltaT H p (ofW (List.replicate p η))) =
      qq (S.data H) (DeltaT H p (DistPresentationFull.toMA H p (gen H p η ^ p)))
    rw [qqDelta_axis S hH hc (i := η.1) (Fpow_mem hH η), qqDelta_axis S hH hc (i := η.1)
      (Submodule.subset_span ⟨_, fun x hx => by rw [List.eq_of_mem_replicate hx]; rfl, rfl⟩)]
    congr 1
    exact presData_hpow H p η
  · intro η ζ hlt
    rw [evalMA_qqDelta, evalMA_qqDelta, show [η, ζ] = [η] ++ [ζ] from rfl,
      show [ζ, η] = [ζ] ++ [η] from rfl, ofW_append, ofW_append]
    change _ = qq (S.data H) (DeltaT H p (ofW [ζ] * ofW [η] + S.π η ζ))
    simp only [map_add, map_mul]
    rcases Prod.Lex.toLex_lt_toLex.mp (show toLex ζ < toLex η from hlt) with h | ⟨h, -⟩
    · rw [hm η ζ h, ← qq_commutator (S.data H) (fun a ha b hb => ?_) (DeltaT_letter_mem hH η)
        (DeltaT_letter_mem hH ζ)]
      · symm
        exact add_sub_cancel (qq (S.data H) (DeltaT H p (ofW [ζ])) * qq (S.data H) (DeltaT H p (ofW [η]))) _
      refine le_of_lt (show toLex b < toLex a from Prod.Lex.toLex_lt_toLex.mpr (Or.inl ?_))
      rw [show a.1 = η.1 from ha, show b.1 = ζ.1 from hb]
      exact h
    · rw [S.internal η ζ h.symm, map_zero, map_zero, add_zero, ← ThetaDelta_letter S hH hc,
        ← ThetaDelta_letter S hH hc, h, ← map_mul, ← map_mul]
      congr 1
      exact hc _ _

/-- The comultiplication of `D`. -/
def DeltaD : (S.data H).PresentedAlg →ₐ[R] (S.data H).PresentedAlg ⊗[R] (S.data H).PresentedAlg :=
  (S.data H).evalQuot _ (DeltaD_rel hH hc hm).1 (DeltaD_rel hH hc hm).2

lemma DeltaD_q (z : MA (ι × ℕ) R) :
    DeltaD hH hc hm (S.q H z) = qq (S.data H) (DeltaT H p z) :=
  ((S.data H).evalQuot_mk _ _ _ z).trans (evalMA_qqDelta S z)

/-- `Θ_i` respects the comultiplications on the axis `i`. -/
lemma DeltaD_Theta {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    DeltaD hH hc hm (Theta S hH hc i (ofDist H μ)) = ThetaDelta S hH hc i (ofDist H μ) := by
  rw [Theta_axis S hH hc hμ, DeltaD_q, toMAₗ_apply, qqDelta_axis S hH hc
    (toMA_mem_wordSpan p (geo_self hH) hμ)]
  exact congrArg _ (evalMA_toMA H p μ)

/-! ### The basis `b_J` -/

variable (S)

/-- `b_J`-map: `Dist(H) → D`, `m_J ↦ w_J`, a linear map. -/
def Lam (H : FormalGroupLaw R ι) : Dist R ι →ₗ[R] (S.data H).PresentedAlg :=
  (S.q H).toLinearMap ∘ₗ toMAₗ H p

lemma Lam_mbasis (J : ι →₀ ℕ) : Lam S H (mbasis H p J) = S.q H (ofW (word p J)) := by
  change S.q H (Finsupp.linearCombination R _ ((mbasis H p).repr (mbasis H p J))) = _
  rw [Module.Basis.repr_self, Finsupp.linearCombination_single, one_smul]

/-- Multi-indices supported in a list of axes. -/
def listIdx (l : List ι) : Set (ι →₀ ℕ) := {K | ∀ j, j ∉ l → K j = 0}

lemma word_letter_ne {J : ι →₀ ℕ} {x : ι × ℕ} (hx : x ∈ word p J) : J x.1 ≠ 0 := by
  intro h
  have := List.count_pos_iff.mpr hx
  rw [count_word, h, Nat.digits_zero] at this
  simp [digitWord] at this

lemma word_append {i : ι} {l : List ι} (hl : ∀ j ∈ l, i < j) {A B : ι →₀ ℕ} (hA : A ∈ axisIdx i)
    (hB : B ∈ listIdx l) : word p A ++ word p B = word p (A + B) := by
  have hlt : ∀ x ∈ word p A, ∀ y ∈ word p B, x.1 < y.1 := by
    intro x hx y hy
    have hxi : x.1 = i := by
      by_contra h; exact word_letter_ne hx (hA _ h)
    have hyl : y.1 ∈ l := by
      by_contra h; exact word_letter_ne hy (hB _ h)
    rw [hxi]; exact hl _ hyl
  have h := word_idx (p := p) hp.out.one_lt (m := word p A ++ word p B)
    (List.pairwise_append.mpr ⟨pairwise_word A, pairwise_word B, fun x hx y hy =>
      le_of_lt (Prod.Lex.toLex_lt_toLex.mpr (Or.inl (hlt x hx y hy)))⟩)
    (fun η => by
      rw [List.count_append]
      by_cases hη : η ∈ word p A
      · rw [List.count_eq_zero_of_not_mem fun hB' => lt_irrefl _ (hlt η hη η hB'), add_zero]
        exact count_word_lt hp.out.one_lt A η
      · rw [List.count_eq_zero_of_not_mem hη, zero_add]
        exact count_word_lt hp.out.one_lt B η)
  rw [idx_append, idx_word, idx_word] at h
  exact h.symm

lemma ofDist_mbasis (J : ι →₀ ℕ) :
    ofDist H (mbasis H p J) = DistPresentationData.evalMA R (gen H p) (ofW (word p J)) := by
  rw [evalMA_word, mbasis_apply]

/-- `Λ` is multiplicative on ordered products `μ ν`, `μ` on the axis `i` and `ν` on later axes. -/
lemma Lam_mul {i : ι} {l : List ι} (hl : ∀ j ∈ l, i < j) {μ ν : Dist R ι}
    (hμ : μ ∈ Submodule.span R (mbasis H p '' axisIdx i))
    (hν : ν ∈ Submodule.span R (mbasis H p '' listIdx l)) :
    Lam S H (conv H μ ν) = Lam S H μ * Lam S H ν ∧
      conv H μ ν ∈ Submodule.span R (mbasis H p '' listIdx (i :: l)) := by
  induction hμ using Submodule.span_induction with
  | zero => rw [conv_zero_left, map_zero, zero_mul]; exact ⟨rfl, zero_mem _⟩
  | add a b _ _ ha hb =>
    rw [conv_add_left, map_add, map_add, ha.1, hb.1, add_mul]; exact ⟨rfl, add_mem ha.2 hb.2⟩
  | smul r a _ ha =>
    rw [conv_smul_left, map_smul, map_smul, ha.1, smul_mul_assoc]
    exact ⟨rfl, Submodule.smul_mem _ _ ha.2⟩
  | mem μ hμ =>
    obtain ⟨A, hA, rfl⟩ := hμ
    induction hν using Submodule.span_induction with
    | zero => rw [conv_zero_right, map_zero, mul_zero]; exact ⟨rfl, zero_mem _⟩
    | add a b _ _ ha hb =>
      rw [conv_add_right, map_add, map_add, ha.1, hb.1, mul_add]
      exact ⟨rfl, add_mem ha.2 hb.2⟩
    | smul r a _ ha =>
      rw [conv_smul_right, map_smul, map_smul, ha.1, mul_smul_comm]
      exact ⟨rfl, Submodule.smul_mem _ _ ha.2⟩
    | mem ν hν =>
      obtain ⟨B, hB, rfl⟩ := hν
      have h1 : conv H (mbasis H p A) (mbasis H p B) = mbasis H p (A + B) := by
        change ofDist H (mbasis H p A) * ofDist H (mbasis H p B) = ofDist H (mbasis H p (A + B))
        rw [ofDist_mbasis, ofDist_mbasis, ofDist_mbasis, ← map_mul, ← ofW_append,
          word_append hl hA hB]
      rw [h1, Lam_mbasis, Lam_mbasis, Lam_mbasis, ← word_append hl hA hB, ofW_append, map_mul]
      refine ⟨rfl, Submodule.subset_span ⟨A + B, fun j hj => ?_, rfl⟩⟩
      rw [List.mem_cons, not_or] at hj
      rw [Finsupp.add_apply, hA j hj.1, hB j hj.2]

/-- The divided powers of `D`: `e_i(m) = Θ_i(δ_{x_i^m})`. -/
def dpow (i : ι) (m : ℕ) : (S.data H).PresentedAlg :=
  Theta S hH hc i (ofDist H (Finsupp.single (Finsupp.single i m) 1))

lemma dpow_zero (i : ι) : dpow S hH hc i 0 = 1 := by
  rw [dpow, Finsupp.single_zero]; exact map_one _

/-- `Λ(δ_J)` is the ordered product of the divided powers `e_i(J_i)`. -/
lemma Lam_list (l : List ι) (hl : l.Pairwise (· < ·)) (J : ι →₀ ℕ) (hJ : J ∈ listIdx l) :
    Lam S H (Finsupp.single J 1) = orderedMono (dpow S hH hc) l J ∧
      Finsupp.single J (1 : R) ∈ Submodule.span R (mbasis H p '' listIdx l) := by
  classical
  have hone : (mbasis H p 0 : Dist R ι) = Finsupp.single 0 1 := by
    have h := ofDist_mbasis (H := H) (p := p) (R := R) 0
    have hw : word p (0 : ι →₀ ℕ) = [] := by
      by_contra h
      obtain ⟨x, hx⟩ := List.exists_mem_of_ne_nil _ h
      exact word_letter_ne hx rfl
    rw [hw, ofW_nil, map_one] at h
    exact h
  induction l generalizing J with
  | nil =>
    obtain rfl : J = 0 := by ext j; exact hJ j List.not_mem_nil
    rw [orderedMono_nil, ← hone, Lam_mbasis]
    refine ⟨?_, Submodule.subset_span ⟨0, fun _ _ => rfl, rfl⟩⟩
    have hw : word p (0 : ι →₀ ℕ) = [] := by
      by_contra h
      obtain ⟨x, hx⟩ := List.exists_mem_of_ne_nil _ h
      exact word_letter_ne hx rfl
    rw [hw, ofW_nil, map_one]
  | cons i l ih =>
    rw [List.pairwise_cons] at hl
    have hil : i ∉ l := fun h => lt_irrefl _ (hl.1 i h)
    have hJ' : J.erase i ∈ listIdx l := by
      intro j hj
      by_cases hji : j = i
      · subst hji; exact Finsupp.erase_same
      · rw [Finsupp.erase_ne hji]; exact hJ j (by simp [hji, hj])
    obtain ⟨h1, h2⟩ := ih hl.2 _ hJ'
    have hsplit : (Finsupp.single J (1 : R)) =
        conv H (Finsupp.single (Finsupp.single i (J i)) 1) (Finsupp.single (J.erase i) 1) := by
      rw [DistProduct.conv_single_single_of_disjoint H hH, Finsupp.single_add_erase]
      intro j
      by_cases hji : j = i
      · subst hji; exact Or.inr Finsupp.erase_same
      · exact Or.inl (Finsupp.single_eq_of_ne hji)
    have hax := single_mem_axisSub (R := R) (single_mem_axisIdx i (J i))
    have hspan := supported_le_span_image (mbasis_hasLead p H) (isUnit_pFactorialMulti (p := p))
      (fun I hI => by
        rw [mbasis_apply]; exact (mulBasis_eq (geo_self hH) p hI coords).2) hax
    obtain ⟨h3, h4⟩ := Lam_mul S hl.1 hspan h2
    rw [hsplit]
    refine ⟨?_, h4⟩
    rw [h3, h1, orderedMono_cons, orderedMono_congr (dpow S hH hc) l (J := J.erase i) (J' := J)
      fun x hx => Finsupp.erase_ne fun h => hil (h ▸ hx)]
    congr 1
    exact (Theta_axis S hH hc hax).symm

variable {S} (hgs : S.IsGS H)

/-- The normal words of `D` are the words of multi-indices. -/
def nfEquiv (S : SkewData (R := R) (ι := ι) p) (H : FormalGroupLaw R ι) :
    (ι →₀ ℕ) ≃ {m : Monomial (ι × ℕ) //
      NormalFormMonomial (S.data H).ord (S.data H).sys m} :=
  (wordEquiv H p).trans (Equiv.subtypeEquivRight fun m =>
    ((presData H p).normalFormMonomial_iff m).trans ((S.data H).normalFormMonomial_iff m).symm)

lemma nfEquiv_coe (J : ι →₀ ℕ) : (nfEquiv S H J).1 = word p J := rfl

include hgs in
/-- **The basis `b_J = Λ(δ_J)` of `D`.** -/
lemma exists_basis : ∃ b : Module.Basis (ι →₀ ℕ) R (S.data H).PresentedAlg,
    ∀ μ : Dist R ι, b.repr (Lam S H μ) = μ := by
  classical
  obtain ⟨B, hB⟩ := exists_presBasis (S.data H) hgs
  let e : Dist R ι ≃ₗ[R] (S.data H).PresentedAlg := (mbasis H p).equiv B (nfEquiv S H)
  have he : e.toLinearMap = Lam S H := by
    refine (mbasis H p).ext fun J => ?_
    rw [Lam_mbasis, LinearEquiv.coe_toLinearMap, Module.Basis.equiv_apply, hB, nfEquiv_coe]
  refine ⟨Module.Basis.ofRepr e.symm, fun μ => ?_⟩
  change e.symm (Lam S H μ) = μ
  rw [← he]; exact e.symm_apply_apply μ

include hgs in
/-- `D = TX / I` is isomorphic as a module to `Dist(H)`: the word `w_J` of the basis element `m_J`
of `Dist(H)` goes to the class of the same word. -/
theorem exists_linearEquiv : ∃ Γ : DistConvAlg H ≃ₗ[R] (S.data H).PresentedAlg,
    ∀ J, Γ (ofDist H (mbasis H p J)) = S.q H (ofW (word p J)) := by
  obtain ⟨b, hb⟩ := exists_basis (H := H) hgs
  let Γ : Dist R ι ≃ₗ[R] (S.data H).PresentedAlg := b.repr.symm
  refine ⟨Γ, fun J => ?_⟩
  change b.repr.symm (mbasis H p J) = _
  rw [LinearEquiv.symm_apply_eq, ← Lam_mbasis, hb]

/-! ### Proposition 6.2.13 -/

include hH hc hgs hm in
/-- **Proposition 6.2.13 (Integration).** Let `H = ∏ H_i` be a product of one-dimensional
commutative formal group laws over a nontrivial commutative ring of characteristic `p`, and let
`π` be a filtered bracket on the letters `X`, with internal symmetry, that satisfies the
Gröbner–Shirshov condition 6.2.4.1(a) and is strongly multiplicative (6.2.7.1). Then
`D = TX / (η^p − R_<(η), η ζ − ζ η − π(η, ζ))` is `Dist(G)` for a formal group law `G` whose
coordinates are 1-geometric with one-parameter subgroups the `H_i`. The isomorphism sends the
letter `η` to `δ_{x_i^{p^r}}`, and for letters `η`, `ζ` of `H_i`, `H_j` with `i > j`, the
commutator in `Dist(G)` is the bracket `π(η, ζ)`. -/
theorem integration : ∃ G : FormalGroupLaw R ι, DistCommutativeModel.IsOneGeometric G H ∧
    ∃ e : (S.data H).PresentedAlg ≃ₐ[R] DistConvAlg G,
      (∀ x, e (S.q H (ofW [x])) = gen G p x) ∧
      ∀ η ζ : ι × ℕ, ζ.1 < η.1 → gen G p η * gen G p ζ - gen G p ζ * gen G p η =
        DistPresentationData.evalMA R (gen G p) (S.π η ζ) := by
  classical
  obtain ⟨b, hb⟩ := exists_basis (H := H) hgs
  have hbL : ∀ J, b J = Lam S H (Finsupp.single J 1) := fun J => by
    apply b.repr.injective; rw [hb, Module.Basis.repr_self]
  have hbO : ∀ J, b J = orderedMono (dpow S hH hc) coords J := fun J => by
    rw [hbL]
    exact (Lam_list S hH hc coords ((List.sortedLT_iff_pairwise.mp (Finset.sortedLT_sort _))) J
      fun j hj => absurd (mem_coords j) hj).1
  have hb0 : b 0 = 1 := by rw [hbO, orderedMono_zero _ (dpow_zero S hH hc)]
  have hdp : ∀ j m, DeltaD hH hc hm (dpow S hH hc j m) =
      ∑ q ∈ Finset.antidiagonal m, dpow S hH hc j q.1 ⊗ₜ[R] dpow S hH hc j q.2 := by
    intro j m
    rw [dpow, DeltaD_Theta hH hc hm (single_mem_axisSub (single_mem_axisIdx j m))]
    change Algebra.TensorProduct.map (Theta S hH hc j) (Theta S hH hc j)
      (comulLin R ι (Finsupp.single (Finsupp.single j m) 1)) = _
    rw [comulLin_axis]
    refine (map_sum (Algebra.TensorProduct.map (Theta S hH hc j) (Theta S hH hc j)) _ _).trans ?_
    refine Finset.sum_congr rfl fun q _ => ?_
    exact Algebra.TensorProduct.map_tmul (Theta S hH hc j) (Theta S hH hc j)
      (ofDist H (Finsupp.single (Finsupp.single j q.1) 1))
      (ofDist H (Finsupp.single (Finsupp.single j q.2) 1))
  have hbΔ : ∀ J, DeltaD hH hc hm (b J) =
      ∑ q ∈ Finset.antidiagonal J, b q.1 ⊗ₜ[R] b q.2 := by
    intro J
    simp only [hbO]
    exact comul_orderedMono (DeltaD hH hc hm) (dpow S hH hc) hdp coords coords_nodup J
      fun j hj => absurd (mem_coords j) hj
  obtain ⟨G, hG, hG1⟩ := exists_law_of_comul b (DeltaD hH hc hm) hbΔ hb0
  let e : (S.data H).PresentedAlg ≃ₐ[R] DistConvAlg G :=
    AlgEquiv.ofLinearEquiv (b.repr : _ ≃ₗ[R] Dist R ι) hG1 hG
  have heL : ∀ μ : Dist R ι, e (Lam S H μ) = ofDist G μ := hb
  have heax : ∀ {i : ι} {μ : Dist R ι}, μ ∈ axisSub i →
      e (Theta S hH hc i (ofDist H μ)) = ofDist G μ := fun hμ => by
    rw [Theta_axis S hH hc hμ]; exact heL _
  have hgen : ∀ x, e (S.q H (ofW [x])) = gen G p x := by
    intro x
    have h := heax (ltr_mem (R := R) p x)
    rw [show ofDist H (ltr p x) = DistPresentationData.evalMA R (gen H p) (ofW [x]) from
      (evalMA_letter _ x).symm, Theta_eval, evalMA_letter, axisLetter, if_pos rfl] at h
    exact h
  refine ⟨G, ⟨hH, fun i j => MvPowerSeries.ext fun D => ?_⟩, e, hgen, fun η ζ h => ?_⟩
  · by_cases hD : InV (axisVar i) D
    · obtain ⟨A, B, rfl⟩ : ∃ A B : ι →₀ ℕ, D = pairIdx A B :=
        ⟨split 0 D, split 1 D, (join_split D).symm⟩
      have hA : A ∈ axisIdx i := fun k hk => by
        rw [← pairIdx_apply_zero A B k]; exact hD _ hk
      have hB : B ∈ axisIdx i := fun k hk => by
        rw [← pairIdx_apply_one A B k]; exact hD _ hk
      rw [coeff_res_of_inV _ hD, coeff_res_of_inV _ hD, ← powF_single, ← powF_single,
        ← conv_single_single_apply, ← conv_single_single_apply]
      have hA' := single_mem_axisSub (R := R) hA
      have hB' := single_mem_axisSub (R := R) hB
      have h1 : ofDist G (Finsupp.single A 1) * ofDist G (Finsupp.single B 1) =
          ofDist G (conv H (Finsupp.single A 1) (Finsupp.single B 1)) := by
        rw [← heax hA', ← heax hB', ← map_mul, ← map_mul]
        exact heax (conv_eq_and_mem (geo_self hH) hA' hB').2
      exact congrArg (fun μ : Dist R ι => μ (Finsupp.single j 1)) h1
    · change coeff D (resFun _ _) = coeff D (resFun _ _)
      rw [coeff_resFun, coeff_resFun, if_neg hD, if_neg hD]
  · have hr := mk_comm_gen (S.data H) (η := η) (ζ := ζ)
      (le_of_lt (show toLex ζ < toLex η from Prod.Lex.toLex_lt_toLex.mpr (Or.inl h)))
    have hp' : piGen (S.data H) η ζ = S.π η ζ := by
      rw [piGen, if_pos (show (S.data H).rank ζ < (S.data H).rank η from
        Prod.Lex.toLex_lt_toLex.mpr (Or.inl h))]
      rfl
    rw [hp'] at hr
    have hr' := congrArg e hr
    rw [map_sub, map_mul, map_mul, hgen, hgen] at hr'
    refine hr'.trans ?_
    have : ∀ z, e (S.q H z) = DistPresentationData.evalMA R (gen G p) z := fun z => by
      rw [← evalMA_letters (S.q H) z]
      refine (evalMA_comp _ e.toAlgHom z).trans ?_
      congr 2
      funext x; exact hgen x
    exact this _

/-! ### Every group in 1-geometric coordinates gives such data -/

variable {G : FormalGroupLaw R ι} (hgeo : DistCommutativeModel.IsOneGeometric G H)

variable (p) in
/-- The bracket `π_<` of a group `G` in 1-geometric coordinates. -/
def ofGroup : SkewData (R := R) (ι := ι) p where
  π := (presData G p).πtilde
  filtered η ζ := toMA_wt G p (commutator_mem_filtLt G p η ζ)
  internal η ζ h := by
    change DistPresentationFull.toMA G p (gen G p η * gen G p ζ - gen G p ζ * gen G p η) = 0
    have hη := ltr_mem (R := R) p η
    have hζ := ltr_mem (R := R) p ζ
    rw [← h] at hζ
    have : gen G p η * gen G p ζ = gen G p ζ * gen G p η :=
      (conv_eq_and_mem hgeo hη hζ).1.trans ((hc _ _).trans (conv_eq_and_mem hgeo hζ hη).1.symm)
    rw [this, sub_self]
    exact toMA_zero (G' := G) p

lemma ofGroup_data : (ofGroup p hc hgeo).data H = presData G p := by
  have h : (presData H p).Fpow = (presData G p).Fpow :=
    funext fun η => (toMA_gen_pow hgeo p η).symm
  have key : ∀ (F F' : ι × ℕ → MA (ι × ℕ) R) (h1 : ∀ η, ∀ w ∈ (F η).coeff.support,
      wsum (presData G p).wt (FreeMonoid.toList w) < (presData G p).p * (presData G p).wt η)
      (h2 : ∀ η, ∀ w ∈ (F' η).coeff.support,
      wsum (presData G p).wt (FreeMonoid.toList w) < (presData G p).p * (presData G p).wt η),
      F = F' → ({ presData G p with Fpow := F, Fpow_wt := h1 } : DistPresentationData _ R _) =
        { presData G p with Fpow := F', Fpow_wt := h2 } := by
    rintro F _ _ _ rfl; rfl
  exact key _ _ (presData H p).Fpow_wt (presData G p).Fpow_wt h

lemma ofGroup_isGS : (ofGroup p hc hgeo).IsGS H := by
  classical
  rw [SkewData.IsGS, ofGroup_data]
  exact (dist_presentation G p).2.1

include hgeo in
lemma qqDelta_group (z : MA (ι × ℕ) R) : qq (presData G p) (DeltaT H p z) =
    Algebra.TensorProduct.map (presEquiv p G).symm.toAlgHom (presEquiv p G).symm.toAlgHom
      (comul G (DistPresentationData.evalMA R (gen G p) z)) := by
  have h := evalMA_comp_tensor (gen G p) ((Algebra.TensorProduct.map (presEquiv p G).symm.toAlgHom
    (presEquiv p G).symm.toAlgHom).comp (comul G)) z
  refine Eq.trans ?_ h.symm
  refine (evalMA_letters_tensor ((qq (presData G p)).comp (DeltaT H p)) z).symm.trans ?_
  congr 2
  funext x
  rw [AlgHom.comp_apply, DeltaT, evalMA_letter]
  change _ = Algebra.TensorProduct.map (presEquiv p G).symm.toAlgHom
    (presEquiv p G).symm.toAlgHom (comulLin R ι (ltr p x))
  rw [comulLin_single, map_sum, map_sum]
  refine Eq.trans ?_ (map_sum (Algebra.TensorProduct.map (presEquiv p G).symm.toAlgHom
    (presEquiv p G).symm.toAlgHom) _ _).symm
  refine Finset.sum_congr rfl fun y hy => ?_
  obtain ⟨h1, h2⟩ := antidiagonal_axis ((@Finset.mem_antidiagonal _ _ (_) _ _).mp hy)
  have key : ∀ {i : ι} {μ : Dist R ι}, μ ∈ axisSub i →
      qmk (presData G p) (toMAₗ H p μ) = (presEquiv p G).symm (ofDist G μ) := fun hμ => by
    rw [toMAₗ_apply, ← toMA_eq_of_axis p hgeo hμ, AlgEquiv.eq_symm_apply, presEquiv_qmk,
      evalMA_toMA]
  rw [TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul]
  exact (congrArg₂ (· ⊗ₜ[R] ·) (key (single_mem_axisSub h1)) (key (single_mem_axisSub h2))).trans
    (Algebra.TensorProduct.map_tmul (presEquiv p G).symm.toAlgHom (presEquiv p G).symm.toAlgHom
      (ofDist G (Finsupp.single y.1 1)) (ofDist G (Finsupp.single y.2 1))).symm

/-- **Remark 6.2.7.** The bracket of a group is strongly multiplicative. -/
theorem ofGroup_isStronglyMultiplicative :
    (ofGroup p hc hgeo).IsStronglyMultiplicative H := by
  have hH := hgeo.product
  intro η ζ h
  rw [ofGroup_data]
  have he : DistPresentationData.evalMA R (gen G p) ((ofGroup p hc hgeo).π η ζ) =
      gen G p η * gen G p ζ - gen G p ζ * gen G p η := evalMA_toMA G p _
  rw [← qq_commutator (presData G p) (fun a ha b hb => ?_) (DeltaT_letter_mem hH η)
    (DeltaT_letter_mem hH ζ), qqDelta_group hgeo, qqDelta_group hgeo, qqDelta_group hgeo, he]
  · simp only [map_sub, map_mul, evalMA_letter]
  · refine le_of_lt (show toLex b < toLex a from Prod.Lex.toLex_lt_toLex.mpr (Or.inl ?_))
    rw [show a.1 = η.1 from ha, show b.1 = ζ.1 from hb]
    exact h

end Data

end

end Leitner2005.Thesis.DistIntegration
