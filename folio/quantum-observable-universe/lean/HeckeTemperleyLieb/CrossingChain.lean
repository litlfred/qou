import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import HeckeTemperleyLieb.BlockDeterminant
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# Chains of crossings in the algebra of one Hecke crossing

`CrossingAlg q qi` is `R[σ]/((σ - q)(σ + q⁻¹))`, free over the commutative ring `R` on `σ` and `1`,
with `σ² = (q - q⁻¹) σ + 1`. An `R`-algebra map out of it is an element killed by the quadratic
relation (`lift`, `lift_unique`). The two characters `epsSym` (`σ ↦ q`) and `epsAlt` (`σ ↦ -q⁻¹`) and
the maps `toHecke k` (`σ ↦ σ_k`) into the Hecke algebra are instances.

Left multiplication by `X = c σ + d` in the basis `(σ, 1)` is the transfer matrix
`((c h + d, c), (c, d))`, here an endomorphism of `R × R`. It has the eigenvectors `(q, 1)` and
`(-1, q)` with eigenvalues the two characters, its determinant is their product and its trace is
their sum. Everything is over a commutative ring with `q · qi = 1`; nothing is divided.
-/

namespace QOU.HeckeTemperleyLieb.CrossingChain

open QOU.LinkCarrier QOU.SchurWeyl

variable {R : Type*} [CommRing R]

/-- The crossing algebra `R[σ]/((σ - q)(σ + qi))`, `q · qi = 1`: elements `d + c σ`, `σ² = 1 + (q - qi) σ`. -/
abbrev CrossingAlg (q qi : R) : Type _ := QuadraticAlgebra R 1 (q - qi)

variable {q qi : R}

/-- The crossing `σ`. -/
def crossing (q qi : R) : CrossingAlg q qi := ⟨0, 1⟩

theorem crossing_quadratic (hqi : q * qi = 1) :
    (crossing q qi - algebraMap R _ q) * (crossing q qi + algebraMap R _ qi) = 0 := by
  rw [QuadraticAlgebra.algebraMap_eq, QuadraticAlgebra.algebraMap_eq]
  ext
  · simp [crossing]; linear_combination -hqi
  · simp [crossing]

/-- `X = c σ + d`. -/
theorem eq_smul_crossing (X : CrossingAlg q qi) : X = X.im • crossing q qi + X.re • 1 := by
  ext <;> simp [crossing, QuadraticAlgebra.re_one, QuadraticAlgebra.im_one]

section Lift

variable {B : Type*} [Ring B] [Algebra R B]

/-- An element `s` with `s² = (q - qi) s + 1` gives an algebra map `σ ↦ s`. -/
def lift (s : B) (hs : s * s = (q - qi) • s + 1) : CrossingAlg q qi →ₐ[R] B where
  toFun X := X.im • s + X.re • 1
  map_one' := by simp [QuadraticAlgebra.re_one, QuadraticAlgebra.im_one]
  map_zero' := by simp
  map_add' X Y := by simp only [QuadraticAlgebra.re_add, QuadraticAlgebra.im_add, add_smul]; abel
  map_mul' X Y := by
    simp only [QuadraticAlgebra.re_mul, QuadraticAlgebra.im_mul, add_mul, mul_add, smul_mul_assoc,
      mul_smul_comm, hs, mul_one, one_mul, smul_add, smul_smul, add_smul]
    module
  commutes' r := by
    rw [QuadraticAlgebra.algebraMap_eq, Algebra.algebraMap_eq_smul_one]; simp

theorem lift_apply (s : B) (hs : s * s = (q - qi) • s + 1) (X : CrossingAlg q qi) :
    lift s hs X = X.im • s + X.re • 1 := rfl

theorem lift_crossing (s : B) (hs : s * s = (q - qi) • s + 1) : lift s hs (crossing q qi) = s := by
  simp [lift_apply, crossing]

theorem lift_unique (s : B) (hs : s * s = (q - qi) • s + 1) (f : CrossingAlg q qi →ₐ[R] B)
    (hf : f (crossing q qi) = s) : f = lift s hs := by
  refine AlgHom.ext fun X => ?_
  conv_lhs => rw [eq_smul_crossing X]
  rw [map_add, map_smul, map_smul, map_one, hf, lift_apply]

end Lift

/-- The symmetric character `σ ↦ q`. -/
def epsSym (hqi : q * qi = 1) : CrossingAlg q qi →ₐ[R] R :=
  lift q (by rw [smul_eq_mul]; linear_combination hqi)

