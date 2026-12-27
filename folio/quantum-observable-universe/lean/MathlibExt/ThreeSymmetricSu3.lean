import MathlibExt.ThreeSymmetricCommutant
import MathlibExt.ThreeSymmetricSubalgebra
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Lie.OfAssociative

/-!
# The subalgebras of `𝔰𝔲(3)`

`K` is a quadratic extension of a field `R` with the conjugation `star`, such as `ℂ` over `ℝ`.
A proper Lie subalgebra of `𝔰𝔲(3)` has dimension at most four.
-/

namespace MathlibExt.ThreeSymmetric.Commutant

open Module

section entry

variable {K : Type*} [Field K]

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

variable {R K : Type*} [Field R] [Field K] [Algebra R K] [StarRing K]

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

variable (R K) in
/-- The elements of `K` with `s* = -s`. -/
def imaginary (hR : ∀ r : R, star (algebraMap R K r) = algebraMap R K r) : Submodule R K where
  carrier := {s | star s = -s}
  add_mem' {a b} ha hb := by
    change star (a + b) = _
    rw [star_add, ha, hb, neg_add]
  zero_mem' := by change star (0 : K) = _; rw [star_zero, neg_zero]
  smul_mem' c x hx := by
    change star (c • x) = _
    rw [Algebra.smul_def, star_mul', hR, hx, mul_neg]

omit [Field R] [Algebra R K] in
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

variable (hR : ∀ r : R, star (algebraMap R K r) = algebraMap R K r)
  (hfix : ∀ s : K, star s = s → ∃ r : R, algebraMap R K r = s)
  (hstar : ∃ s : K, star s ≠ s) (h2 : (2 : K) ≠ 0)
include hR hfix hstar

omit hR hfix in
theorem exists_imaginary : ∃ j : K, j ≠ 0 ∧ star j = -j := by
  obtain ⟨s, hs⟩ := hstar
  exact ⟨star s - s, sub_ne_zero.2 hs, by rw [star_sub, star_star, neg_sub]⟩

theorem finrank_imaginary : finrank R (imaginary R K hR) = 1 := by
  obtain ⟨j, hj0, hj⟩ := exists_imaginary hstar
  refine finrank_eq_one (⟨j, hj⟩ : imaginary R K hR)
    (fun h => hj0 (congrArg Subtype.val h)) fun w => ?_
  have hw : star w.1 = -w.1 := w.2
  obtain ⟨r, hr⟩ := hfix (w.1 * j⁻¹) (by rw [star_mul', star_inv₀, hw, hj, inv_neg, neg_mul_neg])
  exact ⟨r, Subtype.ext (by
    change r • j = w.1
    rw [Algebra.smul_def, hr, inv_mul_cancel_right₀ hj0])⟩

include h2 in
theorem finrank_two : finrank R K = 2 := by
  have hI := finrank_imaginary hR hfix hstar
  have : FiniteDimensional R (imaginary R K hR) := finite_of_finrank_eq_succ hI
  let f : R × imaginary R K hR →ₗ[R] K :=
    (Algebra.linearMap R K).coprod (imaginary R K hR).subtype
  have hf : Function.Bijective f := by
    constructor
    · refine (injective_iff_map_eq_zero f).2 fun x hx => ?_
      have h1 : algebraMap R K x.1 + x.2.1 = 0 := hx
      have h3 : star x.2.1 = -x.2.1 := x.2.2
      have h4 := congrArg star h1
      rw [star_add, hR, h3, star_zero] at h4
      have h5 : algebraMap R K x.1 = 0 :=
        (mul_eq_zero.1 (show 2 * algebraMap R K x.1 = 0 by linear_combination h1 + h4)).resolve_left
          h2
      rw [h5, zero_add] at h1
      exact Prod.ext ((algebraMap R K).injective (by rw [h5]; simp)) (Subtype.ext h1)
    · intro s
      obtain ⟨r, hr⟩ := hfix ((s + star s) * 2⁻¹) (by
        rw [star_mul', star_inv₀, star_ofNat, star_add, star_star, add_comm])
      have hi : star ((s - star s) * 2⁻¹) = -((s - star s) * 2⁻¹) := by
        rw [star_mul', star_inv₀, star_ofNat, star_sub, star_star]; ring
      refine ⟨(r, ⟨_, hi⟩), ?_⟩
      change algebraMap R K r + (s - star s) * 2⁻¹ = s
      rw [hr]
      linear_combination s * mul_inv_cancel₀ h2
  rw [← (LinearEquiv.ofBijective f hf).finrank_eq, finrank_prod, finrank_self, hI]

include h2 in
theorem finrank_su3 : finrank R (su3 R K hR) = 8 := by
  have hI := finrank_imaginary hR hfix hstar
  have hK := finrank_two hR hfix hstar h2
  have : FiniteDimensional R (imaginary R K hR) := finite_of_finrank_eq_succ hI
  have : FiniteDimensional R K := finite_of_finrank_eq_succ hK
  have hd : ∀ x : su3 R K hR, ∀ i, entry i i x.1 ∈ imaginary R K hR := fun x i => x.2.1 i i
  let f : su3 R K hR →ₗ[R] (imaginary R K hR × imaginary R K hR) × K × K × K :=
    { toFun := fun x => ((⟨entry 0 0 x.1, hd x 0⟩, ⟨entry 1 1 x.1, hd x 1⟩),
        entry 0 1 x.1, entry 0 2 x.1, entry 1 2 x.1)
      map_add' := fun x y => rfl
      map_smul' := fun c x => rfl }
  have hf : Function.Bijective f := by
    constructor
    · refine (injective_iff_map_eq_zero f).2 fun x hx => Subtype.ext (entry_ext fun i j => ?_)
      have a0 : entry 0 0 x.1 = 0 := congrArg (fun p => p.1.1.1) hx
      have a1 : entry 1 1 x.1 = 0 := congrArg (fun p => p.1.2.1) hx
      have b0 : entry 0 1 x.1 = 0 := congrArg (fun p => p.2.1) hx
      have b1 : entry 0 2 x.1 = 0 := congrArg (fun p => p.2.2.1) hx
      have b2 : entry 1 2 x.1 = 0 := congrArg (fun p => p.2.2.2) hx
      have a2 : entry 2 2 x.1 = 0 := by
        have := x.2.2
        rwa [tr_apply, Fin.sum_univ_three, a0, a1, zero_add, zero_add] at this
      have c0 : entry 1 0 x.1 = 0 := by
        rw [← neg_eq_zero, ← x.2.1, b0, star_zero]
      have c1 : entry 2 0 x.1 = 0 := by
        rw [← neg_eq_zero, ← x.2.1, b1, star_zero]
      have c2 : entry 2 1 x.1 = 0 := by
        rw [← neg_eq_zero, ← x.2.1, b2, star_zero]
      change entry i j x.1 = entry i j 0
      rw [map_zero]
      fin_cases i <;> fin_cases j <;> assumption
    · rintro ⟨⟨⟨a, ha⟩, ⟨b, hb⟩⟩, p, q, r⟩
      obtain ⟨x, hs, ht, h00, h11, h01, h02, h12⟩ := exists_skew ha hb p q r
      exact ⟨⟨x, hs, ht⟩, Prod.ext (Prod.ext (Subtype.ext h00) (Subtype.ext h11))
        (Prod.ext h01 (Prod.ext h02 h12))⟩
  rw [(LinearEquiv.ofBijective f hf).finrank_eq]
  simp only [finrank_prod, hI, hK]

include h2 in
/-- Maps in `𝔰𝔲(3)` that are independent over `R` are independent over `K`. -/
theorem isRealForm_su3 (h3 : (3 : K) ≠ 0) : IsRealForm (R := R) tr (su3 R K hR).toSubmodule where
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

include h2 in
/-- A proper Lie subalgebra of `𝔰𝔲(3)` has dimension at most four. The hypothesis `hpos` says that
the sum of the nine norms `a* a` is anisotropic, as for `ℂ` over `ℝ`. -/
theorem finrank_subalgebra_su3_le (h3 : (3 : K) ≠ 0)
    (hpos : ∀ a : Fin 3 → Fin 3 → K, ∑ i, ∑ k, star (a i k) * a i k = 0 → a = 0)
    (H : LieSubalgebra R (su3 R K hR)) (hH : H ≠ ⊤) : finrank R H ≤ 4 := by
  have h8 := finrank_su3 hR hfix hstar h2
  have hL := isRealForm_su3 hR hfix hstar h2 h3
  have : FiniteDimensional R (su3 R K hR) := finite_of_finrank_eq_succ h8
  have hV : finrank K (Fin 3 → K) = 3 := by simp
  have h2R : (2 : R) ≠ 0 := fun h => h2 (by
    rw [← map_ofNat (algebraMap R K), h, map_zero])
  -- the invariant form is `-tr (x y)`, which has its values in `R`
  obtain ⟨ρ, hρ⟩ := LinearMap.exists_leftInverse_of_injective (Algebra.linearMap R K)
    (LinearMap.ker_eq_bot.2 (algebraMap R K).injective)
  have hρ' : ∀ r : R, ρ (algebraMap R K r) = r := fun r => LinearMap.congr_fun hρ r
  let B : LinearMap.BilinForm R (su3 R K hR) := LinearMap.mk₂ R (fun x y => -ρ (tr (x.1 * y.1)))
    (fun x x' y => by
      change -ρ (tr ((x.1 + x'.1) * y.1)) = _
      rw [add_mul, map_add, map_add, neg_add])
    (fun c x y => by
      change -ρ (tr ((c • x.1) * y.1)) = _
      rw [smul_mul_assoc, ← algebraMap_smul K c, map_smul, algebraMap_smul, map_smul, smul_neg])
    (fun x y y' => by
      change -ρ (tr (x.1 * (y.1 + y'.1))) = _
      rw [mul_add, map_add, map_add, neg_add])
    (fun c x y => by
      change -ρ (tr (x.1 * (c • y.1))) = _
      rw [mul_smul_comm, ← algebraMap_smul K c, map_smul, algebraMap_smul, map_smul, smul_neg])
  have hB : ∀ x y, B x y = -ρ (tr (x.1 * y.1)) := fun x y => rfl
  have hcomm : ∀ x y : su3 R K hR, ⁅x, y⁆ = 0 → x.1 * y.1 = y.1 * x.1 := fun x y h =>
    sub_eq_zero.1 (congrArg Subtype.val h)
  have hmap : ∀ W : Submodule R (su3 R K hR),
      finrank R (W.map (su3 R K hR).toSubmodule.subtype) = finrank R W := fun W =>
    Submodule.finrank_map_subtype_eq _ W
  have hle : ∀ W : Submodule R (su3 R K hR),
      W.map (su3 R K hR).toSubmodule.subtype ≤ (su3 R K hR).toSubmodule := fun W => by
    rintro _ ⟨x, _, rfl⟩
    exact x.2
  refine finrank_subalgebra_le (B := B) h2R (fun x y => ?_) (fun x y z => ?_) (fun x hx => ?_) h8
    (fun z hz => ?_) (fun W hW => ?_) H hH
  · rw [hB, hB, tr_mul_comm]
  · change -ρ (tr ((x.1 * y.1 - y.1 * x.1) * z.1)) = - -ρ (tr (y.1 * (x.1 * z.1 - z.1 * x.1)))
    have h1 : tr (x.1 * y.1 * z.1) = tr (y.1 * z.1 * x.1) := by rw [mul_assoc, tr_mul_comm]
    have h4 : tr ((x.1 * y.1 - y.1 * x.1) * z.1) = -tr (y.1 * (x.1 * z.1 - z.1 * x.1)) := by
      rw [sub_mul, mul_sub, map_sub, map_sub, h1, mul_assoc, mul_assoc, neg_sub]
    rw [h4, map_neg]
  · have h1 : tr (x.1 * x.1) = -∑ i, ∑ k, star (entry i k x.1) * entry i k x.1 := by
      rw [tr_apply, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [entry_mul, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [x.2.1, neg_mul, neg_neg, mul_comm]
    obtain ⟨r, hr⟩ := hfix (∑ i, ∑ k, star (entry i k x.1) * entry i k x.1) (by
      rw [star_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [star_sum]
      exact Finset.sum_congr rfl fun k _ => by rw [star_mul', star_star, mul_comm])
    rw [hB, h1, map_neg, neg_neg, ← hr, hρ'] at hx
    rw [hx, map_zero] at hr
    have h4 := hpos (fun i k => entry i k x.1) hr.symm
    exact Subtype.ext (entry_ext fun i k => (congrFun (congrFun h4 i) k).trans (map_zero _).symm)
  · rw [← hmap]
    refine hL.finrank_centralizer_le_four hV z.2 (fun h => hz (Subtype.ext h)) (hle _) ?_
    rintro _ ⟨x, hx, rfl⟩
    exact hcomm x z (hx z (Submodule.mem_span_singleton_self z))
  · rw [← hmap]
    refine hL.finrank_centralizer_le_one hV h2 (hle W) (by rw [hmap, hW]) (hle _) ?_
    rintro _ ⟨x, hx, rfl⟩ _ ⟨w, hw, rfl⟩
    exact hcomm x w (hx w hw)

end MathlibExt.ThreeSymmetric.Commutant
