import QOU.MassTheory.ColouredJonesStateSumHolonomic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Integer
import Mathlib.Algebra.MonoidAlgebra.MapDomain

/-!
# The coloured Jones function over `ℤ[q^{±1}]`

The framing-corrected coloured Jones function of a link diagram code `D` takes values in
`ℤ[q^{±1}]`, `q = s²` (`normValue_mem`), and it satisfies a nonzero linear q-difference equation with
coefficients in `ℤ[q^{±1}][Q]`, `Q = qⁿ` (`cj_isQHolonomic`). This is Theorem 1 of Garoufalidis and
Lê, for the polynomial `cj D n ∈ ℤ[q^{±1}]` that the state sum defines (`cj_spec`), an invariant
under Reidemeister moves (`cj_eq`).

* **Integrality.** In the entries of `Ř^{±1}` the q-factorials combine into q-binomial coefficients
  and products of q-integers. Each entry is `s^{−d}` times an element of `ℤ[q^{±1}]`, and the framing
  factor `s^{−d(d+2)w}`, `w` the writhe, absorbs the odd powers of `s`, because `w` has the parity of
  the number of crossings.
* **Descent.** An equation over the field `ℚ(s)` gives one over `ℤ[q^{±1}]`: apply a linear functional
  over the field of fractions of `ℤ[q^{±1}]` that does not kill one of the coefficients, and clear
  denominators (`IsQHolonomic.descend`).

-- Ref: [garoufalidis-le-2005] Garoufalidis, Lê, "The colored Jones function is q-holonomic", Thm 1
-- Block: prop:coloured-jones-q-holonomic
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.StateSumHolonomic

open QHolonomic
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open QOU.Mass.QuantumSl2.LinkDiagramRing
open QOU.MassTheory.ColouredJonesQHolonomic
open PLDiagram

/-! ### Descent of a q-difference equation to a subring -/