/-- The alternating character `σ ↦ -qi`. -/
def epsAlt (hqi : q * qi = 1) : CrossingAlg q qi →ₐ[R] R :=
  lift (-qi) (by rw [smul_eq_mul]; linear_combination hqi)

theorem epsSym_apply (hqi : q * qi = 1) (X : CrossingAlg q qi) : epsSym hqi X = X.im * q + X.re := by
  simp [epsSym, lift_apply]

theorem epsAlt_apply (hqi : q * qi = 1) (X : CrossingAlg q qi) : epsAlt hqi X = X.re - X.im * qi := by
  simp [epsAlt, lift_apply]; ring

/-- The crossing algebra on the strands `k`, `k + 1` of the Hecke algebra: `σ ↦ σ_k`. -/
noncomputable def toHecke (hqi : q * qi = 1) (n : ℕ) (k : Fin n) : CrossingAlg q qi →ₐ[R] Hecke R q qi n :=
  lift (Hecke.σ R q qi n k) (by
    have h := Hecke.σ_quadratic_qou R q qi n hqi k
    simpa [Algebra.smul_def] using h)

theorem toHecke_apply (hqi : q * qi = 1) (n : ℕ) (k : Fin n) (X : CrossingAlg q qi) :
    toHecke hqi n k X = X.im • Hecke.σ R q qi n k + X.re • 1 := rfl

/-- The Markov readout `τ_z(c σ + d) = c z + d`. -/
def markov (z : R) (X : CrossingAlg q qi) : R := X.im * z + X.re

/-- The transfer matrix `((c h + d, c), (c, d))` of `X = c σ + d`, `h = q - qi`, on columns `(u, v)`. -/
def transfer (X : CrossingAlg q qi) : Module.End R (R × R) :=
  blk ((X.im * (q - qi) + X.re) • LinearMap.id) (X.im • LinearMap.id) (X.im • LinearMap.id) (X.re • LinearMap.id)

theorem transfer_apply (X : CrossingAlg q qi) (v : R × R) :
    transfer X v = ((X.im * (q - qi) + X.re) * v.1 + X.im * v.2, X.im * v.1 + X.re * v.2) := by
  simp [transfer, blk_apply]

/-- The transfer matrix is multiplication by `X` in the basis `(σ, 1)`. -/
theorem transfer_coord (X Y : CrossingAlg q qi) : transfer X (Y.im, Y.re) = ((X * Y).im, (X * Y).re) := by
  rw [transfer_apply]
  ext <;> simp <;> ring

theorem transfer_mul (X Y : CrossingAlg q qi) : transfer (X * Y) = transfer X * transfer Y := by
  refine LinearMap.ext fun v => ?_
  obtain ⟨u, v⟩ := v
  have h := transfer_coord (X * Y) (⟨v, u⟩ : CrossingAlg q qi)
  have h1 := transfer_coord Y (⟨v, u⟩ : CrossingAlg q qi)
  have h2 := transfer_coord X (Y * ⟨v, u⟩)
  rw [Module.End.mul_apply]
  change transfer (X * Y) (u, v) = transfer X (transfer Y (u, v))
  change transfer Y (u, v) = _ at h1
  rw [h1, h2, ← mul_assoc]
  exact h

theorem transfer_one : transfer (1 : CrossingAlg q qi) = 1 := by
  refine LinearMap.ext fun v => ?_
  rw [transfer_apply]
  simp [QuadraticAlgebra.re_one, QuadraticAlgebra.im_one]

theorem transfer_prod (Xs : List (CrossingAlg q qi)) : (Xs.map transfer).prod = transfer Xs.prod := by
  induction Xs with
  | nil => simp [transfer_one]
  | cons X Xs ih => rw [List.map_cons, List.prod_cons, ih, List.prod_cons, transfer_mul]

/-! ### Eigenvectors, determinant and trace -/

theorem transfer_sym_vec (hqi : q * qi = 1) (X : CrossingAlg q qi) :
    transfer X (q, 1) = epsSym hqi X • ((q, 1) : R × R) := by
  rw [transfer_apply, epsSym_apply]
  ext <;> simp
  linear_combination -X.im * hqi

