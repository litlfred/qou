/-
# The neutron–proton flip on the Schur–Weyl dual side: the `T⁺` round trip

Bean `qou-99qc` (which functional is `ε` in `Q_β = |ε(Δ_S)|·E₀`), route R2/R5 of
2026-11-20, label C of `docs/audits/2026-11-20-qbeta-epsilon-is-ruled-not-derived.md` §9.

## Setting

`V = K²` with basis `u` (`T³ = +½`, `K u = q u`) and `d` (`T³ = −½`, `K d = q⁻¹ d`). On
`V ⊗ V` the Jimbo matrix `Ř` (`Rc` below) satisfies `(Ř − q)(Ř + q⁻¹) = 0` and commutes with
`Δ(K) = K⊗K`, `Δ(E) = E⊗K + 1⊗E`, `Δ(F) = F⊗1 + K⁻¹⊗F` (`Rc_comm_*`). On `V^{⊗3}`,
`σ₁ = Ř⊗1`, `σ₂ = 1⊗Ř` give `H₃(q)`. Since `σᵢ` commute with `Δ²(K)`, every Hecke element
preserves each weight space (charge): this is why no braid word, the `γγ` vertex included,
changes `T³` (the label-A and label-B flips of `FlavourDoubletFourStrands` are Hecke-internal,
so they preserve charge and cannot be `n ↔ p`, which changes charge by one).

The neutron weight space `W₋` (one `u`: basis `udd, dud, ddu`) and the proton weight space
`W₊` (two `u`: `duu, udu, uud`) are each three-dimensional. `sm1, sm2` (resp. `sp1, sp2`) are
`σ₁, σ₂` restricted to `W₋` (resp. `W₊`); `Eu : W₋ → W₊` and `Fd : W₊ → W₋` are `Δ²(E)` and
`Δ²(F)` restricted. All entries were read off the `8 × 8` model (probe
`computations/probes/qbeta_r253/r2_r5_isospin_round_trip_probe.py`, 16/16 exact); this file
re-proves every relation it uses on the restricted matrices.

## What is proved (generic `[CommRing K]` with `q` a unit, `Ring.inverse` for division, no `ℝ`, no `sorry`)

* `Rc_quad`, `Rc_comm_K`, `Rc_comm_E`, `Rc_comm_F`: the Schur–Weyl commutation on `V ⊗ V`.
* `sm1_quad`, `sm2_quad`, `sm_braid` (and `sp*`): `W₋`, `W₊` are `H₃(q)`-modules.
* `Eu_sm1`, `Eu_sm2`, `Fd_sp1`, `Fd_sp2`: `T⁺`, `T⁻` intertwine the Hecke action.
* `FE_quad`: on `W₋`, `(T⁻T⁺ − [2]²)(T⁻T⁺ − 1) = 0` — eigenvalue `[2]²` on isospin `3/2`,
  `1` on isospin `½`.
* `trace_FE`, `trace_FE_J1`, `trace_FE_deltaS`, and the normalised
  `epsC_J1 : tr(T⁻T⁺ J)/tr(T⁻T⁺) = (q²+1)²/(q⁴+4q²+1) = [2]²/([2]²+2)`,
  `epsC_deltaS : tr(T⁻T⁺ Δ_S)/tr(T⁻T⁺) = −(h[2]/2)·(q²+1)²/(q⁴+4q²+1)`.
* `isospinHalf_deltaS`: the isospin-`½` part of the round trip does not see `Δ_S` at all,
  `tr(([2]² − T⁻T⁺)·T⁻T⁺·Δ_S) = 0`. With `chi21_deltaS` (`QBetaChiralityReduction`) this is
  the statement that `Δ_S` lives in the `(3)` (isospin `3/2`) block.
* `qtrace_J1`: the quantum trace over all of `V^{⊗3}` (weights `q^{2T³}`, i.e. closing every
  strand by pair creation and annihilation) gives `(q⁴+1)/(q²+1)²`, the convention-D `y₃`.

## What is NOT proved

That the decay channel's `ε` is this round trip. The file supplies one construction in which
`n → p` changes `T³` (label C); the posit is `n → p = T⁺`, and the normalisation `ε(1) = 1`
is the same convention as D, not derived. `E₀` stays posited. No number is wired.

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222 (q-Schur–Weyl duality)
-- Ref: [humphreys1990] §7.4 (Hecke algebra, generic q)
-/
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import QOU.Core.QStep

