import Leitner2005.Thesis.LazardCommutativity
import Leitner2005.Thesis.DistIntegration
import Mathlib.Algebra.CharP.Lemmas

set_option backward.isDefEq.respectTransparency false

/-!
# Lazard's theorem, and products of one-dimensional laws

* `forall_isComm_iff`: every one-dimensional formal group law over a commutative ring `R` is
  commutative if and only if `R` has no nonzero element that is both nilpotent and torsion. For the
  converse, if `p ε = 0` and `ε² = 0`, then `X + Y + ε X Y^p` is a formal group law.
* `conv_comm_of_isProductLaw`: over such a ring, `Dist(H)` is commutative for a product `H` of
  one-dimensional laws.
* `integration`: Proposition 6.2.13 without the hypothesis that the `H_i` are commutative.

-- Ref: M. Lazard, Sur les groupes de Lie formels à un paramètre, Bull. SMF 83 (1955).
-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.13.
-/

namespace Leitner2005.Thesis.LazardCommutativity

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistHom Leitner2005.Thesis.DistDvps DividedPowerBialgebra
  Leitner2005.DistPresentation Leitner2005.Thesis.DistCommutativeModel UGB.GrobnerShirshov
  UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov QOU.GrobnerShirshov.BlockSplay
open scoped TensorProduct

noncomputable section

/-! ### The converse -/

section Converse

variable {R : Type*} [CommRing R] (p : ℕ) (ε : R)

/-- `X + Y + ε X Y^p`. -/
def twF (_ : Unit) : MvPowerSeries (Fin 2 × Unit) R :=
  X (0, ()) + X (1, ()) + MvPowerSeries.C ε * (X (0, ()) * X (1, ()) ^ p)

lemma noConst_twF : NoConst (twF p ε) := fun j => by simp [twF]

lemma subst2_twF {τ : Type*} {a b : Unit → MvPowerSeries τ R} (ha : NoConst a) (hb : NoConst b)
    (j : Unit) : subst2 a b (twF p ε j) =
      a () + b () + MvPowerSeries.C ε * (a () * b () ^ p) := by
  have hpow : ∀ f : MvPowerSeries (Fin 2 × Unit) R, subst2 a b (f ^ p) = subst2 a b f ^ p :=
    fun f => subst_pow (hasSubst2 ha hb) f p
  have hC : ∀ f : MvPowerSeries (Fin 2 × Unit) R,
      subst2 a b (MvPowerSeries.C ε * f) = MvPowerSeries.C ε * subst2 a b f := fun f => by
    rw [← smul_eq_C_mul, ← smul_eq_C_mul]; exact subst_smul (hasSubst2 ha hb) ε f
  rw [twF, subst2_add ha hb, subst2_add ha hb, hC, subst2_mul ha hb, hpow]
  simp only [subst2_X ha hb]
  rfl

variable {p ε}

