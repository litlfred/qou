import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import BraidKnotOctonion.QuantumSl2QArith

/-!
# QOU.FluidDynamics.VortexFilamentQLaplacian — the `q`-Laplacian on a vortex filament

The modes of a closed vortex filament are the monomials `zᵏ` (`k ∈ ℤ`) of the Laurent
polynomial ring `R[z, z⁻¹]`, `z` the coordinate on the filament. The `q`-Laplacian is the
square of the `q`-Euler operator, `Δ_q = c · E_q²`, with `c` standing for `ℏ_q / L_q²`.

* **Dilations.** For a unit `q` of `R`, `D_q f(z) = f(q z)` is the ring endomorphism of
  `R[z, z⁻¹]` sending `z` to `q z` (`dil`). Every mode is a joint eigenvector:
  `D_q zᵏ = qᵏ zᵏ` and `D_q z⁻ᵏ = q⁻ᵏ z⁻ᵏ` (`dil_T_nat`, `dil_T_neg`).
* **The `q`-Euler operator** `E_q = (D_q − D_{q⁻¹})/(q − q⁻¹)`, with the denominator cleared:
  an additive `E` commuting with the scalars is a `q`-Euler operator when
  `(q − q⁻¹) E f = D_q f − D_{q⁻¹} f` for every `f` (`IsQEuler`). One exists over every commutative ring (`qEuler`, `qEuler_isQEuler`).
* **Eigenvalues.** If `q − q⁻¹` is a non-zero-divisor of `R`, every `q`-Euler operator acts on
  `z^{±k}` by `±[k]_q` (`IsQEuler.apply_T_nat`, `IsQEuler.apply_T_neg`), where
  `[k]_q = q^{k−1} + q^{k−3} + ⋯ + q^{−(k−1)}` is the Laurent-sum quantum integer
  `qintOf q q⁻¹ k`. Hence `Δ_q z^{±k} = c [k]_q² z^{±k}` (`vortex_filament_q_laplacian`).
* **Discreteness.** In an ordered commutative ring with `q > 1`, `k ↦ [k]_q²` is injective on
  `ℕ` (`qintOf_sq_injective`): distinct `|k|` give distinct eigenvalues.

Ring arithmetic only: no field, no fraction, no `classical`; `c` is a ring element, and no
measured value enters.

LaTeX label: `prop:vortex-filament-q-laplacian`

## References
- [leitner2026] §Fluid dynamics / Discrete vortex spectrum, prop:vortex-filament-q-laplacian
- [kassel1995] Kassel, "Quantum Groups", Ch. VI (the quantum integers `[k]_q`)
-/

namespace QOU.FluidDynamics.VortexFilamentQLaplacian

open LaurentPolynomial QOU.Mass.QuantumSl2

variable {R : Type*} [CommRing R]

/-! ### Dilations -/

/-- The unit `q z` of `R[z, z⁻¹]`, with inverse `q⁻¹ z⁻¹`. -/
noncomputable def dilUnit (q : Rˣ) : (R[T;T⁻¹])ˣ where
  val := C (q : R) * T 1
  inv := C ((q⁻¹ : Rˣ) : R) * T (-1)
  val_inv := by
    rw [mul_mul_mul_comm, ← map_mul, Units.mul_inv, map_one, one_mul, ← T_add]; simp
  inv_val := by
    rw [mul_mul_mul_comm, ← map_mul, Units.inv_mul, map_one, one_mul, ← T_add]; simp

/-- **The dilation** `D_q f(z) = f(q z)`: the ring endomorphism of `R[z, z⁻¹]` with `z ↦ q z`. -/
noncomputable def dil (q : Rˣ) : R[T;T⁻¹] →+* R[T;T⁻¹] :=
  eval₂ C (dilUnit q)

theorem dil_C (q : Rˣ) (a : R) : dil q (C a) = C a := by
  simp [dil]

theorem dil_T_nat (q : Rˣ) (k : ℕ) : dil q (T k) = C ((q : R) ^ k) * T k := by
  rw [dil, eval₂_T_n]
  show (C (q : R) * T 1) ^ k = _
  rw [mul_pow, T_pow, map_pow]; simp

theorem dil_T_neg (q : Rˣ) (k : ℕ) :
    dil q (T (-(k : ℤ))) = C (((q⁻¹ : Rˣ) : R) ^ k) * T (-(k : ℤ)) := by
  rw [dil, eval₂_T_neg_n]
  show (C ((q⁻¹ : Rˣ) : R) * T (-1)) ^ k = _
  rw [mul_pow, T_pow, map_pow]; simp

