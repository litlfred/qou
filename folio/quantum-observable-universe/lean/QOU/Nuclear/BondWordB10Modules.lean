import QOU.Nuclear.BondWordB10Levels
import QOU.Nuclear.BondWordB10Signs
import QOU.Core.HeckeBlockTLHecke41
import QOU.Core.HeckeBlockTLHecke51

/-!
# The `B10` characters on one to four strands, and `(4,1)`, `(5,1)`

Bean `qou-qfnb`. The characters of the two-row shapes `(m)`, `(1,1)`, `(2,1)`, `(3,1)`, `(2,2)`,
`(4,1)` and `(5,1)`, evaluated on the deuteron with bond word `B10` or its reverse after the
conditional expectation onto `H_m(q)`. The numerators are the polynomials of `BondWordB10Signs`.

* `(m)` is the character with `σ_i ↦ q`, and `(1,1)` the one with `σ_0 ↦ -q⁻¹`.
* `(m-1,1)` is the Temperley–Lieb module with one cup, `σ_i = q - E_i` (`e2x*`, `e3x*`, and
  `tlE*D3`, `tlE*S6D4` of the corpus). For `(4,1)` and `(5,1)` it is Young's seminormal form, with
  the same trace on every element (`rep41_seminormal`, `rep51_seminormal`).
* `(2,2)` is `(2,1)` pulled back along `σ_2 ↦ σ_0`.

Everything is over a commutative ring with `q · qi = 1`; only `z (q² + 1) = q³` is assumed of `z`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordB10Characters

open QOU.KernelOperator QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.Mass QOU.Mass.BondCubicTL QOU.Mass.BondCubicTL6

variable {R : Type*} [CommRing R] (q qi : R)
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false

/-- `ent_kop` for a `Matrix`. -/
theorem ent_kop_matrix {n : ℕ} (M : Matrix (Fin n) (Fin n) R) (i j : Fin n) :
    ent (kop M) i j = M i j := ent_kop M i j

local macro "tl_ring" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_
             simp only [ent_mul, ent_smul, ent_kop, ent_kop_matrix]
             fin_cases i <;> fin_cases j <;>
               simp [ent_mul, ent_smul, ent_kop, Fin.sum_univ_succ, $ls,*]))

local macro "kernel_ring" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_
             fin_cases i <;> fin_cases j <;>
               simp [ent_mul, ent_kop, Fin.sum_univ_succ, $ls,*] <;> ring))

/-- `E_0` on the one-cup module of 3 strands. -/
def e2x0 : Fin 2 → Fin 2 → R := ![![q + qi, 1], ![0, 0]]

/-- `E_1` on the one-cup module of 3 strands. -/
def e2x1 : Fin 2 → Fin 2 → R := ![![0, 0], ![1, q + qi]]

theorem m21sq0 : kop (e2x0 q qi) * kop (e2x0 q qi) = (q + qi) • kop (e2x0 q qi) := by
  tl_ring [e2x0]

theorem m21p01 : kop (e2x0 q qi) * kop (e2x1 q qi) = kop (![![1, q + qi], ![0, 0]]) := by
  tl_ring [e2x0, e2x1]

theorem m21b01 : kop (e2x0 q qi) * kop (e2x1 q qi) * kop (e2x0 q qi) = kop (e2x0 q qi) := by
  rw [m21p01]; tl_ring [e2x0]

theorem m21sq1 : kop (e2x1 q qi) * kop (e2x1 q qi) = (q + qi) • kop (e2x1 q qi) := by
  tl_ring [e2x1]

theorem m21p10 : kop (e2x1 q qi) * kop (e2x0 q qi) = kop (![![0, 0], ![q + qi, 1]]) := by
  tl_ring [e2x1, e2x0]

theorem m21b10 : kop (e2x1 q qi) * kop (e2x0 q qi) * kop (e2x1 q qi) = kop (e2x1 q qi) := by
  rw [m21p10]; tl_ring [e2x1]

/-- `σ_i = q - E_i`. -/
def m21g (i : Fin 2) : Module.End R (Fin 2 → R) :=
  q • 1 - kop (![e2x0 q qi, e2x1 q qi] i)

theorem m21quad (i : Fin 2) :
    m21g q qi i * m21g q qi i = (q - qi) • m21g q qi i + (q * qi) • 1 := by
  have tl := @quad_of_tl R _ q qi (Module.End R (Fin 2 → R)) _ _
  fin_cases i
  exacts [tl (m21sq0 ..), tl (m21sq1 ..)]

variable {q qi} in
theorem m21braid (hq : q * qi = 1) (i : Fin 2) (hi : (i : ℕ) + 1 < 2) :
    m21g q qi i * m21g q qi ⟨(i : ℕ) + 1, hi⟩ * m21g q qi i =
      m21g q qi ⟨(i : ℕ) + 1, hi⟩ * m21g q qi i * m21g q qi ⟨(i : ℕ) + 1, hi⟩ := by
  fin_cases i
  · exact braid_of_tl hq (m21sq0 ..) (m21sq1 ..) (m21b01 ..) (m21b10 ..)
  · exact absurd hi (by decide)

theorem m21comm (i j : Fin 2) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    m21g q qi i * m21g q qi j = m21g q qi j * m21g q qi i := by
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)

variable {q qi} in
/-- The representation of `H_3(q)` on this module. -/
def m21rep (hq : q * qi = 1) : Hecke R q qi 2 →ₐ[R] Module.End R (Fin 2 → R) :=
  Hecke.lift R q qi 2 (m21g q qi) (m21quad q qi) (m21braid hq) (m21comm q qi)

/-- `q σ_0`. -/
def m21T0 (q : R) : Fin 2 → Fin 2 → R :=
  ![![-1, -q],
    ![0, q ^ 2]]

variable {q qi} in
theorem m21T0_eq (hq : q * qi = 1) : m21rep hq (T q qi 2 0) = kop (m21T0 q) := by
  rw [T, map_smul, show m21rep hq (Hecke.σ R q qi 2 0) = m21g q qi 0 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [m21g, ent_sub, ent_smul, ent_one, ent_kop, e2x0, m21T0] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

/-- `q σ_1`. -/
def m21T1 (q : R) : Fin 2 → Fin 2 → R :=
  ![![q ^ 2, 0],
    ![-q, -1]]

/-- `q σ_1 - (q² - 1)`. -/
def m21U1 (q : R) : Fin 2 → Fin 2 → R :=
  ![![1, 0],
    ![-q, -q ^ 2]]

variable {q qi} in
theorem m21T1_eq (hq : q * qi = 1) : m21rep hq (T q qi 2 1) = kop (m21T1 q) := by
  rw [T, map_smul, show m21rep hq (Hecke.σ R q qi 2 1) = m21g q qi 1 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [m21g, ent_sub, ent_smul, ent_one, ent_kop, e2x1, m21T1] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m21U1_eq : kop (m21T1 q) - (q ^ 2 - 1) • 1 = kop (m21U1 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m21T1, m21U1] <;> ring

/-- A partial product. -/
def m21V1 (q : R) : Fin 2 → Fin 2 → R :=
  ![![q ^ 2 - 1, q ^ 3],
    ![-q ^ 3, -q ^ 4]]

theorem m21V1_eq : kop (m21T0 q) * kop (m21U1 q) = kop (m21V1 q) := by
  kernel_ring [m21T0, m21U1, m21V1]

/-- A partial product. -/
def m21V2 (q : R) : Fin 2 → Fin 2 → R :=
  ![![-q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3],
    ![q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6]]

theorem m21V2_eq : kop (m21V1 q) * kop (m21V1 q) = kop (m21V2 q) := by
  kernel_ring [m21V1, m21V1, m21V2]

/-- A partial product. -/
def m21V3 (q : R) : Fin 2 → Fin 2 → R :=
  ![![q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 -
      2 * q ^ 5 + q ^ 3],
    ![-q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6]]

theorem m21V3_eq : kop (m21V2 q) * kop (m21V1 q) = kop (m21V3 q) := by
  kernel_ring [m21V2, m21V1, m21V3]

variable {q qi} in
theorem m21V_eq (hq : q * qi = 1) : m21rep hq (vT q qi 2 (by omega)) ^ 3 = kop (m21V3 q) := by
  have h0 : m21rep hq (T q qi 2 ⟨0, by omega⟩) = kop (m21T0 q) := m21T0_eq hq
  have h1 : m21rep hq (T q qi 2 ⟨1, by omega⟩) = kop (m21T1 q) := m21T1_eq hq
  rw [vT, map_mul, map_sub, map_smul, map_one, h0, h1, m21U1_eq, m21V1_eq, pow_succ, pow_two,
      m21V2_eq,
    m21V3_eq]

/-- A partial product. -/
def m21A1 (q : R) : Fin 2 → Fin 2 → R :=
  ![![q ^ 8 - q ^ 6 + 2 * q ^ 4 - q ^ 2, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3],
    ![-q ^ 9 + q ^ 7 - q ^ 5, q ^ 12 - 2 * q ^ 10 + q ^ 8 - q ^ 6]]

theorem m21A1_eq : kop (m21V3 q) * kop (m21T1 q) = kop (m21A1 q) := by
  kernel_ring [m21V3, m21T1, m21A1]

/-- A partial product. -/
def m21A0 (q : R) : Fin 2 → Fin 2 → R :=
  ![![-q ^ 10 + 2 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1, q ^ 13 - 3 * q ^ 11 +
      4 * q ^ 9 - 5 * q ^ 7 + 4 * q ^ 5 - 3 * q ^ 3 + q],
    ![q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, -q ^ 14 + 3 * q ^ 12 - 3 * q ^ 10 +
      3 * q ^ 8 - 2 * q ^ 6 + q ^ 4]]

theorem m21A0_eq : kop (m21V3 q) * kop (m21T0 q) = kop (m21A0 q) := by
  kernel_ring [m21V3, m21T0, m21A0]

/-- A partial product. -/
def m21A10 (q : R) : Fin 2 → Fin 2 → R :=
  ![![-q ^ 8 + q ^ 6 - 2 * q ^ 4 + q ^ 2, -q ^ 13 + 2 * q ^ 11 - 3 * q ^ 9 + 3 * q ^ 7 -
      3 * q ^ 5 + q ^ 3],
    ![q ^ 9 - q ^ 7 + q ^ 5, q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + q ^ 6]]

theorem m21A10_eq : kop (m21A1 q) * kop (m21T0 q) = kop (m21A10 q) := by
  kernel_ring [m21A1, m21T0, m21A10]

/-- A partial product. -/
def m21A01 (q : R) : Fin 2 → Fin 2 → R :=
  ![![-q ^ 14 + 2 * q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - q ^ 6, -q ^ 13 + 3 * q ^ 11 - 4 * q ^ 9 +
      5 * q ^ 7 - 4 * q ^ 5 + 3 * q ^ 3 - q],
    ![q ^ 15 - 2 * q ^ 13 + q ^ 11 - q ^ 9, q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 +
      2 * q ^ 6 - q ^ 4]]

theorem m21A01_eq : kop (m21A0 q) * kop (m21T1 q) = kop (m21A01 q) := by
  kernel_ring [m21A0, m21T1, m21A01]

/-- A partial product. -/
def m21A101 (q : R) : Fin 2 → Fin 2 → R :=
  ![![q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + q ^ 6, q ^ 13 - 2 * q ^ 11 + 3 * q ^ 9 -
      3 * q ^ 7 + 3 * q ^ 5 - q ^ 3],
    ![-q ^ 15 + 2 * q ^ 13 - q ^ 11 + q ^ 9, -q ^ 14 + 2 * q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - q ^ 6]]

theorem m21A101_eq : kop (m21A10 q) * kop (m21T1 q) = kop (m21A101 q) := by
  kernel_ring [m21A10, m21T1, m21A101]

theorem m21trV3 : LinearMap.trace R _ (kop (m21V3 q)) = -q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 +
      4 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m21V3]
  try ring

theorem m21trA1 : LinearMap.trace R _ (kop (m21A1 q)) = q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 -
      2 * q ^ 6 + 2 * q ^ 4 - q ^ 2 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m21A1]
  try ring

theorem m21trA0 : LinearMap.trace R _ (kop (m21A0 q)) = -q ^ 14 + 3 * q ^ 12 - 4 * q ^ 10 +
      5 * q ^ 8 - 5 * q ^ 6 + 4 * q ^ 4 - 3 * q ^ 2 + 1 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m21A0]
  try ring

theorem m21trA10 : LinearMap.trace R _ (kop (m21A10 q)) = q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 -
      3 * q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + q ^ 2 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m21A10]
  try ring

theorem m21trA01 : LinearMap.trace R _ (kop (m21A01 q)) = -q ^ 12 + q ^ 10 - q ^ 8 + q ^ 6 -
      q ^ 4 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m21A01]
  try ring

theorem m21trA101 : LinearMap.trace R _ (kop (m21A101 q)) = 0 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m21A101]
  try ring

/-- `E_0` on the one-cup module of 4 strands. -/
def e3x0 : Fin 3 → Fin 3 → R := ![![q + qi, 1, 0], ![0, 0, 0], ![0, 0, 0]]

/-- `E_1` on the one-cup module of 4 strands. -/
def e3x1 : Fin 3 → Fin 3 → R := ![![0, 0, 0], ![1, q + qi, 1], ![0, 0, 0]]

