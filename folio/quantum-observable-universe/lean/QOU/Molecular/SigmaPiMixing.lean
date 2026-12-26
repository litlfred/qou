import Mathlib.Tactic

set_option autoImplicit false

/-!
# σ–π mixing by an operator that conserves only `J_z`

The operator is `H = a L_z² + c (2 L·S)`, with `2 L·S = L_z σ_z + E f + F e`.

**For every orbital and every spin representation**, in any ring:
* `ham_comm_J`: `H` commutes with `2 J_z = 2 L_z + σ_z`.

**For orbital `l = 1` and spin `1/2`**, over a commutative ring `R`. A vector is
`w : Fin 3 → Fin 2 → R`, the coefficients on `(v₊, v₀, v₋) ⊗ (↑, ↓)`; `v₊, v₋` are the `π` states and
`v₀` is the `σ` state. The basis is the integral one, `E v₋ = v₀`, `E v₀ = 2 v₊`, `F v₊ = v₀`,
`F v₀ = 2 v₋`, so no `√2` and no `1/2` occurs: the squared lengths of `v₊, v₀, v₋` are `1, 2, 1`.
* `ham_comm_Lz_iff`: `H` commutes with `L_z` exactly when `c = 0`.
* `stretched_pure`: every homogeneous map that commutes with `J_z`, not only `H`, sends the pure `π`
  state `v₊ ⊗ ↑` (`J_z = 3/2`) to a multiple of itself, if `6` is not a zero divisor.
* `ham_stretched`: `v₊ ⊗ ↑` and `v₋ ⊗ ↓` have the same eigenvalue `a + c`.
* `ham_up`, `ham_down`: on `J_z = 1/2` and on `J_z = -1/2`, in the order `(π, σ)`, `H` is the same
  two-by-two operator, `op2 (a - c) (2c) c 0`.
* `ham_pure_iff`: that operator has a non-zero eigenvector that is purely `π` or purely `σ` exactly
  when `2c` is a zero divisor (or zero). Otherwise both eigenvectors are mixed.
* `hybrid`, `hybrid_shares`, `hybrid_even`: for a root `x` of `x² - (a - c) x - 2c²` the hybrid is
  `x·π + c·σ`; the `π` shares of the two hybrids add up to `1`; a hybrid is half `π`, half `σ` exactly
  when `(a - c) x = 0`.

The pattern "one pure π-like `|ω| = 3/2` pair, two mixed `|ω| = 1/2` pairs" is the one reported for the
ion CBi⁻ by D. Kahraman et al., Science (2026), doi:10.1126/science.aei1285. Nothing here uses their
measurements.
-/

namespace QOU.Molecular.SigmaPiMixing

/-! ### Any orbital, any spin -/

/-- **`J_z` is conserved**, for every orbital triple `(L, E, F)` and spin triple `(s, e, f)` that
commute with each other, in any ring. -/
theorem ham_comm_J {A : Type*} [Ring A] {L E F s e f a c : A}
    (hLE : L * E - E * L = E) (hLF : L * F - F * L = -F)
    (hse : s * e - e * s = 2 * e) (hsf : s * f - f * s = -(2 * f))
    (hLs : Commute L s) (hLe : Commute L e) (hLf : Commute L f)
    (hEs : Commute E s) (hFs : Commute F s)
    (ha : ∀ x, Commute a x) (hc : ∀ x, Commute c x) :
    Commute (a * (L * L) + c * (L * s + E * f + F * e)) (2 * L + s) := by
  have h2 : Commute (2 : A) L := Commute.ofNat_left 2 L
  have hL : Commute (L * L) (2 * L + s) :=
    ((((Commute.ofNat_right L 2).mul_right (Commute.refl L)).add_right hLs)).mul_left
      ((((Commute.ofNat_right L 2).mul_right (Commute.refl L)).add_right hLs))
  have h1 : Commute (L * s) (2 * L + s) :=
    ((((Commute.ofNat_right L 2).mul_right (Commute.refl L)).add_right hLs)).mul_left
      ((((Commute.ofNat_right s 2).mul_right hLs.symm).add_right (Commute.refl s)))
  have h3 : Commute (E * f + F * e) (2 * L + s) := by
    have e1 : L * E = E * L + E := by rw [sub_eq_iff_eq_add.mp hLE, add_comm]
    have e2 : L * F = F * L - F := by
      rw [sub_eq_iff_eq_add.mp hLF]; abel
    have e3 : s * e = e * s + 2 * e := by rw [sub_eq_iff_eq_add.mp hse, add_comm]
    have e4 : s * f = f * s - 2 * f := by
      rw [sub_eq_iff_eq_add.mp hsf]; abel
    have k1 : L * (E * f) = E * f * L + E * f := by
      rw [← mul_assoc, e1, add_mul, mul_assoc, hLf.eq, mul_assoc]
    have k2 : L * (F * e) = F * e * L - F * e := by
      rw [← mul_assoc, e2, sub_mul, mul_assoc, hLe.eq, mul_assoc]
    have k3 : s * (E * f) = E * f * s - 2 * (E * f) := by
      rw [← mul_assoc, ← hEs.eq, mul_assoc, e4]; noncomm_ring
    have k4 : s * (F * e) = F * e * s + 2 * (F * e) := by
      rw [← mul_assoc, ← hFs.eq, mul_assoc, e3]; noncomm_ring
    rw [commute_iff_eq, add_mul (2 * L) s, mul_assoc 2 L, mul_add L, mul_add s, k1, k2, k3, k4]
    noncomm_ring
  refine ((ha _).mul_left hL).add_left ((hc _).mul_left ?_)
  rw [add_assoc]
  exact h1.add_left h3