/-- `D_q` is `R`-linear: it fixes the scalars. -/
theorem dil_C_mul (q : Rˣ) (a : R) (f : R[T;T⁻¹]) : dil q (C a * f) = C a * dil q f := by
  rw [map_mul, dil_C]

/-! ### The `q`-Euler operator -/

/-- The signed quantum integer of a mode `zⁿ`, `n ∈ ℤ`: `[n]_q` for `n ≥ 0` and
`−[|n|]_q` for `n < 0`, each `[k]_q = qintOf q q⁻¹ k`. -/
def qIntSigned (q : Rˣ) : ℤ → R
  | Int.ofNat k => qintOf (q : R) ((q⁻¹ : Rˣ) : R) k
  | Int.negSucc k => -qintOf (q : R) ((q⁻¹ : Rˣ) : R) (k + 1)

/-- An `R`-linear operator `E` on `R[z, z⁻¹]` is a **`q`-Euler operator** when
`(q − q⁻¹) E = D_q − D_{q⁻¹}`: the operator `(D_q − D_{q⁻¹})/(q − q⁻¹)` with its denominator
cleared. Linearity is stated as additivity and commuting with the scalars `C a`. -/
structure IsQEuler (q : Rˣ) (E : R[T;T⁻¹] → R[T;T⁻¹]) : Prop where
  map_add : ∀ f g, E (f + g) = E f + E g
  map_C_mul : ∀ a f, E (C a * f) = C a * E f
  dilation : ∀ f, C ((q : R) - ((q⁻¹ : Rˣ) : R)) * E f = dil q f - dil q⁻¹ f

/-- The `q`-Euler operator built mode by mode: `a zⁿ ↦ (signed [n]_q) a zⁿ`, extended
additively. -/
noncomputable def qEuler (q : Rˣ) (f : R[T;T⁻¹]) : R[T;T⁻¹] :=
  Finsupp.sum f.coeff fun n a => C (qIntSigned q n * a) * T n

theorem qEuler_C_mul_T (q : Rˣ) (n : ℤ) (a : R) :
    qEuler q (C a * T n) = C (qIntSigned q n * a) * T n := by
  rw [← single_eq_C_mul_T, qEuler, AddMonoidAlgebra.coeff_single, Finsupp.sum_single_index]
  simp

theorem qEuler_add (q : Rˣ) (f g : R[T;T⁻¹]) : qEuler q (f + g) = qEuler q f + qEuler q g := by
  unfold qEuler
  exact Finsupp.sum_add_index' (fun n => by simp) fun n a b => by
    rw [mul_add, map_add, add_mul]

theorem qEuler_C_mul (q : Rˣ) (a : R) (f : R[T;T⁻¹]) : qEuler q (C a * f) = C a * qEuler q f := by
  induction f using LaurentPolynomial.induction_on' with
  | add f g hf hg => rw [mul_add, qEuler_add, qEuler_add, hf, hg, mul_add]
  | C_mul_T n b =>
    rw [← mul_assoc, ← map_mul, qEuler_C_mul_T, qEuler_C_mul_T]
    simp only [map_mul]; ring

theorem qIntSigned_natCast (q : Rˣ) (k : ℕ) :
    qIntSigned q k = qintOf (q : R) ((q⁻¹ : Rˣ) : R) k := rfl

theorem qEuler_T (q : Rˣ) (n : ℤ) : qEuler q (T n) = C (qIntSigned q n) * T n := by
  simpa using qEuler_C_mul_T q n 1

/-- `T (negSucc k) = z^{−(k+1)}`. -/
theorem T_negSucc (k : ℕ) : (T (Int.negSucc k) : R[T;T⁻¹]) = T (-((k + 1 : ℕ) : ℤ)) := by
  rfl

/-- **The cleared dilation relation on one mode**: `(q − q⁻¹)·(signed [n]_q)` is the difference
of the two dilation eigenvalues of `zⁿ`. -/
theorem dil_sub_dil_T (q : Rˣ) (n : ℤ) :
    dil q (T n) - dil q⁻¹ (T n)
      = C (((q : R) - ((q⁻¹ : Rˣ) : R)) * qIntSigned q n) * T n := by
  cases n with
  | ofNat k =>
    have h := dil_T_nat q⁻¹ k
    rw [show (Int.ofNat k) = ((k : ℕ) : ℤ) from rfl, qIntSigned_natCast, dil_T_nat, h,
      ← sub_mul, ← map_sub]
    congr 2
    rw [mul_comm, qintOf_mul_sub]
  | negSucc k =>
    rw [T_negSucc, dil_T_neg, dil_T_neg, inv_inv, ← sub_mul, ← map_sub]
    congr 2
    rw [qIntSigned, mul_neg, mul_comm, qintOf_mul_sub]
    ring

