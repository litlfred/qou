import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.Algebra.Hom
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# First-order calculus modulo a power of a parameter

Bean `qou-0klr`. Let `B` be an algebra over a commutative ring `k`, and `c ∈ k`. `Lev c n B` is the submodule
`c^n B`. `Near c n a a' d` says that `a, a' ≡ 1` modulo `c`, that `d ∈ c^n B`, and that `a' = a + d` modulo
`c^{n+1}`. It is preserved by products (the differences add), inverses (the difference changes sign) and algebra
maps, so an identity between products of units linearises (`Near.eq`).

Base ring (§7c): an arbitrary commutative ring. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

variable {k : Type*} [CommRing k] (c : k)

/-- `c^n M`, as a submodule. -/
def Lev (n : ℕ) (M : Type*) [AddCommGroup M] [Module k M] : Submodule k M :=
  LinearMap.range ((c ^ n) • (LinearMap.id : M →ₗ[k] M))

section Module

variable {M M' : Type*} [AddCommGroup M] [Module k M] [AddCommGroup M'] [Module k M'] {c}

theorem mem_Lev {n : ℕ} {x : M} : x ∈ Lev c n M ↔ ∃ y, c ^ n • y = x := by
  simp [Lev, LinearMap.mem_range]

theorem Lev.map (g : M →ₗ[k] M') {n : ℕ} {x : M} (h : x ∈ Lev c n M) : g x ∈ Lev c n M' := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 h
  exact mem_Lev.2 ⟨g y, (map_smul g _ _).symm⟩

theorem Lev.mono {m n : ℕ} (hmn : m ≤ n) {x : M} (h : x ∈ Lev c n M) : x ∈ Lev c m M := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 h
  exact mem_Lev.2 ⟨c ^ (n - m) • y, by rw [smul_smul, ← pow_add, Nat.add_sub_cancel' hmn]⟩

theorem Lev.eq_zero {N : ℕ} (hc : c ^ N = 0) {x : M} (h : x ∈ Lev c N M) : x = 0 := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 h
  rw [hc, zero_smul]

end Module

section Ring

variable {B B' : Type*} [Ring B] [Algebra k B] [Ring B'] [Algebra k B'] {c}

theorem Lev.mul {m n : ℕ} {x y : B} (hx : x ∈ Lev c m B) (hy : y ∈ Lev c n B) :
    x * y ∈ Lev c (m + n) B := by
  obtain ⟨a, rfl⟩ := mem_Lev.1 hx
  obtain ⟨b, rfl⟩ := mem_Lev.1 hy
  exact mem_Lev.2 ⟨a * b, by rw [smul_mul_smul_comm, pow_add]⟩

theorem Lev.mul_left {n : ℕ} (a : B) {x : B} (hx : x ∈ Lev c n B) : a * x ∈ Lev c n B := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 hx
  exact mem_Lev.2 ⟨a * y, (mul_smul_comm _ _ _).symm⟩

theorem Lev.mul_right {n : ℕ} (a : B) {x : B} (hx : x ∈ Lev c n B) : x * a ∈ Lev c n B := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 hx
  exact mem_Lev.2 ⟨y * a, (smul_mul_assoc _ _ _).symm⟩

/-- An element of `c B` is nilpotent when `c` is. -/
theorem Lev.isNilpotent {N n : ℕ} (hc : c ^ N = 0) (hn : 1 ≤ n) {x : B} (hx : x ∈ Lev c n B) :
    IsNilpotent x := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 (Lev.mono hn hx)
  exact ⟨N, by rw [pow_one, smul_pow, hc, zero_smul]⟩

variable (c) in
/-- `a' = a + d` modulo `c^{n+1}`, for units `a, a' ≡ 1` modulo `c` and `d ∈ c^n B`. -/
structure Near (n : ℕ) (a a' : Bˣ) (d : B) : Prop where
  left : (a : B) - 1 ∈ Lev c 1 B
  right : (a' : B) - 1 ∈ Lev c 1 B
  diff : d ∈ Lev c n B
  eq : (a' : B) - a - d ∈ Lev c (n + 1) B

namespace Near

variable {n : ℕ} {a a' b b' : Bˣ} {d e : B}

theorem const (h : (a : B) - 1 ∈ Lev c 1 B) (n : ℕ) : Near c n a a 0 :=
  ⟨h, h, Submodule.zero_mem _, by rw [sub_self, sub_zero]; exact Submodule.zero_mem _⟩

theorem mul (h : Near c n a a' d) (h' : Near c n b b' e) : Near c n (a * b) (a' * b') (d + e) where
  left := by
    have : ((a * b : Bˣ) : B) - 1 = ((a : B) - 1) * b + ((b : B) - 1) := by
      rw [Units.val_mul]; noncomm_ring
    rw [this]; exact Submodule.add_mem _ (Lev.mul_right _ h.left) h'.left
  right := by
    have : ((a' * b' : Bˣ) : B) - 1 = ((a' : B) - 1) * b' + ((b' : B) - 1) := by
      rw [Units.val_mul]; noncomm_ring
    rw [this]; exact Submodule.add_mem _ (Lev.mul_right _ h.right) h'.right
  diff := Submodule.add_mem _ h.diff h'.diff
  eq := by
    have : ((a' * b' : Bˣ) : B) - ((a * b : Bˣ) : B) - (d + e) =
        ((a' : B) - a - d) * b' + d * ((b' : B) - 1) + a * ((b' : B) - b - e) + ((a : B) - 1) * e := by
      rw [Units.val_mul, Units.val_mul]; noncomm_ring
    rw [this]
    refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ (Lev.mul_right _ h.eq)
      (Lev.mul h.diff h'.right)) (Lev.mul_left _ h'.eq)) ?_
    rw [add_comm n 1]; exact Lev.mul h.left h'.diff

theorem inv (h : Near c n a a' d) : Near c n a⁻¹ a'⁻¹ (-d) where
  left := by
    have : ((a⁻¹ : Bˣ) : B) - 1 = -(((a : B) - 1) * ((a⁻¹ : Bˣ) : B)) := by
      rw [sub_mul, Units.mul_inv, one_mul, neg_sub]
    rw [this]; exact Submodule.neg_mem _ (Lev.mul_right _ h.left)
  right := by
    have : ((a'⁻¹ : Bˣ) : B) - 1 = -(((a' : B) - 1) * ((a'⁻¹ : Bˣ) : B)) := by
      rw [sub_mul, Units.mul_inv, one_mul, neg_sub]
    rw [this]; exact Submodule.neg_mem _ (Lev.mul_right _ h.right)
  diff := Submodule.neg_mem _ h.diff
  eq := by
    set x := ((a⁻¹ : Bˣ) : B) with hx
    set y := ((a'⁻¹ : Bˣ) : B) with hy
    have hax : (a : B) * x = 1 := a.mul_inv
    have hya : y * (a' : B) = 1 := a'.inv_mul
    have hy1 : y - 1 = -(y * ((a' : B) - 1)) := by rw [mul_sub, hya, mul_one, neg_sub]
    have hx1 : x - 1 = -(((a : B) - 1) * x) := by rw [sub_mul, hax, one_mul, neg_sub]
    have : y - x - -d = -(y * ((a' : B) - a - d) * x) - (y - 1) * d * x - d * (x - 1) := by
      have h1 : y * ((a' : B) - a - d) * x = x - y - y * d * x := by
        rw [mul_sub, mul_sub, hya, sub_mul, sub_mul, one_mul, mul_assoc y (a : B), hax, mul_one]
      rw [h1]; noncomm_ring
    rw [this]
    refine Submodule.sub_mem _ (Submodule.sub_mem _ (Submodule.neg_mem _
      (Lev.mul_right _ (Lev.mul_left _ h.eq))) (Lev.mul_right _ ?_)) ?_
    · rw [hy1, add_comm n 1]
      exact Lev.mul (Submodule.neg_mem _ (Lev.mul_left _ h.right)) h.diff
    · rw [hx1]
      exact Lev.mul h.diff (Submodule.neg_mem _ (Lev.mul_right _ h.left))

theorem map (f : B →ₐ[k] B') (h : Near c n a a' d) :
    Near c n (Units.map (f : B →* B') a) (Units.map (f : B →* B') a') (f d) where
  left := by simpa using Lev.map f.toLinearMap h.left
  right := by simpa using Lev.map f.toLinearMap h.right
  diff := Lev.map f.toLinearMap h.diff
  eq := by simpa using Lev.map f.toLinearMap h.eq

/-- Two linearisations of the same change agree modulo `c^{n+1}`. -/
theorem unique (h : Near c n a a' d) (h' : Near c n a a' e) : d - e ∈ Lev c (n + 1) B := by
  have : d - e = ((a' : B) - a - e) - ((a' : B) - a - d) := by abel
  rw [this]; exact Submodule.sub_mem _ h'.eq h.eq

end Near

end Ring

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
