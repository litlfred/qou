import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.Module

/-!
# The quantum 3D R of Kuniba and Okado, and the exchange of PBW monomials of type `A₂`

Let `q` be a unit of a commutative ring `K`. A triple `(x, z, y)` of elements of a `K`-algebra with

  `x z = q z x`,  `z y = q y z`,  `y x = q x y + (1 - q²) z`

(`IsTriple`) gives a second one, `(y, z', x)` with `z' = x y - q z` (`IsTriple.reverse`). For the
positive part of quantum `sl₃` these are the root vectors of the two convex orders. With
`⟨n⟩ = q^{n(n-1)/2}`, the ordered monomials of the second triple are combinations of those of the
first, and the coefficients are the matrix elements of the 3D R (`transition`):

  `⟨a⟩⟨b⟩⟨c⟩ y^c z'^b x^a = Σ R^{ijk}_{abc} ⟨i⟩⟨j⟩⟨k⟩ x^i z^j y^k`.

`col q a b c` is the vector `R |a, b, c⟩`, a finite sum without denominators.

**Proof.** On the free module on `|i, j, k⟩`, right multiplication by `x` is a sum `U₁ + V₁` and
left multiplication by `z'` is a sum `U₂ + V₂` with `V U = q² U V` in both cases, so the powers are
given by the q-binomial theorem.

## Base ring (§7c)

Every commutative ring with a unit `q`; roots of unity included.

-- Ref: [kuniba-okado2012] eq. (2.20)
-- Ref: [kuniba-okado-yamada2013] Thm 5.
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ## Scalars -/

/-- `q^e` for an integer `e`. -/
def pw (e : ℤ) : K := ((q ^ e : Kˣ) : K)

theorem pw_mul (a b : ℤ) : pw q a * pw q b = pw q (a + b) := by
  rw [pw, pw, pw, zpow_add, Units.val_mul]

theorem pw_zero : pw q 0 = 1 := by simp [pw]

theorem pw_one : pw q 1 = q := by simp [pw]

theorem pw_mul_cancel (e : ℤ) : pw q e * pw q (-e) = 1 := by
  rw [pw_mul, add_neg_cancel, pw_zero]

/-- The exponent `n(n-1)/2`. -/
def tri (n : ℕ) : ℤ := n.choose 2

theorem tri_zero : tri 0 = 0 := rfl

