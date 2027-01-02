import MathlibExt.Sl2LieClebschGordan
import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.MvPolynomial.Homogeneous

/-!
# The symmetric powers of the spin-one representation

`R` is a commutative `ℚ`-algebra and `P = R[X₀, X₁, X₂]`, on which `sl₂` acts by derivations, with `X₀, X₁, X₂` of
weight `2, 0, −2`. So the forms of
degree `d` are the symmetric power `Sym^d(V(2))`. `Q = X₁² − 4 X₀ X₂` is invariant.

* `decomposition`: `(y_k) ↦ Σ_k Q^k φ_{d−2k}(y_k)` is an isomorphism of `⊕_{k ≤ d/2} V(2(d − 2k))` with the forms of
  degree `d`, where `φ_n` sends the
  highest-weight vector of `V(2n)` to `X₀^n`. Each summand is a map of `sl₂`-modules.

The substitution `X₀ = u²`, `X₁ = 2uv`, `X₂ = v²` kills `Q` and sends `φ_n(v_i)` to a unit multiple of `u^{2n−i} v^i`.
So `φ_n` is injective modulo
`Q`, and modulo `Q` it reaches every monomial, since `X₁² ≡ 4 X₀ X₂`.
-/

set_option autoImplicit false

open MvPolynomial Sl2Mod

namespace MathlibExt.SL2SymPowerSpinOne

variable {R : Type*} [CommRing R]

/-- The raising operator. -/
noncomputable def dE : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R) := mkDerivation R ![0, 2 * X 0, X 1]
/-- The lowering operator. -/
noncomputable def dF : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R) := mkDerivation R ![X 1, 2 * X 2, 0]
/-- The weight operator. -/
noncomputable def dH : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R) := mkDerivation R ![2 * X 0, 0, -(2 * X 2)]

theorem brk : ⁅(dE : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)),
    dF⁆ = (dH : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)) ∧
    ⁅(dH : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)),
        dE⁆ = (2 : R) • (dE : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)) ∧
    ⁅(dH : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)),
        dF⁆ = (-2 : R) • (dF : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)) := by
  have two : ∀ D : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R), D 2 = 0 := fun D => by
    have := D.map_natCast 2; simpa using this
  have c2 : (C (2 : R) : MvPolynomial (Fin 3) R) = 2 := map_ofNat C 2
  refine ⟨?_, ?_, ?_⟩ <;> refine derivation_ext fun i => ?_ <;> rw [Derivation.commutator_apply] <;> fin_cases i <;>
    simp [dE, dF, dH, mkDerivation_X, two, c2, MvPolynomial.smul_eq_C_mul] <;> ring

/-- **`sl₂` on the polynomials in `X₀, X₁, X₂`.** -/
noncomputable def rep : Rep R (MvPolynomial (Fin 3) R) :=
  Rep.ofApply dE.toLinearMap dF.toLinearMap dH.toLinearMap
    (fun x => (Derivation.commutator_apply x).symm.trans (DFunLike.congr_fun brk.1 x))
    (fun x => (Derivation.commutator_apply x).symm.trans (DFunLike.congr_fun brk.2.1 x))
    (fun x => (Derivation.commutator_apply x).symm.trans ((DFunLike.congr_fun brk.2.2 x).trans (neg_smul (2 : R) (dF x))))

theorem rep_f (x : MvPolynomial (Fin 3) R) : rep.f x = dF x := rfl

/-- The invariant quadratic form. -/
noncomputable def Q : MvPolynomial (Fin 3) R := X 1 ^ 2 - 4 * X 0 * X 2

theorem dE_Q : dE (Q : MvPolynomial (Fin 3) R) = 0 ∧ dF (Q : MvPolynomial (Fin 3) R) = 0 ∧ dH (Q : MvPolynomial (Fin 3) R) = 0 := by
  have four : ∀ D : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R), D 4 = 0 := fun D => by
    have := D.map_natCast 4; simpa using this
  refine ⟨?_, ?_, ?_⟩ <;> simp [Q, dE, dF, dH, mkDerivation_X, four, Derivation.leibniz, Derivation.leibniz_pow] <;> ring

/-- A monomial. -/
noncomputable def mon (a b c : ℕ) : MvPolynomial (Fin 3) R := X 0 ^ a * X 1 ^ b * X 2 ^ c

