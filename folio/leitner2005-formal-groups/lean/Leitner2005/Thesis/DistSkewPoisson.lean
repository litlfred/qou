import Leitner2005.Algebra.Lie.OrderedBiderivation
import Leitner2005.Thesis.DistCommutativeModel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Proposition 6.2.5: the skew Poisson structure `π_<` on `C_x`

Let `G` be a formal group law over a commutative ring `R` of characteristic `p` in 1-geometric
coordinates (`IsOneGeometric G G'`), with commutative one-parameter subgroups `H_i`, and let `C_x`
be the commutative model of Proposition 6.2.2 (`Cx G p`). It has the basis `δ^I_<` (`cxBasis`), the
monomials in the letters `δ_{x_i^{p^r}}` whose exponents are the base-`p` digits `I_i^r` of `I`
(`dig`, `dig_apply`).

`piLt` is the `R`-bilinear map `π_<` on `C_x` given on the basis (`piLt_basis`) by

  `π_<(δ^I, δ^J) = Σ_{(i,r) > (j,s)} I_i^r J_j^s δ^{I − p^r ε_i} · δ^{J − p^s ε_j} ·
     π_<(δ_{x_i^{p^r}}, δ_{x_j^{p^s}})`,

where `π_<(η, ζ)` for letters `η > ζ` is the class in `C_x` of the commutator `η ζ − ζ η` of
`Dist(G)`, expanded in the multiplicative basis.

**Proposition 6.2.5** (`skew_poisson_from_group`):

1. `π_<` vanishes on pairs of letters of one axis;
2. `π_<` is skewed, filtered, strictly non-commutative, and has internal symmetry with respect to
   the sub-algebras `C_{x_i}`;
3. `π_<` is skew Poisson (`IsSkewPoisson`, Def. 6.2.4.1): the relations `η^p = R_<(η)`,
   `η ζ − ζ η = ι_<(π_<(η, ζ))` form a Gröbner–Shirshov basis, and the bi-derivation law holds for
   `δ^I · δ^J` whenever `C(I + J, I) ≠ 0`.

The law (3) comes from a bi-derivation of the polynomial ring on the letters
(`PoissonAlgebra.polyBider`): when `C(I + J, I) ≠ 0` no carry occurs (Kummer), so
`δ^I · δ^J = δ^{I+J}` holds already for monomials of the polynomial ring. This gives the left-slot
law directly, and closes erratum E6.13 without an induction on lengths.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.5, errata E6.12, E6.13.
-/

namespace Leitner2005.Thesis.DistSkewPoisson

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis Leitner2005.Thesis.DistPresentationFull
  Leitner2005.Thesis.DistCommutativeModel
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond
  QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay

noncomputable section

set_option linter.unusedSectionVars false

/-! ### Exponents of words, and base-`p` digits -/

section Digits

variable {X : Type*}

/-- The exponent vector of a word: the number of occurrences of each letter. -/
def cnt (w : List X) : X →₀ ℕ := (w.map fun x => Finsupp.single x 1).sum

@[simp] lemma cnt_nil : cnt ([] : List X) = 0 := rfl

lemma cnt_cons (x : X) (w : List X) : cnt (x :: w) = Finsupp.single x 1 + cnt w := by simp [cnt]

lemma cnt_apply [BEq X] [LawfulBEq X] (w : List X) (x : X) : cnt w x = w.count x := by
  classical
  induction w with
  | nil => simp
  | cons y w ih =>
    rw [cnt_cons, Finsupp.add_apply, ih, List.count_cons, Finsupp.single_apply, add_comm]
    simp

variable {ι : Type*} (p : ℕ)

/-- The multi-index `Σ m(i, r) p^r ε_i` of an exponent vector on the letters. -/
def idxM : (ι × ℕ →₀ ℕ) →+ (ι →₀ ℕ) :=
  Finsupp.liftAddHom fun x => (Finsupp.singleAddHom x.1).comp (AddMonoidHom.mulRight (p ^ x.2))

lemma idxM_single (x : ι × ℕ) (n : ℕ) :
    idxM p (Finsupp.single x n) = Finsupp.single x.1 (n * p ^ x.2) := by
  simp [idxM]

variable [LinearOrder ι]

lemma idxM_cnt (w : List (ι × ℕ)) : idxM p (cnt w) = idx p w := by
  induction w with
  | nil => simp
  | cons x w ih => rw [cnt_cons, map_add, ih, idxM_single, one_mul, idx_cons]

variable [Fintype ι]

/-- The base-`p` digits of a multi-index, as an exponent vector on the letters:
`dig p I (i, r) = I_i^r`. -/
def dig (I : ι →₀ ℕ) : ι × ℕ →₀ ℕ := cnt (word p I)

lemma idxM_dig (I : ι →₀ ℕ) : idxM p (dig p I) = I := by rw [dig, idxM_cnt, idx_word]

omit [Fintype ι] in
lemma count_digitWord (i : ι) (l : List ℕ) (r₀ r : ℕ) :
    (digitWord i r₀ l).count (i, r) = if r₀ ≤ r then l.getD (r - r₀) 0 else 0 := by
  induction l generalizing r₀ with
  | nil => simp [digitWord]
  | cons a as ih =>
    rw [digitWord, List.count_append, List.count_replicate, ih]
    rcases lt_trichotomy r₀ r with h | rfl | h
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
      have e1 : r₀ + k + 1 - r₀ = k + 1 := by omega
      have e2 : r₀ + k + 1 - (r₀ + 1) = k := by omega
      simp [e1, e2, show r₀ ≤ r₀ + k + 1 by omega, show r₀ ≤ r₀ + k by omega,
        show ¬ (r₀ = r₀ + k + 1) by omega]
    · simp
    · simp [show ¬ r₀ ≤ r by omega, show ¬ r₀ + 1 ≤ r by omega, show ¬ r₀ = r by omega]

