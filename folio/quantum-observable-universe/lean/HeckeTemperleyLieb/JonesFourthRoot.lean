import HeckeTemperleyLieb.FunctionOperators
import HeckeTemperleyLieb.SkeinTraceValues

/-!
# The Jones polynomial of a knot at `t = i` is `±1`

Let `√t = s` with `s⁴ = −1`, so that `t² = −1`, in a commutative ring where `2` is a unit. For every braid whose closure is a knot,
the Jones polynomial has `V² = 1` there (`jones_sq_eq_one_of_knot`).

At this value the braid group acts through a Clifford algebra: `σᵢ ↦ −(δ/2) (1 + eᵢ eᵢ₊₁)`, with `δ = s + s⁻¹`, `δ² = 2`, and
generators `e₀, …, e_m` with `eᵢ² = 1` and `eᵢ eⱼ = −eⱼ eᵢ`. The algebra is realised on the functions of `S ∈ (ℤ/2)^{m+1}` by the
operators `weyl a ℓ : S ↦ (−1)^{ℓ(S)} (S + a)`. With `B` the operator of a braid `b` and `B₀₀` its coefficient at `0`:

* `V = (−δ)^m B₀₀` (`jones_eq_cliff`), by the values at unlinks.
* `B` is orthogonal, so its column at `0` has `∑ v(S)² = 1`.
* `b eⱼ b⁻¹ = ± e_{π(j)}`, with `π` the permutation of the braid. So `v(S + εⱼ)² = v(S + ε_{π(j)})²`. For a knot `π` is one cycle,
  and all `2^m` coefficients at vectors `S` of even weight have the same square; those of odd weight are zero.

So `2^m B₀₀² = 1`, and `V² = δ^{2m} B₀₀² = 1`.
-/

namespace QOU.LinkCarrier

open Equiv QOU.SchurWeyl.MarkovTraceAtOne

/-- Vectors over the field with two elements. -/
abbrev Vec (m : ℕ) := Fin (m + 1) → ZMod 2

/-- The sign `(−1)^x`. -/
def sgn (R : Type*) [CommRing R] (x : ZMod 2) : R := if x = 0 then 1 else -1

variable {R : Type*} [CommRing R]

theorem sgn_add (x y : ZMod 2) : sgn R (x + y) = sgn R x * sgn R y := by
  revert x y
  have : ∀ x y : ZMod 2, (x = 0 ∧ y = 0) ∨ (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 0) ∨ (x = 1 ∧ y = 1) := by decide
  intro x y
  have h1 : (1 : ZMod 2) ≠ 0 := by decide
  have h2 : (1 + 1 : ZMod 2) = 0 := by decide
  rcases this x y with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp [sgn, h1, h2]

theorem sgn_zero : sgn R 0 = 1 := by simp [sgn]
theorem sgn_one : sgn R 1 = -1 := by simp [sgn]
theorem sgn_sq (x : ZMod 2) : sgn R x * sgn R x = 1 := by unfold sgn; split_ifs <;> ring

theorem vec_add_self {m : ℕ} (a : Vec m) : a + a = 0 := by ext i; exact CharTwo.add_self_eq_zero _

theorem vec_add_eq {m : ℕ} {a b c : Vec m} : a = b + c ↔ b = a + c :=
  ⟨fun h => by rw [h, add_assoc, vec_add_self, add_zero], fun h => by rw [h, add_assoc, vec_add_self, add_zero]⟩

/-- The operator which takes the function at `S` to `(−1)^{ℓ(S)}` times the function at `S + a`. -/
def weyl (R : Type*) [CommRing R] {m : ℕ} (a : Vec m) (l : Vec m →+ ZMod 2) : Op R (Vec m) where
  toFun f := fun S => sgn R (l (S + a)) * f (S + a)
  map_add' f g := funext fun S => mul_add _ _ _
  map_smul' c f := funext fun S => mul_left_comm _ _ _

theorem weyl_apply {m : ℕ} (a : Vec m) (l : Vec m →+ ZMod 2) (f : Sp R (Vec m)) (S : Vec m) : weyl R a l f S = sgn R (l (S + a)) * f (S + a) := rfl