theorem dF_mon (a b c : ℕ) : dF (mon a b c : MvPolynomial (Fin 3) R) =
    (a : R) • mon (a - 1) (b + 1) c + (2 * b : R) • mon a (b - 1) (c + 1) := by
  have h : ∀ (r : R) (x : MvPolynomial (Fin 3) R), r • x = C r * x := fun r x => MvPolynomial.smul_eq_C_mul x r
  simp only [mon, dF, Derivation.leibniz, Derivation.leibniz_pow, mkDerivation_X, smul_eq_mul, nsmul_eq_mul, h, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, map_mul, map_natCast, map_ofNat]
  ring

/-- The monomials of degree `n` and weight `2n − 2i`. -/
noncomputable def wt (n i : ℕ) : Submodule R (MvPolynomial (Fin 3) R) := Submodule.span R {x | ∃ a b c, a + b + c = n ∧ b + 2 * c = i ∧ x = mon a b c}

theorem dF_wt {n i : ℕ} {x : MvPolynomial (Fin 3) R} (hx : x ∈ wt n i) : dF x ∈ wt n (i + 1) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨a, b, c, h1, h2, rfl⟩ := hx
    rw [dF_mon]
    refine Submodule.add_mem _ ?_ ?_
    · rcases a with _ | a
      · simp
      · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, b + 1, c, by omega, by omega, by simp⟩)
    · rcases b with _ | b
      · simp
      · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, b, c + 1, by omega, by omega, by simp⟩)
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [Derivation.map_smul]; exact Submodule.smul_mem _ _ hx