theorem tri_succ (n : ℕ) : tri (n + 1) = tri n + n := by
  simp only [tri, Nat.choose_succ_succ' n 1, Nat.choose_one_right]
  push_cast
  ring

theorem tri_add (m n : ℕ) : tri (m + n) = tri m + tri n + m * n := by
  induction n with
  | zero => simp [tri_zero]
  | succ n ih => rw [← add_assoc, tri_succ, ih, tri_succ]; push_cast; ring

/-- `1 - q^{2n}`. -/
def br (n : ℕ) : K := 1 - pw q (2 * n)

theorem br_zero : br q 0 = 0 := by simp [br, pw_zero]

/-- `(1 - q^{2m})(1 - q^{2(m-1)}) ⋯`, `r` factors. -/
def desc (m r : ℕ) : K := ∏ l ∈ range r, br q (m - l)

theorem desc_succ (m r : ℕ) : desc q m (r + 1) = br q m * desc q (m - 1) r := by
  rw [desc, desc, prod_range_succ', mul_comm, Nat.sub_zero]
  simp only [Nat.sub_sub, Nat.add_comm 1]

/-! ## The operators on the free module -/

/-- The free module on `|i, j, k⟩`. -/
abbrev F3 (K : Type*) [CommRing K] := (ℕ × ℕ × ℕ) →₀ K

-- Lean v4.35 port: name the group structure so that `Module.End K (F3 K)` finds its ring.
noncomputable instance (K : Type*) [CommRing K] : AddCommGroup (F3 K) := Finsupp.instAddCommGroup

variable (K) in
/-- The basis vector `|i, j, k⟩`. -/
noncomputable def ket (i j k : ℕ) : F3 K := Finsupp.single (i, j, k) 1

/-- The linear map with prescribed values on the basis. -/
noncomputable def lift {M : Type*} [AddCommGroup M] [Module K M] (f : ℕ → ℕ → ℕ → M) :
    F3 K →ₗ[K] M :=
  Finsupp.linearCombination K fun n => f n.1 n.2.1 n.2.2

@[simp] theorem lift_ket {M : Type*} [AddCommGroup M] [Module K M] (f : ℕ → ℕ → ℕ → M)
    (i j k : ℕ) : lift f (ket K i j k) = f i j k := by
  simp [lift, ket, Finsupp.linearCombination_single]

theorem ext_ket {M : Type*} [AddCommGroup M] [Module K M] {f g : F3 K →ₗ[K] M}
    (h : ∀ i j k, f (ket K i j k) = g (ket K i j k)) : f = g :=
  Finsupp.lhom_ext' fun n => LinearMap.ext_ring (h n.1 n.2.1 n.2.2)

noncomputable def U₁ : Module.End K (F3 K) :=
  lift fun i j k => pw q (k - j - i) • ket K (i + 1) j k

noncomputable def V₁ : Module.End K (F3 K) :=
  lift fun i j k => (pw q (-j) * br q k) • ket K i (j + 1) (k - 1)

noncomputable def U₂ : Module.End K (F3 K) :=
  lift fun i j k => pw q (-j - k) • ket K (i + 1) j (k + 1)

noncomputable def V₂ : Module.End K (F3 K) :=
  lift fun i j k => (-pw q (i + 1 - j)) • ket K i (j + 1) k

theorem V₁_mul_U₁ : V₁ q * U₁ q = pw q 2 • (U₁ q * V₁ q) := by
  refine ext_ket fun i j k => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, U₁, V₁, lift_ket, map_smul, smul_smul]
  rcases k with _ | k
  · simp [br_zero]
  · congr 1
    have h : pw q ((k + 1 : ℕ) - j - i) * pw q (-j)
        = pw q 2 * pw q (-j) * pw q (k - (j + 1 : ℕ) - i) := by
      rw [pw_mul, pw_mul, pw_mul]
      congr 1
      push_cast
      ring
    rw [Nat.add_sub_cancel]
    linear_combination br q (k + 1) * h

theorem V₂_mul_U₂ : V₂ q * U₂ q = pw q 2 • (U₂ q * V₂ q) := by
  refine ext_ket fun i j k => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, U₂, V₂, lift_ket, map_smul, smul_smul]
  congr 1
  rw [mul_neg, neg_mul, mul_neg, pw_mul, pw_mul, pw_mul]
  congr 2
  push_cast
  ring

theorem U₁_pow (n i j k : ℕ) :
    (U₁ q ^ n) (ket K i j k) = pw q (n * (k - j - i) - tri n) • ket K (i + n) j k := by
  induction n with
  | zero => simp [tri_zero, pw_zero]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, U₁, lift_ket, smul_smul, pw_mul, tri_succ]
    congr 2
    push_cast
    ring

theorem U₂_pow (n i j k : ℕ) :
    (U₂ q ^ n) (ket K i j k) = pw q (-(n * (j + k)) - tri n) • ket K (i + n) j (k + n) := by
  induction n with
  | zero => simp [tri_zero, pw_zero]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, U₂, lift_ket, smul_smul, pw_mul, tri_succ]
    congr 2
    push_cast
    ring

theorem V₂_pow (n i j k : ℕ) :
    (V₂ q ^ n) (ket K i j k)
      = ((-1) ^ n * pw q (n * (i + 1 - j) - tri n)) • ket K i (j + n) k := by
  induction n with
  | zero => simp [tri_zero, pw_zero]
  | succ n ih =>
    have h : pw q (n * (i + 1 - j) - tri n) * pw q (i + 1 - (j + n : ℕ))
        = pw q ((n + 1 : ℕ) * (i + 1 - j) - tri (n + 1)) := by
      rw [pw_mul, tri_succ]
      congr 1
      push_cast
      ring
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, V₂, lift_ket, smul_smul, ← add_assoc]
    congr 1
    rw [pow_succ]
    linear_combination (-(-1 : K) ^ n) * h

theorem V₁_pow (n i j k : ℕ) :
    (V₁ q ^ n) (ket K i j k)
      = (pw q (-(n * j) - tri n) * desc q k n) • ket K i (j + n) (k - n) := by
  induction n generalizing j k with
  | zero => simp [tri_zero, pw_zero, desc]
  | succ n ih =>
    rw [pow_succ, Module.End.mul_apply, V₁, lift_ket, ← V₁, map_smul, ih, smul_smul, tri_succ,
      desc_succ, show k - 1 - n = k - (n + 1) by omega, show j + 1 + n = j + (n + 1) by ring]
    congr 1
    rw [mul_mul_mul_comm, pw_mul]
    congr 2
    push_cast
    ring