variable {R : Type*} [CommRing R]

/-! ### Two-by-two operators and a sharp label -/

/-- The operator `(x, y) ↦ (p x + b y, g x + d y)`. -/
def op2 (p b g d : R) (v : R × R) : R × R := (p * v.1 + b * v.2, g * v.1 + d * v.2)

/-- `v` is a non-zero eigenvector of both `A` and `D`. -/
def CommonEigen (A D : R × R → R × R) (v : R × R) : Prop :=
  v ≠ 0 ∧ (∃ x : R, A v = x • v) ∧ ∃ y : R, D v = y • v

/-- The label: `1` on the first basis vector, `0` on the second. -/
def label : R × R → R × R := op2 1 0 0 0

/-- **Exact condition for mixing.** Some eigenvector of `op2 p b g d` has a sharp label exactly when
the product `b g` of the off-diagonal entries is a zero divisor (or zero). -/
theorem exists_commonEigen_label_iff (p b g d : R) :
    (∃ v, CommonEigen (op2 p b g d) label v) ↔ ∃ r : R, r ≠ 0 ∧ b * g * r = 0 := by
  constructor
  · rintro ⟨⟨x, y⟩, hv, ⟨k, hk⟩, m, hm⟩
    simp only [op2, label, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq] at hk hm
    obtain ⟨h1, h2⟩ := hk
    obtain ⟨h3, h4⟩ := hm
    have hx : g * x = 0 := by linear_combination m * h2 + g * h3 + (d - k) * h4
    have hy : b * y = 0 := by linear_combination (1 - m) * h1 + (k - p) * h3 - b * h4
    by_cases h0 : x = 0
    · exact ⟨y, fun h => hv (by simp [h0, h]), by linear_combination g * hy⟩
    · exact ⟨x, h0, by linear_combination b * hx⟩
  · rintro ⟨r, hr, h⟩
    by_cases hb : b * r = 0
    · exact ⟨(0, r), fun h0 => hr (Prod.ext_iff.mp h0).2, ⟨d, by simp [op2, hb]⟩, 0,
        by simp [op2, label]⟩
    · refine ⟨(b * r, 0), fun h0 => hb (Prod.ext_iff.mp h0).1, ⟨p, ?_⟩, 1, by simp [op2, label]⟩
      ext
      · simp [op2]
      · simp only [op2, Prod.smul_mk, smul_eq_mul]; linear_combination h

/-- `k c²` is a zero divisor exactly when `k c` is; unit factors do not matter. -/
theorem zeroDivisor_sq_iff {t k c z z' : R} (hz : z * z' = 1) (ht : t = z * (k * c * c)) :
    (∃ r : R, r ≠ 0 ∧ t * r = 0) ↔ ∃ r : R, r ≠ 0 ∧ k * c * r = 0 := by
  subst ht
  constructor
  · rintro ⟨r, hr, h⟩
    have h' : k * c * (c * r) = 0 := by linear_combination z' * h - k * c * c * r * hz
    by_cases hc : c * r = 0
    · exact ⟨r, hr, by linear_combination k * hc⟩
    · exact ⟨_, hc, h'⟩
  · rintro ⟨r, hr, h⟩
    exact ⟨r, hr, by linear_combination z * c * h⟩