theorem pow_wt (n i : ℕ) : (rep.f ^ i) (X 0 ^ n : MvPolynomial (Fin 3) R) ∈ wt n i := by
  induction i with
  | zero => exact Submodule.subset_span ⟨n, 0, 0, by omega, by omega, by simp [mon]⟩
  | succ i ih => rw [pow_succ', Module.End.mul_apply]; exact dF_wt ih

theorem pow_eq_zero {n i : ℕ} (h : 2 * n < i) : (rep.f ^ i) (X 0 ^ n : MvPolynomial (Fin 3) R) = 0 := by
  have h1 := pow_wt (R := R) n i
  have : (wt n i : Submodule R (MvPolynomial (Fin 3) R)) = ⊥ := by
    rw [wt, Submodule.span_eq_bot]
    rintro _ ⟨a, b, c, h2, h3, -⟩
    omega
  rw [this] at h1; exact h1

/-- The multiples of `Q` of degree `n`. -/
noncomputable def mulQ (n : ℕ) : Submodule R (MvPolynomial (Fin 3) R) := Submodule.span R {x | ∃ a b c, a + b + c + 2 = n ∧ x = Q * mon a b c}

/-- Modulo `Q` there is one monomial for each weight. -/
theorem reduce (b : ℕ) : ∀ a c : ℕ, ∃ r : R, (mon a b c : MvPolynomial (Fin 3) R) - r • mon (a + b / 2) (b % 2)
    (c + b / 2) ∈ mulQ (a + b + c) := by
  induction b using Nat.strong_induction_on with
  | _ b ih =>
    intro a c
    rcases lt_or_ge b 2 with hb | hb
    · refine ⟨1, ?_⟩
      rw [Nat.div_eq_of_lt hb, Nat.mod_eq_of_lt hb, add_zero, add_zero, one_smul, sub_self]
      exact Submodule.zero_mem _
    · obtain ⟨k, rfl⟩ : ∃ k, b = k + 2 := ⟨b - 2, by omega⟩
      obtain ⟨r, hr⟩ := ih k (by omega) (a + 1) (c + 1)
      refine ⟨4 * r, ?_⟩
      have e1 : (k + 2) / 2 = k / 2 + 1 := by omega
      have e2 : (k + 2) % 2 = k % 2 := by omega
      rw [e1, e2, show a + (k / 2 + 1) = a + 1 + k / 2 by omega, show c + (k / 2 + 1) = c + 1 + k / 2 by omega, mul_smul]
      have e : (mon a (k + 2) c : MvPolynomial (Fin 3) R) = Q * mon a k c + (4 : R) • mon (a + 1) k (c + 1) := by
        rw [MvPolynomial.smul_eq_C_mul, map_ofNat]; simp only [mon, Q]; ring
      rw [e, add_sub_assoc, ← smul_sub]
      refine Submodule.add_mem _ (Submodule.subset_span ⟨a, k, c, by omega, rfl⟩) (Submodule.smul_mem _ _ ?_)
      rw [show a + (k + 2) + c = a + 1 + k + (c + 1) by omega]
      exact hr

/-- The normal monomial of degree `n` and weight `2n − 2i`. -/
noncomputable def nor (n i : ℕ) : MvPolynomial (Fin 3) R := mon (n - i / 2 - i % 2) (i % 2) (i / 2)

theorem wt_reduce {n i : ℕ} {x : MvPolynomial (Fin 3) R} (hx : x ∈ wt n i) : ∃ r : R, x - r • nor n i ∈ mulQ n := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨a, b, c, h1, h2, rfl⟩ := hx
    obtain ⟨r, hr⟩ := reduce (R := R) b a c
    refine ⟨r, ?_⟩
    rw [h1] at hr
    rwa [nor, show n - i / 2 - i % 2 = a + b / 2 by omega, show i % 2 = b % 2 by omega, show i / 2 = c + b / 2 by omega]
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨r, hr⟩ := hx; obtain ⟨s, hs⟩ := hy
    refine ⟨r + s, ?_⟩
    rw [add_smul, add_sub_add_comm]; exact Submodule.add_mem _ hr hs
  | smul c x _ hx =>
    obtain ⟨r, hr⟩ := hx
    refine ⟨c * r, ?_⟩
    rw [mul_smul, ← smul_sub]; exact Submodule.smul_mem _ _ hr

/-! ### The substitution `X₀ = u²`, `X₁ = 2uv`, `X₂ = v²` -/

/-- The substitution. -/
noncomputable def pr : MvPolynomial (Fin 3) R →ₐ[R] MvPolynomial (Fin 2) R := aeval ![X 0 ^ 2, 2 * X 0 * X 1, X 1 ^ 2]

/-- Lowering on binary forms. -/
noncomputable def lo : Derivation R (MvPolynomial (Fin 2) R) (MvPolynomial (Fin 2) R) := mkDerivation R ![X 1, 0]

theorem pr_Q : pr (Q : MvPolynomial (Fin 3) R) = 0 := by
  simp [pr, Q]; ring

theorem pr_mulQ {n : ℕ} {x : MvPolynomial (Fin 3) R} (hx : x ∈ mulQ n) : pr x = 0 := by
  induction hx using Submodule.span_induction with
  | mem x hx => obtain ⟨a, b, c, -, rfl⟩ := hx; rw [map_mul, pr_Q, zero_mul]
  | zero => exact map_zero _
  | add x y _ _ hx hy => rw [map_add, hx, hy, add_zero]
  | smul c x _ hx => rw [map_smul, hx, smul_zero]

theorem pr_dF (x : MvPolynomial (Fin 3) R) : pr (dF x) = lo (pr x) := by
  have two : ∀ D : Derivation R (MvPolynomial (Fin 2) R) (MvPolynomial (Fin 2) R), D 2 = 0 := fun D => by
    have := D.map_natCast 2; simpa using this
  induction x using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => rw [map_add, map_add, map_add, map_add, hp, hq]
  | mul_X p i hp =>
    rw [Derivation.leibniz, map_add, map_mul pr p, Derivation.leibniz, smul_eq_mul, smul_eq_mul, map_mul, map_mul, hp]
    congr 1
    congr 1
    fin_cases i <;> simp [pr, dF, lo, mkDerivation_X, two, Derivation.leibniz, Derivation.leibniz_pow] <;> ring

theorem lo_pow (N i : ℕ) : (lo.toLinearMap ^ i)
    (X 0 ^ N : MvPolynomial (Fin 2) R) = (N.descFactorial i : R) • (X 0 ^ (N - i) * X 1 ^ i) := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul]
    change _ • lo (X 0 ^ (N - i) * X 1 ^ i) = _
    simp only [lo, Derivation.leibniz, Derivation.leibniz_pow, mkDerivation_X, smul_eq_mul, nsmul_eq_mul, Matrix.cons_val_zero,
      Matrix.cons_val_one, Nat.descFactorial_succ, MvPolynomial.smul_eq_C_mul, map_mul, map_natCast, Nat.cast_mul, Nat.sub_sub]
    ring