/-- `E_2` on the one-cup module of 4 strands. -/
def e3x2 : Fin 3 → Fin 3 → R := ![![0, 0, 0], ![0, 0, 0], ![0, 1, q + qi]]

theorem m31sq0 : kop (e3x0 q qi) * kop (e3x0 q qi) = (q + qi) • kop (e3x0 q qi) := by
  tl_ring [e3x0]

theorem m31p01 : kop (e3x0 q qi) * kop (e3x1 q qi) = kop (![![1, q + qi, 1], ![0, 0, 0], ![0, 0,
      0]]) := by
  tl_ring [e3x0, e3x1]

theorem m31b01 : kop (e3x0 q qi) * kop (e3x1 q qi) * kop (e3x0 q qi) = kop (e3x0 q qi) := by
  rw [m31p01]; tl_ring [e3x0]

theorem m31sq1 : kop (e3x1 q qi) * kop (e3x1 q qi) = (q + qi) • kop (e3x1 q qi) := by
  tl_ring [e3x1]

theorem m31p10 : kop (e3x1 q qi) * kop (e3x0 q qi) = kop (![![0, 0, 0], ![q + qi, 1, 0], ![0, 0,
      0]]) := by
  tl_ring [e3x1, e3x0]

theorem m31b10 : kop (e3x1 q qi) * kop (e3x0 q qi) * kop (e3x1 q qi) = kop (e3x1 q qi) := by
  rw [m31p10]; tl_ring [e3x1]

theorem m31p12 : kop (e3x1 q qi) * kop (e3x2 q qi) = kop (![![0, 0, 0], ![0, 1, q + qi], ![0, 0,
      0]]) := by
  tl_ring [e3x1, e3x2]

theorem m31b12 : kop (e3x1 q qi) * kop (e3x2 q qi) * kop (e3x1 q qi) = kop (e3x1 q qi) := by
  rw [m31p12]; tl_ring [e3x1]

theorem m31sq2 : kop (e3x2 q qi) * kop (e3x2 q qi) = (q + qi) • kop (e3x2 q qi) := by
  tl_ring [e3x2]

theorem m31p21 : kop (e3x2 q qi) * kop (e3x1 q qi) = kop (![![0, 0, 0], ![0, 0, 0], ![1, q + qi,
      1]]) := by
  tl_ring [e3x2, e3x1]

theorem m31b21 : kop (e3x2 q qi) * kop (e3x1 q qi) * kop (e3x2 q qi) = kop (e3x2 q qi) := by
  rw [m31p21]; tl_ring [e3x2]

theorem m31c20 : kop (e3x2 q qi) * kop (e3x0 q qi) = kop (e3x0 q qi) * kop (e3x2 q qi) := by
  tl_ring [e3x2, e3x0]

/-- `σ_i = q - E_i`. -/
def m31g (i : Fin 3) : Module.End R (Fin 3 → R) :=
  q • 1 - kop (![e3x0 q qi, e3x1 q qi, e3x2 q qi] i)

theorem m31quad (i : Fin 3) :
    m31g q qi i * m31g q qi i = (q - qi) • m31g q qi i + (q * qi) • 1 := by
  have tl := @quad_of_tl R _ q qi (Module.End R (Fin 3 → R)) _ _
  fin_cases i
  exacts [tl (m31sq0 ..), tl (m31sq1 ..), tl (m31sq2 ..)]

variable {q qi} in
theorem m31braid (hq : q * qi = 1) (i : Fin 3) (hi : (i : ℕ) + 1 < 3) :
    m31g q qi i * m31g q qi ⟨(i : ℕ) + 1, hi⟩ * m31g q qi i =
      m31g q qi ⟨(i : ℕ) + 1, hi⟩ * m31g q qi i * m31g q qi ⟨(i : ℕ) + 1, hi⟩ := by
  fin_cases i
  · exact braid_of_tl hq (m31sq0 ..) (m31sq1 ..) (m31b01 ..) (m31b10 ..)
  · exact braid_of_tl hq (m31sq1 ..) (m31sq2 ..) (m31b12 ..) (m31b21 ..)
  · exact absurd hi (by decide)

theorem m31comm (i j : Fin 3) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    m31g q qi i * m31g q qi j = m31g q qi j * m31g q qi i := by
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)
  exacts [comm_of_tl q (m31c20 ..)]

variable {q qi} in
/-- The representation of `H_4(q)` on this module. -/
def m31rep (hq : q * qi = 1) : Hecke R q qi 3 →ₐ[R] Module.End R (Fin 3 → R) :=
  Hecke.lift R q qi 3 (m31g q qi) (m31quad q qi) (m31braid hq) (m31comm q qi)

/-- `q σ_0`. -/
def m31T0 (q : R) : Fin 3 → Fin 3 → R :=
  ![![-1, -q, 0],
    ![0, q ^ 2, 0],
    ![0, 0, q ^ 2]]

variable {q qi} in
theorem m31T0_eq (hq : q * qi = 1) : m31rep hq (T q qi 3 0) = kop (m31T0 q) := by
  rw [T, map_smul, show m31rep hq (Hecke.σ R q qi 3 0) = m31g q qi 0 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [m31g, ent_sub, ent_smul, ent_one, ent_kop, e3x0, m31T0] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

/-- `q σ_1`. -/
def m31T1 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 2, 0, 0],
    ![-q, -1, -q],
    ![0, 0, q ^ 2]]

/-- `q σ_1 - (q² - 1)`. -/
def m31U1 (q : R) : Fin 3 → Fin 3 → R :=
  ![![1, 0, 0],
    ![-q, -q ^ 2, -q],
    ![0, 0, 1]]

variable {q qi} in
theorem m31T1_eq (hq : q * qi = 1) : m31rep hq (T q qi 3 1) = kop (m31T1 q) := by
  rw [T, map_smul, show m31rep hq (Hecke.σ R q qi 3 1) = m31g q qi 1 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [m31g, ent_sub, ent_smul, ent_one, ent_kop, e3x1, m31T1] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m31U1_eq : kop (m31T1 q) - (q ^ 2 - 1) • 1 = kop (m31U1 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m31T1, m31U1] <;> ring

/-- `q σ_2`. -/
def m31T2 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 2, 0, 0],
    ![0, q ^ 2, 0],
    ![0, -q, -1]]

/-- `q σ_2 - (q² - 1)`. -/
def m31U2 (q : R) : Fin 3 → Fin 3 → R :=
  ![![1, 0, 0],
    ![0, 1, 0],
    ![0, -q, -q ^ 2]]

variable {q qi} in
theorem m31T2_eq (hq : q * qi = 1) : m31rep hq (T q qi 3 2) = kop (m31T2 q) := by
  rw [T, map_smul, show m31rep hq (Hecke.σ R q qi 3 2) = m31g q qi 2 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [m31g, ent_sub, ent_smul, ent_one, ent_kop, e3x2, m31T2] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m31U2_eq : kop (m31T2 q) - (q ^ 2 - 1) • 1 = kop (m31U2 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m31T2, m31U2] <;> ring

/-- A partial product. -/
def m31V1 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 2 - 1, q ^ 3, q ^ 2],
    ![-q ^ 3, -q ^ 4, -q ^ 3],
    ![0, 0, q ^ 2]]

theorem m31V1_eq : kop (m31T0 q) * kop (m31U1 q) = kop (m31V1 q) := by
  kernel_ring [m31T0, m31U1, m31V1]

/-- A partial product. -/
def m31V2 (q : R) : Fin 3 → Fin 3 → R :=
  ![![-q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + 2 * q ^ 4 - q ^ 2],
    ![q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, q ^ 7 - 2 * q ^ 5],
    ![0, 0, q ^ 4]]

theorem m31V2_eq : kop (m31V1 q) * kop (m31V1 q) = kop (m31V2 q) := by
  kernel_ring [m31V1, m31V1, m31V2]

/-- A partial product. -/
def m31V3 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 -
      2 * q ^ 5 + q ^ 3, q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2],
    ![-q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6,
      -q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5],
    ![0, 0, q ^ 6]]

theorem m31V3_eq : kop (m31V2 q) * kop (m31V1 q) = kop (m31V3 q) := by
  kernel_ring [m31V2, m31V1, m31V3]

variable {q qi} in
theorem m31V_eq (hq : q * qi = 1) : m31rep hq (vT q qi 3 (by omega)) ^ 3 = kop (m31V3 q) := by
  have h0 : m31rep hq (T q qi 3 ⟨0, by omega⟩) = kop (m31T0 q) := m31T0_eq hq
  have h1 : m31rep hq (T q qi 3 ⟨1, by omega⟩) = kop (m31T1 q) := m31T1_eq hq
  rw [vT, map_mul, map_sub, map_smul, map_one, h0, h1, m31U1_eq, m31V1_eq, pow_succ, pow_two,
      m31V2_eq,
    m31V3_eq]

/-- A partial product. -/
def m31A1 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 8 - q ^ 6 + 2 * q ^ 4 - q ^ 2, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3,
      -q ^ 10 + 2 * q ^ 8 - q ^ 6],
    ![-q ^ 9 + q ^ 7 - q ^ 5, q ^ 12 - 2 * q ^ 10 + q ^ 8 - q ^ 6, q ^ 11 - 2 * q ^ 9],
    ![0, 0, q ^ 8]]

theorem m31A1_eq : kop (m31V3 q) * kop (m31T1 q) = kop (m31A1 q) := by
  kernel_ring [m31V3, m31T1, m31A1]

/-- A partial product. -/
def m31A2 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 12 - 2 * q ^ 10 + 3 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - q ^ 2, q ^ 13 - 3 * q ^ 11 +
      5 * q ^ 9 - 6 * q ^ 7 + 4 * q ^ 5 - q ^ 3, -q ^ 10 + 3 * q ^ 8 - 4 * q ^ 6 + 3 * q ^ 4 -
      q ^ 2],
    ![-q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - q ^ 5, -q ^ 14 + 3 * q ^ 12 - 4 * q ^ 10 +
      4 * q ^ 8 - q ^ 6, q ^ 11 - 3 * q ^ 9 + 3 * q ^ 7 - q ^ 5],
    ![0, -q ^ 7, -q ^ 6]]

theorem m31A2_eq : kop (m31V3 q) * kop (m31T2 q) = kop (m31A2 q) := by
  kernel_ring [m31V3, m31T2, m31A2]

/-- A partial product. -/
def m31A12 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4, -q ^ 13 + 3 * q ^ 11 - 4 * q ^ 9 + 3 * q ^ 7 - q ^ 5,
      q ^ 10 - 2 * q ^ 8 + q ^ 6],
    ![-q ^ 11 + q ^ 9 - q ^ 7, q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - q ^ 8, -q ^ 11 + 2 * q ^ 9],
    ![0, -q ^ 9, -q ^ 8]]

theorem m31A12_eq : kop (m31A1 q) * kop (m31T2 q) = kop (m31A12 q) := by
  kernel_ring [m31A1, m31T2, m31A12]

/-- A partial product. -/
def m31A21 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 12 - 2 * q ^ 10 + 3 * q ^ 8 - q ^ 6, -q ^ 13 + 3 * q ^ 11 - 5 * q ^ 9 + 6 * q ^ 7 -
      4 * q ^ 5 + q ^ 3, -q ^ 14 + 2 * q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - q ^ 6],
    ![-q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9, q ^ 14 - 3 * q ^ 12 + 4 * q ^ 10 - 4 * q ^ 8 + q ^ 6,
      q ^ 15 - 2 * q ^ 13 + q ^ 11 - q ^ 9],
    ![q ^ 8, q ^ 7, 0]]

theorem m31A21_eq : kop (m31A2 q) * kop (m31T1 q) = kop (m31A21 q) := by
  kernel_ring [m31A2, m31T1, m31A21]

/-- A partial product. -/
def m31A121 (q : R) : Fin 3 → Fin 3 → R :=
  ![![q ^ 14 - 2 * q ^ 12 + 3 * q ^ 10 - q ^ 8, q ^ 13 - 3 * q ^ 11 + 4 * q ^ 9 - 3 * q ^ 7 +
      q ^ 5, q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + q ^ 6],
    ![-q ^ 15 + 2 * q ^ 13 - 2 * q ^ 11, -q ^ 14 + 3 * q ^ 12 - 3 * q ^ 10 + q ^ 8, -q ^ 15 +
      2 * q ^ 13 - q ^ 11 + q ^ 9],
    ![q ^ 10, q ^ 9, 0]]

theorem m31A121_eq : kop (m31A12 q) * kop (m31T1 q) = kop (m31A121 q) := by
  kernel_ring [m31A12, m31T1, m31A121]

theorem m31trV3 : LinearMap.trace R _ (kop (m31V3 q)) = -q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 +
      5 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m31V3]
  try ring

theorem m31trA1 : LinearMap.trace R _ (kop (m31A1 q)) = q ^ 12 - 2 * q ^ 10 + 3 * q ^ 8 -
      2 * q ^ 6 + 2 * q ^ 4 - q ^ 2 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m31A1]
  try ring

theorem m31trA2 : LinearMap.trace R _ (kop (m31A2 q)) = -q ^ 14 + 4 * q ^ 12 - 6 * q ^ 10 +
      7 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - q ^ 2 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m31A2]
  try ring

theorem m31trA12 : LinearMap.trace R _ (kop (m31A12 q)) = q ^ 14 - 3 * q ^ 12 + 4 * q ^ 10 -
      3 * q ^ 8 + 2 * q ^ 6 - q ^ 4 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m31A12]
  try ring

