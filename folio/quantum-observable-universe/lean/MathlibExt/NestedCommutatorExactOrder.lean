import MathlibExt.NestedCommutatorTrace
import MathlibExt.HeckeFlip
import Mathlib.Algebra.Polynomial.Laurent

/-!
# Exact order of the R-matrix trace deficit of a nested commutator

For a chain of `n + 3` distinct tensor positions, the pure-braid generators `uₖ = gₖ² = 1 + h gₖ`
(`gₖ` the R-matrix at the positions `c k, c (k+1)`) have a nested group commutator `W` whose trace
deficit `tr W - tr 1` is `h^(2(n+2)) L` (`MathlibExt.NestedCommutatorTrace.trace_deficit`). Here
`L` is not divisible by `h`: at `q = 1` it reduces to the flip coefficient of
`MathlibExt.FlipCommutator.two_lead`, and `2 L(1) = (-1)^(n+1) N` with `N ≥ 1`. This holds for the
plain trace and for the quantum trace `x ↦ tr (K x)` on the centralizer of a swap-invariant
diagonal `K`, in particular for the Jones weight `K = diag(q, q⁻¹)^{⊗ι}` over `ℤ[q, q⁻¹]`.
-/

set_option autoImplicit false

namespace MathlibExt.FlipCommutator

open MathlibExt.NestedCommutatorTrace

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R]

/-- The unit `g² = 1 + h g`, with inverse `(g - h)²`. -/
def gsq (q h : R) (hq : q * q = 1 + h * q) (i j : ι) : (Module.End R (S ι → R))ˣ where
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

theorem ptr_isTrace : IsTrace (ptr : Module.End R (S ι → R) →ₗ[R] R) := ptr_mul_comm

section Chain

variable (q h : R) (hq : q * q = 1 + h * q) (c : ℕ → ι)

/-- The R-matrix at the `k`-th link of the chain `c`. -/
def ga (k : ℕ) : Module.End R (S ι → R) := g q h (c k) (c (k + 1))

/-- Its square, the pure-braid generator. -/
def gu (k : ℕ) : (Module.End R (S ι → R))ˣ := gsq q h hq (c k) (c (k + 1))

theorem gu_val (k : ℕ) : (gu q h hq c k : Module.End R (S ι → R)) = 1 + h • ga q h c k :=
  g_sq q h hq _ _

