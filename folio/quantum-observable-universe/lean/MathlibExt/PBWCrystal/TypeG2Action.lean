import MathlibExt.PBWCrystal.Sigma

/-!
# An action of `U_q^-(G₂)` on functions on `ℤ⁶`

The operators `T1`, `T2` on the functions `f(a, b, c, d, e, g)` on `ℤ⁶` are sums of shifts, whose coefficients are products of powers
of `q` and of brackets `q^n − q^{−n}`, with `n` linear in the coordinates. They describe the left multiplications by `(q³ − q⁻³)F₁` and
`(q − q⁻¹)F₂` on the PBW monomials of `TypeG2PBW`, in the coordinates of that basis. The `q`-commutators of `T1` and `T2` are multiples of
the operators `W`, `V`, `U`, `Y` (`T2_T1`, `T2_W`, `T2_V`, `V_W`), and `W_T1` is the first Serre relation of type `G₂`. The second
one is `T2_U` in `TypeG2Serre`.

*Proof.* Both sides of each relation are sums of shifts. For each shift, the two coefficients are Laurent polynomials in `q` and `q^a, …, q^g`;
their equality is the private theorem with the number of the shift. ∎

No quantum integer has to be a unit here: `q` is any unit of a commutative ring.
-/

namespace QuantumWeight.PBWCrystal.G2
variable {K : Type*} [CommRing K] (q : Kˣ)

/-- `q^n`. -/
def v (n : ℤ) : K := ((q ^ n : Kˣ) : K)
/-- `q^n − q^{−n}`. -/
def br (n : ℤ) : K := v q n - v q (-n)
/-- `[2] = q + q⁻¹`. -/
def two : K := v q 1 + v q (-1)
/-- `[3] = q² + 1 + q⁻²`. -/
def three : K := v q 2 + 1 + v q (-2)

theorem v_mul (m n : ℤ) : v q m * v q n = v q (m + n) := by simp [v, zpow_add]
theorem v_pow (m : ℤ) (k : ℕ) : v q m ^ k = v q (k * m) := by
  simp only [v]; rw [mul_comm, zpow_mul]; simp
theorem v_zero : v q 0 = 1 := by simp [v]

/-- The arguments of the functions. -/
abbrev Z := ℤ × ℤ × ℤ × ℤ × ℤ × ℤ

theorem v_neg_mul (m : ℤ) : v q m * v q (-m) = 1 := by rw [v_mul]; simp [v]
theorem v_2 (m : ℤ) : v q (2 * m) = v q m ^ 2 := by rw [v_pow]; rfl
theorem v_3 (m : ℤ) : v q (3 * m) = v q m ^ 3 := by rw [v_pow]; rfl
theorem v_6 (m : ℤ) : v q (6 * m) = v q m ^ 6 := by rw [v_pow]; rfl
theorem vm_2 (m : ℤ) : v q (-2 * m) = v q (-m) ^ 2 := by rw [v_pow]; congr 1; push_cast; ring
theorem vm_3 (m : ℤ) : v q (-3 * m) = v q (-m) ^ 3 := by rw [v_pow]; congr 1; push_cast; ring
theorem vm_6 (m : ℤ) : v q (-6 * m) = v q (-m) ^ 6 := by rw [v_pow]; congr 1; push_cast; ring
theorem mul_add_int (a b c : ℤ) : a * (b + c) = a * b + a * c := mul_add a b c
theorem neg_mul_int (a b : ℤ) : -(a * b) = -a * b := (neg_mul a b).symm
theorem v2 : v q 2 = v q 1 ^ 2 := by rw [v_pow]; rfl
theorem v3 : v q 3 = v q 1 ^ 3 := by rw [v_pow]; rfl
theorem v4 : v q 4 = v q 1 ^ 4 := by rw [v_pow]; rfl
theorem v6 : v q 6 = v q 1 ^ 6 := by rw [v_pow]; rfl
theorem vm2 : v q (-2) = v q (-1) ^ 2 := by rw [v_pow]; rfl
theorem vm3 : v q (-3) = v q (-1) ^ 3 := by rw [v_pow]; rfl

