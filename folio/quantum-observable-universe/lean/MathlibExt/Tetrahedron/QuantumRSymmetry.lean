import MathlibExt.Tetrahedron.QuantumRClosedForm
import Mathlib.Algebra.Algebra.Opposite

/-!
# The symmetries of the 3D R, and `γ = Φ` in type `A₂`

For the matrix `R^{abc}_{ijk}` of the 3D R (`entry`), over every commutative ring with a unit `q`:

* `entry_reverse`: `R^{abc}_{ijk} = R^{cba}_{kji}`, from the anti-automorphism `x ↔ y` of the
  positive part of quantum `sl₃`;
* `rOp_rOp`: `R² = 1`, from exchanging the two PBW bases twice;
* `entry_transpose`: `(q²)_a (q²)_b (q²)_c R^{abc}_{ijk} = (q²)_i (q²)_j (q²)_k R^{ijk}_{abc}`.

These properties are listed by Kuniba–Okado (§2) and Kuniba–Okado–Yamada. They give `koy_gamma_eq_phi`, Theorem 5 of
Kuniba–Okado–Yamada in type `A₂`: the matrix `γ` of the change between the two PBW bases of divided
powers is `Φ^{abc}_{ijk} = R^{abc}_{kji}`, the matrix which (2.20) gives for the intertwiner.

**Proof of the transposition.** The operator `D` below is the adjoint of the raising operator
`U₁ + V₁` for the form with `⟨n, n⟩ = (q²)_{n₁} (q²)_{n₂} (q²)_{n₃}`. It satisfies
`D (U₁ + V₁) = q⁻² (U₁ + V₁) D + (1 - q²)` and commutes with `U₂ + V₂`, so `D` lowers the columns of
the 3D R in their first index (`dOp_col`). With `R² = 1` this gives the same recursion for `R` and
for its adjoint, and at `a = 0` both are a single term of the closed form.

## Base ring (§7c)

Every commutative ring with a unit `q`; `koy_gamma_eq_phi` divides by q-factorials and needs all
`1 - q^{2n}`, `n ≥ 1`, to be units, as in `ℚ(q)`.

-- Ref: [kuniba-okado2012] eq. (2.20)
-- Ref: [kuniba-okado-yamada2013] Thm 5.
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset MathlibExt.HasseSchmidtAndQDividedPowerRMatrix MulOpposite

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ## Reversal -/

section Reversal

variable {q} {A : Type*} [Ring A] [Algebra K A] {x z y : A}

/-- The anti-automorphism `x ↔ y`. -/
theorem IsTriple.op (h : IsTriple q x z y) :
    IsTriple q (MulOpposite.op y) (MulOpposite.op z) (MulOpposite.op x) where
  xz := by rw [← op_mul, ← op_mul, h.zy, op_smul]
  zy := by rw [← op_mul, ← op_mul, h.xz, op_smul]
  yx := by rw [← op_mul, ← op_mul, h.yx, op_add, op_smul, op_smul]

end Reversal

/-- The reversal `|i, j, k⟩ ↦ |k, j, i⟩`. -/
noncomputable def rev : F3 K →ₗ[K] F3 K := lift fun i j k => ket K k j i

theorem rev_ket (i j k : ℕ) : rev (ket K i j k) = ket K k j i := lift_ket _ _ _ _

theorem rev_rev (v : F3 K) : rev (rev v) = v := by
  suffices h : (rev (K := K)).comp rev = LinearMap.id from LinearMap.congr_fun h v
  exact ext_ket fun i j k => by simp [rev_ket]

theorem rev_apply (v : F3 K) (i j k : ℕ) : rev v (i, j, k) = v (k, j, i) := by
  suffices h : (Finsupp.lapply (i, j, k)).comp rev
      = (Finsupp.lapply (k, j, i) : F3 K →ₗ[K] K) from LinearMap.congr_fun h v
  refine ext_ket fun a b c => ?_
  have e : ((c, b, a) = (i, j, k)) = ((a, b, c) = (k, j, i)) := by
    simp only [Prod.mk.injEq]
    exact propext ⟨fun h => ⟨h.2.2, h.2.1, h.1⟩, fun h => ⟨h.2.2, h.2.1, h.1⟩⟩
  rw [LinearMap.comp_apply, rev_ket, Finsupp.lapply_apply, Finsupp.lapply_apply, ket, ket,
    Finsupp.single_apply, Finsupp.single_apply]
  simp only [e]