variable [hp : Fact p.Prime]

omit hp in
lemma getD_digits (hp : 2 ≤ p) (n r : ℕ) : (Nat.digits p n).getD r 0 = n / p ^ r % p := by
  induction r generalizing n with
  | zero =>
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · rw [Nat.digits_def' (by omega) hn]; simp
  | succ r ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · rw [Nat.digits_def' (by omega) hn, List.getD_cons_succ, ih, Nat.div_div_eq_div_mul,
        ← pow_succ']

/-- `dig p I (i, r)` is the digit `r` of `I i` in base `p`. -/
lemma dig_apply (I : ι →₀ ℕ) (x : ι × ℕ) : dig p I x = I x.1 / p ^ x.2 % p := by
  obtain ⟨i, r⟩ := x
  rw [dig, cnt_apply, count_word, count_digitWord, if_pos (Nat.zero_le _), Nat.sub_zero,
    getD_digits p hp.out.two_le]

lemma dig_lt (I : ι →₀ ℕ) (x : ι × ℕ) : dig p I x < p := by
  rw [dig_apply]; exact Nat.mod_lt _ hp.out.pos

/-- An exponent vector with all exponents below `p` is the digit vector of its multi-index. -/
lemma dig_idxM {m : ι × ℕ →₀ ℕ} (hm : ∀ x, m x < p) : dig p (idxM p m) = m := by
  classical
  let w : List (ι × ℕ) := ((Finsupp.toMultiset m).map toLex).sort (· ≤ ·) |>.map ofLex
  have hw : cnt w = m := by
    refine Finsupp.ext fun x => ?_
    rw [@cnt_apply _ instBEqOfDecidableEq _ w x, ← Multiset.coe_count, ← Multiset.map_coe,
      Multiset.sort_eq, Multiset.map_map]
    simp
  have hs : w.Pairwise lexLe := by
    rw [List.pairwise_map]
    exact Multiset.pairwise_sort _ (· ≤ ·)
  have h := word_idx hp.out.one_lt hs fun x => by rw [← cnt_apply, hw]; exact hm x
  rw [← hw, idxM_cnt, dig, h]

/-- If `C(I + J, I)` is not divisible by `p`, the digits of `I + J` are the sums of the digits. -/
lemma dig_add {I J : ι →₀ ℕ} (h : ¬ p ∣ ∏ i, (I i + J i).choose (I i)) :
    dig p (I + J) = dig p I + dig p J := by
  ext x
  rw [Finsupp.add_apply, dig_apply, dig_apply, dig_apply, Finsupp.add_apply]
  exact Nat.digit_add_of_not_dvd_choose
    (fun hd => h (hd.trans (Finset.dvd_prod_of_mem _ (Finset.mem_univ x.1)))) x.2

end Digits

/-! ### `C_x` is commutative, with basis `δ^I_<` -/

section Model

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  (G : FormalGroupLaw R ι) (p : ℕ) [Fact p.Prime] [CharP R p]

/-- The quotient map `q : TX → C_x`. -/
abbrev qC : MA (ι × ℕ) R →ₐ[R] Cx G p := RingQuot.mkAlgHom R (CRel G p)

/-- The letter `δ_{x_i^{p^r}}` in `C_x`. -/
def cgen (x : ι × ℕ) : Cx G p := qC G p (ofW [x])

lemma qC_ofW (w : List (ι × ℕ)) : qC G p (ofW w) = (w.map (cgen G p)).prod := by
  induction w with
  | nil => rw [ofW_nil, map_one]; rfl
  | cons x w ih =>
    rw [show x :: w = [x] ++ w from rfl, ofW_append, map_mul, ih, List.map_append, List.prod_append]
    simp [cgen]

lemma cgen_comm (x y : ι × ℕ) : cgen G p x * cgen G p y = cgen G p y * cgen G p x := by
  have := RingQuot.mkAlgHom_rel R (CRel.comm (G := G) (p := p) x y)
  rwa [show ([x, y] : List (ι × ℕ)) = [x] ++ [y] from rfl,
    show ([y, x] : List (ι × ℕ)) = [y] ++ [x] from rfl, ofW_append, ofW_append, map_mul,
    map_mul] at this

lemma cx_mul_comm (a b : Cx G p) : a * b = b * a := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R _ a
  obtain ⟨b, rfl⟩ := RingQuot.mkAlgHom_surjective R _ b
  have hw : ∀ v w : FreeMonoid (ι × ℕ), Commute (qC G p (MonoidAlgebra.single v 1))
      (qC G p (MonoidAlgebra.single w 1)) := by
    intro v w
    change Commute (qC G p (ofW v.toList)) (qC G p (ofW w.toList))
    rw [qC_ofW, qC_ofW]
    refine Commute.list_prod_left _ _ fun x hx => Commute.list_prod_right _ _ fun y hy => ?_
    obtain ⟨x, -, rfl⟩ := List.mem_map.mp hx
    obtain ⟨y, -, rfl⟩ := List.mem_map.mp hy
    exact cgen_comm G p x y
  change Commute (qC G p a) (qC G p b)
  induction a using MonoidAlgebra.induction_linear with
  | zero => rw [map_zero]; exact Commute.zero_left _
  | add a a' h h' => rw [map_add]; exact h.add_left h'
  | single v r =>
    induction b using MonoidAlgebra.induction_linear with
    | zero => rw [map_zero]; exact Commute.zero_right _
    | add b b' h h' => rw [map_add]; exact h.add_right h'
    | single w s =>
      rw [← mul_one r, ← mul_one s, ← smul_eq_mul, ← smul_eq_mul, ← MonoidAlgebra.smul_single,
        ← MonoidAlgebra.smul_single, map_smul, map_smul]
      exact ((hw v w).smul_left r).smul_right s

instance : CommRing (Cx G p) :=
  { (inferInstance : Ring (Cx G p)) with mul_comm := cx_mul_comm G p }

/-- The map `R[X] → C_x` from the polynomial ring on the letters. -/
def psi : MvPolynomial (ι × ℕ) R →ₐ[R] Cx G p := MvPolynomial.aeval (cgen G p)

/-- The monomial with exponents `m` in the letters, as an element of `C_x`. -/
def cmon (m : ι × ℕ →₀ ℕ) : Cx G p := psi G p (MvPolynomial.monomial m 1)

lemma cmon_add (m n : ι × ℕ →₀ ℕ) : cmon G p (m + n) = cmon G p m * cmon G p n := by
  rw [cmon, cmon, cmon, ← map_mul, MvPolynomial.monomial_mul, one_mul]

lemma cmon_single (x : ι × ℕ) : cmon G p (Finsupp.single x 1) = cgen G p x := by
  rw [cmon, psi]; exact MvPolynomial.aeval_X _ x

lemma cmon_zero : cmon G p 0 = 1 := map_one (psi G p)

lemma qC_ofW_eq_cmon (w : List (ι × ℕ)) : qC G p (ofW w) = cmon G p (cnt w) := by
  rw [qC_ofW]
  induction w with
  | nil => rw [cnt_nil, cmon_zero]; rfl
  | cons x w ih => rw [List.map_cons, List.prod_cons, ih, cnt_cons, cmon_add, cmon_single]

variable [Nonempty ι] [Nontrivial R] {G} {G' : FormalGroupLaw R ι}
  (hgeo : DistCommutativeModel.IsOneGeometric G G') (hc : ∀ μ ν : Dist R ι, conv G' μ ν = conv G' ν μ)

/-- The isomorphism `C_x ≅ Dist(∏ H_i)` of Proposition 6.2.2. -/
def cxEquivDist : Cx G p ≃ₐ[R] DistConvAlg G' :=
  letI := Classical.decEq R
  (cxEquivPres p hgeo hc).trans <| (presData G' p).presentedAlgEquiv (gen G' p) (presData_hpow G' p)
    (fun η ζ _ => presData_hcomm G' p η ζ) (nfBasis G' p) (nfBasis_apply G' p)

lemma cxEquivDist_qC (z : MA (ι × ℕ) R) :
    cxEquivDist p hgeo hc (qC G p z) = DistPresentationData.evalMA R (gen G' p) z := by
  have h : cxEquivPres p hgeo hc (qC G p z) = RingQuot.mkAlgHom R (presData G' p).PresRel z :=
    RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _
  rw [cxEquivDist, AlgEquiv.trans_apply, h]
  exact DistPresentationData.evalQuot_mk (presData G' p) (gen G' p) _ _ z

/-- The basis `δ^I_<` of `C_x`. -/
def cxBasis : Module.Basis (ι →₀ ℕ) R (Cx G p) :=
  Module.Basis.map (M := DistConvAlg G') (mbasis G' p) (cxEquivDist p hgeo hc).symm.toLinearEquiv

lemma cxEquivDist_basis (I : ι →₀ ℕ) :
    cxEquivDist p hgeo hc (cxBasis p hgeo hc I) = ofDist G' (mbasis G' p I) := by
  rw [cxBasis, Module.Basis.map_apply]
  exact (cxEquivDist p hgeo hc).apply_symm_apply _

/-- `δ^I_<` is the class of the word of `I`. -/
lemma cxBasis_eq_qC (I : ι →₀ ℕ) : cxBasis p hgeo hc I = qC G p (ofW (word p I)) := by
  apply (cxEquivDist p hgeo hc).injective
  rw [cxEquivDist_basis, cxEquivDist_qC, evalMA_word, mbasis_apply]

/-- `δ^I_<` is the monomial in the letters whose exponents are the digits of `I`. -/
lemma cxBasis_eq_cmon (I : ι →₀ ℕ) : cxBasis p hgeo hc I = cmon G p (dig p I) := by
  rw [cxBasis_eq_qC, qC_ofW_eq_cmon, dig]

lemma cmon_eq_basis {m : ι × ℕ →₀ ℕ} (hm : ∀ x, m x < p) :
    cmon G p m = cxBasis p hgeo hc (idxM p m) := by
  rw [cxBasis_eq_cmon, dig_idxM p hm]

/-! ### The filtration of `C_x` -/

/-- The filtration of `C_x`: `F_n` is spanned by the `δ^I_<` of total degree at most `n`. -/
def cxFilt (n : ℤ) : Submodule R (Cx G p) :=
  Submodule.span R (cxBasis p hgeo hc '' {I | (I.degree : ℤ) ≤ n})

lemma basis_mem_cxFilt {I : ι →₀ ℕ} {n : ℤ} (h : (I.degree : ℤ) ≤ n) :
    cxBasis p hgeo hc I ∈ cxFilt p hgeo hc n := Submodule.subset_span ⟨I, h, rfl⟩

/-- The filtration of `C_x` corresponds to the filtration of `Dist(∏ H_i)` by degree. -/
lemma mem_cxFilt_iff (n : ℕ) (a : Cx G p) :
    a ∈ cxFilt p hgeo hc n ↔ toDist G' (cxEquivDist p hgeo hc a) ∈ filt (R := R) n := by
  have hspan : filt (R := R) (ι := ι) n = Submodule.span R (mbasis G' p '' {J | J.degree ≤ n}) := by
    refine le_antisymm ?_ (Submodule.span_le.mpr ?_)
    · rw [← filtLt_succ]
      refine (filtLt_le_span G' p (n + 1)).trans (Submodule.span_mono (Set.image_mono ?_))
      exact fun J hJ => Nat.lt_succ_iff.mp hJ
    · rintro _ ⟨J, hJ, rfl⟩
      exact filt_mono hJ (mbasis_hasLead p G' J).mem_filt
  let e : Cx G p ≃ₗ[R] Dist R ι := (cxEquivDist p hgeo hc).toLinearEquiv
  have hmap : (cxFilt p hgeo hc n).map e.toLinearMap = filt n := by
    rw [cxFilt, Submodule.map_span, hspan, ← Set.image_comp]
    congr 1
    ext x
    simp only [Set.mem_image, Set.mem_setOf_eq, Function.comp_apply, Nat.cast_le]
    refine exists_congr fun I => and_congr_right fun _ => ?_
    rw [show e.toLinearMap (cxBasis p hgeo hc I) = mbasis G' p I from
      cxEquivDist_basis p hgeo hc I]
  change _ ↔ e a ∈ _
  rw [← hmap, Submodule.mem_map_equiv, e.symm_apply_apply]

lemma mul_mem_cxFilt {m n : ℕ} {a b : Cx G p} (ha : a ∈ cxFilt p hgeo hc m)
    (hb : b ∈ cxFilt p hgeo hc n) : a * b ∈ cxFilt p hgeo hc ((m + n : ℕ) : ℤ) := by
  rw [mem_cxFilt_iff] at ha hb ⊢
  rw [map_mul]
  exact conv_mem_filt G' ha hb

/-- A monomial in the letters lies in the filtration of its weight. -/
lemma cmon_mem_cxFilt (m : ι × ℕ →₀ ℕ) :
    cmon G p m ∈ cxFilt p hgeo hc ((idxM p m).degree : ℤ) := by
  induction m using Finsupp.induction_linear with
  | zero =>
    rw [cmon_eq_basis p hgeo hc fun x => (Fact.out : p.Prime).pos]
    exact basis_mem_cxFilt p hgeo hc le_rfl
  | add m n hm hn =>
    rw [cmon_add, map_add, map_add]
    exact mul_mem_cxFilt p hgeo hc hm hn
  | single x n =>
    induction n with
    | zero =>
      rw [Finsupp.single_zero, cmon_eq_basis p hgeo hc fun x => (Fact.out : p.Prime).pos]
      exact basis_mem_cxFilt p hgeo hc le_rfl
    | succ n ih =>
      rw [Finsupp.single_add, cmon_add, map_add, map_add]
      refine mul_mem_cxFilt p hgeo hc ih ?_
      rw [cmon_eq_basis p hgeo hc fun y => ?_]
      · exact basis_mem_cxFilt p hgeo hc le_rfl
      · classical
        rw [Finsupp.single_apply]
        split_ifs
        · exact (Fact.out : p.Prime).one_lt
        · exact (Fact.out : p.Prime).pos

/-! ### The expansion `ι_< : C_x → TX` and the lift to the polynomial ring -/

/-- The `<`-expansion `ι_< : C_x → TX`, `δ^I_< ↦` the word of `I`. -/
def iotaLt : Cx G p →ₗ[R] MA (ι × ℕ) R :=
  (cxBasis p hgeo hc).constr R fun I => ofW (word p I)

lemma iotaLt_basis (I : ι →₀ ℕ) : iotaLt p hgeo hc (cxBasis p hgeo hc I) = ofW (word p I) :=
  Module.Basis.constr_basis _ _ _ _

/-- The class in `C_x` of the lift of a distribution of `G`, in the basis `δ^I_<`. -/
lemma qC_toMA (μ : Dist R ι) :
    qC G p (toMA G p μ) = ((mbasis G p).repr μ).sum fun J c => c • cxBasis p hgeo hc J := by
  rw [DistPresentationFull.toMA, map_finsuppSum]
  exact Finsupp.sum_congr fun J _ => by rw [map_smul, cxBasis_eq_qC]

/-- `ι_<` recovers the `<`-expansion of a distribution from its class in `C_x`. -/
lemma iotaLt_qC_toMA (μ : Dist R ι) : iotaLt p hgeo hc (qC G p (toMA G p μ)) = toMA G p μ := by
  rw [qC_toMA p hgeo hc, map_finsuppSum, DistPresentationFull.toMA]
  exact Finsupp.sum_congr fun J _ => by rw [map_smul, iotaLt_basis]

/-- The lift `C_x → R[X]`, `δ^I_< ↦` the monomial with the digits of `I` as exponents. -/
def liftPoly : Cx G p →ₗ[R] MvPolynomial (ι × ℕ) R :=
  (cxBasis p hgeo hc).constr R fun I => MvPolynomial.monomial (dig p I) 1

lemma liftPoly_basis (I : ι →₀ ℕ) :
    liftPoly p hgeo hc (cxBasis p hgeo hc I) = MvPolynomial.monomial (dig p I) 1 :=
  Module.Basis.constr_basis _ _ _ _

lemma psi_liftPoly (a : Cx G p) : psi G p (liftPoly p hgeo hc a) = a := by
  have : (psi G p).toLinearMap ∘ₗ liftPoly p hgeo hc = LinearMap.id :=
    (cxBasis p hgeo hc).ext fun I => by
      rw [LinearMap.comp_apply, liftPoly_basis, LinearMap.id_apply, cxBasis_eq_cmon]; rfl
  exact congrArg (fun f => f a) this

lemma single_lt_prime (x y : ι × ℕ) : Finsupp.single x 1 y < p := by
  classical
  rw [Finsupp.single_apply]
  split_ifs
  · exact (Fact.out : p.Prime).one_lt
  · exact (Fact.out : p.Prime).pos

lemma liftPoly_cgen (x : ι × ℕ) : liftPoly p hgeo hc (cgen G p x) = MvPolynomial.X x := by
  rw [← cmon_single, cmon_eq_basis p hgeo hc (single_lt_prime p x), liftPoly_basis,
    dig_idxM p (single_lt_prime p x)]
  rfl

/-! ### The skew bracket `π_<` -/

variable (G) in
/-- `π_<(η, ζ) ∈ C_x` on letters: the class of the commutator `η ζ − ζ η` of `Dist(G)` when
`η > ζ`, and `0` when `η ≤ ζ`. -/
def piGenC (η ζ : ι × ℕ) : Cx G p :=
  if toLex ζ < toLex η then qC G p ((presData G p).πtilde η ζ) else 0

/-- The bi-derivation of `R[X]` that lifts `π_<`. -/
abbrev liftBider : MvPolynomial (ι × ℕ) R →ₗ[R] MvPolynomial (ι × ℕ) R →ₗ[R]
    MvPolynomial (ι × ℕ) R :=
  PoissonAlgebra.polyBider fun η ζ => liftPoly p hgeo hc (piGenC G p η ζ)

/-- **The skew bracket `π_<`** of Proposition 6.2.5, as an `R`-bilinear map on `C_x`. -/
def piLt : Cx G p →ₗ[R] Cx G p →ₗ[R] Cx G p :=
  ((liftBider p hgeo hc).compl₁₂ (liftPoly p hgeo hc) (liftPoly p hgeo hc)).compr₂
    (psi G p).toLinearMap

lemma piLt_apply (a b : Cx G p) : piLt p hgeo hc a b =
    psi G p (liftBider p hgeo hc (liftPoly p hgeo hc a) (liftPoly p hgeo hc b)) := rfl

/-- `π_<` on two letters. -/
lemma piLt_cgen (η ζ : ι × ℕ) : piLt p hgeo hc (cgen G p η) (cgen G p ζ) = piGenC G p η ζ := by
  rw [piLt_apply, liftPoly_cgen, liftPoly_cgen, PoissonAlgebra.polyBider_X_X, psi_liftPoly]

/-- `π_<` on two basis elements, in the letters. -/
lemma piLt_basis_cmon (I J : ι →₀ ℕ) :
    piLt p hgeo hc (cxBasis p hgeo hc I) (cxBasis p hgeo hc J) =
      (dig p J).sum fun ζ j => (dig p I).sum fun η i => ((i * j : ℕ) : R) •
        (cmon G p (dig p I - Finsupp.single η 1) * cmon G p (dig p J - Finsupp.single ζ 1) *
          piGenC G p η ζ) := by
  rw [piLt_apply, liftPoly_basis, liftPoly_basis, PoissonAlgebra.polyBider_monomial,
    map_finsuppSum]
  refine Finsupp.sum_congr fun ζ _ => ?_
  rw [map_finsuppSum]
  refine Finsupp.sum_congr fun η _ => ?_
  rw [map_smul, map_mul, map_mul, psi_liftPoly]
  rfl

/-- Lowering the digit `I_i^r` by one: `δ^{I − p^r ε_i}` in the letters. -/
lemma cmon_dig_sub (I : ι →₀ ℕ) {η : ι × ℕ} (hη : dig p I η ≠ 0) :
    cmon G p (dig p I - Finsupp.single η 1) =
      cxBasis p hgeo hc (I - Finsupp.single η.1 (p ^ η.2)) := by
  rw [cmon_eq_basis p hgeo hc fun x => lt_of_le_of_lt (Nat.sub_le _ _) (dig_lt p I x)]
  congr 1
  have h : dig p I - Finsupp.single η 1 + Finsupp.single η 1 = dig p I :=
    tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr (Nat.one_le_iff_ne_zero.mpr hη))
  have h2 := congrArg (idxM p) h
  rw [map_add, idxM_dig, idxM_single, one_mul] at h2
  exact eq_tsub_of_add_eq h2

/-- **The defining formula of Proposition 6.2.5**, with erratum E6.12:
`π_<(δ^I, δ^J) = Σ_{(i,r) > (j,s)} I_i^r J_j^s δ^{I − p^r ε_i} δ^{J − p^s ε_j} π_<(η_{i,r}, η_{j,s})`
(`piGenC` is `0` unless `(i, r) > (j, s)`). -/
theorem piLt_basis (I J : ι →₀ ℕ) :
    piLt p hgeo hc (cxBasis p hgeo hc I) (cxBasis p hgeo hc J) =
      ∑ ζ ∈ (dig p J).support, ∑ η ∈ (dig p I).support, ((dig p I η * dig p J ζ : ℕ) : R) •
        (cxBasis p hgeo hc (I - Finsupp.single η.1 (p ^ η.2)) *
          cxBasis p hgeo hc (J - Finsupp.single ζ.1 (p ^ ζ.2)) * piGenC G p η ζ) := by
  rw [piLt_basis_cmon]
  refine Finset.sum_congr rfl fun ζ hζ => Finset.sum_congr rfl fun η hη => ?_
  beta_reduce
  rw [cmon_dig_sub p hgeo hc I (Finsupp.mem_support_iff.mp hη),
    cmon_dig_sub p hgeo hc J (Finsupp.mem_support_iff.mp hζ)]

/-! ### Proposition 6.2.5 -/

/-- `π_<(η, ζ)` lies in filtration `wt η + wt ζ − 1`. -/
lemma piGenC_mem_cxFilt (η ζ : ι × ℕ) :
    piGenC G p η ζ ∈ cxFilt p hgeo hc ((p : ℤ) ^ η.2 + (p : ℤ) ^ ζ.2 - 1) := by
  rw [piGenC]
  split_ifs with h
  · change qC G p (DistPresentationFull.toMA G p _) ∈ _
    rw [qC_toMA p hgeo hc]
    refine Submodule.finsuppSum_mem _ _ _ _ fun J hJ => Submodule.smul_mem _ _ ?_
    refine basis_mem_cxFilt p hgeo hc ?_
    have hlt : J.degree < p ^ η.2 + p ^ ζ.2 :=
      (mbasis G p).repr_support_subset_of_mem_span _
        (filtLt_le_span G p _ (commutator_mem_filtLt G p η ζ)) (Finsupp.mem_support_iff.mpr hJ)
    have : (J.degree : ℤ) < (p : ℤ) ^ η.2 + (p : ℤ) ^ ζ.2 := by exact_mod_cast hlt
    omega
  · exact zero_mem _

lemma idxM_sub_degree {m : ι × ℕ →₀ ℕ} {η : ι × ℕ} (hη : m η ≠ 0) :
    (idxM p (m - Finsupp.single η 1)).degree + p ^ η.2 = (idxM p m).degree := by
  have h : m - Finsupp.single η 1 + Finsupp.single η 1 = m :=
    tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr (Nat.one_le_iff_ne_zero.mpr hη))
  conv_rhs => rw [← h, map_add, map_add, idxM_single, one_mul, Finsupp.degree_single]

/-- `π_<` is filtered. -/
theorem piLt_isFiltered : IsFiltered (cxFilt p hgeo hc) (piLt p hgeo hc) := by
  intro m n a b ha hb
  rw [cxFilt] at ha hb
  induction ha using Submodule.span_induction with
  | zero => rw [map_zero, LinearMap.zero_apply]; exact zero_mem _
  | add a a' _ _ h h' => rw [map_add, LinearMap.add_apply]; exact add_mem h h'
  | smul r a _ h => rw [map_smul, LinearMap.smul_apply]; exact Submodule.smul_mem _ _ h
  | mem a ha =>
    obtain ⟨I, hI, rfl⟩ := ha
    induction hb using Submodule.span_induction with
    | zero => rw [map_zero]; exact zero_mem _
    | add b b' _ _ h h' => rw [map_add]; exact add_mem h h'
    | smul r b _ h => rw [map_smul]; exact Submodule.smul_mem _ _ h
    | mem b hb =>
      obtain ⟨J, hJ, rfl⟩ := hb
      rw [piLt_basis_cmon]
      refine Submodule.finsuppSum_mem _ _ _ _ fun ζ hζ =>
        Submodule.finsuppSum_mem _ _ _ _ fun η hη => Submodule.smul_mem _ _ ?_
      have h1 := idxM_sub_degree p hη
      have h2 := idxM_sub_degree p hζ
      rw [idxM_dig] at h1 h2
      have hpos : 0 < p ^ η.2 := pow_pos (Fact.out : p.Prime).pos _
      have hπ : piGenC G p η ζ ∈ cxFilt p hgeo hc ((p ^ η.2 + p ^ ζ.2 - 1 : ℕ) : ℤ) := by
        convert piGenC_mem_cxFilt p hgeo hc η ζ using 1
        push_cast [Nat.cast_sub (show 1 ≤ p ^ η.2 + p ^ ζ.2 by omega)]
        ring
      have hmem := mul_mem_cxFilt p hgeo hc (mul_mem_cxFilt p hgeo hc
        (cmon_mem_cxFilt p hgeo hc (dig p I - Finsupp.single η 1))
        (cmon_mem_cxFilt p hgeo hc (dig p J - Finsupp.single ζ 1))) hπ
      refine Submodule.span_mono (Set.image_mono fun K hK => ?_) hmem
      simp only [Set.mem_setOf_eq] at hI hJ hK ⊢
      omega

include hgeo hc in
/-- `π_<` vanishes on two letters of the same axis. -/
theorem piGenC_same_axis {η ζ : ι × ℕ} (h : η.1 = ζ.1) : piGenC G p η ζ = 0 := by
  rw [piGenC]
  split_ifs
  · change qC G p (DistPresentationFull.toMA G p (gen G p η * gen G p ζ - gen G p ζ * gen G p η)) = 0
    have hη := single_mem_axisIdx η.1 (p ^ η.2)
    have hζ : Finsupp.single ζ.1 (p ^ ζ.2) ∈ axisIdx η.1 := h ▸ single_mem_axisIdx ζ.1 (p ^ ζ.2)
    have : gen G p η * gen G p ζ = gen G p ζ * gen G p η :=
      (conv_single_single_eq hgeo hη hζ).trans
        ((hc _ _).trans (conv_single_single_eq hgeo hζ hη).symm)
    rw [this, sub_self]
    exact (congrArg _ (toMA_zero (G' := G) p)).trans (map_zero _)
  · rfl

variable (G) in
/-- The sub-algebra `C_{x_i}` of `C_x`, generated by the letters of the axis `i`. -/
def axisAlg (i : ι) : Subalgebra R (Cx G p) :=
  Algebra.adjoin R (Set.range fun r : ℕ => cgen G p (i, r))

lemma cxEquivDist_cgen (x : ι × ℕ) : cxEquivDist p hgeo hc (cgen G p x) = gen G' p x := by
  rw [cgen, cxEquivDist_qC, evalMA_ofW]; simp

/-- `C_{x_i}` is spanned by the `δ^I_<` with `I` supported on the axis `i`. -/
lemma axisAlg_le_span (i : ι) {a : Cx G p} (ha : a ∈ axisAlg G p i) :
    a ∈ Submodule.span R (cxBasis p hgeo hc '' axisIdx i) := by
  have hmem : toDist G' (cxEquivDist p hgeo hc a) ∈ axisSub (R := R) i := by
    rw [axisAlg] at ha
    induction ha using Algebra.adjoin_induction with
    | mem a ha =>
      obtain ⟨r, rfl⟩ := ha
      rw [cxEquivDist_cgen]
      exact single_mem_axisSub (single_mem_axisIdx i _)
    | algebraMap r =>
      rw [Algebra.algebraMap_eq_smul_one, map_smul, map_one]
      exact Submodule.smul_mem _ r (one_mem_axisSub i)
    | add a b _ _ ha hb => rw [map_add]; exact add_mem ha hb
    | mul a b _ _ ha hb => rw [map_mul]; exact (conv_eq_and_mem hgeo ha hb).2
  have hspan := supported_le_span_image (mbasis_hasLead p G') (isUnit_pFactorialMulti (p := p))
    (fun I hI => by rw [mbasis_apply]; exact (mulBasis_eq hgeo p hI coords).2) hmem
  let e : Dist R ι →ₗ[R] Cx G p := (cxEquivDist p hgeo hc).symm.toLinearEquiv.toLinearMap
  have h := Submodule.mem_map_of_mem (f := e) hspan
  rw [Submodule.map_span, ← Set.image_comp] at h
  have h1 : e (toDist G' (cxEquivDist p hgeo hc a)) = a :=
    (cxEquivDist p hgeo hc).symm_apply_apply a
  rwa [h1] at h

lemma dig_support_axis {i : ι} {I : ι →₀ ℕ} (hI : I ∈ axisIdx i) {η : ι × ℕ}
    (hη : dig p I η ≠ 0) : η.1 = i := by
  by_contra h
  exact hη (by rw [dig_apply, hI η.1 h, Nat.zero_div, Nat.zero_mod])

/-- `π_<` has internal symmetry with respect to the `C_{x_i}`. -/
theorem piLt_hasInternalSymmetry : HasInternalSymmetry (axisAlg G p) (piLt p hgeo hc) := by
  intro i a ha b hb
  replace ha := axisAlg_le_span p hgeo hc i ha
  replace hb := axisAlg_le_span p hgeo hc i hb
  induction ha using Submodule.span_induction with
  | zero => rw [map_zero, LinearMap.zero_apply]
  | add a a' _ _ h h' => rw [map_add, LinearMap.add_apply, h, h', add_zero]
  | smul r a _ h => rw [map_smul, LinearMap.smul_apply, h, smul_zero]
  | mem a ha =>
    obtain ⟨I, hI, rfl⟩ := ha
    induction hb using Submodule.span_induction with
    | zero => rw [map_zero]
    | add b b' _ _ h h' => rw [map_add, h, h', add_zero]
    | smul r b _ h => rw [map_smul, h, smul_zero]
    | mem b hb =>
      obtain ⟨J, hJ, rfl⟩ := hb
      rw [piLt_basis_cmon]
      refine Finset.sum_eq_zero fun ζ hζ => Finset.sum_eq_zero fun η hη => ?_
      beta_reduce
      rw [piGenC_same_axis p hgeo hc ((dig_support_axis p hI (Finsupp.mem_support_iff.mp hη)).trans
        (dig_support_axis p hJ (Finsupp.mem_support_iff.mp hζ)).symm), mul_zero, smul_zero]

/-- **Definition 6.2.4.1**, for a bilinear map `⋆₁` on `C_x`. (a) The relations
`η^p = R_<(η)` and `η ζ − ζ η = ι_<(⋆₁(η, ζ))`, `η > ζ`, form a Gröbner–Shirshov basis of the
ideal they generate in `TX`, for the order by weight and then lexicographic. (b) The bi-derivation
law (6.2.4.1.1) holds whenever `C(I + J, I) ≠ 0` in `R`. -/
structure IsSkewPoisson (s : Cx G p →ₗ[R] Cx G p →ₗ[R] Cx G p) : Prop where
  groebner_shirshov : ∃ P : DistPresentationData (ι × ℕ) R (Lex (ι × ℕ)),
    P.p = p ∧ P.wt = (fun x => p ^ x.2) ∧ P.rank = toLex ∧
    (∀ η, P.Fpow η = iotaLt p hgeo hc (cgen G p η ^ p)) ∧
    (∀ η ζ, toLex ζ < toLex η → P.πtilde η ζ = iotaLt p hgeo hc (s (cgen G p η) (cgen G p ζ))) ∧
    IsGrobnerShirshovBasis (ι × ℕ) R P.ord P.sys
  biderivation : ∀ I J K : ι →₀ ℕ, ((∏ i, (I i + J i).choose (I i) : ℕ) : R) ≠ 0 →
    s (cxBasis p hgeo hc I * cxBasis p hgeo hc J) (cxBasis p hgeo hc K) =
      cxBasis p hgeo hc I * s (cxBasis p hgeo hc J) (cxBasis p hgeo hc K) +
        s (cxBasis p hgeo hc I) (cxBasis p hgeo hc K) * cxBasis p hgeo hc J

/-- When `C(I + J, I) ≠ 0` in `R`, no carry occurs, and `δ^I · δ^J = δ^{I + J}` in `C_x`. -/
lemma cxBasis_mul {I J : ι →₀ ℕ} (h : ((∏ i, (I i + J i).choose (I i) : ℕ) : R) ≠ 0) :
    cxBasis p hgeo hc I * cxBasis p hgeo hc J = cxBasis p hgeo hc (I + J) := by
  rw [cxBasis_eq_cmon, cxBasis_eq_cmon, cxBasis_eq_cmon,
    dig_add p fun hd => h ((CharP.cast_eq_zero_iff R p _).mpr hd), cmon_add]

lemma liftPoly_mul {I J : ι →₀ ℕ} (h : ((∏ i, (I i + J i).choose (I i) : ℕ) : R) ≠ 0) :
    liftPoly p hgeo hc (cxBasis p hgeo hc I * cxBasis p hgeo hc J) =
      liftPoly p hgeo hc (cxBasis p hgeo hc I) * liftPoly p hgeo hc (cxBasis p hgeo hc J) := by
  rw [cxBasis_mul p hgeo hc h, liftPoly_basis, liftPoly_basis, liftPoly_basis,
    dig_add p fun hd => h ((CharP.cast_eq_zero_iff R p _).mpr hd), MvPolynomial.monomial_mul,
    one_mul]

/-- The left-slot law of `π_<`, against any second argument. -/
theorem piLt_mul_left {I J : ι →₀ ℕ} (h : ((∏ i, (I i + J i).choose (I i) : ℕ) : R) ≠ 0)
    (b : Cx G p) :
    piLt p hgeo hc (cxBasis p hgeo hc I * cxBasis p hgeo hc J) b =
      cxBasis p hgeo hc I * piLt p hgeo hc (cxBasis p hgeo hc J) b +
        piLt p hgeo hc (cxBasis p hgeo hc I) b * cxBasis p hgeo hc J := by
  rw [piLt_apply, liftPoly_mul p hgeo hc h, PoissonAlgebra.polyBider_mul_left, map_add, map_mul,
    map_mul, psi_liftPoly, psi_liftPoly]
  rfl

/-- The right-slot law of `π_<`, which is the one the thesis's computation proves (E6.13). -/
theorem piLt_mul_right {I J : ι →₀ ℕ} (h : ((∏ i, (I i + J i).choose (I i) : ℕ) : R) ≠ 0)
    (a : Cx G p) :
    piLt p hgeo hc a (cxBasis p hgeo hc I * cxBasis p hgeo hc J) =
      cxBasis p hgeo hc I * piLt p hgeo hc a (cxBasis p hgeo hc J) +
        piLt p hgeo hc a (cxBasis p hgeo hc I) * cxBasis p hgeo hc J := by
  rw [piLt_apply, liftPoly_mul p hgeo hc h, PoissonAlgebra.polyBider_mul_right, map_add, map_mul,
    map_mul, psi_liftPoly, psi_liftPoly]
  rfl

/-- `π_<` is skew Poisson. -/
theorem piLt_isSkewPoisson : IsSkewPoisson p hgeo hc (piLt p hgeo hc) where
  groebner_shirshov := by
    classical
    refine ⟨presData G p, rfl, rfl, rfl, fun η => ?_, fun η ζ h => ?_, (dist_presentation G p).2.1⟩
    · have h1 : cgen G p η ^ p = qC G p (DistPresentationFull.toMA G p (gen G p η ^ p)) := by
        rw [← RingQuot.mkAlgHom_rel R (CRel.pow (G := G) (p := p) η), qC_ofW, List.map_replicate,
          List.prod_replicate]
      rw [h1, iotaLt_qC_toMA]
      rfl
    · rw [piLt_cgen, piGenC, if_pos h]
      exact (iotaLt_qC_toMA p hgeo hc _).symm
  biderivation _ _ K h := piLt_mul_left p hgeo hc h (cxBasis p hgeo hc K)

/-- **Proposition 6.2.5.** For a formal group law `G` in 1-geometric coordinates with commutative
one-parameter subgroups `H_i`, over a commutative ring of characteristic `p`, the bilinear map
`π_<` on `C_x` (given on the basis `δ^I_<` by `piLt_basis`)

1. vanishes on pairs of letters of one axis;
2. is skewed for the ordered letters, filtered, strictly non-commutative with respect to the
   letters (Def. 6.2.4.2), and has internal symmetry with respect to the sub-algebras `C_{x_i}`;
3. is skew Poisson (Def. 6.2.4.1). -/
theorem skew_poisson_from_group :
    (∀ i r s, piLt p hgeo hc (cgen G p (i, r)) (cgen G p (i, s)) = 0) ∧
    (IsSkewed (fun x : Lex (ι × ℕ) => cgen G p (ofLex x)) (piLt p hgeo hc) ∧
      IsFiltered (cxFilt p hgeo hc) (piLt p hgeo hc) ∧
      IsStrictlyNoncommutative' (Set.range (cgen G p)) (piLt p hgeo hc) ∧
      HasInternalSymmetry (axisAlg G p) (piLt p hgeo hc)) ∧
    IsSkewPoisson p hgeo hc (piLt p hgeo hc) := by
  refine ⟨fun i r s => by rw [piLt_cgen]; exact piGenC_same_axis p hgeo hc rfl,
    ⟨fun x y hxy => ?_, piLt_isFiltered p hgeo hc, ?_, piLt_hasInternalSymmetry p hgeo hc⟩,
    piLt_isSkewPoisson p hgeo hc⟩
  · rw [piLt_cgen, piGenC]
    exact if_neg (not_lt_of_gt hxy)
  · rintro _ ⟨η, rfl⟩ _ ⟨ζ, rfl⟩ h
    rw [piLt_cgen, piLt_cgen] at h
    rw [piLt_cgen]
    by_cases hlt : toLex ζ < toLex η
    · rw [h, piGenC, if_neg (not_lt_of_gt hlt)]
    · rw [piGenC, if_neg hlt]

end Model

end

end Leitner2005.Thesis.DistSkewPoisson