/-- **The mode-by-mode operator is a `q`-Euler operator**, over every commutative ring:
`(q − q⁻¹) qEuler q f = D_q f − D_{q⁻¹} f` for every Laurent polynomial `f`. -/
theorem qEuler_isQEuler (q : Rˣ) : IsQEuler q (qEuler q) where
  map_add := qEuler_add q
  map_C_mul := qEuler_C_mul q
  dilation f := by
    induction f using LaurentPolynomial.induction_on' with
    | add f g hf hg => rw [qEuler_add, mul_add, hf, hg, map_add, map_add]; ring
    | C_mul_T n a =>
      rw [qEuler_C_mul_T, dil_C_mul, dil_C_mul, ← mul_sub, dil_sub_dil_T]
      simp only [map_mul]; ring

/-! ### Eigenvalues, through the dilation relation -/

/-- Cancelling a non-zero-divisor scalar on `R[z, z⁻¹]`, coefficient by coefficient. -/
theorem C_mul_cancel {r : R} (hreg : ∀ x : R, r * x = 0 → x = 0) {f g : R[T;T⁻¹]}
    (h : C r * f = C r * g) : f = g := by
  rw [← smul_eq_C_mul, ← smul_eq_C_mul] at h
  refine AddMonoidAlgebra.ext (Finsupp.ext fun n => ?_)
  have hn : r * f.coeff n = r * g.coeff n := by
    have := congrArg (fun p : R[T;T⁻¹] => p.coeff n) h
    simpa using this
  exact sub_eq_zero.1 (hreg _ (by rw [mul_sub, hn, sub_self]))

/-- **Every `q`-Euler operator acts on the mode `zⁿ` by the signed `[n]_q`**, when `q − q⁻¹` is
a non-zero-divisor. The proof uses only the dilation relation: `zⁿ` is an eigenvector of both
dilations, so `(q − q⁻¹) E zⁿ = (q − q⁻¹) (signed [n]_q) zⁿ`, and the factor cancels. -/
theorem IsQEuler.apply_T {q : Rˣ} {E : R[T;T⁻¹] → R[T;T⁻¹]} (hE : IsQEuler q E)
    (hreg : ∀ x : R, ((q : R) - ((q⁻¹ : Rˣ) : R)) * x = 0 → x = 0) (n : ℤ) :
    E (T n) = C (qIntSigned q n) * T n := by
  refine C_mul_cancel hreg ?_
  rw [hE.dilation, dil_sub_dil_T, ← mul_assoc, ← map_mul]

/-- `E_q zᵏ = [k]_q zᵏ`. -/
theorem IsQEuler.apply_T_nat {q : Rˣ} {E : R[T;T⁻¹] → R[T;T⁻¹]} (hE : IsQEuler q E)
    (hreg : ∀ x : R, ((q : R) - ((q⁻¹ : Rˣ) : R)) * x = 0 → x = 0) (k : ℕ) :
    E (T k) = C (qintOf (q : R) ((q⁻¹ : Rˣ) : R) k) * T k :=
  hE.apply_T hreg k

/-- `E_q z⁻ᵏ = −[k]_q z⁻ᵏ`. -/
theorem IsQEuler.apply_T_neg {q : Rˣ} {E : R[T;T⁻¹] → R[T;T⁻¹]} (hE : IsQEuler q E)
    (hreg : ∀ x : R, ((q : R) - ((q⁻¹ : Rˣ) : R)) * x = 0 → x = 0) (k : ℕ) :
    E (T (-(k : ℤ))) = C (-qintOf (q : R) ((q⁻¹ : Rˣ) : R) k) * T (-(k : ℤ)) := by
  cases k with
  | zero =>
    have h0 := hE.apply_T hreg ((0 : ℕ) : ℤ)
    rw [qIntSigned_natCast] at h0
    simpa using h0
  | succ k => exact hE.apply_T hreg (Int.negSucc k)

/-- **The `q`-Laplacian on the filament**: `Δ_q = c E_q²`, `c` standing for `ℏ_q / L_q²`. -/
noncomputable def qLaplacian (c : R) (E : R[T;T⁻¹] → R[T;T⁻¹]) (f : R[T;T⁻¹]) :
    R[T;T⁻¹] :=
  C c * E (E f)

