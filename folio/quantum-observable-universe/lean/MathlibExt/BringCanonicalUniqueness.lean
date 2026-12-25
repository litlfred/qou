import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Uniqueness of the `S₅`-invariant canonical equations and branch data of Bring's curve

Bring's curve is `Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0` in `ℙ⁴`. A genus-4 curve with a faithful `S₅`-action
is isomorphic to it (Riera–Rodríguez 1992). The classical proof reduces this, by two standard
theorems, to algebra about `S₅`. This file proves the algebra, once for each of the two routes.

## The canonical model

The canonical model of a non-hyperelliptic genus-4 curve is the intersection, in the projective
space of a 4-dimensional space `V`, of a quadric `Q` and a cubic `C`; `Q` is unique up to a
scalar and `C` is unique up to a scalar and a multiple `ℓ · Q` with `ℓ` linear. For an
`S₅`-curve of genus 4, `V` is the space `Σ xᵢ = 0` in `K⁵` (up to the sign character, which does
not move points). So `g · Q = χ(g) Q`, and `g · C - ψ(g) C` is a multiple of `Q`.

* `quadric_unique`: a semi-invariant symmetric bilinear form on `V` is a multiple of `Σ xᵢ yᵢ`;
* `cubic_unique`: a semi-invariant symmetric trilinear form on `V` is a multiple of `Σ xᵢ yᵢ zᵢ`;
* `canonical_model_unique`: so `Q = 0` and `C = 0` cut out exactly Bring's equations.

Why: `V` is spanned by the five vectors `uᵢ = 5 eᵢ - Σ eⱼ`, which `S₅` permutes and which sum to
`0`. An invariant form has one value for each pattern of equal indices, and `Σ uᵢ = 0` relates
them, which leaves one free scalar. A form that changes sign under transpositions vanishes,
because every pattern of at most three indices is fixed by some transposition.

## The branch data

The quotient of a genus-4 `S₅`-curve is a sphere with three branch points of orders `2, 4, 5`
(`S5GenusFourSignature` for map surfaces), so the curve is a quotient of the disc by the kernel
of a map from the `(2,4,5)` triangle group to `S₅`.

* `branch_triple_unique`: two triples of orders `2, 4, 5` with product `1` in `S₅` are conjugate
  by exactly one element of `S₅`;
* `monodromy_kernel_unique`: so any two such maps from the triangle group have the same kernel.

What stays cited: that the curve is not hyperelliptic, that its canonical model has these
properties, and that `V` is the
representation above (Noether, Enriques–Petri, Chevalley–Weil); respectively uniformisation.

Ref: [riera-rodriguez-1992]; [edge1978].
LaTeX label: `thm:descartes`
-/

namespace MathlibExt.BringCanonicalUniqueness

open Finset Equiv

/-! ## 1. The branch data -/

abbrev S5 := Perm (Fin 5)

set_option maxRecDepth 100000 in
/-- An involution `t` with `t · (0 1 2 3 4)` of order `4` is a neighbour swap of the 5-cycle. -/
theorem neighbour_swap : ∀ t : S5, t ^ 2 = 1 → (t * finRotate 5) ^ 4 = 1 →
    (t * finRotate 5) ^ 2 ≠ 1 →
    ∃ k : Fin 5, t = finRotate 5 ^ (k : ℕ) * swap 0 1 * (finRotate 5 ^ (k : ℕ))⁻¹ := by
  decide

/-- Every pair (involution `t`, 5-cycle `c`) with `t c` of order `4` is conjugate to
`((0 1), (0 1 2 3 4))`. -/
theorem pair_normal_form {t c : S5} (ht : orderOf t = 2) (hc : orderOf c = 5)
    (htc : orderOf (t * c) = 4) :
    ∃ h : S5, h * swap 0 1 * h⁻¹ = t ∧ h * finRotate 5 * h⁻¹ = c := by
  haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have hcyc : c.IsCycle :=
    Perm.isCycle_of_prime_order'' (by simpa using Nat.prime_five) (by simpa using hc)
  have hct : (finRotate 5).cycleType = c.cycleType := by
    rw [hcyc.cycleType, ← hcyc.orderOf, hc, cycleType_finRotate]
  obtain ⟨g, hg⟩ := isConj_iff.mp (Perm.isConj_iff_cycleType_eq.mpr hct)
  have hconj : ∀ (x : S5) (n : ℕ), (g⁻¹ * x * g) ^ n = g⁻¹ * x ^ n * g := fun x n => by
    simpa using conj_pow (i := n) (a := g⁻¹) (b := x)
  have hmul : g⁻¹ * t * g * finRotate 5 = g⁻¹ * (t * c) * g := by rw [← hg]; group
  obtain ⟨k, hk⟩ := neighbour_swap (g⁻¹ * t * g)
    (by rw [hconj, ← ht, pow_orderOf_eq_one]; group)
    (by rw [hmul, hconj, ← htc, pow_orderOf_eq_one]; group)
    (by
      rw [hmul, hconj]; intro h
      have h2 : (t * c) ^ 2 = 1 := by
        calc (t * c) ^ 2 = g * (g⁻¹ * (t * c) ^ 2 * g) * g⁻¹ := by group
          _ = 1 := by rw [h]; group
      have := orderOf_dvd_of_pow_eq_one h2
      rw [htc] at this; exact absurd this (by decide))
  refine ⟨g * finRotate 5 ^ (k : ℕ), ?_, ?_⟩
  · calc _ = g * (finRotate 5 ^ (k : ℕ) * swap 0 1 * (finRotate 5 ^ (k : ℕ))⁻¹) * g⁻¹ := by group
      _ = t := by rw [← hk]; group
  · rw [← hg]; group