namespace QOU.QuarkState.IsospinRaisingRoundTrip

set_option linter.unusedSimpArgs false

variable {K : Type*} [CommRing K]

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back. `X ⊗ₑ Y` is the tensor product of operators on product index
types (the operator form of the Kronecker product), `ktr X` the transpose operator and
`kds X Y` the block-diagonal operator on a sum index type. -/

section Kernel

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent, hs]

end Kernel

/-- The trace of an operator on `Fin n → K`. -/
noncomputable def trace {n : ℕ} (X : Module.End K (Fin n → K)) : K :=
  LinearMap.trace K (Fin n → K) X

theorem trace_fin_three (X : Module.End K (Fin 3 → K)) :
    trace X = ent X 0 0 + ent X 1 1 + ent X 2 2 := by
  rw [trace, trace_eq_sum, Fin.sum_univ_three]


/-- `Ring.inverse a = b` from `a * b = 1`. -/
theorem inverse_eq_of_mul_eq_one' {a b : K} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-! ## `V ⊗ V`: basis `uu, ud, du, dd` -/

/-- Jimbo `Ř`: `uu ↦ q uu`, `ud ↦ du`, `du ↦ ud + h du`, `dd ↦ q dd` (columns = images). -/
noncomputable def Rc (q : K) : Module.End K (Fin 4 → K) :=
  kop ![![q, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, q - Ring.inverse q, 0], ![0, 0, 0, q]]

/-- `Δ(K) = K ⊗ K`. -/
noncomputable def dK (q : K) : Module.End K (Fin 4 → K) :=
  kop ![![q ^ 2, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, Ring.inverse q ^ 2]]

/-- `Δ(E) = E ⊗ K + 1 ⊗ E` (`E d = u`). -/
noncomputable def dE (q : K) : Module.End K (Fin 4 → K) :=
  kop ![![0, 1, q, 0], ![0, 0, 0, Ring.inverse q], ![0, 0, 0, 1], ![0, 0, 0, 0]]

/-- `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F` (`F u = d`). -/
noncomputable def dF (q : K) : Module.End K (Fin 4 → K) :=
  kop ![![0, 0, 0, 0], ![Ring.inverse q, 0, 0, 0], ![1, 0, 0, 0], ![0, 1, q, 0]]

section VV

variable {q : K} (hq : IsUnit q)
include hq

theorem Rc_quad : (Rc q - q • 1) * (Rc q + Ring.inverse q • 1) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Rc, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_four, ent_one]
  · linear_combination (-1) * e
  · linear_combination (-1) * e

theorem Rc_comm_K : Rc q * dK q = dK q * Rc q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Rc, dK, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_four]
  · ring
  · ring

theorem Rc_comm_E : Rc q * dE q = dE q * Rc q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Rc, dE, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_four]
  · linear_combination (1) * e
  · linear_combination (-1) * e

theorem Rc_comm_F : Rc q * dF q = dF q * Rc q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Rc, dF, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_four]
  · linear_combination (-1) * e
  · linear_combination (1) * e

end VV

/-! ## The neutron and proton weight spaces of `V^{⊗3}` -/

/-- `σ₁` on `W₋` (basis `udd, dud, ddu`). -/
noncomputable def sm1 (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![0, 1, 0], ![1, q - Ring.inverse q, 0], ![0, 0, q]]
/-- `σ₂` on `W₋`. -/
noncomputable def sm2 (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![q, 0, 0], ![0, 0, 1], ![0, 1, q - Ring.inverse q]]
/-- `σ₁` on `W₊` (basis `duu, udu, uud`). -/
noncomputable def sp1 (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![q - Ring.inverse q, 1, 0], ![1, 0, 0], ![0, 0, q]]
/-- `σ₂` on `W₊`. -/
noncomputable def sp2 (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![q, 0, 0], ![0, q - Ring.inverse q, 1], ![0, 1, 0]]
/-- `T⁺ = Δ²(E) : W₋ → W₊`, the neutron-to-proton flip. -/
noncomputable def Eu (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![0, 1, q], ![1, 0, 1], ![Ring.inverse q, 1, 0]]
/-- `T⁻ = Δ²(F) : W₊ → W₋`. -/
noncomputable def Fd (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![0, 1, Ring.inverse q], ![1, 0, 1], ![q, 1, 0]]

