import MathlibExt.PBWCrystal.Sigma

/-!
# Relations of type `G₂` and ordered monomials

`x`, `y` are elements of an algebra that satisfy the Serre relations of type `G₂` (`x` for the long root), written with the `q`-commutators

  `z = yx − q³xy`,  `Q = yz − qzy`,  `P = qyQ − Qy`,  `T = qQz − zQ`

as `q³zx = xz` and `q³yP = Py` (`Rels`). In `U_q^-(G₂)` they are `F₁₂`, `[2]F₁₂₂`, `q[2][3]F₁₂₂₂` and `q[2][3]F₁₁₂₂₂`.

**Theorem** (`Rels.ordered_stable`). If `q²+1`, `q⁴+1` and `q⁶+1` are units, then left multiplication by `x` and by `y` preserves the span of the
ordered monomials `x^a z^b T^c Q^d P^e y^g`.

*Proof.* Commuting `y` with a known relation gives the next one: the rules for `Qx`, `Px`, `yT`, `Tx`, and then `q³Tz = zT`, `q³QT = TQ`,
`q³PQ = QP`. These say that each of the six elements preserves the span of the monomials in itself and in the elements to its right
(`mul_pw`), one element after the other. ∎

-- Ref: Lusztig, *Quantum groups at roots of 1*, 5.2; Hu, Wang, arXiv 0811.0209
-/

namespace QuantumWeight.PBWCrystal.G2

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The Serre relations of type `G₂`, with names for the `q`-commutators. -/
structure Rels (q : K) (x y z Q P T : A) : Prop where
  yx : y * x - q ^ 3 • (x * y) - z = 0
  yz : y * z - q • (z * y) - Q = 0
  yQ : q • (y * Q) - Q * y - P = 0
  Qz : q • (Q * z) - z * Q - T = 0
  zx : q ^ 3 • (z * x) - x * z = 0
  yP : q ^ 3 • (y * P) - P * y = 0

section Rels

variable {q : K} {x y z Q P T : A} (R : Rels q x y z Q P T)
include R