theorem transfer_alt_vec (hqi : q * qi = 1) (X : CrossingAlg q qi) :
    transfer X (-1, q) = epsAlt hqi X • ((-1, q) : R × R) := by
  rw [transfer_apply, epsAlt_apply]
  ext <;> simp
  · ring
  · linear_combination X.im * hqi

/-- In the basis `(1, 0)`, `(q, 1)` the transfer matrix is lower triangular. -/
theorem transfer_shear (hqi : q * qi = 1) (X : CrossingAlg q qi) :
    transfer X * blk 1 (q • LinearMap.id) 0 1 = blk 1 (q • LinearMap.id) 0 1 *
      blk (epsAlt hqi X • LinearMap.id) 0 (X.im • LinearMap.id) (epsSym hqi X • LinearMap.id) := by
  refine LinearMap.ext fun v => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, transfer_apply, epsSym_apply, epsAlt_apply]
  ext <;> simp [blk_apply]
  · linear_combination -X.im * v.2 * hqi
  · ring

theorem det_transfer (hqi : q * qi = 1) (X : CrossingAlg q qi) :
    (transfer X).det = epsSym hqi X * epsAlt hqi X := by
  have h := congrArg LinearMap.det (transfer_shear hqi X)
  rw [map_mul, map_mul, det_blk_shear, one_mul, mul_one, det_blk_lower] at h
  rw [h]; simp [mul_comm]

theorem trace_transfer (hqi : q * qi = 1) (X : CrossingAlg q qi) :
    LinearMap.trace R (R × R) (transfer X) = epsSym hqi X + epsAlt hqi X := by
  have h0 : LinearMap.trace R (R × R) (LinearMap.inl R R R ∘ₗ LinearMap.snd R R R) = 0 := by
    rw [LinearMap.trace_comp_comm']
    have : LinearMap.snd R R R ∘ₗ LinearMap.inl R R R = 0 := by ext; simp
    rw [this, map_zero]
  have h1 : LinearMap.trace R (R × R) (LinearMap.inr R R R ∘ₗ LinearMap.fst R R R) = 0 := by
    rw [LinearMap.trace_comp_comm']
    have : LinearMap.fst R R R ∘ₗ LinearMap.inr R R R = 0 := by ext; simp
    rw [this, map_zero]
  have e : transfer X = LinearMap.prodMap ((X.im * (q - qi) + X.re) • LinearMap.id) (X.re • LinearMap.id)
      + X.im • (LinearMap.inl R R R ∘ₗ LinearMap.snd R R R) + X.im • (LinearMap.inr R R R ∘ₗ LinearMap.fst R R R) := by
    refine LinearMap.ext fun v => ?_
    rw [transfer_apply]
    ext <;> simp [add_comm]
  rw [e, map_add, map_add, map_smul, map_smul, h0, h1, LinearMap.trace_prodMap', epsSym_apply, epsAlt_apply]
  rcases subsingleton_or_nontrivial R with _ | _
  · exact Subsingleton.elim _ _
  · simp
    ring

/-- The Markov readout from the second column of the transfer matrix. -/
theorem markov_eq (z : R) (X : CrossingAlg q qi) :
    markov z X = z * (transfer X (0, 1)).1 + (transfer X (0, 1)).2 := by
  rw [transfer_apply, markov]; simp; ring

/-! ### Restriction of a Markov trace -/

/-- A Markov trace family takes the value `z` on every generator. -/
theorem tr_σ {z : R} (T : HeckeCoset.MarkovTraceFamily R q qi z) :
    ∀ (n : ℕ) (k : Fin n), T.tr n (Hecke.σ R q qi n k) = z := by
  intro n
  induction n with
  | zero => exact fun k => k.elim0
  | succ n ih =>
    intro k
    refine Fin.lastCases ?_ (fun j => ?_) k
    · have h := T.tr_markov n 1
      rwa [map_one, one_mul, T.tr_one, mul_one] at h
    · have h := T.tr_incl n (Hecke.σ R q qi n j)
      rw [HeckeInclusion.heckeIncl_σ] at h
      rw [h, ih j]

theorem tr_toHecke (hqi : q * qi = 1) {z : R} (T : HeckeCoset.MarkovTraceFamily R q qi z) (n : ℕ) (k : Fin n)
    (X : CrossingAlg q qi) : T.tr n (toHecke hqi n k X) = markov z X := by
  rw [toHecke_apply, map_add, map_smul, map_smul, tr_σ, T.tr_one, markov]; simp

end QOU.HeckeTemperleyLieb.CrossingChain