theorem m31trA21 : LinearMap.trace R _ (kop (m31A21 q)) = q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 -
      q ^ 8 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m31A21]
  try ring

theorem m31trA121 : LinearMap.trace R _ (kop (m31A121 q)) = q ^ 12 := by
  rw [trace_eq_sum]
  simp [ent_kop, Fin.sum_univ_succ, m31A121]
  try ring

/-! ## The characters -/

section Chars
variable {q qi}

/-- The character `(n+1)` of `H_{n+1}(q)`: every generator acts as `q`. -/
def symR (q qi : R) (n : ℕ) : Hecke R q qi n →ₐ[R] R :=
  Hecke.lift R q qi n (fun _ => q) (fun _ => by simp only [smul_eq_mul]; ring) (fun _ _ => rfl)
    (fun _ _ _ => rfl)

theorem symR_T (n : ℕ) (i : Fin n) : symR q qi n (T q qi n i) = q ^ 2 := by
  rw [T, map_smul, show symR q qi n (Hecke.σ R q qi n i) = q from Hecke.lift_σ .., smul_eq_mul, sq]

/-- The character `(1,1)` of `H₂(q)`: the generator acts as `-q⁻¹`. -/
def sgnR (q qi : R) : Hecke R q qi 1 →ₐ[R] R :=
  Hecke.lift R q qi 1 (fun _ => -qi) (fun _ => by simp only [smul_eq_mul]; ring)
    (fun _ _ => rfl) (fun _ _ _ => rfl)

theorem sgnR_T (hq : q * qi = 1) : sgnR q qi (T q qi 1 0) = -1 := by
  rw [T, map_smul, show sgnR q qi (Hecke.σ R q qi 1 0) = -qi from Hecke.lift_σ .., smul_eq_mul]
  linear_combination -hq

theorem symR_vT (n : ℕ) (h : 1 < n) : symR q qi n (vT q qi n h) = q ^ 2 := by
  simp only [vT, map_mul, map_sub, map_smul, map_one, symR_T, smul_eq_mul]; ring

/-- The representation `(2,2)` of `H₄(q)`: `(2,1)` pulled back along `σ_2 ↦ σ_0`. -/
def rep22 (hq : q * qi = 1) : Hecke R q qi 3 →ₐ[R] Module.End R (Fin 2 → R) :=
  Hecke.lift R q qi 3 ![m21g q qi 0, m21g q qi 1, m21g q qi 0]
    (by
      intro i
      fin_cases i
      exacts [m21quad q qi 0, m21quad q qi 1, m21quad q qi 0])
    (by
      intro i hi
      fin_cases i
      · exact m21braid hq 0 (by decide)
      · exact (m21braid hq 0 (by decide)).symm
      · exact absurd hi (by decide))
    (by
      intro i j h
      fin_cases i <;> fin_cases j <;> first | exact absurd h (by decide) | rfl)

theorem rep22_T (hq : q * qi = 1) :
    rep22 hq (T q qi 3 0) = kop (m21T0 q) ∧ rep22 hq (T q qi 3 1) = kop (m21T1 q) ∧
      rep22 hq (T q qi 3 2) = kop (m21T0 q) := by
  have h : ∀ i, rep22 hq (Hecke.σ R q qi 3 i) = ![m21g q qi 0, m21g q qi 1, m21g q qi 0] i :=
    fun i => Hecke.lift_σ ..
  have g : ∀ i, m21rep hq (Hecke.σ R q qi 2 i) = m21g q qi i := fun i => Hecke.lift_σ ..
  refine ⟨?_, ?_, ?_⟩
  · rw [← m21T0_eq hq, T, T, map_smul, map_smul, h, g]; rfl
  · rw [← m21T1_eq hq, T, T, map_smul, map_smul, h, g]; rfl
  · rw [← m21T0_eq hq, T, T, map_smul, map_smul, h, g]; rfl

theorem rep22_vT (hq : q * qi = 1) :
    rep22 hq (vT q qi 3 (by omega)) ^ 3 = kop (m21V3 q) := by
  obtain ⟨h0, h1, -⟩ := rep22_T hq
  change (rep22 hq (T q qi 3 0 * (T q qi 3 1 - (q ^ 2 - 1) • 1))) ^ 3 = _
  rw [map_mul, map_sub, map_smul, map_one, h0, h1, m21U1_eq, m21V1_eq, pow_succ, pow_two,
    m21V2_eq, m21V3_eq]

/-- The `(2,1)` character of `H₃(q)`. -/
noncomputable def char21 (hq : q * qi = 1) (x : Hecke R q qi 2) : R :=
  LinearMap.trace R _ (m21rep hq x)
/-- The `(3,1)` character of `H₄(q)`. -/
noncomputable def char31 (hq : q * qi = 1) (x : Hecke R q qi 3) : R :=
  LinearMap.trace R _ (m31rep hq x)
/-- The `(2,2)` character of `H₄(q)`. -/
noncomputable def char22 (hq : q * qi = 1) (x : Hecke R q qi 3) : R :=
  LinearMap.trace R _ (rep22 hq x)

theorem smul_char {c x : R} {n : ℕ} {ρ : Hecke R q qi n →ₗ[R] R} {X Y : Hecke R q qi n} (h : c • X = x • Y) :
    c * ρ X = x * ρ Y := by
  simpa only [map_smul, smul_eq_mul] using congrArg ρ h

theorem char21_of (hq : q * qi = 1) (a b : R) :
    char21 hq (vT q qi 2 (by omega) ^ 3 * (a • 1 + b • T q qi 2 1)) =
      a * (-q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1) +
      b * (q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - 2 * q ^ 6 + 2 * q ^ 4 - q ^ 2) := by
  rw [char21, map_mul, map_pow, m21V_eq hq, map_add, map_smul, map_smul, map_one, m21T1_eq hq,
      mul_add,
    mul_smul_comm, mul_smul_comm, mul_one, m21A1_eq, map_add, map_smul, map_smul, m21trV3, m21trA1]
  rfl

theorem char31_of (hq : q * qi = 1) (y : Fin 6 → R) :
    char31 hq (vT q qi 3 (by omega) ^ 3 * ev3 (T q qi 3 1) (T q qi 3 2) y) =
      y 0 * (-q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 + 5 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1) +
      y 1 * (q ^ 12 - 2 * q ^ 10 + 3 * q ^ 8 - 2 * q ^ 6 + 2 * q ^ 4 - q ^ 2) +
      y 2 * (-q ^ 14 + 4 * q ^ 12 - 6 * q ^ 10 + 7 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - q ^ 2) +
      y 3 * (q ^ 14 - 3 * q ^ 12 + 4 * q ^ 10 - 3 * q ^ 8 + 2 * q ^ 6 - q ^ 4) +
      y 4 * (q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - q ^ 8) +
      y 5 * (q ^ 12) := by
  have h1 : m31rep hq (T q qi 3 1) = _ := m31T1_eq hq
  have h2 : m31rep hq (T q qi 3 2) = _ := m31T2_eq hq
  have hv : m31rep hq (vT q qi 3 (by omega)) ^ 3 = _ := m31V_eq hq
  rw [char31, map_mul, map_pow, hv]
  simp only [ev3, map_add, map_smul, map_mul, map_one, h1, h2, mul_add, mul_smul_comm, mul_one,
      ← mul_assoc,
    m31A1_eq, m31A2_eq, m31A12_eq, m31A21_eq, m31A121_eq, m31trV3, m31trA1, m31trA2, m31trA12,
      m31trA21, m31trA121, smul_eq_mul]

theorem char22_of (hq : q * qi = 1) (y : Fin 6 → R) :
    char22 hq (vT q qi 3 (by omega) ^ 3 * ev3 (T q qi 3 1) (T q qi 3 2) y) =
      y 0 * (-q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1) +
      y 1 * (q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - 2 * q ^ 6 + 2 * q ^ 4 - q ^ 2) +
      y 2 * (-q ^ 14 + 3 * q ^ 12 - 4 * q ^ 10 + 5 * q ^ 8 - 5 * q ^ 6 + 4 * q ^ 4 - 3 * q ^ 2 +
      1) +
      y 3 * (q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 3 * q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + q ^ 2) +
      y 4 * (-q ^ 12 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4) +
      y 5 * (0) := by
  have h1 : rep22 hq (T q qi 3 1) = _ := (rep22_T hq).2.1
  have h2 : rep22 hq (T q qi 3 2) = _ := (rep22_T hq).2.2
  have hv : rep22 hq (vT q qi 3 (by omega)) ^ 3 = _ := rep22_vT hq
  rw [char22, map_mul, map_pow, hv]
  simp only [ev3, map_add, map_smul, map_mul, map_one, h1, h2, mul_add, mul_smul_comm, mul_one,
      ← mul_assoc,
    m21A1_eq, m21A0_eq, m21A10_eq, m21A01_eq, m21A101_eq, m21trV3, m21trA1, m21trA0, m21trA10,
      m21trA01, m21trA101, smul_eq_mul]

theorem x3_b10 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 3) • x3 q qi z (b10 q qi 5 (by omega)) =
      q ^ 4 • (vT q qi 2 (by omega) ^ 3 * (ba (q ^ 2) • 1 + bb (q ^ 2) • T q qi 2 1)) := by
  rw [← ba_eq, ← bb_eq]
  exact x3_of hq hz (x4_b10 hq hz)

theorem x2_b10 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 4) • x2 q qi z (b10 q qi 5 (by omega)) =
      q ^ 4 • (bal (q ^ 2) • 1 + bbe (q ^ 2) • T q qi 1 0) := by
  rw [← bal_eq, ← bbe_eq]
  exact x2_of hq hz (x3_b10 hq hz)

theorem x1_b10 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 5) • x1 q qi z (b10 q qi 5 (by omega)) =
      (q ^ 4 * ((q ^ 2 + 1) * bal (q ^ 2) + (q ^ 2) ^ 2 * bbe (q ^ 2))) • 1 :=
  x1_of hz (x2_b10 hq hz)