theorem red_Y (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (n : ℕ) :
    Red φ (NestedCommutatorTrace.Y (ga q h c) n) (FlipCommutator.Y c n) := by
  induction n with
  | zero => exact red_g q h φ h1 h0 _ _
  | succ n ih =>
    exact (ih.mul (red_g q h φ h1 h0 _ _)).sub ((red_g q h φ h1 h0 _ _).mul ih)

theorem red_one (φ : R →+* ℤ) : Red φ (1 : Module.End R (S ι → R)) 1 := by
  intro t s
  simp only [Module.End.one_apply, δ, Pi.single_apply]
  split_ifs <;> simp

/-- The leading coefficient is not divisible by `h`: given `L = ptr (K (Y a Y a)) - ptr (K (Y Y a a))
+ h s` with `K` reducing to `1`, `2 φ(L) = (-1)^(n+1) N` with `N ≥ 1`. -/
theorem lead_red (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (K : Module.End R (S ι → R))
    (hK : Red φ K 1) (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) (L s : R)
    (hL : L = ptr (K * (NestedCommutatorTrace.Y (ga q h c) n * ga q h c (n + 1) *
        NestedCommutatorTrace.Y (ga q h c) n * ga q h c (n + 1))) -
      ptr (K * (NestedCommutatorTrace.Y (ga q h c) n * NestedCommutatorTrace.Y (ga q h c) n *
        ga q h c (n + 1) * ga q h c (n + 1))) + h * s) :
    ∃ N : ℤ, 1 ≤ N ∧ 2 * φ L = (-1) ^ (n + 1) * N ∧ ¬ ∃ r : R, L = h * r := by
  obtain ⟨N, hN, hNt⟩ := trace_Y_sq c n hc
  have hY := red_Y q h c φ h1 h0 n
  have ha : Red φ (ga q h c (n + 1)) (Pc c (n + 1)) := red_g q h φ h1 h0 _ _
  have hφ : 2 * φ L = (-1) ^ (n + 1) * N := by
    rw [hL, map_add, map_sub, RingHom.map_mul φ h s, h0, zero_mul, add_zero,
      (hK.mul (((hY.mul ha).mul hY).mul ha)).ptr_eq, (hK.mul (((hY.mul hY).mul ha).mul ha)).ptr_eq,
      one_mul, one_mul, two_lead, hNt]
  refine ⟨N, hN, hφ, ?_⟩
  rintro ⟨r, rfl⟩
  rw [map_mul, h0, zero_mul, mul_zero] at hφ
  have : (0 : ℤ) < N := hN
  rcases neg_one_pow_eq_or ℤ (n + 1) with e | e <;> rw [e] at hφ <;> omega

/-- **Exact order.** For a chain of `n + 3` distinct tensor positions, the trace deficit of the
`(n+2)`-fold nested commutator of the pure-braid generators `g²` has order exactly `2 (n + 2)` in
`h`: its leading coefficient `L` is not divisible by `h`, because at `q = 1` twice it is
`(-1)^(n+1) N` with `N ≥ 1`. -/
theorem exact_order (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (n : ℕ)
    (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : R, ptr (W (gu q h hq c) (n + 1) : Module.End R (S ι → R)) -
        ptr (1 : Module.End R (S ι → R)) = h ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * φ L = (-1) ^ (n + 1) * N ∧ ¬ ∃ r : R, L = h * r := by
  obtain ⟨L, s, hL, hLs⟩ := trace_deficit ptr ptr_isTrace (gu_val q h hq c) n
  refine ⟨L, hL, lead_red q h c φ h1 h0 1 (red_one φ) n hc L s ?_⟩
  simpa only [one_mul] using hLs

end Chain

section Quantum

/-! ### The quantum trace `x ↦ ptr (K x)` on the centralizer of a swap-invariant weight `K` -/

variable (κ : S ι → R)

/-- The diagonal weight `K`: `(K x) s = κ s · x s`. -/
def Kop : Module.End R (S ι → R) where
  toFun x s := κ s * x s
  map_add' x y := by funext s; simp [mul_add]
  map_smul' r x := by funext s; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem Kop_apply (x : S ι → R) (s : S ι) : Kop κ x s = κ s * x s := rfl

theorem g_comm_K (hκ : ∀ i j s, κ (swapAt i j s) = κ s) (q h : R) (i j : ι) :
    Kop κ * g q h i j = g q h i j * Kop κ := by
  refine LinearMap.ext fun x => funext fun s => ?_
  simp only [Module.End.mul_apply, Kop_apply, g_apply, hκ]
  split_ifs <;> ring

theorem red_K (φ : R →+* ℤ) (hκ1 : ∀ s, φ (κ s) = 1) : Red φ (Kop κ) 1 := by
  intro t s
  rw [Kop_apply, map_mul, hκ1, one_mul]
  exact red_one φ t s

/-- The centralizer of `K`. -/
abbrev Cent : Subalgebra R (Module.End R (S ι → R)) :=
  Subalgebra.centralizer R {Kop κ}

theorem mem_cent {x : Module.End R (S ι → R)} (hx : Kop κ * x = x * Kop κ) : x ∈ Cent κ := by
  rw [Subalgebra.mem_centralizer_iff]
  intro y hy; rw [Set.mem_singleton_iff.mp hy]; exact hx

theorem cent_comm (x : Cent κ) : Kop κ * (x : Module.End R (S ι → R)) = x * Kop κ :=
  (Subalgebra.mem_centralizer_iff R).mp x.2 _ (Set.mem_singleton _)

/-- The quantum trace `x ↦ ptr (K x)`, an `R`-linear map on the centralizer of `K`. -/
def qtr : Cent κ →ₗ[R] R where
  toFun x := ptr (Kop κ * (x : Module.End R (S ι → R)))
  map_add' x y := by simp [mul_add]
  map_smul' r x := by simp [mul_smul_comm]

theorem qtr_isTrace : IsTrace (B := Cent κ) (R := R) (qtr κ) := by
  intro x y
  show ptr (Kop κ * ((x : Module.End R (S ι → R)) * (y : Module.End R (S ι → R)))) =
    ptr (Kop κ * ((y : Module.End R (S ι → R)) * (x : Module.End R (S ι → R))))
  rw [← mul_assoc, ptr_mul_comm, ← mul_assoc, ← cent_comm κ y, mul_assoc]

variable (hκ : ∀ i j s, κ (swapAt i j s) = κ s) (q h : R) (hq : q * q = 1 + h * q) (c : ℕ → ι)

/-- The R-matrix at link `k`, as an element of the centralizer. -/
def gaC (k : ℕ) : Cent κ := ⟨ga q h c k, mem_cent κ (g_comm_K κ hκ q h _ _)⟩

/-- The pure-braid generator `g²` as a unit of the centralizer. -/
def guC (k : ℕ) : (Cent κ)ˣ where
  val := gaC κ hκ q h c k * gaC κ hκ q h c k
  inv := (gaC κ hκ q h c k - h • 1) * (gaC κ hκ q h c k - h • 1)
  val_inv := Subtype.ext (gu q h hq c k).val_inv
  inv_val := Subtype.ext (gu q h hq c k).inv_val

theorem guC_val (k : ℕ) : (guC κ hκ q h hq c k : Cent κ) = 1 + h • gaC κ hκ q h c k :=
  Subtype.ext (gu_val q h hq c k)

theorem coe_Y (n : ℕ) :
    ((NestedCommutatorTrace.Y (gaC κ hκ q h c) n : Cent κ) : Module.End R (S ι → R)) =
      NestedCommutatorTrace.Y (ga q h c) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [NestedCommutatorTrace.Y, ih, gaC]

/-- **Exact order for the quantum trace.** With `K` swap-invariant and `κ ≡ 1` at `q = 1`, the
quantum-trace deficit `ptr (K W) - ptr K` of the nested commutator has order exactly `2 (n + 2)`
in `h`, with the same `q = 1` leading coefficient as the plain trace. -/
theorem exact_order_qtr (φ : R →+* ℤ) (h1 : φ q = 1) (h0 : φ h = 0) (hκ1 : ∀ s, φ (κ s) = 1)
    (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : R, qtr κ ((W (B := Cent κ) (guC κ hκ q h hq c) (n + 1) : (Cent κ)ˣ) : Cent κ) - qtr κ 1 = h ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * φ L = (-1) ^ (n + 1) * N ∧ ¬ ∃ r : R, L = h * r := by
  obtain ⟨L, s, hL, hLs⟩ := trace_deficit (B := Cent κ) (R := R) (h := h) (a := gaC κ hκ q h c)
    (u := guC κ hκ q h hq c) (qtr κ) (qtr_isTrace κ) (guC_val κ hκ q h hq c) n
  refine ⟨L, hL, lead_red q h c φ h1 h0 (Kop κ) (red_K κ φ hκ1) n hc L s ?_⟩
  rw [hLs]
  simp only [qtr, LinearMap.coe_mk, AddHom.coe_mk, Subalgebra.coe_mul, coe_Y]
  rfl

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

/-- The Jones weight `K = (diag (q, q⁻¹))^{⊗ι}` of a word. -/
noncomputable def kappa (s : S ι) : LaurentPolynomial ℤ :=
  ∏ k, if s k = 0 then T 1 else T (-1)

theorem kappa_swap (i j : ι) (s : S ι) : kappa (swapAt i j s) = kappa s :=
  Fintype.prod_equiv (Equiv.swap i j) _ _ (fun k => by simp only [swapAt]; rfl)

theorem ev1_kappa (s : S ι) : ev1 (kappa s) = 1 := by
  simp only [kappa, map_prod]
  exact Finset.prod_eq_one fun k _ => by split_ifs <;> simp [ev1, eval₂_T]

/-- **Exact order over `ℤ[q, q⁻¹]`, plain trace.** -/
theorem exact_order_laurent (c : ℕ → ι) (n : ℕ)
    (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : LaurentPolynomial ℤ,
      ptr (W (gu (T 1) (T 1 - T (-1)) laurent_hecke c) (n + 1) :
          Module.End (LaurentPolynomial ℤ) (S ι → LaurentPolynomial ℤ)) -
        ptr (1 : Module.End (LaurentPolynomial ℤ) (S ι → LaurentPolynomial ℤ)) =
        (T 1 - T (-1)) ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * ev1 L = (-1) ^ (n + 1) * N ∧
        ¬ ∃ r : LaurentPolynomial ℤ, L = (T 1 - T (-1)) * r :=
  exact_order _ _ laurent_hecke c ev1 ev1_q ev1_h n hc

/-- **Exact order of the Jones quantum-trace deficit over `ℤ[q, q⁻¹]`.** For `n + 3` distinct
strands, `tr (K W) - tr K = (q - q⁻¹)^(2(n+2)) L` with `L` not divisible by `q - q⁻¹`, and
`2 L(1) = (-1)^(n+1) N`, `N ≥ 1`. -/
theorem exact_order_jones (c : ℕ → ι) (n : ℕ)
    (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ L : LaurentPolynomial ℤ,
      qtr (kappa (ι := ι))
          ((W (B := Cent (kappa (ι := ι))) (guC (kappa (ι := ι)) kappa_swap (T 1) (T 1 - T (-1)) laurent_hecke c) (n + 1) :
            (Cent (kappa (ι := ι)))ˣ) : Cent (kappa (ι := ι))) -
        qtr (kappa (ι := ι)) (1 : Cent (kappa (ι := ι))) = (T 1 - T (-1)) ^ (2 * (n + 2)) * L ∧
      ∃ N : ℤ, 1 ≤ N ∧ 2 * ev1 L = (-1) ^ (n + 1) * N ∧
        ¬ ∃ r : LaurentPolynomial ℤ, L = (T 1 - T (-1)) * r :=
  exact_order_qtr (ι := ι) kappa kappa_swap (T 1) (T 1 - T (-1)) laurent_hecke c ev1 ev1_q ev1_h
    ev1_kappa n hc

end Laurent

end MathlibExt.FlipCommutator
