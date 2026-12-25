import QOU.MathlibExt.FunctionFieldGenus.Kummer

/-!
# The genus of a Kummer cover of the line: the formula

See `K2` for the setting; `genus_kummer` and `constDeg_kummer`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] {J : Type*} [Fintype J]

section formula

variable (n : ℕ) (e : J → ℤ) (d : J → ℕ)

/-- `Nᵢ = ∑ⱼ dⱼ ⌊i eⱼ / n⌋ + ⌊-i (∑ⱼ eⱼ dⱼ) / n⌋`: the `i`-th eigenspace is `O(Nᵢ)`. -/
def kummerDeg (i : ℕ) : ℤ := ∑ j, d j * (i * e j / n) + -(i * ∑ j, e j * d j) / n

end formula

variable {n : ℕ} {c₀ : k} {p : J → k[X]} {e : J → ℤ}

variable (c₀ p e) in
/-- `c ∏ pⱼ ^ eⱼ`. -/
noncomputable def kummerFun : RatFunc k :=
  RatFunc.C c₀ * ∏ j, algebraMap k[X] (RatFunc k) (p j) ^ e j

variable (n p e) in
/-- `∏ pⱼ ^ ⌊i eⱼ / n⌋`. -/
noncomputable def kummerDen (i : ℕ) : RatFunc k :=
  ∏ j, algebraMap k[X] (RatFunc k) (p j) ^ (i * e j / n : ℤ)

section

variable (hp : ∀ j, Irreducible (p j))
include hp

theorem algebraMap_ne_zero' (j : J) : algebraMap k[X] (RatFunc k) (p j) ≠ 0 := by
  simpa using (hp j).ne_zero