/-! ## The columns of the 3D R -/

/-- The coefficient of the term `(m, s)` in `R |a, b, c⟩`; in the notation of (2.20) it is the term
with `λ = b - m`, and `r = a - s` is the other summation variable. -/
def coef (a b c m s : ℕ) : K :=
  (-1) ^ (b - m)
    * pw q (s * (c - ((b - m : ℕ) : ℤ) - (a - s : ℕ)) + c * (b - m : ℕ) + (b - m : ℕ)
        - (a - s : ℕ) * (b - m : ℕ))
    * qBinom (pw q 2) a s * qBinom (pw q 2) b m * desc q (c + m) (a - s)

/-- The vector `R |a, b, c⟩`. -/
noncomputable def col (a b c : ℕ) : F3 K :=
  ∑ m ∈ range (b + 1), ∑ s ∈ range (a + 1),
    coef q a b c m s • ket K (m + s) (b - m + (a - s)) (c + m - (a - s))

theorem col_eq (a b c : ℕ) :
    pw q (tri a + tri b + b * c) • ((U₁ q + V₁ q) ^ a) (((U₂ q + V₂ q) ^ b) (ket K 0 0 c))
      = col q a b c := by
  rw [q_binomial_braided_pow (V₂_mul_U₂ q), q_binomial_braided_pow (V₁_mul_U₁ q), col]
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, Module.End.mul_apply, V₂_pow, map_smul,
    U₂_pow, map_sum, smul_smul, V₁_pow, U₁_pow, smul_sum]
  refine sum_congr rfl fun m hm => sum_congr rfl fun s hs => ?_
  obtain ⟨l, rfl⟩ : ∃ l, b = m + l := ⟨b - m, by have := mem_range.1 hm; omega⟩
  obtain ⟨r, rfl⟩ : ∃ r, a = s + r := ⟨a - s, by have := mem_range.1 hs; omega⟩
  simp only [Nat.add_sub_cancel_left, zero_add]
  by_cases hr : r ≤ c + m
  · congr 1
    rw [coef]
    simp only [Nat.add_sub_cancel_left]
    have e : pw q (s * (c - (l : ℤ) - r) + c * l + l - r * l)
        = pw q (tri (s + r) + tri (m + l) + (m + l : ℕ) * c) * (pw q (l * ((0 : ℕ) + 1 - (0 : ℕ)) - tri l)
          * pw q (-(m * (l + c)) - tri m) * pw q (-(r * l) - tri r)
          * pw q (s * ((c + m - r : ℕ) - (l + r : ℕ) - m) - tri s)) := by
      simp only [pw_mul, tri_add]
      congr 1
      push_cast [Nat.cast_sub hr]
      ring
    rw [e]
    push_cast
    ring
  · have h0 : desc q (c + m) r = 0 :=
      prod_eq_zero (mem_range.2 (by omega : c + m < r)) (by rw [Nat.sub_self, br_zero])
    simp [coef, h0]

/-! ## Triples of type `A₂` -/

variable {A : Type*} [Ring A] [Algebra K A]

/-- The relations of the root vectors `x, z, y` of the positive part of quantum `sl₃`. -/
structure IsTriple (x z y : A) : Prop where
  xz : x * z = pw q 1 • (z * x)
  zy : z * y = pw q 1 • (y * z)
  yx : y * x = pw q 1 • (x * y) + br q 1 • z

variable {q} {x z y : A}

theorem br_one : br q 1 = 1 - pw q 1 * pw q 1 := by
  rw [br, pw_mul]
  norm_num

namespace IsTriple

variable (h : IsTriple q x z y)
include h

/-- The triple of the opposite order. -/
theorem reverse : IsTriple q y (x * y - pw q 1 • z) x where
  xz := by
    rw [mul_sub, ← mul_assoc, h.yx, sub_mul, mul_smul_comm, add_mul, smul_mul_assoc, smul_mul_assoc,
      smul_mul_assoc, h.zy, br_one]
    module
  zy := by
    simp only [sub_mul, mul_sub, mul_assoc, h.yx, mul_add, mul_smul_comm, smul_mul_assoc, h.xz,
      br_one]
    module
  yx := by
    rw [h.yx, br_one]
    module