set_option maxRecDepth 100000 in
theorem centraliser_trivial : ∀ k : S5, k * swap 0 1 = swap 0 1 * k →
    k * finRotate 5 = finRotate 5 * k → k = 1 := by decide

/-- **The branch data is unique.** Two triples in `S₅` with product `1` and orders `2, 4, 5` are
conjugate, by exactly one element of `S₅`. -/
theorem branch_triple_unique {t f v t' f' v' : S5} (ht : orderOf t = 2) (hf : orderOf f = 4)
    (hv : orderOf v = 5) (hp : t * f * v = 1) (ht' : orderOf t' = 2) (hf' : orderOf f' = 4)
    (hv' : orderOf v' = 5) (hp' : t' * f' * v' = 1) :
    ∃! h : S5, h * t * h⁻¹ = t' ∧ h * f * h⁻¹ = f' ∧ h * v * h⁻¹ = v' := by
  -- `f = t⁻¹ v⁻¹ = (v t)⁻¹`, so the pair `(t, v⁻¹)` has `t v⁻¹ = f` up to `t = t⁻¹`
  have inv2 : ∀ {x : S5}, orderOf x = 2 → x⁻¹ = x := fun {x} hx => by
    rw [inv_eq_iff_mul_eq_one, ← sq, ← hx, pow_orderOf_eq_one]
  have hfe : ∀ {t f v : S5}, orderOf t = 2 → t * f * v = 1 → f = t * v⁻¹ := fun {t f v} h2 h => by
    have : f = t⁻¹ * v⁻¹ := by
      calc f = t⁻¹ * (t * f * v) * v⁻¹ := by group
        _ = t⁻¹ * v⁻¹ := by rw [h]; group
    rw [this, inv2 h2]
  obtain ⟨a, ha1, ha2⟩ := pair_normal_form ht (c := v⁻¹) (by rw [orderOf_inv, hv])
    (by rw [← hfe ht hp, hf])
  obtain ⟨b, hb1, hb2⟩ := pair_normal_form ht' (c := v'⁻¹) (by rw [orderOf_inv, hv'])
    (by rw [← hfe ht' hp', hf'])
  have hv1 : v = (a * finRotate 5 * a⁻¹)⁻¹ := by rw [ha2, inv_inv]
  have hv1' : v' = (b * finRotate 5 * b⁻¹)⁻¹ := by rw [hb2, inv_inv]
  have e1 : (b * a⁻¹) * t * (b * a⁻¹)⁻¹ = t' := by rw [← ha1, ← hb1]; group
  have e3 : (b * a⁻¹) * v * (b * a⁻¹)⁻¹ = v' := by rw [hv1, hv1']; group
  refine ⟨b * a⁻¹, ⟨e1, ?_, e3⟩, ?_⟩
  · rw [hfe ht hp, hfe ht' hp', ← e1, ← e3]; group
  · rintro h ⟨h1, -, h3⟩
    -- `k = b⁻¹ h a` commutes with `(0 1)` and the 5-cycle
    have k1 : (b⁻¹ * h * a) * swap 0 1 = swap 0 1 * (b⁻¹ * h * a) := by
      calc _ = b⁻¹ * (h * (a * swap 0 1 * a⁻¹) * h⁻¹) * h * a := by group
        _ = b⁻¹ * (b * swap 0 1 * b⁻¹) * h * a := by rw [ha1, h1, hb1]
        _ = _ := by group
    have k2 : (b⁻¹ * h * a) * finRotate 5 = finRotate 5 * (b⁻¹ * h * a) := by
      calc _ = b⁻¹ * (h * v * h⁻¹)⁻¹ * h * a := by rw [hv1]; group
        _ = b⁻¹ * (b * finRotate 5 * b⁻¹) * h * a := by rw [h3, hv1', inv_inv]
        _ = _ := by group
    have hk := centraliser_trivial _ k1 k2
    calc h = b * (b⁻¹ * h * a) * a⁻¹ := by group
      _ = b * a⁻¹ := by rw [hk]; group

/-- **The uniformising kernel is unique.** Let `Γ` be generated by `x, y, z` with `x y z = 1` (a
quotient of the triangle group). Two homomorphisms `Γ → S₅` sending `x, y, z` to elements of
orders `2, 4, 5` differ by an inner automorphism of `S₅`, so they have the same kernel. -/
theorem monodromy_kernel_unique {Γ : Type*} [Group Γ] {x y z : Γ}
    (hgen : Subgroup.closure {x, y, z} = ⊤) (hrel : x * y * z = 1) (φ ψ : Γ →* S5)
    (hφ : orderOf (φ x) = 2 ∧ orderOf (φ y) = 4 ∧ orderOf (φ z) = 5)
    (hψ : orderOf (ψ x) = 2 ∧ orderOf (ψ y) = 4 ∧ orderOf (ψ z) = 5) :
    (∃! h : S5, ∀ g, h * φ g * h⁻¹ = ψ g) ∧ φ.ker = ψ.ker := by
  obtain ⟨h, ⟨h1, h2, h3⟩, huniq⟩ := branch_triple_unique hφ.1 hφ.2.1 hφ.2.2
    (by rw [← map_mul, ← map_mul, hrel, map_one]) hψ.1 hψ.2.1 hψ.2.2
    (by rw [← map_mul, ← map_mul, hrel, map_one])
  have hall : (MulAut.conj h).toMonoidHom.comp φ = ψ := by
    refine MonoidHom.eq_of_eqOn_dense hgen ?_
    rintro w (rfl | rfl | rfl)
    · exact h1
    · exact h2
    · exact h3
  have hall' : ∀ g, h * φ g * h⁻¹ = ψ g := fun g => DFunLike.congr_fun hall g
  refine ⟨⟨h, hall', fun h' hh' => huniq h' ⟨hh' x, hh' y, hh' z⟩⟩, ?_⟩
  ext g
  rw [MonoidHom.mem_ker, MonoidHom.mem_ker, ← hall' g, conj_eq_one_iff]

/-! ## 2. Semi-invariant forms on the standard representation -/

section Forms

variable {K : Type*} [CommRing K]

/-- The standard representation space `Σ xᵢ = 0`. -/
def V (K : Type*) [CommRing K] : Submodule K (Fin 5 → K) where
  carrier := {x | ∑ i, x i = 0}
  add_mem' {x y} hx hy := by
    show ∑ i, (x i + y i) = 0
    rw [sum_add_distrib, show ∑ i, x i = 0 from hx, show ∑ i, y i = 0 from hy, add_zero]
  zero_mem' := by simp
  smul_mem' a x hx := by
    show ∑ i, a * x i = 0
    rw [← mul_sum, show ∑ i, x i = 0 from hx, mul_zero]

/-- `S₅` permutes the coordinates: `(g • x) i = x (g⁻¹ i)`. -/
def act (g : S5) : V K →ₗ[K] V K where
  toFun x := ⟨fun i => x.1 (g⁻¹ i), by
    show ∑ i, x.1 (g⁻¹ i) = 0
    rw [Equiv.sum_comp g⁻¹ x.1]; exact x.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The spanning vectors `uᵢ = 5 eᵢ - Σ eⱼ`. -/
def u (i : Fin 5) : V K := ⟨fun j => if j = i then 4 else -1, by
  show ∑ j, (if j = i then (4 : K) else -1) = 0
  fin_cases i <;> simp [Fin.sum_univ_five] <;> ring⟩

theorem act_u (g : S5) (i : Fin 5) : act g (u i : V K) = u (g i) := by
  ext j
  show (if g⁻¹ j = i then (4 : K) else -1) = if j = g i then 4 else -1
  exact if_congr Perm.inv_eq_iff_eq rfl rfl

theorem sum_u : ∑ i, (u i : V K) = 0 := by
  ext j
  simp only [AddSubmonoidClass.coe_finset_sum, Finset.sum_apply, u]
  fin_cases j <;> simp [Fin.sum_univ_five] <;> ring

/-- `5 x = Σ xᵢ uᵢ`. -/
theorem five_smul (x : V K) : (5 : K) • x = ∑ i, x.1 i • (u i : V K) := by
  have hx : ∑ i, x.1 i = 0 := x.2
  ext j
  simp only [AddSubmonoidClass.coe_finset_sum, Finset.sum_apply, u, Submodule.coe_smul,
    Pi.smul_apply, smul_eq_mul]
  rw [Fin.sum_univ_five] at hx ⊢
  fin_cases j <;> simp <;> linear_combination hx

variable (K) in
/-- A symmetric bilinear form on `V` (a quadric). -/
structure SymBilin where
  /-- The form. -/
  toFun : V K → V K → K
  /-- Linear in the first slot, hence in both. -/
  linear : ∀ y, IsLinearMap K fun x => toFun x y
  /-- Symmetric. -/
  symm : ∀ x y, toFun x y = toFun y x

variable (K) in
/-- A symmetric trilinear form on `V` (a cubic). -/
structure SymTrilin where
  /-- The form. -/
  toFun : V K → V K → V K → K
  /-- Linear in the first slot, hence in all. -/
  linear : ∀ y z, IsLinearMap K fun x => toFun x y z
  /-- Symmetric under exchange of the first two slots. -/
  symm12 : ∀ x y z, toFun x y z = toFun y x z
  /-- Symmetric under exchange of the last two slots. -/
  symm23 : ∀ x y z, toFun x y z = toFun x z y

/-- A linear function that vanishes on every `uᵢ` vanishes, up to the factor `5`. -/
theorem five_mul_eq_sum {f : V K → K} (hf : IsLinearMap K f) (x : V K) :
    5 * f x = ∑ i, x.1 i * f (u i) := by
  have h := congrArg (hf.mk' f) (five_smul x)
  rw [map_smul, map_sum] at h
  simpa only [map_smul, smul_eq_mul, IsLinearMap.mk'_apply] using h

/-- The values on the `uᵢ` sum to `0`. -/
theorem sum_apply_u {f : V K → K} (hf : IsLinearMap K f) : ∑ i, f (u i) = 0 := by
  have h := congrArg (hf.mk' f) (sum_u (K := K))
  rwa [map_sum, map_zero] at h

theorem eq_of_eq_on_u {f f' : V K → K} (h5 : IsUnit (5 : K)) (hf : IsLinearMap K f)
    (hf' : IsLinearMap K f') (h : ∀ i, f (u i) = f' (u i)) (x : V K) : f x = f' x :=
  h5.mul_left_cancel (by rw [five_mul_eq_sum hf, five_mul_eq_sum hf']; simp only [h])

/-! ### Characters of `S₅` -/

set_option maxRecDepth 100000 in
theorem exists_swap_fixing : ∀ i j k : Fin 5, ∃ p q : Fin 5, p ≠ q ∧
    swap p q i = i ∧ swap p q j = j ∧ swap p q k = k := by decide

set_option maxRecDepth 100000 in
theorem exists_swaps : ∀ i j k : Fin 5, i ≠ j → i ≠ k → j ≠ k → ∃ a b c : Fin 5,
    (swap 0 a * swap 1 b * swap 2 c) 0 = i ∧ (swap 0 a * swap 1 b * swap 2 c) 1 = j ∧
      (swap 0 a * swap 1 b * swap 2 c) 2 = k := by decide

theorem exists_perm {i j k : Fin 5} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    ∃ g : S5, g 0 = i ∧ g 1 = j ∧ g 2 = k :=
  let ⟨_, _, _, h⟩ := exists_swaps i j k hij hik hjk
  ⟨_, h⟩

theorem card_compl_one : ∀ i : Fin 5, (univ \ {i} : Finset (Fin 5)).card = 4 := by decide

theorem card_compl_three : ∀ i j k : Fin 5, i ≠ j → i ≠ k → j ≠ k →
    (((univ \ {i}) \ {j}) \ {k} : Finset (Fin 5)).card = 2 := by decide

theorem exists_third : ∀ i j : Fin 5, ∃ k, i ≠ k ∧ j ≠ k := by decide

/-- A character of `S₅` with values in a domain takes one value, `1` or `-1`, on all
transpositions, and if that value is `1` it is trivial. -/
theorem character_cases [IsDomain K] (χ : S5 →* K) :
    (∀ g, χ g = 1) ∨ ∀ p q : Fin 5, p ≠ q → χ (swap p q) = -1 := by
  have hsq : χ (swap 0 1) * χ (swap 0 1) = 1 := by rw [← map_mul, swap_mul_self, map_one]
  have hall : ∀ p q : Fin 5, p ≠ q → χ (swap p q) = χ (swap 0 1) := fun p q hpq => by
    obtain ⟨g, hg⟩ := isConj_iff.1 (Perm.isConj_swap (show (0 : Fin 5) ≠ 1 by decide) hpq)
    have hu : χ g * χ g⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
    rw [← hg, map_mul, map_mul]; linear_combination χ (swap 0 1) * hu
  rcases mul_self_eq_one_iff.1 hsq with h | h
  · refine Or.inl fun g => ?_
    induction g using Perm.swap_induction_on with
    | one => exact map_one χ
    | swap_mul f x y hxy ih => rw [map_mul, ih, hall x y hxy, h, mul_one]
  · exact Or.inr fun p q hpq => (hall p q hpq).trans h

/-! ### The quadric -/

/-- The form `Σ xᵢ yᵢ`. -/
def powerSum2 : SymBilin K where
  toFun x y := ∑ i, x.1 i * y.1 i
  linear y := ⟨fun a b => by
      rw [← sum_add_distrib]; exact sum_congr rfl fun i _ => add_mul (a.1 i) (b.1 i) (y.1 i),
    fun c a => by
      rw [smul_eq_mul, mul_sum]; exact sum_congr rfl fun i _ => mul_assoc c (a.1 i) (y.1 i)⟩
  symm x y := sum_congr rfl fun i _ => mul_comm _ _

/-- The form `Σ xᵢ yᵢ zᵢ`. -/
def powerSum3 : SymTrilin K where
  toFun x y z := ∑ i, x.1 i * y.1 i * z.1 i
  linear y z := ⟨fun a b => by
      rw [← sum_add_distrib]
      exact sum_congr rfl fun i _ => by
        show (a.1 i + b.1 i) * _ * _ = _
        ring,
    fun c a => by
      rw [smul_eq_mul, mul_sum]
      exact sum_congr rfl fun i _ => by
        show (c * a.1 i) * _ * _ = _
        ring⟩
  symm12 x y z := sum_congr rfl fun i _ => by ring
  symm23 x y z := sum_congr rfl fun i _ => by ring

theorem powerSum2_diag (i : Fin 5) : powerSum2.toFun (u i : V K) (u i) = 20 := by
  show ∑ j, (if j = i then (4 : K) else -1) * (if j = i then (4 : K) else -1) = 20
  fin_cases i <;> simp [Fin.sum_univ_five] <;> ring

theorem powerSum2_off {i j : Fin 5} (h : i ≠ j) : powerSum2.toFun (u i : V K) (u j) = -5 := by
  show ∑ l, (if l = i then (4 : K) else -1) * (if l = j then (4 : K) else -1) = -5
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | (simp [Fin.sum_univ_five]; ring)

theorem powerSum3_diag (i : Fin 5) : powerSum3.toFun (u i : V K) (u i) (u i) = 60 := by
  show ∑ j, (if j = i then (4 : K) else -1) * (if j = i then (4 : K) else -1) *
    (if j = i then (4 : K) else -1) = 60
  fin_cases i <;> simp [Fin.sum_univ_five] <;> ring

theorem powerSum3_pair {i j : Fin 5} (h : i ≠ j) :
    powerSum3.toFun (u i : V K) (u i) (u j) = -15 := by
  show ∑ l, (if l = i then (4 : K) else -1) * (if l = i then (4 : K) else -1) *
    (if l = j then (4 : K) else -1) = -15
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | (simp [Fin.sum_univ_five]; ring)

/-- On three different `uᵢ` the form `Σ xᵢ yᵢ zᵢ` is `3 · 4 - 2 = 10`. -/
theorem powerSum3_distinct {i j k : Fin 5} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    powerSum3.toFun (u i : V K) (u j) (u k) = 10 := by
  show ∑ l, (if l = i then (4 : K) else -1) * (if l = j then (4 : K) else -1) *
    (if l = k then (4 : K) else -1) = 10
  rw [sum_eq_add_sum_sdiff_singleton_of_mem (mem_univ i), sum_eq_add_sum_sdiff_singleton_of_mem
    (show j ∈ univ \ {i} by simp [hij.symm]), sum_eq_add_sum_sdiff_singleton_of_mem
    (show k ∈ (univ \ {i}) \ {j} by simp [hik.symm, hjk.symm])]
  have hrest : ∑ l ∈ ((univ \ {i}) \ {j}) \ {k}, (if l = i then (4 : K) else -1) *
      (if l = j then (4 : K) else -1) * (if l = k then (4 : K) else -1) =
      ∑ l ∈ ((univ \ {i}) \ {j}) \ {k}, (-1 : K) := by
    refine sum_congr rfl fun l hl => ?_
    simp only [mem_sdiff, mem_univ, mem_singleton, true_and] at hl
    rw [if_neg hl.1.1, if_neg hl.1.2, if_neg hl.2]; ring
  rw [hrest, sum_const, card_compl_three i j k hij hik hjk]
  simp only [if_true, if_neg hij, if_neg hik, if_neg hjk, if_neg hij.symm, if_neg hik.symm,
    if_neg hjk.symm, nsmul_eq_mul, Nat.cast_ofNat]
  ring

variable [IsDomain K]

/-- **The quadric is unique.** A symmetric bilinear form on `V` that `S₅` multiplies by a
character is a multiple of `Σ xᵢ yᵢ`. -/
theorem quadric_unique (h30 : IsUnit (30 : K)) (Q : SymBilin K) (χ : S5 →* K)
    (hQ : ∀ g x y, Q.toFun (act g x) (act g y) = χ g * Q.toFun x y) :
    ∃ c : K, ∀ x y, Q.toFun x y = c * powerSum2.toFun x y := by
  have h5 : IsUnit (5 : K) := isUnit_of_dvd_unit ⟨6, by norm_num⟩ h30
  have h2 : (2 : K) ≠ 0 := (isUnit_of_dvd_unit ⟨15, by norm_num⟩ h30).ne_zero
  -- it is enough to compare on the `uᵢ`
  have reduce : ∀ c : K, (∀ i j, Q.toFun (u i) (u j) = c * powerSum2.toFun (u i) (u j)) →
      ∀ x y, Q.toFun x y = c * powerSum2.toFun x y := by
    intro c hc x y
    have hl : ∀ y, IsLinearMap K fun x => c * powerSum2.toFun x y := fun y =>
      (c • (powerSum2.linear y).mk').isLinear
    refine eq_of_eq_on_u h5 (Q.linear y) (hl y) (fun i => ?_) x
    rw [Q.symm, powerSum2.symm]
    refine eq_of_eq_on_u h5 (Q.linear _) (hl _) (fun j => ?_) y
    exact hc j i
  rcases character_cases χ with h1 | hs
  · obtain ⟨e, he⟩ := h5.exists_left_inv
    have hoff : ∀ i j, i ≠ j → Q.toFun (u i) (u j) = Q.toFun (u 0) (u 1) := fun i j hij => by
      obtain ⟨k, hik, hjk⟩ := exists_third i j
      obtain ⟨g, hg0, hg1, -⟩ := exists_perm hij hik hjk
      have := hQ g (u 0) (u 1)
      rwa [act_u, act_u, hg0, hg1, h1, one_mul] at this
    refine ⟨-e * Q.toFun (u 0) (u 1), reduce _ fun i j => ?_⟩
    by_cases hij : i = j
    · subst hij
      have hsum := sum_apply_u (Q.linear (u i))
      have h4 : ∑ j ∈ univ \ {i}, Q.toFun (u j) (u i) = 4 * Q.toFun (u 0) (u 1) := by
        rw [sum_congr rfl fun j hj => hoff j i (by simpa using hj), sum_const,
          card_compl_one]
        simp
      rw [sum_eq_add_sum_sdiff_singleton_of_mem (mem_univ i), h4] at hsum
      rw [powerSum2_diag]
      linear_combination hsum + 4 * Q.toFun (u 0) (u 1) * he
    · rw [powerSum2_off hij, hoff i j hij]
      linear_combination -Q.toFun (u 0) (u 1) * he
  · refine ⟨0, reduce 0 fun i j => ?_⟩
    obtain ⟨p, q, hpq, hi, hj, -⟩ := exists_swap_fixing i j j
    have := hQ (swap p q) (u i) (u j)
    rw [act_u, act_u, hi, hj, hs p q hpq] at this
    rw [zero_mul]
    exact (mul_eq_zero.1 (show 2 * Q.toFun (u i) (u j) = 0 by linear_combination this)).resolve_left h2

/-- **The cubic is unique.** A symmetric trilinear form on `V` that `S₅` multiplies by a
character is a multiple of `Σ xᵢ yᵢ zᵢ`. -/
theorem cubic_unique (h30 : IsUnit (30 : K)) (C : SymTrilin K) (χ : S5 →* K)
    (hC : ∀ g x y z, C.toFun (act g x) (act g y) (act g z) = χ g * C.toFun x y z) :
    ∃ c : K, ∀ x y z, C.toFun x y z = c * powerSum3.toFun x y z := by
  have h5 : IsUnit (5 : K) := isUnit_of_dvd_unit ⟨6, by norm_num⟩ h30
  have h2 : (2 : K) ≠ 0 := (isUnit_of_dvd_unit ⟨15, by norm_num⟩ h30).ne_zero
  have h3 : IsUnit (3 : K) := isUnit_of_dvd_unit ⟨10, by norm_num⟩ h30
  have h15 : IsUnit (15 : K) := isUnit_of_dvd_unit ⟨2, by norm_num⟩ h30
  have rot : ∀ (T : SymTrilin K) x y z, T.toFun x y z = T.toFun z x y := fun T x y z => by
    rw [T.symm23, T.symm12]
  have reduce : ∀ c : K,
      (∀ i j k, C.toFun (u i) (u j) (u k) = c * powerSum3.toFun (u i) (u j) (u k)) →
      ∀ x y z, C.toFun x y z = c * powerSum3.toFun x y z := by
    intro c hc x y z
    have hl : ∀ y z, IsLinearMap K fun x => c * powerSum3.toFun x y z := fun y z =>
      (c • (powerSum3.linear y z).mk').isLinear
    refine eq_of_eq_on_u h5 (C.linear y z) (hl y z) (fun i => ?_) x
    rw [C.symm12, powerSum3.symm12]
    refine eq_of_eq_on_u h5 (C.linear _ _) (hl _ _) (fun j => ?_) y
    rw [rot C, rot powerSum3]
    refine eq_of_eq_on_u h5 (C.linear _ _) (hl _ _) (fun k => ?_) z
    exact hc k j i
  rcases character_cases χ with h1 | hs
  · obtain ⟨e, he⟩ := h15.exists_left_inv
    set b := C.toFun (u 0) (u 0) (u 1) with hb
    have hpair : ∀ i j, i ≠ j → C.toFun (u i) (u i) (u j) = b := fun i j hij => by
      obtain ⟨k, hik, hjk⟩ := exists_third i j
      obtain ⟨g, hg0, hg1, -⟩ := exists_perm hij hik hjk
      have := hC g (u 0) (u 0) (u 1)
      rwa [act_u, act_u, hg0, hg1, h1, one_mul] at this
    have hdiag : ∀ i, C.toFun (u i) (u i) (u i) = -4 * b := fun i => by
      have hsum := sum_apply_u (C.linear (u i) (u i))
      have h4 : ∑ j ∈ univ \ {i}, C.toFun (u j) (u i) (u i) = 4 * b := by
        rw [sum_congr rfl fun j hj => (rot C (u i) (u i) (u j)).symm.trans
          (hpair i j (Ne.symm (by simpa using hj))), sum_const,
          card_compl_one]
        simp
      rw [sum_eq_add_sum_sdiff_singleton_of_mem (mem_univ i), h4] at hsum
      linear_combination hsum
    have hdist : ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
        C.toFun (u i) (u j) (u k) = C.toFun (u 0) (u 1) (u 2) := fun i j k hij hik hjk => by
      obtain ⟨g, hg0, hg1, hg2⟩ := exists_perm hij hik hjk
      have := hC g (u 0) (u 1) (u 2)
      rwa [act_u, act_u, act_u, hg0, hg1, hg2, h1, one_mul] at this
    -- `2 b + 3 F(0,1,2) = 0`
    have hd : 3 * C.toFun (u 0) (u 1) (u 2) = -2 * b := by
      have hsum := sum_apply_u (C.linear (u 0) (u 1))
      rw [Fin.sum_univ_five, hpair 0 1 (by decide), C.symm23 (u 1), hpair 1 0 (by decide),
        hdist 2 0 1 (by decide) (by decide) (by decide),
        hdist 3 0 1 (by decide) (by decide) (by decide),
        hdist 4 0 1 (by decide) (by decide) (by decide)] at hsum
      linear_combination hsum
    refine ⟨-e * b, reduce _ fun i j k => ?_⟩
    have pairCase : ∀ i j, i ≠ j →
        C.toFun (u i) (u i) (u j) = -e * b * powerSum3.toFun (u i) (u i) (u j) := fun i j h => by
      rw [hpair i j h, powerSum3_pair h]; linear_combination -b * he
    by_cases hij : i = j
    · subst hij
      by_cases hik : i = k
      · subst hik; rw [hdiag, powerSum3_diag]; linear_combination 4 * b * he
      · exact pairCase i k hik
    · by_cases hik : i = k
      · subst hik
        rw [C.symm23, powerSum3.symm23]; exact pairCase i j hij
      · by_cases hjk : j = k
        · subst hjk
          rw [← rot C (u j) (u j) (u i), ← rot powerSum3 (u j) (u j) (u i)]
          exact pairCase j i (Ne.symm hij)
        · rw [hdist i j k hij hik hjk, powerSum3_distinct hij hik hjk]
          apply h3.mul_left_cancel
          rw [hd]; linear_combination 2 * b * he
  · refine ⟨0, reduce 0 fun i j k => ?_⟩
    obtain ⟨p, q, hpq, hi, hj, hk⟩ := exists_swap_fixing i j k
    have := hC (swap p q) (u i) (u j) (u k)
    rw [act_u, act_u, act_u, hi, hj, hk, hs p q hpq] at this
    rw [zero_mul]
    exact (mul_eq_zero.1 (show 2 * C.toFun (u i) (u j) (u k) = 0 by
      linear_combination this)).resolve_left h2

omit [IsDomain K] in
theorem act_mul (g h : S5) (x : V K) : act g (act h x) = act (g * h) x := by
  ext i
  show x.1 (h⁻¹ (g⁻¹ i)) = x.1 ((g * h)⁻¹ i)
  rw [mul_inv_rev]; rfl

/-- The average of a cubic over `S₅`, weighted by a character. -/
def average (C : SymTrilin K) (ψ : S5 →* K) : SymTrilin K where
  toFun x y z := ∑ g, ψ g⁻¹ * C.toFun (act g x) (act g y) (act g z)
  linear y z := ⟨fun a b => by
      rw [← sum_add_distrib]
      exact sum_congr rfl fun g _ => by rw [map_add, (C.linear _ _).map_add, mul_add],
    fun c a => by
      rw [smul_eq_mul, mul_sum]
      exact sum_congr rfl fun g _ => by
        rw [map_smul, (C.linear _ _).map_smul, smul_eq_mul, mul_left_comm]⟩
  symm12 x y z := sum_congr rfl fun g _ => by rw [C.symm12]
  symm23 x y z := sum_congr rfl fun g _ => by rw [C.symm23]

omit [IsDomain K] in
theorem average_semiinvariant (C : SymTrilin K) (ψ : S5 →* K) (h : S5) (x y z : V K) :
    (average C ψ).toFun (act h x) (act h y) (act h z) = ψ h * (average C ψ).toFun x y z := by
  show ∑ g, ψ g⁻¹ * C.toFun (act g (act h x)) (act g (act h y)) (act g (act h z)) =
    ψ h * ∑ g, ψ g⁻¹ * C.toFun (act g x) (act g y) (act g z)
  rw [mul_sum, ← Equiv.sum_comp (Equiv.mulRight h) fun g => ψ h * (ψ g⁻¹ * _)]
  refine sum_congr rfl fun g _ => ?_
  simp only [act_mul, Equiv.coe_mulRight]
  rw [← mul_assoc, ← map_mul, mul_inv_rev, mul_inv_cancel_left]

/-- **The canonical equations of an `S₅`-curve of genus 4 are Bring's.** Let `Q ≠ 0` be a quadric
on `V` that `S₅` multiplies by a character, and `C` a cubic, not a multiple of `Q`, that `S₅`
multiplies by a character modulo multiples of `Q`. Then `Q = C = 0` is the set
`Σ xᵢ² = Σ xᵢ³ = 0` in `V`, that is, Bring's curve. -/
theorem canonical_model_unique (h30 : IsUnit (30 : K)) (Q : SymBilin K) (χ : S5 →* K)
    (hQ : ∀ g x y, Q.toFun (act g x) (act g y) = χ g * Q.toFun x y)
    (hQ0 : ∃ x y, Q.toFun x y ≠ 0) (C : SymTrilin K) (ψ : S5 →* K) (m : S5 → V K →ₗ[K] K)
    (hC : ∀ g x, C.toFun (act g x) (act g x) (act g x) =
      ψ g * C.toFun x x x + m g x * Q.toFun x x)
    (hC0 : ¬ ∃ n : V K →ₗ[K] K, ∀ x, C.toFun x x x = n x * Q.toFun x x) (x : V K) :
    (Q.toFun x x = 0 ∧ C.toFun x x x = 0) ↔
      (∑ i, x.1 i ^ 2 = 0 ∧ ∑ i, x.1 i ^ 3 = 0) := by
  have p2 : ∀ x : V K, powerSum2.toFun x x = ∑ i, x.1 i ^ 2 := fun x => by
    simp only [sq]; rfl
  have p3 : ∀ x : V K, powerSum3.toFun x x x = ∑ i, x.1 i ^ 3 := fun x => by
    simp only [pow_succ, pow_zero, one_mul]; rfl
  obtain ⟨c, hc⟩ := quadric_unique h30 Q χ hQ
  have hc0 : c ≠ 0 := by
    rintro rfl
    obtain ⟨a, b, hab⟩ := hQ0
    exact hab (by rw [hc, zero_mul])
  obtain ⟨d, hd⟩ := cubic_unique h30 (average C ψ) ψ (average_semiinvariant C ψ)
  -- on the diagonal the average is `120 C` plus a multiple of `Q`
  let n : V K →ₗ[K] K := ∑ g, ψ g⁻¹ • m g
  have hav : ∀ x, d * ∑ i, x.1 i ^ 3 = 120 * C.toFun x x x + n x * Q.toFun x x := fun x => by
    rw [← p3, ← hd]
    show ∑ g, ψ g⁻¹ * C.toFun (act g x) (act g x) (act g x) = _
    have hterm : ∀ g : S5, ψ g⁻¹ * C.toFun (act g x) (act g x) (act g x) =
        C.toFun x x x + (ψ g⁻¹ • m g) x * Q.toFun x x := fun g => by
      have hu : ψ g⁻¹ * ψ g = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
      rw [hC, LinearMap.smul_apply, smul_eq_mul]; linear_combination C.toFun x x x * hu
    rw [sum_congr rfl fun g _ => hterm g, sum_add_distrib, ← sum_mul, ← LinearMap.sum_apply,
      sum_const, card_univ, show Fintype.card S5 = 120 by rw [Fintype.card_perm]; rfl]
    simp [n]
  have h120 : IsUnit (120 : K) := by
    have h2 : IsUnit (2 : K) := isUnit_of_dvd_unit ⟨15, by norm_num⟩ h30
    rw [show (120 : K) = 30 * (2 * 2) by norm_num]; exact h30.mul (h2.mul h2)
  have hd0 : d ≠ 0 := by
    rintro rfl
    obtain ⟨e, he⟩ := h120.exists_left_inv
    refine hC0 ⟨-e • n, fun x => ?_⟩
    rw [LinearMap.smul_apply, smul_eq_mul]
    linear_combination (-C.toFun x x x) * he - e * hav x
  rw [hc, p2]
  constructor
  · rintro ⟨h2, h3⟩
    have hs2 := (mul_eq_zero.1 h2).resolve_left hc0
    refine ⟨hs2, (mul_eq_zero.1 (?_ : d * _ = 0)).resolve_left hd0⟩
    rw [hav, h3, hc, p2, hs2]; ring
  · rintro ⟨h2, h3⟩
    refine ⟨by rw [h2, mul_zero], h120.mul_left_cancel ?_⟩
    have := hav x
    rw [h3, hc, p2, h2] at this
    linear_combination -this

/-- Bring's own cubic satisfies the last hypothesis of `canonical_model_unique`: `Σ xᵢ³` is not a
multiple of `Σ xᵢ²` on `V`. So the theorem is not vacuous. -/
theorem powerSum3_not_multiple (h30 : IsUnit (30 : K)) :
    ¬ ∃ n : V K →ₗ[K] K, ∀ x, powerSum3.toFun x x x = n x * powerSum2.toFun x x := by
  rintro ⟨n, hn⟩
  have h2 : IsUnit (2 : K) := isUnit_of_dvd_unit ⟨15, by norm_num⟩ h30
  have h5 : IsUnit (5 : K) := isUnit_of_dvd_unit ⟨6, by norm_num⟩ h30
  have h15 : IsUnit (15 : K) := isUnit_of_dvd_unit ⟨2, by norm_num⟩ h30
  have h20 : IsUnit (20 : K) := by
    rw [show (20 : K) = 5 * (2 * 2) by norm_num]; exact h5.mul (h2.mul h2)
  have h3 : ∀ i, n (u i) = 3 := fun i => h20.mul_left_cancel (by
    have := hn (u i)
    rw [powerSum3_diag, powerSum2_diag] at this
    linear_combination -this)
  have hs := sum_apply_u n.isLinear
  rw [sum_congr rfl fun i _ => h3 i, sum_const, card_univ, Fintype.card_fin] at hs
  exact h15.ne_zero (by rw [← hs]; norm_num)

end Forms

end MathlibExt.BringCanonicalUniqueness