theorem rev_col (a b c : ℕ) : rev (col q a b c) = col q c b a := by
  have h := isTriple_gen (K := K) q
  refine mon_injective q ?_
  rw [← transition h]
  have h1 := congrArg MulOpposite.unop (transition h.op a b c)
  have h2 : ∀ v : F3 K, MulOpposite.unop (lift (mon q (MulOpposite.op (gen q 2))
      (MulOpposite.op (gen q 1)) (MulOpposite.op (gen q 0))) v)
      = lift (mon q (gen q 0) (gen q 1) (gen q 2)) (rev v) := by
    intro v
    suffices hs : (MulOpposite.opLinearEquiv K).symm.toLinearMap.comp (lift (mon q
        (MulOpposite.op (gen q 2)) (MulOpposite.op (gen q 1)) (MulOpposite.op (gen q 0))))
        = (lift (mon q (gen q 0) (gen q 1) (gen q 2))).comp rev from LinearMap.congr_fun hs v
    refine ext_ket fun i j k => ?_
    simp only [LinearMap.comp_apply, lift_ket, rev, mon, LinearEquiv.coe_coe,
      MulOpposite.coe_opLinearEquiv_symm, unop_smul, unop_mul, unop_pow, unop_op, mul_assoc]
    congr 2
    ring
  rw [← h2, ← h1]
  simp only [unop_smul, unop_mul, unop_pow, unop_op, unop_sub, mul_assoc]
  congr 2
  ring

/-- `R^{abc}_{ijk} = R^{cba}_{kji}`. -/
theorem entry_reverse (a b c i j k : ℕ) : entry q a b c i j k = entry q c b a k j i := by
  rw [← col_apply, ← col_apply, ← rev_col, rev_apply]

/-! ## Involution -/

/-- The operator `R` on the free module. -/
noncomputable def rOp : F3 K →ₗ[K] F3 K := lift (col q)

@[simp] theorem rOp_ket (a b c : ℕ) : rOp q (ket K a b c) = col q a b c := lift_ket _ _ _ _

theorem rOp_rev (v : F3 K) : rOp q (rev v) = rev (rOp q v) := by
  suffices h : (rOp q).comp rev = rev.comp (rOp q) from LinearMap.congr_fun h v
  exact ext_ket fun a b c => by simp [rev_col, rev_ket]

/-- **`R² = 1`.** -/
theorem rOp_rOp (v : F3 K) : rOp q (rOp q v) = v := by
  suffices h : (rOp q).comp (rOp q) = LinearMap.id from LinearMap.congr_fun h v
  refine ext_ket fun a b c => ?_
  have h := isTriple_gen (K := K) q
  have h2 : ∀ v : F3 K, lift (mon q (gen q 2) (gen q 0 * gen q 2 - pw q 1 • gen q 1) (gen q 0)) v
      = lift (mon q (gen q 0) (gen q 1) (gen q 2)) (rOp q (rev v)) := by
    intro v
    suffices hs : lift (mon q (gen q 2) (gen q 0 * gen q 2 - pw q 1 • gen q 1) (gen q 0))
        = (lift (mon q (gen q 0) (gen q 1) (gen q 2))).comp ((rOp q).comp rev) from
      LinearMap.congr_fun hs v
    refine ext_ket fun i j k => ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, rev, lift_ket, lift_ket, rOp_ket,
      ← transition h, mon]
    congr 2
    ring
  have h1 := transition h.reverse a b c
  rw [h2, h.reverse_reverse] at h1
  have h3 : rOp q (rev (col q a b c)) = ket K c b a := by
    refine mon_injective q ?_
    rw [← h1, lift_ket, mon]
    congr 2
    ring
  rw [rOp_rev] at h3
  have h4 := congrArg rev h3
  rw [rev_rev, rev_ket] at h4
  rw [LinearMap.comp_apply, rOp_ket, h4, LinearMap.id_apply]

/-! ## Transposition -/

/-- The raising operator, right multiplication by `x`. -/
noncomputable def bOp : Module.End K (F3 K) := U₁ q + V₁ q

theorem bOp_ket (i j k : ℕ) : bOp q (ket K i j k) = pw q (k - j - i) • ket K (i + 1) j k
    + (pw q (-j) * br q k) • ket K i (j + 1) (k - 1) := by
  rw [bOp, LinearMap.add_apply, U₁, V₁, lift_ket, lift_ket]

/-- The adjoint of the raising operator. -/
noncomputable def dOp : Module.End K (F3 K) :=
  lift fun i j k => (pw q (k - j - i + 1) * br q i) • ket K (i - 1) j k
    + (pw q (1 - j) * br q j) • ket K i (j - 1) (k + 1)