/-- **Descent.** If the image of `J` in a field satisfies a nonzero q-difference equation, so does
`J` over the domain where it takes its values. -/
theorem IsQHolonomic.descend {A K : Type*} [CommRing A] [IsDomain A] [Field K] (φ : A →+* K)
    (hφ : Function.Injective φ) {q : A} {J : ℕ → A}
    (h : IsQHolonomic K (φ q) fun n => φ (J n)) : IsQHolonomic A q J := by
  letI : Algebra A K := φ.toAlgebra
  haveI : FaithfulSMul A K := (faithfulSMul_iff_algebraMap_injective A K).2 hφ
  letI : Algebra (FractionRing A) K := FractionRing.liftAlgebra A K
  haveI : IsScalarTower A (FractionRing A) K := FractionRing.isScalarTower_liftAlgebra A K
  obtain ⟨P, hP⟩ := h
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  obtain ⟨a₀, ha₀⟩ : ∃ a, (P.coeff j₀).coeff a ≠ 0 := by
    by_contra hn
    push_neg at hn
    exact hj₀ (Polynomial.ext fun a => by rw [hn a, Polynomial.coeff_zero])
  obtain ⟨l, hl⟩ : ∃ l : Module.Dual (FractionRing A) K, l ((P.coeff j₀).coeff a₀) ≠ 0 := by
    by_contra hn
    push_neg at hn
    exact ha₀ ((Module.forall_dual_apply_eq_zero_iff (FractionRing A) _).1 hn)
  let N := (∑ j, (P.coeff j).natDegree) + a₀ + 1
  have hN : ∀ j, (P.coeff j).natDegree < N := fun j => by
    have : (P.coeff j).natDegree ≤ ∑ j, (P.coeff j).natDegree :=
      Finset.single_le_sum (f := fun j => (P.coeff j).natDegree) (fun _ _ => Nat.zero_le _)
        (Finset.mem_univ j)
    simp only [N]; omega
  obtain ⟨⟨b, hb⟩, hint⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors A)
    (Finset.univ : Finset (Fin (P.order + 1) × Fin N)) fun x => l ((P.coeff x.1).coeff x.2)
  choose v hv using fun x => hint x (Finset.mem_univ x)
  have hv' : ∀ x, algebraMap A (FractionRing A) (v x)
      = algebraMap A (FractionRing A) b * l ((P.coeff x.1).coeff x.2) := fun x =>
    (hv x).trans (Algebra.smul_def _ _)
  refine ⟨⟨P.order, P.order_pos, fun j => ∑ a : Fin N, Polynomial.monomial a (v (j, a)), j₀, ?_⟩,
    fun n => ?_⟩
  · intro h0
    have h1 := congrArg (fun p => Polynomial.coeff p a₀) h0
    simp only [Polynomial.finset_sum_coeff, Polynomial.coeff_monomial, Polynomial.coeff_zero] at h1
    rw [Finset.sum_eq_single (⟨a₀, by simp only [N]; omega⟩ : Fin N)
      (fun a _ ha => if_neg fun h => ha (Fin.ext h)) (fun h => absurd (Finset.mem_univ _) h),
      if_pos rfl] at h1
    have h2 := hv' (j₀, ⟨a₀, by simp only [N]; omega⟩)
    rw [h1, map_zero] at h2
    rcases mul_eq_zero.1 h2.symm with h3 | h3
    · exact nonZeroDivisors.ne_zero hb
        ((map_eq_zero_iff _ (IsFractionRing.injective A (FractionRing A))).1 h3)
    · exact hl h3
  · apply IsFractionRing.injective A (FractionRing A)
    have h1 := congrArg l (hP n)
    unfold QDiffOp.act at h1 ⊢
    rw [map_zero, map_sum] at h1
    refine Eq.trans ?_ ((congrArg (algebraMap A (FractionRing A) b * ·) h1).trans
      ((mul_zero _).trans (map_zero _).symm))
    beta_reduce
    rw [map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Polynomial.eval_finset_sum, Polynomial.eval_eq_sum_range' (hN j), Finset.sum_mul,
      Finset.sum_mul, map_sum, map_sum, Finset.mul_sum, ← Fin.sum_univ_eq_sum_range (fun a =>
        algebraMap A (FractionRing A) b * l ((P.coeff j).coeff a * (φ q ^ n) ^ a * φ (J (n + j))))]
    refine Finset.sum_congr rfl fun a _ => ?_
    have h2 : (P.coeff j).coeff a * (φ q ^ n) ^ (a : ℕ) * φ (J (n + j))
        = (algebraMap A (FractionRing A) ((q ^ n) ^ (a : ℕ) * J (n + j)))
          • (P.coeff j).coeff a := by
      rw [Algebra.smul_def, ← IsScalarTower.algebraMap_apply A (FractionRing A) K]
      change _ = φ _ * _
      rw [map_mul, map_pow, map_pow]; ring
    rw [h2, map_smul, smul_eq_mul, Polynomial.eval_monomial, mul_assoc, map_mul, hv' (j, a)]
    ring

/-! ### Integrality -/

section Integrality

variable {K : Type*} [Field K] {s : K} (h : NR s) (B : Subring K) (hB : s ^ 2 ∈ B)
  (hB' : s⁻¹ ^ 2 ∈ B)

include h hB hB'

omit h in
lemma even_zpow_mem {n : ℤ} (hn : Even n) : s ^ n ∈ B := by
  obtain ⟨k, rfl⟩ := hn
  rw [← two_mul, zpow_mul]
  rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
  · rw [zpow_natCast]; exact pow_mem (by exact_mod_cast hB) m
  · rw [zpow_neg, zpow_natCast, ← inv_pow]
    refine pow_mem ?_ m
    rw [← inv_zpow]; exact_mod_cast hB'

omit h in
lemma dq_mem : dq s ∈ B := sub_mem hB hB'

omit h in
lemma qint_mem (k : ℕ) : qintOf (s ^ 2) (s⁻¹ ^ 2) k ∈ B :=
  sum_mem fun i _ => mul_mem (pow_mem hB i) (pow_mem hB' _)

omit h in
lemma qfact_mem (k : ℕ) : qfactOf (s ^ 2) (s⁻¹ ^ 2) k ∈ B :=
  prod_mem fun i _ => qint_mem B hB hB' (i + 1)

omit h in
lemma qf_mem (m : ℤ) : qf s m ∈ B := by
  unfold qf; split_ifs
  · exact qfact_mem B hB hB' _
  · exact zero_mem B

omit hB hB' in
/-- `[m + n] = s^{2n}[m] + s^{−2m}[n]`. -/
lemma qint_add (m n : ℕ) : qintOf (s ^ 2) (s⁻¹ ^ 2) (m + n)
    = (s ^ 2) ^ n * qintOf (s ^ 2) (s⁻¹ ^ 2) m + (s⁻¹ ^ 2) ^ m * qintOf (s ^ 2) (s⁻¹ ^ 2) n := by
  have hd : s ^ 2 - s⁻¹ ^ 2 ≠ 0 := dq_ne_zero h
  apply mul_right_cancel₀ hd
  rw [add_mul, mul_assoc, mul_assoc, qintOf_mul_sub, qintOf_mul_sub, qintOf_mul_sub]
  ring

/-- **The q-binomial coefficients lie in `B`.** -/
lemma binom_mem : ∀ N m n : ℕ, m + n = N → qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + n)
    * ((qfactOf (s ^ 2) (s⁻¹ ^ 2) m)⁻¹ * (qfactOf (s ^ 2) (s⁻¹ ^ 2) n)⁻¹) ∈ B := by
  intro N
  induction N with
  | zero =>
    intro m n hmn
    obtain ⟨rfl, rfl⟩ : m = 0 ∧ n = 0 := by omega
    simp [qfactOf]
  | succ N ih =>
    intro m n hmn
    have hf := qfactOf_ne_zero h
    rcases m with _ | m
    · have := hf n
      rw [zero_add, show qfactOf (s ^ 2) (s⁻¹ ^ 2) 0 = 1 by simp [qfactOf], inv_one, one_mul,
        mul_inv_cancel₀ this]
      exact one_mem B
    · rcases n with _ | n
      · have := hf (m + 1)
        rw [add_zero, show qfactOf (s ^ 2) (s⁻¹ ^ 2) 0 = 1 by simp [qfactOf], inv_one, mul_one,
          mul_inv_cancel₀ this]
        exact one_mem B
      · have h1 := ih m (n + 1) (by omega)
        have h2 := ih (m + 1) n (by omega)
        have e : qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + 1 + (n + 1))
            * ((qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + 1))⁻¹ * (qfactOf (s ^ 2) (s⁻¹ ^ 2) (n + 1))⁻¹)
            = (s ^ 2) ^ (n + 1) * (qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + (n + 1))
              * ((qfactOf (s ^ 2) (s⁻¹ ^ 2) m)⁻¹ * (qfactOf (s ^ 2) (s⁻¹ ^ 2) (n + 1))⁻¹))
            + (s⁻¹ ^ 2) ^ (m + 1) * (qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + 1 + n)
              * ((qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + 1))⁻¹ * (qfactOf (s ^ 2) (s⁻¹ ^ 2) n)⁻¹)) := by
          have a1 : qintOf (s ^ 2) (s⁻¹ ^ 2) (m + 1) ≠ 0 := fun h0 =>
            hf (m + 1) (by rw [qfactOf_succ, h0, mul_zero])
          have a2 : qintOf (s ^ 2) (s⁻¹ ^ 2) (n + 1) ≠ 0 := fun h0 =>
            hf (n + 1) (by rw [qfactOf_succ, h0, mul_zero])
          have b1 : (qfactOf (s ^ 2) (s⁻¹ ^ 2) m)⁻¹
              = qintOf (s ^ 2) (s⁻¹ ^ 2) (m + 1) * (qfactOf (s ^ 2) (s⁻¹ ^ 2) (m + 1))⁻¹ := by
            rw [qfactOf_succ, mul_inv, mul_left_comm, mul_inv_cancel₀ a1, mul_one]
          have b2 : (qfactOf (s ^ 2) (s⁻¹ ^ 2) n)⁻¹
              = qintOf (s ^ 2) (s⁻¹ ^ 2) (n + 1) * (qfactOf (s ^ 2) (s⁻¹ ^ 2) (n + 1))⁻¹ := by
            rw [qfactOf_succ, mul_inv, mul_left_comm, mul_inv_cancel₀ a2, mul_one]
          rw [b1, b2, show m + 1 + (n + 1) = m + 1 + n + 1 by omega, qfactOf_succ,
            show m + 1 + n + 1 = m + 1 + (n + 1) by omega, qint_add h (m + 1) (n + 1),
            show m + (n + 1) = m + 1 + n by omega]
          ring
        rw [e]
        exact add_mem (mul_mem (pow_mem hB _) h1) (mul_mem (pow_mem hB' _) h2)

lemma bin_mem (m n : ℤ) : qf s (m + n) * (iqf s m * iqf s n) ∈ B := by
  by_cases hm : 0 ≤ m
  · by_cases hn : 0 ≤ n
    · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hm
      obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
      rw [iqf_natCast, iqf_natCast, ← Nat.cast_add, qf_natCast]
      exact binom_mem h B hB hB' _ m n rfl
    · rw [show iqf s n = 0 from if_neg hn, mul_zero, mul_zero]; exact zero_mem B
  · rw [show iqf s m = 0 from if_neg hm, zero_mul, mul_zero]; exact zero_mem B

omit hB hB' in
lemma qf_mul_iqf {m : ℤ} (hm : 0 ≤ m) : qf s m * iqf s m = 1 := by
  obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hm
  rw [qf_natCast, iqf_natCast, mul_inv_cancel₀ (qfactOf_ne_zero h m)]

/-- `[m + n]!/[m]! ∈ B`. -/
lemma quot_mem (m n : ℤ) (hn : 0 ≤ n) : qf s (m + n) * iqf s m ∈ B := by
  have := mul_mem (bin_mem h B hB hB' m n) (qf_mem B hB hB' n)
  convert this using 1
  linear_combination (-(qf s (m + n) * iqf s m)) * qf_mul_iqf h hn

omit h in
lemma dq_zpow_mem {n : ℤ} (hn : 0 ≤ n) : dq s ^ n ∈ B := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
  rw [zpow_natCast]; exact pow_mem (dq_mem B hB hB') n

omit h hB hB' in
lemma neg_one_zpow_mem (n : ℤ) : (-1 : K) ^ n ∈ B := by
  rcases Int.even_or_odd n with hn | hn
  · rw [hn.neg_one_zpow]; exact one_mem B
  · rw [hn.neg_one_zpow]; exact neg_mem (one_mem B)

/-- `s^d Ř_{ab,xy} ∈ B`. -/
lemma rz_mem (d a b x y : ℤ) : s ^ d * rz s d a b x y ∈ B := by
  by_cases h1 : a + b = x + y
  · by_cases h2 : 0 ≤ a - y
    · have e1 : d - b = d - x + (a - y) := by omega
      have e2 : a = y + (a - y) := by omega
      have h3 := bin_mem h B hB hB' (d - x) (a - y)
      have h4 := quot_mem h B hB hB' y (a - y) h2
      rw [← e1] at h3
      rw [← e2] at h4
      have h5 : s ^ (d + (d - 2 * b) * (d - 2 * a)) ∈ B := even_zpow_mem B hB hB' (by
        have : d + (d - 2 * b) * (d - 2 * a) = d * (d + 1) + 2 * (2 * a * b - d * (a + b)) := by ring
        rw [this]; exact (Int.even_mul_succ_self d).add (even_two_mul _))
      have h6 : s ^ (tri (a - y) + tri (a - y)) ∈ B := even_zpow_mem B hB hB' ⟨_, rfl⟩
      rw [zpow_add₀ h.1] at h5 h6
      have := mul_mem (mul_mem (mul_mem h5 h6) (dq_zpow_mem B hB hB' h2)) (mul_mem h3 h4)
      convert this using 1
      rw [rz, if_pos h1]; ring
    · rw [rz, show iqf s (a - y) = 0 from if_neg h2]
      simp only [mul_zero, zero_mul]; exact zero_mem B
  · rw [rz, if_neg h1]; simp only [mul_zero, zero_mul]; exact zero_mem B

/-- `s^d (Ř⁻¹)_{ab,xy} ∈ B` for labels in the range `0, …, d`. -/
lemma rzi_mem {d a b x y : ℤ} (hb : b ≤ d) (hx : x ≤ d) : s ^ d * rzi s d a b x y ∈ B := by
  by_cases h1 : d - x + a = y + (d - b)
  · by_cases h2 : 0 ≤ b - x
    · have e1 : b = x + (b - x) := by omega
      have e2 : d - a = d - y + (b - x) := by omega
      have h3 := bin_mem h B hB hB' x (b - x)
      have h4 := quot_mem h B hB hB' (d - y) (b - x) h2
      rw [← e1] at h3
      rw [← e2] at h4
      have h5 : s ^ (d + (d - 2 * a) * (d - 2 * (d - x))) ∈ B := even_zpow_mem B hB hB' (by
        have : d + (d - 2 * a) * (d - 2 * (d - x))
            = d * (d + 1) + 2 * (d * x - d * d - a * d - 2 * a * x + 2 * a * d) := by ring
        rw [this]; exact (Int.even_mul_succ_self d).add (even_two_mul _))
      have h6 : s ^ (tri (b - x) + tri (b - x)) ∈ B := even_zpow_mem B hB hB' ⟨_, rfl⟩
      have h7 : s ^ (-2 * (d - x) * (d - (d - x) - 1)) ∈ B := even_zpow_mem B hB hB'
        ⟨-(d - x) * (d - (d - x) - 1), by ring⟩
      have h8 : s ^ (2 * (d - b) * (d - (d - b) - 1)) ∈ B := even_zpow_mem B hB hB'
        ⟨(d - b) * (d - (d - b) - 1), by ring⟩
      rw [zpow_add₀ h.1] at h5 h6
      have := mul_mem (mul_mem (mul_mem (mul_mem h5 h6) (dq_zpow_mem B hB hB' h2))
        (mul_mem h3 h4)) (mul_mem (mul_mem (neg_one_zpow_mem B (d - x)) h7)
          (mul_mem (neg_one_zpow_mem B (d - b)) h8))
      convert this using 1
      have k1 := qf_mul_iqf h (sub_nonneg.2 hx)
      have k2 := qf_mul_iqf h (sub_nonneg.2 hb)
      rw [rzi, rz, if_pos h1, icz, cz, show d - x - (d - b) = b - x by ring,
        show d - (d - x) = x by ring, show d - (d - b) = b by ring]
      linear_combination (s ^ d * (-1) ^ (d - x) * s ^ (-2 * (d - x) * (x - 1)) * iqf s x
        * (-1) ^ (d - b) * s ^ (2 * (d - b) * (b - 1)) * qf s b
        * s ^ ((d - 2 * a) * (d - 2 * (d - x)))
        * (s ^ tri (b - x) * s ^ tri (b - x) * dq s ^ (b - x) * iqf s (b - x))
        * (qf s (d - a) * iqf s (d - y))) * (qf s (d - b) * iqf s (d - b) * k1 + k2)
    · rw [rzi, rz, show iqf s (d - x - (d - b)) = 0 from if_neg (by omega)]
      simp only [mul_zero, zero_mul]; exact zero_mem B
  · rw [rzi, rz, if_neg h1]; simp only [mul_zero, zero_mul]; exact zero_mem B

/-- **Integrality.** The framing-corrected coloured Jones function of every link diagram code lies in
every subring of `K` that contains `q^{±1}`, `q = s²`. -/
theorem normValue_mem {si : K} (hsi : s * si = 1) (d : ℕ) (D : Bundled) :
    normValue (rModelOf s si hsi d) (thetaUOf s si hsi d) D ∈ B := by
  obtain rfl : si = s⁻¹ := eq_inv_of_mul_eq_one_right hsi
  have hθ : (((thetaUOf s s⁻¹ hsi d)⁻¹ ^ writhe D.code : Kˣ) : K)
      = s ^ (-((d : ℤ) * (d + 2)) * writhe D.code) := by
    rw [thetaUOf, ← zpow_neg, ← zpow_mul, coe_sUnit_zpow, zpowOf_eq]
  have hpar : ∀ xs : Multiset (Crossing D.E),
      Even ((xs.map fun x => if x.pos then (1 : ℤ) else -1).sum + Multiset.card xs) := by
    intro xs
    induction xs using Multiset.induction_on with
    | empty => simp
    | cons x xs ih =>
      obtain ⟨k, hk⟩ := ih
      rw [Multiset.map_cons, Multiset.sum_cons, Multiset.card_cons]
      push_cast
      split_ifs
      · exact ⟨k + 1, by linarith⟩
      · exact ⟨k, by linarith⟩
  rw [normValue, hθ, value, Finset.mul_sum]
  refine sum_mem fun L _ => ?_
  rw [← wz_eq_weight h hsi]
  have hx : ∀ xs : Multiset (Crossing D.E), s ^ ((d : ℤ) * Multiset.card xs)
      * (xs.map fun x => xz s d x fun e => ((L e : ℕ) : ℤ)).prod ∈ B := by
    intro xs
    induction xs using Multiset.induction_on with
    | empty => simp
    | cons x xs ih =>
      rw [Multiset.map_cons, Multiset.prod_cons, Multiset.card_cons]
      have h1 : s ^ (d : ℤ) * xz s d x (fun e => ((L e : ℕ) : ℤ)) ∈ B := by
        unfold xz
        split_ifs
        · exact rz_mem h B hB hB' _ _ _ _ _
        · have := fun e => (L e).2
          exact rzi_mem h B hB hB' (show ((L x.oin : ℕ) : ℤ) ≤ d by have := this x.oin; omega)
            (show ((L x.oout : ℕ) : ℤ) ≤ d by have := this x.oout; omega)
      have := mul_mem h1 ih
      convert this using 1
      push_cast
      rw [mul_add, mul_one, zpow_add₀ h.1]; ring
  have hj : (D.code.js.map fun j => jz s d j fun e => ((L e : ℕ) : ℤ)).prod ∈ B := by
    refine Subring.multiset_prod_mem _ _ fun c hc => ?_
    obtain ⟨j, _, rfl⟩ := Multiset.mem_map.1 hc
    refine mul_mem ?_ (even_zpow_mem B hB hB' ⟨(d - 2 * ((L j.1 : ℕ) : ℤ)) * j.2.2, by ring⟩)
    split_ifs
    exacts [one_mem B, zero_mem B]
  have he : ∏ e, ez (K := K) d D.code e (fun e => ((L e : ℕ) : ℤ)) ∈ B := by
    refine prod_mem fun e _ => ?_
    unfold ez uf
    refine mul_mem ?_ (mul_mem ?_ ?_) <;> split_ifs <;>
      first | exact one_mem B | exact zero_mem B
  have hs : s ^ (-((d : ℤ) * (d + 2)) * writhe D.code - d * Multiset.card D.code.xs) ∈ B := by
    refine even_zpow_mem B hB hB' ?_
    obtain ⟨k, hk⟩ := hpar D.code.xs
    obtain ⟨m, hm⟩ := Int.even_mul_succ_self (d : ℤ)
    refine ⟨-(d * k) - m * writhe D.code, ?_⟩
    have hk' : (Multiset.card D.code.xs : ℤ) = k + k - writhe D.code := by
      rw [← hk, writhe]; ring
    rw [hk']
    linear_combination (-(writhe D.code)) * hm
  have := mul_mem hs (mul_mem (mul_mem (hx D.code.xs) hj) he)
  convert this using 1
  rw [wz, zpow_sub₀ h.1]
  have : s ^ ((d : ℤ) * Multiset.card D.code.xs) ≠ 0 := zpow_ne_zero _ h.1
  rw [div_eq_mul_inv]
  linear_combination (-(s ^ (-((d : ℤ) * (d + 2)) * writhe D.code)
    * ((D.code.xs.map fun x => xz s d x fun e => ((L e : ℕ) : ℤ)).prod
      * (D.code.js.map fun j => jz s d j fun e => ((L e : ℕ) : ℤ)).prod
      * ∏ e, ez (K := K) d D.code e (fun e => ((L e : ℕ) : ℤ))))) * inv_mul_cancel₀ this

end Integrality

/-! ### The coloured Jones function in `ℤ[q^{±1}]` -/

section Laurent

universe u

open LaurentPolynomial

/-- `ℤ[q^{±1}]`. -/
abbrev Zq := LaurentPolynomial ℤ

/-- The field `ℚ(s)`, as the field of fractions of `ℤ[s^{±1}]`. -/
abbrev Qs := FractionRing Zq

/-- `s ∈ ℚ(s)`. -/
noncomputable def sq : Qs := algebraMap Zq Qs (T 1)

lemma algebraMap_T (n : ℤ) : algebraMap Zq Qs (T n) = sq ^ n := by
  have hu : ∀ m : ℕ, algebraMap Zq Qs (T (m : ℤ)) = sq ^ m := fun m => by
    rw [sq, ← map_pow, T_pow]; simp
  rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
  · rw [hu, zpow_natCast]
  · rw [zpow_neg, zpow_natCast]
    refine eq_inv_of_mul_eq_one_left ?_
    rw [← hu, ← map_mul, ← T_add]; simp

lemma nr_sq : NR sq := by
  have hT : ∀ m n : ℤ, sq ^ m = sq ^ n → m = n := fun m n h => by
    rw [← algebraMap_T, ← algebraMap_T] at h
    have h1 := IsFractionRing.injective Zq Qs h
    exact AddMonoidAlgebra.single_left_injective (one_ne_zero (α := ℤ)) h1
  refine ⟨fun h0 => ?_, fun m hm h1 => hm (hT m 0 (by rw [h1, zpow_zero]))⟩
  have := hT 1 2 (by rw [h0, zero_zpow _ one_ne_zero, zero_zpow _ two_ne_zero])
  omega

/-- `ℤ[q^{±1}] → ℚ(s)`, `q ↦ s²`. -/
noncomputable def qToS : Zq →+* Qs :=
  (algebraMap Zq Qs).comp (AddMonoidAlgebra.mapDomainRingHom ℤ (AddMonoidHom.mulLeft (2 : ℤ)))

lemma qToS_T (n : ℤ) : qToS (T n) = sq ^ (2 * n) := by
  rw [← algebraMap_T, qToS, RingHom.comp_apply]
  congr 1
  exact AddMonoidAlgebra.mapDomain_single

lemma qToS_injective : Function.Injective qToS :=
  (IsFractionRing.injective Zq Qs).comp (AddMonoidAlgebra.mapDomain_injective fun a b h => by
    have : (2 : ℤ) * a = 2 * b := h
    omega)

lemma sq_mul_inv : sq * sq⁻¹ = 1 := mul_inv_cancel₀ nr_sq.1

/-- The framing-corrected coloured Jones function over `ℚ(s)`. -/
noncomputable def cjField (D : Bundled.{u}) (d : ℕ) : Qs :=
  normValue (rModelOf sq sq⁻¹ sq_mul_inv d) (thetaUOf sq sq⁻¹ sq_mul_inv d) D

theorem cjField_mem (D : Bundled.{u}) (d : ℕ) : ∃ p : Zq, qToS p = cjField D d := by
  have h := normValue_mem nr_sq qToS.range
    ⟨T 1, by rw [qToS_T]; exact_mod_cast rfl⟩
    ⟨T (-1), by rw [qToS_T, inv_pow, ← zpow_natCast, ← zpow_neg]; norm_num⟩ sq_mul_inv d D
  exact h

/-- **The coloured Jones function** `J_D(d) ∈ ℤ[q^{±1}]`, coloured by the representation of dimension
`d + 1`, framing-corrected. Its value at the unknot is `[d + 1]` (`cj_unknot`). -/
noncomputable def cj (D : Bundled.{u}) (d : ℕ) : Zq := (cjField_mem D d).choose

/-- `cj` is the state sum. -/
theorem cj_spec (D : Bundled.{u}) (d : ℕ) : qToS (cj D d) = cjField D d :=
  (cjField_mem D d).choose_spec

/-- The round circle: one edge, joined to itself by one full turn. -/
def unknotDiagram : Bundled.{u} where
  E := PUnit
  code := ⟨0, {(PUnit.unit, PUnit.unit, 1)}⟩

/-- **The value at the unknot** is the quantum dimension `[d + 1] = q^d + q^{d-2} + ⋯ + q^{-d}`. -/
theorem cj_unknot (d : ℕ) :
    cj unknotDiagram.{u} d = ∑ r ∈ Finset.range (d + 1), T ((d : ℤ) - 2 * r) := by
  apply qToS_injective
  rw [cj_spec, cjField, normValue, map_sum]
  simp only [qToS_T]
  rw [Finset.sum_range fun r : ℕ => sq ^ (2 * ((d : ℤ) - 2 * r))]
  have hw : writhe unknotDiagram.{u}.code = 0 := by simp [writhe, unknotDiagram]
  rw [hw, zpow_zero, Units.val_one, one_mul]
  change ∑ L : PUnit → Fin (d + 1), _ = _
  rw [← (Equiv.funUnique PUnit (Fin (d + 1))).sum_comp]
  refine Finset.sum_congr rfl fun L _ => ?_
  have h1 := coe_qWtUOf_zpow sq sq⁻¹ sq_mul_inv d (L PUnit.unit) 1
  have h2 : ∏ e, uf (rModelOf sq sq⁻¹ sq_mul_inv d) unknotDiagram.{u}.code e L = 1 :=
    Finset.prod_eq_one fun e _ => if_pos
      (Or.inr ⟨_, Multiset.mem_singleton_self _, Or.inl (by cases e; rfl)⟩)
  unfold weight
  rw [h2, mul_one]
  simp only [xw, jw, unknotDiagram, Multiset.map_zero, Multiset.prod_zero, one_mul,
    Multiset.map_singleton, Multiset.prod_singleton, if_true]
  refine h1.trans ?_
  rw [mul_one, zpowOf_eq]
  rfl

/-- **`cj` is a Reidemeister invariant.** -/
theorem cj_eq {D D' : Bundled.{u}} (h : ReidemeisterEquiv D D') : cj D = cj D' := by
  funext d
  apply qToS_injective
  rw [cj_spec, cj_spec, cjField, cjField,
    normValue_eq (rModelOf_invariant sq sq⁻¹ sq_mul_inv (genericUnits nr_sq) d) h]

/-- **Garoufalidis–Lê, Theorem 1.** The coloured Jones function of every link diagram satisfies a
nonzero linear q-difference equation with coefficients in `ℤ[q^{±1}][Q]`, `Q = qⁿ`. -/
theorem cj_isQHolonomic (D : Bundled.{u}) : IsQHolonomic Zq (T 1) (cj D) := by
  refine IsQHolonomic.descend qToS qToS_injective ?_
  have h := isQHolonomic_normValue nr_sq sq_mul_inv D 2
  rw [show sq ^ (2 : ℤ) = qToS (T 1) by rw [qToS_T]; norm_num] at h
  convert h using 2 with d
  exact cj_spec D d

/-- The same, written out. -/
theorem cj_qDifference (D : Bundled.{u}) :
    ∃ (d : ℕ) (a : Fin (d + 1) → Polynomial Zq), 1 ≤ d ∧ (∃ j, a j ≠ 0) ∧
      ∀ n : ℕ, ∑ j, (a j).eval (T (n : ℤ)) * cj D (n + j) = 0 := by
  obtain ⟨P, hP⟩ := cj_isQHolonomic D
  refine ⟨P.order, P.coeff, P.order_pos, P.nontrivial, fun n => ?_⟩
  have := hP n
  unfold QDiffOp.act at this
  rw [T_pow] at this
  simpa using this

end Laurent

end QOU.Mass.QuantumSl2.StateSumHolonomic