/-- The `(1)` character, `B10`. -/
theorem closed_b1 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 4 * ((q ^ 2 + 1) ^ 5 * symR q qi 0 (x1 q qi z (b10 q qi 5 (by omega)))) = nb1 (q ^ 2) := by
  have h := congrArg (symR q qi 0).toLinearMap (x1_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 0 _ = _ • symR q qi 0 _ at h
  simp only [map_smul, map_one, smul_eq_mul] at h
  refine unscale hq 20 4 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [bal, bbe, nb1]; ring

/-- The `(2)` character, `B10`. -/
theorem closed_b2 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * ((q ^ 2 + 1) ^ 4 * symR q qi 1 (x2 q qi z (b10 q qi 5 (by omega)))) = nb2 (q ^ 2) := by
  have h := congrArg (symR q qi 1).toLinearMap (x2_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 1 _ = _ • symR q qi 1 _ at h
  simp only [map_smul, map_add, map_one, symR_T, smul_eq_mul] at h
  refine unscale hq 22 2 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [bal, bbe, nb2]; ring

/-- The `(1,1)` character, `B10`. -/
theorem closed_b11 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 6 * ((q ^ 2 + 1) ^ 4 * sgnR q qi (x2 q qi z (b10 q qi 5 (by omega)))) = nb11 (q ^ 2) := by
  have h := congrArg (sgnR q qi).toLinearMap (x2_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • sgnR q qi _ = _ • sgnR q qi _ at h
  simp only [map_smul, map_add, map_one, sgnR_T hq, smul_eq_mul] at h
  refine unscale hq 18 6 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [bal, bbe, nb11]; ring

/-- The `(3)` character, `B10`. -/
theorem closed_b3 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 0 * ((q ^ 2 + 1) ^ 3 * symR q qi 2 (x3 q qi z (b10 q qi 5 (by omega)))) = nb3 (q ^ 2) := by
  have h := congrArg (symR q qi 2).toLinearMap (x3_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 2 _ = _ • symR q qi 2 _ at h
  simp only [map_smul, map_add, map_mul, map_pow, map_one, symR_T, symR_vT, smul_eq_mul] at h
  refine unscale hq 24 0 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [ba, bb, nb3]; ring

/-- The `(2,1)` character, `B10`. -/
theorem closed_b21 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 6 * ((q ^ 2 + 1) ^ 3 * char21 hq (x3 q qi z (b10 q qi 5 (by omega)))) = nb21 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m21rep hq).toLinearMap) (x3_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • char21 hq _ = _ • char21 hq _ at h
  rw [char21_of hq, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 18 6 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [ba, bb, nb21]; ring

/-- The `(4)` character, `B10`. -/
theorem closed_b4 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * ((q ^ 2 + 1) ^ 2 * symR q qi 3 (x4 q qi z (b10 q qi 5 (by omega)))) = nb4 (q ^ 2) := by
  have h := congrArg (symR q qi 3).toLinearMap (x4_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 3 _ = _ • symR q qi 3 _ at h
  simp only [ev3, map_smul, map_add, map_mul, map_pow, map_one, symR_T, symR_vT, smul_eq_mul] at h
  refine unscale hq 22 2 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by simp [bY, nb4]; ring

/-- The `(3,1)` character, `B10`. -/
theorem closed_b31 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 8 * ((q ^ 2 + 1) ^ 2 * char31 hq (x4 q qi z (b10 q qi 5 (by omega)))) = nb31 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m31rep hq).toLinearMap) (x4_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • char31 hq _ = _ • char31 hq _ at h
  rw [char31_of hq, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 16 8 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by simp [bY, nb31]; ring

/-- The `(2,2)` character, `B10`. -/
theorem closed_b22 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 10 * ((q ^ 2 + 1) ^ 2 * char22 hq (x4 q qi z (b10 q qi 5 (by omega)))) = nb22 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (rep22 hq).toLinearMap) (x4_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • char22 hq _ = _ • char22 hq _ at h
  rw [char22_of hq, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 14 10 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by simp [bY, nb22]; ring

theorem x3_b10rev (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 3) • x3 q qi z (b10rev q qi 5 (by omega)) =
      q ^ 2 • (vT q qi 2 (by omega) ^ 3 * (ca (q ^ 2) • 1 + cb (q ^ 2) • T q qi 2 1)) := by
  rw [← ca_eq, ← cb_eq]
  exact x3_of hq hz (x4_b10rev hq hz)

theorem x2_b10rev (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 4) • x2 q qi z (b10rev q qi 5 (by omega)) =
      q ^ 2 • (cal (q ^ 2) • 1 + cbe (q ^ 2) • T q qi 1 0) := by
  rw [← cal_eq, ← cbe_eq]
  exact x2_of hq hz (x3_b10rev hq hz)

theorem x1_b10rev (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 5) • x1 q qi z (b10rev q qi 5 (by omega)) =
      (q ^ 2 * ((q ^ 2 + 1) * cal (q ^ 2) + (q ^ 2) ^ 2 * cbe (q ^ 2))) • 1 :=
  x1_of hz (x2_b10rev hq hz)

/-- The `(1)` character, reverse word. -/
theorem closed_c1 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 12 * ((q ^ 2 + 1) ^ 5 * symR q qi 0 (x1 q qi z (b10rev q qi 5 (by omega)))) =
      nc1 (q ^ 2) := by
  have h := congrArg (symR q qi 0).toLinearMap (x1_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 0 _ = _ • symR q qi 0 _ at h
  simp only [map_smul, map_one, smul_eq_mul] at h
  refine unscale hq 12 12 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [cal, cbe, nc1]; ring

/-- The `(2)` character, reverse word. -/
theorem closed_c2 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 8 * ((q ^ 2 + 1) ^ 4 * symR q qi 1 (x2 q qi z (b10rev q qi 5 (by omega)))) = nc2 (q ^ 2) :=
      by
  have h := congrArg (symR q qi 1).toLinearMap (x2_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 1 _ = _ • symR q qi 1 _ at h
  simp only [map_smul, map_add, map_one, symR_T, smul_eq_mul] at h
  refine unscale hq 16 8 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [cal, cbe, nc2]; ring

/-- The `(1,1)` character, reverse word. -/
theorem closed_c11 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 14 * ((q ^ 2 + 1) ^ 4 * sgnR q qi (x2 q qi z (b10rev q qi 5 (by omega)))) = nc11 (q ^ 2) :=
      by
  have h := congrArg (sgnR q qi).toLinearMap (x2_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • sgnR q qi _ = _ • sgnR q qi _ at h
  simp only [map_smul, map_add, map_one, sgnR_T hq, smul_eq_mul] at h
  refine unscale hq 10 14 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [cal, cbe, nc11]; ring

/-- The `(3)` character, reverse word. -/
theorem closed_c3 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 8 * ((q ^ 2 + 1) ^ 3 * symR q qi 2 (x3 q qi z (b10rev q qi 5 (by omega)))) = nc3 (q ^ 2) :=
      by
  have h := congrArg (symR q qi 2).toLinearMap (x3_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 2 _ = _ • symR q qi 2 _ at h
  simp only [map_smul, map_add, map_mul, map_pow, map_one, symR_T, symR_vT, smul_eq_mul] at h
  refine unscale hq 16 8 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [ca, cb, nc3]; ring

/-- The `(2,1)` character, reverse word. -/
theorem closed_c21 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 14 * ((q ^ 2 + 1) ^ 3 * char21 hq (x3 q qi z (b10rev q qi 5 (by omega)))) = nc21 (q ^ 2) :=
      by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m21rep hq).toLinearMap) (x3_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • char21 hq _ = _ • char21 hq _ at h
  rw [char21_of hq, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 10 14 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [ca, cb, nc21]; ring

/-- The `(4)` character, reverse word. -/
theorem closed_c4 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 6 * ((q ^ 2 + 1) ^ 2 * symR q qi 3 (x4 q qi z (b10rev q qi 5 (by omega)))) = nc4 (q ^ 2) :=
      by
  have h := congrArg (symR q qi 3).toLinearMap (x4_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • symR q qi 3 _ = _ • symR q qi 3 _ at h
  simp only [ev3, map_smul, map_add, map_mul, map_pow, map_one, symR_T, symR_vT, smul_eq_mul] at h
  refine unscale hq 18 6 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by simp [cY, nc4]; ring

/-- The `(3,1)` character, reverse word. -/
theorem closed_c31 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 14 * ((q ^ 2 + 1) ^ 2 * char31 hq (x4 q qi z (b10rev q qi 5 (by omega)))) = nc31 (q ^ 2) :=
      by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m31rep hq).toLinearMap) (x4_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • char31 hq _ = _ • char31 hq _ at h
  rw [char31_of hq, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 10 14 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by simp [cY, nc31]; ring

/-- The `(2,2)` character, reverse word. -/
theorem closed_c22 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 10 * ((q ^ 2 + 1) ^ 2 * char22 hq (x4 q qi z (b10rev q qi 5 (by omega)))) = nc22 (q ^ 2) :=
      by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (rep22 hq).toLinearMap) (x4_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • char22 hq _ = _ • char22 hq _ at h
  rw [char22_of hq, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 14 10 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by simp [cY, nc22]; ring

end Chars

/-! ## 4. The deuteron on five and on six strands -/

variable {q qi} in
theorem five_b10 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1)) • condExp q qi z 4 (free6 q qi * b10 q qi 5 (by omega)) =
      q ^ 4 • (vT q qi 4 (by omega) ^ 3 * (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) *
        wB (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) := by
  rw [← incl_b10, ← mul_smul_comm, ← b10_wB hq, mul_smul_comm, ← x5_eq hq hz, smul_smul]
  congr 1
  ring

variable {q qi} in
theorem five_b10rev (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1)) • condExp q qi z 4 (free6 q qi * b10rev q qi 5 (by omega)) =
      q ^ 2 • (vT q qi 4 (by omega) ^ 3 * (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) *
        wC (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) := by
  rw [← incl_b10rev, ← mul_smul_comm, ← b10rev_wC hq, mul_smul_comm, ← x5_eq hq hz, smul_smul]
  congr 1
  ring

/-- `q² V(3)` on six strands. -/
def yT (q qi : R) : Hecke R q qi 5 := T q qi 5 3 * (T q qi 5 4 - (q ^ 2 - 1) • 1)

variable {q qi} in
theorem free6_eq (hq : q * qi = 1) :
    q ^ 12 • free6 q qi = vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 := by
  have h0 : q ^ 2 • vtx q qi 5 0 (by omega) = vT q qi 5 (by omega) := smul_vtx hq 5 0 (by omega)
  have h3 : q ^ 2 • vtx q qi 5 3 (by omega) = yT q qi := smul_vtx hq 5 3 (by omega)
  rw [← h0, ← h3, smul_pow, smul_pow, smul_mul_smul_comm, free6]
  congr 1
  ring

variable {q qi} in
/-- The `B10` deuteron on six strands, in the normalised generators. -/
theorem six_b10 (hq : q * qi = 1) :
    q ^ 24 • (free6 q qi * b10 q qi 5 (by omega)) =
      q ^ 4 • (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 *
        wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) := by
  have h := vtx_wB (f := T q qi 5 1) (s := T q qi 5 3) (T_quad hq 5 2)
  have h1 : q ^ 2 • vtx q qi 5 1 (by omega) = T q qi 5 1 * (T q qi 5 2 - (q ^ 2 - 1) • 1) :=
    smul_vtx hq 5 1 (by omega)
  have h2 : q ^ 2 • vtx q qi 5 2 (by omega) = T q qi 5 2 * (T q qi 5 3 - (q ^ 2 - 1) • 1) :=
    smul_vtx hq 5 2 (by omega)
  have hb : q ^ 12 • b10 q qi 5 (by omega) =
      q ^ 4 • wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3) := by
    rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, ← h, ← h1, ← h2, b10, smul_pow, smul_mul_smul_comm, smul_pow]
    congr 1
    ring
  rw [← free6_eq hq, ← mul_smul_comm (_ : R) (q ^ 12 • free6 q qi), ← hb, smul_mul_smul_comm]
  congr 1
  ring

variable {q qi} in
/-- The deuteron of the reverse word on six strands, in the normalised generators. -/
theorem six_b10rev (hq : q * qi = 1) :
    q ^ 24 • (free6 q qi * b10rev q qi 5 (by omega)) =
      q ^ 2 • (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 *
        wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) := by
  have h := vtx_wC (f := T q qi 5 1) (s := T q qi 5 3) (T_quad hq 5 2)
  have h1 : q ^ 2 • vtx q qi 5 1 (by omega) = T q qi 5 1 * (T q qi 5 2 - (q ^ 2 - 1) • 1) :=
    smul_vtx hq 5 1 (by omega)
  have h2 : q ^ 2 • vtx q qi 5 2 (by omega) = T q qi 5 2 * (T q qi 5 3 - (q ^ 2 - 1) • 1) :=
    smul_vtx hq 5 2 (by omega)
  have hb : q ^ 12 • b10rev q qi 5 (by omega) =
      q ^ 2 • wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3) := by
    rw [← h, ← h1, ← h2, b10rev, smul_pow, smul_mul_smul_comm, smul_pow]
    congr 1
    ring
  rw [← free6_eq hq, ← mul_smul_comm (_ : R) (q ^ 12 • free6 q qi), ← hb, smul_mul_smul_comm]
  congr 1
  ring

/-! ## 5. The one-cup module of five strands, `(4,1)` -/

theorem m41sq0 : kop (tlE1D3 q qi) * kop (tlE1D3 q qi) = (q + qi) • kop (tlE1D3 q qi) := by
  tl_ring [tlE1D3]

theorem m41p01 : kop (tlE1D3 q qi) * kop (tlE2D3 q qi) =
    kop (![![1, q + qi, 1, 0], ![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0]]) := by
  tl_ring [tlE1D3, tlE2D3]

theorem m41b01 :
    kop (tlE1D3 q qi) * kop (tlE2D3 q qi) * kop (tlE1D3 q qi) = kop (tlE1D3 q qi) := by
  rw [m41p01]; tl_ring [tlE1D3]

theorem m41sq1 : kop (tlE2D3 q qi) * kop (tlE2D3 q qi) = (q + qi) • kop (tlE2D3 q qi) := by
  tl_ring [tlE2D3]

theorem m41p10 : kop (tlE2D3 q qi) * kop (tlE1D3 q qi) =
    kop (![![0, 0, 0, 0], ![q + qi, 1, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0]]) := by
  tl_ring [tlE2D3, tlE1D3]

theorem m41b10 :
    kop (tlE2D3 q qi) * kop (tlE1D3 q qi) * kop (tlE2D3 q qi) = kop (tlE2D3 q qi) := by
  rw [m41p10]; tl_ring [tlE2D3]

theorem m41p12 : kop (tlE2D3 q qi) * kop (tlE3D3 q qi) =
    kop (![![0, 0, 0, 0], ![0, 1, q + qi, 1], ![0, 0, 0, 0], ![0, 0, 0, 0]]) := by
  tl_ring [tlE2D3, tlE3D3]

theorem m41b12 :
    kop (tlE2D3 q qi) * kop (tlE3D3 q qi) * kop (tlE2D3 q qi) = kop (tlE2D3 q qi) := by
  rw [m41p12]; tl_ring [tlE2D3]

theorem m41sq2 : kop (tlE3D3 q qi) * kop (tlE3D3 q qi) = (q + qi) • kop (tlE3D3 q qi) := by
  tl_ring [tlE3D3]

theorem m41p21 : kop (tlE3D3 q qi) * kop (tlE2D3 q qi) =
    kop (![![0, 0, 0, 0], ![0, 0, 0, 0], ![1, q + qi, 1, 0], ![0, 0, 0, 0]]) := by
  tl_ring [tlE3D3, tlE2D3]

theorem m41b21 :
    kop (tlE3D3 q qi) * kop (tlE2D3 q qi) * kop (tlE3D3 q qi) = kop (tlE3D3 q qi) := by
  rw [m41p21]; tl_ring [tlE3D3]

theorem m41p23 : kop (tlE3D3 q qi) * kop (tlE4D3 q qi) =
    kop (![![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 0, 1, q + qi], ![0, 0, 0, 0]]) := by
  tl_ring [tlE3D3, tlE4D3]

theorem m41b23 :
    kop (tlE3D3 q qi) * kop (tlE4D3 q qi) * kop (tlE3D3 q qi) = kop (tlE3D3 q qi) := by
  rw [m41p23]; tl_ring [tlE3D3]

theorem m41c20 : kop (tlE3D3 q qi) * kop (tlE1D3 q qi) = kop (tlE1D3 q qi) * kop (tlE3D3 q qi) := by
  tl_ring [tlE3D3, tlE1D3]

theorem m41sq3 : kop (tlE4D3 q qi) * kop (tlE4D3 q qi) = (q + qi) • kop (tlE4D3 q qi) := by
  tl_ring [tlE4D3]

theorem m41p32 : kop (tlE4D3 q qi) * kop (tlE3D3 q qi) =
    kop (![![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 1, q + qi, 1]]) := by
  tl_ring [tlE4D3, tlE3D3]

theorem m41b32 :
    kop (tlE4D3 q qi) * kop (tlE3D3 q qi) * kop (tlE4D3 q qi) = kop (tlE4D3 q qi) := by
  rw [m41p32]; tl_ring [tlE4D3]

theorem m41c30 : kop (tlE4D3 q qi) * kop (tlE1D3 q qi) = kop (tlE1D3 q qi) * kop (tlE4D3 q qi) := by
  tl_ring [tlE4D3, tlE1D3]

theorem m41c31 : kop (tlE4D3 q qi) * kop (tlE2D3 q qi) = kop (tlE2D3 q qi) * kop (tlE4D3 q qi) := by
  tl_ring [tlE4D3, tlE2D3]

/-- `σ_i = q - E_i`. -/
def m41g (i : Fin 4) : Module.End R (Fin 4 → R) :=
  q • 1 - kop (![tlE1D3 q qi, tlE2D3 q qi, tlE3D3 q qi, tlE4D3 q qi] i)

theorem m41quad (i : Fin 4) :
    m41g q qi i * m41g q qi i = (q - qi) • m41g q qi i + (q * qi) • 1 := by
  have tl := @quad_of_tl R _ q qi (Module.End R (Fin 4 → R)) _ _
  fin_cases i
  exacts [tl (m41sq0 ..), tl (m41sq1 ..), tl (m41sq2 ..), tl (m41sq3 ..)]

variable {q qi} in
theorem m41braid (hq : q * qi = 1) (i : Fin 4) (hi : (i : ℕ) + 1 < 4) :
    m41g q qi i * m41g q qi ⟨(i : ℕ) + 1, hi⟩ * m41g q qi i =
      m41g q qi ⟨(i : ℕ) + 1, hi⟩ * m41g q qi i * m41g q qi ⟨(i : ℕ) + 1, hi⟩ := by
  fin_cases i
  · exact braid_of_tl hq (m41sq0 ..) (m41sq1 ..) (m41b01 ..) (m41b10 ..)
  · exact braid_of_tl hq (m41sq1 ..) (m41sq2 ..) (m41b12 ..) (m41b21 ..)
  · exact braid_of_tl hq (m41sq2 ..) (m41sq3 ..) (m41b23 ..) (m41b32 ..)
  · exact absurd hi (by decide)

theorem m41comm (i j : Fin 4) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    m41g q qi i * m41g q qi j = m41g q qi j * m41g q qi i := by
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)
  exacts [comm_of_tl q (m41c20 ..), comm_of_tl q (m41c30 ..), comm_of_tl q (m41c31 ..)]

variable {q qi} in
/-- The representation of `H_5(q)` on this module. -/
def m41rep (hq : q * qi = 1) : Hecke R q qi 4 →ₐ[R] Module.End R (Fin 4 → R) :=
  Hecke.lift R q qi 4 (m41g q qi) (m41quad q qi) (m41braid hq) (m41comm q qi)

/-- `q σ_0`. -/
def m41T0 (q : R) : Fin 4 → Fin 4 → R :=
  ![![-1, -q, 0, 0],
    ![0, q ^ 2, 0, 0],
    ![0, 0, q ^ 2, 0],
    ![0, 0, 0, q ^ 2]]

variable {q qi} in
theorem m41T0_eq (hq : q * qi = 1) : m41rep hq (T q qi 4 0) = kop (m41T0 q) := by
  rw [T, map_smul, show m41rep hq (Hecke.σ R q qi 4 0) = m41g q qi 0 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m41g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE1D3, m41T0] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

/-- `q σ_1`. -/
def m41T1 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2, 0, 0, 0],
    ![-q, -1, -q, 0],
    ![0, 0, q ^ 2, 0],
    ![0, 0, 0, q ^ 2]]

/-- `q σ_1 - (q² - 1)`. -/
def m41U1 (q : R) : Fin 4 → Fin 4 → R :=
  ![![1, 0, 0, 0],
    ![-q, -q ^ 2, -q, 0],
    ![0, 0, 1, 0],
    ![0, 0, 0, 1]]

variable {q qi} in
theorem m41T1_eq (hq : q * qi = 1) : m41rep hq (T q qi 4 1) = kop (m41T1 q) := by
  rw [T, map_smul, show m41rep hq (Hecke.σ R q qi 4 1) = m41g q qi 1 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m41g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE2D3, m41T1] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m41U1_eq : kop (m41T1 q) - (q ^ 2 - 1) • 1 = kop (m41U1 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m41T1, m41U1] <;> ring

/-- `q σ_2`. -/
def m41T2 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2, 0, 0, 0],
    ![0, q ^ 2, 0, 0],
    ![0, -q, -1, -q],
    ![0, 0, 0, q ^ 2]]

/-- `q σ_2 - (q² - 1)`. -/
def m41U2 (q : R) : Fin 4 → Fin 4 → R :=
  ![![1, 0, 0, 0],
    ![0, 1, 0, 0],
    ![0, -q, -q ^ 2, -q],
    ![0, 0, 0, 1]]

variable {q qi} in
theorem m41T2_eq (hq : q * qi = 1) : m41rep hq (T q qi 4 2) = kop (m41T2 q) := by
  rw [T, map_smul, show m41rep hq (Hecke.σ R q qi 4 2) = m41g q qi 2 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m41g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE3D3, m41T2] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m41U2_eq : kop (m41T2 q) - (q ^ 2 - 1) • 1 = kop (m41U2 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m41T2, m41U2] <;> ring

/-- `q σ_3`. -/
def m41T3 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2, 0, 0, 0],
    ![0, q ^ 2, 0, 0],
    ![0, 0, q ^ 2, 0],
    ![0, 0, -q, -1]]

/-- `q σ_3 - (q² - 1)`. -/
def m41U3 (q : R) : Fin 4 → Fin 4 → R :=
  ![![1, 0, 0, 0],
    ![0, 1, 0, 0],
    ![0, 0, 1, 0],
    ![0, 0, -q, -q ^ 2]]

variable {q qi} in
theorem m41T3_eq (hq : q * qi = 1) : m41rep hq (T q qi 4 3) = kop (m41T3 q) := by
  rw [T, map_smul, show m41rep hq (Hecke.σ R q qi 4 3) = m41g q qi 3 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m41g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE4D3, m41T3] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m41U3_eq : kop (m41T3 q) - (q ^ 2 - 1) • 1 = kop (m41U3 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m41T3, m41U3] <;> ring

/-- A partial product. -/
def m41V1 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2 - 1, q ^ 3, q ^ 2, 0],
    ![-q ^ 3, -q ^ 4, -q ^ 3, 0],
    ![0, 0, q ^ 2, 0],
    ![0, 0, 0, q ^ 2]]