lemma smul_pow_add {A : Type*} [CommRing A] [hp : Fact p.Prime] {e : A} (h1 : (p : A) * e = 0)
    (h2 : e * e = 0) (x y w : A) : e * (x + y + e * w) ^ p = e * (x ^ p + y ^ p) := by
  obtain ⟨r, hr⟩ := exists_add_pow_prime_eq hp.out (x + y) (e * w)
  obtain ⟨s, hs⟩ := exists_add_pow_prime_eq hp.out x y
  have h3 : e * (e * w) ^ p = 0 := by
    obtain ⟨n, hn⟩ : ∃ n, p = n + 1 := ⟨p - 1, (Nat.succ_pred_prime hp.out).symm⟩
    rw [hn, pow_succ', ← mul_assoc, ← mul_assoc, h2, zero_mul, zero_mul]
  rw [hr, hs]
  linear_combination h3 + ((x + y) * (e * w) * r + x * y * s) * h1

/-- The non-commutative law `X + Y + ε X Y^p`, for `p ε = 0` and `ε² = 0`. -/
def twisted [hp : Fact p.Prime] (h1 : (p : R) * ε = 0) (h2 : ε * ε = 0) : FormalGroupLaw R Unit where
  F := twF p ε
  noConst := noConst_twF p ε
  unit_left := by
    funext ⟨⟩
    rw [subst2_twF p ε (noConst_coords 0) noConst_zero]
    simp [hp.out.ne_zero]
  unit_right := by
    funext ⟨⟩
    rw [subst2_twF p ε noConst_zero (noConst_coords 0)]
    simp
  assoc := by
    have n01 := noConst_subst2 (noConst_coords (R := R) (ι := Unit) (m := 3) 0) (noConst_coords 1)
      (noConst_twF p ε)
    have n12 := noConst_subst2 (noConst_coords (R := R) (ι := Unit) (m := 3) 1) (noConst_coords 2)
      (noConst_twF p ε)
    funext ⟨⟩
    rw [subst2_twF p ε n01 (noConst_coords 2), subst2_twF p ε (noConst_coords 0) n12]
    simp only [subst2_twF p ε (noConst_coords _) (noConst_coords _)]
    set e : MvPowerSeries (Fin 3 × Unit) R := MvPowerSeries.C ε
    have e1 : (p : MvPowerSeries (Fin 3 × Unit) R) * e = 0 := by
      rw [← map_natCast (MvPowerSeries.C (σ := Fin 3 × Unit) (R := R)), ← map_mul, h1, map_zero]
    have e2 : e * e = 0 := by rw [← map_mul, h2, map_zero]
    set x : MvPowerSeries (Fin 3 × Unit) R := coords 0 ()
    set y : MvPowerSeries (Fin 3 × Unit) R := coords 1 ()
    set z : MvPowerSeries (Fin 3 × Unit) R := coords 2 ()
    have h := smul_pow_add (p := p) e1 e2 y z (y * z ^ p)
    linear_combination (-x) * h + (x * y ^ p * z ^ p) * e2

lemma twisted_not_isComm [hp : Fact p.Prime] (h1 : (p : R) * ε = 0) (h2 : ε * ε = 0) (h : ε ≠ 0) :
    ¬ (twisted h1 h2).IsComm := by
  intro hc
  have h3 := congrArg (coeff (Finsupp.single (0, ()) 1 + Finsupp.single (1, ()) p)) (hc ())
  change coeff _ (subst2 (coords 1) (coords 0) (twF p ε ())) = coeff _ (twF p ε ()) at h3
  rw [subst2_twF p ε (noConst_coords 1) (noConst_coords 0)] at h3
  have hp1 := hp.out.one_lt
  have hne : ∀ d : Fin 2 × Unit →₀ ℕ, d (1, ()) ≠ p ∨ d (0, ()) ≠ 1 →
      (Finsupp.single ((0 : Fin 2), ()) 1 + Finsupp.single ((1 : Fin 2), ()) p : _ →₀ ℕ) ≠ d := by
    rintro d hd rfl
    simp at hd
  have hX : ∀ s, (X s : MvPowerSeries (Fin 2 × Unit) R) = monomial (Finsupp.single s 1) 1 :=
    fun _ => rfl
  simp only [coords, twF, map_add, ← smul_eq_C_mul, map_smul, X_pow_eq] at h3
  simp only [hX, monomial_mul_monomial, coeff_monomial, mul_one, smul_eq_mul] at h3
  rw [if_neg (hne (Finsupp.single (1, ()) 1) (Or.inl (by simp [hp1.ne]))),
    if_neg (hne (Finsupp.single (0, ()) 1) (Or.inl (by simp; omega))),
    if_neg (hne (Finsupp.single (1, ()) 1 + Finsupp.single (0, ()) p) (Or.inl (by simp; omega))),
    if_pos trivial] at h3
  simp at h3
  exact h h3.symm

/-- **Lazard's theorem.** Every one-dimensional formal group law over `R` is commutative if and
only if `R` has no nonzero element that is both nilpotent and torsion. -/
theorem forall_isComm_iff (R : Type*) [CommRing R] :
    (∀ G : FormalGroupLaw R Unit, G.IsComm) ↔ NoNilpotentTorsion R := by
  refine ⟨fun h => ?_, isComm⟩
  by_contra hcon
  rw [NoNilpotentTorsion] at hcon
  push_neg at hcon
  -- a nilpotent `y ≠ 0` with `p y = 0` for a prime `p`
  obtain ⟨p, hp, y, hy, hy0, hpy⟩ : ∃ p : ℕ, p.Prime ∧ ∃ y : R, IsNilpotent y ∧ y ≠ 0 ∧
      (p : R) * y = 0 := by
    obtain ⟨x, hx, N, hN, hNx, hx0⟩ := hcon
    induction N using Nat.strong_induction_on generalizing x with
    | _ N ih =>
      have hN1 : N ≠ 1 := fun h => hx0 (by rw [h, one_smul] at hNx; exact hNx)
      obtain ⟨p, hp, M, rfl⟩ := Nat.exists_prime_and_dvd hN1
      by_cases hM : M • x = 0
      · have hM0 : M ≠ 0 := fun h => hN (by rw [h, mul_zero])
        exact ih M (lt_mul_of_one_lt_left (Nat.pos_of_ne_zero hM0) hp.one_lt) x hx hM0 hM hx0
      · refine ⟨p, hp, M • x, hx.smul M, hM, ?_⟩
        rw [← nsmul_eq_mul, ← mul_smul]; exact hNx
  -- its last nonzero power squares to zero
  obtain ⟨n, hn, hn'⟩ : ∃ n, y ^ (n + 1) ≠ 0 ∧ y ^ (n + 2) = 0 := by
    obtain ⟨m, hm⟩ := hy
    induction m with
    | zero => exact absurd (by rw [← mul_one y, ← pow_zero y, hm, mul_zero]) hy0
    | succ m ih =>
      by_cases h : y ^ m = 0
      · exact ih h
      · rcases m with _ | m
        · exact absurd (by rwa [zero_add, pow_one] at hm) hy0
        · exact ⟨m, h, hm⟩
  haveI : Fact p.Prime := ⟨hp⟩
  refine twisted_not_isComm (p := p) (ε := y ^ (n + 1)) ?_ ?_ hn (h _)
  · rw [pow_succ', ← mul_assoc, hpy, zero_mul]
  · rw [← pow_add, show n + 1 + (n + 1) = n + 2 + n by omega, pow_add, hn', zero_mul]

end Converse

/-! ### Products of one-dimensional laws -/

section Product

variable {R : Type*} [CommRing R] [Nontrivial R] {ι : Type*} [Fintype ι] [LinearOrder ι]
  [Nonempty ι] {H : FormalGroupLaw R ι}

/-- The algebra `Dist(H_i)` inside `Dist(H)`. -/
def axisAlg (hH : DistProduct.IsProductLaw H) (i : ι) : Subalgebra R (DistConvAlg H) where
  carrier := {μ | (show Dist R ι from μ) ∈ axisSub (R := R) i}
  mul_mem' := fun ha hb => (conv_eq_and_mem (DistIntegration.geo_self hH) ha hb).2
  add_mem' := fun ha hb => (axisSub (R := R) i).add_mem ha hb
  algebraMap_mem' := fun r => by
    rw [Algebra.algebraMap_eq_smul_one]
    exact (axisSub (R := R) i).smul_mem r (single_mem_axisSub (zero_mem_axisIdx i))

/-- `δ_{x_i^n}` in `Dist(H_i)`. -/
def axisElt (hH : DistProduct.IsProductLaw H) (i : ι) (n : ℕ) : axisAlg hH i :=
  ⟨(Finsupp.single (Finsupp.single i n) 1 : Dist R ι),
    single_mem_axisSub (single_mem_axisIdx i n)⟩

omit [Fintype ι] [Nonempty ι] in
lemma eq_single {i : ι} {d : ι →₀ ℕ} (hd : d ∈ axisIdx i) : d = Finsupp.single i (d i) := by
  ext j
  by_cases hj : j = i
  · rw [hj, Finsupp.single_eq_same]
  · rw [hd j hj, Finsupp.single_eq_of_ne hj]

/-- The projection `Dist(H) → Dist(H_i)` along the other `δ_I`. -/
def axisProj (hH : DistProduct.IsProductLaw H) (i : ι) : DistConvAlg H →ₗ[R] axisAlg hH i :=
  Finsupp.linearCombination R fun d : ι →₀ ℕ =>
    if d = Finsupp.single i (d i) then axisElt hH i (d i) else 0

lemma axisProj_axisElt (hH : DistProduct.IsProductLaw H) (i : ι) (n : ℕ) :
    axisProj hH i (axisElt hH i n : DistConvAlg H) = axisElt hH i n := by
  refine (Finsupp.linearCombination_single R (1 : R) (Finsupp.single i n)).trans ?_
  rw [one_smul, Finsupp.single_eq_same, if_pos rfl]

/-- The basis `δ_{x_i^n}` of `Dist(H_i)`. -/
def axisBasis (hH : DistProduct.IsProductLaw H) (i : ι) : Module.Basis ℕ R (axisAlg hH i) :=
  Module.Basis.mk (v := axisElt hH i)
    (LinearIndependent.of_comp (axisAlg hH i).val.toLinearMap
      ((Finsupp.basisSingleOne (R := R) (ι := ι →₀ ℕ)).linearIndependent.comp
        (fun n => Finsupp.single i n) (Finsupp.single_injective i)))
    (by
      rintro ⟨μ, hμ⟩ -
      have h : (⟨μ, hμ⟩ : axisAlg hH i) =
          ∑ d ∈ (show Dist R ι from μ).support, (show Dist R ι from μ) d • axisElt hH i (d i) := by
        refine Subtype.ext ?_
        rw [AddSubmonoidClass.coe_finset_sum]
        refine (Finsupp.sum_single (show Dist R ι from μ)).symm.trans ?_
        refine Finset.sum_congr rfl fun d hd => ?_
        have hd' : d ∈ axisIdx i := hμ hd
        change (Finsupp.single d _ : Dist R ι) = _ • (Finsupp.single (Finsupp.single i (d i)) 1 : Dist R ι)
        rw [← eq_single hd', Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [h]
      exact sum_mem fun d _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨d i, rfl⟩))

lemma axisBasis_apply (hH : DistProduct.IsProductLaw H) (i : ι) (n : ℕ) :
    axisBasis hH i n = axisElt hH i n := Module.Basis.mk_apply _ _ _

lemma axisProj_coe (hH : DistProduct.IsProductLaw H) (i : ι) (x : axisAlg hH i) :
    axisProj hH i (x : DistConvAlg H) = x := by
  have h : axisProj hH i ∘ₗ (axisAlg hH i).val.toLinearMap = LinearMap.id := by
    refine (axisBasis hH i).ext fun n => ?_
    rw [axisBasis_apply]
    exact axisProj_axisElt hH i n
  exact LinearMap.congr_fun h x

lemma comul_axisElt (hH : DistProduct.IsProductLaw H) (i : ι) (n : ℕ) :
    comul H (axisElt hH i n : DistConvAlg H) = ∑ q ∈ Finset.antidiagonal n,
      (axisElt hH i q.1 : DistConvAlg H) ⊗ₜ[R] (axisElt hH i q.2 : DistConvAlg H) :=
  DistIntegration.comulLin_axis i n

/-- The comultiplication of `Dist(H_i)`. -/
def axisComul (hH : DistProduct.IsProductLaw H) (i : ι) :
    axisAlg hH i →ₐ[R] axisAlg hH i ⊗[R] axisAlg hH i :=
  let P := TensorProduct.map (axisProj hH i) (axisProj hH i)
  let J := Algebra.TensorProduct.map (axisAlg hH i).val (axisAlg hH i).val
  let L := P ∘ₗ (comul H).toLinearMap ∘ₗ (axisAlg hH i).val.toLinearMap
  have hPJ : ∀ z, P (J z) = z := fun z => by
    have : P ∘ₗ J.toLinearMap = LinearMap.id := TensorProduct.ext' fun x y => by
      change axisProj hH i x ⊗ₜ[R] axisProj hH i y = x ⊗ₜ y
      rw [axisProj_coe, axisProj_coe]
    exact LinearMap.congr_fun this z
  have hJL : ∀ x, J (L x) = comul H (x : DistConvAlg H) := fun x => by
    have : J.toLinearMap ∘ₗ L = (comul H).toLinearMap ∘ₗ (axisAlg hH i).val.toLinearMap := by
      refine (axisBasis hH i).ext fun n => ?_
      rw [axisBasis_apply]
      change J (P (comul H (axisElt hH i n : DistConvAlg H))) =
        comul H (axisElt hH i n : DistConvAlg H)
      rw [comul_axisElt]
      simp only [map_sum]
      refine Finset.sum_congr rfl fun q _ => ?_
      change (axisProj hH i (axisElt hH i q.1 : DistConvAlg H) : DistConvAlg H) ⊗ₜ[R]
        (axisProj hH i (axisElt hH i q.2 : DistConvAlg H) : DistConvAlg H) = _
      rw [axisProj_axisElt, axisProj_axisElt]
    exact LinearMap.congr_fun this x
  AlgHom.ofLinearMap L
    (by
      change P (comul H 1) = 1
      rw [map_one, ← map_one J, hPJ])
    (fun x y => by
      rw [← hPJ (L (x * y)), hJL]
      change P (comul H ((x : DistConvAlg H) * y)) = _
      rw [map_mul, ← hJL, ← hJL, ← map_mul, hPJ])

/-- A product of one-dimensional formal group laws over a ring without nilpotent torsion has a
commutative distribution algebra. -/
theorem conv_comm_of_isProductLaw (hR : NoNilpotentTorsion R) (hH : DistProduct.IsProductLaw H)
    (μ ν : Dist R ι) : conv H μ ν = conv H ν μ := by
  have hax : ∀ (i : ι) (x y : axisAlg hH i), x * y = y * x := fun i =>
    mul_comm_of_divided_powers hR (axisBasis hH i) (axisComul hH i) (fun n => by
      change TensorProduct.map (axisProj hH i) (axisProj hH i) (comul H (axisBasis hH i n : DistConvAlg H)) = _
      simp only [axisBasis_apply, comul_axisElt, map_sum, TensorProduct.map_tmul, axisProj_axisElt])
      (by
        rw [axisBasis_apply]
        refine Subtype.ext ?_
        change (Finsupp.single (Finsupp.single i 0) 1 : Dist R ι) = Finsupp.single 0 1
        rw [Finsupp.single_zero])
  let S : Set (DistConvAlg H) := {x | ∃ i n, x = (axisElt hH i n : DistConvAlg H)}
  have hdis : ∀ {I J : ι →₀ ℕ}, (∀ j, I j = 0 ∨ J j = 0) →
      conv H (Finsupp.single I 1) (Finsupp.single J 1) = Finsupp.single (I + J) (1 : R) :=
    fun h => DistProduct.conv_single_single_of_disjoint H hH h
  have hSS : ∀ x ∈ S, ∀ y ∈ S, Commute x y := by
    rintro _ ⟨i, n, rfl⟩ _ ⟨j, m, rfl⟩
    by_cases hij : i = j
    · subst hij
      exact congrArg Subtype.val (hax i (axisElt hH i n) (axisElt hH i m))
    · have h : ∀ {i j : ι}, i ≠ j → ∀ n m k, Finsupp.single i n k = 0 ∨ Finsupp.single j m k = 0 := by
        intro i j hij n m k
        by_cases hk : k = i
        · exact Or.inr (Finsupp.single_eq_of_ne (hk ▸ hij))
        · exact Or.inl (Finsupp.single_eq_of_ne hk)
      exact (hdis (h hij n m)).trans ((congrArg (fun K => (Finsupp.single K (1 : R) : Dist R ι))
        (add_comm _ _)).trans (hdis (h (Ne.symm hij) m n)).symm)
  have hmem : ∀ I : ι →₀ ℕ, (Finsupp.single I 1 : Dist R ι) ∈
      {x : Dist R ι | (show DistConvAlg H from x) ∈ Algebra.adjoin R S} := by
    intro I
    induction I using Finsupp.induction with
    | zero => exact one_mem (Algebra.adjoin R S)
    | single_add i n I hi hn ih =>
      change (Finsupp.single (Finsupp.single i n + I) 1 : Dist R ι) ∈
        {x : Dist R ι | (show DistConvAlg H from x) ∈ Algebra.adjoin R S}
      rw [← hdis fun j => ?_]
      · exact (Algebra.adjoin R S).mul_mem (x := (axisElt hH i n : DistConvAlg H))
          (Algebra.subset_adjoin ⟨i, n, rfl⟩) ih
      · by_cases hj : j = i
        · exact Or.inr (by rw [hj]; exact Finsupp.notMem_support_iff.mp hi)
        · exact Or.inl (Finsupp.single_eq_of_ne hj)
  have hall : ∀ x y : DistConvAlg H, x ∈ Algebra.adjoin R S → y ∈ Algebra.adjoin R S →
      Commute x y := fun x y hx hy =>
    Algebra.commute_of_mem_adjoin_of_forall_mem_commute hy fun z hz =>
      (Algebra.commute_of_mem_adjoin_of_forall_mem_commute hx fun w hw => hSS z hz w hw).symm
  have h : (LinearMap.mul R (DistConvAlg H) : Dist R ι →ₗ[R] Dist R ι →ₗ[R] DistConvAlg H) =
      (LinearMap.mul R (DistConvAlg H)).flip :=
    ext_bilin fun d e => hall _ _ (hmem d) (hmem e)
  exact LinearMap.congr_fun₂ h μ ν

/-! ### Proposition 6.2.13 without the commutativity hypothesis -/

/-- **Proposition 6.2.13 (Integration), for one-dimensional laws `H_i` over a ring without
nilpotent torsion**, for example a field. That the `H_i` are commutative is Lazard's theorem. The
quotient `D = TX / I` is isomorphic to `Dist(H)` as a module, by the map that takes the word of each
basis element to its class. It is `Dist(G)` for a formal group law `G`, and the commutator of two
letters is their bracket, so `D` integrates the deformation.

Cited result: leitner2005-thesis#proposition:6.2.13 -/
theorem integration (hR : NoNilpotentTorsion R) {p : ℕ} [hp : Fact p.Prime] [CharP R p]
    (hH : DistProduct.IsProductLaw H) {S : DistIntegration.SkewData (R := R) (ι := ι) p}
    (hgs : S.IsGS H) (hm : S.IsStronglyMultiplicative H) :
    (∃ Γ : DistConvAlg H ≃ₗ[R] (S.data H).PresentedAlg,
      ∀ J, Γ (DistPresentationFull.ofDist H (DistPresentationFull.mbasis H p J)) =
        S.q H (ofW (DistPresentationFull.word p J))) ∧
    ∃ G : FormalGroupLaw R ι, DistCommutativeModel.IsOneGeometric G H ∧
      ∃ e : (S.data H).PresentedAlg ≃ₐ[R] DistConvAlg G,
        (∀ x, e (S.q H (ofW [x])) = DistPresentationFull.gen G p x) ∧
        ∀ η ζ : ι × ℕ, ζ.1 < η.1 → DistPresentationFull.gen G p η * DistPresentationFull.gen G p ζ -
          DistPresentationFull.gen G p ζ * DistPresentationFull.gen G p η =
          DistPresentationData.evalMA R (DistPresentationFull.gen G p) (S.π η ζ) :=
  ⟨DistIntegration.exists_linearEquiv hgs,
    DistIntegration.integration hH (conv_comm_of_isProductLaw hR hH) hm hgs⟩

end Product

end

end Leitner2005.Thesis.LazardCommutativity
