import QOU.BraidsAndKnots.FuchsianFormal
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Matrix.ToLin


/-!
# The `𝔤𝔩_n` residues of the KZ system: infinitesimal braid relations and non-resonance

Stage S1 of bean `qou-zoyv` (the Drinfeld category `D_ℏ`).

## Annihilating polynomial of `ad_A`

If `A` is annihilated by a split polynomial `p = ∏_i (X − a_i)`, then `ad_A = L_A − R_A` is
annihilated by `∏_{i,j} (X − (a_i − a_j))` (`aeval_adL_eq_zero`). The proof is the ideal
membership in two commuting variables: `p(x − y + a_j) − p(x)` is divisible by `a_j − y`, so
`∏_j p(x − y + a_j) ≡ ±∏_j (y − a_j) · (…) = ±q(y)(…)` modulo `p(x)`.

Consequently, if the roots are integer multiples of `c` and `c ∉ ℚ`, then `A` is non-resonant
(`nonResonant_of_int_roots`).

Base ring (§7c): the statements on annihilating polynomials hold over any commutative ring `K`;
`nonResonant_of_isUnit_sub` asks for the indicial values to be units, over any commutative ring;
`nonResonant_of_int_roots` gets those units from `c ∉ ℚ`, which needs a field. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S1)
-/

namespace QOU.KZ.GLnResidues

open Polynomial QOU.KZ.FuchsianFormal

section Annihilator

variable {K E : Type*} [CommRing K] [Ring E] [Algebra K E]