theorem m41V1_eq : kop (m41T0 q) * kop (m41U1 q) = kop (m41V1 q) := by
  kernel_ring [m41T0, m41U1, m41V1]

/-- A partial product. -/
def m41V2 (q : R) : Fin 4 → Fin 4 → R :=
  ![![-q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + 2 * q ^ 4 - q ^ 2, 0],
    ![q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, q ^ 7 - 2 * q ^ 5, 0],
    ![0, 0, q ^ 4, 0],
    ![0, 0, 0, q ^ 4]]

theorem m41V2_eq : kop (m41V1 q) * kop (m41V1 q) = kop (m41V2 q) := by
  kernel_ring [m41V1, m41V2]

/-- A partial product. -/
def m41V3 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^
      7 - 2 * q ^ 5 + q ^ 3, q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2, 0],
    ![-q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^
      6, -q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5, 0],
    ![0, 0, q ^ 6, 0],
    ![0, 0, 0, q ^ 6]]

theorem m41V3_eq : kop (m41V2 q) * kop (m41V1 q) = kop (m41V3 q) := by
  kernel_ring [m41V2, m41V1, m41V3]

variable {q qi} in
theorem m41V_eq (hq : q * qi = 1) : m41rep hq (vT q qi 4 (by omega)) ^ 3 = kop (m41V3 q) := by
  have h0 : m41rep hq (T q qi 4 ⟨0, by omega⟩) = kop (m41T0 q) := m41T0_eq hq
  have h1 : m41rep hq (T q qi 4 ⟨1, by omega⟩) = kop (m41T1 q) := m41T1_eq hq
  rw [vT, map_mul, map_sub, map_smul, map_one, h0, h1, m41U1_eq, m41V1_eq, pow_succ, pow_two,
    m41V2_eq, m41V3_eq]

variable {q qi} in
/-- The `(4,1)` character of `H_5(q)`. -/
noncomputable def char41 (hq : q * qi = 1) (x : Hecke R q qi 4) : R :=
  LinearMap.trace R _ (m41rep hq x)

variable {q qi} in
/-- `m41rep` has the trace of Young's seminormal `(4,1)`, on every element. -/
theorem rep41_seminormal (hq : q * qi = 1) (hdY : IsUnit (TLHecke41.dY q))
    (hdT : IsUnit (TLHecke41.dT q)) :
    ∃ φ : Hecke R q qi 4 →ₐ[R] Module.End R (Fin 4 → R),
      (∀ k, φ (Hecke.σ R q qi 4 k) = Ring.inverse (TLHecke41.dY q) •
        ![TLHecke41.youngP_1 q, TLHecke41.youngP_2 q, TLHecke41.youngP_3 q,
        TLHecke41.youngP_4 q] k) ∧
      ∀ x, LinearMap.trace R _ (φ x) = char41 hq x := by
  obtain ⟨φ, h1, h2⟩ := exists_conj (m41rep hq) hdT (TLHecke41.tlIso_mul_adj q)
    (TLHecke41.tlIso_adj_mul q)
  refine ⟨φ, fun k => conj_gen hdT hdY (TLHecke41.tlIso_mul_adj q) (h1 _) ?_, h2⟩
  rw [show m41rep hq (Hecke.σ R q qi 4 k) = m41g q qi k from Hecke.lift_σ ..]
  fin_cases k
  exacts [TLHecke41.intertwineP_1 q qi hq, TLHecke41.intertwineP_2 q qi hq,
    TLHecke41.intertwineP_3 q qi hq, TLHecke41.intertwineP_4 q qi hq]

/-- A partial product. -/
def m41H (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2, 0, 0, 0],
    ![-q, -1, -q, 0],
    ![0, 0, q ^ 2, 0],
    ![0, 0, -q ^ 3, -q ^ 4]]

theorem m41H_eq : kop (m41T1 q) * kop (m41U3 q) = kop (m41H q) := by
  kernel_ring [m41T1, m41U3, m41H]

/-- A partial product. -/
def m41Q (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2, 0, 0, 0],
    ![0, q ^ 2, 0, 0],
    ![0, -q, q ^ 2 - 1, q ^ 3],
    ![0, 0, -q ^ 3, -q ^ 4]]

theorem m41Q_eq : kop (m41T2 q) * kop (m41U3 q) = kop (m41Q q) := by
  kernel_ring [m41T2, m41U3, m41Q]

/-- A partial product. -/
def m41HQ (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 4, 0, 0, 0],
    ![-q ^ 3, 0, -q ^ 3 + q, -q ^ 4],
    ![0, -q ^ 3, q ^ 4 - q ^ 2, q ^ 5],
    ![0, q ^ 4, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6]]

theorem m41HQ_eq : kop (m41H q) * kop (m41Q q) = kop (m41HQ q) := by
  kernel_ring [m41H, m41Q, m41HQ]

/-- A partial product. -/
def m41WB (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 8, 0, 0, 0],
    ![-q ^ 7, -q ^ 8 + q ^ 6 - q ^ 4, -q ^ 11 + q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12
      + q ^ 10 - q ^ 8 + q ^ 6],
    ![q ^ 6, q ^ 9 - q ^ 7 + q ^ 5, q ^ 12 - q ^ 10 + 2 * q ^ 8 - q ^ 6, q ^ 13 - q ^ 11 + q ^
      9],
    ![-q ^ 7, q ^ 12 - 2 * q ^ 10 + q ^ 8 - q ^ 6, q ^ 15 - 2 * q ^ 13 + 3 * q ^ 11 - 3 * q ^
      9 + q ^ 7, q ^ 16 - 2 * q ^ 14 + 2 * q ^ 12 - q ^ 10]]

theorem m41WB_eq : kop (m41HQ q) * kop (m41HQ q) = kop (m41WB q) := by
  kernel_ring [m41HQ, m41WB]

/-- A partial product. -/
def m41Q2 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 4, 0, 0, 0],
    ![0, q ^ 4, 0, 0],
    ![0, -2 * q ^ 3 + q, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3],
    ![0, q ^ 4, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6]]

theorem m41Q2_eq : kop (m41Q q) * kop (m41Q q) = kop (m41Q2 q) := by
  kernel_ring [m41Q, m41Q2]

/-- A partial product. -/
def m41G (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 2, 0, 0, 0],
    ![-q, q ^ 2 - 1, q ^ 3, q ^ 2],
    ![0, -q ^ 3, -q ^ 4, -q ^ 3],
    ![0, 0, 0, q ^ 2]]