/-- `h = q − q⁻¹`. -/
noncomputable def hh (q : K) : K := QStep.stepTwo q (Ring.inverse q)
/-- `[2] = q + q⁻¹`. -/
noncomputable def b2 (q : K) : K := q + Ring.inverse q

/-- `Δ_S = 𝓑_n − 𝓑_p` on `W₋`, with `𝓑_p = σ₁(σ₂ − h/2)`, `𝓑_n = (σ₁ − h/2)(σ₂ − h)`. -/
noncomputable def deltaS (q : K) : Module.End K (Fin 3 → K) :=
  (sm1 q - (hh q * Ring.inverse 2) • 1) * (sm2 q - hh q • 1) -
    sm1 q * (sm2 q - (hh q * Ring.inverse 2) • 1)

/-- The chirality grading `J = (σ₁ + σ₁⁻¹)/[2] = (2σ₁ − h)/[2]` on `W₋`. -/
noncomputable def J1m (q : K) : Module.End K (Fin 3 → K) :=
  Ring.inverse (b2 q) • ((2 : K) • sm1 q - hh q • 1)
/-- The same on `W₊`. -/
noncomputable def J1p (q : K) : Module.End K (Fin 3 → K) :=
  Ring.inverse (b2 q) • ((2 : K) • sp1 q - hh q • 1)

/-- `q² + 1 = [2]·q`, so it is a unit when `[2]` is. -/
theorem isUnit_sq_add_one {q : K} (hq : IsUnit q) (hb : IsUnit (b2 q)) : IsUnit (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have h : q ^ 2 + 1 = b2 q * q := by unfold b2; linear_combination (-1 : K) * e
  rw [h]; exact hb.mul hq

section Weight

variable {q : K} (hq : IsUnit q)
include hq

theorem sm1_quad : (sm1 q - q • 1) * (sm1 q + Ring.inverse q • 1) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sm1, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ent_one]
  · linear_combination (-1) * e
  · linear_combination (-1) * e

theorem sm2_quad : (sm2 q - q • 1) * (sm2 q + Ring.inverse q • 1) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sm2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ent_one]
  · linear_combination (-1) * e
  · linear_combination (-1) * e

theorem sm_braid : sm1 q * sm2 q * sm1 q = sm2 q * sm1 q * sm2 q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sm1, sm2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three]
  · ring
  · ring
  · linear_combination (q - Ring.inverse q) * e

theorem sp1_quad : (sp1 q - q • 1) * (sp1 q + Ring.inverse q • 1) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sp1, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ent_one]
  · linear_combination (-1) * e
  · linear_combination (-1) * e

theorem sp2_quad : (sp2 q - q • 1) * (sp2 q + Ring.inverse q • 1) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sp2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ent_one]
  · linear_combination (-1) * e
  · linear_combination (-1) * e

theorem sp_braid : sp1 q * sp2 q * sp1 q = sp2 q * sp1 q * sp2 q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [sp1, sp2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three]
  · linear_combination (-q + Ring.inverse q) * e
  · ring
  · ring

/-- `T⁺` intertwines `σ₁`. -/
theorem Eu_sm1 : Eu q * sm1 q = sp1 q * Eu q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Eu, sm1, sp1, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three]
  · linear_combination (1) * e
  · linear_combination (-1) * e

/-- `T⁺` intertwines `σ₂`. -/
theorem Eu_sm2 : Eu q * sm2 q = sp2 q * Eu q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Eu, sm2, sp2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three]
  · linear_combination (-1) * e
  · linear_combination (1) * e

/-- `T⁻` intertwines `σ₁`. -/
theorem Fd_sp1 : Fd q * sp1 q = sm1 q * Fd q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Fd, sm1, sp1, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three]
  · linear_combination (1) * e
  · linear_combination (-1) * e

/-- `T⁻` intertwines `σ₂`. -/
theorem Fd_sp2 : Fd q * sp2 q = sm2 q * Fd q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Fd, sm2, sp2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three]
  · linear_combination (-1) * e
  · linear_combination (1) * e