/-- Write everything in the atoms `v a`, `v (-a)`, `q`, `q⁻¹`. -/
macro "v_atoms" : tactic => `(tactic|
  simp only [br, two, three, neg_add, neg_sub, neg_neg, sub_eq_add_neg, neg_mul_int, mul_add_int, ← v_mul,
    v_2, v_3, v_6, vm_2, vm_3, vm_6, v2, v3, v4, v6, vm2, vm3])

/-- Identities between products of `q^n`, for `n` linear in the listed variables. -/
macro "v_ring" q:ident "[" xs:term,* "]" : tactic => do
  let hs ← xs.getElems.mapM fun x => `(tactic|
    (have h := v_neg_mul $q $x; revert h; generalize v $q $x = s; generalize v $q (-$x) = t; intro h))
  `(tactic| (v_atoms; $[$hs]*; grind))

/-- The action of `F₁`. -/
def T1 : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    br q (3 * a) * f (a + -1, b, c, d, e, g)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem T1_apply (f : Z → K) (a b c d e g : ℤ) : T1 q f (a, b, c, d, e, g) =
    br q (3 * a) * f (a + -1, b, c, d, e, g) := rfl

/-- The action of `F₂`. -/
def T2 : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    br q b * f (a + 1, b + -1, c, d, e, g)
    + v q (3 * a - 3 * c) * two q * br q d * f (a, b + 1, c, d + -1, e, g)
    + v q (3 * a - b) * br q (3 * c) * f (a, b + 2, c + -1, d, e, g)
    + -(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1)) * f (a, b, c + 1, d + -2, e, g)
    + v q (3 * a + b - 2 * d) * br q (3 * e) * f (a, b, c, d + 1, e + -1, g)
    + v q (3 * a + b - d - 3 * e) * br q g * f (a, b, c, d, e, g + -1)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem T2_apply (f : Z → K) (a b c d e g : ℤ) : T2 q f (a, b, c, d, e, g) =
    br q b * f (a + 1, b + -1, c, d, e, g)
    + v q (3 * a - 3 * c) * two q * br q d * f (a, b + 1, c, d + -1, e, g)
    + v q (3 * a - b) * br q (3 * c) * f (a, b + 2, c + -1, d, e, g)
    + -(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1)) * f (a, b, c + 1, d + -2, e, g)
    + v q (3 * a + b - 2 * d) * br q (3 * e) * f (a, b, c, d + 1, e + -1, g)
    + v q (3 * a + b - d - 3 * e) * br q g * f (a, b, c, d, e, g + -1) := rfl

/-- The action of `F₁₂`, divided by `q³ − q⁻³`. -/
def W : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    v q (-(3 * a)) * br q b * f (a, b + -1, c, d, e, g)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem W_apply (f : Z → K) (a b c d e g : ℤ) : W q f (a, b, c, d, e, g) =
    v q (-(3 * a)) * br q b * f (a, b + -1, c, d, e, g) := rfl

/-- The action of `F₁₂₂`, divided by `(q³ − q⁻³)(q − q⁻¹)`. -/
def V : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    v q (-b - 3 * c) * br q d * f (a, b, c, d + -1, e, g)
    + v q (-(2 * b)) * br q (3 * c) * f (a, b + 1, c + -1, d, e, g)
    + -(v q (-(3 * a) - 1) * br q b * br q (b - 1)) * f (a + 1, b + -2, c, d, e, g)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem V_apply (f : Z → K) (a b c d e g : ℤ) : V q f (a, b, c, d, e, g) =
    v q (-b - 3 * c) * br q d * f (a, b, c, d + -1, e, g)
    + v q (-(2 * b)) * br q (3 * c) * f (a, b + 1, c + -1, d, e, g)
    + -(v q (-(3 * a) - 1) * br q b * br q (b - 1)) * f (a + 1, b + -2, c, d, e, g) := rfl

/-- The action of `[3] F₁₂₂₂`, divided by `(q³ − q⁻³)(q − q⁻¹)²`. -/
def U : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    v q (3 * a - 3 * c - 3 * d) * br q (3 * e) * f (a, b, c, d, e + -1, g)
    + v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2) * f (a, b, c + 1, d + -3, e, g)
    + -(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1)) * f (a, b + 1, c, d + -2, e, g)
    + -(three q * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c)) * f (a, b + 2, c + -1, d + -1, e, g)
    + -(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3)) * f (a, b + 3, c + -2, d, e, g)
    + -(three q * v q (-b - 3 * c) * br q b * br q d) * f (a + 1, b + -1, c, d + -1, e, g)
    + -(v q (-(3 * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c)) * f (a + 1, b, c + -1, d, e, g)
    + v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2) * f (a + 2, b + -3, c, d, e, g)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem U_apply (f : Z → K) (a b c d e g : ℤ) : U q f (a, b, c, d, e, g) =
    v q (3 * a - 3 * c - 3 * d) * br q (3 * e) * f (a, b, c, d, e + -1, g)
    + v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2) * f (a, b, c + 1, d + -3, e, g)
    + -(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1)) * f (a, b + 1, c, d + -2, e, g)
    + -(three q * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c)) * f (a, b + 2, c + -1, d + -1, e, g)
    + -(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3)) * f (a, b + 3, c + -2, d, e, g)
    + -(three q * v q (-b - 3 * c) * br q b * br q d) * f (a + 1, b + -1, c, d + -1, e, g)
    + -(v q (-(3 * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c)) * f (a + 1, b, c + -1, d, e, g)
    + v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2) * f (a + 2, b + -3, c, d, e, g) := rfl

/-- The action of `[3] F₁₁₂₂₂`, divided by `(q³ − q⁻³)²(q − q⁻¹)²`. -/
def Y : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    v q (-(3 * a) - 3 * b) * br q (3 * c) * f (a, b, c + -1, d, e, g)
    + v q (-(6 * a) - 3) * br q b * br q (b - 1) * br q (b - 2) * f (a + 1, b + -3, c, d, e, g)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem Y_apply (f : Z → K) (a b c d e g : ℤ) : Y q f (a, b, c, d, e, g) =
    v q (-(3 * a) - 3 * b) * br q (3 * c) * f (a, b, c + -1, d, e, g)
    + v q (-(6 * a) - 3) * br q b * br q (b - 1) * br q (b - 2) * f (a + 1, b + -3, c, d, e, g) := rfl

private theorem T2_T1_0 (a b : ℤ) :
    ((br q b) * (br q (3 * (a + 1))))
      = v q 3 * ((br q (3 * a)) * (br q b)) + (br q 3) * (v q (-(3 * a)) * br q b) := by
  v_ring q [a, b, 1]

private theorem T2_T1_1 (a c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (br q (3 * a)))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) - 3 * c) * two q * br q d)) := by
  v_ring q [a, c, d, 1]

private theorem T2_T1_2 (a b c : ℤ) :
    ((v q (3 * a - b) * br q (3 * c)) * (br q (3 * a)))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) - b) * br q (3 * c))) := by
  v_ring q [a, b, c, 1]

private theorem T2_T1_3 (a b c d : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (br q (3 * a)))
      = v q 3 * ((br q (3 * a)) * (-(v q (3 * (a + -1) + b - 3 * c - 1) * br q d * br q (d - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_T1_4 (a b d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (br q (3 * a)))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) + b - 2 * d) * br q (3 * e))) := by
  v_ring q [a, b, d, e, 1]

private theorem T2_T1_5 (a b d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (br q (3 * a)))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) + b - d - 3 * e) * br q g)) := by
  v_ring q [a, b, d, e, g, 1]

theorem T2_T1 : T2 q * T1 q = v q 3 • (T1 q * T2 q) + (br q 3) • W q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := T2_T1_0 q a b
  have h1 := T2_T1_1 q a c d
  have h2 := T2_T1_2 q a b c
  have h3 := T2_T1_3 q a b c d
  have h4 := T2_T1_4 q a b d e
  have h5 := T2_T1_5 q a b d e g
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, T1_apply, T2_apply, W_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg, add_zero] at *
  linear_combination f (a, b + -1, c, d, e, g) * h0
    + f (a + -1, b + 1, c, d + -1, e, g) * h1
    + f (a + -1, b + 2, c + -1, d, e, g) * h2
    + f (a + -1, b, c + 1, d + -2, e, g) * h3
    + f (a + -1, b, c, d + 1, e + -1, g) * h4
    + f (a + -1, b, c, d, e, g + -1) * h5

private theorem W_T1_0 (a b : ℤ) :
    ((v q (-(3 * a)) * br q b) * (br q (3 * a)))
      = v q (-3) * ((br q (3 * a)) * (v q (-(3 * (a + -1))) * br q b)) := by
  v_ring q [a, b, 1]

theorem W_T1 : W q * T1 q = v q (-3) • (T1 q * W q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := W_T1_0 q a b
  simp only [LinearMap.smul_apply, Module.End.mul_apply, Pi.smul_apply, smul_eq_mul, T1_apply, W_apply] at *
  linear_combination f (a + -1, b + -1, c, d, e, g) * h0

private theorem T2_W_0 (a b : ℤ) :
    ((br q b) * (v q (-(3 * (a + 1))) * br q (b + -1)))
      = v q 1 * ((v q (-(3 * a)) * br q b) * (br q (b + -1))) + (br q 1 * two q) * (-(v q (-(3 * a) - 1)
        * br q b * br q (b - 1))) := by
  v_ring q [a, b, 1]

private theorem T2_W_1 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (v q (-(3 * a)) * br q (b + 1)))
      = v q 1 * ((v q (-(3 * a)) * br q b) * (v q (3 * a - 3 * c) * two q * br q d)) + (br q 1 * two q)
        * (v q (-b - 3 * c) * br q d) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_W_2 (a b c : ℤ) :
    ((v q (3 * a - b) * br q (3 * c)) * (v q (-(3 * a)) * br q (b + 2)))
      = v q 1 * ((v q (-(3 * a)) * br q b) * (v q (3 * a - (b + -1)) * br q (3 * c))) + (br q 1 * two q)
        * (v q (-(2 * b)) * br q (3 * c)) := by
  v_ring q [a, b, c, 1]

private theorem T2_W_3 (a b c d : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (v q (-(3 * a)) * br q b))
      = v q 1 * ((v q (-(3 * a)) * br q b) * (-(v q (3 * a + (b + -1) - 3 * c - 1) * br q d * br q (d - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_W_4 (a b d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (-(3 * a)) * br q b))
      = v q 1 * ((v q (-(3 * a)) * br q b) * (v q (3 * a + (b + -1) - 2 * d) * br q (3 * e))) := by
  v_ring q [a, b, d, e, 1]

private theorem T2_W_5 (a b d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (v q (-(3 * a)) * br q b))
      = v q 1 * ((v q (-(3 * a)) * br q b) * (v q (3 * a + (b + -1) - d - 3 * e) * br q g)) := by
  v_ring q [a, b, d, e, g, 1]

theorem T2_W : T2 q * W q = v q 1 • (W q * T2 q) + (br q 1 * two q) • V q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := T2_W_0 q a b
  have h1 := T2_W_1 q a b c d
  have h2 := T2_W_2 q a b c
  have h3 := T2_W_3 q a b c d
  have h4 := T2_W_4 q a b d e
  have h5 := T2_W_5 q a b d e g
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, T2_apply, V_apply, W_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg, add_zero] at *
  linear_combination f (a + 1, b + -2, c, d, e, g) * h0
    + f (a, b, c, d + -1, e, g) * h1
    + f (a, b + 1, c + -1, d, e, g) * h2
    + f (a, b + -1, c + 1, d + -2, e, g) * h3
    + f (a, b + -1, c, d + 1, e + -1, g) * h4
    + f (a, b + -1, c, d, e, g + -1) * h5

private theorem T2_V_0 (a b c d : ℤ) :
    ((br q b) * (v q (-(b + -1) - 3 * c) * br q d)) + ((v q (3 * a - 3 * c) * two q * br q d)
        * (-(v q (-(3 * a) - 1) * br q (b + 1) * br q ((b + 1) - 1))))
      = v q (-1) * ((v q (-b - 3 * c) * br q d) * (br q b)) + v q (-1) * ((-(v q (-(3 * a) - 1) * br q b
        * br q (b - 1))) * (v q (3 * (a + 1) - 3 * c) * two q * br q d)) + (br q 1) * (-(three q
        * v q (-b - 3 * c) * br q b * br q d)) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_V_1 (a b c : ℤ) :
    ((br q b) * (v q (-(2 * (b + -1))) * br q (3 * c))) + ((v q (3 * a - b) * br q (3 * c))
        * (-(v q (-(3 * a) - 1) * br q (b + 2) * br q ((b + 2) - 1))))
      = v q (-1) * ((v q (-(2 * b)) * br q (3 * c)) * (br q (b + 1))) + v q (-1) * ((-(v q (-(3 * a) - 1)
        * br q b * br q (b - 1))) * (v q (3 * (a + 1) - (b + -2)) * br q (3 * c))) + (br q 1) * (-(v q (-(3
        * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c))) := by
  v_ring q [a, b, c, 1]

private theorem T2_V_2 (a b : ℤ) :
    ((br q b) * (-(v q (-(3 * (a + 1)) - 1) * br q (b + -1) * br q ((b + -1) - 1))))
      = v q (-1) * ((-(v q (-(3 * a) - 1) * br q b * br q (b - 1))) * (br q (b + -2))) + (br q 1)
        * (v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) := by
  v_ring q [a, b, 1]

private theorem T2_V_3 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (v q (-(b + 1) - 3 * c) * br q (d + -1))) + ((-(v q (3
        * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (v q (-(2 * b)) * br q (3 * (c + 1))))
      = v q (-1) * ((v q (-b - 3 * c) * br q d) * (v q (3 * a - 3 * c) * two q * br q (d + -1))) + v q (-1)
        * ((v q (-(2 * b)) * br q (3 * c)) * (-(v q (3 * a + (b + 1) - 3 * (c + -1) - 1) * br q d
        * br q (d - 1)))) + (br q 1) * (-(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_V_4 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (v q (-(2 * (b + 1))) * br q (3 * c))) + ((v q (3
        * a - b) * br q (3 * c)) * (v q (-(b + 2) - 3 * (c + -1)) * br q d))
      = v q (-1) * ((v q (-b - 3 * c) * br q d) * (v q (3 * a - b) * br q (3 * c))) + v q (-1) * ((v q (-(2
        * b)) * br q (3 * c)) * (v q (3 * a - 3 * (c + -1)) * two q * br q d)) + (br q 1) * (-(three q
        * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_V_5 (a b c : ℤ) :
    ((v q (3 * a - b) * br q (3 * c)) * (v q (-(2 * (b + 2))) * br q (3 * (c + -1))))
      = v q (-1) * ((v q (-(2 * b)) * br q (3 * c)) * (v q (3 * a - (b + 1)) * br q (3
        * (c + -1)))) + (br q 1) * (-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3))) := by
  v_ring q [a, b, c, 1]

private theorem T2_V_6 (a b c d : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (v q (-b - 3 * (c + 1)) * br q (d + -2)))
      = v q (-1) * ((v q (-b - 3 * c) * br q d) * (-(v q (3 * a + b - 3 * c - 1) * br q (d + -1)
        * br q ((d + -1) - 1)))) + (br q 1) * (v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2)) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_V_7 (a b c d : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (-(v q (-(3 * a) - 1) * br q b
        * br q (b - 1))))
      = v q (-1) * ((-(v q (-(3 * a) - 1) * br q b * br q (b - 1))) * (-(v q (3 * (a + 1) + (b + -2) - 3
        * c - 1) * br q d * br q (d - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_V_8 (a b c d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (-b - 3 * c) * br q (d + 1)))
      = v q (-1) * ((v q (-b - 3 * c) * br q d) * (v q (3 * a + b - 2 * (d + -1)) * br q (3
        * e))) + (br q 1) * (v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_V_9 (a b c d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (-(2 * b)) * br q (3 * c)))
      = v q (-1) * ((v q (-(2 * b)) * br q (3 * c)) * (v q (3 * a + (b + 1) - 2 * d) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_V_10 (a b d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (-(v q (-(3 * a) - 1) * br q b * br q (b - 1))))
      = v q (-1) * ((-(v q (-(3 * a) - 1) * br q b * br q (b - 1))) * (v q (3 * (a + 1) + (b + -2) - 2 * d)
        * br q (3 * e))) := by
  v_ring q [a, b, d, e, 1]

private theorem T2_V_11 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (v q (-b - 3 * c) * br q d))
      = v q (-1) * ((v q (-b - 3 * c) * br q d) * (v q (3 * a + b - (d + -1) - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_V_12 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (v q (-(2 * b)) * br q (3 * c)))
      = v q (-1) * ((v q (-(2 * b)) * br q (3 * c)) * (v q (3 * a + (b + 1) - d - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_V_13 (a b d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (-(v q (-(3 * a) - 1) * br q b * br q (b - 1))))
      = v q (-1) * ((-(v q (-(3 * a) - 1) * br q b * br q (b - 1))) * (v q (3 * (a + 1) + (b + -2) - d - 3
        * e) * br q g)) := by
  v_ring q [a, b, d, e, g, 1]

theorem T2_V : T2 q * V q = v q (-1) • (V q * T2 q) + (br q 1) • U q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := T2_V_0 q a b c d
  have h1 := T2_V_1 q a b c
  have h2 := T2_V_2 q a b
  have h3 := T2_V_3 q a b c d
  have h4 := T2_V_4 q a b c d
  have h5 := T2_V_5 q a b c
  have h6 := T2_V_6 q a b c d
  have h7 := T2_V_7 q a b c d
  have h8 := T2_V_8 q a b c d e
  have h9 := T2_V_9 q a b c d e
  have h10 := T2_V_10 q a b d e
  have h11 := T2_V_11 q a b c d e g
  have h12 := T2_V_12 q a b c d e g
  have h13 := T2_V_13 q a b d e g
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, T2_apply, U_apply, V_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg, add_zero] at *
  linear_combination f (a + 1, b + -1, c, d + -1, e, g) * h0
    + f (a + 1, b, c + -1, d, e, g) * h1
    + f (a + 2, b + -3, c, d, e, g) * h2
    + f (a, b + 1, c, d + -2, e, g) * h3
    + f (a, b + 2, c + -1, d + -1, e, g) * h4
    + f (a, b + 3, c + -2, d, e, g) * h5
    + f (a, b, c + 1, d + -3, e, g) * h6
    + f (a + 1, b + -2, c + 1, d + -2, e, g) * h7
    + f (a, b, c, d, e + -1, g) * h8
    + f (a, b + 1, c + -1, d + 1, e + -1, g) * h9
    + f (a + 1, b + -2, c, d + 1, e + -1, g) * h10
    + f (a, b, c, d + -1, e, g + -1) * h11
    + f (a, b + 1, c + -1, d, e, g + -1) * h12
    + f (a + 1, b + -2, c, d, e, g + -1) * h13

private theorem V_W_0 (a b c d : ℤ) :
    ((v q (-b - 3 * c) * br q d) * (v q (-(3 * a)) * br q b))
      = v q (-1) * ((v q (-(3 * a)) * br q b) * (v q (-(b + -1) - 3 * c) * br q d)) := by
  v_ring q [a, b, c, d, 1]

private theorem V_W_1 (a b c : ℤ) :
    ((v q (-(2 * b)) * br q (3 * c)) * (v q (-(3 * a)) * br q (b + 1)))
      = v q (-1) * ((v q (-(3 * a)) * br q b) * (v q (-(2 * (b + -1))) * br q (3 * c))) + (br q 1)
        * (v q (-(3 * a) - 3 * b) * br q (3 * c)) := by
  v_ring q [a, b, c, 1]

private theorem V_W_2 (a b : ℤ) :
    ((-(v q (-(3 * a) - 1) * br q b * br q (b - 1))) * (v q (-(3 * (a + 1))) * br q (b + -2)))
      = v q (-1) * ((v q (-(3 * a)) * br q b) * (-(v q (-(3 * a) - 1) * br q (b + -1)
        * br q ((b + -1) - 1)))) + (br q 1) * (v q (-(6 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) := by
  v_ring q [a, b, 1]

theorem V_W : V q * W q = v q (-1) • (W q * V q) + (br q 1) • Y q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := V_W_0 q a b c d
  have h1 := V_W_1 q a b c
  have h2 := V_W_2 q a b
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, V_apply, W_apply, Y_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg, add_zero] at *
  linear_combination f (a, b + -1, c, d + -1, e, g) * h0
    + f (a, b, c + -1, d, e, g) * h1
    + f (a + 1, b + -3, c, d, e, g) * h2

end QuantumWeight.PBWCrystal.G2