theorem m41G_eq : kop (m41T1 q) * kop (m41U2 q) = kop (m41G q) := by
  kernel_ring [m41T1, m41U2, m41G]

/-- A partial product. -/
def m41W1 (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 8, 0, 0, 0],
    ![-q ^ 7, 0, -q ^ 7 + q ^ 5, -q ^ 8],
    ![2 * q ^ 6 - q ^ 4, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 14 + 2 * q
      ^ 12 - 4 * q ^ 10 + 4 * q ^ 8 - 2 * q ^ 6, -q ^ 15 + 2 * q ^ 13 - 3 * q ^ 11 + 2 * q ^ 9],
    ![-q ^ 7, q ^ 12 - 2 * q ^ 10 + q ^ 8 - q ^ 6, q ^ 15 - 2 * q ^ 13 + 3 * q ^ 11 - 3 * q ^
      9 + q ^ 7, q ^ 16 - 2 * q ^ 14 + 2 * q ^ 12 - q ^ 10]]

theorem m41W1_eq : kop (m41Q2 q) * kop (m41HQ q) = kop (m41W1 q) := by
  kernel_ring [m41Q2, m41HQ, m41W1]

/-- A partial product. -/
def m41WC (q : R) : Fin 4 → Fin 4 → R :=
  ![![q ^ 10, 0, 0, 0],
    ![-q ^ 9, q ^ 10 - q ^ 8, q ^ 11 - q ^ 9, -q ^ 8],
    ![q ^ 12 - 2 * q ^ 10 + 4 * q ^ 8 - 3 * q ^ 6 + q ^ 4, q ^ 17 - 2 * q ^ 15 + 3 * q ^ 13 -
      q ^ 11 - 2 * q ^ 9 + 4 * q ^ 7 - 3 * q ^ 5 + q ^ 3, q ^ 18 - 2 * q ^ 16 + 3 * q ^ 14 - 2 *
      q ^ 12 + 2 * q ^ 8 - q ^ 6, 2 * q ^ 7 - q ^ 5],
    ![-q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9 + q ^ 7, -q ^ 18 + 2 * q ^ 16 - 2 * q ^ 14 + 2 * q ^ 10
      - 2 * q ^ 8 + q ^ 6, -q ^ 19 + 2 * q ^ 17 - 2 * q ^ 15 + q ^ 13 - q ^ 9, -q ^ 8]]

theorem m41WC_eq : kop (m41W1 q) * kop (m41G q) = kop (m41WC q) := by
  kernel_ring [m41W1, m41G, m41WC]

variable {q qi} in
theorem m41WB_eq' (hq : q * qi = 1) :
    m41rep hq (wB (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) = kop (m41WB q) := by
  have h : m41rep hq (wB (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) =
      (kop (m41T1 q) * kop (m41U3 q)) * (kop (m41T2 q) * kop (m41U3 q)) *
        ((kop (m41T1 q) * kop (m41U3 q)) * (kop (m41T2 q) * kop (m41U3 q))) := by
    simp only [wB, map_mul, map_sub, map_smul, map_one, m41T1_eq, m41T2_eq, m41T3_eq, m41U3_eq,
      mul_assoc]
  rw [h, m41H_eq, m41Q_eq, m41HQ_eq, m41WB_eq]

variable {q qi} in
theorem m41WC_eq' (hq : q * qi = 1) :
    m41rep hq (wC (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) = kop (m41WC q) := by
  have h : m41rep hq (wC (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) =
      (kop (m41T2 q) * kop (m41U3 q)) * (kop (m41T2 q) * kop (m41U3 q)) *
        ((kop (m41T1 q) * kop (m41U3 q)) * (kop (m41T2 q) * kop (m41U3 q))) *
        (kop (m41T1 q) * kop (m41U2 q)) := by
    simp only [wC, map_mul, map_sub, map_smul, map_one, m41T1_eq, m41T2_eq, m41T3_eq, m41U2_eq, m41U3_eq,
      mul_assoc]
  rw [h, m41H_eq, m41Q_eq, m41HQ_eq, m41Q2_eq, m41G_eq, m41W1_eq, m41WC_eq]

/-- `(q² + 1) q⁶ E(V(3)³)`. -/
def m41Z (q : R) : Fin 4 → Fin 4 → R :=
  ![![-q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6, 0, 0, 0],
    ![0, -q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6, 0, 0],
    ![0, 0, -q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6, 0],
    ![0, 0, q ^ 11 - 3 * q ^ 9 + 4 * q ^ 7 - 4 * q ^ 5 + 3 * q ^ 3 - q, q ^ 10 - q ^ 8 + 2 * q
      ^ 6 - q ^ 4 + 2 * q ^ 2 - 1]]

variable {q qi} in
theorem m41Z_eq' (hq : q * qi = 1) :
    m41rep hq (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) = kop (m41Z q) := by
  rw [map_add, map_smul, map_smul, map_one, m41T3_eq]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_add, ent_smul, ent_one, ent_kop, m41T3, m41Z, cA, cB] <;> ring

/-- A partial product. -/
def m41P (q : R) : Fin 4 → Fin 4 → R :=
  ![![-q ^ 22 + 5 * q ^ 20 - 11 * q ^ 18 + 18 * q ^ 16 - 22 * q ^ 14 + 22 * q ^ 12 - 15 * q ^
      10 + 8 * q ^ 8 - 2 * q ^ 6, -q ^ 23 + 5 * q ^ 21 - 10 * q ^ 19 + 14 * q ^ 17 - 15 * q ^ 15
      + 11 * q ^ 13 - 6 * q ^ 11 + 2 * q ^ 9, -q ^ 22 + 6 * q ^ 20 - 15 * q ^ 18 + 23 * q ^ 16 -
      24 * q ^ 14 + 17 * q ^ 12 - 8 * q ^ 10 + 2 * q ^ 8, 0],
    ![q ^ 23 - 5 * q ^ 21 + 10 * q ^ 19 - 14 * q ^ 17 + 15 * q ^ 15 - 11 * q ^ 13 + 6 * q ^ 11
      - 2 * q ^ 9, q ^ 24 - 5 * q ^ 22 + 9 * q ^ 20 - 10 * q ^ 18 + 9 * q ^ 16 - 4 * q ^ 14 + 2
      * q ^ 12, q ^ 23 - 6 * q ^ 21 + 14 * q ^ 19 - 18 * q ^ 17 + 15 * q ^ 15 - 8 * q ^ 13 + 2 *
      q ^ 11, 0],
    ![0, 0, -q ^ 18 + 3 * q ^ 16 - 2 * q ^ 14 + 2 * q ^ 12, 0],
    ![0, 0, q ^ 17 - 3 * q ^ 15 + 4 * q ^ 13 - 4 * q ^ 11 + 3 * q ^ 9 - q ^ 7, q ^ 16 - q ^ 14
      + 2 * q ^ 12 - q ^ 10 + 2 * q ^ 8 - q ^ 6]]

theorem m41P_eq : kop (m41V3 q) * kop (m41Z q) = kop (m41P q) := by
  kernel_ring [m41V3, m41Z, m41P]

theorem m41trWB : LinearMap.trace R _ (kop (m41P q) * kop (m41WB q)) =
      q ^ 32 - 4 * q ^ 30 + 11 * q ^ 28 - 16 * q ^ 26 + 17 * q ^ 24 - 9 * q ^ 22 + 2 * q ^ 20
      + 2 * q ^ 18 - 2 * q ^ 16 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, m41P, m41WB]
  ring

variable {q qi} in
/-- The `(4,1)` character, `B10`. -/
theorem closed_b41 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 4 * ((q ^ 2 + 1) ^ 1 * char41 hq (condExp q qi z 4 (free6 q qi * b10 q qi 5 (by omega)))) =
      nb41 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m41rep hq).toLinearMap) (five_b10 hq hz)
  rw [map_smul, map_smul] at h
  change _ • char41 hq _ = _ • LinearMap.trace R _ (m41rep hq _) at h
  have e : m41rep hq (vT q qi 4 (by omega) ^ 3 * (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) *
      wB (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) = kop (m41P q) * kop (m41WB q) := by
    rw [map_mul, map_mul, map_pow, m41V_eq, m41Z_eq', m41P_eq, m41WB_eq']
  rw [e, m41trWB, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 20 4 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [nb41]; ring

theorem m41trWC : LinearMap.trace R _ (kop (m41P q) * kop (m41WC q)) =
      q ^ 40 - 8 * q ^ 38 + 28 * q ^ 36 - 60 * q ^ 34 + 88 * q ^ 32 - 90 * q ^ 30 + 70 * q ^
      28 - 50 * q ^ 26 + 56 * q ^ 24 - 76 * q ^ 22 + 86 * q ^ 20 - 71 * q ^ 18 + 41 * q ^ 16 -
      16 * q ^ 14 + 3 * q ^ 12 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, m41P, m41WC]
  ring

variable {q qi} in
/-- The `(4,1)` character, reverse word. -/
theorem closed_c41 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 10 * ((q ^ 2 + 1) ^ 1 * char41 hq (condExp q qi z 4 (free6 q qi * b10rev q qi 5 (by omega)))) =
      nc41 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m41rep hq).toLinearMap) (five_b10rev hq hz)
  rw [map_smul, map_smul] at h
  change _ • char41 hq _ = _ • LinearMap.trace R _ (m41rep hq _) at h
  have e : m41rep hq (vT q qi 4 (by omega) ^ 3 * (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) *
      wC (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3)) = kop (m41P q) * kop (m41WC q) := by
    rw [map_mul, map_mul, map_pow, m41V_eq, m41Z_eq', m41P_eq, m41WC_eq']
  rw [e, m41trWC, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 14 10 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [nc41]; ring

/-! ## 6. The one-cup module of six strands, `(5,1)` -/

theorem m51sq0 : kop (tlE1S6D4 q qi) * kop (tlE1S6D4 q qi) = (q + qi) • kop (tlE1S6D4 q qi) := by
  tl_ring [tlE1S6D4]

theorem m51p01 : kop (tlE1S6D4 q qi) * kop (tlE2S6D4 q qi) =
    kop (![![1, q + qi, 1, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0],
      ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE1S6D4, tlE2S6D4]

theorem m51b01 :
    kop (tlE1S6D4 q qi) * kop (tlE2S6D4 q qi) * kop (tlE1S6D4 q qi) = kop (tlE1S6D4 q qi) := by
  rw [m51p01]; tl_ring [tlE1S6D4]

theorem m51sq1 : kop (tlE2S6D4 q qi) * kop (tlE2S6D4 q qi) = (q + qi) • kop (tlE2S6D4 q qi) := by
  tl_ring [tlE2S6D4]

theorem m51p10 : kop (tlE2S6D4 q qi) * kop (tlE1S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![q + qi, 1, 0, 0, 0], ![0, 0, 0, 0, 0],
      ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE2S6D4, tlE1S6D4]

theorem m51b10 :
    kop (tlE2S6D4 q qi) * kop (tlE1S6D4 q qi) * kop (tlE2S6D4 q qi) = kop (tlE2S6D4 q qi) := by
  rw [m51p10]; tl_ring [tlE2S6D4]

theorem m51p12 : kop (tlE2S6D4 q qi) * kop (tlE3S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![0, 1, q + qi, 1, 0], ![0, 0, 0, 0, 0],
      ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE2S6D4, tlE3S6D4]

theorem m51b12 :
    kop (tlE2S6D4 q qi) * kop (tlE3S6D4 q qi) * kop (tlE2S6D4 q qi) = kop (tlE2S6D4 q qi) := by
  rw [m51p12]; tl_ring [tlE2S6D4]

theorem m51sq2 : kop (tlE3S6D4 q qi) * kop (tlE3S6D4 q qi) = (q + qi) • kop (tlE3S6D4 q qi) := by
  tl_ring [tlE3S6D4]

theorem m51p21 : kop (tlE3S6D4 q qi) * kop (tlE2S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![1, q + qi, 1, 0, 0],
      ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE3S6D4, tlE2S6D4]

theorem m51b21 :
    kop (tlE3S6D4 q qi) * kop (tlE2S6D4 q qi) * kop (tlE3S6D4 q qi) = kop (tlE3S6D4 q qi) := by
  rw [m51p21]; tl_ring [tlE3S6D4]

theorem m51p23 : kop (tlE3S6D4 q qi) * kop (tlE4S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 1, q + qi, 1],
      ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE3S6D4, tlE4S6D4]

theorem m51b23 :
    kop (tlE3S6D4 q qi) * kop (tlE4S6D4 q qi) * kop (tlE3S6D4 q qi) = kop (tlE3S6D4 q qi) := by
  rw [m51p23]; tl_ring [tlE3S6D4]

theorem m51c20 : kop (tlE3S6D4 q qi) * kop (tlE1S6D4 q qi) = kop (tlE1S6D4 q qi) * kop (tlE3S6D4 q qi) := by
  tl_ring [tlE3S6D4, tlE1S6D4]

theorem m51sq3 : kop (tlE4S6D4 q qi) * kop (tlE4S6D4 q qi) = (q + qi) • kop (tlE4S6D4 q qi) := by
  tl_ring [tlE4S6D4]

theorem m51p32 : kop (tlE4S6D4 q qi) * kop (tlE3S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0],
      ![0, 1, q + qi, 1, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE4S6D4, tlE3S6D4]

theorem m51b32 :
    kop (tlE4S6D4 q qi) * kop (tlE3S6D4 q qi) * kop (tlE4S6D4 q qi) = kop (tlE4S6D4 q qi) := by
  rw [m51p32]; tl_ring [tlE4S6D4]

theorem m51p34 : kop (tlE4S6D4 q qi) * kop (tlE5S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0],
      ![0, 0, 0, 1, q + qi], ![0, 0, 0, 0, 0]]) := by
  tl_ring [tlE4S6D4, tlE5S6D4]