/-- Squaring an operator that commutes with scalars and acts on `zⁿ` by `s`:
`c E² zⁿ = (c s²) zⁿ`. -/
theorem qLaplacian_of_eigen (c : R) {E : R[T;T⁻¹] → R[T;T⁻¹]}
    (hC : ∀ a f, E (C a * f) = C a * E f) (n : ℤ) (s : R)
    (h : E (T n) = C s * T n) : qLaplacian c E (T n) = C (c * s ^ 2) * T n := by
  rw [qLaplacian, h, hC, h]
  simp only [map_mul, map_pow]; ring

/-- **The vortex-filament `q`-Laplacian spectrum** ([`prop:vortex-filament-q-laplacian`]).

Over any commutative ring `R`, with `q` a unit and `c` a ring element standing for `ℏ_q / L_q²`:

1. a `q`-Euler operator exists: `qEuler q` is additive, commutes with scalars and satisfies
   `(q − q⁻¹) E_q = D_q − D_{q⁻¹}`;
2. if `q − q⁻¹` is a non-zero-divisor of `R`, then for **every** `q`-Euler operator `E`, the
   `q`-Laplacian `Δ_q = c E²` has each mode `z^{±k}` as an eigenvector, with eigenvalue
   `c · [k]_q²`, `[k]_q = qintOf q q⁻¹ k = q^{k−1} + q^{k−3} + ⋯ + q^{−(k−1)}`.

The eigenvalues are reached through the dilation relation (`IsQEuler.apply_T`), not by
unfolding a diagonal definition: part 2 holds for any operator satisfying the relation. -/
-- Ref: [leitner2026] prop:vortex-filament-q-laplacian
theorem vortex_filament_q_laplacian (q : Rˣ) (c : R) :
    IsQEuler q (qEuler q) ∧
    ((∀ x : R, ((q : R) - ((q⁻¹ : Rˣ) : R)) * x = 0 → x = 0) →
      ∀ E : R[T;T⁻¹] → R[T;T⁻¹], IsQEuler q E → ∀ k : ℕ,
        qLaplacian c E (T k) = C (c * qintOf (q : R) ((q⁻¹ : Rˣ) : R) k ^ 2) * T k ∧
        qLaplacian c E (T (-(k : ℤ)))
          = C (c * qintOf (q : R) ((q⁻¹ : Rˣ) : R) k ^ 2) * T (-(k : ℤ))) := by
  refine ⟨qEuler_isQEuler q, fun hreg E hE k => ⟨?_, ?_⟩⟩
  · exact qLaplacian_of_eigen c hE.map_C_mul _ _ (hE.apply_T_nat hreg k)
  · rw [qLaplacian_of_eigen c hE.map_C_mul _ _ (hE.apply_T_neg hreg k), neg_sq]

/-! ### Discreteness: distinct `|k|`, distinct eigenvalues -/

/-- In an ordered commutative ring with `q > 1` and `q qi = 1`, `k ↦ [k]_q` is strictly
increasing: `(q − qi)[k]_q = q^k − qi^k` with `q^k` increasing and `qi^k` decreasing. -/
theorem qintOf_strictMono {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qi : K} (hq : 1 < q) (hqi : q * qi = 1) : StrictMono (qintOf q qi) := by
  have hqi0 : 0 < qi := by
    by_contra h; push_neg at h; nlinarith
  have hqi1 : qi < 1 := by nlinarith
  have hd : 0 < q - qi := by linarith
  intro a b hab
  have h1 : q ^ a < q ^ b := pow_lt_pow_right₀ hq hab
  have h2 : qi ^ b ≤ qi ^ a := pow_le_pow_of_le_one hqi0.le hqi1.le hab.le
  have : (q - qi) * qintOf q qi a < (q - qi) * qintOf q qi b := by
    rw [mul_comm, qintOf_mul_sub, mul_comm, qintOf_mul_sub]; linarith
  exact lt_of_mul_lt_mul_left this hd.le

/-- **Discreteness of the spectrum**: for `q > 1` the eigenvalue map `k ↦ [k]_q²` is injective
on `ℕ`, so the modes `z^{±k}` with different `k` have different eigenvalues `c [k]_q²` whenever
`c` is a non-zero-divisor. -/
-- Ref: [leitner2026] prop:vortex-filament-q-laplacian
theorem qintOf_sq_injective {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qi : K} (hq : 1 < q) (hqi : q * qi = 1) :
    Function.Injective fun k : ℕ => qintOf q qi k ^ 2 := by
  have hm := qintOf_strictMono hq hqi
  have hnn : ∀ k, 0 ≤ qintOf q qi k := fun k => by
    simpa using hm.monotone (Nat.zero_le k)
  intro a b hab
  exact hm.injective ((pow_left_inj₀ (hnn a) (hnn b) two_ne_zero).1 hab)

end QOU.FluidDynamics.VortexFilamentQLaplacian