/-- On `W₋`, `T⁻T⁺` has eigenvalues `[2]²` (isospin `3/2`) and `1` (isospin `½`). -/
theorem FE_quad :
    (Fd q * Eu q - (b2 q) ^ 2 • 1) * (Fd q * Eu q - 1) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Fd, Eu, b2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ent_one]
  · linear_combination (-q*Ring.inverse q - 2*Ring.inverse q^2 - 1) * e
  · linear_combination (-q - 2*Ring.inverse q) * e
  · linear_combination (-1) * e
  · linear_combination (-q - 2*Ring.inverse q) * e
  · linear_combination (-2) * e
  · linear_combination (-2*q - Ring.inverse q) * e
  · linear_combination (-1) * e
  · linear_combination (-2*q - Ring.inverse q) * e
  · linear_combination (-2*q^2 - q*Ring.inverse q - 1) * e

/-- `Δ_S = (h²/2) − (h/2)(σ₁ + σ₂)` on `W₋`, written out. -/
theorem deltaS_eq (h2 : IsUnit (2 : K)) :
    deltaS q = kop ![![-(hh q) * Ring.inverse (2 * q), -(hh q) * Ring.inverse 2, 0], ![-(hh q) * Ring.inverse 2, 0, -(hh q) * Ring.inverse 2], ![0, -(hh q) * Ring.inverse 2, -(hh q) * q * Ring.inverse 2]] := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold deltaS sm1 sm2 hh QStep.stepTwo
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_sub, ent_smul, ent_one, Fin.sum_univ_three, Ring.mul_inverse_rev]
  · ring
  · linear_combination (-(q - Ring.inverse q)*(2*Ring.inverse 2 - 1)) * e
      + (q*Ring.inverse q*(q - Ring.inverse q)) * e2
  · linear_combination (-(q - Ring.inverse q)*(2*Ring.inverse 2 - 1)) * e
      + (q*Ring.inverse q*(q - Ring.inverse q)) * e2
  · linear_combination (-(q - Ring.inverse q)^2*(2*Ring.inverse 2 - 1)*(q*Ring.inverse q
      + 1)) * e + (q^2*Ring.inverse q^2*(q - Ring.inverse q)^2) * e2
  · ring
  · ring
  · linear_combination (-q*(q - Ring.inverse q)*(2*Ring.inverse 2 - 1)) * e
      + (q^2*Ring.inverse q*(q - Ring.inverse q)) * e2

theorem trace_FE : trace (Fd q * Eu q) = (q ^ 4 + 4 * q ^ 2 + 1) * Ring.inverse (q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [trace_fin_three]
  simp [Fd, Eu, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ← Ring.inverse_pow]
  · linear_combination (-(q^2 + 4)*(q*Ring.inverse q + 1)) * e

theorem trace_FE_J1 (hb : IsUnit (b2 q)) :
    trace (Fd q * Eu q * J1m q) = (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  have eb := Ring.mul_inverse_cancel _ hb
  unfold b2 at eb
  simp only [trace_fin_three]
  simp [Fd, Eu, J1m, sm1, hh, QStep.stepTwo, b2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero,
    Fin.sum_univ_three, ent_one, ← Ring.inverse_pow]
  · linear_combination (-q^7*Ring.inverse q^4*Ring.inverse (q
      + Ring.inverse q) - q^6*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)
      + q^6*Ring.inverse q^4 - q^6*Ring.inverse q^3*Ring.inverse (q
      + Ring.inverse q) - 3*q^5*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
      + q^5*Ring.inverse q^3 - q^5*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q) - 2*q^4*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)
      + 2*q^4*Ring.inverse q^4 - 3*q^4*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
      + q^4*Ring.inverse q^2 - q^4*Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) - 3*q^3*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
      + 2*q^3*Ring.inverse q^3 - 3*q^3*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q) - q^3*Ring.inverse (q
      + Ring.inverse q) - q^2*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)
      + q^2*Ring.inverse q^4 - 3*q^2*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
      + 2*q^2*Ring.inverse q^2 - 3*q^2*Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) - q*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
      + q*Ring.inverse q^3 - 3*q*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q) - 2*q*Ring.inverse (q
      + Ring.inverse q) - Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
      + Ring.inverse q^2 - 4*Ring.inverse q*Ring.inverse (q + Ring.inverse q)) * e
      + (q^3*Ring.inverse q^5*(q^2 + 1)^2) * eb

