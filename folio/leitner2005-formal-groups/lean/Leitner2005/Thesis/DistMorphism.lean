import Leitner2005.Thesis.DistHom
import Leitner2005.Thesis.DistSkewPoisson
import Leitner2005.Thesis.DistCommutator

/-!
# Morphisms of 1-geometric groups and skew-Poisson maps (Propositions 6.3.1, 6.3.2, 6.3.3)

Let `G`, `G'` be formal group laws in 1-geometric coordinates, with one-parameter subgroups
`H_i` (`i ∈ ι`) and `H'_j` (`j ∈ κ`), and write `H = ∏ H_i`, `H' = ∏ H'_j`. All rings have
characteristic `p`, and the `H_i`, `H'_j` are commutative.

* `IsAxisHom H H' σ f`: a family of homomorphisms `F_i : H_i → H'_{σ i}`, given as the
  homomorphism `f : H → H'` whose component `f_j` involves only the variables `x_i` with `σ i = j`.
* `IsFG1Hom`: a morphism of FG1 (Def. 6.1.3): a homomorphism `φ : G → G'` and a family `f`, such
  that `φ` restricted to each `H_i` is `F_i`. The orderings are compatible when `σ` is strictly
  increasing.
* `Ft`: the map `F̃ : TX → TX'`, `η ↦ ι_<(f_* η)`; `piTilde`: the extension of `π_<` to `TX`.
* `IsSkewPoissonMap`: `π̃_<'(F̃ η, F̃ ζ) ≡ F̃ π̃_<(η, ζ)` modulo `I'` for all letters `η`, `ζ`. The
  extension of a bi-derivation from the letters to `TX` depends on the order in which the two
  Leibniz rules are applied, so the condition is imposed on letters, where it is unambiguous and
  where it is used.

Results:
* `morphism_to_skew_poisson` (Prop. 6.3.3): a morphism of FG1 with compatible orderings induces a
  morphism of SPL1.
* `spl1_to_fg1` (Prop. 6.3.2): a morphism of SPL1 comes from a morphism of FG1.
* `change_of_coordinates` (Prop. 6.3.1): two 1-geometric coordinate systems on the same group, for
  the same ordered family `H_i`, give isomorphic skew-Poisson bialgebras.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, §6.3.
-/

namespace Leitner2005.Thesis.DistMorphism

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis Leitner2005.Thesis.DistPresentationFull
  Leitner2005.Thesis.DistCommutativeModel Leitner2005.Thesis.DistCommutator
  Leitner2005.Thesis.DistHom
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay
open scoped TensorProduct

noncomputable section

set_option linter.unusedSectionVars false

/-! ### The extension of `π_<` to `TX` -/

section PiTilde

variable {X : Type*} [DecidableEq X] {R : Type*} [CommRing R] [Nontrivial R]
  {β : Type*} [LinearOrder β] [WellFoundedLT β] (P : DistPresentationData X R β)

/-- `π̃_< : TX × TX → TX`, the bilinear extension of `piW`. -/
def piTilde : MA X R →ₗ[R] MA X R →ₗ[R] MA X R :=
  (Finsupp.linearCombination R fun v : FreeMonoid X =>
    (Finsupp.linearCombination R fun w : FreeMonoid X => piW P v.toList w.toList) ∘ₗ
      (MonoidAlgebra.coeffLinearEquiv R).toLinearMap) ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

lemma piTilde_ofW (v w : List X) : piTilde P (ofW v) (ofW w) = piW P v w := by
  have h1 : piTilde P (ofW v) =
      (Finsupp.linearCombination R fun w : FreeMonoid X => piW P v w.toList) ∘ₗ
        (MonoidAlgebra.coeffLinearEquiv R).toLinearMap :=
    (Finsupp.linearCombination_single R (1 : R) (FreeMonoid.ofList v)).trans (one_smul R _)
  rw [h1]
  exact (Finsupp.linearCombination_single R (1 : R) (FreeMonoid.ofList w)).trans (one_smul R _)

lemma piLeft_eq_zero {v : List X} {ζ : X} (h : ∀ a ∈ v, piGen P a ζ = 0) : piLeft P v ζ = 0 := by
  induction v with
  | nil => rfl
  | cons a v ih =>
    rw [piLeft, ih fun b hb => h b (List.mem_cons_of_mem _ hb), h a List.mem_cons_self, mul_zero,
      zero_mul, add_zero]

lemma piW_eq_zero {v w : List X} (h : ∀ a ∈ v, ∀ b ∈ w, piGen P a b = 0) : piW P v w = 0 := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [piW, piLeft_eq_zero P fun a ha => h a ha b List.mem_cons_self,
      ih fun a ha b hb => h a ha b (List.mem_cons_of_mem _ hb), mul_zero, zero_mul, add_zero]

/-- The span of the words in the letters of a set `A`. -/
def wordSpan (A : Set X) : Submodule R (MA X R) :=
  Submodule.span R (ofW '' {w | ∀ a ∈ w, a ∈ A})

