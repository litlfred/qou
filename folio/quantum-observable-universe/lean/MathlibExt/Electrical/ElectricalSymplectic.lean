import MathlibExt.Electrical.ElectricalBraidFamily
import MathlibExt.Electrical.ElectricalExpBraid
import Mathlib.LinearAlgebra.BilinearForm.Properties

/-!
# The electrical generators in the symplectic group (Lam–Pylyavskyy, Section 4)

For an alternating form `ω` on a `k`-module `V` and `x : V`, the map `v ↦ ω(x, v) x` has square
zero, so its exponential is `v ↦ v + a ω(x, v) x`, which preserves `ω`. If `x 0, …, x (m-1)` satisfy
`ω(xᵢ, xᵢ₊₁) = 1` and `ω(xᵢ, xⱼ) = 0` for `|i - j| > 1`, then `eᵢ = (-1)ⁱ ω(xᵢ, ·) xᵢ` satisfy the
relations of the electrical Lie algebra (`serreFamily_gen`). So Theorem 4.1 holds for the
one-parameter subgroups `exp (a eᵢ) = 1 + a eᵢ` of the symplectic group of `ω`
(`symplectic_theorem_4_1`). Here `k` is any commutative ring, with or without torsion.

`pathForm` is such a form on `k^m`, with `xᵢ` the standard basis. It is nondegenerate for even `m`
(`pathForm_nondegenerate`), so its isometry group is `Sp(2n, k)` when `m = 2n`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorems 3.1 and 4.1. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.ExpBraid

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V] (ω : LinearMap.BilinForm k V)

/-- The infinitesimal transvection `v ↦ ω(x, v) x`. -/
def trans (x : V) : Module.End k V := (ω x).smulRight x

@[simp] theorem trans_apply (x v : V) : trans ω x v = ω x v • x := rfl

/-- The electrical generators `eᵢ = (-1)ⁱ ω(xᵢ, ·) xᵢ`. -/
def gen {m : ℕ} (x : Fin m → V) (i : Fin m) : Module.End k V := (-1 : k) ^ (i : ℕ) • trans ω (x i)

variable {ω}

theorem gen_sq (hω : ω.IsAlt) {m : ℕ} (x : Fin m → V) (i : Fin m) : gen ω x i ^ 2 = 0 := by
  ext v
  simp [gen, pow_two, hω (x i)]

/-- Vectors whose only nonzero pairings are `ω(xᵢ, xᵢ₊₁) = 1`. -/
structure IsPath (ω : LinearMap.BilinForm k V) {m : ℕ} (x : Fin m → V) : Prop where
  next : ∀ i j : Fin m, (i : ℕ) + 1 = j → ω (x i) (x j) = 1
  far : ∀ i j : Fin m, (i : ℕ) + 1 < j → ω (x i) (x j) = 0

/-- The divided powers of a generator: `1, eᵢ, 0, 0, …`. -/
def genDivPow (hω : ω.IsAlt) {m : ℕ} (x : Fin m → V) (i : Fin m) : DivPow (gen ω x i) where
  pow n := if n = 0 then 1 else if n = 1 then gen ω x i else 0
  top := 2
  factorial_nsmul n := by
    rcases n with _ | _ | n
    · simp
    · simp
    · rw [if_neg (by omega), if_neg (by omega), smul_zero, pow_eq_zero_of_le (by omega) (gen_sq hω x i)]
  eq_zero n hn := by rw [if_neg (by omega), if_neg (by omega)]

/-- The one-parameter subgroup `exp (a eᵢ)`. -/
def expGen (hω : ω.IsAlt) {m : ℕ} (x : Fin m → V) (i : Fin m) (a : k) : Module.End k V :=
  (genDivPow hω x i).exp a

theorem expGen_eq (hω : ω.IsAlt) {m : ℕ} (x : Fin m → V) (i : Fin m) (a : k) :
    expGen hω x i a = 1 + a • gen ω x i := by
  simp [expGen, DivPow.exp, genDivPow, Finset.sum_range_succ]

/-- The one-parameter subgroups preserve the form. -/
theorem expGen_isometry (hω : ω.IsAlt) {m : ℕ} (x : Fin m → V) (i : Fin m) (a : k) (v w : V) :
    ω (expGen hω x i a v) (expGen hω x i a w) = ω v w := by
  have h : ω v (x i) = -ω (x i) v := by rw [hω.neg_eq]
  rw [expGen_eq hω]
  simp [gen, hω (x i), h]
  ring

