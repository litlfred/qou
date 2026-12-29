import MathlibExt.ThreeSymmetricCommutant
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Lie.OfAssociative

/-!
# The subalgebras of `𝔰𝔲(3)`

`K` is a ring with a conjugation `star` whose fixed elements are the ring `R`, such as `ℂ` over
`ℝ`.
A Lie subalgebra of `𝔰𝔲(3)` of rank less than eight has rank at most four.

`R` and `K` are integral domains, so the statement also covers the Gaussian integers over `ℤ`.
There a proper subalgebra can have rank eight, for example the multiples of `2`, and this is why the
hypothesis is on the rank. Over a ring with zero divisors ranks are not additive.
-/

namespace MathlibExt.ThreeSymmetric.Commutant

open Module Domain

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section entry

variable {K : Type*} [CommRing K]

/-- The coefficient of `x` at the row `i` and the column `j`. -/
def entry (i j : Fin 3) : End K (Fin 3 → K) →ₗ[K] K :=
  (LinearMap.proj i).comp (LinearMap.applyₗ (Pi.single j 1))

theorem entry_ext {x y : End K (Fin 3 → K)} (h : ∀ i j, entry i j x = entry i j y) : x = y :=
  (Pi.basisFun K (Fin 3)).ext fun j => by
    rw [Pi.basisFun_apply]; exact funext fun i => h i j

theorem apply_eq (x : End K (Fin 3 → K)) (v : Fin 3 → K) (i : Fin 3) :
    x v i = ∑ j, v j * entry i j x := by
  conv_lhs => rw [← (Pi.basisFun K (Fin 3)).sum_repr v]
  simp [entry, Finset.sum_apply, Pi.basisFun_apply]

theorem entry_mul (x y : End K (Fin 3 → K)) (i j : Fin 3) :
    entry i j (x * y) = ∑ k, entry i k x * entry k j y := by
  change x (y (Pi.single j 1)) i = _
  rw [apply_eq]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

/-- The sum of the diagonal coefficients. -/
def tr : End K (Fin 3 → K) →ₗ[K] K := ∑ i, entry i i

theorem tr_apply (x : End K (Fin 3 → K)) : tr x = ∑ i, entry i i x := by
  simp [tr, LinearMap.sum_apply]