theorem dOp_ket (i j k : ℕ) : dOp q (ket K i j k)
    = (pw q (k - j - i + 1) * br q i) • ket K (i - 1) j k
      + (pw q (1 - j) * br q j) • ket K i (j - 1) (k + 1) := lift_ket _ _ _ _

theorem br_succ (n : ℕ) : (br q (n + 1) : K) = 1 - pw q 2 * pw q (2 * n) := by
  rw [br, pw_mul]
  congr 2
  push_cast
  ring

theorem col_succ (a b c : ℕ) : col q (a + 1) b c = pw q a • bOp q (col q a b c) := by
  rw [← col_eq, ← col_eq, map_smul, smul_smul, pw_mul, pow_succ', Module.End.mul_apply, tri_succ,
    bOp]
  congr 2
  ring

/-- The operator of left multiplication by `z' = x y - q z`. -/
noncomputable def cOp : Module.End K (F3 K) := U₂ q + V₂ q

theorem cOp_ket (i j k : ℕ) : cOp q (ket K i j k) = pw q (-j - k) • ket K (i + 1) j (k + 1)
    + (-pw q (i + 1 - j)) • ket K i (j + 1) k := by
  rw [cOp, LinearMap.add_apply, U₂, V₂, lift_ket, lift_ket]

/-- Compares two combinations of kets, by cases on the vanishing of the occupation numbers. -/
local macro "ketring" i:ident j:ident k:ident : tactic => `(tactic|
  (rcases $i:ident with _ | $i:ident <;> rcases $j:ident with _ | $j:ident <;>
    rcases $k:ident with _ | $k:ident <;>
    simp only [Nat.add_sub_cancel, bOp_ket, dOp_ket, cOp_ket, br, smul_add, smul_smul, mul_sub,
      sub_mul, mul_one, one_mul, neg_mul, mul_neg, pw_mul] <;>
    push_cast <;> ring_nf <;> (try simp only [pw_zero]) <;> module))

theorem dOp_bOp (v : F3 K) :
    dOp q (bOp q v) = pw q (-2) • bOp q (dOp q v) + br q 1 • v := by
  suffices h : (dOp q).comp (bOp q) = pw q (-2) • (bOp q).comp (dOp q) + br q 1 • LinearMap.id from
    LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply,
    bOp_ket, dOp_ket, map_add, map_smul]
  ketring i j k

theorem dOp_cOp (v : F3 K) : dOp q (cOp q v) = cOp q (dOp q v) := by
  suffices h : (dOp q).comp (cOp q) = (cOp q).comp (dOp q) from LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, cOp_ket, dOp_ket, map_add, map_smul]
  ketring i j k

/-- **`D` lowers the columns of the 3D R in their first index.** -/
theorem dOp_col (a b c : ℕ) :
    dOp q (col q a b c) = (pw q (1 - a) * br q a) • col q (a - 1) b c := by
  induction a with
  | zero =>
    have h : ∀ n : ℕ, dOp q ((cOp q ^ n) (ket K 0 0 c)) = 0 := fun n => by
      induction n with
      | zero => simp [dOp_ket, br_zero]
      | succ n ih => rw [pow_succ', Module.End.mul_apply, dOp_cOp, ih, map_zero]
    rw [← col_eq, pow_zero, Module.End.one_apply, map_smul, ← cOp, h]
    simp [br_zero]
  | succ a ih =>
    have e : (pw q (-2) * (pw q (1 - a) * br q a)) • bOp q (col q (a - 1) b c)
        = (pw q (-2 * a) * br q a) • col q a b c := by
      rcases a with _ | a
      · simp [br_zero]
      · rw [col_succ, smul_smul, Nat.add_sub_cancel]
        congr 1
        rw [← mul_assoc, pw_mul, mul_right_comm, pw_mul]
        congr 2
        push_cast
        ring
    rw [col_succ, map_smul, dOp_bOp, ih, map_smul, smul_smul, e, ← add_smul, smul_smul,
      Nat.add_sub_cancel]
    congr 1
    simp only [br, mul_add, mul_sub, mul_one, pw_mul]
    push_cast
    ring_nf

/-- `(q²)_i (q²)_j (q²)_k`. -/
def poch3 (n : ℕ × ℕ × ℕ) : K := poch q n.1 * poch q n.2.1 * poch q n.2.2

theorem dOp_apply (v : F3 K) (i j k : ℕ) :
    dOp q v (i, j, k + 1) = pw q ((k + 1 : ℕ) - j - i) * br q (i + 1) * v (i + 1, j, k + 1)
      + pw q (-j) * br q (j + 1) * v (i, j + 1, k) := by
  suffices h : (Finsupp.lapply (i, j, k + 1)).comp (dOp q)
      = (pw q ((k + 1 : ℕ) - j - i) * br q (i + 1)) • Finsupp.lapply (i + 1, j, k + 1)
        + (pw q (-j) * br q (j + 1)) • (Finsupp.lapply (i, j + 1, k) : F3 K →ₗ[K] K) from
    LinearMap.congr_fun h v
  refine ext_ket fun a b c => ?_
  rw [LinearMap.comp_apply, dOp_ket]
  simp only [LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, Finsupp.lapply_apply, ket, Finsupp.single_apply, Prod.mk.injEq, smul_eq_mul]
  congr 1
  · rcases a with _ | a
    · simp [br_zero]
    · simp only [Nat.add_sub_cancel, add_left_inj]
      split_ifs with h
      · obtain ⟨rfl, rfl, rfl⟩ := h
        congr 3
        push_cast
        ring
      · simp
  · rcases b with _ | b
    · simp [br_zero]
    · simp only [Nat.add_sub_cancel, add_left_inj]
      split_ifs with h
      · obtain ⟨rfl, rfl, rfl⟩ := h
        congr 3
        push_cast
        ring
      · simp

theorem dOp_apply_zero (v : F3 K) (i j : ℕ) :
    dOp q v (i, j, 0) = pw q ((0 : ℕ) - j - i) * br q (i + 1) * v (i + 1, j, 0) := by
  suffices h : (Finsupp.lapply (i, j, 0)).comp (dOp q)
      = (pw q ((0 : ℕ) - j - i) * br q (i + 1)) • (Finsupp.lapply (i + 1, j, 0) : F3 K →ₗ[K] K) from
    LinearMap.congr_fun h v
  refine ext_ket fun a b c => ?_
  rw [LinearMap.comp_apply, dOp_ket]
  simp only [LinearMap.smul_apply, map_add, map_smul, Finsupp.lapply_apply, ket, Finsupp.single_apply, Prod.mk.injEq, smul_eq_mul]
  rcases a with _ | a
  · simp [br_zero]
  · simp only [Nat.add_sub_cancel, add_left_inj]
    rw [if_neg (by omega : ¬(a + 1 = i ∧ b - 1 = j ∧ c + 1 = 0)), mul_zero, add_zero]
    split_ifs with h
    · obtain ⟨rfl, rfl, rfl⟩ := h
      congr 3
      push_cast
      ring
    · simp

/-- `R` intertwines the raising operator with raising the first index. -/
theorem rOp_bOp (v : F3 K) :
    rOp q (bOp q v) = lift (fun a b c => pw q (-a) • ket K (a + 1) b c) (rOp q v) := by
  have h : ∀ w : F3 K, bOp q (rOp q w)
      = rOp q (lift (fun a b c => pw q (-a) • ket K (a + 1) b c) w) := by
    intro w
    suffices h : (bOp q).comp (rOp q)
        = (rOp q).comp (lift (fun a b c => pw q (-a) • ket K (a + 1) b c)) from
      LinearMap.congr_fun h w
    refine ext_ket fun a b c => ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, lift_ket, map_smul, rOp_ket, rOp_ket, col_succ,
      smul_smul, pw_mul, neg_add_cancel, pw_zero, one_smul]
  have h1 := congrArg (rOp q) (h (rOp q v))
  rwa [rOp_rOp, rOp_rOp] at h1

theorem raise_apply (v : F3 K) (a b c : ℕ) :
    poch q a * lift (fun a b c => pw q (-a) • ket K (a + 1) b c) v (a, b, c)
      = pw q (1 - a) * br q a * poch q (a - 1) * v (a - 1, b, c) := by
  suffices h : (poch q a) • (Finsupp.lapply (a, b, c)).comp
      (lift (fun a b c => pw q (-a) • ket K (a + 1) b c))
      = (pw q (1 - a) * br q a * poch q (a - 1)) • (Finsupp.lapply (a - 1, b, c) : F3 K →ₗ[K] K) from
    LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  rw [LinearMap.smul_apply, LinearMap.comp_apply, lift_ket]
  simp only [LinearMap.smul_apply, map_smul, Finsupp.lapply_apply, ket, Finsupp.single_apply,
    Prod.mk.injEq, smul_eq_mul]
  rcases a with _ | a
  · simp [br_zero]
  · simp only [Nat.add_sub_cancel, add_left_inj]
    split_ifs with h
    · obtain ⟨rfl, rfl, rfl⟩ := h
      have e : pw q (1 - ((i + 1 : ℕ) : ℤ)) = pw q (-i) := by
        congr 1
        push_cast
        ring
      rw [e, poch_succ]
      ring
    · simp

/-- The case `i = 0` of the transposition: both sides are one term of (2.20). -/
theorem col_transpose_zero (a b c j k : ℕ) :
    poch3 q (a, b, c) * col q 0 j k (a, b, c) = poch3 q (0, j, k) * col q a b c (0, j, k) := by
  rw [col_apply, col_apply, entry, entry]
  by_cases h : 0 + j = a + b ∧ j + k = b + c
  · obtain ⟨h1, h2⟩ := h
    obtain rfl : j = a + b := by omega
    obtain rfl : c = k + a := by omega
    rw [if_pos (by omega), if_pos (by omega),
      sum_eq_single_of_mem (b, 0) (by simp) (fun t ht hne => ?_),
      sum_eq_single_of_mem (b, a) (by simp [add_comm]) (fun t ht hne => ?_)]
    · have hb : qBinom (pw q 2) (a + b) b * (poch q b * poch q a) = poch q (a + b) := by
        rw [poch_eq, poch_eq, poch_eq, ← qBinom_mul_qFact_mul_qFact (pw q 2) (Nat.le_add_left b a),
          Nat.add_sub_cancel, pow_add]
        ring
      have e : pw q (((a : ℕ) : ℤ) * (k - b) + (((k + a : ℕ) : ℤ) + 1) * b
          + a * (a - ((k + a : ℕ) : ℤ))) = pw q ((k + 1) * b) := by
        congr 1
        push_cast
        ring
      have h0 : (poch q 0 : K) = 1 := by simp [poch, desc]
      simp only [term, poch3, e, qBinom_self, h0]
      rw [← desc_mul_poch q k a, ← hb]
      simp only [desc, range_zero, prod_empty, Nat.cast_zero, zero_mul, zero_add, add_zero]
      ring
    · have := mem_antidiagonal.1 ht
      rcases (by
        by_contra hc
        push_neg at hc
        exact hne (Prod.ext (by omega) (by omega)) : b < t.1 ∨ a < t.2) with h | h
      · rw [term, qBinom_of_lt _ h, mul_zero, zero_mul]
      · rw [term, qBinom_of_lt _ h, mul_zero, zero_mul, zero_mul]
    · have := mem_antidiagonal.1 ht
      have h : 0 < t.2 := by
        by_contra hc
        exact hne (Prod.ext (by omega) (by omega))
      rw [term, qBinom_of_lt _ h, mul_zero, zero_mul, zero_mul]
  · rw [if_neg h, if_neg (by omega), mul_zero, mul_zero]

theorem col_transpose (i j k a b c : ℕ) :
    poch3 q (a, b, c) * col q i j k (a, b, c) = poch3 q (i, j, k) * col q a b c (i, j, k) := by
  induction i generalizing j k a b c with
  | zero => exact col_transpose_zero q a b c j k
  | succ i ih =>
    have hu := pw_mul_cancel (K := K) q (k - j - i)
    have h1 : pw q (k - j - i) * col q (i + 1) j k (a, b, c)
        + pw q (-j) * br q k * col q i (j + 1) (k - 1) (a, b, c)
        = lift (fun a b c => pw q (-a) • ket K (a + 1) b c) (col q i j k) (a, b, c) := by
      have h := DFunLike.congr_fun (rOp_bOp q (ket K i j k)) (a, b, c)
      rw [bOp_ket] at h
      simpa only [map_add, map_smul, rOp_ket, Finsupp.add_apply, Finsupp.smul_apply,
        smul_eq_mul] using h
    have h2 := raise_apply q (col q i j k) a b c
    have h3 := DFunLike.congr_fun (dOp_col q a b c) (i, j, k)
    rw [Finsupp.smul_apply, smul_eq_mul] at h3
    suffices h : pw q (k - j - i) * (poch3 q (a, b, c) * col q (i + 1) j k (a, b, c))
        = pw q (k - j - i) * (poch3 q (i + 1, j, k) * col q a b c (i + 1, j, k)) by
      linear_combination pw q (-(k - j - i)) * h
        - (poch3 q (a, b, c) * col q (i + 1) j k (a, b, c)
          - poch3 q (i + 1, j, k) * col q a b c (i + 1, j, k)) * hu
    have hA := ih j k (a - 1) b c
    rcases k with _ | k
    · rw [dOp_apply_zero] at h3
      rw [br_zero] at h1
      simp only [poch3, poch_succ] at hA ⊢
      linear_combination poch q a * poch q b * poch q c * h1 + poch q b * poch q c * h2
        + pw q (1 - a) * br q a * hA - poch q i * poch q j * poch q 0 * h3
    · have hB := ih (j + 1) k a b c
      rw [dOp_apply] at h3
      rw [Nat.add_sub_cancel] at h1
      simp only [poch3, poch_succ] at hA hB ⊢
      linear_combination poch q a * poch q b * poch q c * h1 + poch q b * poch q c * h2
        + pw q (1 - a) * br q a * hA - poch q i * poch q j * (br q (k + 1) * poch q k) * h3
        - pw q (-j) * br q (k + 1) * hB

/-- **The transposition of the 3D R.**
`(q²)_a (q²)_b (q²)_c R^{abc}_{ijk} = (q²)_i (q²)_j (q²)_k R^{ijk}_{abc}`. -/
theorem entry_transpose (a b c i j k : ℕ) :
    poch q a * poch q b * poch q c * entry q a b c i j k
      = poch q i * poch q j * poch q k * entry q i j k a b c := by
  rw [← col_apply, ← col_apply]
  exact col_transpose q i j k a b c

/-! ## The change of PBW basis in divided powers -/

/-- The balanced q-factorial `[n]! = q^{-n(n-1)/2} (1 + q² + ⋯) ⋯`. -/
def bfact (n : ℕ) : K := pw q (-tri n) * qFact (pw q 2) n

theorem poch_eq_bfact (n : ℕ) : poch q n = pw q (tri n) * br q 1 ^ n * bfact q n := by
  have h := pw_mul_cancel (K := K) q (tri n)
  have e : br q 1 = 1 - pw q 2 := by rw [br]; norm_num
  rw [poch_eq, bfact, e]
  linear_combination (-(1 - pw q 2) ^ n * qFact (pw q 2) n) * h

section Divided

variable {A : Type*} [Ring A] [Algebra K A]

/-- The divided power `w^n / [n]!`. -/
noncomputable def divPow (w : A) (n : ℕ) : A := Ring.inverse (bfact q n) • w ^ n

/-- The ordered monomial `x^{(i)} z^{(j)} y^{(k)}` in divided powers. -/
noncomputable def dmon (x z y : A) (i j k : ℕ) : A := divPow q x i * divPow q z j * divPow q y k

variable {q} (hq : ∀ n : ℕ, IsUnit (br q (n + 1) : K))
include hq

theorem isUnit_poch (n : ℕ) : IsUnit (poch q n : K) := by
  induction n with
  | zero => simp [poch, desc]
  | succ n ih => rw [poch_succ]; exact (hq n).mul ih

theorem poch_smul_divPow (w : A) (n : ℕ) :
    (poch q n : K) • divPow q w n = (pw q (tri n) * br q 1 ^ n) • w ^ n := by
  have hu : IsUnit (bfact q n : K) := by
    have h := isUnit_poch hq n
    rw [poch_eq_bfact] at h
    exact isUnit_of_mul_isUnit_right h
  rw [divPow, smul_smul, poch_eq_bfact, mul_assoc, Ring.mul_inverse_cancel _ hu, mul_one]

/-- The root vector of `α₁ + α₂` in divided powers is `(1 - q²) z`. -/
theorem poch3_smul_dmon {x z y ez : A} (hz : ez = br q 1 • z) (i j k : ℕ) :
    (poch3 q (i, j, k) : K) • dmon q x ez y i j k
      = (br q 1 ^ (i + 2 * j + k) : K) • mon q x z y i j k := by
  have e : (poch3 q (i, j, k) : K) • dmon q x ez y i j k = ((poch q i : K) • divPow q x i)
      * ((poch q j : K) • divPow q ez j) * ((poch q k : K) • divPow q y k) := by
    simp only [dmon, poch3, smul_mul_assoc, mul_smul_comm, smul_smul]
    congr 1
    ring
  rw [e, poch_smul_divPow hq, poch_smul_divPow hq, poch_smul_divPow hq, hz, smul_pow, mon,
    ← pw_mul, ← pw_mul]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1
  ring

end Divided

/-- A diagonal operator. -/
noncomputable def diag (c : ℕ × ℕ × ℕ → K) : F3 K →ₗ[K] F3 K :=
  lift fun i j k => c (i, j, k) • ket K i j k

theorem diag_apply (c : ℕ × ℕ × ℕ → K) (v : F3 K) (n : ℕ × ℕ × ℕ) : diag c v n = c n * v n := by
  suffices h : (Finsupp.lapply n).comp (diag c) = c n • (Finsupp.lapply n : F3 K →ₗ[K] K) from
    LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  rw [LinearMap.comp_apply, diag, lift_ket, map_smul, LinearMap.smul_apply, Finsupp.lapply_apply,
    ket, Finsupp.single_apply]
  split_ifs with h
  · rw [h]
  · simp

/-- The matrix `Φ^{abc}_{ijk} = R^{abc}_{kji}` of the 3D R composed with the reversal, (2.20). -/
def phi (s t : ℕ × ℕ × ℕ) : K := entry q s.1 s.2.1 s.2.2 t.2.2 t.2.1 t.1

variable {q} in
/-- **The ordered monomials in divided powers are linearly independent.** -/
theorem dmon_injective (hq : ∀ n : ℕ, IsUnit (br q (n + 1) : K)) :
    Function.Injective (lift (dmon q (gen q 0) (gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2))
      (gen q 2)) : F3 K →ₗ[K] Pos q) := by
  have hz : gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2) = br q 1 • gen (K := K) q 1 := by
    rw [(isTriple_gen q).yx]
    abel
  have hP : ∀ n : ℕ × ℕ × ℕ, IsUnit (poch3 q n : K) := fun n =>
    ((isUnit_poch hq _).mul (isUnit_poch hq _)).mul (isUnit_poch hq _)
  have h1 : IsUnit (br q 1 : K) := hq 0
  set c : ℕ × ℕ × ℕ → K := fun n => Ring.inverse (poch3 q n) * br q 1 ^ (n.1 + 2 * n.2.1 + n.2.2)
  have hc : ∀ n, IsUnit (c n) := fun n => (hP n).ringInverse.mul (h1.pow _)
  have e : lift (dmon q (gen q 0) (gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2)) (gen q 2))
      = (lift (mon q (gen q 0) (gen q 1) (gen q 2))).comp (diag c) := by
    refine ext_ket fun i j k => ?_
    rw [LinearMap.comp_apply, diag, lift_ket, lift_ket, map_smul, lift_ket, mul_smul,
      ← poch3_smul_dmon hq hz, smul_smul, Ring.inverse_mul_cancel _ (hP _), one_smul]
  rw [e, LinearMap.coe_comp]
  refine (mon_injective q).comp fun v w h => Finsupp.ext fun n => ?_
  have h' := DFunLike.congr_fun h n
  rw [diag_apply, diag_apply] at h'
  exact (hc n).mul_left_cancel h'

variable {q} in
/-- The change of basis with the denominators cleared. -/
theorem poch3_smul_dmon_reverse (hq : ∀ n : ℕ, IsUnit (br q (n + 1) : K)) (a b c : ℕ) :
    (poch3 q (a, b, c) : K) • dmon q (gen q 2)
        (gen q 0 * gen q 2 - pw q 1 • (gen q 2 * gen q 0)) (gen q 0) a b c
      = lift (dmon q (gen q 0) (gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2)) (gen q 2))
        (diag (poch3 q) (col q c b a)) := by
  have h := isTriple_gen (K := K) q
  have hz : gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2) = br q 1 • gen (K := K) q 1 := by
    rw [h.yx]
    abel
  have hz' : gen q 0 * gen q 2 - pw q 1 • (gen q 2 * gen q 0)
      = br (K := K) q 1 • (gen q 0 * gen q 2 - pw q 1 • gen q 1) := by
    nth_rw 1 [h.reverse.yx]
    abel
  have h1 : mon q (gen q 2) (gen q 0 * gen q 2 - pw q 1 • gen q 1) (gen q 0) a b c
      = lift (mon q (gen q 0) (gen q 1) (gen q 2)) (col q c b a) := by
    rw [← transition h, mon]
    congr 2
    ring
  rw [poch3_smul_dmon hq hz', h1]
  simp only [lift, diag, Finsupp.linearCombination_apply, Finsupp.sum, smul_sum, map_sum, map_smul]
  refine sum_congr rfl fun n hn => ?_
  have hn' := Finsupp.mem_support_iff.1 hn
  have hw : n.1 + n.2.1 = c + b ∧ n.2.1 + n.2.2 = b + a := by
    by_contra hne
    refine hn' ?_
    rw [show n = (n.1, n.2.1, n.2.2) from rfl, col_apply, entry, if_neg (by omega)]
  have h2 := poch3_smul_dmon hq (x := gen q 0) (y := gen q 2) hz n.1 n.2.1 n.2.2
  have h3 : lift (dmon q (gen q 0) (gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2)) (gen q 2))
      (ket K n.1 n.2.1 n.2.2) = _ := lift_ket _ _ _ _
  rw [lift, Finsupp.linearCombination_apply, Finsupp.sum] at h3
  rw [show a + 2 * b + c = n.1 + 2 * n.2.1 + n.2.2 by omega, smul_comm, ← h2, ← smul_sum,
    ← smul_sum, h3]

variable {q} in
theorem poch3_mul_phi (a b c i j k : ℕ) :
    (poch3 q (a, b, c) : K) * phi q (a, b, c) (i, j, k)
      = diag (poch3 q) (col q c b a) (i, j, k) := by
  have h := entry_transpose (K := K) q i j k c b a
  rw [diag_apply, col_apply]
  simp only [phi, poch3]
  rw [entry_reverse q a b c k j i]
  linear_combination -h

variable {q} in
/-- **Kuniba–Okado–Yamada, Theorem 5, in type `A₂`: `γ = Φ`.** Let `x, y` be the generators of the
positive part of quantum `sl₃` (`y = e₁`, `x = e₂`). The two PBW bases of divided powers are
`x^{(i)} (y x - q x y)^{(j)} y^{(k)}` and `y^{(a)} (x y - q y x)^{(b)} x^{(c)}`. If `γ` is the matrix
of the change of basis, the second expressed in the first, then `γ^{abc}_{ijk} = R^{abc}_{kji}`, the
matrix (2.20) of `Φ`. There is such a `γ` by `exists_gamma`.

Cited result: arxiv-1302.6298v3#theorem:5 -/
theorem koy_gamma_eq_phi (hq : ∀ n : ℕ, IsUnit (br q (n + 1) : K)) (γ : ℕ × ℕ × ℕ → F3 K)
    (hγ : ∀ a b c, dmon q (gen q 2) (gen q 0 * gen q 2 - pw q 1 • (gen q 2 * gen q 0)) (gen q 0)
        a b c
      = lift (dmon q (gen q 0) (gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2)) (gen q 2))
        (γ (a, b, c))) :
    KunibaOkado.KOYGammaEqPhi (fun s t => γ s t) (phi q) id := by
  rintro ⟨a, b, c⟩ ⟨i, j, k⟩
  have key : poch3 q (a, b, c) • γ (a, b, c) = diag (poch3 q) (col q c b a) := by
    refine dmon_injective hq ?_
    rw [map_smul, ← hγ, poch3_smul_dmon_reverse hq]
  have hP : IsUnit (poch3 q (a, b, c) : K) :=
    ((isUnit_poch hq _).mul (isUnit_poch hq _)).mul (isUnit_poch hq _)
  refine hP.mul_left_cancel ?_
  rw [id, poch3_mul_phi, ← key, Finsupp.smul_apply, smul_eq_mul]

variable {q} in
/-- The matrix `γ` of the change of basis exists, with finite rows. -/
theorem exists_gamma (hq : ∀ n : ℕ, IsUnit (br q (n + 1) : K)) :
    ∃ γ : ℕ × ℕ × ℕ → F3 K, ∀ a b c,
      dmon q (gen q 2) (gen q 0 * gen q 2 - pw q 1 • (gen q 2 * gen q 0)) (gen q 0) a b c
        = lift (dmon q (gen q 0) (gen q 2 * gen q 0 - pw q 1 • (gen q 0 * gen q 2)) (gen q 2))
          (γ (a, b, c)) := by
  refine ⟨fun s => Ring.inverse (poch3 q s) • diag (poch3 q) (col q s.2.2 s.2.1 s.1),
    fun a b c => ?_⟩
  have hP : IsUnit (poch3 q (a, b, c) : K) :=
    ((isUnit_poch hq _).mul (isUnit_poch hq _)).mul (isUnit_poch hq _)
  rw [map_smul, ← poch3_smul_dmon_reverse hq, smul_smul, Ring.inverse_mul_cancel _ hP, one_smul]

end MathlibExt.Tetrahedron.QuantumR