theorem trace_FE_deltaS (h2 : IsUnit (2 : K)) :
    trace (Fd q * Eu q * deltaS q) =
      -(hh q * b2 q * Ring.inverse 2) * ((q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 2)) := by
  have e := Ring.mul_inverse_cancel q hq
  rw [deltaS_eq hq h2]
  simp only [trace_fin_three]
  simp [Fd, Eu, hh, QStep.stepTwo, b2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, Ring.mul_inverse_rev,
    ← Ring.inverse_pow]
  · linear_combination (Ring.inverse 2*(q - Ring.inverse q)*(q
      + Ring.inverse q)*(q^3*Ring.inverse q + q^2 + 2*q*Ring.inverse q + 3)) * e

/-- `[ (D q⁻²) ]⁻¹ = q² D⁻¹` for a unit `D`. -/
theorem inverse_mul_inverse_sq (hD : IsUnit (q ^ 4 + 4 * q ^ 2 + 1)) :
    Ring.inverse ((q ^ 4 + 4 * q ^ 2 + 1) * Ring.inverse (q ^ 2)) =
      q ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel _ (hq.pow 2)
  have eD := Ring.mul_inverse_cancel _ hD
  apply inverse_eq_of_mul_eq_one'
  linear_combination (Ring.inverse (q ^ 2) * q ^ 2) * eD + e

/-- **Label C, the normalised `T⁺` round trip, on the chirality grading.** -/
theorem epsC_J1 (hb : IsUnit (b2 q)) (hD : IsUnit (q ^ 4 + 4 * q ^ 2 + 1)) :
    trace (Fd q * Eu q * J1m q) * Ring.inverse (trace (Fd q * Eu q)) =
      (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1) := by
  rw [trace_FE_J1 hq hb, trace_FE hq, inverse_mul_inverse_sq hq hD]
  have e := Ring.mul_inverse_cancel _ (hq.pow 2)
  linear_combination ((q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1)) * e

/-- **Label C on `Δ_S`**: `ε_C(Δ_S) = −(h[2]/2)·y₃^C`. -/
theorem epsC_deltaS (h2 : IsUnit (2 : K)) (hD : IsUnit (q ^ 4 + 4 * q ^ 2 + 1)) :
    trace (Fd q * Eu q * deltaS q) * Ring.inverse (trace (Fd q * Eu q)) =
      -(hh q * b2 q * Ring.inverse 2) *
        ((q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1)) := by
  rw [trace_FE_deltaS hq h2, trace_FE hq, inverse_mul_inverse_sq hq hD]
  have e := Ring.mul_inverse_cancel _ (hq.pow 2)
  linear_combination (-(hh q * b2 q * Ring.inverse 2) *
    ((q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1))) * e

/-- The proton side gives the same: `tr_{W₊}(T⁺T⁻ J)/tr_{W₊}(T⁺T⁻) = y₃^C`. -/
theorem epsC_J1_from_p (hb : IsUnit (b2 q)) (hD : IsUnit (q ^ 4 + 4 * q ^ 2 + 1)) :
    trace (Eu q * Fd q * J1p q) * Ring.inverse (trace (Eu q * Fd q)) =
      (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1) := by
  have h1 : trace (Eu q * Fd q * J1p q) = (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 2) := by
    have e := Ring.mul_inverse_cancel q hq
    have eb := Ring.mul_inverse_cancel _ hb
    unfold b2 at eb
    simp only [trace_fin_three]
    simp [Fd, Eu, J1p, sp1, hh, QStep.stepTwo, b2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero,
      Fin.sum_univ_three, ent_one, ← Ring.inverse_pow]
    · linear_combination (-q^7*Ring.inverse q^4*Ring.inverse (q
        + Ring.inverse q) - q^6*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)
        + q^6*Ring.inverse q^4 - q^6*Ring.inverse q^3*Ring.inverse (q
        + Ring.inverse q) - 3*q^5*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
        + q^5*Ring.inverse q^3 - q^5*Ring.inverse q^2*Ring.inverse (q
        + Ring.inverse q) - 2*q^4*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)
        + 2*q^4*Ring.inverse q^4 - 3*q^4*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
        + q^4*Ring.inverse q^2 - q^4*Ring.inverse q*Ring.inverse (q
        + Ring.inverse q) - 3*q^3*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
        + 2*q^3*Ring.inverse q^3 - 3*q^3*Ring.inverse q^2*Ring.inverse (q
        + Ring.inverse q) - q^3*Ring.inverse (q
        + Ring.inverse q) - q^2*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)
        + q^2*Ring.inverse q^4 - 3*q^2*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
        + 2*q^2*Ring.inverse q^2 - 3*q^2*Ring.inverse q*Ring.inverse (q
        + Ring.inverse q) - q*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
        + q*Ring.inverse q^3 - 3*q*Ring.inverse q^2*Ring.inverse (q
        + Ring.inverse q) - 4*q*Ring.inverse (q
        + Ring.inverse q) - Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
        + Ring.inverse q^2 - 2*Ring.inverse q*Ring.inverse (q + Ring.inverse q)) * e
        + (q^3*Ring.inverse q^5*(q^2 + 1)^2) * eb
  have h2 : trace (Eu q * Fd q) = (q ^ 4 + 4 * q ^ 2 + 1) * Ring.inverse (q ^ 2) := by
    have e := Ring.mul_inverse_cancel q hq
    simp only [trace_fin_three]
    simp [Fd, Eu, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ← Ring.inverse_pow]
    · linear_combination (-(q^2 + 4)*(q*Ring.inverse q + 1)) * e
  rw [h1, h2, inverse_mul_inverse_sq hq hD]
  have e := Ring.mul_inverse_cancel _ (hq.pow 2)
  linear_combination ((q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 4 * q ^ 2 + 1)) * e

