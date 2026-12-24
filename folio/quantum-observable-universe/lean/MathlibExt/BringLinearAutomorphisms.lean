import MathlibExt.BringPlaneSextic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The linear automorphisms of Bring's curve are the permutations of the coordinates

In Fourier coordinates Bring's curve lies on the quadric `l₀ l₁ + l₂ l₃ = 0`, which has two families
of lines, and is the zero set of a cubic there. `linear_automorphism`: an invertible linear map that
carries the quadric and the cubic to multiples of themselves is a permutation of the five
coordinates, up to a scalar.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §2.
-/

set_option autoImplicit false

namespace BringLinearAutomorphisms

open Equiv Finset BringPlaneSextic

section Quadric

variable {K : Type*} [CommRing K]

/-- The quadric of Bring's curve in Fourier coordinates. -/
def qd (l : Fin 4 → K) : K := l 0 * l 1 + l 2 * l 3

/-- The cubic of Bring's curve in Fourier coordinates. -/
def cu (l : Fin 4 → K) : K := l 1 * l 3 ^ 2 - l 0 ^ 2 * l 3 - l 0 * l 2 ^ 2 + l 1 ^ 2 * l 2

/-- The point of the quadric with rulings `(a : b)` and `(c : d)`. -/
def tens (a b c d : K) : Fin 4 → K := ![a * c, b * d, a * d, -(b * c)]

theorem qd_tens (a b c d : K) : qd (tens a b c d) = 0 := by simp [qd, tens]; ring

theorem cu_tens (a b c d : K) : cu (tens a b c d) =
    -(a ^ 3 * c * d ^ 2) + a ^ 2 * b * c ^ 3 + a * b ^ 2 * d ^ 3 + b ^ 3 * c ^ 2 * d := by
  simp [cu, tens]; ring

/-- The polar form of the quadric. -/
def pol (v w : Fin 4 → K) : K := v 0 * w 1 + v 1 * w 0 + v 2 * w 3 + v 3 * w 2

theorem qd_add (v w : Fin 4 → K) : qd (v + w) = qd v + qd w + pol v w := by
  simp [qd, pol]; ring

theorem pol_tens (a b c d a' b' c' d' : K) :
    pol (tens a b c d) (tens a' b' c' d') = (a * b' - b * a') * (c * d' - d * c') := by
  simp [pol, tens]; ring

variable [IsDomain K] (hK : ∀ x : K, x ≠ 0 → IsUnit x)
include hK

/-- Every nonzero point of the quadric cone is a product. -/
theorem exists_tens {v : Fin 4 → K} (hv : qd v = 0) : ∃ a b c d, v = tens a b c d := by
  have key : ∀ x : K, x ≠ 0 → ∃ y, x * y = 1 := fun x hx => isUnit_iff_exists_inv.1 (hK x hx)
  simp only [qd] at hv
  by_cases h0 : v 0 = 0
  · by_cases h2 : v 2 = 0
    · -- `a = 0`
      by_cases h1 : v 1 = 0
      · refine ⟨0, 1, -v 3, 0, ?_⟩
        funext i; fin_cases i <;> simp [tens, h0, h1, h2]
      · refine ⟨0, 1, -v 3, v 1, ?_⟩
        funext i; fin_cases i <;> simp [tens, h0, h2]
    · obtain ⟨y, hy⟩ := key _ h2
      have h3 : v 3 = 0 := (mul_eq_zero.1 (by simpa [h0] using hv)).resolve_left h2
      refine ⟨1, y * v 1, 0, v 2, ?_⟩
      funext i; fin_cases i <;> simp [tens, h0, h3]
      linear_combination -v 1 * hy
  · obtain ⟨y, hy⟩ := key _ h0
    refine ⟨1, -(y * v 3), v 0, v 2, ?_⟩
    funext i; fin_cases i <;> simp [tens]
    · linear_combination y * hv - v 1 * hy
    · linear_combination -v 3 * hy

/-- Two vectors of the plane with zero determinant, the second nonzero. -/
theorem exists_smul {a b a' b' : K} (h : a * b' - b * a' = 0) (h0 : ¬ (a' = 0 ∧ b' = 0)) :
    ∃ t, a = t * a' ∧ b = t * b' := by
  by_cases ha : a' = 0
  · have hb : b' ≠ 0 := fun hb => h0 ⟨ha, hb⟩
    obtain ⟨y, hy⟩ := isUnit_iff_exists_inv.1 (hK _ hb)
    refine ⟨b * y, ?_, by linear_combination -b * hy⟩
    refine mul_right_cancel₀ hb ?_
    rw [ha] at h ⊢
    linear_combination h
  · obtain ⟨y, hy⟩ := isUnit_iff_exists_inv.1 (hK _ ha)
    refine ⟨a * y, by linear_combination -a * hy, ?_⟩
    refine mul_right_cancel₀ ha ?_
    linear_combination -h - a * b' * hy