/-- **Two commuting operators annihilated by the same split polynomial.** If `x, y` commute and
`p = ∏_i (X − a_i)` kills both, then `∏_j ∏_i (X − (a_i − a_j))` kills `x − y`. -/
theorem aeval_sub_eq_zero_of_commute {ι : Type*} [Fintype ι] (a : ι → K) (x y : E)
    (hxy : Commute x y) (hx : aeval x (∏ i, (X - C (a i))) = 0)
    (hy : aeval y (∏ i, (X - C (a i))) = 0) :
    aeval (x - y) (∏ j, ∏ i, (X - C (a i - a j))) = 0 := by
  let s : Set E := {x, y}
  have hs : ∀ u ∈ s, ∀ v ∈ s, u * v = v * u := by
    intro u hu v hv
    rcases hu with rfl | hu <;> rcases hv with rfl | hv
    · rfl
    · rw [Set.mem_singleton_iff.1 hv]; exact hxy.eq
    · rw [Set.mem_singleton_iff.1 hu]; exact hxy.eq.symm
    · rw [Set.mem_singleton_iff.1 hu, Set.mem_singleton_iff.1 hv]
  haveI hcomm : IsMulCommutative (Algebra.adjoin K s) :=
    Algebra.isMulCommutative_adjoin K (fun u hu v hv _ => hs u hu v hv)
  letI : CommRing (Algebra.adjoin K s) :=
    { (Algebra.adjoin K s).toRing with mul_comm := fun a b => hcomm.is_comm.comm a b }
  let X' : Algebra.adjoin K s := ⟨x, Algebra.subset_adjoin (by simp [s])⟩
  let Y' : Algebra.adjoin K s := ⟨y, Algebra.subset_adjoin (by simp [s])⟩
  set p : K[X] := ∏ i, (X - C (a i))
  -- evaluation in the commutative subalgebra
  have ev : ∀ (f : K[X]) (z : Algebra.adjoin K s),
      aeval z f = (f.map (algebraMap K (Algebra.adjoin K s))).eval z := fun f z => by
    rw [aeval_def, eval_map]
  have hX' : aeval X' p = 0 := Subtype.ext (by rw [aeval_subalgebra_coe]; exact hx)
  have hY' : aeval Y' p = 0 := Subtype.ext (by rw [aeval_subalgebra_coe]; exact hy)
  set P := p.map (algebraMap K (Algebra.adjoin K s))
  have hPX : P.eval X' = 0 := by rw [← ev]; exact hX'
  -- for each `j`, `(Y' − a_j)` divides `P(X' − Y' + a_j)`
  have key : ∀ j, (Y' - algebraMap K _ (a j)) ∣ P.eval (X' - Y' + algebraMap K _ (a j)) := by
    intro j
    obtain ⟨g, hg⟩ := sub_dvd_eval_sub X' (X' - Y' + algebraMap K _ (a j)) P
    refine ⟨-g, ?_⟩
    have : P.eval X' - P.eval (X' - Y' + algebraMap K _ (a j)) =
        (Y' - algebraMap K _ (a j)) * g := by
      rw [hg]; congr 1; abel
    rw [hPX, zero_sub] at this
    rw [mul_neg, ← this, neg_neg]
  have hdvd_prod : ∀ u : Finset ι,
      (∏ j ∈ u, (Y' - algebraMap K _ (a j))) ∣
        (∏ j ∈ u, P.eval (X' - Y' + algebraMap K _ (a j))) := by
    intro u
    induction u using Finset.cons_induction with
    | empty => simp
    | cons j u hj ih =>
      rw [Finset.prod_cons, Finset.prod_cons]
      exact mul_dvd_mul (key j) ih
  have hprod : eval (X' - Y') ((∏ j, ∏ i, (X - C (a i - a j)) : K[X]).map
      (algebraMap K (Algebra.adjoin K s))) = ∏ j, P.eval (X' - Y' + algebraMap K _ (a j)) := by
    simp only [P, p, Polynomial.map_prod, eval_prod, Polynomial.map_sub, map_X, map_C, eval_sub,
      eval_X, eval_C, map_sub]
    refine Finset.prod_congr rfl fun j _ => Finset.prod_congr rfl fun i _ => by ring
  have hY'' : ∏ j, (Y' - algebraMap K _ (a j)) = 0 := by
    rw [← hY', ev]
    simp [p, Polynomial.map_prod, eval_prod]
  have hP0 : ∏ j, P.eval (X' - Y' + algebraMap K _ (a j)) = 0 := by
    have hd := hdvd_prod Finset.univ
    rwa [hY'', zero_dvd_iff] at hd
  have : aeval (X' - Y') (∏ j, ∏ i, (X - C (a i - a j))) = 0 := by
    rw [ev, hprod, hP0]
  have h2 := congrArg Subtype.val this
  rw [aeval_subalgebra_coe] at h2
  exact h2

/-- `L_A` and `R_A` are annihilated by every polynomial annihilating `A`. -/
theorem aeval_mulLeft (A : E) (f : K[X]) :
    aeval (LinearMap.mulLeft K A) f = LinearMap.mulLeft K (aeval A f) :=
  aeval_algHom_apply (Algebra.lmul K E) A f

theorem aeval_mulRight (A : E) (f : K[X]) :
    aeval (LinearMap.mulRight K A) f = LinearMap.mulRight K (aeval A f) := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => rw [map_add, map_add, hf, hg]; ext Z; simp [mul_add]
  | monomial n c =>
    ext Z
    simp [aeval_monomial, LinearMap.pow_mulRight, Algebra.smul_def, mul_assoc,
      Algebra.commutes]

/-- **Scaling the roots.** If `∏_i (S − m_i) = 0` then `∏_i (c S − m_i c) = 0`. -/
theorem aeval_smul_of_roots {ι : Type*} [Fintype ι] (m : ι → K) (c : K) (S : E)
    (hS : aeval S (∏ i, (X - C (m i))) = 0) :
    aeval (c • S) (∏ i, (X - C (m i * c))) = 0 := by
  have hcomp : (∏ i, (X - C (m i * c))).comp (C c * X) = C (c ^ Fintype.card ι) *
      ∏ i, (X - C (m i)) := by
    rw [prod_comp, Finset.card_univ.symm, map_pow, ← Finset.prod_const, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun i _ => ?_
    simp only [sub_comp, X_comp, C_comp, mul_sub, ← C_mul]
    ring_nf
  have hcS : aeval S (C c * X) = c • S := by
    rw [map_mul, aeval_C, aeval_X, Algebra.smul_def]
  rw [← hcS, ← aeval_comp, hcomp, map_mul, hS, mul_zero]

/-- In an algebra over a commutative ring: if `p(T) = 0` and `p(k)` is a unit, then `k − T` is a unit. -/
theorem isUnit_algebraMap_sub_of_aeval_of_isUnit (T : E) (p : K[X]) (hp : aeval T p = 0) (k : K)
    (hk : IsUnit (p.eval k)) : IsUnit (algebraMap K E k - T) := by
  obtain ⟨q, hq⟩ := X_sub_C_dvd_sub_C_eval (a := k) (p := p)
  have e1 := congrArg (aeval T) hq
  simp only [map_sub, map_mul, aeval_X, aeval_C, hp, zero_sub] at e1
  have hc : Commute (algebraMap K E k - T) (aeval T q) := by
    refine Commute.sub_left (Algebra.commutes k _) ?_
    have := Commute.map (Commute.all (X : K[X]) q) (aeval T)
    rwa [aeval_X] at this
  have key : IsUnit ((algebraMap K E k - T) * aeval T q) := by
    rw [show (algebraMap K E k - T) * aeval T q = algebraMap K E (p.eval k) by
      rw [← neg_neg (algebraMap K E (p.eval k)), e1]; noncomm_ring]
    exact hk.map (algebraMap K E)
  exact (hc.isUnit_mul_iff.1 key).1

/-- **Non-resonance from integer roots, over a commutative ring.** If `A` is killed by
`∏_i (X − m_i c)` with `m_i ∈ ℤ`, and `k − n c` is a unit for all integers `k ≥ 1` and `n`, then `A` is
non-resonant. -/
theorem nonResonant_of_int_roots_of_isUnit {ι : Type*} [Fintype ι] (m : ι → ℤ) (c : K)
    (hc : ∀ (k : ℕ) (n : ℤ), 0 < k → IsUnit ((k : K) - n * c)) (A : E)
    (hA : aeval A (∏ i, (X - C ((m i : K) * c))) = 0) : NonResonant A := by
  intro k hk
  have h := aeval_sub_eq_zero_of_commute (fun i => (m i : K) * c) _ _
    (LinearMap.commute_mulLeft_right (R := K) A A)
    (by rw [aeval_mulLeft, hA, LinearMap.mulLeft_zero_eq_zero])
    (by rw [aeval_mulRight, hA, LinearMap.mulRight_zero_eq_zero])
  have hu := isUnit_algebraMap_sub_of_aeval_of_isUnit _ _ h (k : K) <| by
    simp only [eval_prod, eval_sub, eval_X, eval_C]
    refine IsUnit.prod_univ_iff.2 fun j => IsUnit.prod_univ_iff.2 fun i => ?_
    have := hc k (m i - m j) hk
    rwa [Int.cast_sub, sub_mul] at this
  have e : indicial A k = ⇑(algebraMap K (Module.End K E) (k : K) -
      (LinearMap.mulLeft K A - LinearMap.mulRight K A)) := by
    funext X
    rw [LinearMap.sub_apply, Module.algebraMap_end_apply, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]
    rfl
  rw [e]
  exact (Module.End.isUnit_iff _).1 hu

end Annihilator

section FieldAnnihilator

variable {K E : Type*} [CommRing K] [Ring E] [Algebra K E]

/-- **Annihilator of `ad_A`.** If `∏_i (A − a_i) = 0`, then
`∏_j ∏_i (ad_A − (a_i − a_j)) = 0`. -/
theorem aeval_adL_eq_zero {ι : Type*} [Fintype ι] (a : ι → K) (A : E)
    (hA : aeval A (∏ i, (X - C (a i))) = 0) :
    aeval (adL (K := K) A) (∏ j, ∏ i, (X - C (a i - a j))) = 0 :=
  aeval_sub_eq_zero_of_commute a _ _ (LinearMap.commute_mulLeft_right A A)
    (by rw [aeval_mulLeft, hA, LinearMap.mulLeft_zero_eq_zero])
    (by rw [aeval_mulRight, hA, LinearMap.mulRight_zero_eq_zero])

/-- **Non-resonance over a commutative ring.** If `∏_i (A − a_i) = 0` and every
`k − (a_i − a_j)` with `k ≥ 1` is a unit, then `A` is non-resonant. -/
theorem nonResonant_of_isUnit_sub {ι : Type*} [Fintype ι] (a : ι → K) (A : E)
    (hA : aeval A (∏ i, (X - C (a i))) = 0)
    (hu : ∀ k : ℕ, 0 < k → ∀ i j, IsUnit ((k : K) - (a i - a j))) : NonResonant A := by
  refine nonResonant_of_aeval_of_isUnit (K := K) A _ (aeval_adL_eq_zero _ A hA) fun k hk => ?_
  simp only [eval_prod, eval_sub, eval_X, eval_C]
  exact IsUnit.prod_univ_iff.2 fun j => IsUnit.prod_univ_iff.2 fun i => hu k hk i j

/-- **Non-resonance from integer roots and an irrational coupling.** If `A` is killed by
`∏_i (X − m_i c)` with `m_i ∈ ℤ` and `c ∉ ℚ`, then `A` is non-resonant. Over a field, where
"nonzero" gives the units that `nonResonant_of_isUnit_sub` asks for. -/
theorem nonResonant_of_int_roots {K E : Type*} [Field K] [Ring E] [Algebra K E] [CharZero K]
    {ι : Type*} [Fintype ι] (m : ι → ℤ) (c : K)
    (hc : ∀ r : ℚ, (r : K) ≠ c) (A : E)
    (hA : aeval A (∏ i, (X - C ((m i : K) * c))) = 0) : NonResonant A := by
  refine nonResonant_of_aeval (K := K) A _ (aeval_adL_eq_zero _ A hA) fun k hk => ?_
  simp only [eval_prod, eval_sub, eval_X, eval_C]
  refine Finset.prod_ne_zero_iff.2 fun j _ => Finset.prod_ne_zero_iff.2 fun i _ => ?_
  intro h
  by_cases hm : m i - m j = 0
  · have : (k : K) = 0 := by
      have hm' : ((m i : K) - m j) = 0 := by exact_mod_cast hm
      linear_combination h + c * hm'
    exact (Nat.cast_ne_zero.2 hk.ne') this
  · apply hc ((k : ℚ) / ((m i - m j : ℤ) : ℚ))
    have hm' : ((m i - m j : ℤ) : K) ≠ 0 := by exact_mod_cast hm
    push_cast at hm' ⊢
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (((↑(m i) : K) - (↑(m j) : K))⁻¹) * h + (c) * (mul_inv_cancel₀ hm')

end FieldAnnihilator

/-! ### Sums of transpositions -/

section Transpositions

variable {R : Type*} [Ring R]

/-- Three involutions permuted by conjugation like the transpositions of `S₃`
(`ab = bc = ca`, `ac = cb = ba`): their sum `S` satisfies `S³ = 9 S`. -/
theorem sum_three_cube (a b c : R) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1)
    (h1 : a * b = b * c) (h2 : b * c = c * a) (h3 : a * c = c * b) (h4 : c * b = b * a) :
    (a + b + c) * (a + b + c) * (a + b + c) = 9 • (a + b + c) := by
  have hSq : (a + b + c) * (a + b + c) = 3 • 1 + 3 • (a * b) + 3 • (b * a) := by
    have e1 : b * c = a * b := h1.symm
    have e2 : c * a = a * b := h2.symm.trans h1.symm
    have e3 : a * c = b * a := h3.trans h4
    have e4 : c * b = b * a := h4
    simp only [add_mul, mul_add, ha, hb, hc, e1, e2, e3, e4]
    abel
  have hu : (a + b + c) * (a * b) = a + b + c := by
    have t1 : a * (a * b) = b := by rw [← mul_assoc, ha, one_mul]
    have t2 : b * (a * b) = c := by rw [h1, ← mul_assoc, hb, one_mul]
    have t3 : c * (a * b) = a := by rw [h1, h2, ← mul_assoc, hc, one_mul]
    rw [add_mul, add_mul, t1, t2, t3]; abel
  have hv : (a + b + c) * (b * a) = a + b + c := by
    have t1 : a * (b * a) = c := by rw [← h4, ← h3, ← mul_assoc, ha, one_mul]
    have t2 : b * (b * a) = a := by rw [← mul_assoc, hb, one_mul]
    have t3 : c * (b * a) = b := by rw [← h4, ← mul_assoc, hc, one_mul]
    rw [add_mul, add_mul, t1, t2, t3]; abel
  rw [mul_assoc, hSq, mul_add, mul_add, mul_smul_comm, mul_smul_comm, mul_smul_comm, hu, hv,
    mul_one]
  abel

/-- Two involutions satisfying the braid relation `aba = bab` (the transpositions `(12), (23)` of
`S₃`): their sum `Q` satisfies `Q⁴ + 4 = 5 Q²`, i.e. `(Q² − 1)(Q² − 4) = 0`. -/
theorem sum_two_quartic (a b : R) (ha : a * a = 1) (hb : b * b = 1)
    (hab : a * b * a = b * a * b) :
    (a + b) * (a + b) * ((a + b) * (a + b)) + 4 • 1 = 5 • ((a + b) * (a + b)) := by
  have hSq : (a + b) * (a + b) = 2 • 1 + a * b + b * a := by
    simp only [add_mul, mul_add, ha, hb]; abel
  have huu : a * b * (a * b) = b * a := by
    rw [← mul_assoc, hab, mul_assoc, hb, mul_one]
  have hvv : b * a * (b * a) = a * b := by
    rw [← mul_assoc, ← hab, mul_assoc, ha, mul_one]
  have huv : a * b * (b * a) = 1 := by rw [mul_assoc, ← mul_assoc b, hb, one_mul, ha]
  have hvu : b * a * (a * b) = 1 := by rw [mul_assoc, ← mul_assoc a, ha, one_mul, hb]
  rw [hSq]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, huu, hvv, huv,
    hvu, smul_add, smul_smul]
  abel

end Transpositions

/-! ### Permutations of tensor factors -/

section Perm

open Matrix (of of_apply one_apply mul_apply sum_apply mulVec toLin' toLin'_apply toLin'_mul toLin'_one)

/-- Concrete coordinate bridge for `FuchsianFormal.permEnd`: the permutation matrix of `σ`, whose
`j`-th column is the basis vector `e_{σ j}`, over any commutative ring. -/
def permMat (R : Type*) [CommRing R] {ι : Type*} [DecidableEq ι] (σ : ι → ι) : Matrix ι ι R :=
  of fun i j => if σ j = i then 1 else 0

theorem toLin'_permMat {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (σ : ι → ι) : toLin' (permMat R σ) = permEnd R σ := by
  apply LinearMap.ext; intro v; funext i
  rw [toLin'_apply]
  simp [mulVec, dotProduct, permMat]

theorem permMat_mul (R : Type*) [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (σ τ : ι → ι) : permMat R σ * permMat R τ = permMat R (σ ∘ τ) := by
  apply LinearMap.toMatrix'.symm.injective
  change toLin' (permMat R σ * permMat R τ) = toLin' (permMat R (σ ∘ τ))
  rw [toLin'_mul, toLin'_permMat, toLin'_permMat, toLin'_permMat]
  exact permEnd_mul R σ τ

theorem permMat_id (R : Type*) [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] :
    permMat R (id : ι → ι) = 1 := by
  apply LinearMap.toMatrix'.symm.injective
  change toLin' (permMat R (id : ι → ι)) = toLin' 1
  rw [toLin'_permMat, permEnd_id, toLin'_one]
  rfl

private abbrev TensorMat (R : Type*) (m n : ℕ) := Matrix (Fin m → Fin n) (Fin m → Fin n) R

variable (K : Type*) [CommRing K] (n : ℕ) {m : ℕ}

/-- The action of `σ ∈ S_m` on `V^{⊗m}`, `V = K^n`, as a matrix indexed by `Fin m → Fin n`
(column `x` is the basis vector `e_{x ∘ σ}`). -/
def permP (σ : Equiv.Perm (Fin m)) : TensorMat K m n :=
  permMat K (fun x => x ∘ σ)

theorem permP_mul (σ τ : Equiv.Perm (Fin m)) :
    permP K n σ * permP K n τ = permP K n (τ * σ) :=
  permMat_mul K _ _

theorem permP_one : permP K n (1 : Equiv.Perm (Fin m)) = 1 :=
  permMat_id K

theorem permP_mul_self_of_mul_self {σ : Equiv.Perm (Fin m)} (h : σ * σ = 1) :
    permP K n σ * permP K n σ = 1 := by
  rw [permP_mul, h, permP_one]

/-- The flip `P_{ij}` of the tensor legs `i` and `j`. -/
abbrev flipP (i j : Fin m) : TensorMat K m n :=
  permP K n (Equiv.swap i j)

theorem flipP_mul_self (i j : Fin m) : flipP K n i j * flipP K n i j = 1 :=
  permP_mul_self_of_mul_self K n (Equiv.swap_mul_self i j)

/-- The elementary matrix `E_{ab}` acting on tensor leg `i` of `V^{⊗m}`. -/
def legE (i : Fin m) (a b : Fin n) : TensorMat K m n :=
  of fun x y => if y i = b ∧ x = Function.update y i a then 1 else 0

/-- The split `𝔤𝔩_n` Casimir (trace form) on legs `i, j`: `t_{ij} = ∑_{a,b} E^{(i)}_{ab} E^{(j)}_{ba}`. -/
def casimirLeg (i j : Fin m) : TensorMat K m n :=
  ∑ a : Fin n, ∑ b : Fin n, legE K n i a b * legE K n j b a

/-- **The split Casimir on legs `i ≠ j` is the flip `P_{ij}`.** -/
theorem casimirLeg_eq_flipP {i j : Fin m} (hij : i ≠ j) :
    casimirLeg K n i j = flipP K n i j := by
  ext x z
  have hs : ∀ f : Fin n → TensorMat K m n, (∑ a, f a) x z = ∑ a, f a x z := fun f => sum_apply x z _ f
  simp only [casimirLeg, hs, legE, mul_apply, of_apply, permP, permMat, flipP]
  simp only [mul_ite, mul_one, mul_zero, ite_and]
  simp only [Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_eq, Finset.sum_ite_eq',
    Finset.mem_univ, if_true, Function.update_of_ne hij]
  have : Function.update (Function.update z j (z i)) i (z j) = z ∘ Equiv.swap i j := by
    funext k
    by_cases hki : k = i
    · subst hki; simp [Equiv.swap_apply_left]
    · by_cases hkj : k = j
      · subst hkj; simp [Function.update_of_ne hki, Equiv.swap_apply_right]
      · simp [Function.update_of_ne hki, Function.update_of_ne hkj,
          Equiv.swap_apply_of_ne_of_ne hki hkj]
  simp only [this, eq_comm]

end Perm

end QOU.KZ.GLnResidues
