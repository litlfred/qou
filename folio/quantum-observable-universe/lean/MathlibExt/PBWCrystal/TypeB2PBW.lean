import MathlibExt.PBWCrystal.Sigma

/-!
# The PBW basis of `U_q^-` of type `B₂`

`α₁` is the long simple root and `α₂` the short one: `a₁₂ = −1`, `a₂₁ = −2`, `d₁ = 2`, `d₂ = 1`. The root vectors
of the word `(1,2,1,2)`, for `T_i = T''_{i,−1}`, are

  `F₁`,  `F₁₂ = F₂F₁ − q²F₁F₂`,  `F₁₂₂ = F₂^{(2)}F₁ − qF₂F₁F₂ + q²F₁F₂^{(2)}`,  `F₂`,

of weights `α₁, α₁+α₂, α₁+2α₂, α₂`, and `[2] F₁₂₂ = F₂F₁₂ − F₁₂F₂` (`two_smul_x122`).

**Theorem** (`coords`). Let `q` be a unit of a commutative ring `K` in which the quantum integers
`[n]_q` and `[n]_{q²}`, `n ≥ 1`, are units. The monomials
`F₁^{(a)} F₁₂^{(b)} F₁₂₂^{(c)} F₂^{(d)}` form a basis of `U_q^-(B₂)`.

*Spanning.* `F₂F₁ = q²F₁F₂ + F₁₂`, `F₂F₁₂ = F₁₂F₂ + [2]F₁₂₂` and `F₂F₁₂₂ = q⁻²F₁₂₂F₂` move `F₂` to the right.

*Independence.* The resulting formulas define two operators on functions on `ℕ⁴`; they satisfy the Serre
relations, and the monomial of label `c` sends the delta function at `0` to the one at `c`. ∎

`co_x2_x1` gives `F₂^{(n)}F₁^{(m)} = ∑ q^{2ad + bd + 2ac} F₁^{(a)}F₁₂^{(b)}F₁₂₂^{(c)}F₂^{(d)}`, over
`a + b + c = m`, `b + 2c + d = n`.

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1.3, 40.2; *Quantum groups at roots of 1*, 5.2
-/

namespace QuantumWeight.PBWCrystal.B2

open UqMinus UqSl2Mod

/-- The Cartan matrix of type `B₂`, `α₁` long. -/
def cartan : SymmCartan (Fin 2) where
  A i j := if i = j then 2 else if i = 0 then -1 else -2
  d := ![2, 1]
  d_pos i := by fin_cases i <;> simp
  diag i := by fin_cases i <;> simp
  offDiag i j h := by fin_cases i <;> fin_cases j <;> simp_all
  symm i j := by fin_cases i <;> fin_cases j <;> simp

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

theorem q2p2 : 𝐪 ^ 2 * 𝐩 ^ 2 = 1 := by rw [← mul_pow, qp, one_pow]
theorem val_sq : ((q ^ 2 : Kˣ) : K) = 𝐪 ^ 2 := by simp
theorem val_sq_inv : (((q ^ 2)⁻¹ : Kˣ) : K) = 𝐩 ^ 2 := by simp
theorem qInt_two : qInt q 2 = 𝐪 + 𝐩 := by simp [qInt_succ]

/-- `U_q^-(B₂)`. -/
abbrev Uq : Type _ := UqMinus cartan q

/-- `F₁`, the long root. -/
noncomputable abbrev x1 : Uq q := F cartan q 0
/-- `F₂`, the short root. -/
noncomputable abbrev x2 : Uq q := F cartan q 1

theorem serre01 : serre (q ^ 2) 2 (x1 q) (x2 q) = 0 := UqMinus.serre cartan q (i := 0) (j := 1) (by decide)
theorem serre10 : serre q 3 (x2 q) (x1 q) = 0 := by
  have h := UqMinus.serre cartan q (i := 1) (j := 0) (by decide)
  have hd : q ^ cartan.d 1 = q := pow_one q
  have hl : cartan.serreLen 1 0 = 3 := by decide
  rwa [serreElt, hd, hl] at h

/-! ### The commutation relations, for two elements that satisfy the Serre relations -/

section Rel

variable {A : Type*} [Ring A] [Algebra K A] (x y : A)

/-- `yx − q²xy`. -/
def rt1 : A := y * x - 𝐪 ^ 2 • (x * y)
/-- `yz − zy` for `z = yx − q²xy`. -/
def rt2 : A := y * rt1 q x y - rt1 q x y * y

variable {x y}

theorem yx : y * x = 𝐪 ^ 2 • (x * y) + rt1 q x y := by rw [rt1]; abel
theorem yz : y * rt1 q x y = rt1 q x y * y + rt2 q x y := by rw [rt2]; abel

