import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic

/-!
# QOU.BringsSurface.lagrange_resolvent_transform — Algebraic Discrete Fourier Transform on `C_n`

**Proposition** ([`prop:lagrange-resolvent-transform`](../../../quantum-observable-universe/braids-and-knots/lagrange-resolvent-transform.md)).

Let `C_n` act on `Fin n → R` over any commutative ring `R`, let `ζ : R` satisfy
`ζ ^ n = 1`, and let `s : R` be any normalization scalar (for instance `1` or an
algebraic inverse square root satisfying `n · s² = 1`). The **Lagrange resolvent
transform** is

```
  w_k = s · ∑_{j : Fin n} ζ^{k · j} · x_j,    k ∈ Fin n.
```

This module proves unconditionally (`0` axiom classes, arbitrary `[CommRing R]`):

1. **`lagrange_resolvent_transform`** (item (i)): the cyclic shift
   `σ : x_j ↦ x_{(j + 1) mod n}` acts diagonally on Fourier modes via
   `w_k(σ x) = ζ^{(n - k) mod n} · w_k(x)`.
2. **`lagrange_resolvent_conjugate_pairing_invariant`** (item (ii)): conjugate
   mode products `w_k · w_{(n - k) mod n}` are strictly invariant under `σ`.

-- Ref: [bring1786] Bring, Meletemata quaedam mathematica circa transformationem aequationum algebraicarum, Lund 1786
-- Ref: [klein1888] Klein, Lectures on the Icosahedron
-/

namespace QOU.BringsSurface

/-- Modular exponent reduction for any `n`-th root of unity `ζ ^ n = 1` in a
commutative ring `R`. -/
lemma pow_eq_pow_mod {R : Type*} [CommRing R] {ζ : R} {n : ℕ}
    (hζ : ζ ^ n = 1) (a : ℕ) : ζ ^ a = ζ ^ (a % n) := by
  conv_lhs => rw [← Nat.div_add_mod a n]
  rw [pow_add, pow_mul, hζ, one_pow, one_mul]

/-- The algebraic Lagrange resolvent transform `(x_j) ↦ (w_k)` on `Fin n → R`,
parameterised by normalization scalar `s : R` and `n`-th root of unity `ζ : R`. -/
def lagrangeResolventTransform {R : Type*} [CommRing R]
    (n : ℕ) (s ζ : R) (x : Fin n → R) : Fin n → R :=
  fun k => s * ∑ j : Fin n, ζ ^ (k.val * j.val) * x j

/-- The cyclic-shift action `σ : (x_j) ↦ (x_{(j + 1) mod n})` on `Fin n → R`. -/
def cyclicShift {R : Type*} (n : ℕ) (h_n_pos : 0 < n) (x : Fin n → R) :
    Fin n → R :=
  fun j => x ⟨(j.val + 1) % n, Nat.mod_lt _ h_n_pos⟩

/-- Cyclic shift `j ↦ (j + 1) mod n` as a bijection `Fin n ≃ Fin n`. -/
def cyclicShiftEquiv (n : ℕ) (h_n_pos : 0 < n) : Fin n ≃ Fin n where
  toFun j := ⟨(j.val + 1) % n, Nat.mod_lt _ h_n_pos⟩
  invFun j := ⟨(j.val + (n - 1)) % n, Nat.mod_lt _ h_n_pos⟩
  left_inv j := by
    ext
    simp only [Nat.mod_add_mod]
    have hj : j.val + 1 + (n - 1) = j.val + n := by omega
    rw [hj, Nat.add_mod_right, Nat.mod_eq_of_lt j.isLt]
  right_inv j := by
    ext
    simp only [Nat.mod_add_mod]
    have hj : j.val + (n - 1) + 1 = j.val + n := by omega
    rw [hj, Nat.add_mod_right, Nat.mod_eq_of_lt j.isLt]

