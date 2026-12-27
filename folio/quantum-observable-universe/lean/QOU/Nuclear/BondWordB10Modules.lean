import QOU.Nuclear.BondWordB10Levels
import QOU.Nuclear.BondWordB10Signs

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

local macro "tl_ring" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_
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

end QOU.Nuclear.BondWordB10Characters