/-! ### Orbital `l = 1`, spin `1/2` -/

/-- Coefficient vectors on `(v₊, v₀, v₋) ⊗ (↑, ↓)`. -/
abbrev Vec (R : Type*) := Fin 3 → Fin 2 → R

/-- A vector with two coefficients. -/
def pair (a b : R) : Fin 2 → R := ![a, b]
omit [CommRing R] in
@[simp] theorem pair_zero (a b : R) : pair a b 0 = a := rfl
omit [CommRing R] in
@[simp] theorem pair_one (a b : R) : pair a b 1 = b := rfl

/-- `L_z`. -/
def Lz (w : Vec R) : Vec R := ![w 0, 0, -w 2]
/-- `E = L₊`, integral form. -/
def E (w : Vec R) : Vec R := ![2 • w 1, w 2, 0]
/-- `F = L₋`, integral form. -/
def F (w : Vec R) : Vec R := ![0, w 0, 2 • w 1]
/-- `σ_z = 2 S_z`. -/
def sz (w : Vec R) : Vec R := fun i => pair (w i 0) (-w i 1)
/-- `S₊`. -/
def e (w : Vec R) : Vec R := fun i => pair (w i 1) 0
/-- `S₋`. -/
def f (w : Vec R) : Vec R := fun i => pair 0 (w i 0)

/-- `2 L·S`. -/
def twoLS (w : Vec R) : Vec R := Lz (sz w) + E (f w) + F (e w)
/-- `a L_z² + c (2 L·S)`. -/
def ham (a c : R) (w : Vec R) : Vec R := a • Lz (Lz w) + c • twoLS w
/-- `2 J_z = 2 L_z + σ_z`. -/
def twoJz (w : Vec R) : Vec R := 2 • Lz w + sz w

/-- `J_z` is conserved, in coordinates. -/
theorem ham_twoJz (a c : R) (w : Vec R) : ham a c (twoJz w) = twoJz (ham a c w) := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [ham, twoLS, twoJz, Lz, E, F, sz, e, f] <;> ring

/-- **`L_z` is conserved exactly when the spin–orbit coefficient vanishes.** -/
theorem ham_comm_Lz_iff (a c : R) : (∀ w, ham a c (Lz w) = Lz (ham a c w)) ↔ c = 0 := by
  constructor
  · intro h
    have := congrFun (congrFun (h ![pair 0 1, pair 0 0, pair 0 0]) 1) 0
    simpa [ham, twoLS, Lz, E, F, sz, e, f] using this
  · rintro rfl w
    ext i s
    fin_cases i <;> fin_cases s <;> simp [ham, Lz]

/-- **`J_z = 3/2` stays pure `π`**, for every homogeneous map that conserves `J_z`. -/
theorem stretched_pure (h6 : ∀ x : R, 6 * x = 0 → x = 0) {M : Vec R → Vec R}
    (hsmul : ∀ (r : R) w, M (r • w) = r • M w) (hJ : ∀ w, M (twoJz w) = twoJz (M w)) :
    ∃ r : R, M ![pair 1 0, pair 0 0, pair 0 0] = r • ![pair 1 0, pair 0 0, pair 0 0] := by
  have h3 : twoJz (![pair 1 0, pair 0 0, pair 0 0] : Vec R)
      = (3 : R) • ![pair 1 0, pair 0 0, pair 0 0] := by
    ext i s
    fin_cases i <;> fin_cases s <;> simp [twoJz, Lz, sz]; norm_num
  have h := hJ ![pair 1 0, pair 0 0, pair 0 0]
  rw [h3, hsmul] at h
  generalize M ![pair 1 0, pair 0 0, pair 0 0] = w at h ⊢
  have H := fun i s => congrFun (congrFun h i) s
  have h01 := H 0 1; have h10 := H 1 0; have h11 := H 1 1; have h20 := H 2 0; have h21 := H 2 1
  simp [twoJz, Lz, sz] at h01 h10 h11 h20 h21
  refine ⟨w 0 0, ?_⟩
  ext i s
  fin_cases i <;> fin_cases s <;> simp
  · exact h6 _ (by linear_combination 3 * h01)
  · exact h6 _ (by linear_combination 3 * h10)
  · exact h6 _ (h6 _ (by linear_combination 9 * h11))
  · exact h6 _ (h6 _ (by linear_combination 9 * h20))
  · exact h6 _ (by linear_combination h21)

