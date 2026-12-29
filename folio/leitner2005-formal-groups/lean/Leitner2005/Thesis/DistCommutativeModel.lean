import Leitner2005.Thesis.DistPresentationFull
import Leitner2005.Thesis.DistProduct

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Proposition 6.2.2: the commutative model `C_x`

Let `G` be a formal group law in the coordinates `ι` over a commutative ring `R` of
characteristic `p`, and suppose the coordinate system is **1-geometric** (`IsOneGeometric`):
each coordinate axis is a one-parameter subgroup `H_i ↪ G`. In coordinates this says that on
the variables `X_i, Y_i` of axis `i` the law `G` agrees with the product law
`G' = H_1 × ⋯ × H_n`: the restriction of `G_j` to axis `i` is `H_i` for `j = i` and `0` for
`j ≠ i` (`resAxis`).

Write `R_<(η)` for the expansion of `η^p` in the multiplicative basis of Proposition 5.1.3
(`toMA G p (gen G p η ^ p)`). The commutative model is

  `C_x = TX / (η^p − R_<(η), η ζ − ζ η)`     (`Cx`).

**Proposition 6.2.2** (`commutative_model`). If the `H_i` are commutative (so that
`Dist(G') = ⊗ Dist(H_i)` is commutative), then `C_x ≅ Dist(G')` as `R`-algebras, and hence
`C_x ≅ Dist(G)` as `R`-modules.

Proof. On the multi-indices supported on one axis the convolutions of `G` and `G'` agree,
because the coefficient of an axis monomial in `F^K` only sees the restriction of `F` to that
axis (`res`, a monoid map on power series). So `η^p` is the same distribution for `G` and
`G'`, and its multiplicative-basis coordinates are the same (they are supported on that axis,
`repr_supported`). Hence the relations of `C_x` are the relations of Proposition 5.2.2 for `G'`,
whose commutators vanish. Proposition 5.2.2 for `G'` gives `C_x ≅ Dist(G')`.

The hypothesis that the `H_i` are commutative holds over the field of the thesis (Lazard); it
is not used elsewhere.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.2.
-/

namespace Leitner2005.Thesis.DistCommutativeModel

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistMultBasis Leitner2005.Thesis.DistPresentationFull
  Leitner2005.DistPresentation UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond

noncomputable section

set_option linter.unusedSectionVars false

/-! ### Restriction of a power series to a set of variables -/

section Restrict

variable {R : Type*} [CommRing R] {σ : Type*}

/-- The exponent `D` involves only the variables in `V`. -/
def InV (V : Set σ) (D : σ →₀ ℕ) : Prop := ∀ x, x ∉ V → D x = 0

lemma inV_zero (V : Set σ) : InV V (0 : σ →₀ ℕ) := fun _ _ => rfl

lemma InV.of_add_left {V : Set σ} {a b : σ →₀ ℕ} (h : InV V (a + b)) : InV V a := fun x hx => by
  have := h x hx; rw [Finsupp.add_apply] at this; omega

lemma InV.of_add_right {V : Set σ} {a b : σ →₀ ℕ} (h : InV V (a + b)) : InV V b := fun x hx => by
  have := h x hx; rw [Finsupp.add_apply] at this; omega

lemma InV.add {V : Set σ} {a b : σ →₀ ℕ} (ha : InV V a) (hb : InV V b) : InV V (a + b) :=
  fun x hx => by rw [Finsupp.add_apply, ha x hx, hb x hx]

open Classical in
/-- The restriction of `P` to the variables in `V`: the other variables are set to `0`. -/
def resFun (V : Set σ) (P : MvPowerSeries σ R) : MvPowerSeries σ R :=
  fun D => if InV V D then coeff D P else 0

open Classical in
lemma coeff_resFun (V : Set σ) (P : MvPowerSeries σ R) (D : σ →₀ ℕ) :
    coeff D (resFun V P) = if InV V D then coeff D P else 0 := rfl