theorem kummerDen_ne_zero (i : ℕ) : kummerDen n p e i ≠ 0 :=
  Finset.prod_ne_zero_iff.2 fun j _ => zpow_ne_zero _ (algebraMap_ne_zero' hp j)

theorem kummerFun_ne_zero (hc : c₀ ≠ 0) : kummerFun c₀ p e ≠ 0 :=
  mul_ne_zero (by simpa using hc)
    (Finset.prod_ne_zero_iff.2 fun j _ => zpow_ne_zero _ (algebraMap_ne_zero' hp j))

omit [Fintype J] hp in
theorem intDegree_zpow {a : RatFunc k} (ha : a ≠ 0) (m : ℤ) :
    (a ^ m).intDegree = m * a.intDegree := by
  have hnat : ∀ m : ℕ, (a ^ m).intDegree = m * a.intDegree := fun m => by
    induction m with
    | zero => simp [RatFunc.intDegree_one]
    | succ m ih => rw [pow_succ, RatFunc.intDegree_mul (pow_ne_zero _ ha) ha, ih]; push_cast; ring
  rcases m with m | m
  · rw [Int.ofNat_eq_coe, zpow_natCast, hnat]
  · rw [zpow_negSucc, RatFunc.intDegree_inv, hnat, Int.negSucc_eq]; push_cast; ring

theorem intDegree_prod_zpow (s : Finset J) (m : J → ℤ) :
    (∏ j ∈ s, algebraMap k[X] (RatFunc k) (p j) ^ m j).intDegree =
      ∑ j ∈ s, m j * (p j).natDegree := by
  induction s using Finset.cons_induction with
  | empty => simp [RatFunc.intDegree_one]
  | cons a s ha ih =>
    rw [Finset.prod_cons, Finset.sum_cons, RatFunc.intDegree_mul
      (zpow_ne_zero _ (algebraMap_ne_zero' hp a))
      (Finset.prod_ne_zero_iff.2 fun j _ => zpow_ne_zero _ (algebraMap_ne_zero' hp j)), ih,
      intDegree_zpow (algebraMap_ne_zero' hp a), RatFunc.intDegree_algebraMap]

/-- `h⁻ⁿ fⁱ` is the `n`-th-power-free polynomial `cⁱ ∏ pⱼ ^ (i eⱼ mod n)`. -/
theorem kummer_split (hn : 0 < n) (i : ℕ) :
    (kummerDen n p e i)⁻¹ ^ n * kummerFun c₀ p e ^ i =
      algebraMap k[X] (RatFunc k) (C (c₀ ^ i) * ∏ j, p j ^ (i * e j % n).toNat) := by
  rw [kummerFun, kummerDen, mul_pow, map_mul, map_prod, RatFunc.algebraMap_C, map_pow,
    ← Finset.prod_inv_distrib, ← Finset.prod_pow, ← Finset.prod_pow, mul_left_comm,
    ← Finset.prod_mul_distrib]
  congr 1
  refine Finset.prod_congr rfl fun j _ => ?_
  have h0 := algebraMap_ne_zero' hp j
  have hmod : 0 ≤ (i * e j % n : ℤ) := Int.emod_nonneg _ (by exact_mod_cast hn.ne')
  rw [map_pow, ← zpow_natCast (algebraMap k[X] (RatFunc k) (p j)) (i * e j % n).toNat,
    Int.toNat_of_nonneg hmod, ← zpow_neg, ← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul,
    ← zpow_add₀ h0]
  congr 1
  have := Int.emod_add_mul_ediv (i * e j) n
  linarith

end

variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
  {ζ : k} (hζ : IsPrimitiveRoot ζ n) (hn : (n : k) ≠ 0)
  (hc : c₀ ≠ 0) (hp : ∀ j, Irreducible (p j)) (hm : ∀ j, (p j).Monic)
  (hinj : Function.Injective p)
  (pb : PowerBasis (RatFunc k) F) (hdim : pb.dim = n)
  (hf : pb.gen ^ n = algebraMap (RatFunc k) F (kummerFun c₀ p e))

/-- The adapted basis `h⁻¹ yⁱ`. -/
noncomputable def kummerBasis : Module.Basis (Fin n) (RatFunc k) F :=
  (pb.basis.reindex (finCongr hdim)).unitsSMul fun i =>
    (Units.mk0 _ (kummerDen_ne_zero (n := n) (e := e) hp i))⁻¹

theorem kummerBasis_apply (i : Fin n) : kummerBasis (e := e) hp pb hdim i =
    algebraMap (RatFunc k) F (kummerDen n p e i)⁻¹ * pb.gen ^ (i : ℕ) := by
  rw [kummerBasis, Module.Basis.unitsSMul_apply, Units.smul_def, Algebra.smul_def]
  simp

include hf hn in
theorem kummer_pow (i : ℕ) (c : RatFunc k) :
    (algebraMap (RatFunc k) F (c * (kummerDen n p e i)⁻¹) * pb.gen ^ i) ^ n =
      algebraMap (RatFunc k) F (c ^ n *
        ((kummerDen n p e i)⁻¹ ^ n * kummerFun c₀ p e ^ i)) := by
  rw [mul_pow, ← pow_mul, mul_comm i n, pow_mul, hf, ← map_pow, ← map_pow, ← map_mul, mul_pow,
    mul_assoc]

theorem sum_kummerBasis (c : Fin n → RatFunc k) :
    ∑ i, c i • kummerBasis (e := e) hp pb hdim i =
      ∑ i, algebraMap (RatFunc k) F (c i * (kummerDen n p e i)⁻¹) * pb.gen ^ (i : ℕ) := by
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [kummerBasis_apply, Algebra.smul_def, map_mul, mul_assoc]

theorem const_mem {A : Type*} [CommRing A] [Algebra k A] [Algebra A (RatFunc k)]
    [IsScalarTower k A (RatFunc k)] (a : k) :
    algebraMap k (RatFunc k) a ∈ Set.range (algebraMap A (RatFunc k)) :=
  ⟨algebraMap k A a, (IsScalarTower.algebraMap_apply k A (RatFunc k) a).symm⟩

include hζ hn hc hm hinj hf in
/-- Integrality over `k[x]` in the adapted basis. -/
theorem kummer_integral₁ [DecidableEq J] (c : Fin n → RatFunc k) :
    IsIntegral k[X] (∑ i, c i • kummerBasis (e := e) hp pb hdim i) ↔ ∀ i, c i ∈ polySub k := by
  have hn' : ((n : ℕ) : RatFunc k) = algebraMap k (RatFunc k) n := (map_natCast _ n).symm
  have hinjk := (algebraMap k (RatFunc k)).injective
  rw [sum_kummerBasis, isIntegral_sum_iff (hζ.map_of_injective hinjk)
    (by rw [hn']; exact (_root_.map_ne_zero _).2 hn) (const_mem ζ)
    (by rw [hn', ← map_inv₀]; exact const_mem _) pb hdim hf]
  refine forall_congr' fun i => ?_
  have hn0 : 0 < n := i.pos
  rw [isIntegral_iff_of_pow (K₀ := RatFunc k) hn0 (kummer_pow hn pb hf i (c i)),
    kummer_split hp hn0]
  refine mem_polySub_of_pow_mul (fun π hπ h => ?_) (c i)
  have h1 : IsUnit (C (c₀ ^ (i : ℕ)) : k[X]) := isUnit_C.2 (pow_ne_zero _ hc).isUnit
  rw [h1.dvd_mul_left] at h
  refine not_pow_dvd_prod hp hm hinj (fun j => ?_) hn0.ne' hπ h
  have h2 := Int.emod_lt_of_pos (i * e j) (show (0 : ℤ) < n by exact_mod_cast hn0)
  omega

theorem mul_le_iff_le_ediv' {n : ℤ} (hn : 0 < n) (a b h : ℤ) :
    n * (a - h) + b ≤ 0 ↔ a ≤ h + -b / n := by
  rw [← sub_le_iff_le_add', Int.le_ediv_iff_mul_le hn, mul_comm]
  omega

include hζ hn hc hf in
/-- Integrality at infinity in the adapted basis. -/
theorem kummer_integral₂ (c : Fin n → RatFunc k) :
    IsIntegral (RatFunc.inftyRing k) (∑ i, c i • kummerBasis (e := e) hp pb hdim i) ↔
      ∀ i : Fin n, c i ∈ degSub k (kummerDeg n e (fun j => (p j).natDegree) i) := by
  have hn' : ((n : ℕ) : RatFunc k) = algebraMap k (RatFunc k) n := (map_natCast _ n).symm
  have hinjk := (algebraMap k (RatFunc k)).injective
  rw [sum_kummerBasis, isIntegral_sum_iff (hζ.map_of_injective hinjk)
    (by rw [hn']; exact (_root_.map_ne_zero _).2 hn) (const_mem ζ)
    (by rw [hn', ← map_inv₀]; exact const_mem _) pb hdim hf]
  refine forall_congr' fun i => ?_
  have hn0 : 0 < n := i.pos
  have hh := kummerDen_ne_zero (n := n) (e := e) hp i
  have hfn := kummerFun_ne_zero (e := e) hp hc
  rw [isIntegral_iff_of_pow (K₀ := RatFunc k) hn0 (kummer_pow hn pb hf i (c i)), mem_degSub]
  have h1 : ∀ r : RatFunc k, r ∈ Set.range (algebraMap (RatFunc.inftyRing k) (RatFunc k)) ↔
      r.intDegree ≤ 0 := fun r => ⟨by rintro ⟨a, rfl⟩; exact a.2, fun h => ⟨⟨r, h⟩, rfl⟩⟩
  rw [h1]
  by_cases hci : c i = 0
  · simp [hci, zero_pow hn0.ne', RatFunc.intDegree_zero]
  have hdeg : ∀ (a : RatFunc k), a ≠ 0 → ∀ m : ℕ, (a ^ m).intDegree = m * a.intDegree :=
    fun a ha m => by rw [← zpow_natCast, intDegree_zpow ha]
  rw [RatFunc.intDegree_mul (pow_ne_zero _ hci)
      (mul_ne_zero (pow_ne_zero _ (inv_ne_zero hh)) (pow_ne_zero _ hfn)),
    RatFunc.intDegree_mul (pow_ne_zero _ (inv_ne_zero hh)) (pow_ne_zero _ hfn), hdeg _ hci,
    hdeg _ (inv_ne_zero hh), hdeg _ hfn, RatFunc.intDegree_inv, kummerFun, kummerDen,
    RatFunc.intDegree_mul (by simpa using hc)
      (Finset.prod_ne_zero_iff.2 fun j _ => zpow_ne_zero _ (algebraMap_ne_zero' hp j)),
    RatFunc.intDegree_C, zero_add, intDegree_prod_zpow hp, intDegree_prod_zpow hp]
  simp only [hci, false_or, kummerDeg]
  rw [show (∑ j, ((p j).natDegree : ℤ) * (i * e j / n)) = ∑ j, i * e j / n * ((p j).natDegree : ℤ)
    from Finset.sum_congr rfl fun j _ => mul_comm _ _,
    ← mul_le_iff_le_ediv' (by exact_mod_cast hn0)]
  constructor <;> intro h <;> linarith

include hζ hn hc hp hm hinj hdim hf in
/-- **The genus of a Kummer cover of the line.** -/
theorem genus_kummer [DecidableEq J] :
    genus k F = ∑ i : Fin n, (-1 - kummerDeg n e (fun j => (p j).natDegree) i).toNat :=
  genus_of_diagonal (kummer_integral₁ hζ hn hc hp hm hinj pb hdim hf)
    (kummer_integral₂ hζ hn hc hp pb hdim hf)

include hζ hn hc hp hm hinj hdim hf in
/-- **The constants of a Kummer cover of the line.** -/
theorem constDeg_kummer [DecidableEq J] :
    constDeg k F = ∑ i : Fin n, (kummerDeg n e (fun j => (p j).natDegree) i + 1).toNat :=
  constDeg_of_diagonal (kummer_integral₁ hζ hn hc hp hm hinj pb hdim hf)
    (kummer_integral₂ hζ hn hc hp pb hdim hf)

/-- The exponents of `t⁵ = -(x + 1) x⁻² (x - 1)⁻¹` give genus 4. -/
example : ∑ i : Fin 5, (-1 - kummerDeg 5 ![1, -2, -1] (fun _ => 1) i).toNat = 4 := by decide

end RiemannRoch