/-- Both stretched states, `v₊ ⊗ ↑` and `v₋ ⊗ ↓`, are eigenvectors of `H`, of eigenvalue `a + c`. -/
theorem ham_stretched (a c x y : R) :
    ham a c ![pair x 0, pair 0 0, pair 0 y] = (a + c) • ![pair x 0, pair 0 0, pair 0 y] := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [ham, twoLS, Lz, E, F, sz, e, f] <;> ring

/-- `x·(v₊ ⊗ ↓) + y·(v₀ ⊗ ↑)`: the space `J_z = 1/2`. -/
def up (v : R × R) : Vec R := ![pair 0 v.1, pair v.2 0, pair 0 0]
/-- `x·(v₋ ⊗ ↑) + y·(v₀ ⊗ ↓)`: the space `J_z = -1/2`. -/
def down (v : R × R) : Vec R := ![pair 0 0, pair 0 v.2, pair v.1 0]

/-- `H` on `J_z = 1/2`. -/
theorem ham_up (a c : R) (v : R × R) : ham a c (up v) = up (op2 (a - c) (2 * c) c 0 v) := by
  ext i s
  fin_cases i <;> fin_cases s <;>
    simp [ham, twoLS, Lz, E, F, sz, e, f, up, op2]
  ring

/-- **The two signs of `J_z` give the same operator** (the Kramers pairs). -/
theorem ham_down (a c : R) (v : R × R) :
    ham a c (down v) = down (op2 (a - c) (2 * c) c 0 v) := by
  ext i s
  fin_cases i <;> fin_cases s <;>
    simp [ham, twoLS, Lz, E, F, sz, e, f, down, op2]
  ring

/-- **Exact condition.** A `|J_z| = 1/2` eigenvector of `H` that is still pure `σ` or pure `π` exists
exactly when `2c` is a zero divisor (or zero). The axial coefficient `a` plays no part. -/
theorem ham_pure_iff (a c : R) :
    (∃ v, CommonEigen (op2 (a - c) (2 * c) c 0) label v) ↔ ∃ r : R, r ≠ 0 ∧ 2 * c * r = 0 := by
  rw [exists_commonEigen_label_iff]
  exact zeroDivisor_sq_iff (z := 1) (z' := 1) (one_mul 1) (by ring)

/-! ### The two hybrids -/

/-- The hybrid `x·π + c·σ` has eigenvalue `x`. -/
theorem hybrid {a c x : R} (hx : x ^ 2 = (a - c) * x + 2 * c ^ 2) :
    op2 (a - c) (2 * c) c 0 (x, c) = x • (x, c) := by
  ext
  · simp only [op2, Prod.smul_mk, smul_eq_mul]; linear_combination -hx
  · simp only [op2, Prod.smul_mk, smul_eq_mul]; ring

/-- The square of the difference of the two eigenvalues is `(a - c)² + 8c²`. -/
theorem hybrid_discriminant {a c x : R} (hx : x ^ 2 = (a - c) * x + 2 * c ^ 2) :
    (2 * x - (a - c)) ^ 2 = (a - c) ^ 2 + 8 * c ^ 2 := by linear_combination 4 * hx

/-- `v₀` has squared length `2`, so the hybrid of eigenvalue `x` has `π` weight `x²` out of
`x² + 2c²`. **The `π` shares of the two hybrids add up to `1`** (denominators cleared). -/
theorem hybrid_shares {c x y : R} (hxy : x * y = -(2 * c ^ 2)) :
    x ^ 2 * (y ^ 2 + 2 * c ^ 2) + y ^ 2 * (x ^ 2 + 2 * c ^ 2)
      = (x ^ 2 + 2 * c ^ 2) * (y ^ 2 + 2 * c ^ 2) := by
  linear_combination (x * y - 2 * c ^ 2) * hxy

/-- **Half `π`, half `σ` exactly when `(a - c) x = 0`.** -/
theorem hybrid_even {a c x : R} (hx : x ^ 2 = (a - c) * x + 2 * c ^ 2) :
    x ^ 2 = 2 * c ^ 2 ↔ (a - c) * x = 0 := by
  constructor <;> intro h
  · linear_combination h - hx
  · linear_combination h + hx

end QOU.Molecular.SigmaPiMixing