theorem pr_pow (n i : ℕ) : pr ((rep.f ^ i) (X 0 ^ n : MvPolynomial (Fin 3) R)) =
    ((2 * n).descFactorial i : R) • (X 0 ^ (2 * n - i) * X 1 ^ i) := by
  have h : ∀ x : MvPolynomial (Fin 3) R, pr ((rep.f ^ i) x) = (lo.toLinearMap ^ i) (pr x) := fun x => by
    induction i with
    | zero => rfl
    | succ i ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, rep_f, pr_dF, ih]; rfl
  rw [h, ← lo_pow]
  congr 1
  simp [pr, ← pow_mul]

theorem pr_nor {n i : ℕ} (h : i ≤ 2 * n) :
    pr (nor n i : MvPolynomial (Fin 3) R) = ((2 ^ (i % 2) : ℕ) : R) • (X 0 ^ (2 * n - i) * X 1 ^ i) := by
  have e1 : 2 * n - i = 2 * (n - i / 2 - i % 2) + i % 2 := by omega
  have e2 : i = i % 2 + 2 * (i / 2) := by omega
  rw [e1]
  conv_rhs => rw [show (X 1 ^ i : MvPolynomial (Fin 2) R) = X 1 ^ (i % 2 + 2 * (i / 2)) by rw [← e2]]
  rw [MvPolynomial.smul_eq_C_mul, map_natCast]
  simp [pr, nor, mon, pow_add, pow_mul, mul_pow]; ring

theorem binary_inj {a b : ℕ} {r s : R} (h : r • (X 0 ^ a * X 1 ^ b : MvPolynomial (Fin 2) R) = s • (X 0 ^ a * X 1 ^ b)) : r = s := by
  have e : (X 0 ^ a * X 1 ^ b : MvPolynomial (Fin 2) R) = monomial (Finsupp.single 0 a + Finsupp.single 1 b) 1 := by
    rw [X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, one_mul]
  have := congrArg (fun p : MvPolynomial (Fin 2) R => p.coeff (Finsupp.single 0 a + Finsupp.single 1 b)) h
  rw [e, coeff_smul, coeff_smul, coeff_monomial, if_pos rfl] at this
  simpa using this

/-! ### The decomposition -/

/-- `Q` is not a zero divisor: compare the terms with the highest power of `X₁`. -/
theorem Q_regular {p : MvPolynomial (Fin 3) R} (h : Q * p = 0) : p = 0 := by
  by_contra hp
  obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image p.support (fun m => m 1) (MvPolynomial.support_nonempty.2 hp)
  have h1 := congrArg (fun p => AddMonoidAlgebra.coeff p (m + Finsupp.single 1 2)) h
  have e : (Q : MvPolynomial (Fin 3) R) * p =
      p * monomial (Finsupp.single 1 2) 1 - (4 : R) • (p * monomial (Finsupp.single 0 1 + Finsupp.single 2 1) 1) := by
    have e1 : (monomial (Finsupp.single 1 2) 1 : MvPolynomial (Fin 3) R) = X 1 ^ 2 := by rw [X_pow_eq_monomial]
    have e2 : (monomial (Finsupp.single 0 1 + Finsupp.single 2 1) 1 : MvPolynomial (Fin 3) R) = X 0 * X 2 := by
      rw [X, X, monomial_mul, one_mul]
    rw [e1, e2, MvPolynomial.smul_eq_C_mul, map_ofNat, Q]; ring
  rw [e, AddMonoidAlgebra.coeff_sub, Finsupp.coe_sub, Pi.sub_apply, coeff_mul_monomial, mul_one, coeff_smul, coeff_mul_monomial', AddMonoidAlgebra.coeff_zero, Finsupp.coe_zero, Pi.zero_apply] at h1
  refine MvPolynomial.mem_support_iff.1 hm ?_
  split_ifs at h1 with h2
  · have h3 : p.coeff (m + Finsupp.single 1 2 - (Finsupp.single 0 1 + Finsupp.single 2 1)) = 0 := by
      by_contra h4
      have := hmax _ (MvPolynomial.mem_support_iff.2 h4)
      simp at this
    rw [h3] at h1
    simpa using h1
  · simpa using h1

theorem mon_hom (a b c : ℕ) : (mon a b c : MvPolynomial (Fin 3) R).IsHomogeneous (a + b + c) := by
  have := (((isHomogeneous_X R (0 : Fin 3)).pow a).mul ((isHomogeneous_X R (1 : Fin 3)).pow b)).mul
    ((isHomogeneous_X R (2 : Fin 3)).pow c)
  simpa [mon] using this

theorem hom_induction {n : ℕ} {S : Submodule R (MvPolynomial (Fin 3) R)} (hS : ∀ a b c, a + b + c = n → mon a b c ∈ S) :
    homogeneousSubmodule (Fin 3) R n ≤ S := by
  intro p hp
  rw [mem_homogeneousSubmodule] at hp
  rw [p.as_sum]
  refine Submodule.sum_mem _ fun m hm => ?_
  have hd := hp (MvPolynomial.mem_support_iff.1 hm)
  rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (by simp), Fin.sum_univ_three] at hd
  simp only [Pi.one_apply, smul_eq_mul, mul_one] at hd
  have e : monomial m (p.coeff m) = p.coeff m • mon (m 0) (m 1) (m 2) := by
    have em : Finsupp.single 0 (m 0) + Finsupp.single 1 (m 1) + Finsupp.single 2 (m 2) = m := by
      refine Finsupp.ext fun i => ?_
      fin_cases i <;> simp
    rw [mon, X_pow_eq_monomial, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, monomial_mul, smul_monomial, em]
    simp
  rw [e]
  exact S.smul_mem _ (hS _ _ _ hd)