lemma coeff_resFun_of_inV {V : Set σ} (P : MvPowerSeries σ R) {D : σ →₀ ℕ} (hD : InV V D) :
    coeff D (resFun V P) = coeff D P := by
  classical
  rw [coeff_resFun, if_pos hD]

lemma resFun_one (V : Set σ) : resFun V (1 : MvPowerSeries σ R) = 1 := by
  classical
  ext D
  rw [coeff_resFun, coeff_one]
  by_cases h : D = 0
  · subst h; rw [if_pos (inV_zero V), if_pos rfl]
  · rw [if_neg h]; split_ifs <;> rfl

lemma resFun_mul (V : Set σ) (P Q : MvPowerSeries σ R) :
    resFun V (P * Q) = resFun V P * resFun V Q := by
  classical
  ext D
  rw [coeff_resFun, coeff_mul, coeff_mul]
  split_ifs with hD
  · refine Finset.sum_congr rfl fun ab hab => ?_
    rw [Finset.mem_antidiagonal] at hab
    rw [coeff_resFun_of_inV _ (hab ▸ hD).of_add_left, coeff_resFun_of_inV _ (hab ▸ hD).of_add_right]
  · refine (Finset.sum_eq_zero fun ab hab => ?_).symm
    rw [Finset.mem_antidiagonal] at hab
    rw [coeff_resFun, coeff_resFun]
    by_cases ha : InV V ab.1
    · by_cases hb : InV V ab.2
      · exact absurd (hab ▸ ha.add hb) hD
      · rw [if_neg hb, mul_zero]
    · rw [if_neg ha, zero_mul]

/-- Restriction to `V`, as a monoid map. -/
def res (V : Set σ) : MvPowerSeries σ R →* MvPowerSeries σ R where
  toFun := resFun V
  map_one' := resFun_one V
  map_mul' := resFun_mul V

lemma coeff_res_of_inV {V : Set σ} (P : MvPowerSeries σ R) {D : σ →₀ ℕ} (hD : InV V D) :
    coeff D (res V P) = coeff D P := coeff_resFun_of_inV P hD

end Restrict

/-! ### 1-geometric coordinates -/

section Geometric

variable {R : Type*} [CommRing R] {ι : Type*} [Finite ι]

/-- The variables `X_i, Y_i` of the coordinate axis `i`. -/
def axisVar (i : ι) : Set (Fin 2 × ι) := {x | x.2 = i}