theorem reverse_reverse : y * x - pw q 1 • (x * y - pw q 1 • z) = z := by
  rw [h.yx, br_one]
  module

theorem z_mul_x : z * x = pw q (-1) • (x * z) := by
  rw [h.xz, smul_smul, pw_mul, neg_add_cancel, pw_zero, one_smul]

theorem y_mul_z : y * z = pw q (-1) • (z * y) := by
  rw [h.zy, smul_smul, pw_mul, neg_add_cancel, pw_zero, one_smul]

theorem pow_z_mul_x (n : ℕ) : z ^ n * x = pw q (-n) • (x * z ^ n) := by
  induction n with
  | zero => simp [pw_zero]
  | succ n ih =>
    rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, h.z_mul_x, smul_mul_assoc, smul_smul,
      pw_mul, mul_assoc]
    congr 2
    push_cast
    ring

theorem z_mul_pow_x (n : ℕ) : z * x ^ n = pw q (-n) • (x ^ n * z) := by
  induction n with
  | zero => simp [pw_zero]
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h.z_mul_x, mul_smul_comm, smul_smul,
      pw_mul, ← mul_assoc]
    congr 2
    push_cast
    ring

theorem y_mul_pow_z (n : ℕ) : y * z ^ n = pw q (-n) • (z ^ n * y) := by
  induction n with
  | zero => simp [pw_zero]
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h.y_mul_z, mul_smul_comm, smul_smul,
      pw_mul, ← mul_assoc]
    congr 2
    push_cast
    ring

theorem pow_y_mul_z (n : ℕ) : y ^ n * z = pw q (-n) • (z * y ^ n) := by
  induction n with
  | zero => simp [pw_zero]
  | succ n ih =>
    rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, h.y_mul_z, smul_mul_assoc, smul_smul,
      pw_mul, mul_assoc]
    congr 2
    push_cast
    ring