/-- For neighbours `eᵢ eⱼ eᵢ = eᵢ`. -/
theorem gen_mul_gen_mul_gen (hω : ω.IsAlt) {m : ℕ} {x : Fin m → V} (hx : IsPath ω x)
    {i j : Fin m} (hij : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) :
    gen ω x i * gen ω x j * gen ω x i = gen ω x i := by
  have key : ∀ i j : Fin m, (i : ℕ) + 1 = j →
      gen ω x i * gen ω x j * gen ω x i = gen ω x i ∧
        gen ω x j * gen ω x i * gen ω x j = gen ω x j := by
    intro i j hij
    have h1 := hx.next i j hij
    have h2 : ω (x j) (x i) = -1 := by rw [← hω.neg_eq, h1]
    have s1 : (-1 : k) ^ (j : ℕ) = -(-1 : k) ^ (i : ℕ) := by rw [← hij, pow_succ]; ring
    have s2 : ((-1 : k) ^ (i : ℕ)) * (-1 : k) ^ (i : ℕ) = 1 := by rw [← mul_pow]; simp
    constructor
    · ext v
      simp only [gen, s1, Module.End.mul_apply, LinearMap.smul_apply, trans_apply, map_smul,
        h1, h2, smul_smul]
      congr 1
      linear_combination (-1 : k) ^ (i : ℕ) * ω (x i) v * s2
    · ext v
      simp only [gen, s1, Module.End.mul_apply, LinearMap.smul_apply, trans_apply, map_smul,
        h1, h2, smul_smul]
      congr 1
      linear_combination -(-1 : k) ^ (i : ℕ) * ω (x j) v * s2
  exact hij.elim (fun h => (key i j h).1) fun h => (key j i h).2

/-- The generators satisfy the relations of the electrical Lie algebra. -/
theorem serreFamily_gen (hω : ω.IsAlt) {m : ℕ} {x : Fin m → V} (hx : IsPath ω x) :
    SerreFamily (1 : k) (gen ω x) where
  far i j hij := by
    have h1 := hx.far i j hij
    have h2 : ω (x j) (x i) = 0 := by rw [← hω.neg_eq, h1, neg_zero]
    ext v
    simp [gen, h1, h2]
  near i j hij := by
    have sq : ∀ i, gen ω x i * gen ω x i = 0 := fun i => by rw [← pow_two, gen_sq hω]
    constructor
    · rw [gen_mul_gen_mul_gen hω hx (.inl hij), sq, zero_mul, mul_assoc, sq, mul_zero, add_zero,
        add_zero, mul_one, two_smul, two_mul]
    · rw [gen_mul_gen_mul_gen hω hx (.inr hij), sq, zero_mul, mul_assoc, sq, mul_zero, add_zero,
        add_zero, mul_one, two_smul, two_mul]

/-- **Lam–Pylyavskyy, Theorem 4.1**, for the generators of the symplectic group, over any
commutative ring.
Ref: [lam-pylyavskyy2015] Theorem 4.1. Cited result: arxiv-1103.3475v3#theorem:4.1 -/
theorem symplectic_theorem_4_1 (hω : ω.IsAlt) {m : ℕ} {x : Fin m → V} (hx : IsPath ω x) :
    (∀ i (a b : k), expGen hω x i a * expGen hω x i b = expGen hω x i (a + b)) ∧
    (∀ i j : Fin m, ((i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i) → ∀ a b : k,
      expGen hω x i a * expGen hω x j b = expGen hω x j b * expGen hω x i a) ∧
    (∀ i j : Fin m, ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) → ∀ a b c Si : k,
      (a + c + a * b * c) * Si = 1 →
      expGen hω x i a * expGen hω x j b * expGen hω x i c
        = expGen hω x j (b * c * Si) * expGen hω x i (a + c + a * b * c)
          * expGen hω x j (a * b * Si)) := by
  have sq : ∀ i, gen ω x i * gen ω x i = 0 := fun i => by rw [← pow_two, gen_sq hω]
  have hs := serreFamily_gen hω hx
  simp only [expGen_eq]
  refine ⟨fun i a b => ?_, fun i j hij a b => ?_, fun i j hij a b c Si hS => ?_⟩
  · simp only [add_mul, mul_add, smul_mul_smul_comm, sq, one_mul, mul_one]
    module
  · have hc : Commute (gen ω x i) (gen ω x j) :=
      hij.elim (hs.far i j) fun h => (hs.far j i h).symm
    exact ((Commute.one_left _).add_left
      ((Commute.one_right _).add_right ((hc.smul_left a).smul_right b))).eq
  · have := BraidFamily.electrical_braid_deformed (gen ω x i) (gen ω x j) (1 : k) (sq i) (sq j)
      (by rw [gen_mul_gen_mul_gen hω hx hij, one_smul])
      (by rw [gen_mul_gen_mul_gen hω hx hij.symm, one_smul]) a b c Si (by rw [one_mul]; exact hS)
    rwa [one_mul] at this

/-! ## The form on `k^m` -/

/-- A vector of `k^m`, continued by zero. -/
def pad {m : ℕ} : (Fin m → k) →ₗ[k] (ℕ → k) where
  toFun v i := if h : i < m then v ⟨i, h⟩ else 0
  map_add' v w := by ext i; by_cases h : i < m <;> simp [h]
  map_smul' a v := by ext i; by_cases h : i < m <;> simp [h]