theorem mulQ_exists {n : ℕ} {x : MvPolynomial (Fin 3) R} (hx : x ∈ mulQ n) :
    (n < 2 → x = 0) ∧ ∀ m, n = m + 2 → ∃ p ∈ homogeneousSubmodule (Fin 3) R m, x = Q * p := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨a, b, c, h, rfl⟩ := hx
    exact ⟨fun h' => by omega, fun m hm => ⟨_, by rw [mem_homogeneousSubmodule, show m = a + b + c by omega]; exact mon_hom a b c, rfl⟩⟩
  | zero => exact ⟨fun _ => rfl, fun m _ => ⟨0, Submodule.zero_mem _, (mul_zero _).symm⟩⟩
  | add x y _ _ hx hy =>
    refine ⟨fun h => by rw [hx.1 h, hy.1 h, add_zero], fun m hm => ?_⟩
    obtain ⟨p, hp, rfl⟩ := hx.2 m hm; obtain ⟨r, hr, rfl⟩ := hy.2 m hm
    exact ⟨p + r, Submodule.add_mem _ hp hr, (mul_add _ _ _).symm⟩
  | smul c x _ hx =>
    refine ⟨fun h => by rw [hx.1 h, smul_zero], fun m hm => ?_⟩
    obtain ⟨p, hp, rfl⟩ := hx.2 m hm
    exact ⟨c • p, Submodule.smul_mem _ _ hp, (mul_smul_comm _ _ _).symm⟩

variable [Algebra ℚ R]