theorem m51b34 :
    kop (tlE4S6D4 q qi) * kop (tlE5S6D4 q qi) * kop (tlE4S6D4 q qi) = kop (tlE4S6D4 q qi) := by
  rw [m51p34]; tl_ring [tlE4S6D4]

theorem m51c30 : kop (tlE4S6D4 q qi) * kop (tlE1S6D4 q qi) = kop (tlE1S6D4 q qi) * kop (tlE4S6D4 q qi) := by
  tl_ring [tlE4S6D4, tlE1S6D4]

theorem m51c31 : kop (tlE4S6D4 q qi) * kop (tlE2S6D4 q qi) = kop (tlE2S6D4 q qi) * kop (tlE4S6D4 q qi) := by
  tl_ring [tlE4S6D4, tlE2S6D4]

theorem m51sq4 : kop (tlE5S6D4 q qi) * kop (tlE5S6D4 q qi) = (q + qi) • kop (tlE5S6D4 q qi) := by
  tl_ring [tlE5S6D4]

theorem m51p43 : kop (tlE5S6D4 q qi) * kop (tlE4S6D4 q qi) =
    kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0],
      ![0, 0, 0, 0, 0], ![0, 0, 1, q + qi, 1]]) := by
  tl_ring [tlE5S6D4, tlE4S6D4]

theorem m51b43 :
    kop (tlE5S6D4 q qi) * kop (tlE4S6D4 q qi) * kop (tlE5S6D4 q qi) = kop (tlE5S6D4 q qi) := by
  rw [m51p43]; tl_ring [tlE5S6D4]

theorem m51c40 : kop (tlE5S6D4 q qi) * kop (tlE1S6D4 q qi) = kop (tlE1S6D4 q qi) * kop (tlE5S6D4 q qi) := by
  tl_ring [tlE5S6D4, tlE1S6D4]

theorem m51c41 : kop (tlE5S6D4 q qi) * kop (tlE2S6D4 q qi) = kop (tlE2S6D4 q qi) * kop (tlE5S6D4 q qi) := by
  tl_ring [tlE5S6D4, tlE2S6D4]

theorem m51c42 : kop (tlE5S6D4 q qi) * kop (tlE3S6D4 q qi) = kop (tlE3S6D4 q qi) * kop (tlE5S6D4 q qi) := by
  tl_ring [tlE5S6D4, tlE3S6D4]

/-- `σ_i = q - E_i`. -/
def m51g (i : Fin 5) : Module.End R (Fin 5 → R) :=
  q • 1 - kop (![tlE1S6D4 q qi, tlE2S6D4 q qi, tlE3S6D4 q qi, tlE4S6D4 q qi, tlE5S6D4 q qi] i)

theorem m51quad (i : Fin 5) :
    m51g q qi i * m51g q qi i = (q - qi) • m51g q qi i + (q * qi) • 1 := by
  have tl := @quad_of_tl R _ q qi (Module.End R (Fin 5 → R)) _ _
  fin_cases i
  exacts [tl (m51sq0 ..), tl (m51sq1 ..), tl (m51sq2 ..), tl (m51sq3 ..), tl (m51sq4 ..)]

variable {q qi} in
theorem m51braid (hq : q * qi = 1) (i : Fin 5) (hi : (i : ℕ) + 1 < 5) :
    m51g q qi i * m51g q qi ⟨(i : ℕ) + 1, hi⟩ * m51g q qi i =
      m51g q qi ⟨(i : ℕ) + 1, hi⟩ * m51g q qi i * m51g q qi ⟨(i : ℕ) + 1, hi⟩ := by
  fin_cases i
  · exact braid_of_tl hq (m51sq0 ..) (m51sq1 ..) (m51b01 ..) (m51b10 ..)
  · exact braid_of_tl hq (m51sq1 ..) (m51sq2 ..) (m51b12 ..) (m51b21 ..)
  · exact braid_of_tl hq (m51sq2 ..) (m51sq3 ..) (m51b23 ..) (m51b32 ..)
  · exact braid_of_tl hq (m51sq3 ..) (m51sq4 ..) (m51b34 ..) (m51b43 ..)
  · exact absurd hi (by decide)

theorem m51comm (i j : Fin 5) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    m51g q qi i * m51g q qi j = m51g q qi j * m51g q qi i := by
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)
  exacts [comm_of_tl q (m51c20 ..), comm_of_tl q (m51c30 ..), comm_of_tl q (m51c31 ..),
      comm_of_tl q (m51c40 ..), comm_of_tl q (m51c41 ..), comm_of_tl q (m51c42 ..)]

variable {q qi} in
/-- The representation of `H_6(q)` on this module. -/
def m51rep (hq : q * qi = 1) : Hecke R q qi 5 →ₐ[R] Module.End R (Fin 5 → R) :=
  Hecke.lift R q qi 5 (m51g q qi) (m51quad q qi) (m51braid hq) (m51comm q qi)

/-- `q σ_0`. -/
def m51T0 (q : R) : Fin 5 → Fin 5 → R :=
  ![![-1, -q, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, 0, q ^ 2]]

variable {q qi} in
theorem m51T0_eq (hq : q * qi = 1) : m51rep hq (T q qi 5 0) = kop (m51T0 q) := by
  rw [T, map_smul, show m51rep hq (Hecke.σ R q qi 5 0) = m51g q qi 0 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m51g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE1S6D4, m51T0] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

/-- `q σ_1`. -/
def m51T1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q, -1, -q, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, 0, q ^ 2]]

/-- `q σ_1 - (q² - 1)`. -/
def m51U1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![-q, -q ^ 2, -q, 0, 0],
    ![0, 0, 1, 0, 0],
    ![0, 0, 0, 1, 0],
    ![0, 0, 0, 0, 1]]

variable {q qi} in
theorem m51T1_eq (hq : q * qi = 1) : m51rep hq (T q qi 5 1) = kop (m51T1 q) := by
  rw [T, map_smul, show m51rep hq (Hecke.σ R q qi 5 1) = m51g q qi 1 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m51g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE2S6D4, m51T1] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m51U1_eq : kop (m51T1 q) - (q ^ 2 - 1) • 1 = kop (m51U1 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m51T1, m51U1] <;> ring

/-- `q σ_2`. -/
def m51T2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, -q, -1, -q, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, 0, q ^ 2]]

/-- `q σ_2 - (q² - 1)`. -/
def m51U2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![0, 1, 0, 0, 0],
    ![0, -q, -q ^ 2, -q, 0],
    ![0, 0, 0, 1, 0],
    ![0, 0, 0, 0, 1]]

variable {q qi} in
theorem m51T2_eq (hq : q * qi = 1) : m51rep hq (T q qi 5 2) = kop (m51T2 q) := by
  rw [T, map_smul, show m51rep hq (Hecke.σ R q qi 5 2) = m51g q qi 2 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m51g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE3S6D4, m51T2] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m51U2_eq : kop (m51T2 q) - (q ^ 2 - 1) • 1 = kop (m51U2 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m51T2, m51U2] <;> ring

/-- `q σ_3`. -/
def m51T3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, -q, -1, -q],
    ![0, 0, 0, 0, q ^ 2]]

/-- `q σ_3 - (q² - 1)`. -/
def m51U3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![0, 1, 0, 0, 0],
    ![0, 0, 1, 0, 0],
    ![0, 0, -q, -q ^ 2, -q],
    ![0, 0, 0, 0, 1]]

variable {q qi} in
theorem m51T3_eq (hq : q * qi = 1) : m51rep hq (T q qi 5 3) = kop (m51T3 q) := by
  rw [T, map_smul, show m51rep hq (Hecke.σ R q qi 5 3) = m51g q qi 3 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m51g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE4S6D4, m51T3] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m51U3_eq : kop (m51T3 q) - (q ^ 2 - 1) • 1 = kop (m51U3 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m51T3, m51U3] <;> ring

/-- `q σ_4`. -/
def m51T4 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, -q, -1]]

/-- `q σ_4 - (q² - 1)`. -/
def m51U4 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![0, 1, 0, 0, 0],
    ![0, 0, 1, 0, 0],
    ![0, 0, 0, 1, 0],
    ![0, 0, 0, -q, -q ^ 2]]

variable {q qi} in
theorem m51T4_eq (hq : q * qi = 1) : m51rep hq (T q qi 5 4) = kop (m51T4 q) := by
  rw [T, map_smul, show m51rep hq (Hecke.σ R q qi 5 4) = m51g q qi 4 from Hecke.lift_σ ..]
  refine ext_ent fun a b => ?_
  simp only [m51g, ent_sub, ent_smul, ent_one, ent_kop, ent_kop_matrix]
  fin_cases a <;> fin_cases b <;>
    simp [tlE5S6D4, m51T4] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem m51U4_eq : kop (m51T4 q) - (q ^ 2 - 1) • 1 = kop (m51U4 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_sub, ent_smul, ent_one, ent_kop, m51T4, m51U4] <;> ring

/-- A partial product. -/
def m51V1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2 - 1, q ^ 3, q ^ 2, 0, 0],
    ![-q ^ 3, -q ^ 4, -q ^ 3, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, 0, q ^ 2]]

theorem m51V1_eq : kop (m51T0 q) * kop (m51U1 q) = kop (m51V1 q) := by
  kernel_ring [m51T0, m51U1, m51V1]

/-- A partial product. -/
def m51V2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + 2 * q ^ 4 - q ^ 2, 0,
      0],
    ![q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, q ^ 7 - 2 * q ^ 5, 0, 0],
    ![0, 0, q ^ 4, 0, 0],
    ![0, 0, 0, q ^ 4, 0],
    ![0, 0, 0, 0, q ^ 4]]

theorem m51V2_eq : kop (m51V1 q) * kop (m51V1 q) = kop (m51V2 q) := by
  kernel_ring [m51V1, m51V2]

/-- A partial product. -/
def m51V3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^
      7 - 2 * q ^ 5 + q ^ 3, q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2, 0, 0],
    ![-q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^
      6, -q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5, 0, 0],
    ![0, 0, q ^ 6, 0, 0],
    ![0, 0, 0, q ^ 6, 0],
    ![0, 0, 0, 0, q ^ 6]]

theorem m51V3_eq : kop (m51V2 q) * kop (m51V1 q) = kop (m51V3 q) := by
  kernel_ring [m51V2, m51V1, m51V3]

variable {q qi} in
theorem m51V_eq (hq : q * qi = 1) : m51rep hq (vT q qi 5 (by omega)) ^ 3 = kop (m51V3 q) := by
  have h0 : m51rep hq (T q qi 5 ⟨0, by omega⟩) = kop (m51T0 q) := m51T0_eq hq
  have h1 : m51rep hq (T q qi 5 ⟨1, by omega⟩) = kop (m51T1 q) := m51T1_eq hq
  rw [vT, map_mul, map_sub, map_smul, map_one, h0, h1, m51U1_eq, m51V1_eq, pow_succ, pow_two,
    m51V2_eq, m51V3_eq]

variable {q qi} in
/-- The `(5,1)` character of `H_6(q)`. -/
noncomputable def char51 (hq : q * qi = 1) (x : Hecke R q qi 5) : R :=
  LinearMap.trace R _ (m51rep hq x)

variable {q qi} in
/-- `m51rep` has the trace of Young's seminormal `(5,1)`, on every element. -/
theorem rep51_seminormal (hq : q * qi = 1) (hdY : IsUnit (TLHecke51.dY q))
    (hdT : IsUnit (TLHecke51.dT q)) :
    ∃ φ : Hecke R q qi 5 →ₐ[R] Module.End R (Fin 5 → R),
      (∀ k, φ (Hecke.σ R q qi 5 k) = Ring.inverse (TLHecke51.dY q) •
        ![TLHecke51.youngP_1 q, TLHecke51.youngP_2 q, TLHecke51.youngP_3 q,
        TLHecke51.youngP_4 q, TLHecke51.youngP_5 q] k) ∧
      ∀ x, LinearMap.trace R _ (φ x) = char51 hq x := by
  obtain ⟨φ, h1, h2⟩ := exists_conj (m51rep hq) hdT (TLHecke51.tlIso_mul_adj q)
    (TLHecke51.tlIso_adj_mul q)
  refine ⟨φ, fun k => conj_gen hdT hdY (TLHecke51.tlIso_mul_adj q) (h1 _) ?_, h2⟩
  rw [show m51rep hq (Hecke.σ R q qi 5 k) = m51g q qi k from Hecke.lift_σ ..]
  fin_cases k
  exacts [TLHecke51.intertwineP_1 q qi hq, TLHecke51.intertwineP_2 q qi hq,
    TLHecke51.intertwineP_3 q qi hq, TLHecke51.intertwineP_4 q qi hq,
    TLHecke51.intertwineP_5 q qi hq]

/-- A partial product. -/
def m51H (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q, -1, -q, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, -q ^ 3, -q ^ 4, -q ^ 3],
    ![0, 0, 0, 0, q ^ 2]]