/-- **(i) Unconditional diagonal action of the cyclic shift on Fourier modes**
([`prop:lagrange-resolvent-transform`] item (i)):
`w_k(σ x) = ζ^{(n - k) mod n} · w_k(x)` for every `n > 0`, commutative ring `R`,
scalar `s : R`, and root `ζ : R` satisfying `ζ ^ n = 1`. -/
theorem lagrange_resolvent_transform_equivariance
    {R : Type*} [CommRing R]
    (n : ℕ) (h_n_pos : 0 < n) (s ζ : R) (hζ : ζ ^ n = 1)
    (x : Fin n → R) (k : Fin n) :
    lagrangeResolventTransform n s ζ (cyclicShift n h_n_pos x) k
      = ζ ^ ((n - k.val) % n) * lagrangeResolventTransform n s ζ x k := by
  unfold lagrangeResolventTransform cyclicShift
  rw [← Equiv.sum_comp (cyclicShiftEquiv n h_n_pos)
    (fun i : Fin n => ζ ^ (k.val * i.val) * x i)]
  have hpull :
      ζ ^ ((n - k.val) % n) *
          (s * ∑ j : Fin n,
            ζ ^ (k.val * (cyclicShiftEquiv n h_n_pos j).val) *
              x (cyclicShiftEquiv n h_n_pos j)) =
        s * ∑ j : Fin n,
          (ζ ^ ((n - k.val) % n) *
            ζ ^ (k.val * (cyclicShiftEquiv n h_n_pos j).val)) *
            x (cyclicShiftEquiv n h_n_pos j) := by
    rw [mul_left_comm, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [hpull]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  have hexp :
      ζ ^ ((n - k.val) % n) * ζ ^ (k.val * ((j.val + 1) % n)) =
        ζ ^ (k.val * j.val) := by
    rw [← pow_add, pow_eq_pow_mod hζ, pow_eq_pow_mod hζ (k.val * j.val)]
    congr 1
    have hmod :
        ((n - k.val) % n + k.val * ((j.val + 1) % n)) % n =
          ((n - k.val) + k.val * (j.val + 1)) % n := by
      conv_lhs =>
        rw [Nat.add_mod, Nat.mod_mod, Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.add_mod]
    rw [hmod]
    have hlin : (n - k.val) + k.val * (j.val + 1) = n + k.val * j.val := by
      have hk : k.val ≤ n := le_of_lt k.isLt
      calc (n - k.val) + k.val * (j.val + 1)
          = (n - k.val + k.val) + k.val * j.val := by ring
        _ = n + k.val * j.val := by rw [Nat.sub_add_cancel hk]
    rw [hlin, Nat.add_mod_left]
  simpa [cyclicShiftEquiv] using
    congrArg (· * x ⟨(j.val + 1) % n, Nat.mod_lt _ h_n_pos⟩) hexp.symm

/-- **Lagrange resolvent transform** ([`prop:lagrange-resolvent-transform`]):
canonical export proving cyclic-shift phase diagonalisation over any
commutative ring `R`. -/
theorem lagrange_resolvent_transform
    {R : Type*} [CommRing R]
    (n : ℕ) (h_n_pos : 0 < n) (s ζ : R) (hζ : ζ ^ n = 1)
    (x : Fin n → R) (k : Fin n) :
    lagrangeResolventTransform n s ζ (cyclicShift n h_n_pos x) k
      = ζ ^ ((n - k.val) % n) * lagrangeResolventTransform n s ζ x k :=
  lagrange_resolvent_transform_equivariance n h_n_pos s ζ hζ x k

/-- **(ii) Conjugate-mode pairing `C_n`-invariance**: for every `k : Fin n` and
`k' := ⟨(n - k.val) % n, _⟩`, the pairing `w_k · w_{k'}` is invariant under `σ`. -/
theorem lagrange_resolvent_conjugate_pairing_invariant
    {R : Type*} [CommRing R]
    (n : ℕ) (h_n_pos : 0 < n) (s ζ : R) (hζ : ζ ^ n = 1)
    (x : Fin n → R) (k : Fin n) :
    let k' : Fin n := ⟨(n - k.val) % n, Nat.mod_lt _ h_n_pos⟩
    lagrangeResolventTransform n s ζ (cyclicShift n h_n_pos x) k *
        lagrangeResolventTransform n s ζ (cyclicShift n h_n_pos x) k'
      = lagrangeResolventTransform n s ζ x k *
          lagrangeResolventTransform n s ζ x k' := by
  intro k'
  rw [lagrange_resolvent_transform n h_n_pos s ζ hζ x k,
    lagrange_resolvent_transform n h_n_pos s ζ hζ x k']
  have hunit : ζ ^ ((n - k.val) % n) * ζ ^ ((n - k'.val) % n) = 1 := by
    rw [← pow_add, pow_eq_pow_mod hζ]
    by_cases hk0 : k.val = 0
    · simp [k', hk0]
    · have hklt : k.val < n := k.isLt
      have hk'_val : k'.val = n - k.val := by
        dsimp [k']
        exact Nat.mod_eq_of_lt (by omega)
      have h1 : (n - k.val) % n = n - k.val := Nat.mod_eq_of_lt (by omega)
      have h2 : (n - k'.val) % n = k.val := by
        rw [hk'_val, show n - (n - k.val) = k.val from by omega, Nat.mod_eq_of_lt hklt]
      rw [h1, h2, show n - k.val + k.val = n from by omega, Nat.mod_self, pow_zero]
  calc (ζ ^ ((n - k.val) % n) * lagrangeResolventTransform n s ζ x k) *
        (ζ ^ ((n - k'.val) % n) * lagrangeResolventTransform n s ζ x k')
      = (ζ ^ ((n - k.val) % n) * ζ ^ ((n - k'.val) % n)) *
          (lagrangeResolventTransform n s ζ x k * lagrangeResolventTransform n s ζ x k') := by
        ring
    _ = lagrangeResolventTransform n s ζ x k * lagrangeResolventTransform n s ζ x k' := by
        rw [hunit, one_mul]

end QOU.BringsSurface