/-- **The isospin-`½` part of the round trip does not see `Δ_S`.** -/
theorem isospinHalf_deltaS (h2 : IsUnit (2 : K)) :
    trace (((b2 q) ^ 2 • 1 - Fd q * Eu q) * (Fd q * Eu q) * deltaS q) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [deltaS_eq hq h2]
  simp only [trace_fin_three]
  simp [Fd, Eu, hh, QStep.stepTwo, b2, ent_mul, ent_kop, ent_sub, ent_add, ent_smul, ent_zero, Fin.sum_univ_three, ent_one,
    Ring.mul_inverse_rev]
  · linear_combination (-Ring.inverse 2*(q - Ring.inverse q)*(q
      + Ring.inverse q)*(2*q^2 - q*Ring.inverse q + 2*Ring.inverse q^2 + 10)) * e

/-- The quantum trace over all of `V^{⊗3}`, weights `q^{2T³}`: `uuu` and `ddd` are lines on
which every `σ` acts by `q`, so `J = 1` there. -/
noncomputable def qtr (xuuu : K) (Xp Xm : Module.End K (Fin 3 → K)) (xddd : K) : K :=
  q ^ 3 * xuuu + q * trace Xp + Ring.inverse q * trace Xm + Ring.inverse q ^ 3 * xddd

omit hq in
/-- On `uuu` the grading `J = (2q − h)/[2]` is `1`. -/
theorem J_on_top (hb : IsUnit (b2 q)) : Ring.inverse (b2 q) * (2 * q - hh q) = 1 := by
  unfold hh
  rw [show 2 * q - QStep.stepTwo q (Ring.inverse q) = b2 q by
    unfold b2 QStep.stepTwo; ring]
  exact Ring.inverse_mul_cancel _ hb

theorem trace_J1m (hb : IsUnit (b2 q)) : trace (J1m q) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have eb := Ring.mul_inverse_cancel _ hb
  unfold b2 at eb
  simp only [trace_fin_three]
  simp [J1m, sm1, hh, QStep.stepTwo, b2, ent_kop, ent_sub, ent_smul, ent_one]
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * eb

theorem trace_J1p (hb : IsUnit (b2 q)) : trace (J1p q) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have eb := Ring.mul_inverse_cancel _ hb
  unfold b2 at eb
  simp only [trace_fin_three]
  simp [J1p, sp1, hh, QStep.stepTwo, b2, ent_kop, ent_sub, ent_smul, ent_one]
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * eb