/-- The form `ω(v, w) = Σᵢ (vᵢ wᵢ₊₁ - vᵢ₊₁ wᵢ)` on `k^m`. -/
def pathForm (k : Type*) [CommRing k] (m : ℕ) : LinearMap.BilinForm k (Fin m → k) :=
  LinearMap.mk₂ k (fun v w => ∑ i ∈ Finset.range m,
      (pad v i * pad w (i + 1) - pad v (i + 1) * pad w i))
    (fun v v' w => by simp only [map_add, Pi.add_apply, ← Finset.sum_add_distrib]
                      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun a v w => by simp only [map_smul, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
                     exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun v w w' => by simp only [map_add, Pi.add_apply, ← Finset.sum_add_distrib]
                      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun a v w => by simp only [map_smul, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
                     exact Finset.sum_congr rfl fun _ _ => by ring)

theorem pathForm_apply {m : ℕ} (v w : Fin m → k) : pathForm k m v w = ∑ i ∈ Finset.range m,
    (pad v i * pad w (i + 1) - pad v (i + 1) * pad w i) := rfl

theorem pathForm_isAlt (m : ℕ) : (pathForm k m).IsAlt := fun v => by
  rw [pathForm_apply]
  exact Finset.sum_eq_zero fun _ _ => by ring

theorem pad_single {m : ℕ} (j : Fin m) (i : ℕ) :
    pad (Pi.single j (1 : k)) i = if i = j then 1 else 0 := by
  by_cases h : i < m
  · simp [pad, h, Pi.single_apply, Fin.ext_iff]
  · have : i ≠ j := fun hj => h (hj ▸ j.2)
    simp [pad, h, this]

theorem pad_of_le {m : ℕ} (v : Fin m → k) {i : ℕ} (h : m ≤ i) : pad v i = 0 := by
  simp [pad, not_lt.mpr h]

/-- Pairing with a basis vector takes the difference of the two neighbouring coordinates. -/
theorem pathForm_single {m : ℕ} (v : Fin m → k) (j : Fin m) :
    pathForm k m v (Pi.single j 1) = (if (j : ℕ) = 0 then 0 else pad v (j - 1)) - pad v (j + 1) := by
  rw [pathForm_apply, Finset.sum_sub_distrib]
  congr 1
  · split_ifs with h
    · exact Finset.sum_eq_zero fun i _ => by simp [pad_single, h]
    · rw [Finset.sum_eq_single ((j : ℕ) - 1)]
      · rw [pad_single, if_pos (by omega), mul_one]
      · intro i _ hi; rw [pad_single, if_neg (by omega), mul_zero]
      · intro hj; exact absurd (Finset.mem_range.mpr (by omega)) hj
  · rw [Finset.sum_eq_single (j : ℕ)]
    · rw [pad_single, if_pos rfl, mul_one]
    · intro i _ hi; rw [pad_single, if_neg hi, mul_zero]
    · intro hj; exact absurd (Finset.mem_range.mpr j.2) hj

/-- The standard basis is a path. -/
theorem isPath_single (m : ℕ) : IsPath (pathForm k m) fun i => Pi.single i (1 : k) where
  next i j hij := by
    simp only [pathForm_single, pad_single]
    rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), sub_zero]
  far i j hij := by
    simp only [pathForm_single, pad_single]
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), sub_zero]

/-- For even `m` the form is nondegenerate: only `0` pairs to zero with every vector. -/
theorem pathForm_nondegenerate (n : ℕ) (v : Fin (2 * n) → k)
    (hv : ∀ w, pathForm k (2 * n) v w = 0) : v = 0 := by
  have h : ∀ j, j < 2 * n → (if j = 0 then 0 else pad v (j - 1)) = pad v (j + 1) := fun j hj =>
    sub_eq_zero.mp ((pathForm_single v ⟨j, hj⟩).symm.trans (hv _))
  have hodd : ∀ i, i < n → pad v (2 * i + 1) = 0 := by
    intro i
    induction i with
    | zero => intro hi; simpa using (h 0 (by omega)).symm
    | succ i ih =>
      intro hi
      have := h (2 * i + 2) (by omega)
      rw [if_neg (by omega), show 2 * i + 2 - 1 = 2 * i + 1 by omega, ih (by omega)] at this
      exact this.symm
  have heven : ∀ d i, i + d = n → pad v (2 * i) = 0 := by
    intro d
    induction d with
    | zero => intro i hi; exact pad_of_le v (by omega)
    | succ d ih =>
      intro i hi
      have := h (2 * i + 1) (by omega)
      rw [if_neg (by omega), show 2 * i + 1 - 1 = 2 * i by omega,
        show 2 * i + 1 + 1 = 2 * (i + 1) by ring, ih (i + 1) (by omega)] at this
      exact this
  ext i
  have hp : pad v i = v i := by simp [pad]
  rw [← hp, Pi.zero_apply]
  rcases Nat.even_or_odd' (i : ℕ) with ⟨j, hj | hj⟩
  · rw [hj]; exact heven (n - j) j (by omega)
  · rw [hj]; exact hodd j (by omega)

end MathlibExt.Electrical.ExpBraid
