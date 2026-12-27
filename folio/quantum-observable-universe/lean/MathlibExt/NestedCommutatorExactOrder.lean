import MathlibExt.NestedCommutatorTrace
import MathlibExt.HeckeFlip
import Mathlib.Algebra.Polynomial.Laurent

/-!
# Exact order of the R-matrix trace deficit of a nested commutator
-/

set_option autoImplicit false

namespace MathlibExt.FlipCommutator

open Matrix MathlibExt.NestedCommutatorTrace

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R]

/-- At `q = 1, h = 0` the R-matrix is the flip. -/
theorem map_g (q h : R) (φ : R →+* ℤ) (hq : φ q = 1) (hh : φ h = 0) (i j : ι) :
    φ.mapMatrix (g q h i j) = P i j := by
  ext s t
  simp only [RingHom.mapMatrix_apply, map_apply, g, dR, map_add, apply_ite φ, map_one, map_zero,
    hq, hh, P]
  by_cases e : s i = s j
  · by_cases hst : s = t
    · subst hst
      have : swapAt i j s = s := by
        funext k; simp only [swapAt, Function.comp]
        by_cases hk : k = i
        · subst hk; simp [e]
        · by_cases hk' : k = j
          · subst hk'; simp [e]
          · simp [Equiv.swap_apply_of_ne_of_ne hk hk']
      simp [e, this]
    · have : ¬ s = swapAt i j t := by
        intro x; apply hst
        have hx : swapAt i j s = t := by rw [x, swapAt_swapAt]
        rw [← hx]; funext k; simp only [swapAt, Function.comp]
        by_cases hk : k = i
        · subst hk; simp [e]
        · by_cases hk' : k = j
          · subst hk'; simp [e]
          · simp [Equiv.swap_apply_of_ne_of_ne hk hk']
      simp [e, hst, this]
  · by_cases hst : s = t
    · subst hst
      have : ¬ s = swapAt i j s := fun x => swapAt_ne_self e x.symm
      simp [e, this]
    · simp [e, hst]

theorem map_trace (φ : R →+* ℤ) (A : Matrix (S ι) (S ι) R) :
    φ (trace A) = trace (φ.mapMatrix A) := by
  simp [trace, map_sum]

/-- The unit `g² = 1 + h g`, with inverse `(g - h)²`. -/
def gsq (q h : R) (hq : q * q = 1 + h * q) (i j : ι) : (Matrix (S ι) (S ι) R)ˣ where
  val := g q h i j * g q h i j
  inv := (g q h i j - h • 1) * (g q h i j - h • 1)
  val_inv := by
    have e : g q h i j * (g q h i j - h • 1) = 1 := by
      rw [mul_sub, g_sq q h hq, mul_smul_comm, mul_one]; abel
    rw [show g q h i j * g q h i j * ((g q h i j - h • 1) * (g q h i j - h • 1)) =
      g q h i j * (g q h i j * (g q h i j - h • 1)) * (g q h i j - h • 1) by simp only [mul_assoc],
      e, mul_one, e]
  inv_val := by
    have e : (g q h i j - h • 1) * g q h i j = 1 := by
      rw [sub_mul, g_sq q h hq, smul_mul_assoc, one_mul]; abel
    rw [show (g q h i j - h • 1) * (g q h i j - h • 1) * (g q h i j * g q h i j) =
      (g q h i j - h • 1) * ((g q h i j - h • 1) * g q h i j) * g q h i j by simp only [mul_assoc],
      e, mul_one, e]

section Chain

variable (q h : R) (hq : q * q = 1 + h * q) (c : ℕ → ι)

/-- The R-matrix at the `k`-th link of the chain `c`. -/
def ga (k : ℕ) : Matrix (S ι) (S ι) R := g q h (c k) (c (k + 1))

/-- Its square, the pure-braid generator. -/
def gu (k : ℕ) : (Matrix (S ι) (S ι) R)ˣ := gsq q h hq (c k) (c (k + 1))

theorem gu_val (k : ℕ) : (gu q h hq c k : Matrix (S ι) (S ι) R) = 1 + h • ga q h c k :=
  g_sq q h hq _ _

theorem map_Y (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (n : ℕ) :
    φ.mapMatrix (NestedCommutatorTrace.Y (ga q h c) n) = FlipCommutator.Y c n := by
  induction n with
  | zero => simp [NestedCommutatorTrace.Y, FlipCommutator.Y, ga, Pc, map_g q h φ h1 h0]
  | succ n ih =>
    have e : φ.mapMatrix (ga q h c (n + 1)) = Pc c (n + 1) := map_g q h φ h1 h0 _ _
    rw [NestedCommutatorTrace.Y, FlipCommutator.Y, map_sub, map_mul, map_mul, ih, e]

/-- **Exact order.** For a chain of `n + 3` distinct tensor positions, the trace deficit of the
`(n+2)`-fold nested commutator of the pure-braid generators `g²` has order exactly `2 (n + 2)` in
`h`: its leading coefficient `L` is not divisible by `h`, because at `q = 1` twice it is
`(-1)^(n+1) N` with `N ≥ 1`. -/
theorem exact_order (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (n : ℕ)
    (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : R, trace (W (gu q h hq c) (n + 1) : Matrix (S ι) (S ι) R) - trace (1 : Matrix (S ι) (S ι) R) =
        h ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * φ L = (-1) ^ (n + 1) * N ∧ ¬ ∃ r : R, L = h * r := by
  obtain ⟨L, s, hL, hLs⟩ := trace_deficit (Matrix.traceLinearMap (S ι) R R)
    (fun x y => trace_mul_comm x y) (gu_val q h hq c) n
  obtain ⟨N, hN, hNt⟩ := trace_Y_sq c n hc
  have hφ : 2 * φ L = (-1) ^ (n + 1) * N := by
    rw [hLs]
    simp only [Matrix.traceLinearMap_apply, map_add, map_sub, map_mul, h0, zero_mul, add_zero,
      map_trace, map_Y q h c φ h1 h0]
    rw [← hNt, ← two_lead]
    simp [FlipCommutator.Y, ga, Pc, map_g q h φ h1 h0]
  refine ⟨L, ?_, N, hN, hφ, ?_⟩
  · simpa using hL
  · rintro ⟨r, rfl⟩
    rw [map_mul, h0, zero_mul, mul_zero] at hφ
    have : (0 : ℤ) < N := hN
    rcases neg_one_pow_eq_or ℤ (n + 1) with e | e <;> rw [e] at hφ <;> omega

end Chain

section Quantum

/-! ### The quantum trace `x ↦ tr (K x)` on the centralizer of a swap-invariant weight `K` -/

variable (κ : S ι → R) (hκ : ∀ i j s, κ (swapAt i j s) = κ s)

include hκ in
theorem g_comm_diag (q h : R) (i j : ι) :
    diagonal κ * g q h i j = g q h i j * diagonal κ := by
  ext s t
  rw [diagonal_mul, mul_diagonal]
  simp only [g]
  by_cases hst : s = t
  · subst hst; ring
  · by_cases e : s i ≠ s j ∧ s = swapAt i j t
    · rw [e.2, hκ]; ring
    · simp [hst, e]

/-- The centralizer of `K = diagonal κ`. -/
abbrev Cent : Subalgebra R (Matrix (S ι) (S ι) R) :=
  Subalgebra.centralizer R {diagonal κ}

theorem mem_cent {x : Matrix (S ι) (S ι) R} (hx : diagonal κ * x = x * diagonal κ) :
    x ∈ Cent κ := by
  rw [Subalgebra.mem_centralizer_iff]
  intro y hy; rw [Set.mem_singleton_iff.mp hy]; exact hx

theorem cent_comm (x : Cent κ) : diagonal κ * (x : Matrix (S ι) (S ι) R) = x * diagonal κ :=
  (Subalgebra.mem_centralizer_iff R).mp x.2 _ (Set.mem_singleton _)

/-- The quantum trace `x ↦ tr (K x)`, an `R`-linear map on the centralizer of `K`. -/
def qtr : Cent κ →ₗ[R] R where
  toFun x := trace (diagonal κ * (x : Matrix (S ι) (S ι) R))
  map_add' x y := by simp [mul_add, trace_add]
  map_smul' r x := by simp [mul_smul_comm, trace_smul]

theorem qtr_isTrace : IsTrace (qtr κ) := by
  intro x y
  show trace (diagonal κ * ((x : Matrix (S ι) (S ι) R) * (y : Matrix (S ι) (S ι) R))) =
    trace (diagonal κ * ((y : Matrix (S ι) (S ι) R) * (x : Matrix (S ι) (S ι) R)))
  rw [← mul_assoc, trace_mul_comm, ← mul_assoc, ← cent_comm κ y, mul_assoc]

variable (q h : R) (hq : q * q = 1 + h * q) (c : ℕ → ι)

/-- The R-matrix at link `k`, as an element of the centralizer. -/
def gaC (k : ℕ) : Cent κ := ⟨ga q h c k, mem_cent κ (g_comm_diag κ hκ q h _ _)⟩

/-- The pure-braid generator `g²` as a unit of the centralizer. -/
def guC (k : ℕ) : (Cent κ)ˣ where
  val := gaC κ hκ q h c k * gaC κ hκ q h c k
  inv := (gaC κ hκ q h c k - h • 1) * (gaC κ hκ q h c k - h • 1)
  val_inv := Subtype.ext (gu q h hq c k).val_inv
  inv_val := Subtype.ext (gu q h hq c k).inv_val

theorem guC_val (k : ℕ) : (guC κ hκ q h hq c k : Cent κ) = 1 + h • gaC κ hκ q h c k :=
  Subtype.ext (gu_val q h hq c k)

theorem coe_Y (n : ℕ) :
    ((NestedCommutatorTrace.Y (gaC κ hκ q h c) n : Cent κ) : Matrix (S ι) (S ι) R) =
      NestedCommutatorTrace.Y (ga q h c) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [NestedCommutatorTrace.Y, ih, gaC]

/-- **Exact order for the quantum trace.** With `K = diagonal κ` swap-invariant and `κ ≡ 1` at
`q = 1`, the quantum-trace deficit `tr (K W) - tr K` of the nested commutator has order exactly
`2 (n + 2)` in `h`, with the same `q = 1` leading coefficient. -/
theorem exact_order_qtr (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (hκ1 : ∀ s, φ (κ s) = 1)
    (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : R, qtr κ (W (guC κ hκ q h hq c) (n + 1) : Cent κ) - qtr κ 1 = h ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * φ L = (-1) ^ (n + 1) * N ∧ ¬ ∃ r : R, L = h * r := by
  obtain ⟨L, s, hL, hLs⟩ := trace_deficit (qtr κ) (qtr_isTrace κ) (guC_val κ hκ q h hq c) n
  obtain ⟨N, hN, hNt⟩ := trace_Y_sq c n hc
  have hD : φ.mapMatrix (diagonal κ) = 1 := by
    ext s t; by_cases e : s = t <;> simp [diagonal, e, hκ1, one_apply]
  have hφ : 2 * φ L = (-1) ^ (n + 1) * N := by
    rw [hLs]
    simp only [qtr, LinearMap.coe_mk, AddHom.coe_mk, Subalgebra.coe_mul, coe_Y, map_add, map_sub,
      map_mul, h0, zero_mul, add_zero, map_trace, hD, one_mul, map_Y q h c φ h1 h0]
    have e : φ.mapMatrix ((gaC κ hκ q h c (n + 1) : Cent κ) : Matrix (S ι) (S ι) R) = Pc c (n + 1) :=
      map_g q h φ h1 h0 _ _
    rw [e, ← hNt, ← two_lead]
  refine ⟨L, hL, N, hN, hφ, ?_⟩
  rintro ⟨r, rfl⟩
  rw [map_mul, h0, zero_mul, mul_zero] at hφ
  have : (0 : ℤ) < N := hN
  rcases neg_one_pow_eq_or ℤ (n + 1) with e | e <;> rw [e] at hφ <;> omega

end Quantum

section Laurent

open LaurentPolynomial

/-- The generic quantum parameter: `q = T 1` in `ℤ[T, T⁻¹]`, `h = q - q⁻¹`. -/
theorem laurent_hecke :
    (T 1 : LaurentPolynomial ℤ) * T 1 = 1 + (T 1 - T (-1)) * T 1 := by
  rw [sub_mul, ← T_add, ← T_add]; norm_num [T_zero]

/-- Evaluation at `q = 1`. -/
noncomputable def ev1 : LaurentPolynomial ℤ →+* ℤ := eval₂ (RingHom.id ℤ) 1

theorem ev1_q : ev1 (T 1) = 1 := by simp [ev1, eval₂_T]

theorem ev1_h : ev1 (T 1 - T (-1)) = 0 := by simp [ev1, eval₂_T]

/-- **Exact order over `ℤ[q, q⁻¹]`.** The Jones R-matrix trace deficit of the `(n+2)`-fold nested
commutator of pure-braid generators on a chain of `n + 3` distinct strands is
`(q - q⁻¹)^(2(n+2)) L` with `L` not divisible by `q - q⁻¹`; at `q = 1`, `2 L = (-1)^(n+1) N`,
`N ≥ 1`. -/
theorem exact_order_laurent (c : ℕ → ι) (n : ℕ)
    (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : LaurentPolynomial ℤ,
      trace (W (gu (T 1) (T 1 - T (-1)) laurent_hecke c) (n + 1) :
          Matrix (S ι) (S ι) (LaurentPolynomial ℤ)) -
        trace (1 : Matrix (S ι) (S ι) (LaurentPolynomial ℤ)) =
        (T 1 - T (-1)) ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * ev1 L = (-1) ^ (n + 1) * N ∧
        ¬ ∃ r : LaurentPolynomial ℤ, L = (T 1 - T (-1)) * r :=
  exact_order _ _ laurent_hecke c ev1 ev1_q ev1_h n hc

/-- The Jones weight `K = (diag (q, q⁻¹))^{⊗ι}` of a word. -/
noncomputable def kappa (s : S ι) : LaurentPolynomial ℤ :=
  ∏ k, if s k = 0 then T 1 else T (-1)

theorem kappa_swap (i j : ι) (s : S ι) : kappa (swapAt i j s) = kappa s :=
  Fintype.prod_equiv (Equiv.swap i j) _ _ (fun k => by simp [swapAt])

theorem ev1_kappa (s : S ι) : ev1 (kappa s) = 1 := by
  simp only [kappa, map_prod]
  exact Finset.prod_eq_one fun k _ => by split_ifs <;> simp [ev1, eval₂_T]

/-- **Exact order of the Jones quantum-trace deficit over `ℤ[q, q⁻¹]`.** -/
theorem exact_order_jones (c : ℕ → ι) (n : ℕ)
    (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : LaurentPolynomial ℤ,
      qtr (kappa (ι := ι))
          ((W (guC (kappa (ι := ι)) kappa_swap (T 1) (T 1 - T (-1)) laurent_hecke c) (n + 1) :
            (Cent (kappa (ι := ι)))ˣ) : Cent (kappa (ι := ι))) -
        qtr (kappa (ι := ι)) (1 : Cent (kappa (ι := ι))) = (T 1 - T (-1)) ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * ev1 L = (-1) ^ (n + 1) * N ∧
        ¬ ∃ r : LaurentPolynomial ℤ, L = (T 1 - T (-1)) * r :=
  exact_order_qtr (ι := ι) kappa kappa_swap (T 1) (T 1 - T (-1)) laurent_hecke c ev1 ev1_q ev1_h
    ev1_kappa n hc

end Laurent

end MathlibExt.FlipCommutator