/-- **The full quantum trace is convention D**: closing every strand (pair creation and
annihilation) gives `y₃ = (q⁴+1)/(q²+1)²`, the ruled label-A value. -/
theorem qtrace_J1 (hb : IsUnit (b2 q)) :
    qtr (q := q) 1 (J1p q) (J1m q) 1 * Ring.inverse (qtr (q := q) 1 1 1 1) =
      (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  have eb := Ring.mul_inverse_cancel _ hb
  have h1 : trace (1 : Module.End K (Fin 3 → K)) = 3 := by
    simp [trace_fin_three, ent_one]; norm_num
  have hd : Ring.inverse (qtr (q := q) 1 1 1 1) = Ring.inverse (b2 q) ^ 3 := by
    apply inverse_eq_of_mul_eq_one'
    simp only [qtr]; rw [h1]; unfold b2 at eb ⊢
    · linear_combination (-q^5*Ring.inverse q^2*Ring.inverse (q
        + Ring.inverse q)^3 - 3*q^4*Ring.inverse q^3*Ring.inverse (q
        + Ring.inverse q)^3 - q^4*Ring.inverse q*Ring.inverse (q
        + Ring.inverse q)^3 - 3*q^3*Ring.inverse q^4*Ring.inverse (q
        + Ring.inverse q)^3 - 3*q^3*Ring.inverse q^2*Ring.inverse (q
        + Ring.inverse q)^3 - q^3*Ring.inverse (q
        + Ring.inverse q)^3 - q^2*Ring.inverse q^5*Ring.inverse (q
        + Ring.inverse q)^3 - 3*q^2*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)^3
        + q^2*Ring.inverse q^2 - 3*q^2*Ring.inverse q*Ring.inverse (q
        + Ring.inverse q)^3 - q*Ring.inverse q^4*Ring.inverse (q
        + Ring.inverse q)^3 - 3*q*Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)^3
        + q*Ring.inverse q - 3*q*Ring.inverse (q
        + Ring.inverse q)^3 - Ring.inverse q^3*Ring.inverse (q
        + Ring.inverse q)^3 - 3*Ring.inverse q*Ring.inverse (q + Ring.inverse q)^3 + 1) * e
        + (q^3*Ring.inverse q^3*(q^2*Ring.inverse (q + Ring.inverse q)^2
        + 2*q*Ring.inverse q*Ring.inverse (q + Ring.inverse q)^2 + q*Ring.inverse (q
        + Ring.inverse q) + Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)^2
        + Ring.inverse q*Ring.inverse (q + Ring.inverse q) + 1)) * eb
  have hr : Ring.inverse ((q ^ 2 + 1) ^ 2) = Ring.inverse (b2 q) ^ 2 * Ring.inverse q ^ 2 := by
    apply inverse_eq_of_mul_eq_one'
    unfold b2 at eb ⊢
    · linear_combination (-2*q^2*Ring.inverse q^2*Ring.inverse (q
        + Ring.inverse q)^2 - q*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)^2
        + q*Ring.inverse q - Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)^2 + 1) * e
        + (q^2*Ring.inverse q^2*(q*Ring.inverse (q + Ring.inverse q)
        + Ring.inverse q*Ring.inverse (q + Ring.inverse q) + 1)) * eb
  rw [hd, hr]
  simp only [qtr]; rw [trace_J1p hq hb, trace_J1m hq hb]
  unfold b2 at eb ⊢
  · linear_combination (-Ring.inverse (q
      + Ring.inverse q)^2*(q^7*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
      + q^6*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q) - q^6*Ring.inverse q^4
      + q^6*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
      + q^5*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q) - q^5*Ring.inverse q^3
      + q^5*Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)
      + q^4*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q) - q^4*Ring.inverse q^2
      + q^4*Ring.inverse q*Ring.inverse (q + Ring.inverse q)
      + q^3*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
      + q^3*Ring.inverse q^2*Ring.inverse (q + Ring.inverse q) + q^3*Ring.inverse (q
      + Ring.inverse q) + q^2*Ring.inverse q^5*Ring.inverse (q
      + Ring.inverse q) - q^2*Ring.inverse q^4 + q^2*Ring.inverse q^3*Ring.inverse (q
      + Ring.inverse q) + q^2*Ring.inverse q*Ring.inverse (q + Ring.inverse q)
      + q*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q) - q*Ring.inverse q^3
      + q*Ring.inverse q^2*Ring.inverse (q + Ring.inverse q) + q*Ring.inverse (q
      + Ring.inverse q) + Ring.inverse q^3*Ring.inverse (q + Ring.inverse q) - Ring.inverse q^2
      + Ring.inverse q*Ring.inverse (q + Ring.inverse q))) * e
      + (q^3*Ring.inverse q^5*Ring.inverse (q + Ring.inverse q)^2*(q^4 + 1)) * eb

end Weight

end QOU.QuarkState.IsospinRaisingRoundTrip