theorem m51H_eq : kop (m51T1 q) * kop (m51U3 q) = kop (m51H q) := by
  kernel_ring [m51T1, m51U3, m51H]

/-- A partial product. -/
def m51Q (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, -q, q ^ 2 - 1, q ^ 3, q ^ 2],
    ![0, 0, -q ^ 3, -q ^ 4, -q ^ 3],
    ![0, 0, 0, 0, q ^ 2]]

theorem m51Q_eq : kop (m51T2 q) * kop (m51U3 q) = kop (m51Q q) := by
  kernel_ring [m51T2, m51U3, m51Q]

/-- A partial product. -/
def m51HQ (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 4, 0, 0, 0, 0],
    ![-q ^ 3, 0, -q ^ 3 + q, -q ^ 4, -q ^ 3],
    ![0, -q ^ 3, q ^ 4 - q ^ 2, q ^ 5, q ^ 4],
    ![0, q ^ 4, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, q ^ 7 - 2 * q ^ 5],
    ![0, 0, 0, 0, q ^ 4]]

theorem m51HQ_eq : kop (m51H q) * kop (m51Q q) = kop (m51HQ q) := by
  kernel_ring [m51H, m51Q, m51HQ]

/-- A partial product. -/
def m51WB (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 8, 0, 0, 0, 0],
    ![-q ^ 7, -q ^ 8 + q ^ 6 - q ^ 4, -q ^ 11 + q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12
      + q ^ 10 - q ^ 8 + q ^ 6, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + q ^ 5],
    ![q ^ 6, q ^ 9 - q ^ 7 + q ^ 5, q ^ 12 - q ^ 10 + 2 * q ^ 8 - q ^ 6, q ^ 13 - q ^ 11 + q ^
      9, q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8],
    ![-q ^ 7, q ^ 12 - 2 * q ^ 10 + q ^ 8 - q ^ 6, q ^ 15 - 2 * q ^ 13 + 3 * q ^ 11 - 3 * q ^
      9 + q ^ 7, q ^ 16 - 2 * q ^ 14 + 2 * q ^ 12 - q ^ 10, q ^ 15 - 3 * q ^ 13 + 4 * q ^ 11 - 3
      * q ^ 9],
    ![0, 0, 0, 0, q ^ 8]]

theorem m51WB_eq : kop (m51HQ q) * kop (m51HQ q) = kop (m51WB q) := by
  kernel_ring [m51HQ, m51WB]

/-- A partial product. -/
def m51Q2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 4, 0, 0, 0, 0],
    ![0, q ^ 4, 0, 0, 0],
    ![0, -2 * q ^ 3 + q, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + 2 *
      q ^ 4 - q ^ 2],
    ![0, q ^ 4, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, q ^ 7 - 2 * q ^ 5],
    ![0, 0, 0, 0, q ^ 4]]

theorem m51Q2_eq : kop (m51Q q) * kop (m51Q q) = kop (m51Q2 q) := by
  kernel_ring [m51Q, m51Q2]

/-- A partial product. -/
def m51G (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q, q ^ 2 - 1, q ^ 3, q ^ 2, 0],
    ![0, -q ^ 3, -q ^ 4, -q ^ 3, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, 0, q ^ 2]]

theorem m51G_eq : kop (m51T1 q) * kop (m51U2 q) = kop (m51G q) := by
  kernel_ring [m51T1, m51U2, m51G]

/-- A partial product. -/
def m51W1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 8, 0, 0, 0, 0],
    ![-q ^ 7, 0, -q ^ 7 + q ^ 5, -q ^ 8, -q ^ 7],
    ![2 * q ^ 6 - q ^ 4, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 14 + 2 * q
      ^ 12 - 4 * q ^ 10 + 4 * q ^ 8 - 2 * q ^ 6, -q ^ 15 + 2 * q ^ 13 - 3 * q ^ 11 + 2 * q ^ 9,
      -q ^ 14 + 3 * q ^ 12 - 5 * q ^ 10 + 5 * q ^ 8 - q ^ 6],
    ![-q ^ 7, q ^ 12 - 2 * q ^ 10 + q ^ 8 - q ^ 6, q ^ 15 - 2 * q ^ 13 + 3 * q ^ 11 - 3 * q ^
      9 + q ^ 7, q ^ 16 - 2 * q ^ 14 + 2 * q ^ 12 - q ^ 10, q ^ 15 - 3 * q ^ 13 + 4 * q ^ 11 - 3
      * q ^ 9],
    ![0, 0, 0, 0, q ^ 8]]

theorem m51W1_eq : kop (m51Q2 q) * kop (m51HQ q) = kop (m51W1 q) := by
  kernel_ring [m51Q2, m51HQ, m51W1]

/-- A partial product. -/
def m51WC (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 10, 0, 0, 0, 0],
    ![-q ^ 9, q ^ 10 - q ^ 8, q ^ 11 - q ^ 9, -q ^ 8, -q ^ 9],
    ![q ^ 12 - 2 * q ^ 10 + 4 * q ^ 8 - 3 * q ^ 6 + q ^ 4, q ^ 17 - 2 * q ^ 15 + 3 * q ^ 13 -
      q ^ 11 - 2 * q ^ 9 + 4 * q ^ 7 - 3 * q ^ 5 + q ^ 3, q ^ 18 - 2 * q ^ 16 + 3 * q ^ 14 - 2 *
      q ^ 12 + 2 * q ^ 8 - q ^ 6, 2 * q ^ 7 - q ^ 5, -q ^ 16 + 3 * q ^ 14 - 5 * q ^ 12 + 5 * q ^
      10 - q ^ 8],
    ![-q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9 + q ^ 7, -q ^ 18 + 2 * q ^ 16 - 2 * q ^ 14 + 2 * q ^ 10
      - 2 * q ^ 8 + q ^ 6, -q ^ 19 + 2 * q ^ 17 - 2 * q ^ 15 + q ^ 13 - q ^ 9, -q ^ 8, q ^ 17 -
      3 * q ^ 15 + 4 * q ^ 13 - 3 * q ^ 11],
    ![0, 0, 0, 0, q ^ 10]]

theorem m51WC_eq : kop (m51W1 q) * kop (m51G q) = kop (m51WC q) := by
  kernel_ring [m51W1, m51G, m51WC]

variable {q qi} in
theorem m51WB_eq' (hq : q * qi = 1) :
    m51rep hq (wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) = kop (m51WB q) := by
  have h : m51rep hq (wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) =
      (kop (m51T1 q) * kop (m51U3 q)) * (kop (m51T2 q) * kop (m51U3 q)) *
        ((kop (m51T1 q) * kop (m51U3 q)) * (kop (m51T2 q) * kop (m51U3 q))) := by
    simp only [wB, map_mul, map_sub, map_smul, map_one, m51T1_eq, m51T2_eq, m51T3_eq, m51U3_eq,
      mul_assoc]
  rw [h, m51H_eq, m51Q_eq, m51HQ_eq, m51WB_eq]

variable {q qi} in
theorem m51WC_eq' (hq : q * qi = 1) :
    m51rep hq (wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) = kop (m51WC q) := by
  have h : m51rep hq (wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) =
      (kop (m51T2 q) * kop (m51U3 q)) * (kop (m51T2 q) * kop (m51U3 q)) *
        ((kop (m51T1 q) * kop (m51U3 q)) * (kop (m51T2 q) * kop (m51U3 q))) *
        (kop (m51T1 q) * kop (m51U2 q)) := by
    simp only [wC, map_mul, map_sub, map_smul, map_one, m51T1_eq, m51T2_eq, m51T3_eq, m51U2_eq, m51U3_eq,
      mul_assoc]
  rw [h, m51H_eq, m51Q_eq, m51HQ_eq, m51Q2_eq, m51G_eq, m51W1_eq, m51WC_eq]

/-- A partial product. -/
def m51Y1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, -q, q ^ 2 - 1, q ^ 3],
    ![0, 0, 0, -q ^ 3, -q ^ 4]]

theorem m51Y1_eq : kop (m51T3 q) * kop (m51U4 q) = kop (m51Y1 q) := by
  kernel_ring [m51T3, m51U4, m51Y1]

/-- A partial product. -/
def m51Y2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 4, 0, 0, 0, 0],
    ![0, q ^ 4, 0, 0, 0],
    ![0, 0, q ^ 4, 0, 0],
    ![0, 0, -2 * q ^ 3 + q, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3],
    ![0, 0, q ^ 4, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6]]

theorem m51Y2_eq : kop (m51Y1 q) * kop (m51Y1 q) = kop (m51Y2 q) := by
  kernel_ring [m51Y1, m51Y2]

/-- A partial product. -/
def m51Y3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 6, 0, 0, 0, 0],
    ![0, q ^ 6, 0, 0, 0],
    ![0, 0, q ^ 6, 0, 0],
    ![0, 0, q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3
      * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3],
    ![0, 0, -q ^ 8 + 2 * q ^ 6 - q ^ 4, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3,
      -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6]]

theorem m51Y3_eq : kop (m51Y2 q) * kop (m51Y1 q) = kop (m51Y3 q) := by
  kernel_ring [m51Y2, m51Y1, m51Y3]

variable {q qi} in
theorem m51Y_eq (hq : q * qi = 1) : m51rep hq (yT q qi) ^ 3 = kop (m51Y3 q) := by
  rw [yT, map_mul, map_sub, map_smul, map_one, m51T3_eq, m51T4_eq, m51U4_eq, m51Y1_eq, pow_succ,
    pow_two, m51Y2_eq, m51Y3_eq]

/-- A partial product. -/
def m51P (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 16 - 2 * q ^ 14 + 3 * q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - q ^ 6, q ^ 17 - 2 * q ^ 15 +
      2 * q ^ 13 - 2 * q ^ 11 + q ^ 9, q ^ 16 - 3 * q ^ 14 + 4 * q ^ 12 - 3 * q ^ 10 + q ^ 8, 0,
      0],
    ![-q ^ 17 + 2 * q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - q ^ 9, -q ^ 18 + 2 * q ^ 16 - q ^ 14 +
      q ^ 12, -q ^ 17 + 3 * q ^ 15 - 3 * q ^ 13 + q ^ 11, 0, 0],
    ![0, 0, q ^ 12, 0, 0],
    ![0, 0, q ^ 13 - 3 * q ^ 11 + 3 * q ^ 9 - q ^ 7, q ^ 16 - 2 * q ^ 14 + 3 * q ^ 12 - 3 * q
      ^ 10 + 3 * q ^ 8 - q ^ 6, q ^ 17 - 2 * q ^ 15 + 2 * q ^ 13 - 2 * q ^ 11 + q ^ 9],
    ![0, 0, -q ^ 14 + 2 * q ^ 12 - q ^ 10, -q ^ 17 + 2 * q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - q
      ^ 9, -q ^ 18 + 2 * q ^ 16 - q ^ 14 + q ^ 12]]

theorem m51P_eq : kop (m51V3 q) * kop (m51Y3 q) = kop (m51P q) := by
  kernel_ring [m51V3, m51Y3, m51P]

theorem m51trWB : LinearMap.trace R _ (kop (m51P q) * kop (m51WB q)) =
      q ^ 30 - 3 * q ^ 28 + 4 * q ^ 26 - 3 * q ^ 22 + 4 * q ^ 20 - q ^ 16 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, m51P, m51WB]
  ring

variable {q qi} in
/-- The `(5,1)` character, `B10`. -/
theorem closed_b51 (hq : q * qi = 1) :
    q ^ 4 * char51 hq (free6 q qi * b10 q qi 5 (by omega)) = nb51 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m51rep hq).toLinearMap) (six_b10 hq)
  rw [map_smul, map_smul] at h
  change _ • char51 hq _ = _ • LinearMap.trace R _ (m51rep hq _) at h
  have e : m51rep hq (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 *
      wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) = kop (m51P q) * kop (m51WB q) := by
    rw [map_mul, map_mul, map_pow, map_pow, m51V_eq, m51Y_eq, m51P_eq, m51WB_eq']
  rw [e, m51trWB, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 20 4 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [nb51]; ring

theorem m51trWC : LinearMap.trace R _ (kop (m51P q) * kop (m51WC q)) =
      -2 * q ^ 34 + 10 * q ^ 32 - 22 * q ^ 30 + 28 * q ^ 28 - 18 * q ^ 26 + 2 * q ^ 24 + 6 * q
      ^ 22 + 4 * q ^ 20 - 15 * q ^ 18 + 16 * q ^ 16 - 9 * q ^ 14 + 2 * q ^ 12 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, m51P, m51WC]
  ring

variable {q qi} in
/-- The `(5,1)` character, reverse word. -/
theorem closed_c51 (hq : q * qi = 1) :
    q ^ 10 * char51 hq (free6 q qi * b10rev q qi 5 (by omega)) = nc51 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m51rep hq).toLinearMap) (six_b10rev hq)
  rw [map_smul, map_smul] at h
  change _ • char51 hq _ = _ • LinearMap.trace R _ (m51rep hq _) at h
  have e : m51rep hq (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 *
      wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) = kop (m51P q) * kop (m51WC q) := by
    rw [map_mul, map_mul, map_pow, map_pow, m51V_eq, m51Y_eq, m51P_eq, m51WC_eq']
  rw [e, m51trWC, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 14 10 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [nc51]; ring

end QOU.Nuclear.BondWordB10Characters