theorem tr_mul_comm (x y : End K (Fin 3 → K)) : tr (x * y) = tr (y * x) := by
  simp only [tr_apply, entry_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem exists_entries (a : Fin 3 → Fin 3 → K) :
    ∃ x : End K (Fin 3 → K), ∀ i j, entry i j x = a i j :=
  ⟨(Pi.basisFun K (Fin 3)).constr K fun j i => a i j, fun i j => by
    change (Pi.basisFun K (Fin 3)).constr K (fun j i => a i j) (Pi.single j 1) i = _
    rw [← Pi.basisFun_apply, Basis.constr_basis]⟩

end entry

variable {R K : Type*} [CommRing R] [CommRing K] [Algebra R K] [StarRing K]

variable (R K) in
/-- The Lie algebra `𝔰𝔲(3)`: the skew maps with trace zero. `star` fixes `R`. -/
def su3 (hR : ∀ r : R, star (algebraMap R K r) = algebraMap R K r) :
    LieSubalgebra R (End K (Fin 3 → K)) where
  carrier := {x | (∀ i j, star (entry j i x) = -entry i j x) ∧ tr x = 0}
  add_mem' hx hy := ⟨fun i j => by rw [map_add, map_add, star_add, hx.1, hy.1, neg_add],
    by rw [map_add, hx.2, hy.2, add_zero]⟩
  zero_mem' := ⟨fun i j => by simp, map_zero _⟩
  smul_mem' c x hx := by
    have h : c • x = algebraMap R K c • x := (algebraMap_smul K c x).symm
    refine ⟨fun i j => ?_, ?_⟩
    · rw [h, map_smul, map_smul, smul_eq_mul, smul_eq_mul, star_mul', hR, hx.1, mul_neg]
    · rw [h, map_smul, hx.2, smul_zero]
  lie_mem' {x y} hx hy := by
    refine ⟨fun i j => ?_, ?_⟩
    · rw [Ring.lie_def, map_sub, map_sub, entry_mul, entry_mul, entry_mul, entry_mul, star_sub,
        star_sum, star_sum, neg_sub]
      congr 1 <;> refine Finset.sum_congr rfl fun k _ => ?_ <;>
        rw [star_mul', hx.1, hy.1, neg_mul_neg, mul_comm]
    · rw [Ring.lie_def, map_sub, tr_mul_comm, sub_self]

theorem mem_su3 {hR : ∀ r : R, star (algebraMap R K r) = algebraMap R K r}
    {x : End K (Fin 3 → K)} :
    x ∈ su3 R K hR ↔ (∀ i j, star (entry j i x) = -entry i j x) ∧ tr x = 0 := Iff.rfl

omit [CommRing R] [Algebra R K] in
theorem exists_skew {a b : K} (ha : star a = -a) (hb : star b = -b) (p q r : K) :
    ∃ x : End K (Fin 3 → K), (∀ i j, star (entry j i x) = -entry i j x) ∧ tr x = 0 ∧
      entry 0 0 x = a ∧ entry 1 1 x = b ∧ entry 0 1 x = p ∧ entry 0 2 x = q ∧ entry 1 2 x = r := by
  obtain ⟨x, hx⟩ := exists_entries ![![a, p, q], ![-star p, b, r], ![-star q, -star r, -a - b]]
  have hc : star (-a - b) = -(-a - b) := by rw [star_sub, star_neg, ha, hb]; ring
  have hs : ∀ s : K, star (-star s) = -s := fun s => by rw [star_neg, star_star]
  refine ⟨x, fun i j => ?_, ?_, hx 0 0, hx 1 1, hx 0 1, hx 0 2, hx 1 2⟩
  · rw [hx, hx]
    fin_cases i <;> fin_cases j
    exacts [ha, hs p, hs q, (neg_neg _).symm, hb, hs r, (neg_neg _).symm, (neg_neg _).symm, hc]
  · rw [tr_apply, Fin.sum_univ_three, hx, hx, hx]
    change a + b + (-a - b) = 0
    ring

variable [IsDomain K] (hR : ∀ r : R, star (algebraMap R K r) = algebraMap R K r)
  (hinj : Function.Injective (algebraMap R K))
  (hfix : ∀ s : K, star s = s → ∃ r : R, algebraMap R K r = s)
  (hstar : ∃ s : K, star s ≠ s) (h2 : (2 : K) ≠ 0)

omit [IsDomain K] in
include hstar in
theorem exists_imaginary : ∃ j : K, j ≠ 0 ∧ star j = -j := by
  obtain ⟨s, hs⟩ := hstar
  exact ⟨star s - s, sub_ne_zero.2 hs, by rw [star_sub, star_star, neg_sub]⟩

include h2 in
/-- The parts `a` and `b` of `a + b j` are determined. -/
theorem parts_eq_zero {j a b : K} (hj0 : j ≠ 0) (hj : star j = -j) (ha : star a = a)
    (hb : star b = b) (h : a + b * j = 0) : a = 0 ∧ b = 0 := by
  have h1 := congrArg star h
  rw [star_add, star_mul', ha, hb, hj, star_zero] at h1
  have h3 : a = 0 := (mul_eq_zero.1 (show 2 * a = 0 by linear_combination h + h1)).resolve_left h2
  rw [h3, zero_add] at h
  exact ⟨h3, (mul_eq_zero.1 h).resolve_right hj0⟩

include hR hinj hfix hstar h2 in
theorem finrank_su3 : finrank R (su3 R K hR) = 8 := by
  have : IsDomain R := hinj.isDomain (algebraMap R K)
  obtain ⟨j, hj0, hj⟩ := exists_imaginary hstar
  -- the elements fixed by `star` form a free module of rank one
  let e := LinearEquiv.ofInjective (Algebra.linearMap R K) hinj
  let F := LinearMap.range (Algebra.linearMap R K)
  have hF : ∀ s : K, star s = s → s ∈ F := fun s hs => hfix s hs
  have hF1 : finrank R F = 1 := by rw [← e.finrank_eq, finrank_self]
  have : Module.Free R F := Module.Free.of_equiv e
  have hadd : ∀ s : K, s + star s ∈ F := fun s => hF _ (by rw [star_add, star_star, add_comm])
  have hsub : ∀ s : K, (s - star s) * j ∈ F := fun s => hF _ (by
    rw [star_mul', star_sub, star_star, hj]; ring)
  have hdiag : ∀ x : su3 R K hR, ∀ i, entry i i x.1 * j ∈ F := fun x i => hF _ (by
    rw [star_mul', x.2.1, hj, neg_mul_neg])
  let S : K →ₗ[R] F × F :=
    { toFun := fun s => (⟨_, hadd s⟩, ⟨_, hsub s⟩)
      map_add' := fun s t => Prod.ext
        (Subtype.ext (show s + t + star (s + t) = s + star s + (t + star t) by
          rw [star_add]; ring))
        (Subtype.ext (show (s + t - star (s + t)) * j = (s - star s) * j + (t - star t) * j by
          rw [star_add]; ring))
      map_smul' := fun c s => by
        have hc : star (c • s) = c • star s := by
          rw [Algebra.smul_def, star_mul', hR, ← Algebra.smul_def]
        exact Prod.ext (Subtype.ext (show c • s + star (c • s) = c • (s + star s) by
            rw [hc, smul_add]))
          (Subtype.ext (show (c • s - star (c • s)) * j = c • ((s - star s) * j) by
            rw [hc, ← smul_sub, smul_mul_assoc])) }
  have hS : ∀ s, S s = 0 → s = 0 := fun s hs => by
    have h1 : s + star s = 0 := congrArg (fun p => p.1.1) hs
    have h3 : (s - star s) * j = 0 := congrArg (fun p => p.2.1) hs
    have h4 := (mul_eq_zero.1 h3).resolve_right hj0
    exact (mul_eq_zero.1 (show 2 * s = 0 by linear_combination h1 + h4)).resolve_left h2
  let f : su3 R K hR →ₗ[R] (F × F) × (F × F) × (F × F) × (F × F) :=
    { toFun := fun x => ((⟨_, hdiag x 0⟩, ⟨_, hdiag x 1⟩), S (entry 0 1 x.1), S (entry 0 2 x.1),
        S (entry 1 2 x.1))
      map_add' := fun x y => Prod.ext (Prod.ext (Subtype.ext (add_mul _ _ j))
        (Subtype.ext (add_mul _ _ j))) (Prod.ext (S.map_add _ _)
          (Prod.ext (S.map_add _ _) (S.map_add _ _)))
      map_smul' := fun c x => Prod.ext (Prod.ext (Subtype.ext (smul_mul_assoc c _ j))
        (Subtype.ext (smul_mul_assoc c _ j))) (Prod.ext (S.map_smul c _)
          (Prod.ext (S.map_smul c _) (S.map_smul c _))) }
  have hf : Function.Injective f := by
    refine (injective_iff_map_eq_zero f).2 fun x hx => Subtype.ext (entry_ext fun i j' => ?_)
    have a0 : entry 0 0 x.1 = 0 :=
      (mul_eq_zero.1 (show entry 0 0 x.1 * j = 0 from congrArg (fun p => p.1.1.1) hx)).resolve_right
        hj0
    have a1 : entry 1 1 x.1 = 0 :=
      (mul_eq_zero.1 (show entry 1 1 x.1 * j = 0 from congrArg (fun p => p.1.2.1) hx)).resolve_right
        hj0
    have b0 : entry 0 1 x.1 = 0 := hS _ (congrArg (fun p => p.2.1) hx)
    have b1 : entry 0 2 x.1 = 0 := hS _ (congrArg (fun p => p.2.2.1) hx)
    have b2 : entry 1 2 x.1 = 0 := hS _ (congrArg (fun p => p.2.2.2) hx)
    have a2 : entry 2 2 x.1 = 0 := by
      have := x.2.2
      rwa [tr_apply, Fin.sum_univ_three, a0, a1, zero_add, zero_add] at this
    have c0 : entry 1 0 x.1 = 0 := by rw [← neg_eq_zero, ← x.2.1, b0, star_zero]
    have c1 : entry 2 0 x.1 = 0 := by rw [← neg_eq_zero, ← x.2.1, b1, star_zero]
    have c2 : entry 2 1 x.1 = 0 := by rw [← neg_eq_zero, ← x.2.1, b2, star_zero]
    change entry i j' x.1 = entry i j' 0
    rw [map_zero]
    fin_cases i <;> fin_cases j' <;> assumption
  have hle := finrank_le (rank_lt_aleph0 R _) hf
  simp only [finrank_prod, hF1] at hle
  -- eight independent elements
  have hlt : Module.rank R (su3 R K hR) < Cardinal.aleph0 := by
    have := LinearMap.lift_rank_le_of_injective f hf
    have h1 := this.trans_lt (Cardinal.lift_lt_aleph0.2 (rank_lt_aleph0 R _))
    exact Cardinal.lift_lt_aleph0.1 h1
  have hA : ∀ i, star ((![j, 0, 0, 0, 0, 0, 0, 0] : Fin 8 → K) i) =
      -(![j, 0, 0, 0, 0, 0, 0, 0] : Fin 8 → K) i := fun i => by
    fin_cases i <;> simp [hj]
  have hB : ∀ i, star ((![0, j, 0, 0, 0, 0, 0, 0] : Fin 8 → K) i) =
      -(![0, j, 0, 0, 0, 0, 0, 0] : Fin 8 → K) i := fun i => by
    fin_cases i <;> simp [hj]
  choose X hX ht h00 h11 h01 h02 h12 using fun i : Fin 8 => exists_skew (hA i) (hB i)
    ((![0, 0, 1, j, 0, 0, 0, 0] : Fin 8 → K) i) ((![0, 0, 0, 0, 1, j, 0, 0] : Fin 8 → K) i)
    ((![0, 0, 0, 0, 0, 0, 1, j] : Fin 8 → K) i)
  have hi : LinearIndependent R fun i => (⟨X i, hX i, ht i⟩ : su3 R K hR) := by
    refine Fintype.linearIndependent_iff.2 fun g hg => ?_
    have hE : ∀ a b, ∑ i, algebraMap R K (g i) * entry a b (X i) = 0 := fun a b => by
      have h1 : ∑ i, g i • X i = 0 :=
        (map_sum (su3 R K hR).toSubmodule.subtype _ _).symm.trans (congrArg Subtype.val hg)
      have h3 : entry a b (∑ i, g i • X i) = 0 := by rw [h1, map_zero]
      rw [map_sum] at h3
      rw [← h3]
      exact Finset.sum_congr rfl fun i _ => by
        rw [← algebraMap_smul K (g i), map_smul, smul_eq_mul]
    have e0 := hE 0 0
    have e1 := hE 1 1
    have e2 := hE 0 1
    have e3 := hE 0 2
    have e4 := hE 1 2
    simp [Fin.sum_univ_succ, h00, h11, h01, h02, h12] at e0 e1 e2 e3 e4
    have hz : ∀ r : R, algebraMap R K r = 0 → r = 0 := fun r h => hinj (by rw [h, map_zero])
    have p2 := parts_eq_zero h2 hj0 hj (hR _) (hR _) e2
    have p3 := parts_eq_zero h2 hj0 hj (hR _) (hR _) e3
    have p4 := parts_eq_zero h2 hj0 hj (hR _) (hR _) e4
    intro i
    refine hz _ ?_
    fin_cases i
    exacts [e0.resolve_right hj0, e1.resolve_right hj0, p2.1, p2.2, p3.1, p3.2, p4.1, p4.2]
  have hge := card_le hlt hi
  omega

include hfix hstar h2 in
/-- Maps in `𝔰𝔲(3)` that are independent over `R` are independent over `K`. -/
theorem isRealForm_su3 (h3 : (3 : K) ≠ 0) : IsRealForm (R := R) (K := K) (V := Fin 3 → K) tr
    (su3 R K hR).toSubmodule where
  one_ne_zero := by
    have h1 : ∀ i, entry i i (1 : End K (Fin 3 → K)) = 1 := fun i => by
      change (Pi.single i 1 : Fin 3 → K) i = 1
      rw [Pi.single_eq_same]
    rw [tr_apply, Fin.sum_univ_three, h1, h1, h1, one_add_one_eq_two, two_add_one_eq_three]
    exact h3
  eq_zero x hx := hx.2
  linearIndependent n x hx hi := by
    obtain ⟨j, hj0, hj⟩ := exists_imaginary hstar
    -- conjugate a relation
    have hc : ∀ s : Fin n → K, ∑ i, s i • x i = 0 → ∑ i, star (s i) • x i = 0 := by
      intro s hs
      refine entry_ext fun a b => ?_
      have h := congrArg star (congrArg (entry b a) hs)
      rw [map_zero, star_zero, map_sum, star_sum] at h
      rw [map_zero, map_sum, ← neg_eq_zero, ← h, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul, map_smul, smul_eq_mul, smul_eq_mul, star_mul', (hx i).1, mul_neg]
    -- a relation has coefficients with real part zero
    have hre : ∀ s : Fin n → K, ∑ i, s i • x i = 0 → ∀ i, s i + star (s i) = 0 := by
      intro s hs
      have h : ∀ i, ∃ r : R, algebraMap R K r = s i + star (s i) := fun i =>
        hfix _ (by rw [star_add, star_star, add_comm])
      choose r hr using h
      have h1 : ∑ i, r i • x i = 0 := by
        have : ∀ i, r i • x i = s i • x i + star (s i) • x i := fun i => by
          rw [← add_smul, ← hr, algebraMap_smul]
        rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_add_distrib, hs, hc s hs, add_zero]
      intro i
      rw [← hr, Fintype.linearIndependent_iff.1 hi r h1 i, map_zero]
    refine Fintype.linearIndependent_iff.2 fun s hs i => ?_
    have h1 := hre s hs i
    have h4 := hre (fun i => j * s i) (by
      simp only [mul_smul]
      rw [← Finset.smul_sum, hs, smul_zero]) i
    rw [star_mul', hj] at h4
    have h5 : 2 * j * s i = 0 := by linear_combination h4 + j * h1
    exact (mul_eq_zero.1 h5).resolve_left (mul_ne_zero h2 hj0)

include hinj in
theorem noZeroSMulDivisors_su3 : NoZeroSMulDivisors R (su3 R K hR) := ⟨fun {c x} h => by
    refine or_iff_not_imp_left.2 fun hc => Subtype.ext (entry_ext fun i k => ?_)
    have h1 : c • x.1 = 0 := congrArg Subtype.val h
    have h4 := congrArg (entry i k) h1
    rw [← algebraMap_smul K c, map_smul, map_zero, smul_eq_mul] at h4
    exact ((mul_eq_zero.1 h4).resolve_left fun h0 => hc (hinj (by rw [h0, map_zero]))).trans
      (map_zero _).symm⟩

omit [IsDomain K] in
include hinj hfix in
/-- The form `-tr (x y)` on `𝔰𝔲(3)` is symmetric and invariant, and it has its values in `R`. If the
sum of the nine norms `a* a` is anisotropic, then so is the form. -/
theorem exists_form_su3
    (hpos : ∀ a : Fin 3 → Fin 3 → K, ∑ i, ∑ k, star (a i k) * a i k = 0 → a = 0) :
    ∃ B : LinearMap.BilinForm R (su3 R K hR), (∀ x y, B x y = B y x) ∧
      (∀ x y z : su3 R K hR, B ⁅x, y⁆ z = -B y ⁅x, z⁆) ∧ ∀ x, B x x = 0 → x = 0 := by
  have htr : ∀ x y : su3 R K hR, tr (x.1 * y.1) =
      -∑ i, ∑ k, star (entry k i x.1) * entry k i y.1 := fun x y => by
    rw [tr_apply, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [entry_mul, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [x.2.1, neg_mul, neg_neg]
  -- the invariant form is `-tr (x y)`, which has its values in `R`
  have hb : ∀ x y : su3 R K hR, ∃ r : R, algebraMap R K r = -tr (x.1 * y.1) := fun x y =>
    hfix _ (by
      calc star (-tr (x.1 * y.1)) = star (∑ i, ∑ k, star (entry k i x.1) * entry k i y.1) := by
            rw [htr, neg_neg]
        _ = ∑ i, ∑ k, star (entry k i y.1) * entry k i x.1 := by
            rw [star_sum]
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [star_sum]
            exact Finset.sum_congr rfl fun k _ => by rw [star_mul', star_star, mul_comm]
        _ = -tr (x.1 * y.1) := by rw [tr_mul_comm, htr, neg_neg])
  choose b hb using hb
  let B : LinearMap.BilinForm R (su3 R K hR) := LinearMap.mk₂ R b
    (fun x x' y => hinj (by
      rw [map_add, hb, hb, hb]
      change -tr ((x.1 + x'.1) * y.1) = _
      rw [add_mul, map_add, neg_add]))
    (fun c x y => hinj (by
      rw [smul_eq_mul, map_mul, hb, hb]
      change -tr ((c • x.1) * y.1) = _
      rw [smul_mul_assoc, ← algebraMap_smul K c, map_smul, smul_eq_mul, mul_neg]))
    (fun x y y' => hinj (by
      rw [map_add, hb, hb, hb]
      change -tr (x.1 * (y.1 + y'.1)) = _
      rw [mul_add, map_add, neg_add]))
    (fun c x y => hinj (by
      rw [smul_eq_mul, map_mul, hb, hb]
      change -tr (x.1 * (c • y.1)) = _
      rw [mul_smul_comm, ← algebraMap_smul K c, map_smul, smul_eq_mul, mul_neg]))
  have hB : ∀ x y, algebraMap R K (B x y) = -tr (x.1 * y.1) := hb
  refine ⟨B, fun x y => hinj ?_, fun x y z => hinj ?_, fun x hx => ?_⟩
  · rw [hB, hB, tr_mul_comm]
  · rw [map_neg, hB, hB]
    change -tr ((x.1 * y.1 - y.1 * x.1) * z.1) = - -tr (y.1 * (x.1 * z.1 - z.1 * x.1))
    have h1 : tr (x.1 * y.1 * z.1) = tr (y.1 * z.1 * x.1) := by rw [mul_assoc, tr_mul_comm]
    rw [sub_mul, mul_sub, map_sub, map_sub, h1, mul_assoc, mul_assoc]
    ring
  · have h1 := hB x x
    rw [hx, map_zero, htr, neg_neg, Finset.sum_comm] at h1
    have h4 := hpos (fun i k => entry i k x.1) h1.symm
    exact Subtype.ext (entry_ext fun i k => (congrFun (congrFun h4 i) k).trans (map_zero _).symm)

include hfix hstar h2 in
/-- What commutes with a submodule of `𝔰𝔲(3)` of rank at least three has rank at most one. -/
theorem finrank_centralizer_su3_le_one (h3 : (3 : K) ≠ 0) (W : Submodule R (su3 R K hR))
    (hW : 3 ≤ finrank R W) : finrank R (centralizerOf W) ≤ 1 := by
  have hL := isRealForm_su3 hR hfix hstar h2 h3
  have hV : finrank K (Fin 3 → K) = 3 := by simp
  have hcomm : ∀ x y : su3 R K hR, ⁅x, y⁆ = 0 → x.1 * y.1 = y.1 * x.1 := fun x y h =>
    sub_eq_zero.1 (congrArg Subtype.val h)
  have hmap : ∀ W : Submodule R (su3 R K hR),
      finrank R (W.map (su3 R K hR).toSubmodule.subtype) = finrank R W := fun W =>
    Submodule.finrank_map_subtype_eq _ W
  have hle : ∀ W : Submodule R (su3 R K hR),
      W.map (su3 R K hR).toSubmodule.subtype ≤ (su3 R K hR).toSubmodule := fun W => by
    rintro _ ⟨x, _, rfl⟩
    exact x.2
  rw [← hmap]
  refine hL.finrank_centralizer_le_one hV h2 (hle W) (by rwa [hmap]) (hle _) ?_
  rintro _ ⟨x, hx, rfl⟩ _ ⟨w, hw, rfl⟩
  exact hcomm x w (hx w hw)

include hinj hfix hstar h2 in
/-- A Lie subalgebra of `𝔰𝔲(3)` of rank less than eight has rank at most four. Over a field these
are the proper subalgebras. The hypothesis `hpos` says that the sum of the nine norms `a* a` is
anisotropic, as for `ℂ` over `ℝ`. -/
theorem finrank_subalgebra_su3_le (h3 : (3 : K) ≠ 0)
    (hpos : ∀ a : Fin 3 → Fin 3 → K, ∑ i, ∑ k, star (a i k) * a i k = 0 → a = 0)
    (H : LieSubalgebra R (su3 R K hR)) (hH : finrank R H < 8) : finrank R H ≤ 4 := by
  have : IsDomain R := hinj.isDomain (algebraMap R K)
  have := noZeroSMulDivisors_su3 hR hinj
  have hL := isRealForm_su3 hR hfix hstar h2 h3
  have hV : finrank K (Fin 3 → K) = 3 := by simp
  have h2R : (2 : R) ≠ 0 := fun h => h2 (by
    rw [← map_ofNat (algebraMap R K), h, map_zero])
  obtain ⟨B, hsymm, hinv, han⟩ := exists_form_su3 hR hinj hfix hpos
  have hcomm : ∀ x y : su3 R K hR, ⁅x, y⁆ = 0 → x.1 * y.1 = y.1 * x.1 := fun x y h =>
    sub_eq_zero.1 (congrArg Subtype.val h)
  have hmap : ∀ W : Submodule R (su3 R K hR),
      finrank R (W.map (su3 R K hR).toSubmodule.subtype) = finrank R W := fun W =>
    Submodule.finrank_map_subtype_eq _ W
  have hle : ∀ W : Submodule R (su3 R K hR),
      W.map (su3 R K hR).toSubmodule.subtype ≤ (su3 R K hR).toSubmodule := fun W => by
    rintro _ ⟨x, _, rfl⟩
    exact x.2
  refine finrank_subalgebra_le (B := B) h2R hsymm hinv han (finrank_su3 hR hinj hfix hstar h2)
    (fun z hz => ?_) (finrank_centralizer_su3_le_one hR hfix hstar h2 h3) H hH
  rw [← hmap]
  refine hL.finrank_centralizer_le_four hV z.2 (fun h => hz (Subtype.ext h)) (hle _) ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hcomm x z (hx z (Submodule.mem_span_singleton_self z))

end MathlibExt.ThreeSymmetric.Commutant