theorem weyl_single {m : ℕ} (a : Vec m) (l : Vec m →+ ZMod 2) (S' : Vec m) :
    weyl R a l (Sp.single S') = sgn R (l S') • Sp.single (S' + a) := by
  ext S
  rw [weyl_apply, Sp.smul_apply, Sp.single_apply, Sp.single_apply]
  by_cases h : S + a = S'
  · rw [if_pos h, if_pos (vec_add_eq.1 h.symm), h]
  · rw [if_neg h, if_neg fun h' => h (vec_add_eq.1 h').symm]; ring

theorem mul_weyl {m : ℕ} (M : Op R (Vec m)) (a : Vec m) (l : Vec m →+ ZMod 2) (S S' : Vec m) :
    ent (M * weyl R a l) S S' = ent M S (S' + a) * sgn R (l S') := by
  rw [ent, Module.End.mul_apply, weyl_single, map_smul, Sp.smul_apply, mul_comm]; rfl

theorem weyl_mul {m : ℕ} (M : Op R (Vec m)) (a : Vec m) (l : Vec m →+ ZMod 2) (S S' : Vec m) :
    ent (weyl R a l * M) S S' = sgn R (l (S + a)) * ent M (S + a) S' := rfl

theorem weyl_mul_weyl {m : ℕ} (a b : Vec m) (l k : Vec m →+ ZMod 2) :
    weyl R a l * weyl R b k = sgn R (l b) • weyl R (a + b) (l + k) := by
  refine Op.ext fun f S => ?_
  rw [Module.End.mul_apply, weyl_apply, weyl_apply, LinearMap.smul_apply, Sp.smul_apply, weyl_apply, ← add_assoc,
    AddMonoidHom.add_apply, map_add l (S + a) b, sgn_add, sgn_add]
  linear_combination -(sgn R (l (S + a)) * sgn R (k (S + a + b)) * f (S + a + b)) * sgn_sq (R := R) (l b)

theorem weyl_zero {m : ℕ} : weyl R (0 : Vec m) 0 = 1 := by
  refine Op.ext fun f S => ?_
  rw [weyl_apply, add_zero, AddMonoidHom.zero_apply, sgn_zero, one_mul]; rfl

/-- Two of these matrices commute if the signs agree. -/
theorem weyl_comm {m : ℕ} {a b : Vec m} {l k : Vec m →+ ZMod 2} (h : l b = k a) : weyl R a l * weyl R b k = weyl R b k * weyl R a l := by
  rw [weyl_mul_weyl, weyl_mul_weyl, h, add_comm a, add_comm l]

theorem weyl_anticomm {m : ℕ} {a b : Vec m} {l k : Vec m →+ ZMod 2} (h : l b = k a + 1) :
    weyl R a l * weyl R b k = -(weyl R b k * weyl R a l) := by
  rw [weyl_mul_weyl, weyl_mul_weyl, h, add_comm a, add_comm l, sgn_add, sgn_one, mul_neg_one, neg_smul]

/-- The unit vector. -/
def unitVec {m : ℕ} (j : Fin (m + 1)) : Vec m := Pi.single j 1

/-- The coordinate `S ↦ Sⱼ`. -/
def coord {m : ℕ} (j : Fin (m + 1)) : Vec m →+ ZMod 2 := Pi.evalAddMonoidHom _ j

theorem coord_unitVec {m : ℕ} (i j : Fin (m + 1)) : coord i (unitVec j) = if i = j then 1 else 0 := by
  simp [coord, unitVec, Pi.single_apply]

/-- The product `eᵢ eᵢ₊₁` of two neighbouring generators, by left multiplication. -/
def omega (R : Type*) [CommRing R] {m : ℕ} (i : Fin m) : Op R (Vec m) :=
  weyl R (unitVec i.castSucc + unitVec i.succ) (coord i.castSucc)

theorem coord_pair {m : ℕ} (i : Fin (m + 1)) (j : Fin m) :
    coord i (unitVec j.castSucc + unitVec j.succ) = if (i : ℕ) = j ∨ (i : ℕ) = j + 1 then 1 else 0 := by
  rw [map_add, coord_unitVec, coord_unitVec]
  simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
  by_cases h : (i : ℕ) = j
  · simp [h]
  · by_cases h' : (i : ℕ) = j + 1 <;> simp [h, h']

theorem omega_sq {m : ℕ} (i : Fin m) : omega R i * omega R i = -1 := by
  rw [omega, weyl_mul_weyl, coord_pair, if_pos (Or.inl (Fin.coe_castSucc i)), sgn_one, vec_add_self,
    show coord i.castSucc + coord i.castSucc = (0 : Vec m →+ ZMod 2) from by ext S; exact CharTwo.add_self_eq_zero _, weyl_zero,
    neg_one_smul]

theorem omega_comm {m : ℕ} {i j : Fin m} (h : i.val + 2 ≤ j.val) : omega R i * omega R j = omega R j * omega R i :=
  weyl_comm (by rw [coord_pair, coord_pair]; simp only [Fin.coe_castSucc]; rw [if_neg (by omega), if_neg (by omega)])

theorem omega_anticomm {m : ℕ} {i j : Fin m} (h : i.val + 1 = j.val) : omega R i * omega R j = -(omega R j * omega R i) :=
  weyl_anticomm (by
    rw [coord_pair, coord_pair]; simp only [Fin.coe_castSucc]; rw [if_neg (by omega), if_pos (by omega)]; decide)

/-- The standard pairing. -/
def pair {m : ℕ} (f g : Sp R (Vec m)) : R := ∑ S, f S * g S

theorem pair_omega {m : ℕ} (i : Fin m) (f g : Sp R (Vec m)) : pair (omega R i f) g = -pair f (omega R i g) := by
  rw [pair, pair, ← Finset.sum_neg_distrib, ← Equiv.sum_comp (Equiv.addRight (unitVec i.castSucc + unitVec i.succ))]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [Equiv.coe_addRight, omega, weyl_apply, weyl_apply, add_assoc, vec_add_self, add_zero, map_add, coord_pair,
    if_pos (Or.inl (Fin.coe_castSucc i)), sgn_add, sgn_one]
  ring

theorem pair_omega_omega {m : ℕ} (i : Fin m) (f g : Sp R (Vec m)) : pair (omega R i f) (omega R i g) = pair f g := by
  rw [pair_omega, ← Module.End.mul_apply, omega_sq]
  simp [pair]

theorem pair_add_left {m : ℕ} (f g k : Sp R (Vec m)) : pair (f + g) k = pair f k + pair g k := by
  simp [pair, add_mul, Finset.sum_add_distrib]
theorem pair_add_right {m : ℕ} (f g k : Sp R (Vec m)) : pair k (f + g) = pair k f + pair k g := by
  simp [pair, mul_add, Finset.sum_add_distrib]
theorem pair_smul_smul {m : ℕ} (c : R) (f g : Sp R (Vec m)) : pair (c • f) (c • g) = c ^ 2 * pair f g := by
  rw [pair, pair, Finset.mul_sum]; exact Finset.sum_congr rfl fun S _ => by simp only [Sp.smul_apply]; ring

/-! ## The representation -/

/-- A unit `s` with `s⁴ = −1`, and one half. -/
structure Root (s : Rˣ) (h : R) : Prop where
  four : (s : R) ^ 4 = -1
  half : 2 * h = 1

variable {s : Rˣ} {h : R}

theorem Root.inv (hs : Root s h) : (↑s⁻¹ : R) = -(s : R) ^ 3 := by
  linear_combination (↑s⁻¹ : R) * hs.four - (s : R) ^ 3 * Units.mul_inv s

theorem Root.delta_sq (hs : Root s h) : ((s : R) + ↑s⁻¹) ^ 2 = 2 := by
  rw [hs.inv]; linear_combination ((s : R) ^ 2 - 2) * hs.four

/-- The scalar `−δ/2`, `δ = s + s⁻¹`. -/
def cval (s : Rˣ) (h : R) : R := -((s : R) + ↑s⁻¹) * h

theorem Root.cval_sq (hs : Root s h) : 2 * cval s h ^ 2 = 1 := by
  unfold cval; linear_combination 2 * h ^ 2 * hs.delta_sq + (2 * h + 1) * hs.half

/-- The matrix `−(δ/2) (1 + eᵢ eᵢ₊₁)` of a generator. -/
def cliffGen (hs : Root s h) {m : ℕ} (i : Fin m) : (Op R (Vec m))ˣ where
  val := cval s h • (1 + omega R i)
  inv := cval s h • (1 - omega R i)
  val_inv := by
    rw [smul_mul_smul_comm, show (1 + omega R i) * (1 - omega R i) = 1 - omega R i * omega R i by noncomm_ring, omega_sq,
      sub_neg_eq_add, one_add_one_eq_two, ← pow_two, show (2 : Op R (Vec m)) = (2 : R) • 1 by rw [two_smul, one_add_one_eq_two],
      smul_smul, mul_comm, hs.cval_sq, one_smul]
  inv_val := by
    rw [smul_mul_smul_comm, show (1 - omega R i) * (1 + omega R i) = 1 - omega R i * omega R i by noncomm_ring, omega_sq,
      sub_neg_eq_add, one_add_one_eq_two, ← pow_two, show (2 : Op R (Vec m)) = (2 : R) • 1 by rw [two_smul, one_add_one_eq_two],
      smul_smul, mul_comm, hs.cval_sq, one_smul]

/-- The representation of the braid group in the Clifford algebra, at `t² = −1`. -/
def cliff (hs : Root s h) (m : ℕ) : Braid m →* (Op R (Vec m))ˣ :=
  lift (cliffGen hs)
    (fun i j hij => by
      ext1
      simp only [Units.val_mul, cliffGen, smul_mul_smul_comm]
      congr 1
      set P := omega R i
      set Q := omega R j
      have a : P * Q = -(Q * P) := omega_anticomm hij
      have p2 : P * P = -1 := omega_sq i
      have q2 : Q * Q = -1 := omega_sq j
      have pqp : P * Q * P = Q := by rw [a, neg_mul, mul_assoc, p2]; simp
      have qpq : Q * P * Q = P := by rw [mul_assoc, a, mul_neg, ← mul_assoc, q2]; simp
      have l : (1 + P) * (1 + Q) * (1 + P) = 1 + P + P + Q + P * Q + Q * P + P * P + P * Q * P := by noncomm_ring
      have r : (1 + Q) * (1 + P) * (1 + Q) = 1 + Q + Q + P + P * Q + Q * P + Q * Q + Q * P * Q := by noncomm_ring
      rw [l, r, pqp, qpq, p2, q2]; abel)
    (fun i j hij => by
      ext1
      simp only [Units.val_mul, cliffGen, smul_mul_smul_comm]
      congr 1
      rw [mul_add, add_mul, add_mul, mul_add, add_mul, add_mul, omega_comm hij]
      simp only [one_mul, mul_one]; abel)

variable (hs : Root s h) {m : ℕ}

theorem cliff_σ (i : Fin m) : (cliff hs m (σ i) : Op R (Vec m)) = cval s h • (1 + omega R i) := by
  rw [cliff, lift_σ]; rfl

theorem cliff_σ_inv (i : Fin m) : (cliff hs m (σ i)⁻¹ : Op R (Vec m)) = cval s h • (1 - omega R i) := by
  rw [_root_.map_inv, cliff, lift_σ]; rfl

theorem cliff_mul (x y : Braid m) : (cliff hs m (x * y) : Op R (Vec m)) = cliff hs m x * cliff hs m y := by
  rw [_root_.map_mul, Units.val_mul]

/-- What commutes with all `eᵢ eᵢ₊₁` commutes with the braids. -/
theorem comm_cliff {M : Op R (Vec m)} (hM : ∀ i, M * omega R i = omega R i * M) (b : Braid m) :
    M * cliff hs m b = cliff hs m b * M := by
  induction b using braid_induction with
  | hσ i => rw [cliff_σ, mul_smul_comm, smul_mul_assoc, mul_add, add_mul, hM, mul_one, one_mul]
  | h1 => rw [_root_.map_one, Units.val_one, one_mul, mul_one]
  | hmul x y hx hy => rw [cliff_mul, ← mul_assoc, hx, mul_assoc, hy, mul_assoc]
  | hinv x hx =>
    have h1 : (cliff hs m x : Op R (Vec m)) * cliff hs m x⁻¹ = 1 := by
      rw [← cliff_mul, mul_inv_cancel, _root_.map_one, Units.val_one]
    have h2 : (cliff hs m x⁻¹ : Op R (Vec m)) * cliff hs m x = 1 := by
      rw [← cliff_mul, inv_mul_cancel, _root_.map_one, Units.val_one]
    calc M * cliff hs m x⁻¹ = cliff hs m x⁻¹ * (cliff hs m x * M) * cliff hs m x⁻¹ := by rw [← mul_assoc, h2, one_mul]
      _ = _ := by rw [← hx, mul_assoc, mul_assoc, h1, mul_one]

/-- **The operators are orthogonal.** -/
theorem cliff_pair (b : Braid m) : ∀ f g : Sp R (Vec m), pair ((cliff hs m b : Op R (Vec m)) f) ((cliff hs m b : Op R (Vec m)) g) = pair f g := by
  induction b using braid_induction with
  | hσ i =>
    intro f g
    rw [cliff_σ, LinearMap.smul_apply, LinearMap.smul_apply, pair_smul_smul, LinearMap.add_apply, LinearMap.add_apply, pair_add_left,
      pair_add_right, pair_add_right, pair_omega_omega, pair_omega, Module.End.one_apply, Module.End.one_apply]
    linear_combination pair f g * hs.cval_sq
  | h1 => intro f g; rw [_root_.map_one]; rfl
  | hmul x y hx hy => intro f g; rw [cliff_mul, Module.End.mul_apply, Module.End.mul_apply, hx, hy]
  | hinv x hx =>
    intro f g
    have h1 : (cliff hs m x : Op R (Vec m)) * cliff hs m x⁻¹ = 1 := by
      rw [← cliff_mul, mul_inv_cancel, _root_.map_one, Units.val_one]
    rw [← hx, ← Module.End.mul_apply, ← Module.End.mul_apply, h1]; rfl

/-- The squares of the coefficients of a braid have sum one. -/
theorem cliff_norm (b : Braid m) : ∑ S, ent (cliff hs m b : Op R (Vec m)) S 0 ^ 2 = 1 := by
  have h := cliff_pair hs b (Sp.single 0) (Sp.single 0)
  rw [pair, pair] at h
  simp only [pow_two]
  refine h.trans ?_
  simp [Sp.single_apply]

/-! ## The generators of the Clifford algebra -/

/-- The functional `S ↦ ∑_{k < j} S_k`. -/
def pre (j : Fin (m + 1)) : Vec m →+ ZMod 2 := ∑ k, if k < j then coord k else 0

theorem pre_apply (j : Fin (m + 1)) (S : Vec m) : pre j S = ∑ k, if k < j then S k else 0 := by
  rw [pre, AddMonoidHom.finset_sum_apply]
  exact Finset.sum_congr rfl fun k _ => by split_ifs <;> rfl

theorem pre_unitVec (j k : Fin (m + 1)) : pre j (unitVec k) = if k < j then 1 else 0 := by
  rw [pre_apply, Finset.sum_eq_single k]
  · simp [unitVec]
  · intro b _ hb; simp [unitVec, hb]
  · simp

theorem pre_succ (i : Fin m) : (pre i.succ : Vec m →+ ZMod 2) = pre i.castSucc + coord i.castSucc := by
  refine AddMonoidHom.ext fun S => ?_
  rw [AddMonoidHom.add_apply, pre_apply, pre_apply, show coord i.castSucc S = ∑ k, if k = i.castSucc then S k else 0 by simp [coord],
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [Fin.lt_def, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
  rcases lt_trichotomy (k : ℕ) i with h | h | h
  · rw [if_pos (by omega), if_pos h, if_neg (by omega), add_zero]
  · rw [if_pos (by omega), if_neg (by omega), if_pos h, zero_add]
  · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), add_zero]

/-- Left multiplication by `eⱼ`. -/
def weylGen (R : Type*) [CommRing R] (j : Fin (m + 1)) : Op R (Vec m) := weyl R (unitVec j) (pre j)

theorem genPerm_apply (i : Fin m) (j : Fin (m + 1)) :
    (genPerm i) j = if j = i.castSucc then i.succ else if j = i.succ then i.castSucc else j := swap_apply_def _ _ _

theorem cliff_weylGen_σ (i : Fin m) (j : Fin (m + 1)) : ∃ x : ZMod 2,
    (cliff hs m (σ i) : Op R (Vec m)) * weylGen R j = sgn R x • (weylGen R (genPerm i j) * cliff hs m (σ i)) := by
  have c2 : ∀ l : Vec m →+ ZMod 2, l + l = 0 := fun l => by ext S; exact CharTwo.add_self_eq_zero _
  have hl : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := i)
  rw [cliff_σ, genPerm_apply]
  by_cases h1 : j = i.castSucc
  · subst h1
    refine ⟨1, ?_⟩
    have e1 : omega R i * weylGen R i.castSucc = -weylGen R i.succ := by
      rw [omega, weylGen, weyl_mul_weyl, coord_unitVec, if_pos rfl, sgn_one, neg_one_smul, weylGen, pre_succ, add_comm (coord _),
        add_right_comm, vec_add_self, zero_add]
    have e2 : weylGen R i.succ * omega R i = -weylGen R i.castSucc := by
      rw [omega, weylGen, weyl_mul_weyl, map_add, pre_unitVec, pre_unitVec, if_pos hl, if_neg (lt_irrefl _), add_zero, sgn_one, neg_one_smul,
        weylGen, pre_succ, add_assoc (pre _), c2, add_zero, add_comm (unitVec i.castSucc), ← add_assoc, vec_add_self, zero_add]
    rw [if_pos rfl, sgn_one, neg_one_smul, smul_mul_assoc, mul_smul_comm, add_mul, mul_add, e1, e2, one_mul, mul_one, ← smul_neg]
    congr 1; abel
  · by_cases h2 : j = i.succ
    · subst h2
      refine ⟨0, ?_⟩
      have e1 : omega R i * weylGen R i.succ = weylGen R i.castSucc := by
        rw [omega, weylGen, weyl_mul_weyl, coord_unitVec, if_neg hl.ne, sgn_zero, one_smul, weylGen, pre_succ, add_comm (pre _), ← add_assoc, c2,
          zero_add, add_assoc, vec_add_self, add_zero]
      have e2 : weylGen R i.castSucc * omega R i = weylGen R i.succ := by
        rw [omega, weylGen, weyl_mul_weyl, map_add, pre_unitVec, pre_unitVec, if_neg (lt_irrefl _), if_neg hl.not_gt, add_zero, sgn_zero, one_smul,
          weylGen, pre_succ, ← add_assoc, vec_add_self, zero_add]
      rw [if_neg h1, if_pos rfl, sgn_zero, one_smul, smul_mul_assoc, mul_smul_comm, add_mul, mul_add, e1, e2, one_mul, mul_one]
      congr 1; abel
    · refine ⟨0, ?_⟩
      have e : omega R i * weylGen R j = weylGen R j * omega R i := weyl_comm (by
        rw [coord_unitVec, if_neg (Ne.symm h1), map_add, pre_unitVec, pre_unitVec]
        have h1' : (j : ℕ) ≠ i := fun h => h1 (Fin.ext h)
        have h2' : (j : ℕ) ≠ i + 1 := fun h => h2 (Fin.ext h)
        simp only [Fin.lt_def, Fin.coe_castSucc, Fin.val_succ]
        by_cases h3 : (i : ℕ) < j
        · rw [if_pos h3, if_pos (by omega)]; decide
        · rw [if_neg h3, if_neg (by omega)]; decide)
      rw [if_neg h1, if_neg h2, sgn_zero, one_smul, smul_mul_assoc, mul_smul_comm, add_mul, mul_add, e, one_mul, mul_one]

/-- `b eⱼ = ± e_{π(j)} b`, with `π` the permutation of the braid. -/
theorem cliff_gen (b : Braid m) : ∀ j : Fin (m + 1), ∃ x : ZMod 2,
    (cliff hs m b : Op R (Vec m)) * weylGen R j = sgn R x • (weylGen R (permHom m b j) * cliff hs m b) := by
  induction b using braid_induction with
  | hσ i => intro j; rw [permHom_σ]; exact cliff_weylGen_σ hs i j
  | h1 => intro j; exact ⟨0, by rw [_root_.map_one, _root_.map_one, Units.val_one, sgn_zero, one_smul, one_mul, mul_one]; rfl⟩
  | hmul x y hx hy =>
    intro j
    obtain ⟨a, ha⟩ := hy j
    obtain ⟨c, hc⟩ := hx (permHom m y j)
    refine ⟨a + c, ?_⟩
    rw [cliff_mul, mul_assoc, ha, mul_smul_comm, ← mul_assoc, hc, smul_mul_assoc, smul_smul, ← sgn_add, _root_.map_mul, Perm.mul_apply,
      mul_assoc]
  | hinv x hx =>
    intro j
    obtain ⟨a, ha⟩ := hx ((permHom m x)⁻¹ j)
    refine ⟨a, ?_⟩
    have hj : (permHom m x) ((permHom m x)⁻¹ j) = j := (permHom m x).apply_symm_apply j
    rw [hj] at ha
    have h1 : (cliff hs m x : Op R (Vec m)) * cliff hs m x⁻¹ = 1 := by
      rw [← cliff_mul, mul_inv_cancel, _root_.map_one, Units.val_one]
    have h2 : (cliff hs m x⁻¹ : Op R (Vec m)) * cliff hs m x = 1 := by
      rw [← cliff_mul, inv_mul_cancel, _root_.map_one, Units.val_one]
    have h3 : weylGen R j * (cliff hs m x : Op R (Vec m)) = sgn R a • (cliff hs m x * weylGen R ((permHom m x)⁻¹ j)) := by
      rw [ha, smul_smul, sgn_sq, one_smul]
    rw [_root_.map_inv (permHom m)]
    calc (cliff hs m x⁻¹ : Op R (Vec m)) * weylGen R j
        = cliff hs m x⁻¹ * (weylGen R j * cliff hs m x) * cliff hs m x⁻¹ := by rw [mul_assoc, mul_assoc, h1, mul_one]
      _ = _ := by rw [h3, mul_smul_comm, smul_mul_assoc, ← mul_assoc, h2, one_mul]

/-! ## The coefficients -/

/-- The functional of right multiplication by the basis element `a`. -/
def rho (a : Vec m) : Vec m →+ ZMod 2 := ∑ k, (AddMonoidHom.mulRight (pre k a)).comp (coord k)

theorem rho_unitVec (a : Vec m) (k : Fin (m + 1)) : rho a (unitVec k) = pre k a := by
  rw [rho, AddMonoidHom.finset_sum_apply, Finset.sum_eq_single k]
  · simp [coord_unitVec]
  · intro b _ hb; simp [coord_unitVec, hb]
  · simp

theorem right_comm (a : Vec m) (b : Braid m) : weyl R a (rho a) * (cliff hs m b : Op R (Vec m))
    = cliff hs m b * weyl R a (rho a) :=
  comm_cliff hs (fun i => weyl_comm (by
    rw [map_add, rho_unitVec, rho_unitVec, pre_succ, AddMonoidHom.add_apply, ← add_assoc, CharTwo.add_self_eq_zero, zero_add])) b

theorem cliff_col (b : Braid m) (S a : Vec m) : ent (cliff hs m b : Op R (Vec m)) S a
    = sgn R (rho a (S + a)) * ent (cliff hs m b : Op R (Vec m)) (S + a) 0 := by
  have h := ent_congr (right_comm hs a b) S 0
  rw [mul_weyl, weyl_mul, zero_add, map_zero, sgn_zero, mul_one] at h
  exact h.symm

theorem cliff_diag (b : Braid m) (a : Vec m) : ent (cliff hs m b : Op R (Vec m)) a a = ent (cliff hs m b : Op R (Vec m)) 0 0 := by
  rw [cliff_col, vec_add_self, map_zero, sgn_zero, one_mul]

include hs in
theorem pow_two_cancel (n : ℕ) {x y : R} (hxy : 2 ^ n * x = 2 ^ n * y) : x = y := by
  have : (h ^ n * 2 ^ n : R) = 1 := by rw [← mul_pow, mul_comm, hs.half, one_pow]
  calc x = h ^ n * 2 ^ n * x := by rw [this, one_mul]
    _ = h ^ n * 2 ^ n * y := by rw [mul_assoc, hxy, mul_assoc]
    _ = y := by rw [this, one_mul]

/-- The coefficient at the unit is a trace. -/
theorem cliff_mul_comm (x y : Braid m) :
    ent (cliff hs m (x * y) : Op R (Vec m)) 0 0 = ent (cliff hs m (y * x) : Op R (Vec m)) 0 0 := by
  have ht : ∀ x y : Braid m, ∑ S, ent (cliff hs m (x * y) : Op R (Vec m)) S S = 2 ^ (m + 1) * ent (cliff hs m (x * y) : Op R (Vec m)) 0 0 :=
    fun x y => by
      rw [Finset.sum_congr rfl fun a _ => cliff_diag hs (x * y) a, Finset.sum_const, Finset.card_univ,
        Fintype.card_fun, ZMod.card, Fintype.card_fin, nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat]
  refine pow_two_cancel hs (m + 1) ?_
  rw [← ht, ← ht]
  simp only [cliff_mul, ent_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun S _ => Finset.sum_congr rfl fun T _ => mul_comm _ _

/-! ## A split strand -/

/-- An operator, extended so that it does not change the last coordinate. -/
def padVec (m : ℕ) : Op R (Vec m) →* Op R (Vec (m + 1)) where
  toFun X :=
    { toFun f := fun S => X (fun T => f (Fin.snoc T (S (Fin.last _)))) (Fin.init S)
      map_add' f g := funext fun S => congrFun (map_add X (fun T => f (Fin.snoc T (S (Fin.last _)))) fun T => g (Fin.snoc T (S (Fin.last _)))) _
      map_smul' c f := funext fun S => congrFun (map_smul X c fun T => f (Fin.snoc T (S (Fin.last _)))) _ }
  map_one' := Op.ext fun f S => congrArg f (Fin.snoc_init_self S)
  map_mul' X Y := Op.ext fun f S => by
    change X (fun T => Y (fun U => f (Fin.snoc U (S (Fin.last _)))) T) _ = X (fun T => Y (fun U => f (Fin.snoc U _)) _) _
    simp only [Fin.snoc_last, Fin.init_snoc]

theorem padVec_apply (X : Op R (Vec m)) (f : Sp R (Vec (m + 1))) (S : Vec (m + 1)) :
    padVec m X f S = X (fun T => f (Fin.snoc T (S (Fin.last _)))) (Fin.init S) := rfl

theorem ent_padVec (X : Op R (Vec m)) (S S' : Vec (m + 1)) :
    ent (padVec m X) S S' = if S (Fin.last _) = S' (Fin.last _) then ent X (Fin.init S) (Fin.init S') else 0 := by
  have h : (fun T : Vec m => (Sp.single S' : Sp R (Vec (m + 1))) (Fin.snoc T (S (Fin.last _))))
      = if S (Fin.last _) = S' (Fin.last _) then (Sp.single (Fin.init S') : Sp R (Vec m)) else 0 := by
    funext T
    have e : (Fin.snoc T (S (Fin.last _)) : Vec (m + 1)) = S' ↔ S (Fin.last _) = S' (Fin.last _) ∧ T = Fin.init S' := by
      refine ⟨fun h => h ▸ ⟨by simp, by simp⟩, fun ⟨h1, h2⟩ => ?_⟩
      rw [h1, h2]; exact Fin.snoc_init_self S'
    rw [Sp.single_apply]
    split_ifs with h1 h2 h2
    · rw [(e.1 h1).2, Sp.single_apply, if_pos rfl]
    · exact absurd (e.1 h1).1 h2
    · rw [Sp.single_apply, if_neg fun h3 => h1 (e.2 ⟨h2, h3⟩)]
    · rfl
  rw [ent, padVec_apply, h]
  split_ifs
  · rfl
  · rw [map_zero]; rfl

theorem omega_castSucc (i : Fin m) : omega R i.castSucc = padVec (R := R) m (omega R i) := by
  refine Op.ext fun f S => ?_
  have h0 : S + (unitVec i.castSucc.castSucc + unitVec i.castSucc.succ)
      = Fin.snoc (Fin.init S + (unitVec i.castSucc + unitVec i.succ)) (S (Fin.last _)) := by
    ext k
    refine Fin.lastCases ?_ (fun k => ?_) k
    · have h1 : Fin.last (m + 1) ≠ i.castSucc.castSucc := (Fin.castSucc_lt_last _).ne'
      have h2 : Fin.last (m + 1) ≠ i.castSucc.succ := by
        rw [Fin.succ_castSucc]; exact (Fin.castSucc_lt_last _).ne'
      simp [unitVec, h1, h2]
    · have hh : (k.castSucc = i.castSucc.succ) = (k = i.succ) := by rw [Fin.succ_castSucc, Fin.castSucc_inj]
      simp [unitVec, Pi.single_apply, hh, Fin.init]
  rw [padVec_apply, omega, omega, weyl_apply]
  erw [weyl_apply]
  rw [h0]
  congr 2
  exact Fin.snoc_castSucc (α := fun _ => ZMod 2) _ _ _

theorem cliff_stab (b : Braid m) : (cliff hs (m + 1) (QOU.LinkCarrier.stab m b) : Op R (Vec (m + 1))) = padVec m (cliff hs m b : Op R (Vec m)) := by
  have h1 : (cliff hs (m + 1)).comp (QOU.LinkCarrier.stab m) = (Units.map (padVec (R := R) m)).comp (cliff hs m) :=
    hom_ext fun i => by
      ext1
      rw [MonoidHom.comp_apply, stab_σ, cliff_σ, MonoidHom.comp_apply, Units.coe_map, cliff_σ, omega_castSucc,
        ← _root_.map_one (padVec (R := R) m)]
      rfl
  exact congrArg Units.val (DFunLike.congr_fun h1 b)

theorem Increasing.cliff {k : ℕ} {w : Braid m} (hw : Increasing m k w) :
    ent (QOU.LinkCarrier.cliff hs m w : Op R (Vec m)) 0 0 = cval s h ^ k := by
  induction hw with
  | one => rw [_root_.map_one, Units.val_one, ent_one, if_pos rfl, pow_zero]
  | stab _ ih =>
    rw [cliff_stab]
    rw [ent_padVec, if_pos rfl]; exact ih
  | @top m k w _ ih =>
    rw [cliff_mul, σlast, cliff_σ, mul_smul_comm, mul_add, mul_one, ent_smul, ent_add, omega, mul_weyl, cliff_stab]
    have e1 : ent (padVec m (QOU.LinkCarrier.cliff hs m w : Op R (Vec m))) 0 0 = cval s h ^ k := by
      rw [ent_padVec, if_pos rfl]; exact ih
    have e2 : ent (padVec m (QOU.LinkCarrier.cliff hs m w : Op R (Vec m))) 0
        (0 + (unitVec (Fin.last m).castSucc + unitVec (Fin.last m).succ)) = 0 := by
      rw [ent_padVec, if_neg]
      simp [unitVec, (Fin.castSucc_lt_last (Fin.last m)).ne']
    rw [e1, e2, zero_mul, add_zero, pow_succ']

/-- **The Jones polynomial at `t² = −1` is a coefficient in the Clifford algebra.** -/
theorem jones_eq_cliff {V : BraidClosure → R} (hV : IsJones s V) (b : Braid m) :
    V (close ⟨m, b⟩) = (-((s : R) + ↑s⁻¹)) ^ m * ent (cliff hs m b : Op R (Vec m)) 0 0 := by
  have hi := hs.inv
  have h4 := hs.four
  have key : (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe m b)) : R)
      * (V (close ⟨m, b⟩) - (-((s : R) + ↑s⁻¹)) ^ m * ent (cliff hs m b : Op R (Vec m)) 0 0) = 0 := by
    refine BraidSkein.eq_zero_of_increasing (s := s) (g := fun b => (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe m b)) : R)
      * (V (close ⟨m, b⟩) - (-((s : R) + ↑s⁻¹)) ^ m * ent (cliff hs m b : Op R (Vec m)) 0 0)) ?_ ?_ ?_ b
    · intro β γ i
      have h1 := hV.skein m β γ i
      have i1 : ((s⁻¹ ^ 2)⁻¹ : Rˣ) = s ^ 2 := by group
      have h2 : ent (cliff hs m (β * σ i * γ) : Op R (Vec m)) 0 0 + ent (cliff hs m (β * (σ i)⁻¹ * γ) : Op R (Vec m)) 0 0
          = 2 * cval s h * ent (cliff hs m (β * γ) : Op R (Vec m)) 0 0 := by
        rw [← ent_add, cliff_mul, cliff_mul, cliff_mul, cliff_mul, cliff_mul, ← add_mul, ← mul_add, cliff_σ, cliff_σ_inv,
          ← smul_add, show (1 + omega R i) + (1 - omega R i) = (2 : R) • (1 : Op R (Vec m)) by
            rw [two_smul]; abel, smul_smul, mul_smul_comm, mul_one, smul_mul_assoc, ent_smul, mul_comm (cval s h)]
      have h3 : 2 * cval s h = -((s : R) + ↑s⁻¹) := by unfold cval; linear_combination -((s : R) + ↑s⁻¹) * hs.half
      rw [h3] at h2
      simp only [writhe_cross, writhe_cross_inv, zpow_add_one, zpow_sub_one, Units.val_mul, i1]
      simp only [Units.val_pow_eq_pow_val] at h1 ⊢
      set F := (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe m (β * γ))) : R)
      rw [hi] at h1 h2 ⊢
      generalize (-((s : R) + -(s : R) ^ 3)) ^ m = c
      linear_combination F * h1 + F * c * (s : R) ^ 2 * h2
        + F * c * ((s : R) * ent (cliff hs m (β * γ) : Op R (Vec m)) 0 0
          - (s : R) ^ 2 * ent (cliff hs m (β * σ i * γ) : Op R (Vec m)) 0 0) * h4
    · intro i _ y
      simp only [writhe_mul_comm _ y, close_mul_comm _ y, cliff_mul_comm hs _ y]
    · intro k w hw
      beta_reduce
      rw [hw.jones hV, hw.cliff hs]
      obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hw.le
      have h5 : -((s : R) + ↑s⁻¹) * cval s h = 1 := by
        unfold cval; linear_combination h * hs.delta_sq + hs.half
      rw [Nat.add_sub_cancel_left, pow_add, mul_right_comm, ← mul_pow, h5, one_pow, one_mul, sub_self, mul_zero]
  have := (Units.isUnit ((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe m b))).mul_right_eq_zero.1 key
  exact sub_eq_zero.1 this

/-! ## Knots -/

theorem sq_const {X : Type*} (f : Vec m → X) (j₀ : Fin (m + 1)) (hf : ∀ S j, f (S + unitVec j) = f (S + unitVec j₀)) (S : Vec m) :
    f S = f 0 ∨ f S = f (unitVec j₀) := by
  have h2 : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  have key : ∀ (t : Finset (Fin (m + 1))) (U : Vec m), f (U + ∑ j ∈ t, Pi.single j (S j)) = f U
      ∨ f (U + ∑ j ∈ t, Pi.single j (S j)) = f (U + unitVec j₀) := by
    intro t
    induction t using Finset.induction_on with
    | empty => intro U; left; simp
    | insert j t hj ih =>
      intro U
      rw [Finset.sum_insert hj, ← add_assoc]
      rcases h2 (S j) with h | h
      · rw [h, Pi.single_zero, add_zero]; exact ih U
      · rw [h]
        have e1 : f (U + Pi.single j 1) = f (U + unitVec j₀) := hf U j
        have e2 : f (U + Pi.single j 1 + unitVec j₀) = f U := by
          rw [← hf (U + Pi.single j 1) j, add_assoc]
          exact congrArg f (by rw [unitVec, vec_add_self, add_zero])
        rcases ih (U + Pi.single j 1) with h' | h'
        · right; rw [h', e1]
        · left; rw [h', e2]
  have := key Finset.univ 0
  rwa [Finset.univ_sum_single, zero_add, zero_add] at this

/-- A function which the permutation of a knot does not change is constant. -/
theorem const_of_knot {X : Type*} {b : Braid m} (hb : components (close ⟨m, b⟩) = 1) (g : Fin (m + 1) → X)
    (hg : ∀ j, g (permHom m b j) = g j) (i j : Fin (m + 1)) : g i = g j := by
  have h1 : Nat.card (Quotient (Perm.SameCycle.setoid (permHom m b))) = 1 := hb
  have h2 := (Nat.card_eq_one_iff_unique.1 h1).1
  obtain ⟨z, rfl⟩ : (permHom m b).SameCycle i j :=
    Quotient.exact (Subsingleton.elim (⟦i⟧ : Quotient (Perm.SameCycle.setoid (permHom m b))) ⟦j⟧)
  induction z using Int.induction_on with
  | zero => rfl
  | succ n ih => rw [ih, add_comm (n : ℤ) 1, zpow_one_add, Perm.mul_apply, hg]
  | pred n ih =>
    rw [ih, ← hg ((permHom m b ^ (-(n : ℤ) - 1)) i), ← Perm.mul_apply, ← zpow_one_add]
    congr 3; ring

/-- Coefficients at vectors of odd weight are zero. -/
theorem cliff_odd (b : Braid m) (j : Fin (m + 1)) : ent (cliff hs m b : Op R (Vec m)) (unitVec j) 0 = 0 := by
  have h1 := comm_cliff hs (M := weyl R (0 : Vec m) (∑ k, coord k)) (fun i => weyl_comm (by
    rw [map_zero, AddMonoidHom.finset_sum_apply, Finset.sum_congr rfl fun k _ => map_add (coord k) _ _, Finset.sum_add_distrib]
    simp only [coord_unitVec, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    decide)) b
  have h2 := ent_congr h1 (unitVec j) 0
  rw [mul_weyl, weyl_mul, add_zero, add_zero, map_zero, sgn_zero, mul_one, AddMonoidHom.finset_sum_apply] at h2
  simp only [coord_unitVec, Finset.sum_ite_eq', Finset.mem_univ, if_true, sgn_one] at h2
  exact pow_two_cancel hs 1 (by linear_combination -h2)

/-- `2^m B₀₀² = 1` for a knot. -/
theorem two_pow_mul_sq {b : Braid m} (hb : components (close ⟨m, b⟩) = 1) :
    2 ^ m * ent (cliff hs m b : Op R (Vec m)) 0 0 ^ 2 = 1 := by
  set v : Vec m → R := fun S => ent (cliff hs m b : Op R (Vec m)) S 0 ^ 2 with hv
  have hsg : ∀ x : ZMod 2, sgn R x ^ 2 = 1 := fun x => by rw [pow_two, sgn_sq]
  have h1 : ∀ S j, v (S + unitVec (permHom m b j)) = v (S + unitVec j) := fun S j => by
    obtain ⟨x, hx⟩ := cliff_gen hs b j
    have h2 := ent_congr hx S 0
    rw [weylGen, mul_weyl, zero_add, map_zero, sgn_zero, mul_one, cliff_col, ent_smul, weylGen, weyl_mul] at h2
    have h3 := congrArg (· ^ 2) h2
    simp only [mul_pow, hsg, one_mul] at h3
    exact h3.symm
  have h2 : ∀ S j, v (S + unitVec j) = v (S + unitVec 0) := fun S j =>
    const_of_knot hb (fun j => v (S + unitVec j)) (h1 S) j 0
  have h3 : v (unitVec 0) = 0 := by simp only [hv]; rw [cliff_odd]; ring
  have h4 : ∀ S, v S + v (S + unitVec 0) = v 0 := fun S => by
    rcases sq_const (fun S => (v S, v (S + unitVec 0))) 0 (fun S j => by
      refine Prod.ext (h2 S j) ?_
      change v (S + unitVec j + unitVec 0) = v (S + unitVec 0 + unitVec 0)
      rw [add_right_comm, h2, add_right_comm]) S with h | h
    · rw [show v S = v 0 from (Prod.ext_iff.1 h).1, show v (S + unitVec 0) = v (0 + unitVec 0) from (Prod.ext_iff.1 h).2, zero_add, h3,
        add_zero]
    · rw [show v S = v (unitVec 0) from (Prod.ext_iff.1 h).1,
        show v (S + unitVec 0) = v (unitVec 0 + unitVec 0) from (Prod.ext_iff.1 h).2, vec_add_self, h3, zero_add]
  have h5 : ∑ S, v S = 1 := cliff_norm hs b
  have h6 : ∑ S, v (S + unitVec 0) = 1 := by
    rw [← h5]; exact Equiv.sum_comp (Equiv.addRight (unitVec (m := m) 0)) v
  have h7 : (2 : R) = 2 ^ (m + 1) * v 0 := by
    calc (2 : R) = ∑ S, (v S + v (S + unitVec 0)) := by rw [Finset.sum_add_distrib, h5, h6]; ring
      _ = _ := by
        rw [Finset.sum_congr rfl fun S _ => h4 S, Finset.sum_const, Finset.card_univ, Fintype.card_fun, ZMod.card, Fintype.card_fin,
          nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat]
  exact pow_two_cancel hs 1 (by simp only [hv] at h7; linear_combination -h7)

include hs in
/-- **The Jones polynomial of a knot at `t² = −1` has `V² = 1`**, for every closed braid with one component. -/
theorem jones_sq_eq_one_of_knot {V : BraidClosure → R} (hV : IsJones s V) {c : BraidClosure} (hc : components c = 1) : V c ^ 2 = 1 := by
  induction c using Quot.ind with
  | mk p =>
    obtain ⟨m, b⟩ := p
    change V (close ⟨m, b⟩) ^ 2 = 1
    rw [jones_eq_cliff hs hV, mul_pow, ← pow_mul, mul_comm m 2, pow_mul, neg_sq, hs.delta_sq]
    exact two_pow_mul_sq hs hc

end QOU.LinkCarrier