theorem Rels.Q_x : q ^ 3 • (Q * x) - q ^ 3 • (x * Q) + (q ^ 4 - 1) • (z * z) = 0 := by
  have e0 := congrArg (fun t => t * z) R.yx
  have e1 := congrArg (fun t => z * t) R.yx
  have e2 := congrArg (fun t => t * x) R.yz
  have e3 := congrArg (fun t => x * t) R.yz
  have e4 := congrArg (fun t => t * y) R.zx
  have e5 := congrArg (fun t => y * t) R.zx
  simp only [mul_sub, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at e0 e1 e2 e3 e4 e5
  linear_combination (norm := module) e0 - q ^ 4 • e1 - q ^ 3 • e2 + q ^ 3 • e3 - q ^ 4 • e4 + e5

theorem Rels.P_x : q ^ 3 • (P * x) - q ^ 6 • (x * P) + (q ^ 6 - 1) • (z * Q) + (q ^ 4 + q ^ 2 - 1) • T = 0 := by
  have e0 := congrArg (fun t => t * Q) R.yx
  have e1 := congrArg (fun t => Q * t) R.yx
  have e2 := congrArg (fun t => t * z) R.yz
  have e3 := congrArg (fun t => z * t) R.yz
  have e4 := congrArg (fun t => t * x) R.yQ
  have e5 := congrArg (fun t => x * t) R.yQ
  have e6 := R.Qz
  have e7 := congrArg (fun t => t * y) R.Q_x
  have e8 := congrArg (fun t => y * t) R.Q_x
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at e0 e1 e2 e3 e4 e5 e6 e7 e8
  linear_combination (norm := module) q ^ 4 • e0 - q ^ 3 • e1 + (-q ^ 5 + q) • e2 + (-q ^ 6 + q ^ 2) • e3
    - q ^ 3 • e4 + q ^ 6 • e5 + (-q ^ 4 - q ^ 2 + 1) • e6 - q ^ 3 • e7 + q • e8

theorem Rels.y_T : (q ^ 4 + q ^ 2) • (y * T) + (-q ^ 4 - q ^ 2) • (T * y) + (q ^ 6 - 1) • (Q * Q) = 0 := by
  have e0 := congrArg (fun t => t * P) R.yx
  have e1 := congrArg (fun t => P * t) R.yx
  have e2 := congrArg (fun t => t * Q) R.yz
  have e3 := congrArg (fun t => Q * t) R.yz
  have e4 := congrArg (fun t => t * z) R.yQ
  have e5 := congrArg (fun t => z * t) R.yQ
  have e6 := congrArg (fun t => t * y) R.Qz
  have e7 := congrArg (fun t => y * t) R.Qz
  have e8 := congrArg (fun t => t * y) R.P_x
  have e9 := congrArg (fun t => y * t) R.P_x
  have e10 := congrArg (fun t => t * x) R.yP
  have e11 := congrArg (fun t => x * t) R.yP
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11
  linear_combination (norm := module) q ^ 6 • e0 - e1 - q ^ 6 • e2 + e3 + e4 - q ^ 6 • e5 + e6 - e7 - e8
    + e9 - e10 + q ^ 6 • e11

theorem Rels.T_x : (-q ^ 5) • (T * x) + q ^ 2 • (x * T) + (q ^ 6 - q ^ 4 - q ^ 2 + 1) • (z * (z * z)) = 0 := by
  have e0 := congrArg (fun t => t * x) R.Qz
  have e1 := congrArg (fun t => x * t) R.Qz
  have e2 := congrArg (fun t => t * Q) R.zx
  have e3 := congrArg (fun t => Q * t) R.zx
  have e4 := congrArg (fun t => t * z) R.Q_x
  have e5 := congrArg (fun t => z * t) R.Q_x
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at e0 e1 e2 e3 e4 e5
  linear_combination (norm := module) q ^ 5 • e0 - q ^ 2 • e1 + q ^ 2 • e2 - q ^ 3 • e3 - e4 + q ^ 2 • e5

theorem Rels.T_z (h6 : IsUnit (q ^ 6 + 1)) : q ^ 3 • (T * z) - z * T = 0 := by
  apply h6.smul_left_cancel.1; rw [smul_zero]
  have e0 := congrArg (fun t => t * T) R.yx
  have e1 := congrArg (fun t => T * t) R.yx
  have e2 := congrArg (fun t => t * (z * z)) R.yz
  have e3 := congrArg (fun t => z * (t * z)) R.yz
  have e4 := congrArg (fun t => z * (z * t)) R.yz
  have e5 := congrArg (fun t => t * z) R.Qz
  have e6 := congrArg (fun t => z * t) R.Qz
  have e7 := congrArg (fun t => t * x) R.y_T
  have e8 := congrArg (fun t => x * t) R.y_T
  have e9 := congrArg (fun t => t * y) R.T_x
  have e10 := congrArg (fun t => y * t) R.T_x
  have e11 := congrArg (fun t => t * Q) R.Q_x
  have e12 := congrArg (fun t => Q * t) R.Q_x
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at *
  linear_combination (norm := module) (q ^ 4 + q ^ 2) • e0 + (-q ^ 7 - q ^ 5) • e1 + (q ^ 8 - 2 * q ^ 4
    + 1) • e2 + (q ^ 9 - 2 * q ^ 5 + q) • e3 + (q ^ 10 - 2 * q ^ 6 + q ^ 2) • e4 + (-q ^ 9 + q ^ 7
    + q ^ 5 - q ^ 3) • e5 + (q ^ 6 - q ^ 4 - q ^ 2 + 1) • e6 - q ^ 3 • e7 + q ^ 3 • e8 + (q ^ 5
    + q ^ 3) • e9 + (-q ^ 2 - 1) • e10 + (q ^ 6 - 1) • e11 + (q ^ 6 - 1) • e12

theorem Rels.Q_T (h4 : IsUnit (q ^ 4 + 1)) (h6 : IsUnit (q ^ 6 + 1)) : q ^ 3 • (Q * T) - T * Q = 0 := by
  apply h4.smul_left_cancel.1; rw [smul_zero]
  have e0 := congrArg (fun t => t * T) R.yz
  have e1 := congrArg (fun t => T * t) R.yz
  have e2 := congrArg (fun t => t * Q) R.Qz
  have e3 := congrArg (fun t => Q * t) R.Qz
  have e4 := congrArg (fun t => t * z) R.y_T
  have e5 := congrArg (fun t => z * t) R.y_T
  have e6 := congrArg (fun t => t * y) (R.T_z h6)
  have e7 := congrArg (fun t => y * t) (R.T_z h6)
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at e0 e1 e2 e3 e4 e5 e6 e7
  linear_combination (norm := module) (-q ^ 3 - q) • e0 + (q ^ 6 + q ^ 4) • e1 + (1 - q ^ 6) • e2
    + (-q ^ 7 + q) • e3 + q ^ 2 • e4 - e5 + (q ^ 4 + q ^ 2) • e6 + (-q ^ 3 - q) • e7

theorem Rels.P_Q (hq : IsUnit q) (h4 : IsUnit (q ^ 4 + 1)) : q ^ 3 • (P * Q) - Q * P = 0 := by
  apply ((hq.pow 5).mul h4).smul_left_cancel.1; rw [smul_zero]
  have e0 := congrArg (fun t => Q * (t * y)) R.yz
  have e1 := congrArg (fun t => Q * (y * t)) R.yz
  have e2 := congrArg (fun t => t * P) R.yz
  have e3 := congrArg (fun t => P * t) R.yz
  have e4 := congrArg (fun t => t * (y * y)) R.Qz
  have e5 := congrArg (fun t => y * (t * y)) R.Qz
  have e6 := congrArg (fun t => y * (y * t)) R.Qz
  have e7 := congrArg (fun t => t * (y * z)) R.yQ
  have e8 := congrArg (fun t => y * (t * z)) R.yQ
  have e9 := congrArg (fun t => t * (z * y)) R.yQ
  have e10 := congrArg (fun t => t * Q) R.yQ
  have e11 := congrArg (fun t => Q * t) R.yQ
  have e12 := congrArg (fun t => t * y) R.y_T
  have e13 := congrArg (fun t => y * t) R.y_T
  have e14 := congrArg (fun t => t * (y * y)) R.P_x
  have e15 := congrArg (fun t => y * (t * y)) R.P_x
  have e16 := congrArg (fun t => y * (y * t)) R.P_x
  have e17 := congrArg (fun t => y * (t * P)) R.yx
  have e18 := congrArg (fun t => t * (P * y)) R.yx
  have e19 := congrArg (fun t => P * (t * y)) R.yx
  have e20 := congrArg (fun t => P * (y * t)) R.yx
  have e21 := congrArg (fun t => t * (x * y)) R.yP
  have e22 := congrArg (fun t => x * (t * y)) R.yP
  have e23 := congrArg (fun t => t * (y * x)) R.yP
  have e24 := congrArg (fun t => y * (t * x)) R.yP
  have e25 := congrArg (fun t => y * (x * t)) R.yP
  have e26 := congrArg (fun t => t * z) R.yP
  have e27 := congrArg (fun t => z * t) R.yP
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_zero, zero_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at *
  linear_combination (norm := module) (q ^ 9 + q ^ 7 - q ^ 3 - q) • e0 + (-q ^ 10 - q ^ 8 + q ^ 4
    + q ^ 2) • e1 + (q ^ 11 + q ^ 9) • e2 + (-q ^ 10 - 2 * q ^ 8 - q ^ 6 + q ^ 4 + q ^ 2) • e3 + (q ^ 9
    + q ^ 7 - q ^ 3 - q) • e4 + (-q ^ 11 - 2 * q ^ 9 - q ^ 7 + q ^ 5 + 2 * q ^ 3 + q) • e5 + (q ^ 11
    + q ^ 9 - q ^ 5 - q ^ 3) • e6 + (-q ^ 10 - q ^ 8 + q ^ 4 + q ^ 2) • e7 + (-q ^ 11 - q ^ 9 + q ^ 5
    + q ^ 3) • e8 + (q ^ 11 + 2 * q ^ 9 + q ^ 7 - q ^ 5 - 2 * q ^ 3 - q) • e9 + (-q ^ 12 + q ^ 10 + q ^ 8
    + q ^ 6 - q ^ 4 - q ^ 2) • e10 + (-q ^ 11 + q ^ 5) • e11 + (-q ^ 5 + q ^ 3 + q) • e12 + (q ^ 7
    - q ^ 5 - q ^ 3) • e13 + (q ^ 3 + q) • e14 + (-q ^ 5 - 2 * q ^ 3 - q) • e15 + (q ^ 5 + q ^ 3) • e16
    + (q ^ 11 + q ^ 9) • e17 + (-q ^ 9 - q ^ 7) • e18 + (q ^ 3 + q) • e19 + (-q ^ 2 - 1) • e20 + (q ^ 5
    + 2 * q ^ 3 + q) • e21 + (-q ^ 9 - q ^ 7) • e22 + (-q ^ 2 - 1) • e23 + (-q ^ 5 - q ^ 3) • e24
    + (q ^ 11 + q ^ 9) • e25 + (-q ^ 8 - q ^ 6 + q ^ 2 + 1) • e26 + (q ^ 9 + q ^ 7) • e27
end Rels

/-! ### Ordered monomials -/

/-- The span of the `v^n m`, `m ∈ N`. -/
def pw (v : A) (N : Submodule K A) : Submodule K A := Submodule.span K {t | ∃ n : ℕ, ∃ m ∈ N, t = v ^ n * m}

variable {N : Submodule K A}

theorem le_pw (v : A) : N ≤ pw v N := fun m hm => Submodule.subset_span ⟨0, m, hm, by simp⟩

theorem pw_induct {v : A} {M : Submodule K A} {φ : A →ₗ[K] A}
    (h : ∀ n : ℕ, ∀ m ∈ N, φ (v ^ n * m) ∈ M) {t : A} (ht : t ∈ pw v N) : φ t ∈ M := by
  have : pw v N ≤ M.comap φ := Submodule.span_le.2 fun t ⟨n, m, hm, e⟩ => by rw [e]; exact h n m hm
  exact this ht

theorem self_mul_pw {v : A} {t : A} (ht : t ∈ pw v N) : v * t ∈ pw v N :=
  pw_induct (φ := LinearMap.mulLeft K v)
    (fun n m hm => by
      rw [LinearMap.mulLeft_apply, ← mul_assoc, ← pow_succ']; exact Submodule.subset_span ⟨n + 1, m, hm, rfl⟩) ht

/-- If `u v = c v u + w` and `w` preserves `pw v N`, then `u` preserves `pw v N` once it maps `N` into it. -/
theorem mul_pw {u v w : A} {c : K} (h : u * v = c • (v * u) + w) (h0 : ∀ m ∈ N, u * m ∈ pw v N)
    (hw : ∀ m ∈ pw v N, w * m ∈ pw v N) {t : A} (ht : t ∈ pw v N) : u * t ∈ pw v N := by
  refine pw_induct (φ := LinearMap.mulLeft K u) (fun n m hm => ?_) ht
  rw [LinearMap.mulLeft_apply]
  induction n with
  | zero => simpa using h0 m hm
  | succ n ih =>
    have e : u * (v ^ (n + 1) * m) = c • (v * (u * (v ^ n * m))) + w * (v ^ n * m) := by
      rw [pow_succ', mul_assoc, ← mul_assoc u, h, add_mul, smul_mul_assoc, mul_assoc]
    rw [e]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (self_mul_pw ih))
      (hw _ (Submodule.subset_span ⟨n, m, hm, rfl⟩))

/-- `pw v N` in terms of multiples `g n` of the powers of `v` and of a spanning family of `N`. -/
theorem pw_le_span {ι : Type*} {v : A} {b : ι → A} {g : ℕ → A} (hb : N ≤ Submodule.span K (Set.range b))
    (hg : ∀ n, ∃ r : K, v ^ n = r • g n) :
    pw v N ≤ Submodule.span K (Set.range fun p : ℕ × ι => g p.1 * b p.2) := by
  refine Submodule.span_le.2 fun t ⟨n, m, hm, e⟩ => ?_
  obtain ⟨r, hr⟩ := hg n
  have : Submodule.span K (Set.range b) ≤ (Submodule.span K (Set.range fun p : ℕ × ι => g p.1 * b p.2)).comap
      (LinearMap.mulLeft K (g n)) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨i, rfl⟩
    exact Submodule.subset_span ⟨(n, i), rfl⟩
  rw [e, hr, smul_mul_assoc]
  exact Submodule.smul_mem _ _ (this (hb hm))

/-- The span of the ordered monomials `x^a z^b T^c Q^d P^e y^g`. -/
def ordered (x y z Q P T : A) : Submodule K A :=
  pw x (pw z (pw T (pw Q (pw P (pw y (Submodule.span K {1}))))))

/-- The ordered monomials span a subspace that `x` and `y` preserve. -/
theorem Rels.ordered_stable {q : Kˣ} {x y z Q P T : A} (R : Rels (q : K) x y z Q P T)
    (h2 : IsUnit ((q : K) ^ 2 + 1)) (h4 : IsUnit ((q : K) ^ 4 + 1)) (h6 : IsUnit ((q : K) ^ 6 + 1)) {t : A}
    (ht : t ∈ ordered (K := K) x y z Q P T) :
    x * t ∈ ordered (K := K) x y z Q P T ∧ y * t ∈ ordered (K := K) x y z Q P T := by
  have hq := qp q
  have hq3 : ((q⁻¹ : Kˣ) : K) ^ 3 * (q : K) ^ 3 = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  -- from `q³ uv = vu` to `uv = q⁻³vu`
  have inv3 : ∀ {u v : A}, (q : K) ^ 3 • (u * v) - v * u = 0 → u * v = ((q⁻¹ : Kˣ) : K) ^ 3 • (v * u) + 0 := by
    intro u v h
    rw [← sub_eq_zero.1 h, smul_smul, hq3, one_smul, add_zero]
  have z0 : ∀ (M : Submodule K A) (m : A), m ∈ M → 0 * m ∈ M := fun M m _ => by simp
  have smul_mem : ∀ {M : Submodule K A} {c : K} {w : A}, (∀ m ∈ M, w * m ∈ M) → ∀ m ∈ M, (c • w) * m ∈ M :=
    fun h m hm => by rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ (h m hm)
  have mul_mem : ∀ {M : Submodule K A} {w w' : A}, (∀ m ∈ M, w * m ∈ M) → (∀ m ∈ M, w' * m ∈ M) →
      ∀ m ∈ M, (w * w') * m ∈ M := fun h h' m hm => by rw [mul_assoc]; exact h _ (h' m hm)
  have r1 : y * x = (q : K) ^ 3 • (x * y) + z := by linear_combination (norm := module) R.yx
  have r2 : y * z = (q : K) • (z * y) + Q := by linear_combination (norm := module) R.yz
  have r3 : y * Q = ((q⁻¹ : Kˣ) : K) • (Q * y) + ((q⁻¹ : Kˣ) : K) • P := by
    linear_combination (norm := module) ((q⁻¹ : Kˣ) : K) • R.yQ - hq • (y * Q)
  have r4 : Q * z = ((q⁻¹ : Kˣ) : K) • (z * Q) + ((q⁻¹ : Kˣ) : K) • T := by
    linear_combination (norm := module) ((q⁻¹ : Kˣ) : K) • R.Qz - hq • (Q * z)
  obtain ⟨s, hs⟩ : ∃ s : K, s * ((q : K) ^ 4 + (q : K) ^ 2) = 1 := by
    have h : IsUnit ((q : K) ^ 4 + (q : K) ^ 2) := by
      have : (q : K) ^ 4 + (q : K) ^ 2 = (q : K) ^ 2 * ((q : K) ^ 2 + 1) := by ring
      rw [this]; exact (q.isUnit.pow 2).mul h2
    exact h.exists_left_inv
  have r5 : y * T = (1 : K) • (T * y) + (-(s * ((q : K) ^ 6 - 1))) • (Q * Q) := by
    linear_combination (norm := module) s • R.y_T - hs • (y * T) + hs • (T * y)
  let N6 := pw y (Submodule.span K {(1 : A)})
  let N5 := pw P N6
  let N4 := pw Q N5
  let N3 := pw T N4
  let N2 := pw z N3
  -- `y` on the monomials in `P, y`
  have y5 : ∀ m ∈ N5, y * m ∈ N5 := fun m =>
    mul_pw (inv3 R.yP) (fun m hm => le_pw P (self_mul_pw hm)) (z0 _)
  have P4 : ∀ m ∈ N4, P * m ∈ N4 := fun m =>
    mul_pw (inv3 (R.P_Q q.isUnit h4)) (fun m hm => le_pw Q (self_mul_pw hm)) (z0 _)
  have y4 : ∀ m ∈ N4, y * m ∈ N4 := fun m =>
    mul_pw r3 (fun m hm => le_pw Q (y5 m hm)) (smul_mem P4)
  have Q3 : ∀ m ∈ N3, Q * m ∈ N3 := fun m =>
    mul_pw (inv3 (R.Q_T h4 h6)) (fun m hm => le_pw T (self_mul_pw hm)) (z0 _)
  have y3 : ∀ m ∈ N3, y * m ∈ N3 := fun m =>
    mul_pw r5 (fun m hm => le_pw T (y4 m hm)) (smul_mem (mul_mem Q3 Q3))
  have T2 : ∀ m ∈ N2, T * m ∈ N2 := fun m =>
    mul_pw (inv3 (R.T_z h6)) (fun m hm => le_pw z (self_mul_pw hm)) (z0 _)
  have Q2 : ∀ m ∈ N2, Q * m ∈ N2 := fun m =>
    mul_pw r4 (fun m hm => le_pw z (Q3 m hm)) (smul_mem T2)
  have y2 : ∀ m ∈ N2, y * m ∈ N2 := fun m => mul_pw r2 (fun m hm => le_pw z (y3 m hm)) Q2
  have z1 : ∀ m ∈ pw x N2, z * m ∈ pw x N2 := fun m =>
    mul_pw (inv3 R.zx) (fun m hm => le_pw x (self_mul_pw hm)) (z0 _)
  exact ⟨self_mul_pw ht, mul_pw r1 (fun m hm => le_pw x (y2 m hm)) z1 ht⟩

end QuantumWeight.PBWCrystal.G2