/-- `y^k x = q^k x y^k + q^{1-k}(1 - q^{2k}) z y^{k-1}`. -/
theorem pow_y_mul_x (k : ℕ) :
    y ^ k * x = pw q k • (x * y ^ k) + (pw q (1 - k) * br q k) • (z * y ^ (k - 1)) := by
  induction k with
  | zero => simp [pw_zero, br_zero]
  | succ k ih =>
    have e : y * (z * y ^ (k - 1)) = pw q (-1) • (z * (y * y ^ (k - 1))) := by
      rw [← mul_assoc, h.y_mul_z, smul_mul_assoc, mul_assoc]
    have e' : br q k • (z * (y * y ^ (k - 1))) = br q k • (z * y ^ k) := by
      rcases k with _ | k
      · simp [br_zero]
      · rw [Nat.add_sub_cancel, ← pow_succ']
    have e'' : (pw q (1 - k) * pw q (-1) * br q k) • (z * (y * y ^ (k - 1)))
        = (pw q (1 - k) * pw q (-1) * br q k) • (z * y ^ k) := by
      rw [mul_smul, e', smul_smul]
    rw [pow_succ', mul_assoc, ih, mul_add, mul_smul_comm, mul_smul_comm, e, ← mul_assoc, h.yx,
      add_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc x, ← pow_succ', smul_add, smul_smul,
      smul_smul, smul_smul, mul_right_comm, e'', add_assoc, ← add_smul, pw_mul,
      Nat.add_sub_cancel]
    congr 2
    simp only [br, mul_sub, pw_mul, mul_one]
    push_cast
    ring_nf

/-- `y x^i = q^i x^i y + q^{1-i}(1 - q^{2i}) x^{i-1} z`. -/
theorem y_mul_pow_x (k : ℕ) :
    y * x ^ k = pw q k • (x ^ k * y) + (pw q (1 - k) * br q k) • (x ^ (k - 1) * z) := by
  induction k with
  | zero => simp [pw_zero, br_zero]
  | succ k ih =>
    have e : x ^ (k - 1) * z * x = pw q (-1) • (x ^ (k - 1) * x * z) := by
      rw [mul_assoc, h.z_mul_x, mul_smul_comm, mul_assoc]
    have e' : br q k • (x ^ (k - 1) * x * z) = br q k • (x ^ k * z) := by
      rcases k with _ | k
      · simp [br_zero]
      · rw [Nat.add_sub_cancel, ← pow_succ]
    have e'' : (pw q (1 - k) * pw q (-1) * br q k) • (x ^ (k - 1) * x * z)
        = (pw q (1 - k) * pw q (-1) * br q k) • (x ^ k * z) := by
      rw [mul_smul, e', smul_smul]
    rw [pow_succ, ← mul_assoc, ih, add_mul, smul_mul_assoc, smul_mul_assoc, e, mul_assoc _ y, h.yx,
      mul_add, mul_smul_comm, mul_smul_comm, ← mul_assoc, ← pow_succ, smul_add, smul_smul,
      smul_smul, smul_smul, mul_right_comm, e'', add_assoc, ← add_smul, pw_mul,
      Nat.add_sub_cancel]
    congr 2
    simp only [br, mul_sub, pw_mul, mul_one]
    push_cast
    ring_nf

end IsTriple

variable (q) in
/-- The normalised ordered monomial `⟨i⟩⟨j⟩⟨k⟩ x^i z^j y^k`. -/
def mon (x z y : A) (i j k : ℕ) : A := pw q (tri i + tri j + tri k) • (x ^ i * z ^ j * y ^ k)

theorem mon_mul_x (h : IsTriple q x z y) (v : F3 K) :
    lift (mon q x z y) ((U₁ q + V₁ q) v) = lift (mon q x z y) v * x := by
  suffices hs : (lift (mon q x z y)).comp (U₁ q + V₁ q)
      = (LinearMap.mulRight K x).comp (lift (mon q x z y)) from LinearMap.congr_fun hs v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, LinearMap.add_apply, U₁, V₁, lift_ket, map_add, map_smul,
    LinearMap.mulRight_apply, mon]
  have e : x ^ i * z ^ j * y ^ k * x = pw q (k - j) • (x ^ (i + 1) * z ^ j * y ^ k)
      + (pw q (1 - k) * br q k) • (x ^ i * z ^ (j + 1) * y ^ (k - 1)) := by
    calc x ^ i * z ^ j * y ^ k * x = x ^ i * z ^ j * (y ^ k * x) := by rw [mul_assoc]
      _ = pw q k • (x ^ i * (z ^ j * x) * y ^ k)
          + (pw q (1 - k) * br q k) • (x ^ i * (z ^ j * z) * y ^ (k - 1)) := by
          rw [h.pow_y_mul_x]
          simp only [mul_add, mul_smul_comm, mul_assoc]
      _ = _ := by
          rw [h.pow_z_mul_x, ← pow_succ, mul_smul_comm, ← mul_assoc, ← pow_succ, smul_mul_assoc,
            smul_smul, pw_mul, ← sub_eq_add_neg]
  rw [e]
  have s1 : pw q (k - j - i) * pw q (tri (i + 1) + tri j + tri k)
      = pw q (tri i + tri j + tri k) * pw q (k - j) := by
    simp only [pw_mul, tri_succ]
    congr 1
    ring
  have s2 : pw q (-j) * br q k * pw q (tri i + tri (j + 1) + tri (k - 1))
      = pw q (tri i + tri j + tri k) * (pw q (1 - k) * br q k) := by
    rcases k with _ | k
    · simp [br_zero]
    · have h2 : pw q (-j) * pw q (tri i + tri (j + 1) + tri k)
          = pw q (tri i + tri j + tri (k + 1)) * pw q (1 - (k + 1 : ℕ)) := by
        simp only [pw_mul, tri_succ]
        congr 1
        push_cast
        ring
      rw [Nat.add_sub_cancel]
      linear_combination br q (k + 1) * h2
  rw [smul_smul, smul_smul, s1, s2]
  module

theorem z'_mul_mon (h : IsTriple q x z y) (v : F3 K) :
    lift (mon q x z y) ((U₂ q + V₂ q) v) = (x * y - pw q 1 • z) * lift (mon q x z y) v := by
  suffices hs : (lift (mon q x z y)).comp (U₂ q + V₂ q)
      = (LinearMap.mulLeft K (x * y - pw q 1 • z)).comp (lift (mon q x z y)) from
    LinearMap.congr_fun hs v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, LinearMap.add_apply, U₂, V₂, lift_ket, map_add, map_smul,
    LinearMap.mulLeft_apply, mon]
  have e1 : x * y * (x ^ i * z ^ j * y ^ k)
      = pw q (i - j) • (x ^ (i + 1) * z ^ j * y ^ (k + 1))
        + (pw q (1 - i) * br q i) • (x ^ i * z ^ (j + 1) * y ^ k) := by
    have e : br q i • (x * x ^ (i - 1)) = br q i • x ^ i := by
      rcases i with _ | i
      · simp [br_zero]
      · rw [Nat.add_sub_cancel, ← pow_succ']
    calc x * y * (x ^ i * z ^ j * y ^ k) = x * (y * x ^ i) * z ^ j * y ^ k := by
          simp only [mul_assoc]
      _ = pw q i • (x * x ^ i * (y * z ^ j) * y ^ k)
          + pw q (1 - i) • (br q i • (x * x ^ (i - 1)) * (z * z ^ j) * y ^ k) := by
          rw [h.y_mul_pow_x]
          simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, smul_smul, mul_assoc]
      _ = _ := by
          rw [h.y_mul_pow_z, e, ← pow_succ', ← pow_succ']
          simp only [mul_smul_comm, smul_mul_assoc, smul_smul, pw_mul, mul_assoc, ← pow_succ']
          rfl
  have e2 : z * (x ^ i * z ^ j * y ^ k) = pw q (-i) • (x ^ i * z ^ (j + 1) * y ^ k) := by
    rw [← mul_assoc, ← mul_assoc, h.z_mul_pow_x, smul_mul_assoc, smul_mul_assoc, mul_assoc (x ^ i),
      ← pow_succ']
  have s1 : pw q (-j - k) * pw q (tri (i + 1) + tri j + tri (k + 1))
      = pw q (tri i + tri j + tri k) * pw q (i - j) := by
    simp only [pw_mul, tri_succ]
    congr 1
    ring
  have s2 : -pw q (i + 1 - j) * pw q (tri i + tri (j + 1) + tri k)
      = pw q (tri i + tri j + tri k) * (pw q (1 - i) * br q i - pw q 1 * pw q (-i)) := by
    simp only [br, mul_sub, pw_mul, mul_one, neg_mul, tri_succ]
    ring_nf
  rw [sub_mul, smul_mul_assoc, e1, e2, smul_smul, smul_smul, s1, s2]
  module

/-- **The exchange of PBW monomials is the 3D R.**
`⟨a⟩⟨b⟩⟨c⟩ y^c z'^b x^a = Σ R^{ijk}_{abc} ⟨i⟩⟨j⟩⟨k⟩ x^i z^j y^k`, `z' = x y - q z`. -/
theorem transition (h : IsTriple q x z y) (a b c : ℕ) :
    pw q (tri a + tri b + tri c) • (y ^ c * (x * y - pw q 1 • z) ^ b * x ^ a)
      = lift (mon q x z y) (col q a b c) := by
  have hx : ∀ (n : ℕ) (v : F3 K),
      lift (mon q x z y) (((U₁ q + V₁ q) ^ n) v) = lift (mon q x z y) v * x ^ n := by
    intro n v
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Module.End.mul_apply, mon_mul_x h, ih, mul_assoc, ← pow_succ]
  have hz : ∀ (n : ℕ) (v : F3 K), lift (mon q x z y) (((U₂ q + V₂ q) ^ n) v)
      = (x * y - pw q 1 • z) ^ n * lift (mon q x z y) v := by
    intro n v
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Module.End.mul_apply, z'_mul_mon h, ih, ← mul_assoc, ← pow_succ']
  have hc : ∀ m n : ℕ, y ^ m * (x * y - pw q 1 • z) ^ n
      = pw q (n * m) • ((x * y - pw q 1 • z) ^ n * y ^ m) := by
    intro m n
    have h1 : ∀ m : ℕ, y ^ m * (x * y - pw q 1 • z) = pw q m • ((x * y - pw q 1 • z) * y ^ m) := by
      intro m
      induction m with
      | zero => simp [pw_zero]
      | succ m ih =>
        rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, h.reverse.xz, smul_mul_assoc,
          smul_smul, pw_mul, mul_assoc]
        congr 2
    induction n with
    | zero => simp [pw_zero]
    | succ n ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h1, mul_smul_comm, smul_smul,
        pw_mul, ← mul_assoc]
      congr 2
      push_cast
      ring
  rw [← col_eq, map_smul, hx, hz, lift_ket, mon, hc, smul_mul_assoc, smul_smul, pw_mul]
  simp only [pow_zero, one_mul, mul_smul_comm, smul_mul_assoc, smul_smul, pw_mul, tri_zero]
  congr 2
  ring

end MathlibExt.Tetrahedron.QuantumR