theorem isUnit_nat {k : ℕ} (hk : 0 < k) : IsUnit (k : R) := by
  have := (IsUnit.mk0 (k : ℚ) (by exact_mod_cast hk.ne')).map (algebraMap ℚ R)
  simpa using this

/-- `V(2n) → Sym^n(V(2))`, generated by `X₀^n`. -/
noncomputable def phi (n : ℕ) : (Fin (2 * n + 1) → R) →ₗ[R] MvPolynomial (Fin 3) R := rep.hwMap (X 0 ^ n) (2 * n)

theorem phi_intertwines (n : ℕ) : Intertwines (V (2 * n)) rep (phi (R := R) n) := by
  refine rep.hwMap_intertwines ?_ ?_ (pow_eq_zero (by omega)) fun k hk _ => isUnit_nat hk
  · change dE (X 0 ^ n : MvPolynomial (Fin 3) R) = 0
    simp [dE, Derivation.leibniz_pow, mkDerivation_X]
  · change dH (X 0 ^ n : MvPolynomial (Fin 3) R) = _
    rw [dH, Derivation.leibniz_pow, mkDerivation_X, MvPolynomial.smul_eq_C_mul, map_natCast]
    rcases n with _ | n
    · simp
    · simp [pow_succ]; ring

omit [Algebra ℚ R] in
theorem phi_apply (n : ℕ) (y : Fin (2 * n + 1) → R) :
    phi n y = ∑ i : Fin (2 * n + 1), (y i * Ring.inverse (i.val.factorial : R)) • (rep.f ^ i.val) (X 0 ^ n) := by
  simp [phi, Rep.hwMap, Fintype.linearCombination_apply, mul_smul]

omit [Algebra ℚ R] in
theorem wt_hom (n i : ℕ) : (wt n i : Submodule R (MvPolynomial (Fin 3) R)) ≤ homogeneousSubmodule (Fin 3) R n :=
  Submodule.span_le.2 fun _ ⟨a, b, c, h1, _, h⟩ => by rw [h, ← h1]; exact mon_hom a b c

theorem phi_hom (n : ℕ) (y : Fin (2 * n + 1) → R) : phi n y ∈ homogeneousSubmodule (Fin 3) R n := by
  rw [phi_apply]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (wt_hom _ _ (pow_wt n i))

theorem desc_unit {n i : ℕ} (h : i ≤ 2 * n) : IsUnit ((2 * n).descFactorial i : R) :=
  isUnit_nat (Nat.pos_of_ne_zero fun e => by rw [Nat.descFactorial_eq_zero_iff_lt] at e; omega)

/-- `phi n` is injective modulo `Q`. -/
theorem phi_inj {n : ℕ} {y : Fin (2 * n + 1) → R} (h : pr (phi n y) = 0) : y = 0 := by
  rw [phi_apply, map_sum] at h
  funext i
  have h1 := congrArg (fun p => AddMonoidAlgebra.coeff p (Finsupp.single 0 (2 * n - i.val) + Finsupp.single 1 i.val)) h
  rw [coeff_sum, Finset.sum_eq_single i (fun j _ hj => ?_) (by simp)] at h1
  · rw [map_smul, pr_pow, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, one_mul, coeff_smul, coeff_smul, coeff_monomial, if_pos rfl,
      AddMonoidAlgebra.coeff_zero, Finsupp.coe_zero, Pi.zero_apply, smul_eq_mul, smul_eq_mul, mul_one, mul_assoc] at h1
    exact (((isUnit_nat (Nat.factorial_pos _)).ringInverse).mul (desc_unit (Nat.lt_succ_iff.1 i.2))).mul_left_eq_zero.1 h1
  · rw [map_smul, pr_pow, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, one_mul, coeff_smul, coeff_smul, coeff_monomial, if_neg,
      smul_zero,
      smul_zero]
    intro e
    have := DFunLike.congr_fun e 1
    simp at this
    exact hj (Fin.ext this)

/-- `phi n` is onto modulo `Q`. -/
theorem phi_surj {n : ℕ} {x : MvPolynomial (Fin 3) R} (hx : x ∈ homogeneousSubmodule (Fin 3) R n) :
    x ∈ LinearMap.range (phi (R := R) n) ⊔ mulQ n := by
  refine hom_induction (fun a b c h => ?_) hx
  have hi : b + 2 * c ≤ 2 * n := by omega
  obtain ⟨r, hr⟩ := wt_reduce (Submodule.subset_span ⟨a, b, c, h, rfl, rfl⟩ : (mon a b c : MvPolynomial (Fin 3) R) ∈ wt n (b + 2 * c))
  obtain ⟨s, hs⟩ := wt_reduce (pow_wt (R := R) n (b + 2 * c))
  have h1 := pr_mulQ hs
  rw [map_sub, map_smul, pr_pow, pr_nor hi, smul_smul, sub_eq_zero] at h1
  have hu : IsUnit s := isUnit_of_mul_isUnit_left (by rw [← binary_inj h1]; exact desc_unit hi)
  have h2 : (nor n (b + 2 * c) : MvPolynomial (Fin 3) R) ∈ LinearMap.range (phi (R := R) n) ⊔ mulQ n := by
    obtain ⟨u, rfl⟩ := hu
    have e : (nor n (b + 2 * c) : MvPolynomial (Fin 3) R) = (↑u⁻¹ : R) • (rep.f ^ (b + 2 * c)) (X 0 ^ n) -
        (↑u⁻¹ : R) • ((rep.f ^ (b + 2 * c)) (X 0 ^ n) - (u : R) • nor n (b + 2 * c)) := by
      rw [smul_sub, smul_smul, Units.inv_mul, one_smul, sub_sub_cancel]
    rw [e]
    refine Submodule.sub_mem _ (Submodule.smul_mem _ _ (Submodule.mem_sup_left ?_)) (Submodule.smul_mem _ _ (Submodule.mem_sup_right hs))
    refine ⟨Pi.single ⟨b + 2 * c, by omega⟩ ((b + 2 * c).factorial : R), ?_⟩
    rw [phi_apply, Finset.sum_eq_single ⟨b + 2 * c, by omega⟩ (fun j _ hj => by rw [Pi.single_eq_of_ne hj]; simp) (by simp),
        Pi.single_eq_same,
      Ring.mul_inverse_cancel _ (isUnit_nat (Nat.factorial_pos _)), one_smul]
  have e : (mon a b c : MvPolynomial (Fin 3) R) = (mon a b c - r • nor n (b + 2 * c)) + r • nor n (b + 2 * c) := (sub_add_cancel _ _).symm
  rw [e]
  exact Submodule.add_mem _ (Submodule.mem_sup_right hr) (Submodule.smul_mem _ _ h2)

theorem exists_sum (d : ℕ) : ∀ p ∈ homogeneousSubmodule (Fin 3) R d, ∃ y : ∀ n : ℕ, Fin (2 * n + 1) → R,
    p = ∑ k ∈ Finset.range (d / 2 + 1), Q ^ k * phi (d - 2 * k) (y (d - 2 * k)) := by
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    intro p hp
    obtain ⟨_, ⟨v, rfl⟩, x, hx, rfl⟩ := Submodule.mem_sup.1 (phi_surj hp)
    rcases lt_or_ge d 2 with hd | hd
    · refine ⟨Function.update 0 d v, ?_⟩
      rw [(mulQ_exists hx).1 hd, add_zero, Nat.div_eq_of_lt hd]
      simp
    · obtain ⟨m, rfl⟩ : ∃ m, d = m + 2 := ⟨d - 2, by omega⟩
      obtain ⟨p', hp', rfl⟩ := (mulQ_exists hx).2 m rfl
      obtain ⟨y, rfl⟩ := ih m (by omega) p' hp'
      refine ⟨Function.update y (m + 2) v, ?_⟩
      rw [show (m + 2) / 2 + 1 = (m / 2 + 1) + 1 by omega, Finset.mul_sum, Finset.sum_range_succ' _ (m / 2 + 1), add_comm]
      congr 1
      · refine Finset.sum_congr rfl fun k _ => ?_
        rw [show m + 2 - 2 * (k + 1) = m - 2 * k by omega, Function.update_of_ne (by omega), pow_succ]; ring
      · simp

/-- **`Sym^d(V(2)) = V(2d) ⊕ V(2d − 4) ⊕ ⋯`.** The map `(y_k) ↦ Σ_k Q^k φ_{d−2k}(y_k)` is injective, its image is the space of forms of
degree `d`, and each of its components is a map of `sl₂`-modules. -/
theorem decomposition (d : ℕ) :
    ∃ E : (∀ k : Fin (d / 2 + 1), Fin (2 * (d - 2 * k.val) + 1) → R) →ₗ[R] MvPolynomial (Fin 3) R,
      (∀ y, E y = ∑ k : Fin (d / 2 + 1), Q ^ k.val * phi (d - 2 * k.val) (y k)) ∧ Function.Injective E ∧
      LinearMap.range E = homogeneousSubmodule (Fin 3) R d ∧
      ∀ k : Fin (d / 2 + 1), Intertwines (V (2 * (d - 2 * k.val))) rep (LinearMap.mulLeft R (Q ^ k.val) ∘ₗ phi (d - 2 * k.val)) := by
  let E : (∀ k : Fin (d / 2 + 1), Fin (2 * (d - 2 * k.val) + 1) → R) →ₗ[R] MvPolynomial (Fin 3) R :=
    ∑ k : Fin (d / 2 + 1), (LinearMap.mulLeft R (Q ^ k.val) ∘ₗ phi (d - 2 * k.val)) ∘ₗ LinearMap.proj k
  have hE : ∀ y, E y = ∑ k : Fin (d / 2 + 1), Q ^ k.val * phi (d - 2 * k.val) (y k) := fun y => by simp [E, LinearMap.sum_apply]
  have reg : ∀ (k : ℕ) (p : MvPolynomial (Fin 3) R), Q ^ k * p = 0 → p = 0 := fun k => by
    induction k with
    | zero => intro p h; rwa [pow_zero, one_mul] at h
    | succ k ih => intro p h; rw [pow_succ, mul_assoc] at h; exact Q_regular (ih _ h)
  refine ⟨E, hE, ?_, le_antisymm ?_ ?_, fun k => ?_⟩
  · refine (injective_iff_map_eq_zero E).2 fun y hy => ?_
    rw [hE] at hy
    have key : ∀ (n : ℕ) (hn : n < d / 2 + 1), y ⟨n, hn⟩ = 0 := fun n => by
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        intro hn
        have h1 : (Q ^ (n + 1) : MvPolynomial (Fin 3) R) ∣ ∑ k ∈ Finset.univ.erase ⟨n, hn⟩, Q ^ k.val * phi (d - 2 * k.val) (y k) := by
          refine Finset.dvd_sum fun k hk => ?_
          have hne : k.val ≠ n := fun e => (Finset.mem_erase.1 hk).1 (Fin.ext e)
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · rw [show y k = 0 from ih k.val hlt k.2, map_zero, mul_zero]; exact dvd_zero _
          · exact Dvd.dvd.mul_right (pow_dvd_pow _ hgt) _
        obtain ⟨r, hr⟩ := h1
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (⟨n, hn⟩ : Fin (d / 2 + 1))), hr, pow_succ, mul_assoc, ← mul_add] at hy
        have h2 := congrArg pr (reg _ _ hy)
        rw [map_add, map_mul, pr_Q, zero_mul, add_zero, map_zero] at h2
        exact phi_inj h2
    exact funext fun k => key k.val k.2
  · rintro _ ⟨y, rfl⟩
    rw [hE]
    refine Submodule.sum_mem _ fun k _ => ?_
    have hQ : (Q : MvPolynomial (Fin 3) R).IsHomogeneous 2 := by
      have h1 := (isHomogeneous_X R (1 : Fin 3)).pow 2
      have h2 := ((isHomogeneous_C (Fin 3) (4 : R)).mul (isHomogeneous_X R (0 : Fin 3))).mul (isHomogeneous_X R (2 : Fin 3))
      rw [map_ofNat] at h2
      exact h1.sub h2
    have := (hQ.pow k.val).mul ((mem_homogeneousSubmodule _ _).1 (phi_hom (d - 2 * k.val) (y k)))
    rwa [show 2 * k.val + (d - 2 * k.val) = d by have := k.2; omega] at this
  · intro p hp
    obtain ⟨y, rfl⟩ := exists_sum d p hp
    refine ⟨fun k => y (d - 2 * k.val), ?_⟩
    rw [hE, Finset.sum_range (fun k => Q ^ k * phi (d - 2 * k) (y (d - 2 * k)))]
  · have hD : ∀ D : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R), D Q = 0 → ∀ x, D (Q ^ k.val * x) = Q ^ k.val * D x :=
      fun D h x => by rw [Derivation.leibniz, Derivation.leibniz_pow, h]; simp
    have h := phi_intertwines (R := R) (d - 2 * k.val)
    refine ⟨?_, ?_, ?_⟩
    · exact LinearMap.ext fun x => (congrArg (Q ^ k.val * ·)
        (LinearMap.congr_fun h.e x)).trans (hD dE dE_Q.1 (phi (d - 2 * k.val) x)).symm
    · exact LinearMap.ext fun x => (congrArg (Q ^ k.val * ·)
        (LinearMap.congr_fun h.f x)).trans (hD dF dE_Q.2.1 (phi (d - 2 * k.val) x)).symm
    · exact LinearMap.ext fun x => (congrArg (Q ^ k.val * ·)
        (LinearMap.congr_fun h.h x)).trans (hD dH dE_Q.2.2 (phi (d - 2 * k.val) x)).symm

end MathlibExt.SL2SymPowerSpinOne