/-- **Lemma 6.2.6, bilinear form.** If every letter of `A` is at least every letter of `B`, then
`a b − b a ≡ π̃_<(a, b)` for combinations `a` of words in `A` and `b` of words in `B`. -/
lemma qmk_piTilde {A B : Set X} (hAB : ∀ a ∈ A, ∀ b ∈ B, P.rank b ≤ P.rank a) {a b : MA X R}
    (ha : a ∈ wordSpan (R := R) A) (hb : b ∈ wordSpan (R := R) B) :
    qmk P (piTilde P a b) = qmk P a * qmk P b - qmk P b * qmk P a := by
  induction ha using Submodule.span_induction with
  | zero => simp
  | add a a' _ _ h h' => rw [map_add, LinearMap.add_apply, map_add, h, h', map_add]; noncomm_ring
  | smul r a _ h =>
    rw [map_smul, LinearMap.smul_apply, map_smul, h, map_smul, smul_mul_assoc, mul_smul_comm,
      smul_sub]
  | mem a ha =>
    obtain ⟨v, hv, rfl⟩ := ha
    induction hb using Submodule.span_induction with
    | zero => simp
    | add b b' _ _ h h' => rw [map_add, map_add, h, h', map_add]; noncomm_ring
    | smul r b _ h =>
      rw [map_smul, map_smul, h, map_smul, smul_mul_assoc, mul_smul_comm, smul_sub]
    | mem b hb =>
      obtain ⟨w, hw, rfl⟩ := hb
      rw [piTilde_ofW, ← commutator_lemma P v w fun a ha b hb => hAB a (hv a ha) b (hw b hb),
        map_sub, map_mul, map_mul]

lemma piTilde_eq_zero {A B : Set X} (hAB : ∀ a ∈ A, ∀ b ∈ B, piGen P a b = 0) {a b : MA X R}
    (ha : a ∈ wordSpan (R := R) A) (hb : b ∈ wordSpan (R := R) B) : piTilde P a b = 0 := by
  induction ha using Submodule.span_induction with
  | zero => simp
  | add a a' _ _ h h' => rw [map_add, LinearMap.add_apply, h, h', add_zero]
  | smul r a _ h => rw [map_smul, LinearMap.smul_apply, h, smul_zero]
  | mem a ha =>
    obtain ⟨v, hv, rfl⟩ := ha
    induction hb using Submodule.span_induction with
    | zero => simp
    | add b b' _ _ h h' => rw [map_add, h, h', add_zero]
    | smul r b _ h => rw [map_smul, h, smul_zero]
    | mem b hb =>
      obtain ⟨w, hw, rfl⟩ := hb
      rw [piTilde_ofW, piW_eq_zero P fun a ha b hb => hAB a (hv a ha) b (hw b hb)]

end PiTilde

/-! ### Morphisms -/

section Defs

variable {R : Type*} [CommRing R] {ι κ : Type*} [Finite ι] [Finite κ]

/-- A family of homomorphisms `F_i : H_i → H'_{σ i}` of one-dimensional formal groups, as one
homomorphism `f : ∏ H_i → ∏ H'_j` whose component `f_j` involves only the `x_i` with `σ i = j`. -/
structure IsAxisHom (H : FormalGroupLaw R ι) (H' : FormalGroupLaw R κ) (σ : ι → κ)
    (f : κ → MvPowerSeries ι R) : Prop where
  hom : IsFormalHom H H' f
  axis : ∀ j D, coeff D (f j) ≠ 0 → ∀ i, D i ≠ 0 → σ i = j

/-- **Definition 6.1.3.** A morphism of FG1 from `(G, {H_i})` to `(G', {H'_j})`: a homomorphism
`φ : G → G'` and homomorphisms `F_i : H_i → H'_{σ i}` such that the squares with the inclusions
commute: on the axis `i`, `φ` agrees with `F_i`. -/
structure IsFG1Hom (G H : FormalGroupLaw R ι) (G' H' : FormalGroupLaw R κ) (σ : ι → κ)
    (φ f : κ → MvPowerSeries ι R) : Prop where
  hom : IsFormalHom G G' φ
  family : IsAxisHom H H' σ f
  square : ∀ i j, res {i} (φ j) = res {i} (f j)

lemma inV_of_axisIdx {i : ι} {I : ι →₀ ℕ} (hI : I ∈ axisIdx i) : InV {i} I := fun j hj => hI j hj

/-- On `Dist(H_i)`, `φ_*` depends only on the restriction of `φ` to the axis `i`. -/
lemma push_eq_of_res {φ f : κ → MvPowerSeries ι R} (hφ : NoConst φ) (hf : NoConst f) {i : ι}
    (h : ∀ j, res {i} (φ j) = res {i} (f j)) {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    push φ hφ μ = push f hf μ := by
  rw [axisSub, Finsupp.supported_eq_span_single] at hμ
  induction hμ using Submodule.span_induction with
  | zero => rw [map_zero, map_zero]
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb]
  | smul r a _ ha => rw [map_smul, map_smul, ha]
  | mem μ hμ =>
    obtain ⟨I, hI, rfl⟩ := hμ
    ext K
    have hres : res {i} (K.prod fun j n => φ j ^ n) = res {i} (K.prod fun j n => f j ^ n) := by
      rw [Finsupp.prod, Finsupp.prod, map_prod, map_prod]
      simp only [map_pow, h]
    rw [push_single_apply, push_single_apply, ← coeff_res_of_inV _ (inV_of_axisIdx hI),
      ← coeff_res_of_inV (K.prod fun j n => f j ^ n) (inV_of_axisIdx hI), hres]

/-- `f_*` maps `Dist(H_i)` into `Dist(H'_{σ i})`. -/
lemma push_mem_axisSub {H : FormalGroupLaw R ι} {H' : FormalGroupLaw R κ} {σ : ι → κ}
    {f : κ → MvPowerSeries ι R} (hf : IsAxisHom H H' σ f) {i : ι} {μ : Dist R ι}
    (hμ : μ ∈ axisSub i) : push f hf.hom.noConst μ ∈ axisSub (R := R) (σ i) := by
  rw [axisSub, Finsupp.supported_eq_span_single] at hμ
  induction hμ using Submodule.span_induction with
  | zero => rw [map_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [map_add]; exact add_mem ha hb
  | smul r a _ ha => rw [map_smul]; exact Submodule.smul_mem _ _ ha
  | mem μ hμ =>
    obtain ⟨I, hI, rfl⟩ := hμ
    rw [axisSub, Finsupp.mem_supported']
    intro K hK
    simp only [axisIdx, Set.mem_setOf_eq, not_forall] at hK
    obtain ⟨j, hj, hKj⟩ := hK
    have h0 : res {i} (f j) = 0 := by
      refine MvPowerSeries.ext fun D => ?_
      rw [map_zero]
      by_contra hne
      have hD : InV {i} D := by
        by_contra hD
        refine hne ?_
        change coeff D (resFun _ _) = 0
        rw [coeff_resFun, if_neg hD]
      rw [coeff_res_of_inV _ hD] at hne
      by_cases hDi : D i = 0
      · have : D = 0 := Finsupp.ext fun k => by
          by_cases hk : k = i
          · rw [hk, hDi]; rfl
          · exact hD k hk
        rw [this, coeff_zero_eq_constantCoeff_apply] at hne
        exact hne (hf.hom.noConst j)
      · exact hj (hf.axis j D hne i hDi).symm
    rw [push_single_apply, ← coeff_res_of_inV _ (inV_of_axisIdx hI), Finsupp.prod, map_prod,
      Finset.prod_eq_zero (Finsupp.mem_support_iff.mpr hKj) (by
        rw [map_pow, h0, zero_pow hKj]), map_zero]

end Defs

/-! ### The map `F̃ : TX → TX'` -/

section Main

variable {R : Type*} [CommRing R] [Nontrivial R] {ι κ : Type*} [LinearOrder ι] [Fintype ι]
  [Nonempty ι] [LinearOrder κ] [Fintype κ] [Nonempty κ] (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- The letter `δ_{x_i^{p^r}}` as a distribution. -/
abbrev ltr (x : ι × ℕ) : Dist R ι := Finsupp.single (Finsupp.single x.1 (p ^ x.2)) 1

lemma ltr_mem (x : ι × ℕ) : ltr (R := R) p x ∈ axisSub x.1 :=
  single_mem_axisSub (single_mem_axisIdx _ _)

/-- `F̃ : TX → TX'`, the algebra map with `η ↦ ι_<(f_* η)`, where `ι_<` is the expansion in the
multiplicative basis of `Dist(H')`. -/
def Ft (H' : FormalGroupLaw R κ) (f : κ → MvPowerSeries ι R) (hf : NoConst f) :
    MA (ι × ℕ) R →ₐ[R] MA (κ × ℕ) R :=
  DistPresentationData.evalMA R fun x => DistPresentationFull.toMA H' p (push f hf (ltr p x))

/-- **`F` is skew-Poisson** (Def. 6.1.5): `π̃_<'(F̃ η, F̃ ζ) ≡ F̃ π̃_<(η, ζ)` modulo `I'` for all
letters `η`, `ζ` of `X`. Here `π_<` and `π_<'` are the skew brackets of `G` and `G'`. -/
def IsSkewPoissonMap (G : FormalGroupLaw R ι) (G' H' : FormalGroupLaw R κ)
    (f : κ → MvPowerSeries ι R) (hf : NoConst f) : Prop :=
  ∀ η ζ : ι × ℕ,
    qmk (presData G' p) (piTilde (presData G' p) (Ft p H' f hf (ofW [η])) (Ft p H' f hf (ofW [ζ]))) =
      qmk (presData G' p) (Ft p H' f hf (piGen (presData G p) η ζ))

lemma evalMA_letter {X D : Type*} [Ring D] [Algebra R D] (g : X → D) (x : X) :
    DistPresentationData.evalMA R g (ofW [x]) = g x := by
  rw [DistPresentationData.evalMA, ofW, MonoidAlgebra.lift_single, one_smul]
  exact FreeMonoid.lift_eval_of _ _

lemma evalMA_comp {X D E : Type*} [Ring D] [Algebra R D] [Ring E] [Algebra R E] (g : X → D)
    (F : D →ₐ[R] E) (z : MA X R) :
    F (DistPresentationData.evalMA R g z) = DistPresentationData.evalMA R (fun x => F (g x)) z := by
  have : F.comp (DistPresentationData.evalMA R g) =
      DistPresentationData.evalMA R fun x => F (g x) := by
    refine MonoidAlgebra.algHom_ext (fun w => ?_) (Subsingleton.elim _ _)
    rw [AlgHom.comp_apply, DistPresentationData.evalMA, DistPresentationData.evalMA,
      MonoidAlgebra.lift_single, MonoidAlgebra.lift_single, one_smul, one_smul]
    induction w using FreeMonoid.recOn with
    | one => rw [map_one, map_one, map_one]
    | of_mul x w h => rw [map_mul, map_mul, map_mul, h, FreeMonoid.lift_eval_of, FreeMonoid.lift_eval_of]
  exact congrArg (fun f => f z) this

/-- Expansions of distributions on the axis `i` are combinations of words in the letters of `i`. -/
lemma toMA_mem_wordSpan {G H : FormalGroupLaw R ι} (hgeo : DistCommutativeModel.IsOneGeometric G H)
    {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    DistPresentationFull.toMA H p μ ∈ wordSpan (R := R) {x : ι × ℕ | x.1 = i} := by
  have hc : ↑((mbasis H p).repr μ).support ⊆ axisIdx i :=
    (mbasis H p).mem_span_image.mp
      (supported_le_span_image (mbasis_hasLead p H) (isUnit_pFactorialMulti (p := p))
        (fun I hI => by rw [mbasis_apply]; exact (mulBasis_eq hgeo p hI coords).2) hμ)
  rw [DistPresentationFull.toMA]
  refine Submodule.finsuppSum_mem _ _ _ _ fun J hJ => Submodule.smul_mem _ _ ?_
  refine Submodule.subset_span ⟨word p J, fun x hx => ?_, rfl⟩
  have hx' : DistSkewPoisson.dig p J x ≠ 0 := by
    rw [DistSkewPoisson.dig, DistSkewPoisson.cnt_apply]
    exact (List.count_pos_iff.mpr hx).ne'
  exact DistSkewPoisson.dig_support_axis p (hc (Finsupp.mem_support_iff.mpr hJ)) hx'

/-- `toMA` agrees for `G` and `H` on each axis. -/
lemma toMA_eq_of_axis {G H : FormalGroupLaw R ι} (hgeo : DistCommutativeModel.IsOneGeometric G H)
    {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    DistPresentationFull.toMA G p μ = DistPresentationFull.toMA H p μ := by
  rw [DistPresentationFull.toMA, DistPresentationFull.toMA, repr_eq hgeo p hμ]

/-- The isomorphism `TX / I ≅ Dist(G)`. -/
def presEquiv (G : FormalGroupLaw R ι) : (presData G p).PresentedAlg ≃ₐ[R] DistConvAlg G :=
  letI := Classical.decEq R
  (presData G p).presentedAlgEquiv (gen G p) (presData_hpow G p)
    (fun η ζ _ => presData_hcomm G p η ζ) (nfBasis G p) (nfBasis_apply G p)

lemma presEquiv_qmk (G : FormalGroupLaw R ι) (z : MA (ι × ℕ) R) :
    presEquiv p G (qmk (presData G p) z) = DistPresentationData.evalMA R (gen G p) z :=
  DistPresentationData.evalQuot_mk (presData G p) (gen G p) _ _ z

variable {G H : FormalGroupLaw R ι} {G' H' : FormalGroupLaw R κ} {σ : ι → κ}
  {φ f : κ → MvPowerSeries ι R}
  (hgeo : DistCommutativeModel.IsOneGeometric G H) (hgeo' : DistCommutativeModel.IsOneGeometric G' H')

include hgeo' in
/-- In `Dist(G')`, `F̃` is evaluation at the elements `f_* η`. -/
lemma evalMA_Ft (hf : IsAxisHom H H' σ f) (z : MA (ι × ℕ) R) :
    DistPresentationData.evalMA R (gen G' p) (Ft p H' f hf.hom.noConst z) =
      DistPresentationData.evalMA R (fun x => ofDist G' (push f hf.hom.noConst (ltr p x))) z := by
  rw [Ft, evalMA_comp]
  congr 2
  funext x
  rw [← toMA_eq_of_axis p hgeo' (push_mem_axisSub hf (ltr_mem p x)), evalMA_toMA]

include hgeo' in
lemma Ft_letter_mem (hf : IsAxisHom H H' σ f) (x : ι × ℕ) :
    Ft p H' f hf.hom.noConst (ofW [x]) ∈ wordSpan (R := R) {y : κ × ℕ | y.1 = σ x.1} := by
  rw [Ft, evalMA_letter]
  exact toMA_mem_wordSpan p hgeo' (push_mem_axisSub hf (ltr_mem p x))

include hgeo in
/-- The bracket of two letters of one axis vanishes. -/
lemma piGen_same_axis (hc : ∀ μ ν : Dist R ι, conv H μ ν = conv H ν μ) {η ζ : ι × ℕ}
    (h : η.1 = ζ.1) : piGen (presData G p) η ζ = 0 := by
  rw [piGen]
  split_ifs
  · change DistPresentationFull.toMA G p (gen G p η * gen G p ζ - gen G p ζ * gen G p η) = 0
    have hη := ltr_mem (R := R) p η
    have hζ := ltr_mem (R := R) p ζ
    rw [← h] at hζ
    have : gen G p η * gen G p ζ = gen G p ζ * gen G p η :=
      (conv_eq_and_mem hgeo hη hζ).1.trans ((hc _ _).trans (conv_eq_and_mem hgeo hζ hη).1.symm)
    rw [this, sub_self]
    exact toMA_zero (G' := G) p
  · rfl

lemma piGen_of_lt {η ζ : ι × ℕ} (h : η.1 < ζ.1) : piGen (presData G p) η ζ = 0 := by
  rw [piGen, if_neg]
  exact not_lt_of_gt (show toLex η < toLex ζ from Prod.Lex.toLex_lt_toLex.mpr (Or.inl h))

lemma piGen_of_gt {η ζ : ι × ℕ} (h : ζ.1 < η.1) : piGen (presData G p) η ζ =
    DistPresentationFull.toMA G p (gen G p η * gen G p ζ - gen G p ζ * gen G p η) := by
  have hlt : (presData G p).rank ζ < (presData G p).rank η :=
    show toLex ζ < toLex η from Prod.Lex.toLex_lt_toLex.mpr (Or.inl h)
  rw [piGen, if_pos hlt]
  rfl

include hgeo' in
/-- For letters `η`, `ζ` with the axis of `η` above that of `ζ`, `π̃_<'(F̃ η, F̃ ζ)` is the
commutator of `f_* η` and `f_* ζ` in `Dist(G')`. This is where the orderings must be compatible. -/
lemma presEquiv_piTilde_Ft (hf : IsAxisHom H H' σ f) (hσ : StrictMono σ) {η ζ : ι × ℕ}
    (h : ζ.1 < η.1) :
    presEquiv p G' (qmk (presData G' p) (piTilde (presData G' p)
      (Ft p H' f hf.hom.noConst (ofW [η])) (Ft p H' f hf.hom.noConst (ofW [ζ])))) =
    ofDist G' (push f hf.hom.noConst (ltr p η)) * ofDist G' (push f hf.hom.noConst (ltr p ζ)) -
      ofDist G' (push f hf.hom.noConst (ltr p ζ)) * ofDist G' (push f hf.hom.noConst (ltr p η)) := by
  have hr : ∀ a ∈ {y : κ × ℕ | y.1 = σ η.1}, ∀ b ∈ {y : κ × ℕ | y.1 = σ ζ.1},
      (presData G' p).rank b ≤ (presData G' p).rank a := fun a ha b hb => by
    refine le_of_lt (show toLex b < toLex a from Prod.Lex.toLex_lt_toLex.mpr (Or.inl ?_))
    rw [show a.1 = σ η.1 from ha, show b.1 = σ ζ.1 from hb]
    exact hσ h
  rw [qmk_piTilde (presData G' p) hr (Ft_letter_mem p hgeo' hf η)
    (Ft_letter_mem p hgeo' hf ζ), map_sub, map_mul, map_mul, presEquiv_qmk, presEquiv_qmk,
    evalMA_Ft p hgeo' hf, evalMA_Ft p hgeo' hf, evalMA_letter, evalMA_letter]
  rfl

include hgeo hgeo' in
/-- On increasing pairs and on pairs of one axis both sides of the skew-Poisson identity vanish. -/
lemma skewPoisson_of_le (hc : ∀ μ ν : Dist R ι, conv H μ ν = conv H ν μ)
    (hc' : ∀ μ ν : Dist R κ, conv H' μ ν = conv H' ν μ) (hf : IsAxisHom H H' σ f)
    (hσ : StrictMono σ) {η ζ : ι × ℕ} (h : η.1 ≤ ζ.1) :
    piTilde (presData G' p) (Ft p H' f hf.hom.noConst (ofW [η]))
      (Ft p H' f hf.hom.noConst (ofW [ζ])) = 0 ∧ piGen (presData G p) η ζ = 0 := by
  rcases h.lt_or_eq with h | h
  · refine ⟨piTilde_eq_zero _ (fun a ha b hb => piGen_of_lt p ?_) (Ft_letter_mem p hgeo' hf η)
      (Ft_letter_mem p hgeo' hf ζ), piGen_of_lt p h⟩
    rw [show a.1 = σ η.1 from ha, show b.1 = σ ζ.1 from hb]
    exact hσ h
  · refine ⟨piTilde_eq_zero _ (fun a ha b hb => piGen_same_axis p hgeo' hc' ?_)
      (Ft_letter_mem p hgeo' hf η) (Ft_letter_mem p hgeo' hf ζ), piGen_same_axis p hgeo hc h⟩
    rw [show a.1 = σ η.1 from ha, show b.1 = σ ζ.1 from hb, h]

/-! ### Proposition 6.3.3 -/

include hgeo hgeo' in
/-- **Proposition 6.3.3.** Let `(φ, F_i)` be a morphism of FG1 from `(G, {H_i})` to
`(G', {H'_j})`, with compatible orderings. Then `F = ∏ F_i`, which respects the products, the
comultiplications and the counits of `Dist(∏ H_i)` and `Dist(∏ H'_j)`, is skew-Poisson. So `F` is a
morphism of SPL1. -/
theorem morphism_to_skew_poisson (hc : ∀ μ ν : Dist R ι, conv H μ ν = conv H ν μ)
    (hc' : ∀ μ ν : Dist R κ, conv H' μ ν = conv H' ν μ) (hF : IsFG1Hom G H G' H' σ φ f)
    (hσ : StrictMono σ) : IsSkewPoissonMap p G G' H' f hF.family.hom.noConst := by
  intro η ζ
  rcases le_or_gt η.1 ζ.1 with h | h
  · obtain ⟨h1, h2⟩ := skewPoisson_of_le p hgeo hgeo' hc hc' hF.family hσ h
    rw [h1, h2, map_zero, map_zero, map_zero]
  · apply (presEquiv p G').injective
    rw [presEquiv_piTilde_Ft p hgeo' hF.family hσ h, presEquiv_qmk, evalMA_Ft p hgeo' hF.family]
    have hx : ∀ x : ι × ℕ, ofDist G' (push f hF.family.hom.noConst (ltr p x)) =
        pushAlgHom hF.hom (gen G p x) := fun x =>
      (push_eq_of_res hF.hom.noConst hF.family.hom.noConst (hF.square x.1) (ltr_mem p x)).symm
    simp only [hx]
    rw [← evalMA_comp, piGen_of_gt p h, ← map_mul, ← map_mul]
    exact (map_sub (pushAlgHom hF.hom) _ _).symm.trans (congrArg (pushAlgHom hF.hom) (evalMA_toMA G p _).symm)

/-! ### Proposition 6.3.2 -/

include hgeo hgeo' in
/-- On words in the letters of one axis, evaluation at the `f_* η` in `Dist(G')` is `f_*` of the
evaluation in `Dist(H)`. -/
lemma evalMA_axis_word (hf : IsAxisHom H H' σ f) {i : ι} (w : List (ι × ℕ))
    (hw : ∀ x ∈ w, x.1 = i) :
    toDist H (DistPresentationData.evalMA R (gen H p) (ofW w)) ∈ axisSub (R := R) i ∧
    DistPresentationData.evalMA R (fun x => ofDist G' (push f hf.hom.noConst (ltr p x))) (ofW w) =
      ofDist G' (push f hf.hom.noConst
        (toDist H (DistPresentationData.evalMA R (gen H p) (ofW w)))) := by
  induction w with
  | nil =>
    rw [ofW_nil, map_one, map_one]
    exact ⟨one_mem_axisSub i, (push_one hf.hom.noConst).symm⟩
  | cons x w ih =>
    obtain ⟨h1, h2⟩ := ih fun y hy => hw y (List.mem_cons_of_mem _ hy)
    have hx : ltr (R := R) p x ∈ axisSub i := hw x List.mem_cons_self ▸ ltr_mem p x
    rw [ofW_cons, map_mul, map_mul, h2, evalMA_letter, evalMA_letter]
    refine ⟨(conv_eq_and_mem hgeo hx h1).2, ?_⟩
    exact (conv_eq_and_mem hgeo' (push_mem_axisSub hf hx) (push_mem_axisSub hf h1)).1.trans
      (push_conv hf.hom _ _).symm

include hgeo hgeo' in
lemma evalMA_axis (hf : IsAxisHom H H' σ f) {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    DistPresentationData.evalMA R (fun x => ofDist G' (push f hf.hom.noConst (ltr p x)))
      (DistPresentationFull.toMA G p μ) = ofDist G' (push f hf.hom.noConst μ) := by
  have key : ∀ z ∈ wordSpan (R := R) {x : ι × ℕ | x.1 = i},
      DistPresentationData.evalMA R (fun x => ofDist G' (push f hf.hom.noConst (ltr p x))) z =
        ofDist G' (push f hf.hom.noConst (toDist H (DistPresentationData.evalMA R (gen H p) z))) := by
    intro z hz
    induction hz using Submodule.span_induction with
    | zero => rw [map_zero, map_zero]; exact (map_zero (push f hf.hom.noConst)).symm
    | add a b _ _ ha hb =>
      rw [map_add, map_add, ha, hb]; exact (map_add (push f hf.hom.noConst) _ _).symm
    | smul r a _ ha =>
      rw [map_smul, map_smul, ha]; exact (map_smul (push f hf.hom.noConst) _ _).symm
    | mem z hz =>
      obtain ⟨w, hw, rfl⟩ := hz
      exact (evalMA_axis_word p hgeo hgeo' hf w hw).2
  rw [toMA_eq_of_axis p hgeo hμ, key _ (toMA_mem_wordSpan p hgeo hμ), evalMA_toMA]
  rfl

/-- Two algebra homomorphisms on `Dist(G)` that agree on the letters are equal. -/
lemma algHom_ext_gen {D : Type*} [Ring D] [Algebra R D] {Φ Ψ : DistConvAlg G →ₐ[R] D}
    (h : ∀ x, Φ (gen G p x) = Ψ (gen G p x)) : Φ = Ψ := by
  refine AlgHom.ext fun μ => ?_
  have hμ : μ = DistPresentationData.evalMA R (gen G p) (DistPresentationFull.toMA G p μ) :=
    (evalMA_toMA G p μ).symm
  rw [hμ, evalMA_comp, evalMA_comp]
  simp only [h]

include p hp in
/-- An algebra homomorphism `Dist(G) → Dist(G')` that is `f_*` on each axis is `φ_*` for a
homomorphism `φ` that restricts to the `F_i`. -/
lemma exists_of_axis (hf : IsAxisHom H H' σ f) (Ψ : DistConvAlg G →ₐ[R] DistConvAlg G')
    (hax : ∀ {i : ι} {μ : Dist R ι}, μ ∈ axisSub i →
      Ψ (ofDist G μ) = ofDist G' (push f hf.hom.noConst μ)) : ∃ φ, IsFG1Hom G H G' H' σ φ f := by
  classical
  have hΔ : (comul G').comp Ψ = (Algebra.TensorProduct.map Ψ Ψ).comp (comul G) := by
    refine algHom_ext_gen p fun x => ?_
    rw [AlgHom.comp_apply, AlgHom.comp_apply, show gen G p x = ofDist G (ltr p x) from rfl,
      hax (ltr_mem p x)]
    refine (comulLin_push hf.hom.noConst (ltr p x)).trans ?_
    refine Eq.trans ?_ (congrArg (Algebra.TensorProduct.map Ψ Ψ)
      (comulLin_single (R := R) (Finsupp.single x.1 (p ^ x.2)))).symm
    refine (congrArg _ (comulLin_single (R := R) (Finsupp.single x.1 (p ^ x.2)))).trans ?_
    refine ((map_sum _ _ _).trans ?_).trans (map_sum (Algebra.TensorProduct.map Ψ Ψ) _ _).symm
    refine Finset.sum_congr rfl fun y hy => ?_
    have hy' := (@Finset.mem_antidiagonal _ _ (_) _ _).mp hy
    have hm : y.1 ∈ axisIdx x.1 ∧ y.2 ∈ axisIdx x.1 := by
      constructor <;>
      · intro j hj
        have := DFunLike.congr_fun hy' j
        rw [Finsupp.add_apply, Finsupp.single_eq_of_ne hj] at this
        omega
    exact ((Algebra.TensorProduct.map_tmul Ψ Ψ _ _).trans (congrArg₂ (· ⊗ₜ[R] ·)
      (hax (single_mem_axisSub hm.1)) (hax (single_mem_axisSub hm.2)))).symm
  have hε : (counit G').comp Ψ = counit G := by
    refine algHom_ext_gen p fun x => ?_
    rw [AlgHom.comp_apply, show gen G p x = ofDist G (ltr p x) from rfl, hax (ltr_mem p x)]
    exact push_apply_zero hf.hom.noConst _
  obtain ⟨φ, hφ, hΨφ⟩ := exists_isFormalHom Ψ (fun μ => congrArg (fun F => F μ) hΔ)
    (fun μ => congrArg (fun F => F μ) hε)
  refine ⟨φ, hφ, hf, fun i j => MvPowerSeries.ext fun D => ?_⟩
  by_cases hD : InV {i} D
  · rw [coeff_res_of_inV _ hD, coeff_res_of_inV _ hD]
    have h1 : push φ hφ.noConst (Finsupp.single D 1) = push f hf.hom.noConst (Finsupp.single D 1) := by
      have := hax (single_mem_axisSub (R := R) (show D ∈ axisIdx i from fun k hk => hD k hk))
      rw [hΨφ] at this
      exact this
    have h2 := DFunLike.congr_fun h1 (Finsupp.single j 1)
    rw [push_single_apply, push_single_apply,
      Finsupp.prod_single_index (h := fun j n => φ j ^ n) (pow_zero _),
      Finsupp.prod_single_index (h := fun j n => f j ^ n) (pow_zero _), pow_one, pow_one] at h2
    exact h2
  · change coeff D (resFun _ _) = coeff D (resFun _ _)
    rw [coeff_resFun, coeff_resFun, if_neg hD, if_neg hD]

include hgeo hgeo' in
/-- **Proposition 6.3.2.** Let `F_i : H_i → H'_{σ i}` be homomorphisms, with `σ` strictly
increasing, such that `F = ∏ F_i` is skew-Poisson for the skew brackets of `G` and `G'`: a
morphism of SPL1. Then there is a homomorphism `φ : G → G'` that restricts to `F_i` on `H_i`, so
that `(φ, F_i)` is a morphism of FG1. -/
theorem spl1_to_fg1 (hc' : ∀ μ ν : Dist R κ, conv H' μ ν = conv H' ν μ)
    (hc : ∀ μ ν : Dist R ι, conv H μ ν = conv H ν μ) (hf : IsAxisHom H H' σ f) (hσ : StrictMono σ)
    (hP : IsSkewPoissonMap p G G' H' f hf.hom.noConst) : ∃ φ, IsFG1Hom G H G' H' σ φ f := by
  classical
  set g : ι × ℕ → DistConvAlg G' := fun x => ofDist G' (push f hf.hom.noConst (ltr p x)) with hg
  have hpow : ∀ η, DistPresentationData.evalMA R g (ofW (List.replicate (presData G p).p η)) =
      DistPresentationData.evalMA R g ((presData G p).Fpow η) := by
    intro η
    obtain ⟨h1, h2⟩ := pow_eq_and_mem hgeo (ltr_mem (R := R) p η) p
    change _ = DistPresentationData.evalMA R g (DistPresentationFull.toMA G p
      (toDist G (ofDist G (ltr p η) ^ p)))
    rw [h1, evalMA_axis p hgeo hgeo' hf h2]
    refine (evalMA_axis_word p hgeo hgeo' hf (i := η.1) (List.replicate p η)
      (fun x hx => by rw [List.eq_of_mem_replicate hx])).2.trans ?_
    rw [evalMA_ofW, List.map_replicate, List.prod_replicate]
    rfl
  have hcomm : ∀ η ζ, (presData G p).rank ζ < (presData G p).rank η →
      DistPresentationData.evalMA R g (ofW [η, ζ]) =
        DistPresentationData.evalMA R g (ofW [ζ, η] + (presData G p).πtilde η ζ) := by
    intro η ζ hlt
    have hpi : (presData G p).πtilde η ζ = piGen (presData G p) η ζ := by rw [piGen, if_pos hlt]
    rw [map_add, hpi, show [η, ζ] = [η] ++ [ζ] from rfl, show [ζ, η] = [ζ] ++ [η] from rfl,
      ofW_append, ofW_append, map_mul, map_mul, evalMA_letter, evalMA_letter]
    rcases le_or_gt η.1 ζ.1 with h | h
    · have he : η.1 = ζ.1 := by
        rcases Prod.Lex.toLex_lt_toLex.mp (show toLex ζ < toLex η from hlt) with h' | h'
        · exact absurd h' (not_lt_of_ge h)
        · exact h'.1.symm
      have hη := push_mem_axisSub hf (ltr_mem (R := R) p η)
      have hζ := push_mem_axisSub hf (ltr_mem (R := R) p ζ)
      rw [← he] at hζ
      rw [piGen_same_axis p hgeo hc he, map_zero, add_zero]
      exact (conv_eq_and_mem hgeo' hη hζ).1.trans
        ((hc' _ _).trans (conv_eq_and_mem hgeo' hζ hη).1.symm)
    · have h1 := congrArg (presEquiv p G') (hP η ζ)
      rw [presEquiv_piTilde_Ft p hgeo' hf hσ h, presEquiv_qmk, evalMA_Ft p hgeo' hf] at h1
      rw [← h1]
      exact (add_sub_cancel _ _).symm
  let Ψ : DistConvAlg G →ₐ[R] DistConvAlg G' :=
    ((presData G p).evalQuot g hpow hcomm).comp (presEquiv p G).symm.toAlgHom
  have hΨ : ∀ z, Ψ (DistPresentationData.evalMA R (gen G p) z) =
      DistPresentationData.evalMA R g z := by
    intro z
    change (presData G p).evalQuot g hpow hcomm ((presEquiv p G).symm _) = _
    rw [← presEquiv_qmk, AlgEquiv.symm_apply_apply]
    exact (presData G p).evalQuot_mk g hpow hcomm z
  have hax : ∀ {i : ι} {μ : Dist R ι}, μ ∈ axisSub i →
      Ψ (ofDist G μ) = ofDist G' (push f hf.hom.noConst μ) := by
    intro i μ hμ
    rw [← evalMA_toMA G p μ, hΨ, evalMA_axis p hgeo hgeo' hf hμ]
  exact exists_of_axis p hf Ψ hax

/-! ### Proposition 6.3.1 -/

lemma push_push_of_inverse {φ : κ → MvPowerSeries ι R} {ψ : ι → MvPowerSeries κ R}
    (hφ : NoConst φ) (hψ : NoConst ψ) (h : ∀ i, subst φ (ψ i) = X i) (μ : Dist R ι) :
    push ψ hψ (push φ hφ μ) = μ := by
  refine ext_pair fun q => ?_
  rw [pair_push, pair_push, subst_comp_subst_apply (hasSubst_of_constantCoeff_zero hψ)
    (hasSubst_of_constantCoeff_zero hφ), funext h]
  exact congrArg (pair μ) (congrFun subst_self q)

include p hp in
lemma family_inverse {ψ g : ι → MvPowerSeries κ R} {τ : κ → ι} (hF : IsFG1Hom G H G' H' σ φ f)
    (hE : IsFG1Hom G' H' G H τ ψ g) (h : ∀ i, subst φ (ψ i) = X i) :
    (pushAlgHom hE.family.hom).comp (pushAlgHom hF.family.hom) = AlgHom.id R (DistConvAlg H) := by
  refine algHom_ext_gen p fun x => ?_
  have hx := ltr_mem (R := R) p x
  have h1 : push g hE.family.hom.noConst (push f hF.family.hom.noConst (ltr p x)) = ltr p x := by
    have h2 := push_mem_axisSub hF.family hx
    rw [← push_eq_of_res hE.hom.noConst hE.family.hom.noConst (hE.square _) h2,
      ← push_eq_of_res hF.hom.noConst hF.family.hom.noConst (hF.square _) hx]
    exact push_push_of_inverse _ _ h _
  exact h1

end Main

section Coordinates

variable {R : Type*} [CommRing R] [Nontrivial R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  [Nonempty ι] (p : ℕ) [hp : Fact p.Prime] [CharP R p]
  {Gx Hx Gy Hy : FormalGroupLaw R ι} {φ ψ f g : ι → MvPowerSeries ι R}

/-- **Proposition 6.3.1.** Let `x` and `y` be 1-geometric coordinate systems on one formal group,
for the same ordered family of one-parameter subgroups `H_i`. In these coordinates the group has
the laws `Gx`, `Gy`, and the change of coordinates is an isomorphism `φ : Gx → Gy`, with inverse
`ψ`, that maps each axis `i` to the axis `i` by the changes of coordinate `f_i` of `H_i`. Then
`f_* : Dist(H_x) → Dist(H_y)` is an isomorphism of algebras that respects the comultiplications
and the counits, and it is skew-Poisson. -/
theorem change_of_coordinates (hx : DistCommutativeModel.IsOneGeometric Gx Hx)
    (hy : DistCommutativeModel.IsOneGeometric Gy Hy)
    (hcx : ∀ μ ν : Dist R ι, conv Hx μ ν = conv Hx ν μ)
    (hcy : ∀ μ ν : Dist R ι, conv Hy μ ν = conv Hy ν μ)
    (hφ : IsFG1Hom Gx Hx Gy Hy id φ f) (hψ : IsFG1Hom Gy Hy Gx Hx id ψ g)
    (hψφ : ∀ i, subst φ (ψ i) = X i) (hφψ : ∀ i, subst ψ (φ i) = X i) :
    ∃ e : DistConvAlg Hx ≃ₐ[R] DistConvAlg Hy,
      (∀ μ : Dist R ι, e (ofDist Hx μ) = ofDist Hy (push f hφ.family.hom.noConst μ)) ∧
      (∀ μ, comul Hy (e μ) = Algebra.TensorProduct.map e.toAlgHom e.toAlgHom (comul Hx μ)) ∧
      (∀ μ, counit Hy (e μ) = counit Hx μ) ∧
      IsSkewPoissonMap p Gx Gy Hy f hφ.family.hom.noConst :=
  ⟨AlgEquiv.ofAlgHom (pushAlgHom hφ.family.hom) (pushAlgHom hψ.family.hom)
      (family_inverse p hψ hφ hφψ) (family_inverse p hφ hψ hψφ),
    fun _ => rfl, fun μ => comulLin_push hφ.family.hom.noConst μ,
    fun μ => push_apply_zero hφ.family.hom.noConst μ,
    morphism_to_skew_poisson p hx hy hcx hcy hφ strictMono_id⟩

end Coordinates

end

end Leitner2005.Thesis.DistMorphism