theorem serre_iff₁ : serre (q ^ 2) 2 x y = 0 ↔ rt1 q x y * x = 𝐩 ^ 2 • (x * rt1 q x y) := by
  rw [serre_two, val_sq, val_sq_inv, ← sub_eq_zero (a := _ * x)]
  have : x * x * y - (𝐪 ^ 2 + 𝐩 ^ 2) • (x * y * x) + y * (x * x)
      = rt1 q x y * x - 𝐩 ^ 2 • (x * rt1 q x y) := by
    simp only [rt1, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
    linear_combination (norm := module) (-q2p2 q) • (x * (x * y))
  rw [this]

theorem serre_iff₂ : serre q 3 y x = 0 ↔ y * rt2 q x y = 𝐩 ^ 2 • (rt2 q x y * y) := by
  rw [serre_three, ← sub_eq_zero (a := y * _)]
  have : y * y * y * x - (𝐪 ^ 2 + 1 + 𝐩 ^ 2) • (y * y * x * y)
      + (𝐪 ^ 2 + 1 + 𝐩 ^ 2) • (y * x * (y * y)) - x * (y * y * y)
      = y * rt2 q x y - 𝐩 ^ 2 • (rt2 q x y * y) := by
    simp only [rt2, rt1, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
    linear_combination (norm := module) q2p2 q • (x * (y * (y * y))) - q2p2 q • (y * (x * (y * y)))
  rw [this]

variable (h1 : serre (q ^ 2) 2 x y = 0) (h2 : serre q 3 y x = 0)
include h1

theorem Qx : rt2 q x y * x = x * rt2 q x y + (𝐩 ^ 2 - 1) • (rt1 q x y * rt1 q x y) := by
  rw [serre_iff₁] at h1
  have e1 := yx q (x := x) (y := y)
  have e2 := yz q (x := x) (y := y)
  generalize rt1 q x y = z at *
  generalize rt2 q x y = Q at *
  have a1 : y * (z * x) = Q * x + z * z + 𝐪 ^ 2 • (z * x * y) := by
    rw [← mul_assoc, e2, add_mul, mul_assoc z y x, e1, mul_add, mul_smul_comm, ← mul_assoc]; abel
  have a2 : y * (x * z) = z * z + 𝐪 ^ 2 • (x * z * y) + 𝐪 ^ 2 • (x * Q) := by
    rw [← mul_assoc, e1, add_mul, smul_mul_assoc, mul_assoc x y z, e2, mul_add, ← mul_assoc]; module
  have a3 : y * (z * x) = 𝐩 ^ 2 • (y * (x * z)) := by rw [h1, mul_smul_comm]
  rw [a1, a2, h1, smul_mul_assoc] at a3
  linear_combination (norm := module) a3 + q2p2 q • (x * Q)

include h2

theorem Qz : rt2 q x y * rt1 q x y = 𝐩 ^ 2 • (rt1 q x y * rt2 q x y) := by
  have e0 := Qx q h1
  rw [serre_iff₂] at h2
  have e1 := yx q (x := x) (y := y)
  have e2 := yz q (x := x) (y := y)
  generalize rt1 q x y = z at *
  generalize rt2 q x y = Q at *
  have a1 : y * (Q * x) = (𝐩 ^ 2 * 𝐪 ^ 2) • (Q * x * y) + 𝐩 ^ 2 • (Q * z) := by
    rw [← mul_assoc, h2, smul_mul_assoc, mul_assoc Q y x, e1, mul_add, mul_smul_comm, ← mul_assoc]
    module
  have a2 : y * (x * Q) = z * Q + (𝐩 ^ 2 * 𝐪 ^ 2) • (x * Q * y) := by
    rw [← mul_assoc, e1, add_mul, smul_mul_assoc, mul_assoc x y Q, h2, mul_smul_comm, ← mul_assoc]
    module
  have a3 : y * (z * z) = Q * z + z * Q + z * z * y := by
    rw [← mul_assoc, e2, add_mul, mul_assoc z y z, e2, mul_add, ← mul_assoc]; abel
  have a4 : y * (Q * x) = y * (x * Q) + (𝐩 ^ 2 - 1) • (y * (z * z)) := by
    rw [e0, mul_add, mul_smul_comm]
  have a5 : Q * x * y = x * Q * y + (𝐩 ^ 2 - 1) • (z * z * y) := by
    rw [e0, add_mul, smul_mul_assoc]
  rw [a1, a2, a3, a5] at a4
  linear_combination (norm := module) a4 - (𝐩 ^ 2 - 1) • (q2p2 q • (z * z * y))

end Rel

/-! ### The root vectors -/

/-- `F₁₂ = T₁(F₂) = F₂F₁ − q²F₁F₂`. -/
noncomputable def x12 : Uq q := x2 q * x1 q - 𝐪 ^ 2 • (x1 q * x2 q)
/-- `F₁₂₂ = T₁T₂(F₁) = F₂^{(2)}F₁ − qF₂F₁F₂ + q²F₁F₂^{(2)}`. -/
noncomputable def x122 : Uq q :=
  dp q (x2 q) 2 * x1 q - 𝐪 • (x2 q * x1 q * x2 q) + 𝐪 ^ 2 • (x1 q * dp q (x2 q) 2)
/-- `F₂₁ = T₂T₁(F₂) = F₁F₂ − q²F₂F₁`, the root vector of weight `α₁ + α₂` for the word `(2,1,2,1)`. -/
noncomputable def x12' : Uq q := x1 q * x2 q - 𝐪 ^ 2 • (x2 q * x1 q)
/-- `F₂₂₁ = T₂(F₁) = F₁F₂^{(2)} − qF₂F₁F₂ + q²F₂^{(2)}F₁`, the root vector of weight `α₁ + 2α₂` for the word
`(2,1,2,1)`. -/
noncomputable def x122' : Uq q :=
  x1 q * dp q (x2 q) 2 - 𝐪 • (x2 q * x1 q * x2 q) + 𝐪 ^ 2 • (dp q (x2 q) 2 * x1 q)

/-- `[2] F₁₂₂`. -/
noncomputable def Q : Uq q := rt2 q (x1 q) (x2 q)

theorem x12_eq : x12 q = rt1 q (x1 q) (x2 q) := rfl

theorem x2_x1 : x2 q * x1 q = 𝐪 ^ 2 • (x1 q * x2 q) + x12 q := yx q
theorem x2_x12 : x2 q * x12 q = x12 q * x2 q + Q q := yz q
theorem x12_x1 : x12 q * x1 q = 𝐩 ^ 2 • (x1 q * x12 q) := (serre_iff₁ q).1 (serre01 q)
theorem x2_Q : x2 q * Q q = 𝐩 ^ 2 • (Q q * x2 q) := (serre_iff₂ q).1 (serre10 q)
theorem Q_x1 : Q q * x1 q = x1 q * Q q + (𝐩 ^ 2 - 1) • (x12 q * x12 q) := Qx q (serre01 q)
theorem Q_x12 : Q q * x12 q = 𝐩 ^ 2 • (x12 q * Q q) := Qz q (serre01 q) (serre10 q)

theorem sig_x12 : sig cartan q (x12 q) = x12' q := by simp [x12, x12', sig_mul]
theorem sig_x12' : sig cartan q (x12' q) = x12 q := by rw [← sig_x12, sig_sig]
theorem sig_x122 : sig cartan q (x122 q) = x122' q := by
  simp [x122, x122', sig_mul, sig_dp, mul_assoc]

/-- Labels `(c₁, c₁₂, c₁₂₂, c₂)`. -/
abbrev Dat : Type := ℕ × ℕ × ℕ × ℕ

/-- `F₁^{(c₁)} F₁₂^{(c₁₂)} F₁₂₂^{(c₁₂₂)} F₂^{(c₂)}`, the PBW monomial of the word `(1,2,1,2)`; the divided powers
of the long root vectors are taken at `q²`. -/
noncomputable def B (c : Dat) : Uq q :=
  dp (q ^ 2) (x1 q) c.1 * dp q (x12 q) c.2.1 * dp (q ^ 2) (x122 q) c.2.2.1 * dp q (x2 q) c.2.2.2

/-- `F₂^{(c₂)} F₂₂₁^{(c₁₂₂)} F₂₁^{(c₁₂)} F₁^{(c₁)}`, the PBW monomial of the word `(2,1,2,1)`. -/
noncomputable def B' (c : Dat) : Uq q :=
  dp q (x2 q) c.2.2.2 * dp (q ^ 2) (x122' q) c.2.2.1 * dp q (x12' q) c.2.1 * dp (q ^ 2) (x1 q) c.1

theorem sig_B (c : Dat) : sig cartan q (B q c) = B' q c := by
  simp [B, B', sig_mul, sig_dp, sig_x12, sig_x122, mul_assoc]

/-- The weight `(c₁ + c₁₂ + c₁₂₂) α₁ + (c₁₂ + 2c₁₂₂ + c₂) α₂`. -/
def wt (c : Dat) : ℕ × ℕ := (c.1 + c.2.1 + c.2.2.1, c.2.1 + 2 * c.2.2.1 + c.2.2.2)

/-! ### Coordinates -/

/-- `F₁` in coordinates. -/
def T1 : Module.End K (Dat → K) where
  toFun f m := qInt (q ^ 2) m.1 * f (m.1 - 1, m.2.1, m.2.2.1, m.2.2.2)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `F₂` in coordinates. -/
def T2 : Module.End K (Dat → K) where
  toFun f m := qInt q m.2.1 * f (m.1 + 1, m.2.1 - 1, m.2.2.1, m.2.2.2)
    + 𝐪 ^ (2 * m.1) * 𝐩 ^ m.2.1 * qInt q (2 * m.2.2.1) * f (m.1, m.2.1 + 1, m.2.2.1 - 1, m.2.2.2)
    + 𝐪 ^ (2 * m.1) * 𝐩 ^ (2 * m.2.2.1) * qInt q m.2.2.2 * f (m.1, m.2.1, m.2.2.1, m.2.2.2 - 1)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `F₁₂` in coordinates. -/
def W : Module.End K (Dat → K) where
  toFun f m := 𝐩 ^ (2 * m.1) * qInt q m.2.1 * f (m.1, m.2.1 - 1, m.2.2.1, m.2.2.2)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `[2] F₁₂₂` in coordinates. -/
def V : Module.End K (Dat → K) where
  toFun f m := 𝐩 ^ (2 * m.2.1) * qInt q (2 * m.2.2.1) * f (m.1, m.2.1, m.2.2.1 - 1, m.2.2.2)
    + (𝐩 ^ 2 - 1) * 𝐩 ^ (2 * m.1) * qInt q m.2.1 * qInt q (m.2.1 - 1)
      * f (m.1 + 1, m.2.1 - 2, m.2.2.1, m.2.2.2)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem T1_apply (f : Dat → K) (a b c d : ℕ) :
    T1 q f (a, b, c, d) = qInt (q ^ 2) a * f (a - 1, b, c, d) := rfl
theorem T2_apply (f : Dat → K) (a b c d : ℕ) : T2 q f (a, b, c, d) =
  qInt q b * f (a + 1, b - 1, c, d)
    + 𝐪 ^ (2 * a) * 𝐩 ^ b * qInt q (2 * c) * f (a, b + 1, c - 1, d)
    + 𝐪 ^ (2 * a) * 𝐩 ^ (2 * c) * qInt q d * f (a, b, c, d - 1) := rfl
theorem W_apply (f : Dat → K) (a b c d : ℕ) :
    W q f (a, b, c, d) = 𝐩 ^ (2 * a) * qInt q b * f (a, b - 1, c, d) := rfl
theorem V_apply (f : Dat → K) (a b c d : ℕ) : V q f (a, b, c, d) =
  𝐩 ^ (2 * b) * qInt q (2 * c) * f (a, b, c - 1, d)
    + (𝐩 ^ 2 - 1) * 𝐩 ^ (2 * a) * qInt q b * qInt q (b - 1) * f (a + 1, b - 2, c, d) := rfl

theorem qpn (n : ℕ) : 𝐪 ^ n * 𝐩 ^ n = 1 := by rw [← mul_pow, qp, one_pow]

theorem T_W : rt1 q (T1 q) (T2 q) = W q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d⟩ => ?_
  simp only [rt1, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul, T1_apply, T2_apply, W_apply]
  cases a with
  | zero => simp
  | succ a =>
    simp only [Nat.add_sub_cancel]
    have h1 := qInt_succ' (q ^ 2) (a + 1)
    rw [val_sq, val_sq_inv, ← pow_mul] at h1
    linear_combination qInt q b * f (a + 1, b - 1, c, d) * h1

theorem W_T1 : W q * T1 q = 𝐩 ^ 2 • (T1 q * W q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d⟩ => ?_
  simp only [LinearMap.smul_apply, Module.End.mul_apply,
    Pi.smul_apply, smul_eq_mul, T1_apply, W_apply]
  cases a with
  | zero => simp
  | succ a => simp only [Nat.add_sub_cancel]; ring

theorem T_V : rt2 q (T1 q) (T2 q) = V q := by
  rw [rt2, T_W]
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d⟩ => ?_
  simp only [LinearMap.sub_apply, Module.End.mul_apply, Pi.sub_apply, T2_apply, W_apply, V_apply]
  have h0 := qpn q (2 * a)
  rcases b with _ | b
  · simp only [qInt_zero, zero_add, UqSl2Mod.qInt_one, Nat.sub_self, Nat.zero_sub]
    linear_combination (qInt q (2 * c) * f (a, 0, c - 1, d)) * h0
  · simp only [Nat.add_sub_cancel, show b + 1 - 2 = b - 1 by omega]
    have h1 := qInt_succ' q (b + 1)
    linear_combination (𝐪 ^ (2 * a) * 𝐩 ^ (2 * a) * 𝐩 ^ (b + 1) * qInt q (2 * c)
        * f (a, b + 1, c - 1, d)) * h1
      + (𝐩 ^ (2 * (b + 1)) * qInt q (2 * c) * f (a, b + 1, c - 1, d)) * h0
      + (𝐪 ^ (2 * a) * 𝐩 ^ (2 * a) * 𝐩 ^ b * qInt q (b + 1) * qInt q (2 * c)
        * f (a, b + 1, c - 1, d)) * qp q

theorem T2_V : T2 q * V q = 𝐩 ^ 2 • (V q * T2 q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d⟩ => ?_
  simp only [LinearMap.smul_apply, Module.End.mul_apply, Pi.smul_apply, smul_eq_mul, T2_apply,
    V_apply]
  have h0 := qpn q (2 * a)
  have h2 := q2p2 q
  have h := qp q
  have h11 : qInt q 1 = 1 := UqSl2Mod.qInt_one q
  rcases b with _ | _ | n
  · rcases c with _ | c
    · simp
    · simp only [Nat.add_sub_cancel, qInt_zero, zero_add, Nat.sub_self]
      ring
  · rcases c with _ | c
    · simp only [Nat.add_sub_cancel, zero_add, Nat.sub_self, qInt_zero, mul_zero, zero_mul, add_zero]
    · simp only [Nat.add_sub_cancel, zero_add, qInt_zero, mul_zero, zero_mul, add_zero,
        h11, qInt_two, show 1 + 1 = 2 from rfl, show 2 - 1 = 1 from rfl, show 1 - 2 = 0 from rfl]
      linear_combination (qInt q (2 * (c + 1)) * f (a + 1, 0, c, d) * (𝐩 ^ 2 - 1)) *
        ((𝐩 * (𝐪 + 𝐩)) * h0 + h)
  · have e1 := qInt_succ' q (n + 1)
    have e2 := qInt_succ' q (n + 2)
    have key : 𝐩 ^ (2 * n + 2) + 𝐩 ^ (n + 2) * (𝐩 ^ 2 - 1) * qInt q (n + 3)
        = 𝐩 ^ (2 * n + 6) + (𝐩 ^ 2 - 1) * 𝐩 ^ n * qInt q (n + 1) := by
      rw [e2, e1]
      linear_combination (𝐩 ^ (2 * n + 2) * (𝐩 ^ 2 - 1)) * h
        + (𝐩 ^ n * (𝐩 ^ 2 - 1) * qInt q (n + 1)) * h2
    rcases c with _ | c
    · simp only [Nat.add_sub_cancel, show n + 1 + 1 - 2 = n by omega, show n + 1 - 2 = n - 1 by omega,
        qInt_zero, mul_zero, zero_mul, add_zero]
      linear_combination (-(𝐪 ^ (2 * a) * 𝐩 ^ (2 * a) * qInt q d * (𝐩 ^ 2 - 1) * qInt q (n + 2)
        * qInt q (n + 1) * f (a + 1, n, 0, d - 1))) * h2
    · simp only [Nat.add_sub_cancel, show n + 1 + 1 - 2 = n by omega, show n + 1 - 2 = n - 1 by omega,
        show n + 1 + 1 + 1 - 2 = n + 1 by omega]
      linear_combination (-(𝐪 ^ (2 * a) * 𝐩 ^ (2 * a) * 𝐩 ^ (2 * (c + 1)) * qInt q d * (𝐩 ^ 2 - 1)
          * qInt q (n + 2) * qInt q (n + 1) * f (a + 1, n, c + 1, d - 1))) * h2
        + (qInt q (n + 2) * qInt q (2 * (c + 1)) * f (a + 1, n + 1, c, d)) *
          (key + (𝐩 ^ (n + 2) * (𝐩 ^ 2 - 1) * qInt q (n + 3)) * h0
            - ((𝐩 ^ 2 - 1) * 𝐩 ^ n * qInt q (n + 1)) * (𝐪 ^ 2 * 𝐩 ^ 2 * h0 + h2))

/-- The representation in coordinates. -/
noncomputable def ρ : Uq q →ₐ[K] Module.End K (Dat → K) :=
  UqMinus.lift cartan q ![T1 q, T2 q] fun i j h => by
    fin_cases i <;> fin_cases j
    · exact absurd rfl h
    · exact (serre_iff₁ q (x := T1 q) (y := T2 q)).2 (by rw [T_W]; exact W_T1 q)
    · have hd : q ^ cartan.d 1 = q := pow_one q
      have hl : cartan.serreLen 1 0 = 3 := by decide
      have := (serre_iff₂ q (x := T1 q) (y := T2 q)).2 (by rw [T_V]; exact T2_V q)
      rw [← hl] at this
      change QuantumWeight.serre (q ^ cartan.d 1) _ (T2 q) (T1 q) = 0
      rw [hd]; exact this
    · exact absurd rfl h

@[simp] theorem ρ_x1 : ρ q (x1 q) = T1 q := by simp [ρ]
@[simp] theorem ρ_x2 : ρ q (x2 q) = T2 q := by simp [ρ]
@[simp] theorem ρ_x12 : ρ q (x12 q) = W q := by rw [← T_W]; simp [x12, rt1]
@[simp] theorem ρ_Q : ρ q (Q q) = V q := by
  rw [← T_V, Q, rt2, rt2, T_W, ← x12_eq]; simp

/-- The coordinates of an element. -/
noncomputable def co : Uq q →ₗ[K] (Dat → K) :=
  LinearMap.applyₗ (Pi.single (0, 0, 0, 0) 1) ∘ₗ (ρ q).toLinearMap

theorem co_apply (x : Uq q) : co q x = ρ q x (Pi.single (0, 0, 0, 0) 1) := rfl
theorem co_mul (x y : Uq q) : co q (x * y) = ρ q x (co q y) := by simp [co_apply]

theorem single_apply' (m d : Dat) : (Pi.single m 1 : Dat → K) d = if d = m then 1 else 0 := by
  rw [Pi.single_apply]

section Units

variable {q} (hu : ∀ n, IsUnit (qInt q (n + 1))) (hu2 : ∀ n, IsUnit (qInt (q ^ 2) (n + 1)))
include hu

theorem two_smul_x122 : qInt q 2 • x122 q = Q q := by
  have h1 : qInt q 2 • dp q (x2 q) 2 = x2 q * x2 q := by
    rw [qInt_smul_dp hu]
    have := qInt_smul_dp hu (x2 q) 0
    simp only [zero_add, UqSl2Mod.qInt_one, one_smul, dp_zero, mul_one] at this
    rw [this]
  have e : qInt q 2 • x122 q = (qInt q 2 • dp q (x2 q) 2) * x1 q
      - (𝐪 * qInt q 2) • (x2 q * x1 q * x2 q) + 𝐪 ^ 2 • (x1 q * (qInt q 2 • dp q (x2 q) 2)) := by
    simp only [x122, smul_mul_assoc, mul_smul_comm]; module
  rw [e, h1, Q, rt2, rt1, qInt_two]
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
  linear_combination (norm := module) (-qp q) • (x2 q * (x1 q * x2 q))

theorem two_cancel {M : Type*} [AddCommGroup M] [Module K M] {x y : M}
    (h : qInt q 2 • x = qInt q 2 • y) : x = y := (hu 1).smul_left_cancel.1 h

theorem x2_x122 : x2 q * x122 q = 𝐩 ^ 2 • (x122 q * x2 q) := by
  apply two_cancel hu
  rw [smul_comm, ← mul_smul_comm, ← smul_mul_assoc, two_smul_x122 hu, x2_Q]

include hu2

theorem co_B (c : Dat) : co q (B q c) = Pi.single c 1 := by
  obtain ⟨a, b, c, d⟩ := c
  rw [co_apply, B, map_mul, map_mul, map_mul, dp_map, dp_map, dp_map, dp_map, ρ_x1, ρ_x2, ρ_x12,
    Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply]
  rw [dp_tower hu (v := fun n => Pi.single (0, 0, 0, n) 1),
    dp_tower hu2 (v := fun n => Pi.single (0, 0, n, d) 1),
    dp_tower hu (v := fun n => Pi.single (0, n, c, d) 1),
    dp_tower hu2 (v := fun n => Pi.single (n, b, c, d) 1)]
  · intro n; funext ⟨a', b', c', d'⟩
    simp only [T1_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases a' with
    | zero => simp
    | succ a' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
  · intro n; funext ⟨a', b', c', d'⟩
    simp only [W_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases b' with
    | zero => simp
    | succ b' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
  · intro n
    apply two_cancel hu
    rw [← LinearMap.smul_apply, ← map_smul, two_smul_x122 hu, ρ_Q, smul_smul, ← qInt_two_mul]
    funext ⟨a', b', c', d'⟩
    simp only [V_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases c' with
    | zero => simp
    | succ c' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
  · intro n; funext ⟨a', b', c', d'⟩
    simp only [T2_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases d' with
    | zero => simp
    | succ d' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all

omit hu in
theorem x1_mul_B (a b c d : ℕ) :
    x1 q * B q (a, b, c, d) = qInt (q ^ 2) (a + 1) • B q (a + 1, b, c, d) := by
  simp only [B, ← mul_assoc, ← qInt_smul_dp hu2, smul_mul_assoc]

omit hu2 in
/-- `F₂ F₁₂^{(b)} = F₁₂^{(b)} F₂ + q^{1−b} F₁₂^{(b−1)} [2] F₁₂₂`. -/
theorem x2_dp_x12 (b : ℕ) : x2 q * dp q (x12 q) b =
    dp q (x12 q) b * x2 q + (𝐪 * 𝐩 ^ b) • (dpp q (x12 q) b * Q q) := by
  induction b with
  | zero => simp
  | succ n ih =>
    apply (hu n).smul_left_cancel.1
    have h1 := dp_comm_of (q := q) (Q_x12 q) n
    calc qInt q (n + 1) • (x2 q * dp q (x12 q) (n + 1)) = x2 q * x12 q * dp q (x12 q) n := by
          rw [← mul_smul_comm, qInt_smul_dp hu, mul_assoc]
      _ = x12 q * (x2 q * dp q (x12 q) n) + Q q * dp q (x12 q) n := by
          rw [x2_x12, add_mul, mul_assoc]
      _ = (x12 q * dp q (x12 q) n) * x2 q + (𝐪 * 𝐩 ^ n) • ((x12 q * dpp q (x12 q) n) * Q q)
            + (𝐩 ^ 2) ^ n • (dp q (x12 q) n * Q q) := by
          rw [ih, h1]; simp only [mul_add, mul_smul_comm, ← mul_assoc]
      _ = _ := by
          rw [← qInt_smul_dp hu, ← qInt_smul_dpp hu, dpp_succ]
          simp only [smul_mul_assoc]
          have e1 := qInt_succ' q n
          have e2 := qp q
          have : 𝐪 * 𝐩 ^ n * qInt q n + (𝐩 ^ 2) ^ n = 𝐪 * 𝐩 ^ (n + 1) * qInt q (n + 1) := by
            rw [e1]; linear_combination (-(𝐩 ^ n) * 𝐩 ^ n - 𝐪 * 𝐩 ^ n * qInt q n) * e2
          rw [add_assoc, smul_smul, ← add_smul, this]
          module

theorem x2_mul_B (a b c d : ℕ) : x2 q * B q (a, b, c, d) =
    (𝐪 ^ (2 * a) * 𝐩 ^ (2 * c) * qInt q (d + 1)) • B q (a, b, c, d + 1)
      + (𝐪 ^ (2 * a) * 𝐪 * 𝐩 ^ b * qInt q (2 * (c + 1))) • (dp (q ^ 2) (x1 q) a * dpp q (x12 q) b
          * dp (q ^ 2) (x122 q) (c + 1) * dp q (x2 q) d)
      + qInt q (b + 1) • (dpp (q ^ 2) (x1 q) a * dp q (x12 q) (b + 1) * dp (q ^ 2) (x122 q) c
          * dp q (x2 q) d) := by
  have h1 := dp_comm_add hu2 (x := x1 q) (y := x2 q) (z := x12 q)
    (by rw [val_sq]; exact x2_x1 q) (by rw [val_sq_inv]; exact x12_x1 q) a
  have h2 := x2_dp_x12 hu b
  have h3 := qInt_smul_dp hu (x12 q) b
  have h4 := qInt_smul_dp hu (x2 q) d
  have h5 := dp_comm_of (q := q ^ 2) (x2_x122 hu) c
  have h6 : Q q * dp (q ^ 2) (x122 q) c = qInt q (2 * (c + 1)) • dp (q ^ 2) (x122 q) (c + 1) := by
    rw [← two_smul_x122 hu, smul_mul_assoc, ← qInt_smul_dp hu2, smul_smul, qInt_two_mul]
  rw [val_sq, ← pow_mul] at h1
  rw [← pow_mul] at h5
  calc x2 q * B q (a, b, c, d)
      = x2 q * dp (q ^ 2) (x1 q) a * (dp q (x12 q) b * (dp (q ^ 2) (x122 q) c * dp q (x2 q) d)) := by
        simp only [B, mul_assoc]
    _ = 𝐪 ^ (2 * a) • (dp (q ^ 2) (x1 q) a * ((x2 q * dp q (x12 q) b)
            * (dp (q ^ 2) (x122 q) c * dp q (x2 q) d)))
          + dpp (q ^ 2) (x1 q) a * ((x12 q * dp q (x12 q) b)
            * (dp (q ^ 2) (x122 q) c * dp q (x2 q) d)) := by
        rw [h1]; simp only [add_mul, smul_mul_assoc, mul_assoc]
    _ = 𝐪 ^ (2 * a) • (dp (q ^ 2) (x1 q) a * (dp q (x12 q) b *
            ((x2 q * dp (q ^ 2) (x122 q) c) * dp q (x2 q) d)))
          + (𝐪 ^ (2 * a) * (𝐪 * 𝐩 ^ b)) • (dp (q ^ 2) (x1 q) a * (dpp q (x12 q) b *
            ((Q q * dp (q ^ 2) (x122 q) c) * dp q (x2 q) d)))
          + dpp (q ^ 2) (x1 q) a * ((x12 q * dp q (x12 q) b)
            * (dp (q ^ 2) (x122 q) c * dp q (x2 q) d)) := by
        rw [h2]; simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_add,
          smul_smul]
    _ = _ := by
        rw [h5, h6, ← h3]
        simp only [B, smul_mul_assoc, mul_smul_comm, mul_assoc, ← h4]
        module

/-- **The PBW basis of `U_q^-(B₂)`**, with its coordinates. -/
theorem coords : Coords (B q) (co q) where
  co_B := co_B hu hu2
  spans := by
    refine top_of_stable cartan q _ (Submodule.subset_span ⟨(0, 0, 0, 0), by simp [B]⟩) ?_
    intro i x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨a, b, c, d⟩, rfl⟩ := hx
      fin_cases i
      · change x1 q * _ ∈ _
        rw [x1_mul_B hu2]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
      · change x2 q * _ ∈ _
        rw [x2_mul_B hu hu2]
        refine Submodule.add_mem _ (Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
          (Submodule.smul_mem _ _ ?_)) (Submodule.smul_mem _ _ ?_)
        · cases b with
          | zero => simp
          | succ b => exact Submodule.subset_span ⟨(a, b, c + 1, d), rfl⟩
        · cases a with
          | zero => simp
          | succ a => exact Submodule.subset_span ⟨(a, b + 1, c, d), rfl⟩
    | zero => simp
    | add s t _ _ hs ht => rw [mul_add]; exact Submodule.add_mem _ hs ht
    | smul r s _ hs => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hs

/-- `F₂^{(n)} F₁^{(m)} = ∑ q^{2ad + bd + 2ac} F₁^{(a)} F₁₂^{(b)} F₁₂₂^{(c)} F₂^{(d)}`, over `a + b + c = m` and
`b + 2c + d = n`. -/
theorem co_x2_x1 (n m a b c d : ℕ) :
    co q (dp q (x2 q) n * dp (q ^ 2) (x1 q) m) (a, b, c, d) =
    if a + b + c = m ∧ b + 2 * c + d = n then 𝐪 ^ (2 * a * d + b * d + 2 * a * c) else 0 := by
  induction n generalizing a b c d with
  | zero =>
    have : dp q (x2 q) 0 * dp (q ^ 2) (x1 q) m = B q (m, 0, 0, 0) := by simp [B]
    rw [this, co_B hu hu2, single_apply']
    simp only [Prod.mk.injEq]
    split_ifs with h1 h2 h2
    · obtain ⟨-, rfl, rfl, rfl⟩ := h1; simp
    · omega
    · omega
    · rfl
  | succ n ih =>
    apply (hu n).mul_left_cancel
    rw [← smul_eq_mul, ← Pi.smul_apply, ← map_smul, ← smul_mul_assoc, qInt_smul_dp hu, mul_assoc,
      co_mul, ρ_x2, T2_apply, ih, ih, ih]
    by_cases h : a + b + c = m ∧ b + 2 * c + d = n + 1
    · rw [if_pos h, ← h.2, qInt_add, qInt_add]
      have t1 : qInt q b * (if a + 1 + (b - 1) + c = m ∧ b - 1 + 2 * c + d = n then
          𝐪 ^ (2 * (a + 1) * d + (b - 1) * d + 2 * (a + 1) * c) else 0)
          = qInt q b * 𝐪 ^ (2 * a * d + b * d + 2 * a * c + d + 2 * c) := by
        cases b with
        | zero => simp
        | succ b => rw [if_pos (by omega)]; simp only [Nat.add_sub_cancel]; ring
      have t2 : 𝐪 ^ (2 * a) * 𝐩 ^ b * qInt q (2 * c) * (if a + (b + 1) + (c - 1) = m ∧
          b + 1 + 2 * (c - 1) + d = n then 𝐪 ^ (2 * a * d + (b + 1) * d + 2 * a * (c - 1)) else 0)
          = 𝐩 ^ b * qInt q (2 * c) * 𝐪 ^ (2 * a * d + b * d + 2 * a * c + d) := by
        cases c with
        | zero => simp
        | succ c => rw [if_pos (by omega)]; simp only [Nat.add_sub_cancel]; ring
      have t3 : 𝐪 ^ (2 * a) * 𝐩 ^ (2 * c) * qInt q d * (if a + b + c = m ∧
          b + 2 * c + (d - 1) = n then 𝐪 ^ (2 * a * (d - 1) + b * (d - 1) + 2 * a * c) else 0)
          = 𝐩 ^ (2 * c) * 𝐩 ^ b * qInt q d * 𝐪 ^ (2 * a * d + b * d + 2 * a * c) := by
        cases d with
        | zero => simp
        | succ d =>
          rw [if_pos (by omega)]; simp only [Nat.add_sub_cancel]
          have := qpn q b
          linear_combination (-(𝐩 ^ (2 * c)) * qInt q (d + 1)
            * 𝐪 ^ (2 * a * (d + 1) + b * d + 2 * a * c)) * this
      rw [t1, t2, t3]; ring
    · rw [if_neg h, mul_zero]
      have t1 : qInt q b * (if a + 1 + (b - 1) + c = m ∧ b - 1 + 2 * c + d = n then
          𝐪 ^ (2 * (a + 1) * d + (b - 1) * d + 2 * (a + 1) * c) else 0) = 0 := by
        cases b with
        | zero => simp
        | succ b => rw [if_neg (by omega), mul_zero]
      have t2 : 𝐪 ^ (2 * a) * 𝐩 ^ b * qInt q (2 * c) * (if a + (b + 1) + (c - 1) = m ∧
          b + 1 + 2 * (c - 1) + d = n then 𝐪 ^ (2 * a * d + (b + 1) * d + 2 * a * (c - 1)) else 0)
          = 0 := by
        cases c with
        | zero => simp
        | succ c => rw [if_neg (by omega), mul_zero]
      have t3 : 𝐪 ^ (2 * a) * 𝐩 ^ (2 * c) * qInt q d * (if a + b + c = m ∧
          b + 2 * c + (d - 1) = n then 𝐪 ^ (2 * a * (d - 1) + b * (d - 1) + 2 * a * c) else 0)
          = 0 := by
        cases d with
        | zero => simp
        | succ d => rw [if_neg (by omega), mul_zero]
      rw [t1, t2, t3, add_zero, add_zero]

end Units

end QuantumWeight.PBWCrystal.B2