/-- The combinatorial core: four products with the polar form of the standard basis, up to `m`. If
the first and third share the first ruling, the four span a tensor product of two bases. -/
theorem core {m : K} (hm : m ≠ 0) {a b c d : Fin 4 → K}
    (h01 : (a 0 * b 1 - b 0 * a 1) * (c 0 * d 1 - d 0 * c 1) = m)
    (h23 : (a 2 * b 3 - b 2 * a 3) * (c 2 * d 3 - d 2 * c 3) = m)
    (h03 : (a 0 * b 3 - b 0 * a 3) * (c 0 * d 3 - d 0 * c 3) = 0)
    (h12 : (a 1 * b 2 - b 1 * a 2) * (c 1 * d 2 - d 1 * c 2) = 0)
    (h13 : (a 1 * b 3 - b 1 * a 3) * (c 1 * d 3 - d 1 * c 3) = 0)
    (h02 : a 0 * b 2 - b 0 * a 2 = 0) :
    ∃ P Q R S p q r s : K, tens (a 0) (b 0) (c 0) (d 0) = tens P R p r ∧
      tens (a 1) (b 1) (c 1) (d 1) = tens Q S q s ∧
      tens (a 2) (b 2) (c 2) (d 2) = tens P R q s ∧
      tens (a 3) (b 3) (c 3) (d 3) = -tens Q S p r := by
  have n01 : a 0 * b 1 - b 0 * a 1 ≠ 0 := fun h => hm (by rw [← h01, h, zero_mul])
  have n01' : c 0 * d 1 - d 0 * c 1 ≠ 0 := fun h => hm (by rw [← h01, h, mul_zero])
  have n23 : a 2 * b 3 - b 2 * a 3 ≠ 0 := fun h => hm (by rw [← h23, h, zero_mul])
  have n23' : c 2 * d 3 - d 2 * c 3 ≠ 0 := fun h => hm (by rw [← h23, h, mul_zero])
  obtain ⟨t, ht, ht'⟩ := exists_smul hK (a := a 2) (b := b 2) (a' := a 0) (b' := b 0)
    (by linear_combination -h02) fun h => n01 (by rw [h.1, h.2]; ring)
  have n12 : a 1 * b 2 - b 1 * a 2 ≠ 0 := by
    have ht0 : t ≠ 0 := fun h => n23 (by rw [ht, ht', h]; ring)
    rw [ht, ht']
    exact fun h => mul_ne_zero ht0 n01 (by linear_combination -h)
  have e12 := (mul_eq_zero.1 h12).resolve_left n12
  obtain ⟨u, hu, hu'⟩ := exists_smul hK (a := c 2) (b := d 2) (a' := c 1) (b' := d 1)
    (by linear_combination -e12) fun h => n01' (by rw [h.1, h.2]; ring)
  have n03 : a 0 * b 3 - b 0 * a 3 ≠ 0 := fun h => n23 (by
    rw [ht, ht']; linear_combination t * h)
  have e03 := (mul_eq_zero.1 h03).resolve_left n03
  obtain ⟨w, hw, hw'⟩ := exists_smul hK (a := c 3) (b := d 3) (a' := c 0) (b' := d 0)
    (by linear_combination -e03) fun h => n01' (by rw [h.1, h.2]; ring)
  have n13 : c 1 * d 3 - d 1 * c 3 ≠ 0 := fun h => n23' (by
    rw [hu, hu']; linear_combination u * h)
  have e13 := (mul_eq_zero.1 h13).resolve_right n13
  obtain ⟨x, hx, hx'⟩ := exists_smul hK (a := a 3) (b := b 3) (a' := a 1) (b' := b 1)
    (by linear_combination -e13) fun h => n01 (by rw [h.1, h.2]; ring)
  have e : (t * u) * (x * w) = -1 := by
    refine mul_right_cancel₀ (mul_ne_zero n01 n01') ?_
    rw [ht, ht', hu, hu', hw, hw', hx, hx'] at h23
    linear_combination h01 - h23
  refine ⟨a 0, -(x * w) * a 1, b 0, -(x * w) * b 1, c 0, t * u * c 1, d 0, t * u * d 1, rfl,
    ?_, ?_, ?_⟩
  · funext i; fin_cases i <;> simp [tens]
    · linear_combination (a 1 * c 1) * e
    · linear_combination (b 1 * d 1) * e
    · linear_combination (a 1 * d 1) * e
    · linear_combination -(b 1 * c 1) * e
  · rw [ht, ht', hu, hu']
    funext i; fin_cases i <;> simp [tens] <;> ring
  · rw [hw, hw', hx, hx']
    funext i; fin_cases i <;> simp [tens] <;> ring

/-- **A linear map that preserves the quadric up to a factor is a tensor product**, up to the
exchange of the two rulings. -/
theorem exists_factor {m : K} (hm : m ≠ 0) (L : (Fin 4 → K) →ₗ[K] Fin 4 → K)
    (hL : ∀ l, qd (L l) = m * qd l) : ∃ P Q R S p q r s : K,
      (∀ a b c d, L (tens a b c d) =
        tens (P * a + Q * b) (R * a + S * b) (p * c + q * d) (r * c + s * d)) ∨
      ∀ a b c d, L (tens a b c d) =
        tens (P * c + Q * d) (R * c + S * d) (p * a + q * b) (r * a + s * b) := by
  let E : Fin 4 → Fin 4 → K := fun i => Pi.single i 1
  have hp : ∀ i j, pol (L (E i)) (L (E j)) = m * pol (E i) (E j) := fun i j => by
    have e1 := qd_add (L (E i)) (L (E j))
    rw [← map_add, hL, hL, hL, qd_add] at e1
    linear_combination -e1
  have h0 : ∀ i, ∃ a b c d, L (E i) = tens a b c d := fun i => exists_tens hK (by
    rw [hL]; fin_cases i <;> simp [E, qd])
  choose a b c d h using h0
  simp only [h, pol_tens] at hp
  have h01 := hp 0 1
  have h23 := hp 2 3
  have h03 := hp 0 3
  have h12 := hp 1 2
  have h13 := hp 1 3
  have h02 := hp 0 2
  simp [E, pol] at h01 h23 h03 h12 h13 h02
  have hl : ∀ l : Fin 4 → K, L l = l 0 • L (E 0) + l 1 • L (E 1) + l 2 • L (E 2) + l 3 • L (E 3) :=
    fun l => by
      conv_lhs => rw [show l = l 0 • E 0 + l 1 • E 1 + l 2 • E 2 + l 3 • E 3 by
        funext i; fin_cases i <;> simp [E]]
      simp only [map_add, map_smul]
  rcases h02 with h02 | h02
  · obtain ⟨P, Q, R, S, p, q, r, s, g0, g1, g2, g3⟩ := core hK hm h01 h23
      (mul_eq_zero.2 h03) (mul_eq_zero.2 h12) (mul_eq_zero.2 h13) h02
    refine ⟨P, Q, R, S, p, q, r, s, .inl fun x y z w => ?_⟩
    rw [hl, h, h, h, h, g0, g1, g2, g3]
    funext i; fin_cases i <;> simp [tens] <;> ring
  · obtain ⟨P, Q, R, S, p, q, r, s, g0, g1, g2, g3⟩ := core hK hm
      (a := c) (b := d) (c := a) (d := b) (by rw [mul_comm]; exact h01)
      (by rw [mul_comm]; exact h23)
      (by rw [mul_comm]; exact mul_eq_zero.2 h03) (by rw [mul_comm]; exact mul_eq_zero.2 h12)
      (by rw [mul_comm]; exact mul_eq_zero.2 h13) h02
    have sw : ∀ {a b c d a' b' c' d' : K}, tens c d a b = tens c' d' a' b' →
        tens a b c d = tens a' b' c' d' := fun e => by
      have e0 := congrFun e 0
      have e1 := congrFun e 1
      have e2 := congrFun e 2
      have e3 := congrFun e 3
      simp [tens] at e0 e1 e2 e3
      funext i; fin_cases i <;> simp [tens]
      · linear_combination e0
      · linear_combination e1
      · linear_combination e3
      · linear_combination e2
    have g3' : tens (c 3) (d 3) (a 3) (b 3) = tens (-Q) (-S) p r := by
      rw [g3]; funext i; fin_cases i <;> simp [tens]
    refine ⟨p, q, r, s, P, Q, R, S, .inr fun x y z w => ?_⟩
    rw [hl, h, h, h, h, sw g0, sw g1, sw g2, sw g3']
    funext i; fin_cases i <;> simp [tens] <;> ring

end Quadric

/-! ## The permutations in Fourier coordinates -/

section Perm

variable {K : Type*} [CommRing K]

/-- The point of the hyperplane `∑ xₖ = 0` with given Fourier coordinates, as a linear map. -/
def toX (z : K) : (Fin 4 → K) →ₗ[K] Fin 5 → K where
  toFun := ofCubics z
  map_add' l l' := by funext k; simp [ofCubics]; ring
  map_smul' c l := by funext k; simp [ofCubics]; ring

/-- The Fourier coordinates, as a linear map; `u` is the inverse of `5`. -/
def toL (z u : K) : (Fin 5 → K) →ₗ[K] Fin 4 → K where
  toFun x := fun i => u * fourier z x i
  map_add' x y := by
    funext i; fin_cases i <;> simp [fourier, Fin.sum_univ_five] <;> ring
  map_smul' c x := by
    funext i; fin_cases i <;> simp [fourier, Fin.sum_univ_five] <;> ring

/-- The permutation `σ` of the coordinates of `ℙ⁴`, in Fourier coordinates. -/
def T (z u : K) (σ : Perm (Fin 5)) : (Fin 4 → K) →ₗ[K] Fin 4 → K :=
  toL z u ∘ₗ LinearMap.funLeft K K σ ∘ₗ toX z

variable {z u : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (hu : 5 * u = 1)
include hz

theorem sum_toX (l : Fin 4 → K) : ∑ k, toX z l k = 0 := by
  have h5 := pow_five hz
  simp only [toX, LinearMap.coe_mk, AddHom.coe_mk, ofCubics, Fin.sum_univ_five]
  simp
  grind

include hu

theorem toL_toX (l : Fin 4 → K) : toL z u (toX z l) = l := by
  funext i
  have := congrFun (fourier_ofCubics hz l) i
  simp only [toL, toX, LinearMap.coe_mk, AddHom.coe_mk, this]
  linear_combination l i * hu

theorem toX_toL {x : Fin 5 → K} (hx : ∑ k, x k = 0) : toX z (toL z u x) = x := by
  have e : toL z u x = u • fourier z x := rfl
  rw [e, map_smul]
  funext k
  have := congrFun (ofCubics_fourier hz hx) k
  simp only [Pi.smul_apply, smul_eq_mul, toX, LinearMap.coe_mk, AddHom.coe_mk, this]
  linear_combination x k * hu

theorem toX_T (σ : Perm (Fin 5)) (l : Fin 4 → K) : toX z (T z u σ l) = toX z l ∘ σ :=
  toX_toL hz hu (by
    change ∑ k, toX z l (σ k) = 0
    rw [Equiv.sum_comp σ (toX z l)]; exact sum_toX hz l)

theorem T_T (σ τ : Perm (Fin 5)) (l : Fin 4 → K) : T z u σ (T z u τ l) = T z u (τ * σ) l := by
  change toL z u (toX z (T z u τ l) ∘ σ) = _
  rw [toX_T hz hu]; rfl

theorem T_one (l : Fin 4 → K) : T z u 1 l = l := toL_toX hz hu l

theorem qd_T (h10 : IsUnit (10 : K)) (σ : Perm (Fin 5)) (l : Fin 4 → K) :
    qd (T z u σ l) = qd l := by
  have h1 := sum_sq_ofCubics hz (T z u σ l)
  have h2 := sum_sq_ofCubics hz l
  have h3 : ∀ k, ofCubics z (T z u σ l) k = ofCubics z l (σ k) :=
    fun k => congrFun (toX_T hz hu σ l) k
  simp only [h3, Equiv.sum_comp σ fun k => ofCubics z l k ^ 2] at h1
  refine h10.mul_left_cancel ?_
  simp only [qd]
  linear_combination h1 - h2

theorem cu_T (h15 : IsUnit (15 : K)) (σ : Perm (Fin 5)) (l : Fin 4 → K) :
    cu (T z u σ l) = cu l := by
  have h1 := sum_cube_ofCubics hz (T z u σ l)
  have h2 := sum_cube_ofCubics hz l
  have h3 : ∀ k, ofCubics z (T z u σ l) k = ofCubics z l (σ k) :=
    fun k => congrFun (toX_T hz hu σ l) k
  simp only [h3, Equiv.sum_comp σ fun k => ofCubics z l k ^ 3] at h1
  refine h15.mul_left_cancel ?_
  simp only [cu]
  linear_combination h1 - h2

/-- The rotation of the coordinates is diagonal in Fourier coordinates. -/
theorem T_rot (l : Fin 4 → K) :
    T z u (finRotate 5) l = ![z * l 0, z ^ 4 * l 1, z ^ 2 * l 2, z ^ 3 * l 3] := by
  have h5 := pow_five hz
  have e : ∀ k, ofCubics z l (finRotate 5 k) =
      ofCubics z ![z * l 0, z ^ 4 * l 1, z ^ 2 * l 2, z ^ 3 * l 3] k := by
    intro k; fin_cases k <;> simp [ofCubics, finRotate_succ_apply] <;> grind
  rw [← toL_toX hz hu ![z * l 0, z ^ 4 * l 1, z ^ 2 * l 2, z ^ 3 * l 3]]
  exact congrArg (toL z u) (funext e)

theorem T_rot_pow (n : ℕ) (l : Fin 4 → K) : T z u (finRotate 5 ^ n) l =
    ![z ^ n * l 0, (z ^ 4) ^ n * l 1, (z ^ 2) ^ n * l 2, (z ^ 3) ^ n * l 3] := by
  induction n with
  | zero => rw [pow_zero, T_one hz hu]; funext i; fin_cases i <;> simp
  | succ n ih =>
    rw [pow_succ, ← T_T hz hu, ih, T_rot hz hu]
    funext i; fin_cases i <;> simp <;> ring

/-- The permutation `k ↦ 2 k` of `ℤ/5`. -/
def dbl : Perm (Fin 5) := ⟨![0, 2, 4, 1, 3], ![0, 3, 1, 4, 2], by decide, by decide⟩

/-- The permutation `k ↦ 2 k` exchanges the two rulings of the quadric. -/
theorem T_dbl (a b c d : K) : T z u dbl (tens a b c d) = tens (-c) d b a := by
  have h5 := pow_five hz
  have e : ∀ k, ofCubics z (tens a b c d) (dbl k) = ofCubics z (tens (-c) d b a) k := by
    intro k; fin_cases k <;> simp [ofCubics, dbl, tens] <;> grind
  rw [← toL_toX hz hu (tens (-c) d b a)]
  exact congrArg (toL z u) (funext e)

/-- The permutation that carries the first exceptional point to the class of `ε = z + z⁴`. -/
def s₁ : Perm (Fin 5) := ⟨![0, 3, 4, 1, 2], ![0, 3, 4, 1, 2], by decide, by decide⟩

/-- The permutation for `ε = z² + z³`. -/
def s₂ : Perm (Fin 5) := ⟨![0, 2, 1, 4, 3], ![0, 2, 1, 4, 3], by decide, by decide⟩

/-- The permutation `k ↦ - k`. -/
def s₀ : Perm (Fin 5) := ⟨![0, 4, 3, 2, 1], ![0, 4, 3, 2, 1], by decide, by decide⟩

omit hu in
theorem T_s₁ : T z u s₁ (tens 1 0 1 0) =
    (-u * (1 + 2 * (z + z ^ 4))) • ![1, 1, 1 + (z + z ^ 4), -(z + z ^ 4)] := by
  have h5 := pow_five hz
  funext i
  fin_cases i <;> simp [T, toL, toX, fourier, ofCubics, tens, s₁, Fin.sum_univ_five,
    LinearMap.funLeft] <;> grind

omit hu in
theorem T_s₂ : T z u s₂ (tens 1 0 1 0) =
    (-u * (1 + 2 * (z ^ 2 + z ^ 3))) • ![1, 1, 1 + (z ^ 2 + z ^ 3), -(z ^ 2 + z ^ 3)] := by
  have h5 := pow_five hz
  funext i
  fin_cases i <;> simp [T, toL, toX, fourier, ofCubics, tens, s₂, Fin.sum_univ_five,
    LinearMap.funLeft] <;> grind

theorem T_s₀ : T z u s₀ (tens 1 0 1 0) = -tens 0 1 0 1 := by
  have h5 := pow_five hz
  funext i
  fin_cases i <;> simp [T, toL, toX, fourier, ofCubics, tens, s₀, Fin.sum_univ_five,
    LinearMap.funLeft] <;> grind

end Perm

/-! ## The classification -/

section Main

variable {K : Type*} [CommRing K]

/-- The discriminant of a binary cubic. -/
def disc (A B C E : K) : K :=
  B ^ 2 * C ^ 2 - 4 * A * C ^ 3 - 4 * B ^ 3 * E - 27 * A ^ 2 * E ^ 2 + 18 * A * B * C * E

/-- The discriminant is a covariant of weight 6. -/
theorem disc_comp (A B C E P Q R S : K) :
    disc (A * P ^ 3 + B * P ^ 2 * R + C * P * R ^ 2 + E * R ^ 3)
      (3 * A * P ^ 2 * Q + B * (P ^ 2 * S + 2 * P * Q * R) + C * (2 * P * R * S + Q * R ^ 2) +
        3 * E * R ^ 2 * S)
      (3 * A * P * Q ^ 2 + B * (2 * P * Q * S + Q ^ 2 * R) + C * (P * S ^ 2 + 2 * Q * R * S) +
        3 * E * R * S ^ 2)
      (A * Q ^ 3 + B * Q ^ 2 * S + C * Q * S ^ 2 + E * S ^ 3) =
    (P * S - Q * R) ^ 6 * disc A B C E := by
  simp only [disc]; ring

variable [IsDomain K]

theorem exists_root {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) {x y : K}
    (h : y ^ 5 = x ^ 5) : ∃ n : ℕ, y = z ^ n * x := by
  have e : (y - x) * (y - z * x) * (y - z ^ 2 * x) * (y - z ^ 3 * x) * (y - z ^ 4 * x) = 0 := by
    linear_combination h + (-x * (x - y) * (x ^ 3 * z ^ 6 - x ^ 3 * z ^ 5 + x ^ 3 * z - x ^ 3
      - x ^ 2 * y * z ^ 5 + x ^ 2 * y * z - x ^ 2 * y + x * y ^ 2 * z ^ 3 + x * y ^ 2 * z
      - x * y ^ 2 - y ^ 3)) * hz
  rcases mul_eq_zero.1 e with e | e
  · rcases mul_eq_zero.1 e with e | e
    · rcases mul_eq_zero.1 e with e | e
      · rcases mul_eq_zero.1 e with e | e
        · exact ⟨0, by linear_combination e⟩
        · exact ⟨1, by linear_combination e⟩
      · exact ⟨2, by linear_combination e⟩
    · exact ⟨3, by linear_combination e⟩
  · exact ⟨4, by linear_combination e⟩

omit [IsDomain K] in
theorem golden₁ {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) :
    (z + z ^ 4) ^ 2 + (z + z ^ 4) - 1 = 0 := by linear_combination (z^4 - z^3 + 2*z - 1) * hz

omit [IsDomain K] in
theorem golden₂ {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) :
    (z ^ 2 + z ^ 3) ^ 2 + (z ^ 2 + z ^ 3) - 1 = 0 := by linear_combination (z^2 + z - 1) * hz

omit [IsDomain K] in
theorem golden_mul {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) :
    (z + z ^ 4) * (z ^ 2 + z ^ 3) = -1 := by linear_combination (z^3 - z + 1) * hz

omit [IsDomain K] in
theorem golden_pow {e : K} (he : e ^ 2 + e - 1 = 0) : e ^ 5 = 5 * e - 3 := by
  linear_combination (e ^ 3 - e ^ 2 + 2 * e - 3) * he

variable {z u : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (hu : 5 * u = 1)
  (h2 : (2 : K) ≠ 0)
include hz h2

/-- The image of the first exceptional point under a pair of maps of the rulings that carries the
curve to itself is one of the twelve even exceptional points. -/
theorem vertex {P Q R S p r μ : K} (hμ : μ ≠ 0) (hd : P * S - Q * R ≠ 0)
    (H : ∀ a b, cu (tens (P * a + Q * b) (R * a + S * b) p r) = μ * (a ^ 2 * b)) :
    (R = 0 ∧ r = 0) ∨ (P = 0 ∧ p = 0) ∨ ∃ (n : ℕ) (e : K),
      (e = z + z ^ 4 ∨ e = z ^ 2 + z ^ 3) ∧ p = z ^ n * (e * r) ∧
        P = (z ^ n) ^ 2 * (1 + e) * R := by
  simp only [cu_tens] at H
  have e0 := H 1 0
  have e3 := H 0 1
  have e1 := H 1 1
  have e2 := H 1 (-1)
  have c0 : -p * r ^ 2 * P ^ 3 + p ^ 3 * P ^ 2 * R + r ^ 3 * P * R ^ 2 + p ^ 2 * r * R ^ 3 = 0 := by
    linear_combination e0
  have c3 : -p * r ^ 2 * Q ^ 3 + p ^ 3 * Q ^ 2 * S + r ^ 3 * Q * S ^ 2 + p ^ 2 * r * S ^ 3 = 0 := by
    linear_combination e3
  have c1 : 3 * (-p * r ^ 2) * P ^ 2 * Q + p ^ 3 * (P ^ 2 * S + 2 * P * Q * R) +
      r ^ 3 * (2 * P * R * S + Q * R ^ 2) + 3 * (p ^ 2 * r) * R ^ 2 * S = μ := by
    refine mul_left_cancel₀ h2 ?_
    linear_combination e1 - e2 - 2 * e3
  have c2 : 3 * (-p * r ^ 2) * P * Q ^ 2 + p ^ 3 * (2 * P * Q * S + Q ^ 2 * R) +
      r ^ 3 * (P * S ^ 2 + 2 * Q * R * S) + 3 * (p ^ 2 * r) * R * S ^ 2 = 0 := by
    refine mul_left_cancel₀ h2 ?_
    linear_combination e1 + e2 - 2 * e0
  have D := disc_comp (-p * r ^ 2) (p ^ 3) (r ^ 3) (p ^ 2 * r) P Q R S
  rw [c0, c1, c2, c3] at D
  have D' : (P * S - Q * R) ^ 6 * (2 * 2 * (p * r) * ((p ^ 5 - ((z + z ^ 4) * r) ^ 5) *
      (p ^ 5 - ((z ^ 2 + z ^ 3) * r) ^ 5))) = 0 := by
    have e : (p ^ 5 - ((z + z ^ 4) * r) ^ 5) * (p ^ 5 - ((z ^ 2 + z ^ 3) * r) ^ 5) =
        p ^ 10 + 11 * p ^ 5 * r ^ 5 - r ^ 10 := by
      have e1 : (z + z ^ 4) ^ 5 + (z ^ 2 + z ^ 3) ^ 5 = -11 := by
        rw [golden_pow (golden₁ hz), golden_pow (golden₂ hz)]; linear_combination 5 * hz
      have e2 : (z + z ^ 4) ^ 5 * (z ^ 2 + z ^ 3) ^ 5 = -1 := by
        rw [← mul_pow, golden_mul hz]; ring
      linear_combination -(p ^ 5 * r ^ 5) * e1 + r ^ 10 * e2
    rw [e]
    simp only [disc] at D
    linear_combination D
  have fin : ∀ (n : ℕ) (e : K), e ^ 2 + e - 1 = 0 → r ≠ 0 → p = z ^ n * (e * r) →
      P = (z ^ n) ^ 2 * (1 + e) * R := by
    intro n e he hr hp
    have hw : (z ^ n) ^ 5 = 1 := by rw [← pow_mul, mul_comm, pow_mul, pow_five hz, one_pow]
    generalize z ^ n = w at hp hw ⊢
    subst hp
    have hw0 : w ≠ 0 := by rintro rfl; simp at hw
    have he0 : e ≠ 0 := by rintro rfl; simp at he
    have F : (r ^ 3 * w ^ 2 * e) * ((w ^ 3 * P + e * R) ^ 2 * (w ^ 3 * P - (1 + e) * R)) = 0 := by
      linear_combination -c0 + P * e * r ^ 3 * (P ^ 2 * w ^ 6 + P ^ 2 * w + P * R * e * w ^ 3
        - P * R * w ^ 3 - R ^ 2 * e ^ 2 - 2 * R ^ 2 * e) * hw + R * r ^ 3 * (P ^ 2 * e * w ^ 3
        - P * R * e - P * R - R ^ 2 * e ^ 2 * w ^ 2) * he
    have F' := (mul_eq_zero.1 F).resolve_left
      (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr) (pow_ne_zero _ hw0)) he0)
    rcases mul_eq_zero.1 F' with F' | F'
    · exfalso
      have F'' := pow_eq_zero_iff two_ne_zero |>.1 F'
      have hP : P = -w ^ 2 * e * R := by linear_combination w ^ 2 * F'' - P * hw
      subst hP
      refine hμ (c1.symm.trans ?_)
      linear_combination R ^ 2 * e ^ 3 * r ^ 3 * (-2 * Q * e - 3 * Q + S * e ^ 2 * w ^ 2) * hw
        + R ^ 2 * r ^ 3 * (-2 * Q * e ^ 2 - Q * e - Q + S * e ^ 3 * w ^ 2 - S * e ^ 2 * w ^ 2
        + 2 * S * e * w ^ 2) * he
    · linear_combination w ^ 2 * F' - P * hw
  by_cases hr : r = 0
  · left
    refine ⟨?_, hr⟩
    subst hr
    have hp : p ≠ 0 := by rintro rfl; exact hμ (by rw [← c1]; ring)
    by_contra hR
    have : P = 0 := by
      have : p ^ 3 * R * P ^ 2 = 0 := by linear_combination c0
      exact pow_eq_zero_iff two_ne_zero |>.1
        ((mul_eq_zero.1 this).resolve_left (mul_ne_zero (pow_ne_zero _ hp) hR))
    subst this
    exact hμ (by rw [← c1]; ring)
  by_cases hp : p = 0
  · right; left
    refine ⟨?_, hp⟩
    subst hp
    by_contra hP
    have : R = 0 := by
      have : r ^ 3 * P * R ^ 2 = 0 := by linear_combination c0
      exact pow_eq_zero_iff two_ne_zero |>.1
        ((mul_eq_zero.1 this).resolve_left (mul_ne_zero (pow_ne_zero _ hr) hP))
    subst this
    exact hμ (by rw [← c1]; ring)
  right; right
  have D1 := (mul_eq_zero.1 ((mul_eq_zero.1 D').resolve_left (pow_ne_zero _ hd))).resolve_left
    (mul_ne_zero (mul_ne_zero h2 h2) (mul_ne_zero hp hr))
  rcases mul_eq_zero.1 D1 with D1 | D1
  · obtain ⟨n, hn⟩ := exists_root hz (sub_eq_zero.1 D1)
    exact ⟨n, _, .inl rfl, hn, fin n _ (golden₁ hz) hr hn⟩
  · obtain ⟨n, hn⟩ := exists_root hz (sub_eq_zero.1 D1)
    exact ⟨n, _, .inr rfl, hn, fin n _ (golden₂ hz) hr hn⟩

omit [IsDomain K] hz h2 in
/-- Two linear maps that agree on the quadric cone are equal. -/
theorem ext_tens {L M : (Fin 4 → K) →ₗ[K] Fin 4 → K}
    (h : ∀ a b c d, L (tens a b c d) = M (tens a b c d)) (l : Fin 4 → K) : L l = M l := by
  have e : l = l 0 • tens 1 0 1 0 + l 1 • tens 0 1 0 1 + l 2 • tens 1 0 0 1 -
      l 3 • tens 0 1 1 0 := by
    funext i; fin_cases i <;> simp [tens]
  rw [e]
  simp only [map_sub, map_add, map_smul, h]

omit [IsDomain K] hz h2 in
theorem pol_map {m : K} {L : (Fin 4 → K) →ₗ[K] Fin 4 → K} (hL : ∀ l, qd (L l) = m * qd l)
    (v w : Fin 4 → K) : pol (L v) (L w) = m * pol v w := by
  have e1 := qd_add (L v) (L w)
  rw [← map_add, hL, hL, hL, qd_add] at e1
  linear_combination -e1

include hu

omit h2 in
/-- A pair of maps that fixes the first exceptional point is a power of the rotation. -/
theorem eq_rot {m μ P Q R S p q r s : K} (hR : R = 0) (hr : r = 0)
    (hm : (P * S - Q * R) * (p * s - q * r) = m) (hm0 : m ≠ 0)
    {L : (Fin 4 → K) →ₗ[K] Fin 4 → K}
    (H : ∀ a b c d, L (tens a b c d) =
      tens (P * a + Q * b) (R * a + S * b) (p * c + q * d) (r * c + s * d))
    (hC : ∀ a b c d, cu (L (tens a b c d)) = μ * cu (tens a b c d)) :
    ∃ (c : K) (σ : Perm (Fin 5)), ∀ l, L l = c • T z u σ l := by
  subst hR hr
  simp only [H, cu_tens] at hC
  have hPS : P * S ≠ 0 := fun h => hm0 (by rw [← hm]; linear_combination (p * s) * h)
  have hps : p * s ≠ 0 := fun h => hm0 (by rw [← hm]; linear_combination (P * S) * h)
  have hP := left_ne_zero_of_mul hPS
  have hS := right_ne_zero_of_mul hPS
  have hp := left_ne_zero_of_mul hps
  have hs := right_ne_zero_of_mul hps
  have hq : q = 0 := by
    have e : P ^ 3 * s ^ 2 * q = 0 := by linear_combination -hC 1 0 0 1
    exact (mul_eq_zero.1 e).resolve_left (mul_ne_zero (pow_ne_zero _ hP) (pow_ne_zero _ hs))
  subst hq
  have hQ : Q = 0 := by
    have e : S ^ 2 * s ^ 3 * Q = 0 := by linear_combination hC 0 1 0 1
    exact (mul_eq_zero.1 e).resolve_left (mul_ne_zero (pow_ne_zero _ hS) (pow_ne_zero _ hs))
  subst hQ
  have e1 : P ^ 3 * p * s ^ 2 = μ := by linear_combination -hC 1 0 1 1
  have e2 : P ^ 2 * S * p ^ 3 = μ := by linear_combination hC 1 1 1 0
  have e3 : P * S ^ 2 * s ^ 3 = μ := by linear_combination hC 1 1 0 1
  have g1 : P * s ^ 2 = S * p ^ 2 := by
    refine mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 2 hP) hp) ?_
    linear_combination e1 - e2
  have g2 : P * p ^ 3 = S * s ^ 3 := by
    refine mul_left_cancel₀ hPS ?_
    linear_combination e2 - e3
  have g3 : s ^ 5 = p ^ 5 := by
    refine mul_left_cancel₀ hS ?_
    linear_combination -s ^ 2 * g2 + p ^ 3 * g1
  obtain ⟨n, rfl⟩ := exists_root hz g3
  have hw : (z ^ n) ^ 5 = 1 := by rw [← pow_mul, mul_comm, pow_mul, pow_five hz, one_pow]
  have g4 : S = P * (z ^ n) ^ 2 := by
    refine mul_right_cancel₀ (pow_ne_zero 2 hp) ?_
    linear_combination -g1
  refine ⟨P * p * (z ^ n) ^ 4, finRotate 5 ^ n, ext_tens (M := (P * p * (z ^ n) ^ 4) •
    T z u (finRotate 5 ^ n)) fun a b c d => ?_⟩
  rw [H, LinearMap.smul_apply, T_rot_pow hz hu, g4]
  simp only [← pow_mul, mul_comm _ n] at hw ⊢
  simp only [pow_mul] at hw ⊢
  generalize z ^ n = w at hw
  funext i
  fin_cases i <;> simp [tens]
  · linear_combination -(P * p * a * c) * hw
  · linear_combination -(P * p * b * d * w ^ 3) * hw
  · linear_combination -(P * p * a * d * w) * hw
  · linear_combination -(P * p * b * c * w ^ 2) * hw

/-- The image of the first exceptional point is one of its images under permutations. -/
theorem exists_perm_vertex {P Q R S p r μ : K} (hμ : μ ≠ 0) (hd : P * S - Q * R ≠ 0)
    (H : ∀ a b, cu (tens (P * a + Q * b) (R * a + S * b) p r) = μ * (a ^ 2 * b)) :
    ∃ (c : K) (σ : Perm (Fin 5)), tens P R p r = c • T z u σ (tens 1 0 1 0) := by
  rcases vertex hz h2 hμ hd H with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨n, e, he, hp, hP⟩
  · refine ⟨P * p, 1, ?_⟩
    rw [T_one hz hu]; funext i; fin_cases i <;> simp [tens]
  · refine ⟨-(R * r), s₀, ?_⟩
    rw [T_s₀ hz hu]; funext i; fin_cases i <;> simp [tens]
  · have hw : (z ^ n) ^ 5 = 1 := by rw [← pow_mul, mul_comm, pow_mul, pow_five hz, one_pow]
    have hg : e ^ 2 + e - 1 = 0 := by
      rcases he with rfl | rfl
      exacts [golden₁ hz, golden₂ hz]
    have hs : ∃ s, T z u s (tens 1 0 1 0) = (-u * (1 + 2 * e)) • ![1, 1, 1 + e, -e] := by
      rcases he with rfl | rfl
      exacts [⟨s₁, T_s₁ hz⟩, ⟨s₂, T_s₂ hz⟩]
    obtain ⟨s, hs⟩ := hs
    refine ⟨-(1 + 2 * e) * (R * r * (z ^ n) ^ 4), s * finRotate 5 ^ (4 * n), ?_⟩
    rw [← T_T hz hu, hs, T_rot_pow hz hu, hp, hP]
    have hk : (1 + 2 * e) ^ 2 * u = 1 := by linear_combination 4 * u * hg + hu
    simp only [← pow_mul, mul_comm _ n, mul_left_comm _ n, mul_assoc] at hw ⊢
    simp only [pow_mul] at hw ⊢
    generalize z ^ n = w at hw
    funext i
    fin_cases i <;> simp [tens]
    · linear_combination R * r * w ^ 3 * hg - R * r * w ^ 8 * hk - R * r * w ^ 3 * hw
    · linear_combination -(R * r * w ^ 20) * hk - R * r * (w ^ 15 + w ^ 10 + w ^ 5 + 1) * hw
    · linear_combination -((1 + e) * R * r * w ^ 12) * hk -
        (1 + e) * R * r * (w ^ 7 + w ^ 2) * hw
    · linear_combination e * R * r * w ^ 16 * hk + e * R * r * (w ^ 11 + w ^ 6 + w) * hw

/-- The classification for a map that fixes the first exceptional point. -/
theorem eq_perm_of_fixed (hK : ∀ x : K, x ≠ 0 → IsUnit x) {m μ c : K} (hm0 : m ≠ 0) (hμ : μ ≠ 0)
    {L' : (Fin 4 → K) →ₗ[K] Fin 4 → K} (hL' : ∀ l, qd (L' l) = m * qd l)
    (hC'' : ∀ l, qd l = 0 → cu (L' l) = μ * cu l) (h0 : L' (tens 1 0 1 0) = c • tens 1 0 1 0) :
    ∃ (c : K) (τ : Perm (Fin 5)), ∀ l, L' l = c • T z u τ l := by
  have hc : c ≠ 0 := by
    rintro rfl
    have e := pol_map hL' (tens 1 0 1 0) (tens 0 1 0 1)
    rw [h0, pol_tens] at e
    simp [pol] at e
    exact hm0 e.symm
  have hzero : ∀ {A B C D : K}, tens A B C D = c • tens 1 0 1 0 → B = 0 ∧ D = 0 := by
    intro A B C D h
    have e0 := congrFun h 0
    have e2 := congrFun h 2
    have e3 := congrFun h 3
    simp [tens] at e0 e2 e3
    have hA : A ≠ 0 := by rintro rfl; exact hc (by simpa using e0.symm)
    have hC : C ≠ 0 := by rintro rfl; exact hc (by simpa using e0.symm)
    exact ⟨e3.resolve_right hC, e2.resolve_left hA⟩
  obtain ⟨P', Q', R', S', p', q', r', s', H' | H'⟩ := exists_factor hK hm0 L' hL'
  · have h1 := (H' 1 0 1 0).symm.trans h0
    simp only [mul_one, mul_zero, add_zero] at h1
    obtain ⟨hR, hr⟩ := hzero h1
    refine eq_rot hz hu hR hr ?_ hm0 H' fun a b c d => hC'' _ (qd_tens a b c d)
    have e := pol_map hL' (tens 1 0 1 0) (tens 0 1 0 1)
    rw [H', H', pol_tens, pol_tens] at e
    linear_combination e
  · exfalso
    have h1 := (H' 1 0 1 0).symm.trans h0
    simp only [mul_one, mul_zero, add_zero] at h1
    obtain ⟨rfl, rfl⟩ := hzero h1
    have hf : ∀ a b c d, cu (L' (tens a b c d)) = μ * cu (tens a b c d) :=
      fun a b c d => hC'' _ (qd_tens a b c d)
    simp only [H', cu_tens] at hf
    have f1 := hf 1 0 1 1
    have f2 := hf 1 0 1 (-1)
    have f3 := hf 1 0 0 1
    have hSp : p' ^ 3 * S' ≠ 0 := fun h => hμ (by
      linear_combination f1 - (P' + Q') ^ 2 * h)
    have hQ : Q' = 0 := by
      have e : (p' ^ 3 * S') * Q' ^ 2 = 0 := by linear_combination f3
      exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 e).resolve_left hSp)
    subst hQ
    refine mul_ne_zero h2 hμ ?_
    linear_combination f1 + f2

omit hz hu h2 in
/-- A map that keeps the rulings has nonzero determinants on both, and a nonzero factor `μ`. -/
theorem nondegenerate {m μ P Q R S p q r s : K} (hm0 : m ≠ 0)
    {L : (Fin 4 → K) →ₗ[K] Fin 4 → K} (hL : ∀ l, qd (L l) = m * qd l)
    (H : ∀ a b c d, L (tens a b c d) =
      tens (P * a + Q * b) (R * a + S * b) (p * c + q * d) (r * c + s * d))
    (hC : ∀ l, qd l = 0 → cu (L l) = μ * cu l) : P * S - Q * R ≠ 0 ∧ μ ≠ 0 := by
  have hm : (P * S - Q * R) * (p * s - q * r) = m := by
    have e := pol_map hL (tens 1 0 1 0) (tens 0 1 0 1)
    rw [H, H, pol_tens, pol_tens] at e
    linear_combination e
  have hd : P * S - Q * R ≠ 0 := fun h => hm0 (by rw [← hm, h, zero_mul])
  have hd' : p * s - q * r ≠ 0 := fun h => hm0 (by rw [← hm, h, mul_zero])
  refine ⟨hd, ?_⟩
  rintro rfl
  have e := hC _ (qd_tens (S - Q) (P - R) s (-r))
  rw [H, cu_tens, zero_mul] at e
  refine mul_ne_zero (pow_ne_zero 3 hd) (pow_ne_zero 3 hd') ?_
  rw [← e]
  ring

/-- The first exceptional point goes to one of its images under permutations. -/
theorem exists_perm_image {m μ P Q R S p q r s : K} (hm0 : m ≠ 0)
    {L : (Fin 4 → K) →ₗ[K] Fin 4 → K} (hL : ∀ l, qd (L l) = m * qd l)
    (H : ∀ a b c d, L (tens a b c d) =
      tens (P * a + Q * b) (R * a + S * b) (p * c + q * d) (r * c + s * d))
    (hC : ∀ l, qd l = 0 → cu (L l) = μ * cu l) :
    ∃ (c : K) (σ : Perm (Fin 5)), L (tens 1 0 1 0) = c • T z u σ (tens 1 0 1 0) := by
  obtain ⟨hd, hμ⟩ := nondegenerate hm0 hL H hC
  have e0 : ∀ a b, L (tens a b 1 0) = tens (P * a + Q * b) (R * a + S * b) p r := fun a b => by
    rw [H, mul_one, mul_one, mul_zero, mul_zero, add_zero, add_zero]
  obtain ⟨c, σ, hσ⟩ := exists_perm_vertex hz hu h2 hμ hd fun a b => by
    rw [← e0, hC _ (qd_tens a b 1 0), cu_tens]; ring
  refine ⟨c, σ, ?_⟩
  rw [← hσ, e0, mul_one, mul_one, mul_zero, mul_zero, add_zero, add_zero]

/-- The classification for a map that keeps the two rulings. -/
theorem eq_perm_of_form (hK : ∀ x : K, x ≠ 0 → IsUnit x) (h10 : IsUnit (10 : K))
    (h15 : IsUnit (15 : K)) {m μ P Q R S p q r s : K} (hm0 : m ≠ 0)
    {L : (Fin 4 → K) →ₗ[K] Fin 4 → K} (hL : ∀ l, qd (L l) = m * qd l)
    (H : ∀ a b c d, L (tens a b c d) =
      tens (P * a + Q * b) (R * a + S * b) (p * c + q * d) (r * c + s * d))
    (hC : ∀ l, qd l = 0 → cu (L l) = μ * cu l) :
    ∃ (c : K) (σ : Perm (Fin 5)), ∀ l, L l = c • T z u σ l := by
  obtain ⟨c, σ, hσ⟩ := exists_perm_image hz hu h2 hm0 hL H hC
  -- compose with the inverse permutation
  obtain ⟨c', τ, hτ⟩ := eq_perm_of_fixed (L' := T z u σ⁻¹ ∘ₗ L) (c := c) hz hu h2 hK hm0
    (nondegenerate hm0 hL H hC).2
    (fun l => by rw [LinearMap.comp_apply, qd_T hz hu h10, hL])
    (fun l hl => by rw [LinearMap.comp_apply, cu_T hz hu h15, hC l hl])
    (by rw [LinearMap.comp_apply, hσ, map_smul, T_T hz hu, mul_inv_cancel, T_one hz hu])
  refine ⟨c', τ * σ, fun l => ?_⟩
  rw [← T_T hz hu, ← map_smul, ← hτ, LinearMap.comp_apply, T_T hz hu, inv_mul_cancel,
    T_one hz hu]

/-- **The linear automorphisms of Bring's curve in Fourier coordinates are the permutations**, up
to a scalar. -/
theorem eq_perm (hK : ∀ x : K, x ≠ 0 → IsUnit x) (h10 : IsUnit (10 : K))
    (h15 : IsUnit (15 : K)) {m μ : K} (hm0 : m ≠ 0)
    {L : (Fin 4 → K) →ₗ[K] Fin 4 → K} (hL : ∀ l, qd (L l) = m * qd l)
    (hC : ∀ l, qd l = 0 → cu (L l) = μ * cu l) :
    ∃ (c : K) (σ : Perm (Fin 5)), ∀ l, L l = c • T z u σ l := by
  obtain ⟨P, Q, R, S, p, q, r, s, H | H⟩ := exists_factor hK hm0 L hL
  · exact eq_perm_of_form hz hu h2 hK h10 h15 hm0 hL H hC
  · obtain ⟨c, σ, h⟩ := eq_perm_of_form (P := Q) (Q := P) (R := S) (S := R) (p := -p) (q := q)
      (r := -r) (s := s) (L := L ∘ₗ T z u dbl) hz hu h2 hK h10 h15 hm0
      (fun l => (hL _).trans (by rw [qd_T hz hu h10]))
      (fun a b c d => by
        change L (T z u dbl (tens a b c d)) = _
        rw [T_dbl hz hu, H]
        congr 1 <;> ring)
      (fun l hl => (hC _ (by rw [qd_T hz hu h10, hl])).trans (by rw [cu_T hz hu h15]))
    refine ⟨c, dbl⁻¹ * σ, fun l => ?_⟩
    rw [← T_T hz hu, ← h]
    change _ = L (T z u dbl (T z u dbl⁻¹ l))
    rw [T_T hz hu, inv_mul_cancel, T_one hz hu]

end Main

/-- **Every linear automorphism of Bring's curve is a permutation of the five coordinates.**
Let `A` be a linear map of the space `K⁵` that carries the hyperplane `∑ xₖ = 0` to itself,
multiplies `∑ xₖ²` on it by `m ≠ 0`, and multiplies `∑ xₖ³` by `μ` at the points of the hyperplane
with `∑ xₖ² = 0`. Then on the hyperplane `A x = c · (x ∘ σ)` for one permutation `σ` and one scalar
`c ≠ 0`. -/
theorem linear_automorphism {K : Type*} [CommRing K] [IsDomain K]
    (hK : ∀ x : K, x ≠ 0 → IsUnit x) {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
    (h30 : (30 : K) ≠ 0) {m μ : K} (hm : m ≠ 0) (A : (Fin 5 → K) →ₗ[K] Fin 5 → K)
    (h1 : ∀ x, ∑ k, x k = 0 → ∑ k, A x k = 0)
    (hq : ∀ x, ∑ k, x k = 0 → ∑ k, A x k ^ 2 = m * ∑ k, x k ^ 2)
    (hc : ∀ x, ∑ k, x k = 0 → ∑ k, x k ^ 2 = 0 → ∑ k, A x k ^ 3 = μ * ∑ k, x k ^ 3) :
    ∃ (c : K) (σ : Perm (Fin 5)), c ≠ 0 ∧ ∀ x, ∑ k, x k = 0 → ∀ k, A x k = c * x (σ k) := by
  have h2 : (2 : K) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : K) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have h10 : (10 : K) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  have h15 : (15 : K) ≠ 0 := fun h => h30 (by linear_combination 2 * h)
  obtain ⟨u, hu⟩ := isUnit_iff_exists_inv.1 (hK _ h5)
  let L := toL z u ∘ₗ A ∘ₗ toX z
  have hX : ∀ l, toX z (L l) = A (toX z l) := fun l => toX_toL hz hu (h1 _ (sum_toX hz l))
  have hL : ∀ l, qd (L l) = m * qd l := fun l => by
    have e1 : ∑ k, toX z (L l) k ^ 2 = -10 * _ := sum_sq_ofCubics hz (L l)
    have e2 : ∑ k, toX z l k ^ 2 = -10 * _ := sum_sq_ofCubics hz l
    rw [hX, hq _ (sum_toX hz l), e2] at e1
    refine mul_left_cancel₀ h10 ?_
    simp only [qd]
    linear_combination e1
  have hC : ∀ l, qd l = 0 → cu (L l) = μ * cu l := fun l hl => by
    have e1 : ∑ k, toX z (L l) k ^ 3 = -15 * _ := sum_cube_ofCubics hz (L l)
    have e2 : ∑ k, toX z l k ^ 3 = -15 * _ := sum_cube_ofCubics hz l
    have e3 : ∑ k, toX z l k ^ 2 = -10 * _ := sum_sq_ofCubics hz l
    rw [hX, hc _ (sum_toX hz l) (e3.trans (by
      simp only [qd] at hl; rw [hl, mul_zero])), e2] at e1
    refine mul_left_cancel₀ h15 ?_
    simp only [cu]
    linear_combination e1
  obtain ⟨c, σ, h⟩ := eq_perm hz hu h2 hK (hK _ h10) (hK _ h15) hm hL hC
  refine ⟨c, σ, ?_, fun x hx k => ?_⟩
  · rintro rfl
    have e := hL ![1, 1, 0, 0]
    rw [h] at e
    simp [qd] at e
    exact hm e.symm
  · have e := congrArg (toX z) (h (toL z u x))
    rw [hX, map_smul, toX_T hz hu, toX_toL hz hu hx] at e
    exact congrFun e k

end BringLinearAutomorphisms