/-- **1-geometric coordinates.** The coordinate axes are one-parameter subgroups `H_i ↪ G`:
on axis `i` the law `G` agrees with the product law `G' = ∏ H_i`. -/
structure IsOneGeometric (G G' : FormalGroupLaw R ι) : Prop where
  product : DistProduct.IsProductLaw G'
  resAxis : ∀ i j, res (axisVar i) (G.F j) = res (axisVar i) (G'.F j)

/-- Multi-indices supported on the axis `i`. -/
def axisIdx (i : ι) : Set (ι →₀ ℕ) := {K | ∀ j, j ≠ i → K j = 0}

lemma zero_mem_axisIdx (i : ι) : (0 : ι →₀ ℕ) ∈ axisIdx i := fun _ _ => rfl

lemma single_mem_axisIdx (i : ι) (n : ℕ) : Finsupp.single i n ∈ axisIdx i := fun j hj => by
  classical
  rw [Finsupp.single_apply, if_neg (Ne.symm hj)]

lemma inV_pairIdx {i : ι} {d e : ι →₀ ℕ} (hd : d ∈ axisIdx i) (he : e ∈ axisIdx i) :
    InV (axisVar i) (pairIdx d e) := by
  rintro ⟨b, k⟩ hk
  have hk' : k ≠ i := hk
  fin_cases b
  · exact (pairIdx_apply_zero d e k).trans (hd k hk')
  · exact (pairIdx_apply_one d e k).trans (he k hk')

variable {G G' : FormalGroupLaw R ι}

lemma res_powF (i : ι) (G : FormalGroupLaw R ι) (K : ι →₀ ℕ) :
    res (axisVar i) (powF G K) = K.prod fun j n => res (axisVar i) (G.F j) ^ n := by
  rw [powF, Finsupp.prod, map_prod, Finsupp.prod]
  simp only [map_pow]

lemma conv_single_single_eq (hgeo : IsOneGeometric G G') {i : ι} {d e : ι →₀ ℕ}
    (hd : d ∈ axisIdx i) (he : e ∈ axisIdx i) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) =
      conv G' (Finsupp.single d 1) (Finsupp.single e 1) := by
  ext K
  rw [conv_single_single_apply, conv_single_single_apply,
    ← coeff_res_of_inV _ (inV_pairIdx hd he), ← coeff_res_of_inV (powF G' K) (inV_pairIdx hd he),
    res_powF, res_powF]
  simp only [hgeo.resAxis]

/-- For a product law, the restriction of `F_j` to another axis is `0`. -/
lemma res_eq_zero_of_ne (hG' : DistProduct.IsProductLaw G') {i j : ι} (hij : j ≠ i) :
    res (axisVar i) (G'.F j) = 0 := by
  classical
  ext D
  rw [map_zero]
  change coeff D (resFun _ _) = _
  rw [coeff_resFun]
  split_ifs with hD
  · by_contra hne
    have hD0 : D = 0 := by
      ext ⟨b, k⟩
      by_cases hk : k = i
      · subst hk; exact hG' j D hne b k (Ne.symm hij)
      · exact hD (b, k) hk
    subst hD0
    exact hne (by rw [coeff_zero_eq_constantCoeff_apply]; exact G'.noConst j)
  · rfl

lemma conv_single_single_apply_eq_zero (hG' : DistProduct.IsProductLaw G') {i : ι}
    {d e K : ι →₀ ℕ} (hd : d ∈ axisIdx i) (he : e ∈ axisIdx i) (hK : K ∉ axisIdx i) :
    conv G' (Finsupp.single d 1) (Finsupp.single e 1) K = 0 := by
  classical
  simp only [axisIdx, Set.mem_setOf_eq, not_forall] at hK
  obtain ⟨j, hj, hKj⟩ := hK
  rw [conv_single_single_apply, ← coeff_res_of_inV _ (inV_pairIdx hd he), res_powF, Finsupp.prod,
    Finset.prod_eq_zero (Finsupp.mem_support_iff.mpr hKj) (by
      rw [res_eq_zero_of_ne hG' hj, zero_pow hKj]), map_zero]

/-- Distributions supported on the axis `i`. -/
def axisSub (i : ι) : Submodule R (Dist R ι) := Finsupp.supported R R (axisIdx i)

lemma single_mem_axisSub {i : ι} {d : ι →₀ ℕ} (hd : d ∈ axisIdx i) :
    Finsupp.single d (1 : R) ∈ axisSub i := by
  rw [axisSub, Finsupp.supported_eq_span_single]
  exact Submodule.subset_span ⟨d, hd, rfl⟩

lemma one_mem_axisSub (i : ι) : (one : Dist R ι) ∈ axisSub i :=
  single_mem_axisSub (zero_mem_axisIdx i)

/-- On the axis `i`, the convolutions of `G` and `G'` agree and stay on the axis. -/
lemma conv_eq_and_mem (hgeo : IsOneGeometric G G') {i : ι} {μ ν : Dist R ι}
    (hμ : μ ∈ axisSub i) (hν : ν ∈ axisSub i) :
    conv G μ ν = conv G' μ ν ∧ conv G' μ ν ∈ axisSub (R := R) i := by
  rw [axisSub, Finsupp.supported_eq_span_single] at hμ hν
  induction hμ using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨d, hd, rfl⟩ := hx
    induction hν using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨e, he, rfl⟩ := hy
      refine ⟨conv_single_single_eq hgeo hd he, ?_⟩
      rw [axisSub, Finsupp.mem_supported]
      intro K hK
      by_contra hn
      exact Finsupp.mem_support_iff.mp hK
        (conv_single_single_apply_eq_zero hgeo.product hd he hn)
    | zero => exact ⟨by rw [conv_zero_right, conv_zero_right], by
        rw [conv_zero_right]; exact zero_mem _⟩
    | add a b _ _ ha hb =>
      exact ⟨by rw [conv_add_right, conv_add_right, ha.1, hb.1], by
        rw [conv_add_right]; exact add_mem ha.2 hb.2⟩
    | smul c a _ ha =>
      exact ⟨by rw [conv_smul_right, conv_smul_right, ha.1], by
        rw [conv_smul_right]; exact Submodule.smul_mem _ _ ha.2⟩
  | zero => exact ⟨by rw [conv_zero_left, conv_zero_left], by
      rw [conv_zero_left]; exact zero_mem _⟩
  | add a b _ _ ha hb =>
    exact ⟨by rw [conv_add_left, conv_add_left, ha.1, hb.1], by
      rw [conv_add_left]; exact add_mem ha.2 hb.2⟩
  | smul c a _ ha =>
    exact ⟨by rw [conv_smul_left, conv_smul_left, ha.1], by
      rw [conv_smul_left]; exact Submodule.smul_mem _ _ ha.2⟩

end Geometric

/-! ### The multiplicative basis on an axis -/

section AxisBasis

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  {G G' : FormalGroupLaw R ι} (hgeo : IsOneGeometric G G') (p : ℕ)

include hgeo

lemma powDelta_eq {i : ι} {d : ι →₀ ℕ} (hd : d ∈ axisIdx i) (k : ℕ) :
    powDelta G d k = powDelta G' d k ∧ powDelta G' d k ∈ axisSub (R := R) i := by
  induction k with
  | zero => exact ⟨rfl, one_mem_axisSub i⟩
  | succ k ih =>
    have h := conv_eq_and_mem hgeo ih.2 (single_mem_axisSub (R := R) hd)
    refine ⟨?_, h.2⟩
    show conv G (powDelta G d k) _ = conv G' (powDelta G' d k) _
    rw [ih.1]; exact h.1

lemma digitProd_eq (i : ι) (r : ℕ) (l : List ℕ) :
    digitProd G p i r l = digitProd G' p i r l ∧ digitProd G' p i r l ∈ axisSub (R := R) i := by
  induction l generalizing r with
  | nil => exact ⟨rfl, one_mem_axisSub i⟩
  | cons a as ih =>
    have h1 := powDelta_eq hgeo (single_mem_axisIdx i (p ^ r)) a
    have h := conv_eq_and_mem hgeo h1.2 (ih (r + 1)).2
    refine ⟨?_, h.2⟩
    show conv G (powDelta G _ a) (digitProd G p i (r + 1) as) =
      conv G' (powDelta G' _ a) (digitProd G' p i (r + 1) as)
    rw [h1.1, (ih (r + 1)).1]; exact h.1

lemma mulBasis_eq {i : ι} {J : ι →₀ ℕ} (hJ : J ∈ axisIdx i) (xs : List ι) :
    mulBasis G p J xs = mulBasis G' p J xs ∧ mulBasis G' p J xs ∈ axisSub (R := R) i := by
  induction xs with
  | nil => exact ⟨rfl, one_mem_axisSub i⟩
  | cons j js ih =>
    have hd : digitProd G p j 0 (Nat.digits p (J j)) = digitProd G' p j 0 (Nat.digits p (J j)) ∧
        digitProd G' p j 0 (Nat.digits p (J j)) ∈ axisSub (R := R) i := by
      by_cases hj : j = i
      · subst hj; exact digitProd_eq hgeo p j 0 _
      · rw [hJ j hj, Nat.digits_zero]; exact ⟨rfl, one_mem_axisSub i⟩
    have h := conv_eq_and_mem hgeo hd.2 ih.2
    refine ⟨?_, h.2⟩
    show conv G (digitProd G p j 0 _) (mulBasis G p J js) =
      conv G' (digitProd G' p j 0 _) (mulBasis G' p J js)
    rw [hd.1, ih.1]; exact h.1

omit hgeo in
/-- A triangular family with unit diagonal, supported on `S` on the indices in `S`, spans the
distributions supported on `S`. -/
lemma supported_le_span_image {b : (ι →₀ ℕ) → Dist R ι} {u : (ι →₀ ℕ) → R}
    (hb : ∀ I, HasLead (b I) (u I) I) (hu : ∀ I, IsUnit (u I)) {S : Set (ι →₀ ℕ)}
    (hS : ∀ I ∈ S, b I ∈ Finsupp.supported R R S) :
    Finsupp.supported R R S ≤ Submodule.span R (b '' S) := by
  set T := Submodule.span R (b '' S)
  have hsingle : ∀ n, ∀ K ∈ S, K.degree = n → Finsupp.single K (1 : R) ∈ T := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro K hKS hK
      have hlow : ∀ μ ∈ Finsupp.supported R R S, μ ∈ filtLt (R := R) K.degree → μ ∈ T := by
        intro μ hμS hμ
        rw [filtLt, Finsupp.mem_supported] at hμ
        rw [Finsupp.mem_supported] at hμS
        rw [← Finsupp.sum_single μ]
        refine Submodule.finsuppSum_mem _ _ _ _ fun J hJ => ?_
        rw [← mul_one (μ J), ← smul_eq_mul, ← Finsupp.smul_single]
        exact Submodule.smul_mem _ _ (ih _ (hK ▸ (show J.degree < K.degree from hμ (Finsupp.mem_support_iff.mpr hJ))) J
          (hμS (Finsupp.mem_support_iff.mpr hJ)) rfl)
      have hu' : (u K) • Finsupp.single K (1 : R) ∈ T := by
        have : (u K) • Finsupp.single K (1 : R) =
            b K - (b K - u K • Finsupp.single K 1) := by abel
        rw [this]
        exact sub_mem (Submodule.subset_span ⟨K, hKS, rfl⟩)
          (hlow _ (sub_mem (hS K hKS) (Submodule.smul_mem _ _
            (Finsupp.single_mem_supported R _ hKS))) (hb K))
      obtain ⟨v, hv⟩ := hu K
      rw [← hv] at hu'
      have := Submodule.smul_mem T (↑v⁻¹ : R) hu'
      rwa [smul_smul, Units.inv_mul, one_smul] at this
  intro μ hμ
  rw [Finsupp.mem_supported] at hμ
  rw [← Finsupp.sum_single μ]
  refine Submodule.finsuppSum_mem _ _ _ _ fun K hK => ?_
  rw [← mul_one (μ K), ← smul_eq_mul, ← Finsupp.smul_single]
  exact Submodule.smul_mem _ _ (hsingle _ K (hμ (Finsupp.mem_support_iff.mpr hK)) rfl)

variable [Fact p.Prime] [CharP R p]

omit hgeo in
lemma mbasis_hasLead (G : FormalGroupLaw R ι) (I : ι →₀ ℕ) :
    HasLead (mbasis G p I) ((pFactorialMulti p I : ℕ) : R) I := by
  rw [mbasis_apply]; exact mulBasis_hasLead G (p := p) coords_nodup mem_coords I

/-- On the axis `i`, the multiplicative-basis coordinates of `G` and `G'` agree. -/
lemma repr_eq {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) :
    (mbasis G p).repr μ = (mbasis G' p).repr μ := by
  set c := (mbasis G' p).repr μ
  have hc : ↑c.support ⊆ axisIdx i :=
    (mbasis G' p).mem_span_image.mp
      (supported_le_span_image (mbasis_hasLead p G') (isUnit_pFactorialMulti (p := p))
        (fun I hI => by rw [mbasis_apply]; exact (mulBasis_eq hgeo p hI coords).2) hμ)
  have : Finsupp.linearCombination R (mbasis G p) c = μ := by
    conv_rhs => rw [← (mbasis G' p).linearCombination_repr μ]
    rw [Finsupp.linearCombination_apply, Finsupp.linearCombination_apply]
    refine Finsupp.sum_congr fun J hJ => ?_
    rw [mbasis_apply, mbasis_apply, (mulBasis_eq hgeo p (hc hJ) coords).1]
  rw [← this, Module.Basis.repr_linearCombination]

omit hgeo in
/-- An element of the convolution algebra, as a distribution. -/
def toDist (G : FormalGroupLaw R ι) (x : DistConvAlg G) : Dist R ι := x

lemma pow_eq_and_mem {i : ι} {μ : Dist R ι} (hμ : μ ∈ axisSub i) (n : ℕ) :
    toDist G (ofDist G μ ^ n) = toDist G' (ofDist G' μ ^ n) ∧
      toDist G' (ofDist G' μ ^ n) ∈ axisSub (R := R) i := by
  induction n with
  | zero => exact ⟨rfl, one_mem_axisSub i⟩
  | succ n ih =>
    have h := conv_eq_and_mem hgeo ih.2 hμ
    refine ⟨?_, h.2⟩
    rw [pow_succ, pow_succ]
    show conv G (toDist G (ofDist G μ ^ n)) μ = conv G' (toDist G' (ofDist G' μ ^ n)) μ
    rw [ih.1]; exact h.1

/-- `R_<(η)` is the same for `G` and `G'`. -/
lemma toMA_gen_pow (η : ι × ℕ) :
    toMA G p (gen G p η ^ p) = toMA G' p (gen G' p η ^ p) := by
  have hμ := single_mem_axisSub (R := R) (single_mem_axisIdx η.1 (p ^ η.2))
  obtain ⟨h1, h2⟩ := pow_eq_and_mem hgeo hμ p
  change ((mbasis G p).repr (toDist G (ofDist G _ ^ p))).sum _ =
    ((mbasis G' p).repr (toDist G' (ofDist G' _ ^ p))).sum _
  rw [h1, repr_eq hgeo p h2]

end AxisBasis

/-! ### Proposition 6.2.2 -/

section Model

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι] [Fintype ι]
  (G : FormalGroupLaw R ι) (p : ℕ) [Fact p.Prime] [CharP R p]

/-- The relations of `C_x`: `η^p = R_<(η)` and `η ζ = ζ η`. -/
inductive CRel : MA (ι × ℕ) R → MA (ι × ℕ) R → Prop
  | pow (η : ι × ℕ) : CRel (ofW (List.replicate p η)) (toMA G p (gen G p η ^ p))
  | comm (η ζ : ι × ℕ) : CRel (ofW [η, ζ]) (ofW [ζ, η])

/-- **The commutative model** `C_x = TX / (η^p − R_<(η), η ζ − ζ η)`. -/
abbrev Cx : Type _ := RingQuot (CRel G p)

variable [Nonempty ι] [Nontrivial R] {G} {G' : FormalGroupLaw R ι}

omit [Nonempty ι] [Nontrivial R] in
lemma toMA_zero : toMA G' p 0 = 0 := by
  simp [DistPresentationFull.toMA]

lemma presData_πtilde_eq_zero (hc : ∀ μ ν : Dist R ι, conv G' μ ν = conv G' ν μ)
    (η ζ : ι × ℕ) : (presData G' p).πtilde η ζ = 0 := by
  change toMA G' p (gen G' p η * gen G' p ζ - gen G' p ζ * gen G' p η) = 0
  rw [show gen G' p η * gen G' p ζ = gen G' p ζ * gen G' p η from hc _ _, sub_self, toMA_zero]

variable (hgeo : IsOneGeometric G G') (hc : ∀ μ ν : Dist R ι, conv G' μ ν = conv G' ν μ)

/-- `C_x → TX / I_{G'}`. -/
def toPres : Cx G p →ₐ[R] (presData G' p).PresentedAlg :=
  RingQuot.liftAlgHom R ⟨RingQuot.mkAlgHom R (presData G' p).PresRel, by
    intro a b h
    cases h with
    | pow η =>
      rw [toMA_gen_pow hgeo p η]
      exact RingQuot.mkAlgHom_rel R (DistPresentationData.PresRel.pow (P := presData G' p) η)
    | comm η ζ =>
      rcases lt_trichotomy (toLex ζ) (toLex η) with h | h | h
      · have := RingQuot.mkAlgHom_rel R
          (DistPresentationData.PresRel.comm (P := presData G' p) η ζ h)
        rwa [presData_πtilde_eq_zero p hc, add_zero] at this
      · rw [toLex.injective h]
      · have := RingQuot.mkAlgHom_rel R
          (DistPresentationData.PresRel.comm (P := presData G' p) ζ η h)
        rw [presData_πtilde_eq_zero p hc, add_zero] at this
        exact this.symm⟩

/-- `TX / I_{G'} → C_x`. -/
def ofPres : (presData G' p).PresentedAlg →ₐ[R] Cx G p :=
  RingQuot.liftAlgHom R ⟨RingQuot.mkAlgHom R (CRel G p), by
    intro a b h
    cases h with
    | pow η =>
      change RingQuot.mkAlgHom R (CRel G p) (ofW (List.replicate p η)) =
        RingQuot.mkAlgHom R (CRel G p) (toMA G' p (gen G' p η ^ p))
      rw [← toMA_gen_pow hgeo p η]
      exact RingQuot.mkAlgHom_rel R (CRel.pow η)
    | comm η ζ _ =>
      rw [presData_πtilde_eq_zero p hc, add_zero]
      exact RingQuot.mkAlgHom_rel R (CRel.comm η ζ)⟩

/-- `C_x ≅ TX / I_{G'}`: the two presentations have the same relations. -/
def cxEquivPres : Cx G p ≃ₐ[R] (presData G' p).PresentedAlg :=
  AlgEquiv.ofAlgHom (toPres p hgeo hc) (ofPres p hgeo hc)
    (RingQuot.ringQuot_ext' R _ _ (AlgHom.ext fun x => by
      simp only [AlgHom.comp_apply, ofPres, toPres, RingQuot.liftAlgHom_mkAlgHom_apply,
        AlgHom.id_apply]))
    (RingQuot.ringQuot_ext' R _ _ (AlgHom.ext fun x => by
      simp only [AlgHom.comp_apply, ofPres, toPres, RingQuot.liftAlgHom_mkAlgHom_apply,
        AlgHom.id_apply]))

include hgeo hc in
/-- **Proposition 6.2.2.** For 1-geometric coordinates whose one-parameter subgroups `H_i` are
commutative, the commutative model `C_x` is isomorphic to `Dist(∏ H_i)` as an `R`-algebra, and
to `Dist(G)` as an `R`-module. -/
theorem commutative_model [DecidableEq R] :
    Nonempty (Cx G p ≃ₐ[R] DistConvAlg G') ∧ Nonempty (Cx G p ≃ₗ[R] DistConvAlg G) := by
  obtain ⟨-, -, ⟨e⟩⟩ := dist_presentation G' p
  let f := (cxEquivPres p hgeo hc).trans e
  exact ⟨⟨f⟩, ⟨f.toLinearEquiv.trans (LinearEquiv.refl R (Dist R ι))⟩⟩

end Model

end

end Leitner2005.Thesis.DistCommutativeModel
