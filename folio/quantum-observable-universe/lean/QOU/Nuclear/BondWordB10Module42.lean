import QOU.Nuclear.BondWordB10Modules

/-!
# The `(4,2)` character of the `B10` deuteron

Bean `qou-qfnb`. The nine-dimensional block `(4,2)` of `H₆(q)`, as the two-cup Temperley–Lieb module
(`tlE*S6D2`), with the trace of Young's seminormal form on every element (`rep42_seminormal`), and
the closed forms `closed_b42`, `closed_c42` for `B10` and its reverse. The trace is the sum over the
nine basis vectors `e_k` of the `k`-th entry of the word applied to `e_k`, one vertex at a time.
Over any commutative ring with `q · qi = 1`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordB10Characters

open QOU.KernelOperator QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.Mass QOU.Mass.BondCubicTL6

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

/-! ## 1. The two-cup module, acting on vectors -/

/-- `E_0` on a vector, with loop value `d`. -/
def m42e0 (d : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![0, v 0 + d * v 1 + v 4, d * v 2 + v 5, d * v 3 + v 6, 0, 0, 0, 0, 0]

theorem m42e0_eq (v : Fin 9 → R) : kop (tlE1S6D2 q qi) v = m42e0 (q + qi) v := by
  funext a
  refine (kop_apply (tlE1S6D2 q qi) v a).trans ?_
  fin_cases a <;> simp [tlE1S6D2, m42e0, Fin.sum_univ_succ] <;> try ring

/-- `E_1` on a vector, with loop value `d`. -/
def m42e1 (d : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![d * v 0 + v 1, 0, 0, 0, 0, v 2 + v 4 + d * v 5 + v 7, v 3 + d * v 6 + v 8, 0, 0]

theorem m42e1_eq (v : Fin 9 → R) : kop (tlE2S6D2 q qi) v = m42e1 (q + qi) v := by
  funext a
  refine (kop_apply (tlE2S6D2 q qi) v a).trans ?_
  fin_cases a <;> simp [tlE2S6D2, m42e1, Fin.sum_univ_succ] <;> try ring

/-- `E_2` on a vector, with loop value `d`. -/
def m42e2 (d : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![0, v 0 + d * v 1 + v 2, 0, 0, d * v 4 + v 5, 0, 0, 0, v 6 + v 7 + d * v 8]

theorem m42e2_eq (v : Fin 9 → R) : kop (tlE3S6D2 q qi) v = m42e2 (q + qi) v := by
  funext a
  refine (kop_apply (tlE3S6D2 q qi) v a).trans ?_
  fin_cases a <;> simp [tlE3S6D2, m42e2, Fin.sum_univ_succ] <;> try ring

/-- `E_3` on a vector, with loop value `d`. -/
def m42e3 (d : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![0, 0, v 1 + d * v 2 + v 3, 0, 0, v 0 + v 4 + d * v 5 + v 6, 0, d * v 7 + v 8, 0]

theorem m42e3_eq (v : Fin 9 → R) : kop (tlE4S6D2 q qi) v = m42e3 (q + qi) v := by
  funext a
  refine (kop_apply (tlE4S6D2 q qi) v a).trans ?_
  fin_cases a <;> simp [tlE4S6D2, m42e3, Fin.sum_univ_succ] <;> try ring

/-- `E_4` on a vector, with loop value `d`. -/
def m42e4 (d : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![0, 0, 0, v 2 + d * v 3, 0, 0, v 5 + d * v 6, 0, v 4 + v 7 + d * v 8]

theorem m42e4_eq (v : Fin 9 → R) : kop (tlE5S6D2 q qi) v = m42e4 (q + qi) v := by
  funext a
  refine (kop_apply (tlE5S6D2 q qi) v a).trans ?_
  fin_cases a <;> simp [tlE5S6D2, m42e4, Fin.sum_univ_succ] <;> try ring

theorem m42sq0 : kop (tlE1S6D2 q qi) * kop (tlE1S6D2 q qi) = (q + qi) • kop (tlE1S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e0_eq]
  funext a
  fin_cases a <;> simp [m42e0] <;> try ring

theorem m42b01 : kop (tlE1S6D2 q qi) * kop (tlE2S6D2 q qi) * kop (tlE1S6D2 q qi) =
      kop (tlE1S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e0_eq, m42e1_eq]
  funext a
  fin_cases a <;> simp [m42e0, m42e1] <;> try ring

theorem m42sq1 : kop (tlE2S6D2 q qi) * kop (tlE2S6D2 q qi) = (q + qi) • kop (tlE2S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e1_eq]
  funext a
  fin_cases a <;> simp [m42e1] <;> try ring

theorem m42b10 : kop (tlE2S6D2 q qi) * kop (tlE1S6D2 q qi) * kop (tlE2S6D2 q qi) =
      kop (tlE2S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e0_eq, m42e1_eq]
  funext a
  fin_cases a <;> simp [m42e0, m42e1] <;> try ring

theorem m42b12 : kop (tlE2S6D2 q qi) * kop (tlE3S6D2 q qi) * kop (tlE2S6D2 q qi) =
      kop (tlE2S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e1_eq, m42e2_eq]
  funext a
  fin_cases a <;> simp [m42e1, m42e2] <;> try ring

theorem m42sq2 : kop (tlE3S6D2 q qi) * kop (tlE3S6D2 q qi) = (q + qi) • kop (tlE3S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e2_eq]
  funext a
  fin_cases a <;> simp [m42e2] <;> try ring

theorem m42b21 : kop (tlE3S6D2 q qi) * kop (tlE2S6D2 q qi) * kop (tlE3S6D2 q qi) =
      kop (tlE3S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e1_eq, m42e2_eq]
  funext a
  fin_cases a <;> simp [m42e1, m42e2] <;> try ring

theorem m42b23 : kop (tlE3S6D2 q qi) * kop (tlE4S6D2 q qi) * kop (tlE3S6D2 q qi) =
      kop (tlE3S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e2_eq, m42e3_eq]
  funext a
  fin_cases a <;> simp [m42e2, m42e3] <;> try ring

theorem m42c20 : kop (tlE3S6D2 q qi) * kop (tlE1S6D2 q qi) =
      kop (tlE1S6D2 q qi) * kop (tlE3S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e0_eq, m42e2_eq]
  funext a
  fin_cases a <;> simp [m42e0, m42e2] <;> try ring

theorem m42sq3 : kop (tlE4S6D2 q qi) * kop (tlE4S6D2 q qi) = (q + qi) • kop (tlE4S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e3_eq]
  funext a
  fin_cases a <;> simp [m42e3] <;> try ring

theorem m42b32 : kop (tlE4S6D2 q qi) * kop (tlE3S6D2 q qi) * kop (tlE4S6D2 q qi) =
      kop (tlE4S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e2_eq, m42e3_eq]
  funext a
  fin_cases a <;> simp [m42e2, m42e3] <;> try ring

theorem m42b34 : kop (tlE4S6D2 q qi) * kop (tlE5S6D2 q qi) * kop (tlE4S6D2 q qi) =
      kop (tlE4S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e3_eq, m42e4_eq]
  funext a
  fin_cases a <;> simp [m42e3, m42e4] <;> try ring

theorem m42c30 : kop (tlE4S6D2 q qi) * kop (tlE1S6D2 q qi) =
      kop (tlE1S6D2 q qi) * kop (tlE4S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e0_eq, m42e3_eq]
  funext a
  fin_cases a <;> simp [m42e0, m42e3] <;> try ring

theorem m42c31 : kop (tlE4S6D2 q qi) * kop (tlE2S6D2 q qi) =
      kop (tlE2S6D2 q qi) * kop (tlE4S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e1_eq, m42e3_eq]
  funext a
  fin_cases a <;> simp [m42e1, m42e3] <;> try ring

theorem m42sq4 : kop (tlE5S6D2 q qi) * kop (tlE5S6D2 q qi) = (q + qi) • kop (tlE5S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e4_eq]
  funext a
  fin_cases a <;> simp [m42e4] <;> try ring

theorem m42b43 : kop (tlE5S6D2 q qi) * kop (tlE4S6D2 q qi) * kop (tlE5S6D2 q qi) =
      kop (tlE5S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e3_eq, m42e4_eq]
  funext a
  fin_cases a <;> simp [m42e3, m42e4] <;> try ring

theorem m42c40 : kop (tlE5S6D2 q qi) * kop (tlE1S6D2 q qi) =
      kop (tlE1S6D2 q qi) * kop (tlE5S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e0_eq, m42e4_eq]
  funext a
  fin_cases a <;> simp [m42e0, m42e4] <;> try ring

theorem m42c41 : kop (tlE5S6D2 q qi) * kop (tlE2S6D2 q qi) =
      kop (tlE2S6D2 q qi) * kop (tlE5S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e1_eq, m42e4_eq]
  funext a
  fin_cases a <;> simp [m42e1, m42e4] <;> try ring

theorem m42c42 : kop (tlE5S6D2 q qi) * kop (tlE3S6D2 q qi) =
      kop (tlE3S6D2 q qi) * kop (tlE5S6D2 q qi) := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, m42e2_eq, m42e4_eq]
  funext a
  fin_cases a <;> simp [m42e2, m42e4] <;> try ring

/-- `σ_i = q - E_i`. -/
def m42g (i : Fin 5) : Module.End R (Fin 9 → R) :=
  q • 1 - kop (![tlE1S6D2 q qi, tlE2S6D2 q qi, tlE3S6D2 q qi, tlE4S6D2 q qi, tlE5S6D2 q qi] i)

theorem m42quad (i : Fin 5) :
    m42g q qi i * m42g q qi i = (q - qi) • m42g q qi i + (q * qi) • 1 := by
  have tl := @quad_of_tl R _ q qi (Module.End R (Fin 9 → R)) _ _
  fin_cases i
  exacts [tl (m42sq0 ..), tl (m42sq1 ..), tl (m42sq2 ..), tl (m42sq3 ..), tl (m42sq4 ..)]

variable {q qi} in
theorem m42braid (hq : q * qi = 1) (i : Fin 5) (hi : (i : ℕ) + 1 < 5) :
    m42g q qi i * m42g q qi ⟨(i : ℕ) + 1, hi⟩ * m42g q qi i =
      m42g q qi ⟨(i : ℕ) + 1, hi⟩ * m42g q qi i * m42g q qi ⟨(i : ℕ) + 1, hi⟩ := by
  fin_cases i
  · exact braid_of_tl hq (m42sq0 ..) (m42sq1 ..) (m42b01 ..) (m42b10 ..)
  · exact braid_of_tl hq (m42sq1 ..) (m42sq2 ..) (m42b12 ..) (m42b21 ..)
  · exact braid_of_tl hq (m42sq2 ..) (m42sq3 ..) (m42b23 ..) (m42b32 ..)
  · exact braid_of_tl hq (m42sq3 ..) (m42sq4 ..) (m42b34 ..) (m42b43 ..)
  · exact absurd hi (by decide)

theorem m42comm (i j : Fin 5) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    m42g q qi i * m42g q qi j = m42g q qi j * m42g q qi i := by
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)
  exacts [comm_of_tl q (m42c20 ..), comm_of_tl q (m42c30 ..), comm_of_tl q (m42c31 ..),
      comm_of_tl q (m42c40 ..), comm_of_tl q (m42c41 ..), comm_of_tl q (m42c42 ..)]

variable {q qi} in
/-- The representation of `H_6(q)` on this module. -/
def m42rep (hq : q * qi = 1) : Hecke R q qi 5 →ₐ[R] Module.End R (Fin 9 → R) :=
  Hecke.lift R q qi 5 (m42g q qi) (m42quad q qi) (m42braid hq) (m42comm q qi)

variable {q qi} in
/-- The `(4,2)` character of `H_6(q)`. -/
noncomputable def char42 (hq : q * qi = 1) (x : Hecke R q qi 5) : R :=
      LinearMap.trace R _ (m42rep hq x)

variable {q qi} in
/-- `m42rep` has the trace of Young's seminormal `(4,2)`, on every element. -/
theorem rep42_seminormal (hq : q * qi =
      1) (hdY : IsUnit (YoungTL6.dY q)) (hdT : IsUnit (YoungTL6.dT q)) :
    ∃ φ : Hecke R q qi 5 →ₐ[R] Module.End R (Fin 9 → R),
      (∀ k, φ (Hecke.σ R q qi 5 k) = Ring.inverse (YoungTL6.dY q) •
        ![YoungTL6.youngP_1 q, YoungTL6.youngP_2 q, YoungTL6.youngP_3 q, YoungTL6.youngP_4 q,
      YoungTL6.youngP_5 q] k) ∧
      ∀ x, LinearMap.trace R _ (φ x) = char42 hq x := by
  obtain ⟨φ, h1, h2⟩ :=
      exists_conj (m42rep hq) hdT (YoungTL6.tl42Iso_mul_adj q) (YoungTL6.tl42Iso_adj_mul q)
  refine ⟨φ, fun k => conj_gen hdT hdY (YoungTL6.tl42Iso_mul_adj q) (h1 _) ?_, h2⟩
  rw [show m42rep hq (Hecke.σ R q qi 5 k) = m42g q qi k from Hecke.lift_σ ..]
  fin_cases k
  exacts [YoungTL6.intertwineP_1 q qi hq, YoungTL6.intertwineP_2 q qi hq,
      YoungTL6.intertwineP_3 q qi hq, YoungTL6.intertwineP_4 q qi hq,
      YoungTL6.intertwineP_5 q qi hq]

/-! ## 2. The normalised generators on vectors -/

/-- `T_0 = q σ_0` on a vector. -/
def m42l0 (q : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![q ^ 2 * v 0, -(q * v 0) + -v 1 - q * v 4, -v 2 - q * v 5, -v 3 - q * v 6, q ^ 2 * v 4,
      q ^ 2 * v 5, q ^ 2 * v 6, q ^ 2 * v 7, q ^ 2 * v 8]

variable {q qi} in
theorem m42l0_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42rep hq (T q qi 5 0) v = m42l0 q v := by
  rw [T, map_smul, show m42rep hq (Hecke.σ R q qi 5 0) = m42g q qi 0 from Hecke.lift_σ ..]
  change q • (q • v - kop (tlE1S6D2 q qi) v) = _
  rw [m42e0_eq]
  funext a
  simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  fin_cases a <;> simp [m42e0,
      m42l0] <;> first | ring1 | linear_combination -v 0 * hq | linear_combination -v 1 * hq | linear_combination -v 2 * hq | linear_combination -v 3 * hq | linear_combination -v 4 * hq | linear_combination -v 5 * hq | linear_combination -v 6 * hq | linear_combination -v 7 * hq | linear_combination -v 8 * hq

/-- `T_1 = q σ_1` on a vector. -/
def m42l1 (q : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![-v 0 - q * v 1, q ^ 2 * v 1, q ^ 2 * v 2, q ^ 2 * v 3, q ^ 2 * v 4, -(q * v 2) - q * v 4 +
      -v 5 - q * v 7, -(q * v 3) + -v 6 - q * v 8, q ^ 2 * v 7, q ^ 2 * v 8]

variable {q qi} in
theorem m42l1_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42rep hq (T q qi 5 1) v = m42l1 q v := by
  rw [T, map_smul, show m42rep hq (Hecke.σ R q qi 5 1) = m42g q qi 1 from Hecke.lift_σ ..]
  change q • (q • v - kop (tlE2S6D2 q qi) v) = _
  rw [m42e1_eq]
  funext a
  simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  fin_cases a <;> simp [m42e1,
      m42l1] <;> first | ring1 | linear_combination -v 0 * hq | linear_combination -v 1 * hq | linear_combination -v 2 * hq | linear_combination -v 3 * hq | linear_combination -v 4 * hq | linear_combination -v 5 * hq | linear_combination -v 6 * hq | linear_combination -v 7 * hq | linear_combination -v 8 * hq

/-- `T_2 = q σ_2` on a vector. -/
def m42l2 (q : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![q ^ 2 * v 0, -(q * v 0) + -v 1 - q * v 2, q ^ 2 * v 2, q ^ 2 * v 3, -v 4 - q * v 5,
      q ^ 2 * v 5, q ^ 2 * v 6, q ^ 2 * v 7, -(q * v 6) - q * v 7 + -v 8]

variable {q qi} in
theorem m42l2_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42rep hq (T q qi 5 2) v = m42l2 q v := by
  rw [T, map_smul, show m42rep hq (Hecke.σ R q qi 5 2) = m42g q qi 2 from Hecke.lift_σ ..]
  change q • (q • v - kop (tlE3S6D2 q qi) v) = _
  rw [m42e2_eq]
  funext a
  simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  fin_cases a <;> simp [m42e2,
      m42l2] <;> first | ring1 | linear_combination -v 0 * hq | linear_combination -v 1 * hq | linear_combination -v 2 * hq | linear_combination -v 3 * hq | linear_combination -v 4 * hq | linear_combination -v 5 * hq | linear_combination -v 6 * hq | linear_combination -v 7 * hq | linear_combination -v 8 * hq

/-- `T_3 = q σ_3` on a vector. -/
def m42l3 (q : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![q ^ 2 * v 0, q ^ 2 * v 1, -(q * v 1) + -v 2 - q * v 3, q ^ 2 * v 3, q ^ 2 * v 4, -(q * v 0) -
      q * v 4 + -v 5 - q * v 6, q ^ 2 * v 6, -v 7 - q * v 8, q ^ 2 * v 8]

variable {q qi} in
theorem m42l3_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42rep hq (T q qi 5 3) v = m42l3 q v := by
  rw [T, map_smul, show m42rep hq (Hecke.σ R q qi 5 3) = m42g q qi 3 from Hecke.lift_σ ..]
  change q • (q • v - kop (tlE4S6D2 q qi) v) = _
  rw [m42e3_eq]
  funext a
  simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  fin_cases a <;> simp [m42e3,
      m42l3] <;> first | ring1 | linear_combination -v 0 * hq | linear_combination -v 1 * hq | linear_combination -v 2 * hq | linear_combination -v 3 * hq | linear_combination -v 4 * hq | linear_combination -v 5 * hq | linear_combination -v 6 * hq | linear_combination -v 7 * hq | linear_combination -v 8 * hq

/-- `T_4 = q σ_4` on a vector. -/
def m42l4 (q : R) (v : Fin 9 → R) : Fin 9 → R :=
  ![q ^ 2 * v 0, q ^ 2 * v 1, q ^ 2 * v 2, -(q * v 2) + -v 3, q ^ 2 * v 4, q ^ 2 * v 5,
      -(q * v 5) + -v 6, q ^ 2 * v 7, -(q * v 4) - q * v 7 + -v 8]

variable {q qi} in
theorem m42l4_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42rep hq (T q qi 5 4) v = m42l4 q v := by
  rw [T, map_smul, show m42rep hq (Hecke.σ R q qi 5 4) = m42g q qi 4 from Hecke.lift_σ ..]
  change q • (q • v - kop (tlE5S6D2 q qi) v) = _
  rw [m42e4_eq]
  funext a
  simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  fin_cases a <;> simp [m42e4,
      m42l4] <;> first | ring1 | linear_combination -v 0 * hq | linear_combination -v 1 * hq | linear_combination -v 2 * hq | linear_combination -v 3 * hq | linear_combination -v 4 * hq | linear_combination -v 5 * hq | linear_combination -v 6 * hq | linear_combination -v 7 * hq | linear_combination -v 8 * hq

/-- `T_0 (T_1 - (q² - 1))` on a vector. -/
def m42s01 (q : R) (v : Fin 9 → R) : Fin 9 → R := m42l0 q (m42l1 q v - (q ^ 2 - 1) • v)

variable {q qi} in
/-- The same, as an endomorphism. -/
noncomputable def m42S01 (hq : q * qi = 1) : Module.End R (Fin 9 → R) :=
  m42rep hq (T q qi 5 0) * (m42rep hq (T q qi 5 1) - (q ^ 2 - 1) • 1)

variable {q qi} in
theorem m42S01_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42S01 hq v = m42s01 q v := by
  rw [m42S01, Module.End.mul_apply, m42l0_eq hq, LinearMap.sub_apply, m42l1_eq hq]; rfl

/-- `T_3 (T_4 - (q² - 1))` on a vector. -/
def m42s34 (q : R) (v : Fin 9 → R) : Fin 9 → R := m42l3 q (m42l4 q v - (q ^ 2 - 1) • v)

variable {q qi} in
/-- The same, as an endomorphism. -/
noncomputable def m42S34 (hq : q * qi = 1) : Module.End R (Fin 9 → R) :=
  m42rep hq (T q qi 5 3) * (m42rep hq (T q qi 5 4) - (q ^ 2 - 1) • 1)

variable {q qi} in
theorem m42S34_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42S34 hq v = m42s34 q v := by
  rw [m42S34, Module.End.mul_apply, m42l3_eq hq, LinearMap.sub_apply, m42l4_eq hq]; rfl

/-- `T_1 (T_3 - (q² - 1))` on a vector. -/
def m42s13 (q : R) (v : Fin 9 → R) : Fin 9 → R := m42l1 q (m42l3 q v - (q ^ 2 - 1) • v)

variable {q qi} in
/-- The same, as an endomorphism. -/
noncomputable def m42S13 (hq : q * qi = 1) : Module.End R (Fin 9 → R) :=
  m42rep hq (T q qi 5 1) * (m42rep hq (T q qi 5 3) - (q ^ 2 - 1) • 1)

variable {q qi} in
theorem m42S13_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42S13 hq v = m42s13 q v := by
  rw [m42S13, Module.End.mul_apply, m42l1_eq hq, LinearMap.sub_apply, m42l3_eq hq]; rfl

/-- `T_2 (T_3 - (q² - 1))` on a vector. -/
def m42s23 (q : R) (v : Fin 9 → R) : Fin 9 → R := m42l2 q (m42l3 q v - (q ^ 2 - 1) • v)

variable {q qi} in
/-- The same, as an endomorphism. -/
noncomputable def m42S23 (hq : q * qi = 1) : Module.End R (Fin 9 → R) :=
  m42rep hq (T q qi 5 2) * (m42rep hq (T q qi 5 3) - (q ^ 2 - 1) • 1)

variable {q qi} in
theorem m42S23_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42S23 hq v = m42s23 q v := by
  rw [m42S23, Module.End.mul_apply, m42l2_eq hq, LinearMap.sub_apply, m42l3_eq hq]; rfl

/-- `T_1 (T_2 - (q² - 1))` on a vector. -/
def m42s12 (q : R) (v : Fin 9 → R) : Fin 9 → R := m42l1 q (m42l2 q v - (q ^ 2 - 1) • v)

variable {q qi} in
/-- The same, as an endomorphism. -/
noncomputable def m42S12 (hq : q * qi = 1) : Module.End R (Fin 9 → R) :=
  m42rep hq (T q qi 5 1) * (m42rep hq (T q qi 5 2) - (q ^ 2 - 1) • 1)

variable {q qi} in
theorem m42S12_eq (hq : q * qi = 1) (v : Fin 9 → R) : m42S12 hq v = m42s12 q v := by
  rw [m42S12, Module.End.mul_apply, m42l1_eq hq, LinearMap.sub_apply, m42l2_eq hq]; rfl

/-! ## 3. The columns of the two words

`m42F k j` is the vector `(T_3 U_4)^… (T_0 U_1)^… e_k` after `j` vertices of the two free nucleons,
`m42B k j` and `m42C k j` continue it with the vertices of `B10` and of its reverse. -/

/-- A column. -/
def m42F0_1 (q : R) : Fin 9 → R :=
  ![q ^ 2, 0, 0, 0, 0, -q, 0, 0, 0]

theorem m42F0_1_eq (q : R) : m42s34 q (Pi.single 0 1) = m42F0_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F0_1] <;> try ring

/-- A column. -/
def m42F0_2 (q : R) : Fin 9 → R :=
  ![q ^ 4, 0, 0, 0, 0, -2 * q ^ 3 + q, q ^ 4, 0, 0]

theorem m42F0_2_eq (q : R) : m42s34 q (m42F0_1 q) = m42F0_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F0_1, m42F0_2] <;> try ring

/-- A column. -/
def m42F0_3 (q : R) : Fin 9 → R :=
  ![q ^ 6, 0, 0, 0, 0, q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, -q ^ 8 + 2 * q ^ 6 - q ^ 4, 0, 0]

theorem m42F0_3_eq (q : R) : m42s34 q (m42F0_2 q) = m42F0_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F0_2, m42F0_3] <;> try ring

/-- A column. -/
def m42F0_4 (q : R) : Fin 9 → R :=
  ![-q ^ 10, q ^ 9, q ^ 10 - 3 * q ^ 8 + 3 * q ^ 6 - q ^ 4, -q ^ 11 + 2 * q ^ 9 - q ^ 7, 0,
      -q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5, q ^ 12 - 2 * q ^ 10 + q ^ 8, 0, 0]

theorem m42F0_4_eq (q : R) : m42s01 q (m42F0_3 q) = m42F0_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F0_3, m42F0_4] <;> try ring

/-- A column. -/
def m42F0_5 (q : R) : Fin 9 → R :=
  ![q ^ 14 - q ^ 12, -q ^ 13 + q ^ 11 - q ^ 9, -q ^ 14 + 4 * q ^ 12 - 7 * q ^ 10 + 7 * q ^ 8 -
      4 * q ^ 6 + q ^ 4, q ^ 15 - 3 * q ^ 13 + 4 * q ^ 11 - 3 * q ^ 9 + q ^ 7, 0, q ^ 15 -
      4 * q ^ 13 + 6 * q ^ 11 - 4 * q ^ 9 + q ^ 7, -q ^ 16 + 3 * q ^ 14 - 3 * q ^ 12 + q ^ 10, 0, 0]

theorem m42F0_5_eq (q : R) : m42s01 q (m42F0_4 q) = m42F0_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F0_4, m42F0_5] <;> try ring

/-- A column. -/
def m42F0_6 (q : R) : Fin 9 → R :=
  ![-q ^ 18 + 2 * q ^ 16 - q ^ 14 + q ^ 12, q ^ 17 - 2 * q ^ 15 + 2 * q ^ 13 - 2 * q ^ 11 + q ^ 9,
      q ^ 18 - 5 * q ^ 16 + 11 * q ^ 14 - 15 * q ^ 12 + 15 * q ^ 10 - 11 * q ^ 8 + 5 * q ^ 6 -
      q ^ 4, -q ^ 19 + 4 * q ^ 17 - 7 * q ^ 15 + 8 * q ^ 13 - 7 * q ^ 11 + 4 * q ^ 9 - q ^ 7, 0,
      -q ^ 19 + 5 * q ^ 17 - 10 * q ^ 15 + 11 * q ^ 13 - 8 * q ^ 11 + 4 * q ^ 9 - q ^ 7, q ^ 20 -
      4 * q ^ 18 + 6 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12 - q ^ 10, 0, 0]

theorem m42F0_6_eq (q : R) : m42s01 q (m42F0_5 q) = m42F0_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F0_5, m42F0_6] <;> try ring

/-- A column. -/
def m42B0_1 (q : R) : Fin 9 → R :=
  ![-q ^ 20 + 2 * q ^ 18 - q ^ 16 + q ^ 14, q ^ 19 - q ^ 17 - 2 * q ^ 15 + 3 * q ^ 13 -
      4 * q ^ 11 + 3 * q ^ 9 - q ^ 7, -2 * q ^ 18 + 5 * q ^ 16 - 6 * q ^ 14 + 6 * q ^ 12 -
      4 * q ^ 10 + q ^ 8, -q ^ 21 + 4 * q ^ 19 - 7 * q ^ 17 + 8 * q ^ 15 - 7 * q ^ 13 +
      4 * q ^ 11 - q ^ 9, -2 * q ^ 18 + 5 * q ^ 16 - 4 * q ^ 14 + 3 * q ^ 12 - q ^ 10, 2 * q ^ 19 -
      5 * q ^ 17 + 4 * q ^ 15 - 3 * q ^ 13 + q ^ 11, q ^ 22 - 4 * q ^ 20 + 6 * q ^ 18 -
      5 * q ^ 16 + 3 * q ^ 14 - q ^ 12, 0, -q ^ 21 + 4 * q ^ 19 - 6 * q ^ 17 + 5 * q ^ 15 -
      3 * q ^ 13 + q ^ 11]

theorem m42B0_1_eq (q : R) : m42s23 q (m42F0_6 q) = m42B0_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F0_6, m42B0_1] <;> try ring

/-- A column. -/
def m42B0_2 (q : R) : Fin 9 → R :=
  ![-q ^ 18 + 3 * q ^ 16 - 4 * q ^ 14 + 4 * q ^ 12 - 3 * q ^ 10 + q ^ 8, q ^ 21 - q ^ 19 -
      2 * q ^ 17 + 3 * q ^ 15 - 4 * q ^ 13 + 3 * q ^ 11 - q ^ 9, q ^ 24 - 3 * q ^ 22 + 3 * q ^ 20 -
      2 * q ^ 16 + 4 * q ^ 14 - 3 * q ^ 12 + q ^ 10, -q ^ 23 + 4 * q ^ 21 - 7 * q ^ 19 +
      8 * q ^ 17 - 7 * q ^ 15 + 4 * q ^ 13 - q ^ 11, -2 * q ^ 20 + 5 * q ^ 18 - 4 * q ^ 16 +
      3 * q ^ 14 - q ^ 12, -q ^ 23 + 4 * q ^ 21 - 6 * q ^ 19 + 3 * q ^ 17 - 3 * q ^ 13 +
      3 * q ^ 11 - q ^ 9, q ^ 22 - 4 * q ^ 20 + 7 * q ^ 18 - 8 * q ^ 16 + 7 * q ^ 14 - 4 * q ^ 12 +
      q ^ 10, q ^ 24 - 4 * q ^ 22 + 6 * q ^ 20 - 5 * q ^ 18 + 3 * q ^ 16 - q ^ 14, -q ^ 23 +
      4 * q ^ 21 - 6 * q ^ 19 + 5 * q ^ 17 - 3 * q ^ 15 + q ^ 13]

theorem m42B0_2_eq (q : R) : m42s13 q (m42B0_1 q) = m42B0_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B0_1, m42B0_2] <;> try ring

/-- A column. -/
def m42B0_3 (q : R) : Fin 9 → R :=
  ![-q ^ 20 + 3 * q ^ 18 - 4 * q ^ 16 + 4 * q ^ 14 - 3 * q ^ 12 + q ^ 10, q ^ 27 - 4 * q ^ 25 +
      8 * q ^ 23 - 9 * q ^ 21 + 6 * q ^ 19 - q ^ 17 - 2 * q ^ 15 + 3 * q ^ 13 - q ^ 11, -q ^ 28 +
      4 * q ^ 26 - 8 * q ^ 24 + 8 * q ^ 22 - 4 * q ^ 20 + 3 * q ^ 16 - 3 * q ^ 14 + q ^ 12,
      -q ^ 25 + 4 * q ^ 23 - 7 * q ^ 21 + 8 * q ^ 19 - 7 * q ^ 17 + 4 * q ^ 15 - q ^ 13, -q ^ 26 +
      5 * q ^ 24 - 12 * q ^ 22 + 16 * q ^ 20 - 14 * q ^ 18 + 7 * q ^ 16 - q ^ 14 - 2 * q ^ 12 +
      q ^ 10, q ^ 27 - 5 * q ^ 25 + 12 * q ^ 23 - 14 * q ^ 21 + 9 * q ^ 19 - 3 * q ^ 17 -
      2 * q ^ 15 + 3 * q ^ 13 - q ^ 11, q ^ 24 - 4 * q ^ 22 + 7 * q ^ 20 - 8 * q ^ 18 +
      7 * q ^ 16 - 4 * q ^ 14 + q ^ 12, -q ^ 28 + 5 * q ^ 26 - 10 * q ^ 24 + 11 * q ^ 22 -
      8 * q ^ 20 + 4 * q ^ 18 - q ^ 16, q ^ 27 - 5 * q ^ 25 + 10 * q ^ 23 - 11 * q ^ 21 +
      7 * q ^ 19 - q ^ 17 - 3 * q ^ 15 + 3 * q ^ 13 - q ^ 11]

theorem m42B0_3_eq (q : R) : m42s23 q (m42B0_2 q) = m42B0_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B0_2, m42B0_3] <;> try ring

theorem m42B0_tr (q : R) : m42s13 q (m42B0_3 q) 0 =
    -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 + 9 * q ^ 22 - 5 * q ^ 20 - 2 * q ^ 18 + 6 * q ^ 16 -
      7 * q ^ 14 + 4 * q ^ 12 - q ^ 10 := by
  simp [m42s13, m42l1, m42l3, m42B0_3]
  try ring

/-- A column. -/
def m42C0_1 (q : R) : Fin 9 → R :=
  ![q ^ 20 - 4 * q ^ 18 + 10 * q ^ 16 - 15 * q ^ 14 + 15 * q ^ 12 - 11 * q ^ 10 + 5 * q ^ 8 -
      q ^ 6, -q ^ 21 + 5 * q ^ 19 - 12 * q ^ 17 + 16 * q ^ 15 - 16 * q ^ 13 + 11 * q ^ 11 -
      5 * q ^ 9 + q ^ 7, q ^ 20 - 5 * q ^ 18 + 11 * q ^ 16 - 15 * q ^ 14 + 15 * q ^ 12 -
      11 * q ^ 10 + 5 * q ^ 8 - q ^ 6, -q ^ 21 + 4 * q ^ 19 - 7 * q ^ 17 + 8 * q ^ 15 -
      7 * q ^ 13 + 4 * q ^ 11 - q ^ 9, q ^ 22 - 5 * q ^ 20 + 10 * q ^ 18 - 11 * q ^ 16 +
      8 * q ^ 14 - 4 * q ^ 12 + q ^ 10, -q ^ 21 + 5 * q ^ 19 - 10 * q ^ 17 + 10 * q ^ 15 -
      4 * q ^ 13 - 3 * q ^ 11 + 6 * q ^ 9 - 4 * q ^ 7 + q ^ 5, q ^ 22 - 4 * q ^ 20 + 6 * q ^ 18 -
      4 * q ^ 16 + 3 * q ^ 12 - 3 * q ^ 10 + q ^ 8, 0, -q ^ 23 + 4 * q ^ 21 - 6 * q ^ 19 +
      5 * q ^ 17 - 3 * q ^ 15 + q ^ 13]

theorem m42C0_1_eq (q : R) : m42s12 q (m42F0_6 q) = m42C0_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F0_6, m42C0_1] <;> try ring

/-- A column. -/
def m42C0_2 (q : R) : Fin 9 → R :=
  ![q ^ 22 - 4 * q ^ 20 + 10 * q ^ 18 - 15 * q ^ 16 + 15 * q ^ 14 - 11 * q ^ 12 + 5 * q ^ 10 -
      q ^ 8, -q ^ 23 + 4 * q ^ 21 - 9 * q ^ 19 + 11 * q ^ 17 - 9 * q ^ 15 + 5 * q ^ 13 - q ^ 11,
      q ^ 24 - 4 * q ^ 22 + 8 * q ^ 20 - 9 * q ^ 18 + 8 * q ^ 16 - 4 * q ^ 14 + q ^ 12, -q ^ 23 +
      4 * q ^ 21 - 7 * q ^ 19 + 8 * q ^ 17 - 7 * q ^ 15 + 4 * q ^ 13 - q ^ 11, q ^ 24 -
      4 * q ^ 22 + 7 * q ^ 20 - 5 * q ^ 18 + 3 * q ^ 14 - 3 * q ^ 12 + q ^ 10, -q ^ 25 +
      3 * q ^ 23 - 2 * q ^ 21 - 5 * q ^ 19 + 11 * q ^ 17 - 11 * q ^ 15 + 7 * q ^ 13 - 2 * q ^ 11,
      q ^ 24 - 4 * q ^ 22 + 6 * q ^ 20 - 4 * q ^ 18 + 3 * q ^ 14 - 3 * q ^ 12 + q ^ 10, q ^ 26 -
      4 * q ^ 24 + 6 * q ^ 22 - 5 * q ^ 20 + 3 * q ^ 18 - q ^ 16, -q ^ 25 + 4 * q ^ 23 -
      6 * q ^ 21 + 5 * q ^ 19 - 4 * q ^ 17 + 4 * q ^ 15 - 4 * q ^ 13 + 3 * q ^ 11 - q ^ 9]

theorem m42C0_2_eq (q : R) : m42s23 q (m42C0_1 q) = m42C0_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C0_1, m42C0_2] <;> try ring

/-- A column. -/
def m42C0_3 (q : R) : Fin 9 → R :=
  ![q ^ 24 - 5 * q ^ 22 + 13 * q ^ 20 - 21 * q ^ 18 + 24 * q ^ 16 - 20 * q ^ 14 + 12 * q ^ 12 -
      5 * q ^ 10 + q ^ 8, -q ^ 25 + 4 * q ^ 23 - 9 * q ^ 21 + 11 * q ^ 19 - 9 * q ^ 17 +
      5 * q ^ 15 - q ^ 13, -q ^ 28 + 6 * q ^ 26 - 16 * q ^ 24 + 25 * q ^ 22 - 27 * q ^ 20 +
      20 * q ^ 18 - 10 * q ^ 16 + 2 * q ^ 14, -q ^ 25 + 4 * q ^ 23 - 7 * q ^ 21 + 8 * q ^ 19 -
      7 * q ^ 17 + 4 * q ^ 15 - q ^ 13, q ^ 26 - 4 * q ^ 24 + 7 * q ^ 22 - 5 * q ^ 20 +
      3 * q ^ 16 - 3 * q ^ 14 + q ^ 12, q ^ 29 - 5 * q ^ 27 + 8 * q ^ 25 - 20 * q ^ 21 +
      39 * q ^ 19 - 42 * q ^ 17 + 31 * q ^ 15 - 15 * q ^ 13 + 5 * q ^ 11 - q ^ 9, q ^ 26 -
      4 * q ^ 24 + 6 * q ^ 22 - 4 * q ^ 20 + 3 * q ^ 16 - 3 * q ^ 14 + q ^ 12, -q ^ 30 +
      5 * q ^ 28 - 10 * q ^ 26 + 11 * q ^ 24 - 8 * q ^ 22 + 5 * q ^ 20 - 4 * q ^ 18 + 4 * q ^ 16 -
      3 * q ^ 14 + q ^ 12, -q ^ 27 + 4 * q ^ 25 - 6 * q ^ 23 + 5 * q ^ 21 - 4 * q ^ 19 +
      4 * q ^ 17 - 4 * q ^ 15 + 3 * q ^ 13 - q ^ 11]

theorem m42C0_3_eq (q : R) : m42s13 q (m42C0_2 q) = m42C0_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C0_2, m42C0_3] <;> try ring

/-- A column. -/
def m42C0_4 (q : R) : Fin 9 → R :=
  ![q ^ 26 - 5 * q ^ 24 + 13 * q ^ 22 - 21 * q ^ 20 + 24 * q ^ 18 - 20 * q ^ 16 + 12 * q ^ 14 -
      5 * q ^ 12 + q ^ 10, -q ^ 31 + 6 * q ^ 29 - 18 * q ^ 27 + 33 * q ^ 25 - 42 * q ^ 23 +
      35 * q ^ 21 - 16 * q ^ 19 - 4 * q ^ 17 + 13 * q ^ 15 - 11 * q ^ 13 + 5 * q ^ 11 - q ^ 9,
      q ^ 32 - 6 * q ^ 30 + 18 * q ^ 28 - 33 * q ^ 26 + 43 * q ^ 24 - 39 * q ^ 22 + 26 * q ^ 20 -
      11 * q ^ 18 + 2 * q ^ 16, -q ^ 27 + 4 * q ^ 25 - 7 * q ^ 23 + 8 * q ^ 21 - 7 * q ^ 19 +
      4 * q ^ 17 - q ^ 15, q ^ 32 - 5 * q ^ 30 + 10 * q ^ 28 - 8 * q ^ 26 - 8 * q ^ 24 +
      36 * q ^ 22 - 58 * q ^ 20 + 61 * q ^ 18 - 44 * q ^ 16 + 22 * q ^ 14 - 7 * q ^ 12 + q ^ 10,
      -q ^ 33 + 5 * q ^ 31 - 10 * q ^ 29 + 7 * q ^ 27 + 12 * q ^ 25 - 43 * q ^ 23 + 63 * q ^ 21 -
      61 * q ^ 19 + 41 * q ^ 17 - 19 * q ^ 15 + 6 * q ^ 13 - q ^ 11, q ^ 28 - 4 * q ^ 26 +
      6 * q ^ 24 - 4 * q ^ 22 + 3 * q ^ 18 - 3 * q ^ 16 + q ^ 14, q ^ 34 - 5 * q ^ 32 +
      11 * q ^ 30 - 15 * q ^ 28 + 14 * q ^ 26 - 10 * q ^ 24 + 8 * q ^ 22 - 8 * q ^ 20 +
      7 * q ^ 18 - 4 * q ^ 16 + q ^ 14, -q ^ 33 + 5 * q ^ 31 - 11 * q ^ 29 + 15 * q ^ 27 -
      14 * q ^ 25 + 10 * q ^ 23 - 9 * q ^ 21 + 12 * q ^ 19 - 14 * q ^ 17 + 11 * q ^ 15 -
      5 * q ^ 13 + q ^ 11]

theorem m42C0_4_eq (q : R) : m42s23 q (m42C0_3 q) = m42C0_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C0_3, m42C0_4] <;> try ring

theorem m42C0_tr (q : R) : m42s23 q (m42C0_4 q) 0 =
    q ^ 28 - 5 * q ^ 26 + 13 * q ^ 24 - 21 * q ^ 22 + 24 * q ^ 20 - 20 * q ^ 18 + 12 * q ^ 16 -
      5 * q ^ 14 + q ^ 12 := by
  simp [m42s23, m42l2, m42l3, m42C0_4]
  try ring

/-- A column. -/
def m42F1_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 2, -q, 0, 0, 0, 0, 0, 0]

theorem m42F1_1_eq (q : R) : m42s34 q (Pi.single 1 1) = m42F1_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F1_1] <;> try ring

/-- A column. -/
def m42F1_2 (q : R) : Fin 9 → R :=
  ![0, q ^ 4, -2 * q ^ 3 + q, q ^ 4, 0, 0, 0, 0, 0]

theorem m42F1_2_eq (q : R) : m42s34 q (m42F1_1 q) = m42F1_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F1_1, m42F1_2] <;> try ring

/-- A column. -/
def m42F1_3 (q : R) : Fin 9 → R :=
  ![0, q ^ 6, q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, -q ^ 8 + 2 * q ^ 6 - q ^ 4, 0, 0, 0, 0, 0]

theorem m42F1_3_eq (q : R) : m42s34 q (m42F1_2 q) = m42F1_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F1_2, m42F1_3] <;> try ring

/-- A column. -/
def m42F1_4 (q : R) : Fin 9 → R :=
  ![-q ^ 9, q ^ 8 - q ^ 6, q ^ 9 - 4 * q ^ 7 + 6 * q ^ 5 - 4 * q ^ 3 + q, -q ^ 10 + 3 * q ^ 8 -
      3 * q ^ 6 + q ^ 4, 0, -q ^ 10 + 3 * q ^ 8 - 3 * q ^ 6 + q ^ 4, q ^ 11 - 2 * q ^ 9 + q ^ 7, 0,
      0]

theorem m42F1_4_eq (q : R) : m42s01 q (m42F1_3 q) = m42F1_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F1_3, m42F1_4] <;> try ring

/-- A column. -/
def m42F1_5 (q : R) : Fin 9 → R :=
  ![q ^ 13 - q ^ 11 + q ^ 9, -q ^ 12 + q ^ 10 - 2 * q ^ 8 + q ^ 6, -q ^ 13 + 4 * q ^ 11 -
      8 * q ^ 9 + 11 * q ^ 7 - 10 * q ^ 5 + 5 * q ^ 3 - q, q ^ 14 - 3 * q ^ 12 + 5 * q ^ 10 -
      6 * q ^ 8 + 4 * q ^ 6 - q ^ 4, 0, q ^ 14 - 4 * q ^ 12 + 7 * q ^ 10 - 7 * q ^ 8 + 4 * q ^ 6 -
      q ^ 4, -q ^ 15 + 3 * q ^ 13 - 4 * q ^ 11 + 3 * q ^ 9 - q ^ 7, 0, 0]

theorem m42F1_5_eq (q : R) : m42s01 q (m42F1_4 q) = m42F1_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F1_4, m42F1_5] <;> try ring

/-- A column. -/
def m42F1_6 (q : R) : Fin 9 → R :=
  ![-q ^ 17 + 2 * q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - q ^ 9, q ^ 16 - 2 * q ^ 14 + 3 * q ^ 12 -
      3 * q ^ 10 + 3 * q ^ 8 - q ^ 6, q ^ 17 - 5 * q ^ 15 + 12 * q ^ 13 - 19 * q ^ 11 +
      23 * q ^ 9 - 22 * q ^ 7 + 15 * q ^ 5 - 6 * q ^ 3 + q, -q ^ 18 + 4 * q ^ 16 - 8 * q ^ 14 +
      11 * q ^ 12 - 12 * q ^ 10 + 10 * q ^ 8 - 5 * q ^ 6 + q ^ 4, 0, -q ^ 18 + 5 * q ^ 16 -
      11 * q ^ 14 + 15 * q ^ 12 - 15 * q ^ 10 + 11 * q ^ 8 - 5 * q ^ 6 + q ^ 4, q ^ 19 -
      4 * q ^ 17 + 7 * q ^ 15 - 8 * q ^ 13 + 7 * q ^ 11 - 4 * q ^ 9 + q ^ 7, 0, 0]

theorem m42F1_6_eq (q : R) : m42s01 q (m42F1_5 q) = m42F1_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F1_5, m42F1_6] <;> try ring

/-- A column. -/
def m42B1_1 (q : R) : Fin 9 → R :=
  ![-q ^ 19 + 2 * q ^ 17 - 2 * q ^ 15 + 2 * q ^ 13 - q ^ 11, q ^ 18 - q ^ 16 - q ^ 14 +
      3 * q ^ 12 - 5 * q ^ 10 + 6 * q ^ 8 - 4 * q ^ 6 + q ^ 4, -2 * q ^ 17 + 5 * q ^ 15 -
      8 * q ^ 13 + 9 * q ^ 11 - 9 * q ^ 9 + 5 * q ^ 7 - q ^ 5, -q ^ 20 + 4 * q ^ 18 - 8 * q ^ 16 +
      11 * q ^ 14 - 12 * q ^ 12 + 10 * q ^ 10 - 5 * q ^ 8 + q ^ 6, -2 * q ^ 17 + 5 * q ^ 15 -
      6 * q ^ 13 + 6 * q ^ 11 - 4 * q ^ 9 + q ^ 7, 2 * q ^ 18 - 5 * q ^ 16 + 6 * q ^ 14 -
      6 * q ^ 12 + 4 * q ^ 10 - q ^ 8, q ^ 21 - 4 * q ^ 19 + 7 * q ^ 17 - 8 * q ^ 15 + 7 * q ^ 13 -
      4 * q ^ 11 + q ^ 9, 0, -q ^ 20 + 4 * q ^ 18 - 7 * q ^ 16 + 8 * q ^ 14 - 7 * q ^ 12 +
      4 * q ^ 10 - q ^ 8]

theorem m42B1_1_eq (q : R) : m42s23 q (m42F1_6 q) = m42B1_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F1_6, m42B1_1] <;> try ring

/-- A column. -/
def m42B1_2 (q : R) : Fin 9 → R :=
  ![-q ^ 17 + 3 * q ^ 15 - 5 * q ^ 13 + 6 * q ^ 11 - 6 * q ^ 9 + 4 * q ^ 7 - q ^ 5, q ^ 20 -
      q ^ 18 - q ^ 16 + 3 * q ^ 14 - 5 * q ^ 12 + 6 * q ^ 10 - 4 * q ^ 8 + q ^ 6, q ^ 23 -
      3 * q ^ 21 + 4 * q ^ 19 - 2 * q ^ 17 + 4 * q ^ 13 - 6 * q ^ 11 + 4 * q ^ 9 - q ^ 7, -q ^ 22 +
      4 * q ^ 20 - 8 * q ^ 18 + 11 * q ^ 16 - 12 * q ^ 14 + 10 * q ^ 12 - 5 * q ^ 10 + q ^ 8,
      -2 * q ^ 19 + 5 * q ^ 17 - 6 * q ^ 15 + 6 * q ^ 13 - 4 * q ^ 11 + q ^ 9, -q ^ 22 +
      4 * q ^ 20 - 7 * q ^ 18 + 6 * q ^ 16 - 4 * q ^ 14 - q ^ 12 + 5 * q ^ 10 - 4 * q ^ 8 + q ^ 6,
      q ^ 21 - 4 * q ^ 19 + 8 * q ^ 17 - 11 * q ^ 15 + 12 * q ^ 13 - 10 * q ^ 11 + 5 * q ^ 9 -
      q ^ 7, q ^ 23 - 4 * q ^ 21 + 7 * q ^ 19 - 8 * q ^ 17 + 7 * q ^ 15 - 4 * q ^ 13 + q ^ 11,
      -q ^ 22 + 4 * q ^ 20 - 7 * q ^ 18 + 8 * q ^ 16 - 7 * q ^ 14 + 4 * q ^ 12 - q ^ 10]

theorem m42B1_2_eq (q : R) : m42s13 q (m42B1_1 q) = m42B1_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B1_1, m42B1_2] <;> try ring

/-- A column. -/
def m42B1_3 (q : R) : Fin 9 → R :=
  ![-q ^ 19 + 3 * q ^ 17 - 5 * q ^ 15 + 6 * q ^ 13 - 6 * q ^ 11 + 4 * q ^ 9 - q ^ 7, q ^ 26 -
      4 * q ^ 24 + 9 * q ^ 22 - 12 * q ^ 20 + 12 * q ^ 18 - 7 * q ^ 16 + q ^ 14 + 4 * q ^ 12 -
      4 * q ^ 10 + q ^ 8, -q ^ 27 + 4 * q ^ 25 - 9 * q ^ 23 + 11 * q ^ 21 - 10 * q ^ 19 +
      5 * q ^ 17 + q ^ 15 - 5 * q ^ 13 + 4 * q ^ 11 - q ^ 9, -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 +
      11 * q ^ 18 - 12 * q ^ 16 + 10 * q ^ 14 - 5 * q ^ 12 + q ^ 10, -q ^ 25 + 5 * q ^ 23 -
      13 * q ^ 21 + 20 * q ^ 19 - 23 * q ^ 17 + 18 * q ^ 15 - 9 * q ^ 13 + 3 * q ^ 9 - q ^ 7,
      q ^ 26 - 5 * q ^ 24 + 13 * q ^ 22 - 18 * q ^ 20 + 18 * q ^ 18 - 12 * q ^ 16 + 3 * q ^ 14 +
      4 * q ^ 12 - 4 * q ^ 10 + q ^ 8, q ^ 23 - 4 * q ^ 21 + 8 * q ^ 19 - 11 * q ^ 17 +
      12 * q ^ 15 - 10 * q ^ 13 + 5 * q ^ 11 - q ^ 9, -q ^ 27 + 5 * q ^ 25 - 11 * q ^ 23 +
      15 * q ^ 21 - 15 * q ^ 19 + 11 * q ^ 17 - 5 * q ^ 15 + q ^ 13, q ^ 26 - 5 * q ^ 24 +
      11 * q ^ 22 - 15 * q ^ 20 + 14 * q ^ 18 - 8 * q ^ 16 + 5 * q ^ 12 - 4 * q ^ 10 + q ^ 8]

theorem m42B1_3_eq (q : R) : m42s23 q (m42B1_2 q) = m42B1_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B1_2, m42B1_3] <;> try ring

theorem m42B1_tr (q : R) : m42s13 q (m42B1_3 q) 1 =
    q ^ 28 - 4 * q ^ 26 + 9 * q ^ 24 - 12 * q ^ 22 + 12 * q ^ 20 - 7 * q ^ 18 + q ^ 16 +
      4 * q ^ 14 - 4 * q ^ 12 + q ^ 10 := by
  simp [m42s13, m42l1, m42l3, m42B1_3]
  try ring

/-- A column. -/
def m42C1_1 (q : R) : Fin 9 → R :=
  ![q ^ 19 - 4 * q ^ 17 + 11 * q ^ 15 - 18 * q ^ 13 + 23 * q ^ 11 - 22 * q ^ 9 + 15 * q ^ 7 -
      6 * q ^ 5 + q ^ 3, -q ^ 20 + 5 * q ^ 18 - 13 * q ^ 16 + 20 * q ^ 14 - 25 * q ^ 12 +
      23 * q ^ 10 - 15 * q ^ 8 + 6 * q ^ 6 - q ^ 4, q ^ 19 - 5 * q ^ 17 + 12 * q ^ 15 -
      19 * q ^ 13 + 23 * q ^ 11 - 22 * q ^ 9 + 15 * q ^ 7 - 6 * q ^ 5 + q ^ 3, -q ^ 20 +
      4 * q ^ 18 - 8 * q ^ 16 + 11 * q ^ 14 - 12 * q ^ 12 + 10 * q ^ 10 - 5 * q ^ 8 + q ^ 6,
      q ^ 21 - 5 * q ^ 19 + 11 * q ^ 17 - 15 * q ^ 15 + 15 * q ^ 13 - 11 * q ^ 11 + 5 * q ^ 9 -
      q ^ 7, -q ^ 20 + 5 * q ^ 18 - 11 * q ^ 16 + 14 * q ^ 14 - 11 * q ^ 12 + 3 * q ^ 10 +
      6 * q ^ 8 - 9 * q ^ 6 + 5 * q ^ 4 - q ^ 2, q ^ 21 - 4 * q ^ 19 + 7 * q ^ 17 - 7 * q ^ 15 +
      4 * q ^ 13 + q ^ 11 - 5 * q ^ 9 + 4 * q ^ 7 - q ^ 5, 0, -q ^ 22 + 4 * q ^ 20 - 7 * q ^ 18 +
      8 * q ^ 16 - 7 * q ^ 14 + 4 * q ^ 12 - q ^ 10]

theorem m42C1_1_eq (q : R) : m42s12 q (m42F1_6 q) = m42C1_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F1_6, m42C1_1] <;> try ring

/-- A column. -/
def m42C1_2 (q : R) : Fin 9 → R :=
  ![q ^ 21 - 4 * q ^ 19 + 11 * q ^ 17 - 18 * q ^ 15 + 23 * q ^ 13 - 22 * q ^ 11 + 15 * q ^ 9 -
      6 * q ^ 7 + q ^ 5, -q ^ 22 + 4 * q ^ 20 - 10 * q ^ 18 + 14 * q ^ 16 - 16 * q ^ 14 +
      13 * q ^ 12 - 6 * q ^ 10 + q ^ 8, q ^ 23 - 4 * q ^ 21 + 9 * q ^ 19 - 12 * q ^ 17 +
      14 * q ^ 15 - 11 * q ^ 13 + 5 * q ^ 11 - q ^ 9, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 +
      11 * q ^ 16 - 12 * q ^ 14 + 10 * q ^ 12 - 5 * q ^ 10 + q ^ 8, q ^ 23 - 4 * q ^ 21 +
      8 * q ^ 19 - 8 * q ^ 17 + 5 * q ^ 15 + q ^ 13 - 5 * q ^ 11 + 4 * q ^ 9 - q ^ 7, -q ^ 24 +
      3 * q ^ 22 - 3 * q ^ 20 - 3 * q ^ 18 + 10 * q ^ 16 - 16 * q ^ 14 + 16 * q ^ 12 - 9 * q ^ 10 +
      2 * q ^ 8, q ^ 23 - 4 * q ^ 21 + 7 * q ^ 19 - 7 * q ^ 17 + 4 * q ^ 15 + q ^ 13 - 5 * q ^ 11 +
      4 * q ^ 9 - q ^ 7, q ^ 25 - 4 * q ^ 23 + 7 * q ^ 21 - 8 * q ^ 19 + 7 * q ^ 17 - 4 * q ^ 15 +
      q ^ 13, -q ^ 24 + 4 * q ^ 22 - 7 * q ^ 20 + 8 * q ^ 18 - 8 * q ^ 16 + 7 * q ^ 14 -
      6 * q ^ 12 + 6 * q ^ 10 - 4 * q ^ 8 + q ^ 6]

theorem m42C1_2_eq (q : R) : m42s23 q (m42C1_1 q) = m42C1_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C1_1, m42C1_2] <;> try ring

/-- A column. -/
def m42C1_3 (q : R) : Fin 9 → R :=
  ![q ^ 23 - 5 * q ^ 21 + 14 * q ^ 19 - 25 * q ^ 17 + 34 * q ^ 15 - 36 * q ^ 13 + 28 * q ^ 11 -
      16 * q ^ 9 + 6 * q ^ 7 - q ^ 5, -q ^ 24 + 4 * q ^ 22 - 10 * q ^ 20 + 14 * q ^ 18 -
      16 * q ^ 16 + 13 * q ^ 14 - 6 * q ^ 12 + q ^ 10, -q ^ 27 + 6 * q ^ 25 - 17 * q ^ 23 +
      30 * q ^ 21 - 39 * q ^ 19 + 39 * q ^ 17 - 28 * q ^ 15 + 12 * q ^ 13 - 2 * q ^ 11, -q ^ 24 +
      4 * q ^ 22 - 8 * q ^ 20 + 11 * q ^ 18 - 12 * q ^ 16 + 10 * q ^ 14 - 5 * q ^ 12 + q ^ 10,
      q ^ 25 - 4 * q ^ 23 + 8 * q ^ 21 - 8 * q ^ 19 + 5 * q ^ 17 + q ^ 15 - 5 * q ^ 13 +
      4 * q ^ 11 - q ^ 9, q ^ 28 - 5 * q ^ 26 + 9 * q ^ 24 - 4 * q ^ 22 - 15 * q ^ 20 +
      41 * q ^ 18 - 61 * q ^ 16 + 62 * q ^ 14 - 42 * q ^ 12 + 19 * q ^ 10 - 6 * q ^ 8 + q ^ 6,
      q ^ 25 - 4 * q ^ 23 + 7 * q ^ 21 - 7 * q ^ 19 + 4 * q ^ 17 + q ^ 15 - 5 * q ^ 13 +
      4 * q ^ 11 - q ^ 9, -q ^ 29 + 5 * q ^ 27 - 11 * q ^ 25 + 15 * q ^ 23 - 15 * q ^ 21 +
      12 * q ^ 19 - 8 * q ^ 17 + 6 * q ^ 15 - 6 * q ^ 13 + 4 * q ^ 11 - q ^ 9, -q ^ 26 +
      4 * q ^ 24 - 7 * q ^ 22 + 8 * q ^ 20 - 8 * q ^ 18 + 7 * q ^ 16 - 6 * q ^ 14 + 6 * q ^ 12 -
      4 * q ^ 10 + q ^ 8]

theorem m42C1_3_eq (q : R) : m42s13 q (m42C1_2 q) = m42C1_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C1_2, m42C1_3] <;> try ring

/-- A column. -/
def m42C1_4 (q : R) : Fin 9 → R :=
  ![q ^ 25 - 5 * q ^ 23 + 14 * q ^ 21 - 25 * q ^ 19 + 34 * q ^ 17 - 36 * q ^ 15 + 28 * q ^ 13 -
      16 * q ^ 11 + 6 * q ^ 9 - q ^ 7, -q ^ 30 + 6 * q ^ 28 - 19 * q ^ 26 + 38 * q ^ 24 -
      56 * q ^ 22 + 60 * q ^ 20 - 45 * q ^ 18 + 17 * q ^ 16 + 10 * q ^ 14 - 20 * q ^ 12 +
      15 * q ^ 10 - 6 * q ^ 8 + q ^ 6, q ^ 31 - 6 * q ^ 29 + 19 * q ^ 27 - 38 * q ^ 25 +
      57 * q ^ 23 - 64 * q ^ 21 + 56 * q ^ 19 - 35 * q ^ 17 + 13 * q ^ 15 - 2 * q ^ 13, -q ^ 26 +
      4 * q ^ 24 - 8 * q ^ 22 + 11 * q ^ 20 - 12 * q ^ 18 + 10 * q ^ 16 - 5 * q ^ 14 + q ^ 12,
      q ^ 31 - 5 * q ^ 29 + 11 * q ^ 27 - 12 * q ^ 25 - q ^ 23 + 32 * q ^ 21 - 69 * q ^ 19 +
      93 * q ^ 17 - 89 * q ^ 15 + 60 * q ^ 13 - 28 * q ^ 11 + 8 * q ^ 9 - q ^ 7, -q ^ 32 +
      5 * q ^ 30 - 11 * q ^ 28 + 11 * q ^ 26 + 5 * q ^ 24 - 40 * q ^ 22 + 77 * q ^ 20 -
      98 * q ^ 18 + 88 * q ^ 16 - 55 * q ^ 14 + 24 * q ^ 12 - 7 * q ^ 10 + q ^ 8, q ^ 27 -
      4 * q ^ 25 + 7 * q ^ 23 - 7 * q ^ 21 + 4 * q ^ 19 + q ^ 17 - 5 * q ^ 15 + 4 * q ^ 13 -
      q ^ 11, q ^ 33 - 5 * q ^ 31 + 12 * q ^ 29 - 19 * q ^ 27 + 22 * q ^ 25 - 20 * q ^ 23 +
      16 * q ^ 21 - 13 * q ^ 19 + 12 * q ^ 17 - 10 * q ^ 15 + 5 * q ^ 13 - q ^ 11, -q ^ 32 +
      5 * q ^ 30 - 12 * q ^ 28 + 19 * q ^ 26 - 22 * q ^ 24 + 20 * q ^ 22 - 17 * q ^ 20 +
      17 * q ^ 18 - 20 * q ^ 16 + 21 * q ^ 14 - 15 * q ^ 12 + 6 * q ^ 10 - q ^ 8]

theorem m42C1_4_eq (q : R) : m42s23 q (m42C1_3 q) = m42C1_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C1_3, m42C1_4] <;> try ring

theorem m42C1_tr (q : R) : m42s23 q (m42C1_4 q) 1 =
    q ^ 34 - 7 * q ^ 32 + 26 * q ^ 30 - 64 * q ^ 28 + 117 * q ^ 26 - 161 * q ^ 24 + 169 * q ^ 22 -
      127 * q ^ 20 + 51 * q ^ 18 + 22 * q ^ 16 - 57 * q ^ 14 + 51 * q ^ 12 - 27 * q ^ 10 +
      8 * q ^ 8 - q ^ 6 := by
  simp [m42s23, m42l2, m42l3, m42C1_4]
  try ring

/-- A column. -/
def m42F2_1 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 2 - 1, -q ^ 3, 0, 0, 0, 0, 0]

theorem m42F2_1_eq (q : R) : m42s34 q (Pi.single 2 1) = m42F2_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F2_1] <;> try ring

/-- A column. -/
def m42F2_2 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, q ^ 7 - q ^ 5 + q ^ 3, 0, 0, 0, 0, 0]

theorem m42F2_2_eq (q : R) : m42s34 q (m42F2_1 q) = m42F2_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F2_1, m42F2_2] <;> try ring

/-- A column. -/
def m42F2_3 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, -q ^ 11 + 2 * q ^ 9 -
      2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, 0, 0, 0, 0, 0]

theorem m42F2_3_eq (q : R) : m42s34 q (m42F2_2 q) = m42F2_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F2_2, m42F2_3] <;> try ring

/-- A column. -/
def m42F2_4 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 12 - 3 * q ^ 10 + 5 * q ^ 8 - 6 * q ^ 6 + 6 * q ^ 4 - 4 * q ^ 2 + 1, -q ^ 13 +
      3 * q ^ 11 - 4 * q ^ 9 + 4 * q ^ 7 - 3 * q ^ 5 + q ^ 3, 0, -q ^ 13 + 2 * q ^ 11 - 3 * q ^ 9 +
      3 * q ^ 7 - 3 * q ^ 5 + q ^ 3, q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + q ^ 6, 0, 0]

theorem m42F2_4_eq (q : R) : m42s01 q (m42F2_3 q) = m42F2_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F2_3, m42F2_4] <;> try ring

/-- A column. -/
def m42F2_5 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 16 + 3 * q ^ 14 - 7 * q ^ 12 + 11 * q ^ 10 - 14 * q ^ 8 + 13 * q ^ 6 - 10 * q ^ 4 +
      5 * q ^ 2 - 1, q ^ 17 - 3 * q ^ 15 + 6 * q ^ 13 - 9 * q ^ 11 + 9 * q ^ 9 - 7 * q ^ 7 +
      4 * q ^ 5 - q ^ 3, 0, q ^ 17 - 3 * q ^ 15 + 6 * q ^ 13 - 8 * q ^ 11 + 9 * q ^ 9 - 7 * q ^ 7 +
      4 * q ^ 5 - q ^ 3, -q ^ 18 + 3 * q ^ 16 - 5 * q ^ 14 + 6 * q ^ 12 - 5 * q ^ 10 + 3 * q ^ 8 -
      q ^ 6, 0, 0]

theorem m42F2_5_eq (q : R) : m42s01 q (m42F2_4 q) = m42F2_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F2_4, m42F2_5] <;> try ring

/-- A column. -/
def m42F2_6 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 20 - 4 * q ^ 18 + 10 * q ^ 16 - 18 * q ^ 14 + 27 * q ^ 12 - 32 * q ^ 10 +
      31 * q ^ 8 - 24 * q ^ 6 + 15 * q ^ 4 - 6 * q ^ 2 + 1, -q ^ 21 + 4 * q ^ 19 - 9 * q ^ 17 +
      15 * q ^ 15 - 20 * q ^ 13 + 21 * q ^ 11 - 17 * q ^ 9 + 11 * q ^ 7 - 5 * q ^ 5 + q ^ 3, 0,
      -q ^ 21 + 4 * q ^ 19 - 9 * q ^ 17 + 15 * q ^ 15 - 20 * q ^ 13 + 21 * q ^ 11 - 17 * q ^ 9 +
      11 * q ^ 7 - 5 * q ^ 5 + q ^ 3, q ^ 22 - 4 * q ^ 20 + 8 * q ^ 18 - 12 * q ^ 16 +
      14 * q ^ 14 - 12 * q ^ 12 + 8 * q ^ 10 - 4 * q ^ 8 + q ^ 6, 0, 0]

theorem m42F2_6_eq (q : R) : m42s01 q (m42F2_5 q) = m42F2_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F2_5, m42F2_6] <;> try ring

/-- A column. -/
def m42B2_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 19 - 3 * q ^ 17 + 7 * q ^ 15 - 11 * q ^ 13 + 14 * q ^ 11 - 13 * q ^ 9 + 10 * q ^ 7 -
      5 * q ^ 5 + q ^ 3, -q ^ 20 + 3 * q ^ 18 - 7 * q ^ 16 + 11 * q ^ 14 - 14 * q ^ 12 +
      13 * q ^ 10 - 10 * q ^ 8 + 5 * q ^ 6 - q ^ 4, -q ^ 23 + 4 * q ^ 21 - 9 * q ^ 19 +
      15 * q ^ 17 - 20 * q ^ 15 + 21 * q ^ 13 - 17 * q ^ 11 + 11 * q ^ 9 - 5 * q ^ 7 + q ^ 5,
      -q ^ 20 + 3 * q ^ 18 - 6 * q ^ 16 + 9 * q ^ 14 - 9 * q ^ 12 + 7 * q ^ 10 - 4 * q ^ 8 + q ^ 6,
      q ^ 21 - 3 * q ^ 19 + 6 * q ^ 17 - 9 * q ^ 15 + 9 * q ^ 13 - 7 * q ^ 11 + 4 * q ^ 9 - q ^ 7,
      q ^ 24 - 4 * q ^ 22 + 8 * q ^ 20 - 12 * q ^ 18 + 14 * q ^ 16 - 12 * q ^ 14 + 8 * q ^ 12 -
      4 * q ^ 10 + q ^ 8, 0, -q ^ 23 + 4 * q ^ 21 - 8 * q ^ 19 + 12 * q ^ 17 - 14 * q ^ 15 +
      12 * q ^ 13 - 8 * q ^ 11 + 4 * q ^ 9 - q ^ 7]

theorem m42B2_1_eq (q : R) : m42s23 q (m42F2_6 q) = m42B2_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F2_6, m42B2_1] <;> try ring

/-- A column. -/
def m42B2_2 (q : R) : Fin 9 → R :=
  ![-q ^ 20 + 3 * q ^ 18 - 7 * q ^ 16 + 11 * q ^ 14 - 14 * q ^ 12 + 13 * q ^ 10 - 10 * q ^ 8 +
      5 * q ^ 6 - q ^ 4, q ^ 21 - 3 * q ^ 19 + 7 * q ^ 17 - 11 * q ^ 15 + 14 * q ^ 13 -
      13 * q ^ 11 + 10 * q ^ 9 - 5 * q ^ 7 + q ^ 5, q ^ 26 - 3 * q ^ 24 + 5 * q ^ 22 - 5 * q ^ 20 +
      2 * q ^ 18 + 4 * q ^ 16 - 10 * q ^ 14 + 12 * q ^ 12 - 10 * q ^ 10 + 5 * q ^ 8 - q ^ 6,
      -q ^ 25 + 4 * q ^ 23 - 9 * q ^ 21 + 15 * q ^ 19 - 20 * q ^ 17 + 21 * q ^ 15 - 17 * q ^ 13 +
      11 * q ^ 11 - 5 * q ^ 9 + q ^ 7, -q ^ 22 + 3 * q ^ 20 - 6 * q ^ 18 + 9 * q ^ 16 -
      9 * q ^ 14 + 7 * q ^ 12 - 4 * q ^ 10 + q ^ 8, -q ^ 25 + 4 * q ^ 23 - 8 * q ^ 21 +
      11 * q ^ 19 - 11 * q ^ 17 + 5 * q ^ 15 + 3 * q ^ 13 - 8 * q ^ 11 + 9 * q ^ 9 - 5 * q ^ 7 +
      q ^ 5, q ^ 24 - 4 * q ^ 22 + 9 * q ^ 20 - 15 * q ^ 18 + 20 * q ^ 16 - 21 * q ^ 14 +
      17 * q ^ 12 - 11 * q ^ 10 + 5 * q ^ 8 - q ^ 6, q ^ 26 - 4 * q ^ 24 + 8 * q ^ 22 -
      12 * q ^ 20 + 14 * q ^ 18 - 12 * q ^ 16 + 8 * q ^ 14 - 4 * q ^ 12 + q ^ 10, -q ^ 25 +
      4 * q ^ 23 - 8 * q ^ 21 + 12 * q ^ 19 - 14 * q ^ 17 + 12 * q ^ 15 - 8 * q ^ 13 + 4 * q ^ 11 -
      q ^ 9]

theorem m42B2_2_eq (q : R) : m42s13 q (m42B2_1 q) = m42B2_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B2_1, m42B2_2] <;> try ring

/-- A column. -/
def m42B2_3 (q : R) : Fin 9 → R :=
  ![-q ^ 22 + 3 * q ^ 20 - 7 * q ^ 18 + 11 * q ^ 16 - 14 * q ^ 14 + 13 * q ^ 12 - 10 * q ^ 10 +
      5 * q ^ 8 - q ^ 6, q ^ 29 - 4 * q ^ 27 + 9 * q ^ 25 - 13 * q ^ 23 + 14 * q ^ 21 -
      9 * q ^ 19 + 9 * q ^ 15 - 12 * q ^ 13 + 10 * q ^ 11 - 5 * q ^ 9 + q ^ 7, -q ^ 30 +
      4 * q ^ 28 - 9 * q ^ 26 + 13 * q ^ 24 - 14 * q ^ 22 + 9 * q ^ 20 - 9 * q ^ 16 + 12 * q ^ 14 -
      10 * q ^ 12 + 5 * q ^ 10 - q ^ 8, -q ^ 27 + 4 * q ^ 25 - 9 * q ^ 23 + 15 * q ^ 21 -
      20 * q ^ 19 + 21 * q ^ 17 - 17 * q ^ 15 + 11 * q ^ 13 - 5 * q ^ 11 + q ^ 9, -q ^ 28 +
      5 * q ^ 26 - 13 * q ^ 24 + 23 * q ^ 22 - 32 * q ^ 20 + 33 * q ^ 18 - 25 * q ^ 16 +
      11 * q ^ 14 - 5 * q ^ 10 + 4 * q ^ 8 - q ^ 6, q ^ 29 - 5 * q ^ 27 + 13 * q ^ 25 -
      22 * q ^ 23 + 29 * q ^ 21 - 27 * q ^ 19 + 16 * q ^ 17 - 2 * q ^ 15 - 7 * q ^ 13 +
      9 * q ^ 11 - 5 * q ^ 9 + q ^ 7, q ^ 26 - 4 * q ^ 24 + 9 * q ^ 22 - 15 * q ^ 20 +
      20 * q ^ 18 - 21 * q ^ 16 + 17 * q ^ 14 - 11 * q ^ 12 + 5 * q ^ 10 - q ^ 8, -q ^ 30 +
      5 * q ^ 28 - 12 * q ^ 26 + 20 * q ^ 24 - 26 * q ^ 22 + 26 * q ^ 20 - 20 * q ^ 18 +
      12 * q ^ 16 - 5 * q ^ 14 + q ^ 12, q ^ 29 - 5 * q ^ 27 + 12 * q ^ 25 - 20 * q ^ 23 +
      25 * q ^ 21 - 23 * q ^ 19 + 14 * q ^ 17 - 3 * q ^ 15 - 4 * q ^ 13 + 6 * q ^ 11 - 4 * q ^ 9 +
      q ^ 7]

theorem m42B2_3_eq (q : R) : m42s23 q (m42B2_2 q) = m42B2_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B2_2, m42B2_3] <;> try ring

theorem m42B2_tr (q : R) : m42s13 q (m42B2_3 q) 2 =
    q ^ 34 - 5 * q ^ 32 + 14 * q ^ 30 - 26 * q ^ 28 + 36 * q ^ 26 - 38 * q ^ 24 + 29 * q ^ 22 -
      12 * q ^ 20 - 4 * q ^ 18 + 11 * q ^ 16 - 10 * q ^ 14 + 5 * q ^ 12 - q ^ 10 := by
  simp [m42s13, m42l1, m42l3, m42B2_3]
  try ring

/-- A column. -/
def m42C2_1 (q : R) : Fin 9 → R :=
  ![q ^ 22 - 4 * q ^ 20 + 10 * q ^ 18 - 18 * q ^ 16 + 27 * q ^ 14 - 32 * q ^ 12 + 31 * q ^ 10 -
      24 * q ^ 8 + 15 * q ^ 6 - 6 * q ^ 4 + q ^ 2, -q ^ 23 + 4 * q ^ 21 - 10 * q ^ 19 +
      18 * q ^ 17 - 27 * q ^ 15 + 32 * q ^ 13 - 31 * q ^ 11 + 24 * q ^ 9 - 15 * q ^ 7 + 6 * q ^ 5 -
      q ^ 3, q ^ 22 - 4 * q ^ 20 + 10 * q ^ 18 - 18 * q ^ 16 + 27 * q ^ 14 - 32 * q ^ 12 +
      31 * q ^ 10 - 24 * q ^ 8 + 15 * q ^ 6 - 6 * q ^ 4 + q ^ 2, -q ^ 23 + 4 * q ^ 21 -
      9 * q ^ 19 + 15 * q ^ 17 - 20 * q ^ 15 + 21 * q ^ 13 - 17 * q ^ 11 + 11 * q ^ 9 - 5 * q ^ 7 +
      q ^ 5, q ^ 24 - 4 * q ^ 22 + 9 * q ^ 20 - 15 * q ^ 18 + 20 * q ^ 16 - 21 * q ^ 14 +
      17 * q ^ 12 - 11 * q ^ 10 + 5 * q ^ 8 - q ^ 6, -q ^ 23 + 4 * q ^ 21 - 9 * q ^ 19 +
      14 * q ^ 17 - 17 * q ^ 15 + 14 * q ^ 13 - 6 * q ^ 11 - 3 * q ^ 9 + 8 * q ^ 7 - 9 * q ^ 5 +
      5 * q ^ 3 - q, q ^ 24 - 4 * q ^ 22 + 8 * q ^ 20 - 11 * q ^ 18 + 11 * q ^ 16 - 6 * q ^ 14 -
      q ^ 12 + 5 * q ^ 10 - 6 * q ^ 8 + 4 * q ^ 6 - q ^ 4, 0, -q ^ 25 + 4 * q ^ 23 - 8 * q ^ 21 +
      12 * q ^ 19 - 14 * q ^ 17 + 12 * q ^ 15 - 8 * q ^ 13 + 4 * q ^ 11 - q ^ 9]

theorem m42C2_1_eq (q : R) : m42s12 q (m42F2_6 q) = m42C2_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F2_6, m42C2_1] <;> try ring

/-- A column. -/
def m42C2_2 (q : R) : Fin 9 → R :=
  ![q ^ 24 - 4 * q ^ 22 + 10 * q ^ 20 - 18 * q ^ 18 + 27 * q ^ 16 - 32 * q ^ 14 + 31 * q ^ 12 -
      24 * q ^ 10 + 15 * q ^ 8 - 6 * q ^ 6 + q ^ 4, -q ^ 25 + 4 * q ^ 23 - 9 * q ^ 21 +
      15 * q ^ 19 - 20 * q ^ 17 + 21 * q ^ 15 - 17 * q ^ 13 + 11 * q ^ 11 - 5 * q ^ 9 + q ^ 7,
      q ^ 26 - 4 * q ^ 24 + 9 * q ^ 22 - 15 * q ^ 20 + 20 * q ^ 18 - 21 * q ^ 16 + 17 * q ^ 14 -
      11 * q ^ 12 + 5 * q ^ 10 - q ^ 8, -q ^ 25 + 4 * q ^ 23 - 9 * q ^ 21 + 15 * q ^ 19 -
      20 * q ^ 17 + 21 * q ^ 15 - 17 * q ^ 13 + 11 * q ^ 11 - 5 * q ^ 9 + q ^ 7, q ^ 26 -
      4 * q ^ 24 + 8 * q ^ 22 - 11 * q ^ 20 + 11 * q ^ 18 - 6 * q ^ 16 - q ^ 14 + 5 * q ^ 12 -
      6 * q ^ 10 + 4 * q ^ 8 - q ^ 6, -q ^ 27 + 3 * q ^ 25 - 4 * q ^ 23 + 2 * q ^ 21 + 4 * q ^ 19 -
      14 * q ^ 17 + 22 * q ^ 15 - 22 * q ^ 13 + 17 * q ^ 11 - 9 * q ^ 9 + 2 * q ^ 7, q ^ 26 -
      4 * q ^ 24 + 8 * q ^ 22 - 11 * q ^ 20 + 11 * q ^ 18 - 6 * q ^ 16 - q ^ 14 + 5 * q ^ 12 -
      6 * q ^ 10 + 4 * q ^ 8 - q ^ 6, q ^ 28 - 4 * q ^ 26 + 8 * q ^ 24 - 12 * q ^ 22 +
      14 * q ^ 20 - 12 * q ^ 18 + 8 * q ^ 16 - 4 * q ^ 14 + q ^ 12, -q ^ 27 + 4 * q ^ 25 -
      8 * q ^ 23 + 12 * q ^ 21 - 15 * q ^ 19 + 15 * q ^ 17 - 14 * q ^ 15 + 13 * q ^ 13 -
      10 * q ^ 11 + 7 * q ^ 9 - 4 * q ^ 7 + q ^ 5]

theorem m42C2_2_eq (q : R) : m42s23 q (m42C2_1 q) = m42C2_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C2_1, m42C2_2] <;> try ring

/-- A column. -/
def m42C2_3 (q : R) : Fin 9 → R :=
  ![q ^ 26 - 5 * q ^ 24 + 13 * q ^ 22 - 25 * q ^ 20 + 38 * q ^ 18 - 48 * q ^ 16 + 49 * q ^ 14 -
      42 * q ^ 12 + 29 * q ^ 10 - 16 * q ^ 8 + 6 * q ^ 6 - q ^ 4, -q ^ 27 + 4 * q ^ 25 -
      9 * q ^ 23 + 15 * q ^ 21 - 20 * q ^ 19 + 21 * q ^ 17 - 17 * q ^ 15 + 11 * q ^ 13 -
      5 * q ^ 11 + q ^ 9, -q ^ 30 + 6 * q ^ 28 - 17 * q ^ 26 + 33 * q ^ 24 - 50 * q ^ 22 +
      61 * q ^ 20 - 59 * q ^ 18 + 45 * q ^ 16 - 27 * q ^ 14 + 11 * q ^ 12 - 2 * q ^ 10, -q ^ 27 +
      4 * q ^ 25 - 9 * q ^ 23 + 15 * q ^ 21 - 20 * q ^ 19 + 21 * q ^ 17 - 17 * q ^ 15 +
      11 * q ^ 13 - 5 * q ^ 11 + q ^ 9, q ^ 28 - 4 * q ^ 26 + 8 * q ^ 24 - 11 * q ^ 22 +
      11 * q ^ 20 - 6 * q ^ 18 - q ^ 16 + 5 * q ^ 14 - 6 * q ^ 12 + 4 * q ^ 10 - q ^ 8, q ^ 31 -
      5 * q ^ 29 + 10 * q ^ 27 - 10 * q ^ 25 - q ^ 23 + 26 * q ^ 21 - 59 * q ^ 19 + 84 * q ^ 17 -
      86 * q ^ 15 + 70 * q ^ 13 - 43 * q ^ 11 + 19 * q ^ 9 - 6 * q ^ 7 + q ^ 5, q ^ 28 -
      4 * q ^ 26 + 8 * q ^ 24 - 11 * q ^ 22 + 11 * q ^ 20 - 6 * q ^ 18 - q ^ 16 + 5 * q ^ 14 -
      6 * q ^ 12 + 4 * q ^ 10 - q ^ 8, -q ^ 32 + 5 * q ^ 30 - 12 * q ^ 28 + 20 * q ^ 26 -
      26 * q ^ 24 + 27 * q ^ 22 - 23 * q ^ 20 + 18 * q ^ 18 - 14 * q ^ 16 + 10 * q ^ 14 -
      7 * q ^ 12 + 4 * q ^ 10 - q ^ 8, -q ^ 29 + 4 * q ^ 27 - 8 * q ^ 25 + 12 * q ^ 23 -
      15 * q ^ 21 + 15 * q ^ 19 - 14 * q ^ 17 + 13 * q ^ 15 - 10 * q ^ 13 + 7 * q ^ 11 -
      4 * q ^ 9 + q ^ 7]

theorem m42C2_3_eq (q : R) : m42s13 q (m42C2_2 q) = m42C2_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C2_2, m42C2_3] <;> try ring

/-- A column. -/
def m42C2_4 (q : R) : Fin 9 → R :=
  ![q ^ 28 - 5 * q ^ 26 + 13 * q ^ 24 - 25 * q ^ 22 + 38 * q ^ 20 - 48 * q ^ 18 + 49 * q ^ 16 -
      42 * q ^ 14 + 29 * q ^ 12 - 16 * q ^ 10 + 6 * q ^ 8 - q ^ 6, -q ^ 33 + 6 * q ^ 31 -
      19 * q ^ 29 + 41 * q ^ 27 - 67 * q ^ 25 + 87 * q ^ 23 - 89 * q ^ 21 + 69 * q ^ 19 -
      34 * q ^ 17 + q ^ 15 + 19 * q ^ 13 - 22 * q ^ 11 + 15 * q ^ 9 - 6 * q ^ 7 + q ^ 5, q ^ 34 -
      6 * q ^ 32 + 19 * q ^ 30 - 41 * q ^ 28 + 68 * q ^ 26 - 91 * q ^ 24 + 99 * q ^ 22 -
      87 * q ^ 20 + 61 * q ^ 18 - 33 * q ^ 16 + 12 * q ^ 14 - 2 * q ^ 12, -q ^ 29 + 4 * q ^ 27 -
      9 * q ^ 25 + 15 * q ^ 23 - 20 * q ^ 21 + 21 * q ^ 19 - 17 * q ^ 17 + 11 * q ^ 15 -
      5 * q ^ 13 + q ^ 11, q ^ 34 - 5 * q ^ 32 + 12 * q ^ 30 - 18 * q ^ 28 + 14 * q ^ 26 +
      9 * q ^ 24 - 51 * q ^ 22 + 99 * q ^ 20 - 130 * q ^ 18 + 130 * q ^ 16 - 102 * q ^ 14 +
      62 * q ^ 12 - 28 * q ^ 10 + 8 * q ^ 8 - q ^ 6, -q ^ 35 + 5 * q ^ 33 - 12 * q ^ 31 +
      17 * q ^ 29 - 10 * q ^ 27 - 17 * q ^ 25 + 62 * q ^ 23 - 110 * q ^ 21 + 136 * q ^ 19 -
      129 * q ^ 17 + 97 * q ^ 15 - 56 * q ^ 13 + 24 * q ^ 11 - 7 * q ^ 9 + q ^ 7, q ^ 30 -
      4 * q ^ 28 + 8 * q ^ 26 - 11 * q ^ 24 + 11 * q ^ 22 - 6 * q ^ 20 - q ^ 18 + 5 * q ^ 16 -
      6 * q ^ 14 + 4 * q ^ 12 - q ^ 10, q ^ 36 - 5 * q ^ 34 + 13 * q ^ 32 - 24 * q ^ 30 +
      34 * q ^ 28 - 39 * q ^ 26 + 38 * q ^ 24 - 33 * q ^ 22 + 28 * q ^ 20 - 23 * q ^ 18 +
      17 * q ^ 16 - 11 * q ^ 14 + 5 * q ^ 12 - q ^ 10, -q ^ 35 + 5 * q ^ 33 - 13 * q ^ 31 +
      24 * q ^ 29 - 34 * q ^ 27 + 39 * q ^ 25 - 39 * q ^ 23 + 37 * q ^ 21 - 37 * q ^ 19 +
      38 * q ^ 17 - 35 * q ^ 15 + 27 * q ^ 13 - 16 * q ^ 11 + 6 * q ^ 9 - q ^ 7]

theorem m42C2_4_eq (q : R) : m42s23 q (m42C2_3 q) = m42C2_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C2_3, m42C2_4] <;> try ring

theorem m42C2_tr (q : R) : m42s23 q (m42C2_4 q) 2 =
    -q ^ 38 + 7 * q ^ 36 - 25 * q ^ 34 + 61 * q ^ 32 - 113 * q ^ 30 + 167 * q ^ 28 - 201 * q ^ 26 +
      196 * q ^ 24 - 151 * q ^ 22 + 84 * q ^ 20 - 24 * q ^ 18 - 12 * q ^ 16 + 21 * q ^ 14 -
      15 * q ^ 12 + 6 * q ^ 10 - q ^ 8 := by
  simp [m42s23, m42l2, m42l3, m42C2_4]
  try ring

/-- A column. -/
def m42F3_1 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 3, -q ^ 4, 0, 0, 0, 0, 0]

theorem m42F3_1_eq (q : R) : m42s34 q (Pi.single 3 1) = m42F3_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F3_1] <;> try ring

/-- A column. -/
def m42F3_2 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 7 + q ^ 5 - q ^ 3, q ^ 8 - q ^ 6, 0, 0, 0, 0, 0]

theorem m42F3_2_eq (q : R) : m42s34 q (m42F3_1 q) = m42F3_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F3_1, m42F3_2] <;> try ring

/-- A column. -/
def m42F3_3 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6,
      0, 0, 0, 0, 0]

theorem m42F3_3_eq (q : R) : m42s34 q (m42F3_2 q) = m42F3_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F3_2, m42F3_3] <;> try ring

/-- A column. -/
def m42F3_4 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 13 - 3 * q ^ 11 + 4 * q ^ 9 - 4 * q ^ 7 + 3 * q ^ 5 - q ^ 3, -q ^ 14 + 3 * q ^ 12 -
      3 * q ^ 10 + 2 * q ^ 8 - q ^ 6, 0, -q ^ 14 + 2 * q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - q ^ 6,
      q ^ 15 - 2 * q ^ 13 + q ^ 11 - q ^ 9, 0, 0]

theorem m42F3_4_eq (q : R) : m42s01 q (m42F3_3 q) = m42F3_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F3_3, m42F3_4] <;> try ring

/-- A column. -/
def m42F3_5 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 17 + 3 * q ^ 15 - 6 * q ^ 13 + 9 * q ^ 11 - 9 * q ^ 9 + 7 * q ^ 7 - 4 * q ^ 5 +
      q ^ 3, q ^ 18 - 3 * q ^ 16 + 5 * q ^ 14 - 7 * q ^ 12 + 5 * q ^ 10 - 3 * q ^ 8 + q ^ 6, 0,
      q ^ 18 - 3 * q ^ 16 + 5 * q ^ 14 - 6 * q ^ 12 + 5 * q ^ 10 - 3 * q ^ 8 + q ^ 6, -q ^ 19 +
      3 * q ^ 17 - 4 * q ^ 15 + 4 * q ^ 13 - 2 * q ^ 11 + q ^ 9, 0, 0]

theorem m42F3_5_eq (q : R) : m42s01 q (m42F3_4 q) = m42F3_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F3_4, m42F3_5] <;> try ring

/-- A column. -/
def m42F3_6 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 21 - 4 * q ^ 19 + 9 * q ^ 17 - 15 * q ^ 15 + 20 * q ^ 13 - 21 * q ^ 11 + 17 * q ^ 9 -
      11 * q ^ 7 + 5 * q ^ 5 - q ^ 3, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 12 * q ^ 16 -
      14 * q ^ 14 + 13 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6, 0, -q ^ 22 + 4 * q ^ 20 -
      8 * q ^ 18 + 12 * q ^ 16 - 14 * q ^ 14 + 12 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6,
      q ^ 23 - 4 * q ^ 21 + 7 * q ^ 19 - 9 * q ^ 17 + 9 * q ^ 15 - 6 * q ^ 13 + 3 * q ^ 11 - q ^ 9,
      0, 0]

theorem m42F3_6_eq (q : R) : m42s01 q (m42F3_5 q) = m42F3_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F3_5, m42F3_6] <;> try ring

/-- A column. -/
def m42B3_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 20 - 3 * q ^ 18 + 6 * q ^ 16 - 8 * q ^ 14 + 9 * q ^ 12 - 7 * q ^ 10 + 4 * q ^ 8 - q ^ 6,
      -q ^ 21 + 3 * q ^ 19 - 6 * q ^ 17 + 8 * q ^ 15 - 9 * q ^ 13 + 7 * q ^ 11 - 4 * q ^ 9 + q ^ 7,
      -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 + 12 * q ^ 18 - 14 * q ^ 16 + 13 * q ^ 14 - 8 * q ^ 12 +
      4 * q ^ 10 - q ^ 8, -q ^ 21 + 3 * q ^ 19 - 5 * q ^ 17 + 6 * q ^ 15 - 5 * q ^ 13 +
      3 * q ^ 11 - q ^ 9, q ^ 22 - 3 * q ^ 20 + 5 * q ^ 18 - 6 * q ^ 16 + 5 * q ^ 14 - 3 * q ^ 12 +
      q ^ 10, q ^ 25 - 4 * q ^ 23 + 7 * q ^ 21 - 9 * q ^ 19 + 9 * q ^ 17 - 6 * q ^ 15 +
      3 * q ^ 13 - q ^ 11, 0, -q ^ 24 + 4 * q ^ 22 - 7 * q ^ 20 + 9 * q ^ 18 - 9 * q ^ 16 +
      6 * q ^ 14 - 3 * q ^ 12 + q ^ 10]

theorem m42B3_1_eq (q : R) : m42s23 q (m42F3_6 q) = m42B3_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F3_6, m42B3_1] <;> try ring

/-- A column. -/
def m42B3_2 (q : R) : Fin 9 → R :=
  ![-q ^ 21 + 3 * q ^ 19 - 6 * q ^ 17 + 8 * q ^ 15 - 9 * q ^ 13 + 7 * q ^ 11 - 4 * q ^ 9 + q ^ 7,
      q ^ 22 - 3 * q ^ 20 + 6 * q ^ 18 - 8 * q ^ 16 + 9 * q ^ 14 - 7 * q ^ 12 + 4 * q ^ 10 - q ^ 8,
      q ^ 27 - 3 * q ^ 25 + 4 * q ^ 23 - 3 * q ^ 21 + 4 * q ^ 17 - 8 * q ^ 15 + 7 * q ^ 13 -
      4 * q ^ 11 + q ^ 9, -q ^ 26 + 4 * q ^ 24 - 8 * q ^ 22 + 12 * q ^ 20 - 14 * q ^ 18 +
      13 * q ^ 16 - 8 * q ^ 14 + 4 * q ^ 12 - q ^ 10, -q ^ 23 + 3 * q ^ 21 - 5 * q ^ 19 +
      6 * q ^ 17 - 5 * q ^ 15 + 3 * q ^ 13 - q ^ 11, -q ^ 26 + 4 * q ^ 24 - 7 * q ^ 22 +
      8 * q ^ 20 - 6 * q ^ 18 + q ^ 16 + 5 * q ^ 14 - 6 * q ^ 12 + 4 * q ^ 10 - q ^ 8, q ^ 25 -
      4 * q ^ 23 + 8 * q ^ 21 - 12 * q ^ 19 + 14 * q ^ 17 - 13 * q ^ 15 + 8 * q ^ 13 - 4 * q ^ 11 +
      q ^ 9, q ^ 27 - 4 * q ^ 25 + 7 * q ^ 23 - 9 * q ^ 21 + 9 * q ^ 19 - 6 * q ^ 17 + 3 * q ^ 15 -
      q ^ 13, -q ^ 26 + 4 * q ^ 24 - 7 * q ^ 22 + 9 * q ^ 20 - 9 * q ^ 18 + 6 * q ^ 16 -
      3 * q ^ 14 + q ^ 12]

theorem m42B3_2_eq (q : R) : m42s13 q (m42B3_1 q) = m42B3_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B3_1, m42B3_2] <;> try ring

/-- A column. -/
def m42B3_3 (q : R) : Fin 9 → R :=
  ![-q ^ 23 + 3 * q ^ 21 - 6 * q ^ 19 + 8 * q ^ 17 - 9 * q ^ 15 + 7 * q ^ 13 - 4 * q ^ 11 + q ^ 9,
      q ^ 30 - 4 * q ^ 28 + 8 * q ^ 26 - 10 * q ^ 24 + 9 * q ^ 22 - 4 * q ^ 20 - 3 * q ^ 18 +
      8 * q ^ 16 - 7 * q ^ 14 + 4 * q ^ 12 - q ^ 10, -q ^ 31 + 4 * q ^ 29 - 8 * q ^ 27 +
      10 * q ^ 25 - 9 * q ^ 23 + 4 * q ^ 21 + 3 * q ^ 19 - 8 * q ^ 17 + 7 * q ^ 15 - 4 * q ^ 13 +
      q ^ 11, -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 + 12 * q ^ 22 - 14 * q ^ 20 + 13 * q ^ 18 -
      8 * q ^ 16 + 4 * q ^ 14 - q ^ 12, -q ^ 29 + 5 * q ^ 27 - 12 * q ^ 25 + 19 * q ^ 23 -
      23 * q ^ 21 + 20 * q ^ 19 - 11 * q ^ 17 + q ^ 15 + 3 * q ^ 13 - 3 * q ^ 11 + q ^ 9, q ^ 30 -
      5 * q ^ 28 + 12 * q ^ 26 - 18 * q ^ 24 + 20 * q ^ 22 - 15 * q ^ 20 + 5 * q ^ 18 +
      4 * q ^ 16 - 6 * q ^ 14 + 4 * q ^ 12 - q ^ 10, q ^ 27 - 4 * q ^ 25 + 8 * q ^ 23 -
      12 * q ^ 21 + 14 * q ^ 19 - 13 * q ^ 17 + 8 * q ^ 15 - 4 * q ^ 13 + q ^ 11, -q ^ 31 +
      5 * q ^ 29 - 11 * q ^ 27 + 16 * q ^ 25 - 18 * q ^ 23 + 15 * q ^ 21 - 9 * q ^ 19 +
      4 * q ^ 17 - q ^ 15, q ^ 30 - 5 * q ^ 28 + 11 * q ^ 26 - 16 * q ^ 24 + 17 * q ^ 22 -
      12 * q ^ 20 + 4 * q ^ 18 + 3 * q ^ 16 - 4 * q ^ 14 + 3 * q ^ 12 - q ^ 10]

theorem m42B3_3_eq (q : R) : m42s23 q (m42B3_2 q) = m42B3_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B3_2, m42B3_3] <;> try ring

theorem m42B3_tr (q : R) : m42s13 q (m42B3_3 q) 3 =
    -q ^ 30 + 4 * q ^ 28 - 8 * q ^ 26 + 12 * q ^ 24 - 14 * q ^ 22 + 13 * q ^ 20 - 8 * q ^ 18 +
      4 * q ^ 16 - q ^ 14 := by
  simp [m42s13, m42l1, m42l3, m42B3_3]
  try ring

/-- A column. -/
def m42C3_1 (q : R) : Fin 9 → R :=
  ![q ^ 23 - 4 * q ^ 21 + 9 * q ^ 19 - 15 * q ^ 17 + 20 * q ^ 15 - 21 * q ^ 13 + 17 * q ^ 11 -
      11 * q ^ 9 + 5 * q ^ 7 - q ^ 5, -q ^ 24 + 4 * q ^ 22 - 9 * q ^ 20 + 15 * q ^ 18 -
      20 * q ^ 16 + 21 * q ^ 14 - 17 * q ^ 12 + 11 * q ^ 10 - 5 * q ^ 8 + q ^ 6, q ^ 23 -
      4 * q ^ 21 + 9 * q ^ 19 - 15 * q ^ 17 + 20 * q ^ 15 - 21 * q ^ 13 + 17 * q ^ 11 -
      11 * q ^ 9 + 5 * q ^ 7 - q ^ 5, -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 + 12 * q ^ 18 -
      14 * q ^ 16 + 13 * q ^ 14 - 8 * q ^ 12 + 4 * q ^ 10 - q ^ 8, q ^ 25 - 4 * q ^ 23 +
      8 * q ^ 21 - 12 * q ^ 19 + 14 * q ^ 17 - 12 * q ^ 15 + 8 * q ^ 13 - 4 * q ^ 11 + q ^ 9,
      -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 + 11 * q ^ 18 - 11 * q ^ 16 + 6 * q ^ 14 + q ^ 12 -
      5 * q ^ 10 + 6 * q ^ 8 - 4 * q ^ 6 + q ^ 4, q ^ 25 - 4 * q ^ 23 + 7 * q ^ 21 - 8 * q ^ 19 +
      6 * q ^ 17 - q ^ 15 - 4 * q ^ 13 + 4 * q ^ 11 - 3 * q ^ 9 + q ^ 7, 0, -q ^ 26 + 4 * q ^ 24 -
      7 * q ^ 22 + 9 * q ^ 20 - 9 * q ^ 18 + 6 * q ^ 16 - 3 * q ^ 14 + q ^ 12]

theorem m42C3_1_eq (q : R) : m42s12 q (m42F3_6 q) = m42C3_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F3_6, m42C3_1] <;> try ring

/-- A column. -/
def m42C3_2 (q : R) : Fin 9 → R :=
  ![q ^ 25 - 4 * q ^ 23 + 9 * q ^ 21 - 15 * q ^ 19 + 20 * q ^ 17 - 21 * q ^ 15 + 17 * q ^ 13 -
      11 * q ^ 11 + 5 * q ^ 9 - q ^ 7, -q ^ 26 + 4 * q ^ 24 - 8 * q ^ 22 + 12 * q ^ 20 -
      14 * q ^ 18 + 13 * q ^ 16 - 8 * q ^ 14 + 4 * q ^ 12 - q ^ 10, q ^ 27 - 4 * q ^ 25 +
      8 * q ^ 23 - 12 * q ^ 21 + 14 * q ^ 19 - 13 * q ^ 17 + 8 * q ^ 15 - 4 * q ^ 13 + q ^ 11,
      -q ^ 26 + 4 * q ^ 24 - 8 * q ^ 22 + 12 * q ^ 20 - 14 * q ^ 18 + 13 * q ^ 16 - 8 * q ^ 14 +
      4 * q ^ 12 - q ^ 10, q ^ 27 - 4 * q ^ 25 + 7 * q ^ 23 - 8 * q ^ 21 + 6 * q ^ 19 - q ^ 17 -
      4 * q ^ 15 + 4 * q ^ 13 - 3 * q ^ 11 + q ^ 9, -q ^ 28 + 3 * q ^ 26 - 3 * q ^ 24 +
      6 * q ^ 20 - 13 * q ^ 18 + 16 * q ^ 16 - 12 * q ^ 14 + 7 * q ^ 12 - 2 * q ^ 10, q ^ 27 -
      4 * q ^ 25 + 7 * q ^ 23 - 8 * q ^ 21 + 6 * q ^ 19 - q ^ 17 - 4 * q ^ 15 + 4 * q ^ 13 -
      3 * q ^ 11 + q ^ 9, q ^ 29 - 4 * q ^ 27 + 7 * q ^ 25 - 9 * q ^ 23 + 9 * q ^ 21 - 6 * q ^ 19 +
      3 * q ^ 17 - q ^ 15, -q ^ 28 + 4 * q ^ 26 - 7 * q ^ 24 + 9 * q ^ 22 - 10 * q ^ 20 +
      9 * q ^ 18 - 8 * q ^ 16 + 8 * q ^ 14 - 5 * q ^ 12 + 3 * q ^ 10 - q ^ 8]

theorem m42C3_2_eq (q : R) : m42s23 q (m42C3_1 q) = m42C3_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C3_1, m42C3_2] <;> try ring

/-- A column. -/
def m42C3_3 (q : R) : Fin 9 → R :=
  ![q ^ 27 - 5 * q ^ 25 + 12 * q ^ 23 - 21 * q ^ 21 + 29 * q ^ 19 - 33 * q ^ 17 + 29 * q ^ 15 -
      21 * q ^ 13 + 12 * q ^ 11 - 5 * q ^ 9 + q ^ 7, -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 +
      12 * q ^ 22 - 14 * q ^ 20 + 13 * q ^ 18 - 8 * q ^ 16 + 4 * q ^ 14 - q ^ 12, -q ^ 31 +
      6 * q ^ 29 - 16 * q ^ 27 + 28 * q ^ 25 - 38 * q ^ 23 + 41 * q ^ 21 - 34 * q ^ 19 +
      20 * q ^ 17 - 9 * q ^ 15 + 2 * q ^ 13, -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 + 12 * q ^ 22 -
      14 * q ^ 20 + 13 * q ^ 18 - 8 * q ^ 16 + 4 * q ^ 14 - q ^ 12, q ^ 29 - 4 * q ^ 27 +
      7 * q ^ 25 - 8 * q ^ 23 + 6 * q ^ 21 - q ^ 19 - 4 * q ^ 17 + 4 * q ^ 15 - 3 * q ^ 13 +
      q ^ 11, q ^ 32 - 5 * q ^ 30 + 9 * q ^ 28 - 6 * q ^ 26 - 7 * q ^ 24 + 29 * q ^ 22 -
      51 * q ^ 20 + 60 * q ^ 18 - 49 * q ^ 16 + 32 * q ^ 14 - 15 * q ^ 12 + 5 * q ^ 10 - q ^ 8,
      q ^ 29 - 4 * q ^ 27 + 7 * q ^ 25 - 8 * q ^ 23 + 6 * q ^ 21 - q ^ 19 - 4 * q ^ 17 +
      4 * q ^ 15 - 3 * q ^ 13 + q ^ 11, -q ^ 33 + 5 * q ^ 31 - 11 * q ^ 29 + 16 * q ^ 27 -
      18 * q ^ 25 + 16 * q ^ 23 - 12 * q ^ 21 + 9 * q ^ 19 - 8 * q ^ 17 + 5 * q ^ 15 - 3 * q ^ 13 +
      q ^ 11, -q ^ 30 + 4 * q ^ 28 - 7 * q ^ 26 + 9 * q ^ 24 - 10 * q ^ 22 + 9 * q ^ 20 -
      8 * q ^ 18 + 8 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12 - q ^ 10]

theorem m42C3_3_eq (q : R) : m42s13 q (m42C3_2 q) = m42C3_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C3_2, m42C3_3] <;> try ring

/-- A column. -/
def m42C3_4 (q : R) : Fin 9 → R :=
  ![q ^ 29 - 5 * q ^ 27 + 12 * q ^ 25 - 21 * q ^ 23 + 29 * q ^ 21 - 33 * q ^ 19 + 29 * q ^ 17 -
      21 * q ^ 15 + 12 * q ^ 13 - 5 * q ^ 11 + q ^ 9, -q ^ 34 + 6 * q ^ 32 - 18 * q ^ 30 +
      36 * q ^ 28 - 53 * q ^ 26 + 61 * q ^ 24 - 53 * q ^ 22 + 31 * q ^ 20 - 5 * q ^ 18 -
      11 * q ^ 16 + 15 * q ^ 14 - 11 * q ^ 12 + 5 * q ^ 10 - q ^ 8, q ^ 35 - 6 * q ^ 33 +
      18 * q ^ 31 - 36 * q ^ 29 + 54 * q ^ 27 - 65 * q ^ 25 + 62 * q ^ 23 - 46 * q ^ 21 +
      25 * q ^ 19 - 10 * q ^ 17 + 2 * q ^ 15, -q ^ 30 + 4 * q ^ 28 - 8 * q ^ 26 + 12 * q ^ 24 -
      14 * q ^ 22 + 13 * q ^ 20 - 8 * q ^ 18 + 4 * q ^ 16 - q ^ 14, q ^ 35 - 5 * q ^ 33 +
      11 * q ^ 31 - 14 * q ^ 29 + 6 * q ^ 27 + 18 * q ^ 25 - 52 * q ^ 23 + 81 * q ^ 21 -
      89 * q ^ 19 + 73 * q ^ 17 - 46 * q ^ 15 + 22 * q ^ 13 - 7 * q ^ 11 + q ^ 9, -q ^ 36 +
      5 * q ^ 34 - 11 * q ^ 32 + 13 * q ^ 30 - 2 * q ^ 28 - 25 * q ^ 26 + 60 * q ^ 24 -
      87 * q ^ 22 + 90 * q ^ 20 - 69 * q ^ 18 + 42 * q ^ 16 - 19 * q ^ 14 + 6 * q ^ 12 - q ^ 10,
      q ^ 31 - 4 * q ^ 29 + 7 * q ^ 27 - 8 * q ^ 25 + 6 * q ^ 23 - q ^ 21 - 4 * q ^ 19 +
      4 * q ^ 17 - 3 * q ^ 15 + q ^ 13, q ^ 37 - 5 * q ^ 35 + 12 * q ^ 33 - 20 * q ^ 31 +
      25 * q ^ 29 - 25 * q ^ 27 + 22 * q ^ 25 - 18 * q ^ 23 + 16 * q ^ 21 - 13 * q ^ 19 +
      8 * q ^ 17 - 4 * q ^ 15 + q ^ 13, -q ^ 36 + 5 * q ^ 34 - 12 * q ^ 32 + 20 * q ^ 30 -
      25 * q ^ 28 + 25 * q ^ 26 - 23 * q ^ 24 + 22 * q ^ 22 - 24 * q ^ 20 + 25 * q ^ 18 -
      20 * q ^ 16 + 12 * q ^ 14 - 5 * q ^ 12 + q ^ 10]

theorem m42C3_4_eq (q : R) : m42s23 q (m42C3_3 q) = m42C3_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C3_3, m42C3_4] <;> try ring

theorem m42C3_tr (q : R) : m42s23 q (m42C3_4 q) 3 =
    -q ^ 32 + 4 * q ^ 30 - 8 * q ^ 28 + 12 * q ^ 26 - 14 * q ^ 24 + 13 * q ^ 22 - 8 * q ^ 20 +
      4 * q ^ 18 - q ^ 16 := by
  simp [m42s23, m42l2, m42l3, m42C3_4]
  try ring

/-- A column. -/
def m42F4_1 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, q ^ 2, -q, 0, q ^ 2, -q ^ 3]

theorem m42F4_1_eq (q : R) : m42s34 q (Pi.single 4 1) = m42F4_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F4_1] <;> try ring

/-- A column. -/
def m42F4_2 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, q ^ 4, -2 * q ^ 3 + q, q ^ 4, -q ^ 6 + 2 * q ^ 4 - q ^ 2, q ^ 7 - 2 * q ^ 5]

theorem m42F4_2_eq (q : R) : m42s34 q (m42F4_1 q) = m42F4_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F4_1, m42F4_2] <;> try ring

/-- A column. -/
def m42F4_3 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, q ^ 6, q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, -q ^ 8 + 2 * q ^ 6 - q ^ 4, q ^ 10 -
      3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2, -q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5]

theorem m42F4_3_eq (q : R) : m42s34 q (m42F4_2 q) = m42F4_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F4_2, m42F4_3] <;> try ring

/-- A column. -/
def m42F4_4 (q : R) : Fin 9 → R :=
  ![0, -q ^ 7, q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8, -q ^ 13 + 2 * q ^ 11 - q ^ 9, q ^ 8, -q ^ 13 +
      2 * q ^ 11 - 2 * q ^ 9, q ^ 14 - 2 * q ^ 12 + q ^ 10, q ^ 12 - 3 * q ^ 10 + 4 * q ^ 8 -
      3 * q ^ 6 + q ^ 4, -q ^ 13 + 3 * q ^ 11 - 3 * q ^ 9 + q ^ 7]

theorem m42F4_4_eq (q : R) : m42s01 q (m42F4_3 q) = m42F4_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F4_3, m42F4_4] <;> try ring

/-- A column. -/
def m42F4_5 (q : R) : Fin 9 → R :=
  ![q ^ 10, -2 * q ^ 9 + q ^ 7, -q ^ 16 + 4 * q ^ 14 - 8 * q ^ 12 + 9 * q ^ 10 - 5 * q ^ 8 + q ^ 6,
      q ^ 17 - 4 * q ^ 15 + 7 * q ^ 13 - 6 * q ^ 11 + 2 * q ^ 9, q ^ 10, q ^ 17 - 4 * q ^ 15 +
      7 * q ^ 13 - 7 * q ^ 11 + 3 * q ^ 9 - q ^ 7, -q ^ 18 + 4 * q ^ 16 - 6 * q ^ 14 + 4 * q ^ 12 -
      q ^ 10, q ^ 14 - 3 * q ^ 12 + 4 * q ^ 10 - 3 * q ^ 8 + q ^ 6, -q ^ 15 + 3 * q ^ 13 -
      3 * q ^ 11 + q ^ 9]

theorem m42F4_5_eq (q : R) : m42s01 q (m42F4_4 q) = m42F4_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F4_4, m42F4_5] <;> try ring

/-- A column. -/
def m42F4_6 (q : R) : Fin 9 → R :=
  ![-q ^ 14 + 2 * q ^ 12 - q ^ 10, q ^ 13 - 3 * q ^ 11 + 3 * q ^ 9 - q ^ 7, q ^ 20 - 5 * q ^ 18 +
      13 * q ^ 16 - 22 * q ^ 14 + 25 * q ^ 12 - 18 * q ^ 10 + 7 * q ^ 8 - q ^ 6, -q ^ 21 +
      5 * q ^ 19 - 12 * q ^ 17 + 18 * q ^ 15 - 17 * q ^ 13 + 9 * q ^ 11 - 2 * q ^ 9, q ^ 12,
      -q ^ 21 + 5 * q ^ 19 - 12 * q ^ 17 + 18 * q ^ 15 - 17 * q ^ 13 + 9 * q ^ 11 - 2 * q ^ 9,
      q ^ 22 - 5 * q ^ 20 + 11 * q ^ 18 - 14 * q ^ 16 + 10 * q ^ 14 - 3 * q ^ 12, q ^ 16 -
      3 * q ^ 14 + 4 * q ^ 12 - 3 * q ^ 10 + q ^ 8, -q ^ 17 + 3 * q ^ 15 - 3 * q ^ 13 + q ^ 11]

theorem m42F4_6_eq (q : R) : m42s01 q (m42F4_5 q) = m42F4_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F4_5, m42F4_6] <;> try ring

/-- A column. -/
def m42B4_1 (q : R) : Fin 9 → R :=
  ![-q ^ 16 + 2 * q ^ 14 - q ^ 12, q ^ 19 - 4 * q ^ 17 + 10 * q ^ 15 - 15 * q ^ 13 + 12 * q ^ 11 -
      5 * q ^ 9 + q ^ 7, -q ^ 20 + 4 * q ^ 18 - 9 * q ^ 16 + 12 * q ^ 14 - 8 * q ^ 12 + 2 * q ^ 10,
      -q ^ 23 + 5 * q ^ 21 - 12 * q ^ 19 + 18 * q ^ 17 - 17 * q ^ 15 + 9 * q ^ 13 - 2 * q ^ 11,
      -q ^ 20 + 4 * q ^ 18 - 8 * q ^ 16 + 9 * q ^ 14 - 4 * q ^ 12, q ^ 21 - 4 * q ^ 19 +
      8 * q ^ 17 - 9 * q ^ 15 + 3 * q ^ 13, q ^ 24 - 5 * q ^ 22 + 11 * q ^ 20 - 14 * q ^ 18 +
      10 * q ^ 16 - 3 * q ^ 14, -q ^ 16 + 2 * q ^ 14 - q ^ 12, -q ^ 23 + 5 * q ^ 21 - 11 * q ^ 19 +
      15 * q ^ 17 - 12 * q ^ 15 + 4 * q ^ 13]

theorem m42B4_1_eq (q : R) : m42s23 q (m42F4_6 q) = m42B4_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F4_6, m42B4_1] <;> try ring

/-- A column. -/
def m42B4_2 (q : R) : Fin 9 → R :=
  ![-q ^ 20 + 4 * q ^ 18 - 9 * q ^ 16 + 13 * q ^ 14 - 11 * q ^ 12 + 5 * q ^ 10 - q ^ 8, q ^ 21 -
      4 * q ^ 19 + 10 * q ^ 17 - 15 * q ^ 15 + 12 * q ^ 13 - 5 * q ^ 11 + q ^ 9, q ^ 26 -
      4 * q ^ 24 + 7 * q ^ 22 - 5 * q ^ 20 - 5 * q ^ 18 + 14 * q ^ 16 - 12 * q ^ 14 + 5 * q ^ 12 -
      q ^ 10, -q ^ 25 + 5 * q ^ 23 - 12 * q ^ 21 + 18 * q ^ 19 - 17 * q ^ 17 + 9 * q ^ 15 -
      2 * q ^ 13, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 9 * q ^ 16 - 4 * q ^ 14, -q ^ 25 +
      5 * q ^ 23 - 11 * q ^ 21 + 13 * q ^ 19 - 5 * q ^ 17 - 9 * q ^ 15 + 11 * q ^ 13 - 5 * q ^ 11 +
      q ^ 9, q ^ 24 - 5 * q ^ 22 + 12 * q ^ 20 - 19 * q ^ 18 + 19 * q ^ 16 - 10 * q ^ 14 +
      2 * q ^ 12, q ^ 26 - 5 * q ^ 24 + 11 * q ^ 22 - 14 * q ^ 20 + 10 * q ^ 18 - 3 * q ^ 16,
      -q ^ 25 + 5 * q ^ 23 - 11 * q ^ 21 + 15 * q ^ 19 - 12 * q ^ 17 + 4 * q ^ 15]

theorem m42B4_2_eq (q : R) : m42s13 q (m42B4_1 q) = m42B4_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B4_1, m42B4_2] <;> try ring

/-- A column. -/
def m42B4_3 (q : R) : Fin 9 → R :=
  ![-q ^ 22 + 4 * q ^ 20 - 9 * q ^ 18 + 13 * q ^ 16 - 11 * q ^ 14 + 5 * q ^ 12 - q ^ 10, q ^ 29 -
      5 * q ^ 27 + 12 * q ^ 25 - 16 * q ^ 23 + 9 * q ^ 21 + 7 * q ^ 19 - 19 * q ^ 17 +
      17 * q ^ 15 - 7 * q ^ 13 + q ^ 11, -q ^ 30 + 5 * q ^ 28 - 12 * q ^ 26 + 16 * q ^ 24 -
      9 * q ^ 22 - 7 * q ^ 20 + 18 * q ^ 18 - 15 * q ^ 16 + 6 * q ^ 14 - q ^ 12, -q ^ 27 +
      5 * q ^ 25 - 12 * q ^ 23 + 18 * q ^ 21 - 17 * q ^ 19 + 9 * q ^ 17 - 2 * q ^ 15, -q ^ 28 +
      6 * q ^ 26 - 17 * q ^ 24 + 29 * q ^ 22 - 32 * q ^ 20 + 18 * q ^ 18 + q ^ 16 - 10 * q ^ 14 +
      6 * q ^ 12 - q ^ 10, q ^ 29 - 6 * q ^ 27 + 17 * q ^ 25 - 28 * q ^ 23 + 28 * q ^ 21 -
      10 * q ^ 19 - 10 * q ^ 17 + 14 * q ^ 15 - 6 * q ^ 13 + q ^ 11, q ^ 26 - 5 * q ^ 24 +
      12 * q ^ 22 - 19 * q ^ 20 + 19 * q ^ 18 - 10 * q ^ 16 + 2 * q ^ 14, -q ^ 30 + 6 * q ^ 28 -
      16 * q ^ 26 + 25 * q ^ 24 - 25 * q ^ 22 + 15 * q ^ 20 - 4 * q ^ 18, q ^ 29 - 6 * q ^ 27 +
      16 * q ^ 25 - 25 * q ^ 23 + 24 * q ^ 21 - 11 * q ^ 19 - 3 * q ^ 17 + 6 * q ^ 15 - 2 * q ^ 13]

theorem m42B4_3_eq (q : R) : m42s23 q (m42B4_2 q) = m42B4_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B4_2, m42B4_3] <;> try ring

theorem m42B4_tr (q : R) : m42s13 q (m42B4_3 q) 4 =
    -q ^ 30 + 6 * q ^ 28 - 17 * q ^ 26 + 29 * q ^ 24 - 32 * q ^ 22 + 18 * q ^ 20 + q ^ 18 -
      10 * q ^ 16 + 6 * q ^ 14 - q ^ 12 := by
  simp [m42s13, m42l1, m42l3, m42B4_3]
  try ring

/-- A column. -/
def m42C4_1 (q : R) : Fin 9 → R :=
  ![q ^ 22 - 5 * q ^ 20 + 13 * q ^ 18 - 22 * q ^ 16 + 25 * q ^ 14 - 18 * q ^ 12 + 7 * q ^ 10 -
      q ^ 8, -q ^ 23 + 5 * q ^ 21 - 13 * q ^ 19 + 22 * q ^ 17 - 24 * q ^ 15 + 16 * q ^ 13 -
      6 * q ^ 11 + q ^ 9, q ^ 22 - 5 * q ^ 20 + 13 * q ^ 18 - 22 * q ^ 16 + 25 * q ^ 14 -
      18 * q ^ 12 + 7 * q ^ 10 - q ^ 8, -q ^ 23 + 5 * q ^ 21 - 12 * q ^ 19 + 18 * q ^ 17 -
      17 * q ^ 15 + 9 * q ^ 13 - 2 * q ^ 11, q ^ 24 - 5 * q ^ 22 + 12 * q ^ 20 - 18 * q ^ 18 +
      16 * q ^ 16 - 9 * q ^ 14 + 2 * q ^ 12, -q ^ 23 + 5 * q ^ 21 - 12 * q ^ 19 + 16 * q ^ 17 -
      9 * q ^ 15 - 3 * q ^ 13 + 10 * q ^ 11 - 6 * q ^ 9 + q ^ 7, q ^ 24 - 5 * q ^ 22 +
      10 * q ^ 20 - 9 * q ^ 18 + 9 * q ^ 14 - 9 * q ^ 12 + 3 * q ^ 10, q ^ 18 - 3 * q ^ 16 +
      4 * q ^ 14 - 3 * q ^ 12 + q ^ 10, -q ^ 25 + 5 * q ^ 23 - 10 * q ^ 21 + 10 * q ^ 19 -
      4 * q ^ 17 - 2 * q ^ 15 + 3 * q ^ 13 - q ^ 11]

theorem m42C4_1_eq (q : R) : m42s12 q (m42F4_6 q) = m42C4_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F4_6, m42C4_1] <;> try ring

/-- A column. -/
def m42C4_2 (q : R) : Fin 9 → R :=
  ![q ^ 24 - 5 * q ^ 22 + 13 * q ^ 20 - 22 * q ^ 18 + 25 * q ^ 16 - 18 * q ^ 14 + 7 * q ^ 12 -
      q ^ 10, -q ^ 25 + 5 * q ^ 23 - 12 * q ^ 21 + 18 * q ^ 19 - 16 * q ^ 17 + 6 * q ^ 15 +
      q ^ 13 - q ^ 11, q ^ 26 - 5 * q ^ 24 + 12 * q ^ 22 - 18 * q ^ 20 + 16 * q ^ 18 - 7 * q ^ 16 +
      q ^ 14, -q ^ 25 + 5 * q ^ 23 - 12 * q ^ 21 + 18 * q ^ 19 - 17 * q ^ 17 + 9 * q ^ 15 -
      2 * q ^ 13, q ^ 26 - 5 * q ^ 24 + 10 * q ^ 22 - 10 * q ^ 20 + 3 * q ^ 18 + 6 * q ^ 16 -
      6 * q ^ 14 + 2 * q ^ 12, -q ^ 27 + 4 * q ^ 25 - 5 * q ^ 23 - 2 * q ^ 21 + 15 * q ^ 19 -
      22 * q ^ 17 + 15 * q ^ 15 - 4 * q ^ 13, q ^ 26 - 5 * q ^ 24 + 10 * q ^ 22 - 9 * q ^ 20 +
      9 * q ^ 16 - 9 * q ^ 14 + 3 * q ^ 12, q ^ 28 - 5 * q ^ 26 + 10 * q ^ 24 - 11 * q ^ 22 +
      7 * q ^ 20 - 2 * q ^ 18, -q ^ 27 + 5 * q ^ 25 - 10 * q ^ 23 + 11 * q ^ 21 - 8 * q ^ 19 +
      6 * q ^ 17 - 7 * q ^ 15 + 6 * q ^ 13 - 2 * q ^ 11]

theorem m42C4_2_eq (q : R) : m42s23 q (m42C4_1 q) = m42C4_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C4_1, m42C4_2] <;> try ring

/-- A column. -/
def m42C4_3 (q : R) : Fin 9 → R :=
  ![q ^ 26 - 6 * q ^ 24 + 17 * q ^ 22 - 31 * q ^ 20 + 38 * q ^ 18 - 31 * q ^ 16 + 17 * q ^ 14 -
      6 * q ^ 12 + q ^ 10, -q ^ 27 + 5 * q ^ 25 - 12 * q ^ 23 + 18 * q ^ 21 - 16 * q ^ 19 +
      6 * q ^ 17 + q ^ 15 - q ^ 13, -q ^ 30 + 7 * q ^ 28 - 22 * q ^ 26 + 42 * q ^ 24 -
      52 * q ^ 22 + 40 * q ^ 20 - 16 * q ^ 18 + q ^ 16 + q ^ 14, -q ^ 27 + 5 * q ^ 25 -
      12 * q ^ 23 + 18 * q ^ 21 - 17 * q ^ 19 + 9 * q ^ 17 - 2 * q ^ 15, q ^ 28 - 5 * q ^ 26 +
      10 * q ^ 24 - 10 * q ^ 22 + 3 * q ^ 20 + 6 * q ^ 18 - 6 * q ^ 16 + 2 * q ^ 14, q ^ 31 -
      6 * q ^ 29 + 13 * q ^ 27 - 8 * q ^ 25 - 21 * q ^ 23 + 61 * q ^ 21 - 78 * q ^ 19 +
      58 * q ^ 17 - 26 * q ^ 15 + 7 * q ^ 13 - q ^ 11, q ^ 28 - 5 * q ^ 26 + 10 * q ^ 24 -
      9 * q ^ 22 - q ^ 20 + 11 * q ^ 18 - 11 * q ^ 16 + 5 * q ^ 14 - q ^ 12, -q ^ 32 + 6 * q ^ 30 -
      15 * q ^ 28 + 21 * q ^ 26 - 18 * q ^ 24 + 10 * q ^ 22 - 6 * q ^ 20 + 7 * q ^ 18 -
      6 * q ^ 16 + 2 * q ^ 14, -q ^ 29 + 5 * q ^ 27 - 10 * q ^ 25 + 11 * q ^ 23 - 8 * q ^ 21 +
      6 * q ^ 19 - 7 * q ^ 17 + 6 * q ^ 15 - 2 * q ^ 13]

theorem m42C4_3_eq (q : R) : m42s13 q (m42C4_2 q) = m42C4_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C4_2, m42C4_3] <;> try ring

/-- A column. -/
def m42C4_4 (q : R) : Fin 9 → R :=
  ![q ^ 28 - 6 * q ^ 26 + 17 * q ^ 24 - 31 * q ^ 22 + 38 * q ^ 20 - 31 * q ^ 18 + 17 * q ^ 16 -
      6 * q ^ 14 + q ^ 12, -q ^ 33 + 7 * q ^ 31 - 24 * q ^ 29 + 52 * q ^ 27 - 75 * q ^ 25 +
      71 * q ^ 23 - 36 * q ^ 21 - 6 * q ^ 19 + 25 * q ^ 17 - 19 * q ^ 15 + 7 * q ^ 13 - q ^ 11,
      q ^ 34 - 7 * q ^ 32 + 24 * q ^ 30 - 52 * q ^ 28 + 76 * q ^ 26 - 76 * q ^ 24 + 49 * q ^ 22 -
      16 * q ^ 20 + q ^ 16, -q ^ 29 + 5 * q ^ 27 - 12 * q ^ 25 + 18 * q ^ 23 - 17 * q ^ 21 +
      9 * q ^ 19 - 2 * q ^ 17, q ^ 34 - 6 * q ^ 32 + 15 * q ^ 30 - 18 * q ^ 28 - 2 * q ^ 26 +
      49 * q ^ 24 - 97 * q ^ 22 + 110 * q ^ 20 - 80 * q ^ 18 + 37 * q ^ 16 - 10 * q ^ 14 + q ^ 12,
      -q ^ 35 + 6 * q ^ 33 - 15 * q ^ 31 + 17 * q ^ 29 + 7 * q ^ 27 - 59 * q ^ 25 + 107 * q ^ 23 -
      113 * q ^ 21 + 74 * q ^ 19 - 31 * q ^ 17 + 8 * q ^ 15 - q ^ 13, q ^ 30 - 5 * q ^ 28 +
      10 * q ^ 26 - 9 * q ^ 24 - q ^ 22 + 11 * q ^ 20 - 11 * q ^ 18 + 5 * q ^ 16 - q ^ 14, q ^ 36 -
      6 * q ^ 34 + 16 * q ^ 32 - 26 * q ^ 30 + 28 * q ^ 28 - 21 * q ^ 26 + 14 * q ^ 24 -
      13 * q ^ 22 + 13 * q ^ 20 - 8 * q ^ 18 + 2 * q ^ 16, -q ^ 35 + 6 * q ^ 33 - 16 * q ^ 31 +
      26 * q ^ 29 - 28 * q ^ 27 + 21 * q ^ 25 - 16 * q ^ 23 + 22 * q ^ 21 - 30 * q ^ 19 +
      26 * q ^ 17 - 13 * q ^ 15 + 3 * q ^ 13]

theorem m42C4_4_eq (q : R) : m42s23 q (m42C4_3 q) = m42C4_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C4_3, m42C4_4] <;> try ring

theorem m42C4_tr (q : R) : m42s23 q (m42C4_4 q) 4 =
    -q ^ 38 + 7 * q ^ 36 - 22 * q ^ 34 + 39 * q ^ 32 - 30 * q ^ 30 - 39 * q ^ 28 + 166 * q ^ 26 -
      291 * q ^ 24 + 330 * q ^ 22 - 263 * q ^ 20 + 147 * q ^ 18 - 55 * q ^ 16 + 12 * q ^ 14 -
      q ^ 12 := by
  simp [m42s23, m42l2, m42l3, m42C4_4]
  try ring

/-- A column. -/
def m42F5_1 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, q ^ 2 - 1, -q ^ 3, 0, 0]

theorem m42F5_1_eq (q : R) : m42s34 q (Pi.single 5 1) = m42F5_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F5_1] <;> try ring

/-- A column. -/
def m42F5_2 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, q ^ 7 - q ^ 5 + q ^ 3, 0, 0]

theorem m42F5_2_eq (q : R) : m42s34 q (m42F5_1 q) = m42F5_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F5_1, m42F5_2] <;> try ring

/-- A column. -/
def m42F5_3 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, -q ^ 11 +
      2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, 0, 0]

theorem m42F5_3_eq (q : R) : m42s34 q (m42F5_2 q) = m42F5_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F5_2, m42F5_3] <;> try ring

/-- A column. -/
def m42F5_4 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 13 - 2 * q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + 3 * q ^ 5 - q ^ 3, -q ^ 14 + 2 * q ^ 12 -
      2 * q ^ 10 + 2 * q ^ 8 - q ^ 6, 0, -q ^ 14 + 2 * q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 -
      3 * q ^ 6 + q ^ 4, q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9 + q ^ 7, 0, 0]

theorem m42F5_4_eq (q : R) : m42s01 q (m42F5_3 q) = m42F5_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F5_3, m42F5_4] <;> try ring

/-- A column. -/
def m42F5_5 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 17 + 3 * q ^ 15 - 6 * q ^ 13 + 8 * q ^ 11 - 9 * q ^ 9 + 7 * q ^ 7 - 4 * q ^ 5 +
      q ^ 3, q ^ 18 - 3 * q ^ 16 + 5 * q ^ 14 - 6 * q ^ 12 + 5 * q ^ 10 - 3 * q ^ 8 + q ^ 6, 0,
      q ^ 18 - 3 * q ^ 16 + 5 * q ^ 14 - 6 * q ^ 12 + 6 * q ^ 10 - 4 * q ^ 8 + q ^ 6, -q ^ 19 +
      3 * q ^ 17 - 4 * q ^ 15 + 4 * q ^ 13 - 3 * q ^ 11 + q ^ 9, 0, 0]

theorem m42F5_5_eq (q : R) : m42s01 q (m42F5_4 q) = m42F5_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F5_4, m42F5_5] <;> try ring

/-- A column. -/
def m42F5_6 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 21 - 4 * q ^ 19 + 9 * q ^ 17 - 15 * q ^ 15 + 20 * q ^ 13 - 21 * q ^ 11 + 17 * q ^ 9 -
      11 * q ^ 7 + 5 * q ^ 5 - q ^ 3, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 12 * q ^ 16 -
      14 * q ^ 14 + 12 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6, 0, -q ^ 22 + 4 * q ^ 20 -
      8 * q ^ 18 + 12 * q ^ 16 - 14 * q ^ 14 + 13 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6,
      q ^ 23 - 4 * q ^ 21 + 7 * q ^ 19 - 9 * q ^ 17 + 9 * q ^ 15 - 6 * q ^ 13 + 3 * q ^ 11 - q ^ 9,
      0, 0]

theorem m42F5_6_eq (q : R) : m42s01 q (m42F5_5 q) = m42F5_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F5_5, m42F5_6] <;> try ring

/-- A column. -/
def m42B5_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 20 - 3 * q ^ 18 + 6 * q ^ 16 - 9 * q ^ 14 + 9 * q ^ 12 - 7 * q ^ 10 + 4 * q ^ 8 - q ^ 6,
      -q ^ 21 + 3 * q ^ 19 - 6 * q ^ 17 + 9 * q ^ 15 - 9 * q ^ 13 + 7 * q ^ 11 - 4 * q ^ 9 + q ^ 7,
      -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 + 12 * q ^ 18 - 14 * q ^ 16 + 12 * q ^ 14 - 8 * q ^ 12 +
      4 * q ^ 10 - q ^ 8, -q ^ 21 + 3 * q ^ 19 - 5 * q ^ 17 + 7 * q ^ 15 - 5 * q ^ 13 +
      3 * q ^ 11 - q ^ 9, q ^ 22 - 3 * q ^ 20 + 5 * q ^ 18 - 7 * q ^ 16 + 5 * q ^ 14 - 3 * q ^ 12 +
      q ^ 10, q ^ 25 - 4 * q ^ 23 + 7 * q ^ 21 - 9 * q ^ 19 + 9 * q ^ 17 - 6 * q ^ 15 +
      3 * q ^ 13 - q ^ 11, 0, -q ^ 24 + 4 * q ^ 22 - 7 * q ^ 20 + 9 * q ^ 18 - 9 * q ^ 16 +
      6 * q ^ 14 - 3 * q ^ 12 + q ^ 10]

theorem m42B5_1_eq (q : R) : m42s23 q (m42F5_6 q) = m42B5_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F5_6, m42B5_1] <;> try ring

/-- A column. -/
def m42B5_2 (q : R) : Fin 9 → R :=
  ![-q ^ 21 + 3 * q ^ 19 - 6 * q ^ 17 + 9 * q ^ 15 - 9 * q ^ 13 + 7 * q ^ 11 - 4 * q ^ 9 + q ^ 7,
      q ^ 22 - 3 * q ^ 20 + 6 * q ^ 18 - 9 * q ^ 16 + 9 * q ^ 14 - 7 * q ^ 12 + 4 * q ^ 10 - q ^ 8,
      q ^ 27 - 3 * q ^ 25 + 4 * q ^ 23 - 3 * q ^ 21 - q ^ 19 + 6 * q ^ 17 - 8 * q ^ 15 +
      7 * q ^ 13 - 4 * q ^ 11 + q ^ 9, -q ^ 26 + 4 * q ^ 24 - 8 * q ^ 22 + 12 * q ^ 20 -
      14 * q ^ 18 + 12 * q ^ 16 - 8 * q ^ 14 + 4 * q ^ 12 - q ^ 10, -q ^ 23 + 3 * q ^ 21 -
      5 * q ^ 19 + 7 * q ^ 17 - 5 * q ^ 15 + 3 * q ^ 13 - q ^ 11, -q ^ 26 + 4 * q ^ 24 -
      7 * q ^ 22 + 8 * q ^ 20 - 6 * q ^ 18 - q ^ 16 + 5 * q ^ 14 - 6 * q ^ 12 + 4 * q ^ 10 - q ^ 8,
      q ^ 25 - 4 * q ^ 23 + 8 * q ^ 21 - 12 * q ^ 19 + 14 * q ^ 17 - 12 * q ^ 15 + 8 * q ^ 13 -
      4 * q ^ 11 + q ^ 9, q ^ 27 - 4 * q ^ 25 + 7 * q ^ 23 - 9 * q ^ 21 + 9 * q ^ 19 - 6 * q ^ 17 +
      3 * q ^ 15 - q ^ 13, -q ^ 26 + 4 * q ^ 24 - 7 * q ^ 22 + 9 * q ^ 20 - 9 * q ^ 18 +
      6 * q ^ 16 - 3 * q ^ 14 + q ^ 12]

theorem m42B5_2_eq (q : R) : m42s13 q (m42B5_1 q) = m42B5_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B5_1, m42B5_2] <;> try ring

/-- A column. -/
def m42B5_3 (q : R) : Fin 9 → R :=
  ![-q ^ 23 + 3 * q ^ 21 - 6 * q ^ 19 + 9 * q ^ 17 - 9 * q ^ 15 + 7 * q ^ 13 - 4 * q ^ 11 + q ^ 9,
      q ^ 30 - 4 * q ^ 28 + 8 * q ^ 26 - 10 * q ^ 24 + 8 * q ^ 22 - 2 * q ^ 20 - 5 * q ^ 18 +
      8 * q ^ 16 - 7 * q ^ 14 + 4 * q ^ 12 - q ^ 10, -q ^ 31 + 4 * q ^ 29 - 8 * q ^ 27 +
      10 * q ^ 25 - 8 * q ^ 23 + 2 * q ^ 21 + 5 * q ^ 19 - 8 * q ^ 17 + 7 * q ^ 15 - 4 * q ^ 13 +
      q ^ 11, -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 + 12 * q ^ 22 - 14 * q ^ 20 + 12 * q ^ 18 -
      8 * q ^ 16 + 4 * q ^ 14 - q ^ 12, -q ^ 29 + 5 * q ^ 27 - 12 * q ^ 25 + 19 * q ^ 23 -
      23 * q ^ 21 + 19 * q ^ 19 - 10 * q ^ 17 + q ^ 15 + 3 * q ^ 13 - 3 * q ^ 11 + q ^ 9, q ^ 30 -
      5 * q ^ 28 + 12 * q ^ 26 - 18 * q ^ 24 + 20 * q ^ 22 - 14 * q ^ 20 + 3 * q ^ 18 +
      4 * q ^ 16 - 6 * q ^ 14 + 4 * q ^ 12 - q ^ 10, q ^ 27 - 4 * q ^ 25 + 8 * q ^ 23 -
      12 * q ^ 21 + 14 * q ^ 19 - 12 * q ^ 17 + 8 * q ^ 15 - 4 * q ^ 13 + q ^ 11, -q ^ 31 +
      5 * q ^ 29 - 11 * q ^ 27 + 16 * q ^ 25 - 18 * q ^ 23 + 15 * q ^ 21 - 9 * q ^ 19 +
      4 * q ^ 17 - q ^ 15, q ^ 30 - 5 * q ^ 28 + 11 * q ^ 26 - 16 * q ^ 24 + 17 * q ^ 22 -
      12 * q ^ 20 + 4 * q ^ 18 + 2 * q ^ 16 - 4 * q ^ 14 + 3 * q ^ 12 - q ^ 10]

theorem m42B5_3_eq (q : R) : m42s23 q (m42B5_2 q) = m42B5_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B5_2, m42B5_3] <;> try ring

theorem m42B5_tr (q : R) : m42s13 q (m42B5_3 q) 5 =
    -2 * q ^ 34 + 12 * q ^ 32 - 34 * q ^ 30 + 62 * q ^ 28 - 82 * q ^ 26 + 81 * q ^ 24 -
      55 * q ^ 22 + 18 * q ^ 20 + 9 * q ^ 18 - 18 * q ^ 16 + 14 * q ^ 14 - 6 * q ^ 12 + q ^ 10 := by
  simp [m42s13, m42l1, m42l3, m42B5_3]
  try ring

/-- A column. -/
def m42C5_1 (q : R) : Fin 9 → R :=
  ![q ^ 23 - 4 * q ^ 21 + 9 * q ^ 19 - 15 * q ^ 17 + 20 * q ^ 15 - 21 * q ^ 13 + 17 * q ^ 11 -
      11 * q ^ 9 + 5 * q ^ 7 - q ^ 5, -q ^ 24 + 4 * q ^ 22 - 9 * q ^ 20 + 15 * q ^ 18 -
      20 * q ^ 16 + 21 * q ^ 14 - 17 * q ^ 12 + 11 * q ^ 10 - 5 * q ^ 8 + q ^ 6, q ^ 23 -
      4 * q ^ 21 + 9 * q ^ 19 - 15 * q ^ 17 + 20 * q ^ 15 - 21 * q ^ 13 + 17 * q ^ 11 -
      11 * q ^ 9 + 5 * q ^ 7 - q ^ 5, -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 + 12 * q ^ 18 -
      14 * q ^ 16 + 12 * q ^ 14 - 8 * q ^ 12 + 4 * q ^ 10 - q ^ 8, q ^ 25 - 4 * q ^ 23 +
      8 * q ^ 21 - 12 * q ^ 19 + 14 * q ^ 17 - 13 * q ^ 15 + 8 * q ^ 13 - 4 * q ^ 11 + q ^ 9,
      -q ^ 24 + 4 * q ^ 22 - 8 * q ^ 20 + 11 * q ^ 18 - 11 * q ^ 16 + 7 * q ^ 14 - 5 * q ^ 10 +
      6 * q ^ 8 - 4 * q ^ 6 + q ^ 4, q ^ 25 - 4 * q ^ 23 + 7 * q ^ 21 - 8 * q ^ 19 + 6 * q ^ 17 -
      q ^ 15 - 3 * q ^ 13 + 4 * q ^ 11 - 3 * q ^ 9 + q ^ 7, 0, -q ^ 26 + 4 * q ^ 24 - 7 * q ^ 22 +
      9 * q ^ 20 - 9 * q ^ 18 + 6 * q ^ 16 - 3 * q ^ 14 + q ^ 12]

theorem m42C5_1_eq (q : R) : m42s12 q (m42F5_6 q) = m42C5_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F5_6, m42C5_1] <;> try ring

/-- A column. -/
def m42C5_2 (q : R) : Fin 9 → R :=
  ![q ^ 25 - 4 * q ^ 23 + 9 * q ^ 21 - 15 * q ^ 19 + 20 * q ^ 17 - 21 * q ^ 15 + 17 * q ^ 13 -
      11 * q ^ 11 + 5 * q ^ 9 - q ^ 7, -q ^ 26 + 4 * q ^ 24 - 8 * q ^ 22 + 12 * q ^ 20 -
      14 * q ^ 18 + 12 * q ^ 16 - 8 * q ^ 14 + 4 * q ^ 12 - q ^ 10, q ^ 27 - 4 * q ^ 25 +
      8 * q ^ 23 - 12 * q ^ 21 + 14 * q ^ 19 - 12 * q ^ 17 + 8 * q ^ 15 - 4 * q ^ 13 + q ^ 11,
      -q ^ 26 + 4 * q ^ 24 - 8 * q ^ 22 + 12 * q ^ 20 - 14 * q ^ 18 + 12 * q ^ 16 - 8 * q ^ 14 +
      4 * q ^ 12 - q ^ 10, q ^ 27 - 4 * q ^ 25 + 7 * q ^ 23 - 8 * q ^ 21 + 6 * q ^ 19 - q ^ 17 -
      3 * q ^ 15 + 4 * q ^ 13 - 3 * q ^ 11 + q ^ 9, -q ^ 28 + 3 * q ^ 26 - 3 * q ^ 24 +
      6 * q ^ 20 - 13 * q ^ 18 + 16 * q ^ 16 - 12 * q ^ 14 + 7 * q ^ 12 - 2 * q ^ 10, q ^ 27 -
      4 * q ^ 25 + 7 * q ^ 23 - 8 * q ^ 21 + 6 * q ^ 19 - q ^ 17 - 3 * q ^ 15 + 4 * q ^ 13 -
      3 * q ^ 11 + q ^ 9, q ^ 29 - 4 * q ^ 27 + 7 * q ^ 25 - 9 * q ^ 23 + 9 * q ^ 21 - 6 * q ^ 19 +
      3 * q ^ 17 - q ^ 15, -q ^ 28 + 4 * q ^ 26 - 7 * q ^ 24 + 9 * q ^ 22 - 10 * q ^ 20 +
      9 * q ^ 18 - 8 * q ^ 16 + 7 * q ^ 14 - 5 * q ^ 12 + 3 * q ^ 10 - q ^ 8]

theorem m42C5_2_eq (q : R) : m42s23 q (m42C5_1 q) = m42C5_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C5_1, m42C5_2] <;> try ring

/-- A column. -/
def m42C5_3 (q : R) : Fin 9 → R :=
  ![q ^ 27 - 5 * q ^ 25 + 12 * q ^ 23 - 21 * q ^ 21 + 29 * q ^ 19 - 32 * q ^ 17 + 29 * q ^ 15 -
      21 * q ^ 13 + 12 * q ^ 11 - 5 * q ^ 9 + q ^ 7, -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 +
      12 * q ^ 22 - 14 * q ^ 20 + 12 * q ^ 18 - 8 * q ^ 16 + 4 * q ^ 14 - q ^ 12, -q ^ 31 +
      6 * q ^ 29 - 16 * q ^ 27 + 28 * q ^ 25 - 38 * q ^ 23 + 40 * q ^ 21 - 32 * q ^ 19 +
      20 * q ^ 17 - 9 * q ^ 15 + 2 * q ^ 13, -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 + 12 * q ^ 22 -
      14 * q ^ 20 + 12 * q ^ 18 - 8 * q ^ 16 + 4 * q ^ 14 - q ^ 12, q ^ 29 - 4 * q ^ 27 +
      7 * q ^ 25 - 8 * q ^ 23 + 6 * q ^ 21 - q ^ 19 - 3 * q ^ 17 + 4 * q ^ 15 - 3 * q ^ 13 +
      q ^ 11, q ^ 32 - 5 * q ^ 30 + 9 * q ^ 28 - 6 * q ^ 26 - 7 * q ^ 24 + 29 * q ^ 22 -
      50 * q ^ 20 + 58 * q ^ 18 - 49 * q ^ 16 + 32 * q ^ 14 - 15 * q ^ 12 + 5 * q ^ 10 - q ^ 8,
      q ^ 29 - 4 * q ^ 27 + 7 * q ^ 25 - 8 * q ^ 23 + 6 * q ^ 21 - q ^ 19 - 3 * q ^ 17 +
      4 * q ^ 15 - 3 * q ^ 13 + q ^ 11, -q ^ 33 + 5 * q ^ 31 - 11 * q ^ 29 + 16 * q ^ 27 -
      18 * q ^ 25 + 16 * q ^ 23 - 12 * q ^ 21 + 9 * q ^ 19 - 7 * q ^ 17 + 5 * q ^ 15 - 3 * q ^ 13 +
      q ^ 11, -q ^ 30 + 4 * q ^ 28 - 7 * q ^ 26 + 9 * q ^ 24 - 10 * q ^ 22 + 9 * q ^ 20 -
      8 * q ^ 18 + 7 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12 - q ^ 10]

theorem m42C5_3_eq (q : R) : m42s13 q (m42C5_2 q) = m42C5_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C5_2, m42C5_3] <;> try ring

/-- A column. -/
def m42C5_4 (q : R) : Fin 9 → R :=
  ![q ^ 29 - 5 * q ^ 27 + 12 * q ^ 25 - 21 * q ^ 23 + 29 * q ^ 21 - 32 * q ^ 19 + 29 * q ^ 17 -
      21 * q ^ 15 + 12 * q ^ 13 - 5 * q ^ 11 + q ^ 9, -q ^ 34 + 6 * q ^ 32 - 18 * q ^ 30 +
      36 * q ^ 28 - 53 * q ^ 26 + 60 * q ^ 24 - 51 * q ^ 22 + 29 * q ^ 20 - 5 * q ^ 18 -
      11 * q ^ 16 + 15 * q ^ 14 - 11 * q ^ 12 + 5 * q ^ 10 - q ^ 8, q ^ 35 - 6 * q ^ 33 +
      18 * q ^ 31 - 36 * q ^ 29 + 54 * q ^ 27 - 64 * q ^ 25 + 60 * q ^ 23 - 44 * q ^ 21 +
      25 * q ^ 19 - 10 * q ^ 17 + 2 * q ^ 15, -q ^ 30 + 4 * q ^ 28 - 8 * q ^ 26 + 12 * q ^ 24 -
      14 * q ^ 22 + 12 * q ^ 20 - 8 * q ^ 18 + 4 * q ^ 16 - q ^ 14, q ^ 35 - 5 * q ^ 33 +
      11 * q ^ 31 - 14 * q ^ 29 + 6 * q ^ 27 + 18 * q ^ 25 - 51 * q ^ 23 + 79 * q ^ 21 -
      86 * q ^ 19 + 72 * q ^ 17 - 46 * q ^ 15 + 22 * q ^ 13 - 7 * q ^ 11 + q ^ 9, -q ^ 36 +
      5 * q ^ 34 - 11 * q ^ 32 + 13 * q ^ 30 - 2 * q ^ 28 - 25 * q ^ 26 + 59 * q ^ 24 -
      85 * q ^ 22 + 87 * q ^ 20 - 69 * q ^ 18 + 42 * q ^ 16 - 19 * q ^ 14 + 6 * q ^ 12 - q ^ 10,
      q ^ 31 - 4 * q ^ 29 + 7 * q ^ 27 - 8 * q ^ 25 + 6 * q ^ 23 - q ^ 21 - 3 * q ^ 19 +
      4 * q ^ 17 - 3 * q ^ 15 + q ^ 13, q ^ 37 - 5 * q ^ 35 + 12 * q ^ 33 - 20 * q ^ 31 +
      25 * q ^ 29 - 25 * q ^ 27 + 22 * q ^ 25 - 18 * q ^ 23 + 15 * q ^ 21 - 12 * q ^ 19 +
      8 * q ^ 17 - 4 * q ^ 15 + q ^ 13, -q ^ 36 + 5 * q ^ 34 - 12 * q ^ 32 + 20 * q ^ 30 -
      25 * q ^ 28 + 25 * q ^ 26 - 23 * q ^ 24 + 22 * q ^ 22 - 23 * q ^ 20 + 23 * q ^ 18 -
      19 * q ^ 16 + 12 * q ^ 14 - 5 * q ^ 12 + q ^ 10]

theorem m42C5_4_eq (q : R) : m42s23 q (m42C5_3 q) = m42C5_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C5_3, m42C5_4] <;> try ring

theorem m42C5_tr (q : R) : m42s23 q (m42C5_4 q) 5 =
    q ^ 40 - 6 * q ^ 38 + 16 * q ^ 36 - 25 * q ^ 34 + 19 * q ^ 32 + 17 * q ^ 30 - 81 * q ^ 28 +
      151 * q ^ 26 - 194 * q ^ 24 + 190 * q ^ 22 - 147 * q ^ 20 + 89 * q ^ 18 - 41 * q ^ 16 +
      13 * q ^ 14 - 2 * q ^ 12 := by
  simp [m42s23, m42l2, m42l3, m42C5_4]
  try ring

/-- A column. -/
def m42F6_1 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, q ^ 3, -q ^ 4, 0, 0]

theorem m42F6_1_eq (q : R) : m42s34 q (Pi.single 6 1) = m42F6_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F6_1] <;> try ring

/-- A column. -/
def m42F6_2 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, -q ^ 7 + q ^ 5 - q ^ 3, q ^ 8 - q ^ 6, 0, 0]

theorem m42F6_2_eq (q : R) : m42s34 q (m42F6_1 q) = m42F6_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F6_1, m42F6_2] <;> try ring

/-- A column. -/
def m42F6_3 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, -q ^ 12 + 2 * q ^ 10 -
      q ^ 8 + q ^ 6, 0, 0]

theorem m42F6_3_eq (q : R) : m42s34 q (m42F6_2 q) = m42F6_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F6_2, m42F6_3] <;> try ring

/-- A column. -/
def m42F6_4 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + q ^ 6, -q ^ 15 + 2 * q ^ 13 - q ^ 11 +
      q ^ 9, 0, -q ^ 15 + 2 * q ^ 13 - 2 * q ^ 11 + 2 * q ^ 9 - q ^ 7, q ^ 16 - 2 * q ^ 14 +
      q ^ 12 - q ^ 10, 0, 0]

theorem m42F6_4_eq (q : R) : m42s01 q (m42F6_3 q) = m42F6_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F6_3, m42F6_4] <;> try ring

/-- A column. -/
def m42F6_5 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 18 + 3 * q ^ 16 - 5 * q ^ 14 + 6 * q ^ 12 - 5 * q ^ 10 + 3 * q ^ 8 - q ^ 6, q ^ 19 -
      3 * q ^ 17 + 4 * q ^ 15 - 4 * q ^ 13 + 2 * q ^ 11 - q ^ 9, 0, q ^ 19 - 3 * q ^ 17 +
      4 * q ^ 15 - 4 * q ^ 13 + 3 * q ^ 11 - q ^ 9, -q ^ 20 + 3 * q ^ 18 - 3 * q ^ 16 +
      2 * q ^ 14 - q ^ 12, 0, 0]

theorem m42F6_5_eq (q : R) : m42s01 q (m42F6_4 q) = m42F6_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F6_4, m42F6_5] <;> try ring

/-- A column. -/
def m42F6_6 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 22 - 4 * q ^ 20 + 8 * q ^ 18 - 12 * q ^ 16 + 14 * q ^ 14 - 12 * q ^ 12 + 8 * q ^ 10 -
      4 * q ^ 8 + q ^ 6, -q ^ 23 + 4 * q ^ 21 - 7 * q ^ 19 + 9 * q ^ 17 - 9 * q ^ 15 + 6 * q ^ 13 -
      3 * q ^ 11 + q ^ 9, 0, -q ^ 23 + 4 * q ^ 21 - 7 * q ^ 19 + 9 * q ^ 17 - 9 * q ^ 15 +
      6 * q ^ 13 - 3 * q ^ 11 + q ^ 9, q ^ 24 - 4 * q ^ 22 + 6 * q ^ 20 - 6 * q ^ 18 + 5 * q ^ 16 -
      2 * q ^ 14 + q ^ 12, 0, 0]

theorem m42F6_6_eq (q : R) : m42s01 q (m42F6_5 q) = m42F6_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F6_5, m42F6_6] <;> try ring

/-- A column. -/
def m42B6_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 21 - 3 * q ^ 19 + 5 * q ^ 17 - 6 * q ^ 15 + 5 * q ^ 13 - 3 * q ^ 11 + q ^ 9, -q ^ 22 +
      3 * q ^ 20 - 5 * q ^ 18 + 6 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12 - q ^ 10, -q ^ 25 +
      4 * q ^ 23 - 7 * q ^ 21 + 9 * q ^ 19 - 9 * q ^ 17 + 6 * q ^ 15 - 3 * q ^ 13 + q ^ 11,
      -q ^ 22 + 3 * q ^ 20 - 4 * q ^ 18 + 4 * q ^ 16 - 2 * q ^ 14 + q ^ 12, q ^ 23 - 3 * q ^ 21 +
      4 * q ^ 19 - 4 * q ^ 17 + 2 * q ^ 15 - q ^ 13, q ^ 26 - 4 * q ^ 24 + 6 * q ^ 22 -
      6 * q ^ 20 + 5 * q ^ 18 - 2 * q ^ 16 + q ^ 14, 0, -q ^ 25 + 4 * q ^ 23 - 6 * q ^ 21 +
      6 * q ^ 19 - 5 * q ^ 17 + 2 * q ^ 15 - q ^ 13]

theorem m42B6_1_eq (q : R) : m42s23 q (m42F6_6 q) = m42B6_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F6_6, m42B6_1] <;> try ring

/-- A column. -/
def m42B6_2 (q : R) : Fin 9 → R :=
  ![-q ^ 22 + 3 * q ^ 20 - 5 * q ^ 18 + 6 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12 - q ^ 10, q ^ 23 -
      3 * q ^ 21 + 5 * q ^ 19 - 6 * q ^ 17 + 5 * q ^ 15 - 3 * q ^ 13 + q ^ 11, q ^ 28 -
      3 * q ^ 26 + 3 * q ^ 24 - q ^ 22 - 2 * q ^ 20 + 5 * q ^ 18 - 5 * q ^ 16 + 3 * q ^ 14 -
      q ^ 12, -q ^ 27 + 4 * q ^ 25 - 7 * q ^ 23 + 9 * q ^ 21 - 9 * q ^ 19 + 6 * q ^ 17 -
      3 * q ^ 15 + q ^ 13, -q ^ 24 + 3 * q ^ 22 - 4 * q ^ 20 + 4 * q ^ 18 - 2 * q ^ 16 + q ^ 14,
      -q ^ 27 + 4 * q ^ 25 - 6 * q ^ 23 + 5 * q ^ 21 - 2 * q ^ 19 - 3 * q ^ 17 + 4 * q ^ 15 -
      3 * q ^ 13 + q ^ 11, q ^ 26 - 4 * q ^ 24 + 7 * q ^ 22 - 9 * q ^ 20 + 9 * q ^ 18 -
      6 * q ^ 16 + 3 * q ^ 14 - q ^ 12, q ^ 28 - 4 * q ^ 26 + 6 * q ^ 24 - 6 * q ^ 22 +
      5 * q ^ 20 - 2 * q ^ 18 + q ^ 16, -q ^ 27 + 4 * q ^ 25 - 6 * q ^ 23 + 6 * q ^ 21 -
      5 * q ^ 19 + 2 * q ^ 17 - q ^ 15]

theorem m42B6_2_eq (q : R) : m42s13 q (m42B6_1 q) = m42B6_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B6_1, m42B6_2] <;> try ring

/-- A column. -/
def m42B6_3 (q : R) : Fin 9 → R :=
  ![-q ^ 24 + 3 * q ^ 22 - 5 * q ^ 20 + 6 * q ^ 18 - 5 * q ^ 16 + 3 * q ^ 14 - q ^ 12, q ^ 31 -
      4 * q ^ 29 + 7 * q ^ 27 - 7 * q ^ 25 + 4 * q ^ 23 + q ^ 21 - 5 * q ^ 19 + 5 * q ^ 17 -
      3 * q ^ 15 + q ^ 13, -q ^ 32 + 4 * q ^ 30 - 7 * q ^ 28 + 7 * q ^ 26 - 4 * q ^ 24 - q ^ 22 +
      5 * q ^ 20 - 5 * q ^ 18 + 3 * q ^ 16 - q ^ 14, -q ^ 29 + 4 * q ^ 27 - 7 * q ^ 25 +
      9 * q ^ 23 - 9 * q ^ 21 + 6 * q ^ 19 - 3 * q ^ 17 + q ^ 15, -q ^ 30 + 5 * q ^ 28 -
      11 * q ^ 26 + 15 * q ^ 24 - 15 * q ^ 22 + 9 * q ^ 20 - 2 * q ^ 18 - 2 * q ^ 16 + 2 * q ^ 14 -
      q ^ 12, q ^ 31 - 5 * q ^ 29 + 11 * q ^ 27 - 14 * q ^ 25 + 12 * q ^ 23 - 5 * q ^ 21 -
      2 * q ^ 19 + 4 * q ^ 17 - 3 * q ^ 15 + q ^ 13, q ^ 28 - 4 * q ^ 26 + 7 * q ^ 24 -
      9 * q ^ 22 + 9 * q ^ 20 - 6 * q ^ 18 + 3 * q ^ 16 - q ^ 14, -q ^ 32 + 5 * q ^ 30 -
      10 * q ^ 28 + 12 * q ^ 26 - 11 * q ^ 24 + 7 * q ^ 22 - 3 * q ^ 20 + q ^ 18, q ^ 31 -
      5 * q ^ 29 + 10 * q ^ 27 - 12 * q ^ 25 + 10 * q ^ 23 - 4 * q ^ 21 - q ^ 19 + 3 * q ^ 17 -
      2 * q ^ 15 + q ^ 13]

theorem m42B6_3_eq (q : R) : m42s23 q (m42B6_2 q) = m42B6_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B6_2, m42B6_3] <;> try ring

theorem m42B6_tr (q : R) : m42s13 q (m42B6_3 q) 6 =
    -q ^ 32 + 6 * q ^ 30 - 15 * q ^ 28 + 23 * q ^ 26 - 26 * q ^ 24 + 22 * q ^ 22 - 14 * q ^ 20 +
      6 * q ^ 18 - 2 * q ^ 16 := by
  simp [m42s13, m42l1, m42l3, m42B6_3]
  try ring

/-- A column. -/
def m42C6_1 (q : R) : Fin 9 → R :=
  ![q ^ 24 - 4 * q ^ 22 + 8 * q ^ 20 - 12 * q ^ 18 + 14 * q ^ 16 - 12 * q ^ 14 + 8 * q ^ 12 -
      4 * q ^ 10 + q ^ 8, -q ^ 25 + 4 * q ^ 23 - 8 * q ^ 21 + 12 * q ^ 19 - 14 * q ^ 17 +
      12 * q ^ 15 - 8 * q ^ 13 + 4 * q ^ 11 - q ^ 9, q ^ 24 - 4 * q ^ 22 + 8 * q ^ 20 -
      12 * q ^ 18 + 14 * q ^ 16 - 12 * q ^ 14 + 8 * q ^ 12 - 4 * q ^ 10 + q ^ 8, -q ^ 25 +
      4 * q ^ 23 - 7 * q ^ 21 + 9 * q ^ 19 - 9 * q ^ 17 + 6 * q ^ 15 - 3 * q ^ 13 + q ^ 11,
      q ^ 26 - 4 * q ^ 24 + 7 * q ^ 22 - 9 * q ^ 20 + 9 * q ^ 18 - 6 * q ^ 16 + 3 * q ^ 14 -
      q ^ 12, -q ^ 25 + 4 * q ^ 23 - 7 * q ^ 21 + 8 * q ^ 19 - 6 * q ^ 17 + q ^ 15 + 3 * q ^ 13 -
      4 * q ^ 11 + 3 * q ^ 9 - q ^ 7, q ^ 26 - 4 * q ^ 24 + 6 * q ^ 22 - 5 * q ^ 20 + 2 * q ^ 18 +
      2 * q ^ 16 - 3 * q ^ 14 + 2 * q ^ 12 - q ^ 10, 0, -q ^ 27 + 4 * q ^ 25 - 6 * q ^ 23 +
      6 * q ^ 21 - 5 * q ^ 19 + 2 * q ^ 17 - q ^ 15]

theorem m42C6_1_eq (q : R) : m42s12 q (m42F6_6 q) = m42C6_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F6_6, m42C6_1] <;> try ring

/-- A column. -/
def m42C6_2 (q : R) : Fin 9 → R :=
  ![q ^ 26 - 4 * q ^ 24 + 8 * q ^ 22 - 12 * q ^ 20 + 14 * q ^ 18 - 12 * q ^ 16 + 8 * q ^ 14 -
      4 * q ^ 12 + q ^ 10, -q ^ 27 + 4 * q ^ 25 - 7 * q ^ 23 + 9 * q ^ 21 - 9 * q ^ 19 +
      6 * q ^ 17 - 3 * q ^ 15 + q ^ 13, q ^ 28 - 4 * q ^ 26 + 7 * q ^ 24 - 9 * q ^ 22 +
      9 * q ^ 20 - 6 * q ^ 18 + 3 * q ^ 16 - q ^ 14, -q ^ 27 + 4 * q ^ 25 - 7 * q ^ 23 +
      9 * q ^ 21 - 9 * q ^ 19 + 6 * q ^ 17 - 3 * q ^ 15 + q ^ 13, q ^ 28 - 4 * q ^ 26 +
      6 * q ^ 24 - 5 * q ^ 22 + 2 * q ^ 20 + 2 * q ^ 18 - 3 * q ^ 16 + 2 * q ^ 14 - q ^ 12,
      -q ^ 29 + 3 * q ^ 27 - 2 * q ^ 25 - 2 * q ^ 23 + 7 * q ^ 21 - 11 * q ^ 19 + 9 * q ^ 17 -
      5 * q ^ 15 + 2 * q ^ 13, q ^ 28 - 4 * q ^ 26 + 6 * q ^ 24 - 5 * q ^ 22 + 2 * q ^ 20 +
      2 * q ^ 18 - 3 * q ^ 16 + 2 * q ^ 14 - q ^ 12, q ^ 30 - 4 * q ^ 28 + 6 * q ^ 26 -
      6 * q ^ 24 + 5 * q ^ 22 - 2 * q ^ 20 + q ^ 18, -q ^ 29 + 4 * q ^ 27 - 6 * q ^ 25 +
      6 * q ^ 23 - 6 * q ^ 21 + 5 * q ^ 19 - 5 * q ^ 17 + 4 * q ^ 15 - 2 * q ^ 13 + q ^ 11]

theorem m42C6_2_eq (q : R) : m42s23 q (m42C6_1 q) = m42C6_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C6_1, m42C6_2] <;> try ring

/-- A column. -/
def m42C6_3 (q : R) : Fin 9 → R :=
  ![q ^ 28 - 5 * q ^ 26 + 11 * q ^ 24 - 17 * q ^ 22 + 21 * q ^ 20 - 20 * q ^ 18 + 15 * q ^ 16 -
      9 * q ^ 14 + 4 * q ^ 12 - q ^ 10, -q ^ 29 + 4 * q ^ 27 - 7 * q ^ 25 + 9 * q ^ 23 -
      9 * q ^ 21 + 6 * q ^ 19 - 3 * q ^ 17 + q ^ 15, -q ^ 32 + 6 * q ^ 30 - 15 * q ^ 28 +
      23 * q ^ 26 - 27 * q ^ 24 + 24 * q ^ 22 - 15 * q ^ 20 + 7 * q ^ 18 - 2 * q ^ 16, -q ^ 29 +
      4 * q ^ 27 - 7 * q ^ 25 + 9 * q ^ 23 - 9 * q ^ 21 + 6 * q ^ 19 - 3 * q ^ 17 + q ^ 15,
      q ^ 30 - 4 * q ^ 28 + 6 * q ^ 26 - 5 * q ^ 24 + 2 * q ^ 22 + 2 * q ^ 20 - 3 * q ^ 18 +
      2 * q ^ 16 - q ^ 14, q ^ 33 - 5 * q ^ 31 + 8 * q ^ 29 - 2 * q ^ 27 - 12 * q ^ 25 +
      29 * q ^ 23 - 39 * q ^ 21 + 35 * q ^ 19 - 23 * q ^ 17 + 12 * q ^ 15 - 4 * q ^ 13 + q ^ 11,
      q ^ 30 - 4 * q ^ 28 + 6 * q ^ 26 - 5 * q ^ 24 + 2 * q ^ 22 + 2 * q ^ 20 - 3 * q ^ 18 +
      2 * q ^ 16 - q ^ 14, -q ^ 34 + 5 * q ^ 32 - 10 * q ^ 30 + 12 * q ^ 28 - 11 * q ^ 26 +
      8 * q ^ 24 - 6 * q ^ 22 + 5 * q ^ 20 - 4 * q ^ 18 + 2 * q ^ 16 - q ^ 14, -q ^ 31 +
      4 * q ^ 29 - 6 * q ^ 27 + 6 * q ^ 25 - 6 * q ^ 23 + 5 * q ^ 21 - 5 * q ^ 19 + 4 * q ^ 17 -
      2 * q ^ 15 + q ^ 13]

theorem m42C6_3_eq (q : R) : m42s13 q (m42C6_2 q) = m42C6_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C6_2, m42C6_3] <;> try ring

/-- A column. -/
def m42C6_4 (q : R) : Fin 9 → R :=
  ![q ^ 30 - 5 * q ^ 28 + 11 * q ^ 26 - 17 * q ^ 24 + 21 * q ^ 22 - 20 * q ^ 20 + 15 * q ^ 18 -
      9 * q ^ 16 + 4 * q ^ 14 - q ^ 12, -q ^ 35 + 6 * q ^ 33 - 17 * q ^ 31 + 31 * q ^ 29 -
      40 * q ^ 27 + 38 * q ^ 25 - 25 * q ^ 23 + 7 * q ^ 21 + 6 * q ^ 19 - 10 * q ^ 17 +
      8 * q ^ 15 - 4 * q ^ 13 + q ^ 11, q ^ 36 - 6 * q ^ 34 + 17 * q ^ 32 - 31 * q ^ 30 +
      41 * q ^ 28 - 42 * q ^ 26 + 33 * q ^ 24 - 19 * q ^ 22 + 8 * q ^ 20 - 2 * q ^ 18, -q ^ 31 +
      4 * q ^ 29 - 7 * q ^ 27 + 9 * q ^ 25 - 9 * q ^ 23 + 6 * q ^ 21 - 3 * q ^ 19 + q ^ 17,
      q ^ 36 - 5 * q ^ 34 + 10 * q ^ 32 - 10 * q ^ 30 - q ^ 28 + 24 * q ^ 26 - 47 * q ^ 24 +
      58 * q ^ 22 - 51 * q ^ 20 + 34 * q ^ 18 - 17 * q ^ 16 + 6 * q ^ 14 - q ^ 12, -q ^ 37 +
      5 * q ^ 35 - 10 * q ^ 33 + 9 * q ^ 31 + 5 * q ^ 29 - 30 * q ^ 27 + 52 * q ^ 25 -
      60 * q ^ 23 + 49 * q ^ 21 - 31 * q ^ 19 + 15 * q ^ 17 - 5 * q ^ 15 + q ^ 13, q ^ 32 -
      4 * q ^ 30 + 6 * q ^ 28 - 5 * q ^ 26 + 2 * q ^ 24 + 2 * q ^ 22 - 3 * q ^ 20 + 2 * q ^ 18 -
      q ^ 16, q ^ 38 - 5 * q ^ 36 + 11 * q ^ 34 - 16 * q ^ 32 + 17 * q ^ 30 - 14 * q ^ 28 +
      12 * q ^ 26 - 10 * q ^ 24 + 9 * q ^ 22 - 6 * q ^ 20 + 3 * q ^ 18 - q ^ 16, -q ^ 37 +
      5 * q ^ 35 - 11 * q ^ 33 + 16 * q ^ 31 - 17 * q ^ 29 + 14 * q ^ 27 - 13 * q ^ 25 +
      14 * q ^ 23 - 16 * q ^ 21 + 14 * q ^ 19 - 9 * q ^ 17 + 4 * q ^ 15 - q ^ 13]

theorem m42C6_4_eq (q : R) : m42s23 q (m42C6_3 q) = m42C6_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C6_3, m42C6_4] <;> try ring

theorem m42C6_tr (q : R) : m42s23 q (m42C6_4 q) 6 =
    q ^ 34 - 4 * q ^ 32 + 6 * q ^ 30 - 5 * q ^ 28 + 2 * q ^ 26 + 2 * q ^ 24 - 3 * q ^ 22 +
      2 * q ^ 20 - q ^ 18 := by
  simp [m42s23, m42l2, m42l3, m42C6_4]
  try ring

/-- A column. -/
def m42F7_1 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, 0, 0, q ^ 2 - 1, -q ^ 3]

theorem m42F7_1_eq (q : R) : m42s34 q (Pi.single 7 1) = m42F7_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F7_1] <;> try ring

/-- A column. -/
def m42F7_2 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, 0, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, q ^ 7 - q ^ 5 + q ^ 3]

theorem m42F7_2_eq (q : R) : m42s34 q (m42F7_1 q) = m42F7_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F7_1, m42F7_2] <;> try ring

/-- A column. -/
def m42F7_3 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, 0, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, -q ^ 11 +
      2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3]

theorem m42F7_3_eq (q : R) : m42s34 q (m42F7_2 q) = m42F7_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F7_2, m42F7_3] <;> try ring

/-- A column. -/
def m42F7_4 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 12 - 2 * q ^ 10 + 3 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - q ^ 2, -q ^ 13 + 2 * q ^ 11 -
      2 * q ^ 9 + 2 * q ^ 7 - q ^ 5, 0, -q ^ 13 + 2 * q ^ 11 - 3 * q ^ 9 + 3 * q ^ 7 - 3 * q ^ 5 +
      q ^ 3, q ^ 14 - 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + q ^ 6, q ^ 12 - 2 * q ^ 10 +
      3 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - q ^ 2, -q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 -
      q ^ 5]

theorem m42F7_4_eq (q : R) : m42s01 q (m42F7_3 q) = m42F7_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F7_3, m42F7_4] <;> try ring

/-- A column. -/
def m42F7_5 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 16 + 4 * q ^ 14 - 8 * q ^ 12 + 11 * q ^ 10 - 12 * q ^ 8 + 10 * q ^ 6 - 5 * q ^ 4 +
      q ^ 2, q ^ 17 - 4 * q ^ 15 + 7 * q ^ 13 - 8 * q ^ 11 + 7 * q ^ 9 - 4 * q ^ 7 + q ^ 5, 0,
      q ^ 17 - 4 * q ^ 15 + 7 * q ^ 13 - 9 * q ^ 11 + 9 * q ^ 9 - 7 * q ^ 7 + 2 * q ^ 5, -q ^ 18 +
      4 * q ^ 16 - 6 * q ^ 14 + 6 * q ^ 12 - 5 * q ^ 10 + 2 * q ^ 8, q ^ 14 - 2 * q ^ 12 +
      3 * q ^ 10 - 3 * q ^ 8 + 3 * q ^ 6 - q ^ 4, -q ^ 15 + 2 * q ^ 13 - 2 * q ^ 11 + 2 * q ^ 9 -
      q ^ 7]

theorem m42F7_5_eq (q : R) : m42s01 q (m42F7_4 q) = m42F7_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F7_4, m42F7_5] <;> try ring

/-- A column. -/
def m42F7_6 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 20 - 5 * q ^ 18 + 13 * q ^ 16 - 23 * q ^ 14 + 31 * q ^ 12 - 33 * q ^ 10 +
      27 * q ^ 8 - 16 * q ^ 6 + 6 * q ^ 4 - q ^ 2, -q ^ 21 + 5 * q ^ 19 - 12 * q ^ 17 +
      19 * q ^ 15 - 22 * q ^ 13 + 19 * q ^ 11 - 12 * q ^ 9 + 5 * q ^ 7 - q ^ 5, 0, -q ^ 21 +
      5 * q ^ 19 - 12 * q ^ 17 + 19 * q ^ 15 - 23 * q ^ 13 + 22 * q ^ 11 - 15 * q ^ 9 + 6 * q ^ 7 -
      q ^ 5, q ^ 22 - 5 * q ^ 20 + 11 * q ^ 18 - 15 * q ^ 16 + 15 * q ^ 14 - 11 * q ^ 12 +
      5 * q ^ 10 - q ^ 8, q ^ 16 - 2 * q ^ 14 + 3 * q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - q ^ 6,
      -q ^ 17 + 2 * q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - q ^ 9]

theorem m42F7_6_eq (q : R) : m42s01 q (m42F7_5 q) = m42F7_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F7_5, m42F7_6] <;> try ring

/-- A column. -/
def m42B7_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 19 - 4 * q ^ 17 + 9 * q ^ 15 - 14 * q ^ 13 + 15 * q ^ 11 - 11 * q ^ 9 + 5 * q ^ 7 -
      q ^ 5, -q ^ 20 + 4 * q ^ 18 - 9 * q ^ 16 + 14 * q ^ 14 - 15 * q ^ 12 + 11 * q ^ 10 -
      5 * q ^ 8 + q ^ 6, -q ^ 23 + 5 * q ^ 21 - 12 * q ^ 19 + 19 * q ^ 17 - 22 * q ^ 15 +
      19 * q ^ 13 - 12 * q ^ 11 + 5 * q ^ 9 - q ^ 7, -q ^ 20 + 4 * q ^ 18 - 8 * q ^ 16 +
      11 * q ^ 14 - 10 * q ^ 12 + 5 * q ^ 10 - q ^ 8, q ^ 21 - 4 * q ^ 19 + 8 * q ^ 17 -
      11 * q ^ 15 + 10 * q ^ 13 - 5 * q ^ 11 + q ^ 9, q ^ 24 - 5 * q ^ 22 + 11 * q ^ 20 -
      15 * q ^ 18 + 15 * q ^ 16 - 11 * q ^ 14 + 5 * q ^ 12 - q ^ 10, -q ^ 16 + q ^ 14 -
      2 * q ^ 12 + q ^ 10, -q ^ 23 + 5 * q ^ 21 - 11 * q ^ 19 + 16 * q ^ 17 - 16 * q ^ 15 +
      12 * q ^ 13 - 5 * q ^ 11 + q ^ 9]

theorem m42B7_1_eq (q : R) : m42s23 q (m42F7_6 q) = m42B7_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F7_6, m42B7_1] <;> try ring

/-- A column. -/
def m42B7_2 (q : R) : Fin 9 → R :=
  ![-q ^ 20 + 4 * q ^ 18 - 9 * q ^ 16 + 14 * q ^ 14 - 15 * q ^ 12 + 11 * q ^ 10 - 5 * q ^ 8 +
      q ^ 6, q ^ 21 - 4 * q ^ 19 + 9 * q ^ 17 - 14 * q ^ 15 + 15 * q ^ 13 - 11 * q ^ 11 +
      5 * q ^ 9 - q ^ 7, q ^ 26 - 4 * q ^ 24 + 7 * q ^ 22 - 6 * q ^ 20 - q ^ 18 + 10 * q ^ 16 -
      14 * q ^ 14 + 11 * q ^ 12 - 5 * q ^ 10 + q ^ 8, -q ^ 25 + 5 * q ^ 23 - 12 * q ^ 21 +
      19 * q ^ 19 - 22 * q ^ 17 + 19 * q ^ 15 - 12 * q ^ 13 + 5 * q ^ 11 - q ^ 9, -q ^ 22 +
      4 * q ^ 20 - 8 * q ^ 18 + 11 * q ^ 16 - 10 * q ^ 14 + 5 * q ^ 12 - q ^ 10, -q ^ 25 +
      5 * q ^ 23 - 11 * q ^ 21 + 14 * q ^ 19 - 10 * q ^ 17 - q ^ 15 + 10 * q ^ 13 - 10 * q ^ 11 +
      5 * q ^ 9 - q ^ 7, q ^ 24 - 5 * q ^ 22 + 12 * q ^ 20 - 20 * q ^ 18 + 23 * q ^ 16 -
      20 * q ^ 14 + 12 * q ^ 12 - 5 * q ^ 10 + q ^ 8, q ^ 26 - 5 * q ^ 24 + 11 * q ^ 22 -
      15 * q ^ 20 + 15 * q ^ 18 - 10 * q ^ 16 + 4 * q ^ 14 - q ^ 12, -q ^ 25 + 5 * q ^ 23 -
      11 * q ^ 21 + 16 * q ^ 19 - 16 * q ^ 17 + 12 * q ^ 15 - 5 * q ^ 13 + q ^ 11]

theorem m42B7_2_eq (q : R) : m42s13 q (m42B7_1 q) = m42B7_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B7_1, m42B7_2] <;> try ring

/-- A column. -/
def m42B7_3 (q : R) : Fin 9 → R :=
  ![-q ^ 22 + 4 * q ^ 20 - 9 * q ^ 18 + 14 * q ^ 16 - 15 * q ^ 14 + 11 * q ^ 12 - 5 * q ^ 10 +
      q ^ 8, q ^ 29 - 5 * q ^ 27 + 12 * q ^ 25 - 17 * q ^ 23 + 14 * q ^ 21 - 3 * q ^ 19 -
      9 * q ^ 17 + 14 * q ^ 15 - 11 * q ^ 13 + 5 * q ^ 11 - q ^ 9, -q ^ 30 + 5 * q ^ 28 -
      12 * q ^ 26 + 17 * q ^ 24 - 14 * q ^ 22 + 3 * q ^ 20 + 9 * q ^ 18 - 14 * q ^ 16 +
      11 * q ^ 14 - 5 * q ^ 12 + q ^ 10, -q ^ 27 + 5 * q ^ 25 - 12 * q ^ 23 + 19 * q ^ 21 -
      22 * q ^ 19 + 19 * q ^ 17 - 12 * q ^ 15 + 5 * q ^ 13 - q ^ 11, -q ^ 28 + 6 * q ^ 26 -
      17 * q ^ 24 + 30 * q ^ 22 - 38 * q ^ 20 + 32 * q ^ 18 - 17 * q ^ 16 + 2 * q ^ 14 +
      5 * q ^ 12 - 4 * q ^ 10 + q ^ 8, q ^ 29 - 6 * q ^ 27 + 17 * q ^ 25 - 29 * q ^ 23 +
      34 * q ^ 21 - 24 * q ^ 19 + 6 * q ^ 17 + 8 * q ^ 15 - 10 * q ^ 13 + 5 * q ^ 11 - q ^ 9,
      q ^ 26 - 5 * q ^ 24 + 12 * q ^ 22 - 20 * q ^ 20 + 23 * q ^ 18 - 20 * q ^ 16 + 12 * q ^ 14 -
      5 * q ^ 12 + q ^ 10, -q ^ 30 + 6 * q ^ 28 - 16 * q ^ 26 + 26 * q ^ 24 - 31 * q ^ 22 +
      26 * q ^ 20 - 16 * q ^ 18 + 6 * q ^ 16 - q ^ 14, q ^ 29 - 6 * q ^ 27 + 16 * q ^ 25 -
      26 * q ^ 23 + 30 * q ^ 21 - 22 * q ^ 19 + 9 * q ^ 17 + 2 * q ^ 15 - 6 * q ^ 13 + 4 * q ^ 11 -
      q ^ 9]

theorem m42B7_3_eq (q : R) : m42s23 q (m42B7_2 q) = m42B7_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B7_2, m42B7_3] <;> try ring

theorem m42B7_tr (q : R) : m42s13 q (m42B7_3 q) 7 =
    q ^ 34 - 7 * q ^ 32 + 22 * q ^ 30 - 42 * q ^ 28 + 57 * q ^ 26 - 56 * q ^ 24 + 38 * q ^ 22 -
      15 * q ^ 20 - q ^ 18 + 6 * q ^ 16 - 4 * q ^ 14 + q ^ 12 := by
  simp [m42s13, m42l1, m42l3, m42B7_3]
  try ring

/-- A column. -/
def m42C7_1 (q : R) : Fin 9 → R :=
  ![q ^ 22 - 5 * q ^ 20 + 13 * q ^ 18 - 23 * q ^ 16 + 31 * q ^ 14 - 33 * q ^ 12 + 27 * q ^ 10 -
      16 * q ^ 8 + 6 * q ^ 6 - q ^ 4, -q ^ 23 + 5 * q ^ 21 - 13 * q ^ 19 + 23 * q ^ 17 -
      31 * q ^ 15 + 33 * q ^ 13 - 27 * q ^ 11 + 16 * q ^ 9 - 6 * q ^ 7 + q ^ 5, q ^ 22 -
      5 * q ^ 20 + 13 * q ^ 18 - 23 * q ^ 16 + 31 * q ^ 14 - 33 * q ^ 12 + 27 * q ^ 10 -
      16 * q ^ 8 + 6 * q ^ 6 - q ^ 4, -q ^ 23 + 5 * q ^ 21 - 12 * q ^ 19 + 19 * q ^ 17 -
      22 * q ^ 15 + 19 * q ^ 13 - 12 * q ^ 11 + 5 * q ^ 9 - q ^ 7, q ^ 24 - 5 * q ^ 22 +
      12 * q ^ 20 - 19 * q ^ 18 + 23 * q ^ 16 - 22 * q ^ 14 + 15 * q ^ 12 - 6 * q ^ 10 + q ^ 8,
      -q ^ 23 + 5 * q ^ 21 - 12 * q ^ 19 + 17 * q ^ 17 - 17 * q ^ 15 + 11 * q ^ 13 - q ^ 11 -
      9 * q ^ 9 + 10 * q ^ 7 - 5 * q ^ 5 + q ^ 3, q ^ 24 - 5 * q ^ 22 + 10 * q ^ 20 - 11 * q ^ 18 +
      7 * q ^ 16 + q ^ 14 - 7 * q ^ 12 + 9 * q ^ 10 - 5 * q ^ 8 + q ^ 6, q ^ 18 - 2 * q ^ 16 +
      3 * q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - q ^ 8, -q ^ 25 + 5 * q ^ 23 - 10 * q ^ 21 +
      12 * q ^ 19 - 11 * q ^ 17 + 6 * q ^ 15 - q ^ 13 - 2 * q ^ 11 + q ^ 9]

theorem m42C7_1_eq (q : R) : m42s12 q (m42F7_6 q) = m42C7_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F7_6, m42C7_1] <;> try ring

/-- A column. -/
def m42C7_2 (q : R) : Fin 9 → R :=
  ![q ^ 24 - 5 * q ^ 22 + 13 * q ^ 20 - 23 * q ^ 18 + 31 * q ^ 16 - 33 * q ^ 14 + 27 * q ^ 12 -
      16 * q ^ 10 + 6 * q ^ 8 - q ^ 6, -q ^ 25 + 5 * q ^ 23 - 12 * q ^ 21 + 19 * q ^ 19 -
      22 * q ^ 17 + 19 * q ^ 15 - 12 * q ^ 13 + 5 * q ^ 11 - q ^ 9, q ^ 26 - 5 * q ^ 24 +
      12 * q ^ 22 - 19 * q ^ 20 + 22 * q ^ 18 - 19 * q ^ 16 + 12 * q ^ 14 - 5 * q ^ 12 + q ^ 10,
      -q ^ 25 + 5 * q ^ 23 - 12 * q ^ 21 + 19 * q ^ 19 - 22 * q ^ 17 + 19 * q ^ 15 - 12 * q ^ 13 +
      5 * q ^ 11 - q ^ 9, q ^ 26 - 5 * q ^ 24 + 10 * q ^ 22 - 12 * q ^ 20 + 9 * q ^ 18 -
      2 * q ^ 16 - 4 * q ^ 14 + 6 * q ^ 12 - 4 * q ^ 10 + q ^ 8, -q ^ 27 + 4 * q ^ 25 -
      5 * q ^ 23 + 10 * q ^ 19 - 21 * q ^ 17 + 26 * q ^ 15 - 21 * q ^ 13 + 10 * q ^ 11 - 2 * q ^ 9,
      q ^ 26 - 5 * q ^ 24 + 10 * q ^ 22 - 11 * q ^ 20 + 7 * q ^ 18 + q ^ 16 - 7 * q ^ 14 +
      9 * q ^ 12 - 5 * q ^ 10 + q ^ 8, q ^ 28 - 5 * q ^ 26 + 10 * q ^ 24 - 13 * q ^ 22 +
      13 * q ^ 20 - 9 * q ^ 18 + 4 * q ^ 16 - q ^ 14, -q ^ 27 + 5 * q ^ 25 - 10 * q ^ 23 +
      13 * q ^ 21 - 14 * q ^ 19 + 13 * q ^ 17 - 11 * q ^ 15 + 9 * q ^ 13 - 7 * q ^ 11 + 4 * q ^ 9 -
      q ^ 7]

theorem m42C7_2_eq (q : R) : m42s23 q (m42C7_1 q) = m42C7_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C7_1, m42C7_2] <;> try ring

/-- A column. -/
def m42C7_3 (q : R) : Fin 9 → R :=
  ![q ^ 26 - 6 * q ^ 24 + 17 * q ^ 22 - 32 * q ^ 20 + 45 * q ^ 18 - 50 * q ^ 16 + 45 * q ^ 14 -
      32 * q ^ 12 + 17 * q ^ 10 - 6 * q ^ 8 + q ^ 6, -q ^ 27 + 5 * q ^ 25 - 12 * q ^ 23 +
      19 * q ^ 21 - 22 * q ^ 19 + 19 * q ^ 17 - 12 * q ^ 15 + 5 * q ^ 13 - q ^ 11, -q ^ 30 +
      7 * q ^ 28 - 22 * q ^ 26 + 43 * q ^ 24 - 60 * q ^ 22 + 63 * q ^ 20 - 50 * q ^ 18 +
      29 * q ^ 16 - 11 * q ^ 14 + 2 * q ^ 12, -q ^ 27 + 5 * q ^ 25 - 12 * q ^ 23 + 19 * q ^ 21 -
      22 * q ^ 19 + 19 * q ^ 17 - 12 * q ^ 15 + 5 * q ^ 13 - q ^ 11, q ^ 28 - 5 * q ^ 26 +
      10 * q ^ 24 - 12 * q ^ 22 + 9 * q ^ 20 - 2 * q ^ 18 - 4 * q ^ 16 + 6 * q ^ 14 - 4 * q ^ 12 +
      q ^ 10, q ^ 31 - 6 * q ^ 29 + 13 * q ^ 27 - 10 * q ^ 25 - 12 * q ^ 23 + 49 * q ^ 21 -
      83 * q ^ 19 + 96 * q ^ 17 - 81 * q ^ 15 + 50 * q ^ 13 - 21 * q ^ 11 + 6 * q ^ 9 - q ^ 7,
      q ^ 28 - 5 * q ^ 26 + 10 * q ^ 24 - 11 * q ^ 22 + 6 * q ^ 20 + 2 * q ^ 18 - 9 * q ^ 16 +
      10 * q ^ 14 - 7 * q ^ 12 + 2 * q ^ 10, -q ^ 32 + 6 * q ^ 30 - 15 * q ^ 28 + 23 * q ^ 26 -
      26 * q ^ 24 + 23 * q ^ 22 - 17 * q ^ 20 + 12 * q ^ 18 - 9 * q ^ 16 + 7 * q ^ 14 -
      4 * q ^ 12 + q ^ 10, -q ^ 29 + 5 * q ^ 27 - 10 * q ^ 25 + 13 * q ^ 23 - 14 * q ^ 21 +
      13 * q ^ 19 - 11 * q ^ 17 + 9 * q ^ 15 - 7 * q ^ 13 + 4 * q ^ 11 - q ^ 9]

theorem m42C7_3_eq (q : R) : m42s13 q (m42C7_2 q) = m42C7_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C7_2, m42C7_3] <;> try ring

/-- A column. -/
def m42C7_4 (q : R) : Fin 9 → R :=
  ![q ^ 28 - 6 * q ^ 26 + 17 * q ^ 24 - 32 * q ^ 22 + 45 * q ^ 20 - 50 * q ^ 18 + 45 * q ^ 16 -
      32 * q ^ 14 + 17 * q ^ 12 - 6 * q ^ 10 + q ^ 8, -q ^ 33 + 7 * q ^ 31 - 24 * q ^ 29 +
      53 * q ^ 27 - 83 * q ^ 25 + 96 * q ^ 23 - 81 * q ^ 21 + 44 * q ^ 19 - 4 * q ^ 17 -
      21 * q ^ 15 + 25 * q ^ 13 - 16 * q ^ 11 + 6 * q ^ 9 - q ^ 7, q ^ 34 - 7 * q ^ 32 +
      24 * q ^ 30 - 53 * q ^ 28 + 84 * q ^ 26 - 101 * q ^ 24 + 94 * q ^ 22 - 67 * q ^ 20 +
      35 * q ^ 18 - 12 * q ^ 16 + 2 * q ^ 14, -q ^ 29 + 5 * q ^ 27 - 12 * q ^ 25 + 19 * q ^ 23 -
      22 * q ^ 21 + 19 * q ^ 19 - 12 * q ^ 17 + 5 * q ^ 15 - q ^ 13, q ^ 34 - 6 * q ^ 32 +
      15 * q ^ 30 - 20 * q ^ 28 + 7 * q ^ 26 + 33 * q ^ 24 - 88 * q ^ 22 + 132 * q ^ 20 -
      142 * q ^ 18 + 115 * q ^ 16 - 70 * q ^ 14 + 30 * q ^ 12 - 8 * q ^ 10 + q ^ 8, -q ^ 35 +
      6 * q ^ 33 - 15 * q ^ 31 + 19 * q ^ 29 - 2 * q ^ 27 - 43 * q ^ 25 + 100 * q ^ 23 -
      141 * q ^ 21 + 144 * q ^ 19 - 111 * q ^ 17 + 64 * q ^ 15 - 26 * q ^ 13 + 7 * q ^ 11 - q ^ 9,
      q ^ 30 - 5 * q ^ 28 + 10 * q ^ 26 - 11 * q ^ 24 + 6 * q ^ 22 + 2 * q ^ 20 - 9 * q ^ 18 +
      10 * q ^ 16 - 7 * q ^ 14 + 2 * q ^ 12, q ^ 36 - 6 * q ^ 34 + 16 * q ^ 32 - 28 * q ^ 30 +
      36 * q ^ 28 - 36 * q ^ 26 + 31 * q ^ 24 - 25 * q ^ 22 + 20 * q ^ 20 - 16 * q ^ 18 +
      11 * q ^ 16 - 5 * q ^ 14 + q ^ 12, -q ^ 35 + 6 * q ^ 33 - 16 * q ^ 31 + 28 * q ^ 29 -
      36 * q ^ 27 + 36 * q ^ 25 - 33 * q ^ 23 + 33 * q ^ 21 - 35 * q ^ 19 + 36 * q ^ 17 -
      30 * q ^ 15 + 19 * q ^ 13 - 7 * q ^ 11 + q ^ 9]

theorem m42C7_4_eq (q : R) : m42s23 q (m42C7_3 q) = m42C7_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C7_3, m42C7_4] <;> try ring

theorem m42C7_tr (q : R) : m42s23 q (m42C7_4 q) 7 =
    -q ^ 40 + 7 * q ^ 38 - 22 * q ^ 36 + 44 * q ^ 34 - 64 * q ^ 32 + 72 * q ^ 30 - 67 * q ^ 28 +
      58 * q ^ 26 - 53 * q ^ 24 + 51 * q ^ 22 - 47 * q ^ 20 + 35 * q ^ 18 - 20 * q ^ 16 +
      7 * q ^ 14 - q ^ 12 := by
  simp [m42s23, m42l2, m42l3, m42C7_4]
  try ring

/-- A column. -/
def m42F8_1 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, 0, 0, q ^ 3, -q ^ 4]

theorem m42F8_1_eq (q : R) : m42s34 q (Pi.single 8 1) = m42F8_1 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F8_1] <;> try ring

/-- A column. -/
def m42F8_2 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, 0, 0, -q ^ 7 + q ^ 5 - q ^ 3, q ^ 8 - q ^ 6]

theorem m42F8_2_eq (q : R) : m42s34 q (m42F8_1 q) = m42F8_2 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F8_1, m42F8_2] <;> try ring

/-- A column. -/
def m42F8_3 (q : R) : Fin 9 → R :=
  ![0, 0, 0, 0, 0, 0, 0, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, -q ^ 12 + 2 * q ^ 10 -
      q ^ 8 + q ^ 6]

theorem m42F8_3_eq (q : R) : m42s34 q (m42F8_2 q) = m42F8_3 q := by
  funext a
  fin_cases a <;> simp [m42s34, m42l3, m42l4, m42F8_2, m42F8_3] <;> try ring

/-- A column. -/
def m42F8_4 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 13 - 2 * q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + q ^ 5, -q ^ 14 + 2 * q ^ 12 - q ^ 10 +
      q ^ 8, 0, -q ^ 14 + 2 * q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - q ^ 6, q ^ 15 - 2 * q ^ 13 +
      q ^ 11 - q ^ 9, q ^ 13 - 2 * q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + q ^ 5, -q ^ 14 + 2 * q ^ 12 -
      q ^ 10 + q ^ 8]

theorem m42F8_4_eq (q : R) : m42s01 q (m42F8_3 q) = m42F8_4 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F8_3, m42F8_4] <;> try ring

/-- A column. -/
def m42F8_5 (q : R) : Fin 9 → R :=
  ![0, 0, -q ^ 17 + 4 * q ^ 15 - 7 * q ^ 13 + 8 * q ^ 11 - 7 * q ^ 9 + 4 * q ^ 7 - q ^ 5, q ^ 18 -
      4 * q ^ 16 + 6 * q ^ 14 - 5 * q ^ 12 + 3 * q ^ 10 - q ^ 8, 0, q ^ 18 - 4 * q ^ 16 +
      6 * q ^ 14 - 6 * q ^ 12 + 5 * q ^ 10 - 2 * q ^ 8, -q ^ 19 + 4 * q ^ 17 - 5 * q ^ 15 +
      3 * q ^ 13 - 2 * q ^ 11, q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - 2 * q ^ 9 + q ^ 7, -q ^ 16 +
      2 * q ^ 14 - q ^ 12 + q ^ 10]

theorem m42F8_5_eq (q : R) : m42s01 q (m42F8_4 q) = m42F8_5 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F8_4, m42F8_5] <;> try ring

/-- A column. -/
def m42F8_6 (q : R) : Fin 9 → R :=
  ![0, 0, q ^ 21 - 5 * q ^ 19 + 12 * q ^ 17 - 19 * q ^ 15 + 22 * q ^ 13 - 19 * q ^ 11 +
      12 * q ^ 9 - 5 * q ^ 7 + q ^ 5, -q ^ 22 + 5 * q ^ 20 - 11 * q ^ 18 + 15 * q ^ 16 -
      14 * q ^ 14 + 9 * q ^ 12 - 4 * q ^ 10 + q ^ 8, 0, -q ^ 22 + 5 * q ^ 20 - 11 * q ^ 18 +
      15 * q ^ 16 - 15 * q ^ 14 + 11 * q ^ 12 - 5 * q ^ 10 + q ^ 8, q ^ 23 - 5 * q ^ 21 +
      10 * q ^ 19 - 11 * q ^ 17 + 8 * q ^ 15 - 4 * q ^ 13 + q ^ 11, q ^ 17 - 2 * q ^ 15 +
      2 * q ^ 13 - 2 * q ^ 11 + q ^ 9, -q ^ 18 + 2 * q ^ 16 - q ^ 14 + q ^ 12]

theorem m42F8_6_eq (q : R) : m42s01 q (m42F8_5 q) = m42F8_6 q := by
  funext a
  fin_cases a <;> simp [m42s01, m42l0, m42l1, m42F8_5, m42F8_6] <;> try ring

/-- A column. -/
def m42B8_1 (q : R) : Fin 9 → R :=
  ![0, q ^ 20 - 4 * q ^ 18 + 8 * q ^ 16 - 10 * q ^ 14 + 8 * q ^ 12 - 4 * q ^ 10 + q ^ 8, -q ^ 21 +
      4 * q ^ 19 - 8 * q ^ 17 + 10 * q ^ 15 - 8 * q ^ 13 + 4 * q ^ 11 - q ^ 9, -q ^ 24 +
      5 * q ^ 22 - 11 * q ^ 20 + 15 * q ^ 18 - 14 * q ^ 16 + 9 * q ^ 14 - 4 * q ^ 12 + q ^ 10,
      -q ^ 21 + 4 * q ^ 19 - 7 * q ^ 17 + 7 * q ^ 15 - 4 * q ^ 13 + q ^ 11, q ^ 22 - 4 * q ^ 20 +
      7 * q ^ 18 - 7 * q ^ 16 + 4 * q ^ 14 - q ^ 12, q ^ 25 - 5 * q ^ 23 + 10 * q ^ 21 -
      11 * q ^ 19 + 8 * q ^ 17 - 4 * q ^ 15 + q ^ 13, -q ^ 17 + q ^ 15 - q ^ 13, -q ^ 24 +
      5 * q ^ 22 - 10 * q ^ 20 + 12 * q ^ 18 - 9 * q ^ 16 + 4 * q ^ 14 - q ^ 12]

theorem m42B8_1_eq (q : R) : m42s23 q (m42F8_6 q) = m42B8_1 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42F8_6, m42B8_1] <;> try ring

/-- A column. -/
def m42B8_2 (q : R) : Fin 9 → R :=
  ![-q ^ 21 + 4 * q ^ 19 - 8 * q ^ 17 + 10 * q ^ 15 - 8 * q ^ 13 + 4 * q ^ 11 - q ^ 9, q ^ 22 -
      4 * q ^ 20 + 8 * q ^ 18 - 10 * q ^ 16 + 8 * q ^ 14 - 4 * q ^ 12 + q ^ 10, q ^ 27 -
      4 * q ^ 25 + 6 * q ^ 23 - 3 * q ^ 21 - 4 * q ^ 19 + 9 * q ^ 17 - 8 * q ^ 15 + 4 * q ^ 13 -
      q ^ 11, -q ^ 26 + 5 * q ^ 24 - 11 * q ^ 22 + 15 * q ^ 20 - 14 * q ^ 18 + 9 * q ^ 16 -
      4 * q ^ 14 + q ^ 12, -q ^ 23 + 4 * q ^ 21 - 7 * q ^ 19 + 7 * q ^ 17 - 4 * q ^ 15 + q ^ 13,
      -q ^ 26 + 5 * q ^ 24 - 10 * q ^ 22 + 10 * q ^ 20 - 3 * q ^ 18 - 6 * q ^ 16 + 7 * q ^ 14 -
      4 * q ^ 12 + q ^ 10, q ^ 25 - 5 * q ^ 23 + 11 * q ^ 21 - 16 * q ^ 19 + 15 * q ^ 17 -
      9 * q ^ 15 + 4 * q ^ 13 - q ^ 11, q ^ 27 - 5 * q ^ 25 + 10 * q ^ 23 - 11 * q ^ 21 +
      8 * q ^ 19 - 3 * q ^ 17 + q ^ 15, -q ^ 26 + 5 * q ^ 24 - 10 * q ^ 22 + 12 * q ^ 20 -
      9 * q ^ 18 + 4 * q ^ 16 - q ^ 14]

theorem m42B8_2_eq (q : R) : m42s13 q (m42B8_1 q) = m42B8_2 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42B8_1, m42B8_2] <;> try ring

/-- A column. -/
def m42B8_3 (q : R) : Fin 9 → R :=
  ![-q ^ 23 + 4 * q ^ 21 - 8 * q ^ 19 + 10 * q ^ 17 - 8 * q ^ 15 + 4 * q ^ 13 - q ^ 11, q ^ 30 -
      5 * q ^ 28 + 11 * q ^ 26 - 13 * q ^ 24 + 7 * q ^ 22 + 3 * q ^ 20 - 9 * q ^ 18 + 8 * q ^ 16 -
      4 * q ^ 14 + q ^ 12, -q ^ 31 + 5 * q ^ 29 - 11 * q ^ 27 + 13 * q ^ 25 - 7 * q ^ 23 -
      3 * q ^ 21 + 9 * q ^ 19 - 8 * q ^ 17 + 4 * q ^ 15 - q ^ 13, -q ^ 28 + 5 * q ^ 26 -
      11 * q ^ 24 + 15 * q ^ 22 - 14 * q ^ 20 + 9 * q ^ 18 - 4 * q ^ 16 + q ^ 14, -q ^ 29 +
      6 * q ^ 27 - 16 * q ^ 25 + 25 * q ^ 23 - 26 * q ^ 21 + 15 * q ^ 19 - 3 * q ^ 17 -
      3 * q ^ 15 + 3 * q ^ 13 - q ^ 11, q ^ 30 - 6 * q ^ 28 + 16 * q ^ 26 - 24 * q ^ 24 +
      22 * q ^ 22 - 8 * q ^ 20 - 4 * q ^ 18 + 7 * q ^ 16 - 4 * q ^ 14 + q ^ 12, q ^ 27 -
      5 * q ^ 25 + 11 * q ^ 23 - 16 * q ^ 21 + 15 * q ^ 19 - 9 * q ^ 17 + 4 * q ^ 15 - q ^ 13,
      -q ^ 31 + 6 * q ^ 29 - 15 * q ^ 27 + 21 * q ^ 25 - 20 * q ^ 23 + 12 * q ^ 21 - 5 * q ^ 19 +
      q ^ 17, q ^ 30 - 6 * q ^ 28 + 15 * q ^ 26 - 21 * q ^ 24 + 19 * q ^ 22 - 8 * q ^ 20 - q ^ 18 +
      4 * q ^ 16 - 3 * q ^ 14 + q ^ 12]

theorem m42B8_3_eq (q : R) : m42s23 q (m42B8_2 q) = m42B8_3 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42B8_2, m42B8_3] <;> try ring

theorem m42B8_tr (q : R) : m42s13 q (m42B8_3 q) 8 =
    q ^ 32 - 6 * q ^ 30 + 15 * q ^ 28 - 21 * q ^ 26 + 19 * q ^ 24 - 8 * q ^ 22 - q ^ 20 +
      4 * q ^ 18 - 3 * q ^ 16 + q ^ 14 := by
  simp [m42s13, m42l1, m42l3, m42B8_3]
  try ring

/-- A column. -/
def m42C8_1 (q : R) : Fin 9 → R :=
  ![q ^ 23 - 5 * q ^ 21 + 12 * q ^ 19 - 19 * q ^ 17 + 22 * q ^ 15 - 19 * q ^ 13 + 12 * q ^ 11 -
      5 * q ^ 9 + q ^ 7, -q ^ 24 + 5 * q ^ 22 - 12 * q ^ 20 + 19 * q ^ 18 - 22 * q ^ 16 +
      19 * q ^ 14 - 12 * q ^ 12 + 5 * q ^ 10 - q ^ 8, q ^ 23 - 5 * q ^ 21 + 12 * q ^ 19 -
      19 * q ^ 17 + 22 * q ^ 15 - 19 * q ^ 13 + 12 * q ^ 11 - 5 * q ^ 9 + q ^ 7, -q ^ 24 +
      5 * q ^ 22 - 11 * q ^ 20 + 15 * q ^ 18 - 14 * q ^ 16 + 9 * q ^ 14 - 4 * q ^ 12 + q ^ 10,
      q ^ 25 - 5 * q ^ 23 + 11 * q ^ 21 - 15 * q ^ 19 + 15 * q ^ 17 - 11 * q ^ 15 + 5 * q ^ 13 -
      q ^ 11, -q ^ 24 + 5 * q ^ 22 - 11 * q ^ 20 + 13 * q ^ 18 - 9 * q ^ 16 + 2 * q ^ 14 +
      5 * q ^ 12 - 7 * q ^ 10 + 4 * q ^ 8 - q ^ 6, q ^ 25 - 5 * q ^ 23 + 9 * q ^ 21 - 7 * q ^ 19 +
      q ^ 17 + 5 * q ^ 15 - 6 * q ^ 13 + 4 * q ^ 11 - q ^ 9, q ^ 19 - 2 * q ^ 17 + 2 * q ^ 15 -
      2 * q ^ 13 + q ^ 11, -q ^ 26 + 5 * q ^ 24 - 9 * q ^ 22 + 8 * q ^ 20 - 5 * q ^ 18 + q ^ 16 +
      q ^ 14 - q ^ 12]

theorem m42C8_1_eq (q : R) : m42s12 q (m42F8_6 q) = m42C8_1 q := by
  funext a
  fin_cases a <;> simp [m42s12, m42l1, m42l2, m42F8_6, m42C8_1] <;> try ring

/-- A column. -/
def m42C8_2 (q : R) : Fin 9 → R :=
  ![q ^ 25 - 5 * q ^ 23 + 12 * q ^ 21 - 19 * q ^ 19 + 22 * q ^ 17 - 19 * q ^ 15 + 12 * q ^ 13 -
      5 * q ^ 11 + q ^ 9, -q ^ 26 + 5 * q ^ 24 - 11 * q ^ 22 + 15 * q ^ 20 - 14 * q ^ 18 +
      9 * q ^ 16 - 4 * q ^ 14 + q ^ 12, q ^ 27 - 5 * q ^ 25 + 11 * q ^ 23 - 15 * q ^ 21 +
      14 * q ^ 19 - 9 * q ^ 17 + 4 * q ^ 15 - q ^ 13, -q ^ 26 + 5 * q ^ 24 - 11 * q ^ 22 +
      15 * q ^ 20 - 14 * q ^ 18 + 9 * q ^ 16 - 4 * q ^ 14 + q ^ 12, q ^ 27 - 5 * q ^ 25 +
      9 * q ^ 23 - 8 * q ^ 21 + 3 * q ^ 19 + 3 * q ^ 17 - 4 * q ^ 15 + 3 * q ^ 13 - q ^ 11,
      -q ^ 28 + 4 * q ^ 26 - 4 * q ^ 24 - 3 * q ^ 22 + 12 * q ^ 20 - 18 * q ^ 18 + 15 * q ^ 16 -
      8 * q ^ 14 + 2 * q ^ 12, q ^ 27 - 5 * q ^ 25 + 9 * q ^ 23 - 7 * q ^ 21 + q ^ 19 +
      5 * q ^ 17 - 6 * q ^ 15 + 4 * q ^ 13 - q ^ 11, q ^ 29 - 5 * q ^ 27 + 9 * q ^ 25 -
      9 * q ^ 23 + 7 * q ^ 21 - 3 * q ^ 19 + q ^ 17, -q ^ 28 + 5 * q ^ 26 - 9 * q ^ 24 +
      9 * q ^ 22 - 8 * q ^ 20 + 7 * q ^ 18 - 7 * q ^ 16 + 5 * q ^ 14 - 3 * q ^ 12 + q ^ 10]

theorem m42C8_2_eq (q : R) : m42s23 q (m42C8_1 q) = m42C8_2 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C8_1, m42C8_2] <;> try ring

/-- A column. -/
def m42C8_3 (q : R) : Fin 9 → R :=
  ![q ^ 27 - 6 * q ^ 25 + 16 * q ^ 23 - 27 * q ^ 21 + 33 * q ^ 19 - 31 * q ^ 17 + 23 * q ^ 15 -
      13 * q ^ 13 + 5 * q ^ 11 - q ^ 9, -q ^ 28 + 5 * q ^ 26 - 11 * q ^ 24 + 15 * q ^ 22 -
      14 * q ^ 20 + 9 * q ^ 18 - 4 * q ^ 16 + q ^ 14, -q ^ 31 + 7 * q ^ 29 - 21 * q ^ 27 +
      37 * q ^ 25 - 44 * q ^ 23 + 37 * q ^ 21 - 22 * q ^ 19 + 9 * q ^ 17 - 2 * q ^ 15, -q ^ 28 +
      5 * q ^ 26 - 11 * q ^ 24 + 15 * q ^ 22 - 14 * q ^ 20 + 9 * q ^ 18 - 4 * q ^ 16 + q ^ 14,
      q ^ 29 - 5 * q ^ 27 + 9 * q ^ 25 - 8 * q ^ 23 + 3 * q ^ 21 + 3 * q ^ 19 - 4 * q ^ 17 +
      3 * q ^ 15 - q ^ 13, q ^ 32 - 6 * q ^ 30 + 12 * q ^ 28 - 5 * q ^ 26 - 20 * q ^ 24 +
      50 * q ^ 22 - 65 * q ^ 20 + 57 * q ^ 18 - 37 * q ^ 16 + 17 * q ^ 14 - 5 * q ^ 12 + q ^ 10,
      q ^ 29 - 5 * q ^ 27 + 9 * q ^ 25 - 7 * q ^ 23 + 6 * q ^ 19 - 7 * q ^ 17 + 5 * q ^ 15 -
      2 * q ^ 13, -q ^ 33 + 6 * q ^ 31 - 14 * q ^ 29 + 18 * q ^ 27 - 16 * q ^ 25 + 11 * q ^ 23 -
      8 * q ^ 21 + 7 * q ^ 19 - 5 * q ^ 17 + 3 * q ^ 15 - q ^ 13, -q ^ 30 + 5 * q ^ 28 -
      9 * q ^ 26 + 9 * q ^ 24 - 8 * q ^ 22 + 7 * q ^ 20 - 7 * q ^ 18 + 5 * q ^ 16 - 3 * q ^ 14 +
      q ^ 12]

theorem m42C8_3_eq (q : R) : m42s13 q (m42C8_2 q) = m42C8_3 q := by
  funext a
  fin_cases a <;> simp [m42s13, m42l1, m42l3, m42C8_2, m42C8_3] <;> try ring

/-- A column. -/
def m42C8_4 (q : R) : Fin 9 → R :=
  ![q ^ 29 - 6 * q ^ 27 + 16 * q ^ 25 - 27 * q ^ 23 + 33 * q ^ 21 - 31 * q ^ 19 + 23 * q ^ 17 -
      13 * q ^ 15 + 5 * q ^ 13 - q ^ 11, -q ^ 34 + 7 * q ^ 32 - 23 * q ^ 30 + 47 * q ^ 28 -
      65 * q ^ 26 + 62 * q ^ 24 - 38 * q ^ 22 + 8 * q ^ 20 + 12 * q ^ 18 - 17 * q ^ 16 +
      12 * q ^ 14 - 5 * q ^ 12 + q ^ 10, q ^ 35 - 7 * q ^ 33 + 23 * q ^ 31 - 47 * q ^ 29 +
      66 * q ^ 27 - 67 * q ^ 25 + 50 * q ^ 23 - 27 * q ^ 21 + 10 * q ^ 19 - 2 * q ^ 17, -q ^ 30 +
      5 * q ^ 28 - 11 * q ^ 26 + 15 * q ^ 24 - 14 * q ^ 22 + 9 * q ^ 20 - 4 * q ^ 18 + q ^ 16,
      q ^ 35 - 6 * q ^ 33 + 14 * q ^ 31 - 15 * q ^ 29 - 3 * q ^ 27 + 42 * q ^ 25 - 81 * q ^ 23 +
      96 * q ^ 21 - 82 * q ^ 19 + 52 * q ^ 17 - 24 * q ^ 15 + 7 * q ^ 13 - q ^ 11, -q ^ 36 +
      6 * q ^ 34 - 14 * q ^ 32 + 14 * q ^ 30 + 8 * q ^ 28 - 51 * q ^ 26 + 89 * q ^ 24 -
      99 * q ^ 22 + 79 * q ^ 20 - 48 * q ^ 18 + 21 * q ^ 16 - 6 * q ^ 14 + q ^ 12, q ^ 31 -
      5 * q ^ 29 + 9 * q ^ 27 - 7 * q ^ 25 + 6 * q ^ 21 - 7 * q ^ 19 + 5 * q ^ 17 - 2 * q ^ 15,
      q ^ 37 - 6 * q ^ 35 + 15 * q ^ 33 - 23 * q ^ 31 + 25 * q ^ 29 - 20 * q ^ 27 + 16 * q ^ 25 -
      14 * q ^ 23 + 12 * q ^ 21 - 8 * q ^ 19 + 4 * q ^ 17 - q ^ 15, -q ^ 36 + 6 * q ^ 34 -
      15 * q ^ 32 + 23 * q ^ 30 - 25 * q ^ 28 + 20 * q ^ 26 - 18 * q ^ 24 + 22 * q ^ 22 -
      25 * q ^ 20 + 22 * q ^ 18 - 14 * q ^ 16 + 6 * q ^ 14 - q ^ 12]

theorem m42C8_4_eq (q : R) : m42s23 q (m42C8_3 q) = m42C8_4 q := by
  funext a
  fin_cases a <;> simp [m42s23, m42l2, m42l3, m42C8_3, m42C8_4] <;> try ring

theorem m42C8_tr (q : R) : m42s23 q (m42C8_4 q) 8 =
    q ^ 40 - 7 * q ^ 38 + 22 * q ^ 36 - 44 * q ^ 34 + 62 * q ^ 32 - 63 * q ^ 30 + 52 * q ^ 28 -
      45 * q ^ 26 + 52 * q ^ 24 - 61 * q ^ 22 + 58 * q ^ 20 - 42 * q ^ 18 + 22 * q ^ 16 -
      7 * q ^ 14 + q ^ 12 := by
  simp [m42s23, m42l2, m42l3, m42C8_4]
  try ring

/-! ## 4. The closed forms -/

variable {q qi} in
theorem m42trB (hq : q * qi = 1) :
    LinearMap.trace R _ (m42rep hq (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 *
      wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3))) =
      4 * q ^ 28 - 12 * q ^ 26 + 22 * q ^ 24 - 23 * q ^ 22 + 14 * q ^ 20 - 2 * q ^ 18 -
      5 * q ^ 16 + 3 * q ^ 14 - q ^ 12 := by
  have h : m42rep hq (wB (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) *
      m42rep hq (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3) =
      m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3) := by
    simp only [wB, vT, yT, map_mul, map_pow, map_sub, map_smul, map_one, mul_assoc,
      m42S01, m42S34, m42S13, m42S23, m42S12]
    rfl
  have h0 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 0 0 =
      -q ^ 28 + 4 * q ^ 26 - 8 * q ^ 24 + 9 * q ^ 22 - 5 * q ^ 20 - 2 * q ^ 18 + 6 * q ^ 16 -
      7 * q ^ 14 + 4 * q ^ 12 - q ^ 10 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F0_1_eq, m42F0_2_eq, m42F0_3_eq, m42F0_4_eq, m42F0_5_eq, m42F0_6_eq, m42B0_1_eq,
      m42B0_2_eq, m42B0_3_eq, m42B0_tr]
  have h1 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 1 1 =
      q ^ 28 - 4 * q ^ 26 + 9 * q ^ 24 - 12 * q ^ 22 + 12 * q ^ 20 - 7 * q ^ 18 + q ^ 16 +
      4 * q ^ 14 - 4 * q ^ 12 + q ^ 10 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F1_1_eq, m42F1_2_eq, m42F1_3_eq, m42F1_4_eq, m42F1_5_eq, m42F1_6_eq, m42B1_1_eq,
      m42B1_2_eq, m42B1_3_eq, m42B1_tr]
  have h2 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 2 2 =
      q ^ 34 - 5 * q ^ 32 + 14 * q ^ 30 - 26 * q ^ 28 + 36 * q ^ 26 - 38 * q ^ 24 + 29 * q ^ 22 -
      12 * q ^ 20 - 4 * q ^ 18 + 11 * q ^ 16 - 10 * q ^ 14 + 5 * q ^ 12 - q ^ 10 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F2_1_eq, m42F2_2_eq, m42F2_3_eq, m42F2_4_eq, m42F2_5_eq, m42F2_6_eq, m42B2_1_eq,
      m42B2_2_eq, m42B2_3_eq, m42B2_tr]
  have h3 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 3 3 =
      -q ^ 30 + 4 * q ^ 28 - 8 * q ^ 26 + 12 * q ^ 24 - 14 * q ^ 22 + 13 * q ^ 20 - 8 * q ^ 18 +
      4 * q ^ 16 - q ^ 14 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F3_1_eq, m42F3_2_eq, m42F3_3_eq, m42F3_4_eq, m42F3_5_eq, m42F3_6_eq, m42B3_1_eq,
      m42B3_2_eq, m42B3_3_eq, m42B3_tr]
  have h4 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 4 4 =
      -q ^ 30 + 6 * q ^ 28 - 17 * q ^ 26 + 29 * q ^ 24 - 32 * q ^ 22 + 18 * q ^ 20 + q ^ 18 -
      10 * q ^ 16 + 6 * q ^ 14 - q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F4_1_eq, m42F4_2_eq, m42F4_3_eq, m42F4_4_eq, m42F4_5_eq, m42F4_6_eq, m42B4_1_eq,
      m42B4_2_eq, m42B4_3_eq, m42B4_tr]
  have h5 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 5 5 =
      -2 * q ^ 34 + 12 * q ^ 32 - 34 * q ^ 30 + 62 * q ^ 28 - 82 * q ^ 26 + 81 * q ^ 24 -
      55 * q ^ 22 + 18 * q ^ 20 + 9 * q ^ 18 - 18 * q ^ 16 + 14 * q ^ 14 - 6 * q ^ 12 + q ^ 10 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F5_1_eq, m42F5_2_eq, m42F5_3_eq, m42F5_4_eq, m42F5_5_eq, m42F5_6_eq, m42B5_1_eq,
      m42B5_2_eq, m42B5_3_eq, m42B5_tr]
  have h6 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 6 6 =
      -q ^ 32 + 6 * q ^ 30 - 15 * q ^ 28 + 23 * q ^ 26 - 26 * q ^ 24 + 22 * q ^ 22 - 14 * q ^ 20 +
      6 * q ^ 18 - 2 * q ^ 16 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F6_1_eq, m42F6_2_eq, m42F6_3_eq, m42F6_4_eq, m42F6_5_eq, m42F6_6_eq, m42B6_1_eq,
      m42B6_2_eq, m42B6_3_eq, m42B6_tr]
  have h7 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 7 7 =
      q ^ 34 - 7 * q ^ 32 + 22 * q ^ 30 - 42 * q ^ 28 + 57 * q ^ 26 - 56 * q ^ 24 + 38 * q ^ 22 -
      15 * q ^ 20 - q ^ 18 + 6 * q ^ 16 - 4 * q ^ 14 + q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F7_1_eq, m42F7_2_eq, m42F7_3_eq, m42F7_4_eq, m42F7_5_eq, m42F7_6_eq, m42B7_1_eq,
      m42B7_2_eq, m42B7_3_eq, m42B7_tr]
  have h8 : ent (m42S13 hq * m42S23 hq * m42S13 hq * m42S23 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 8 8 =
      q ^ 32 - 6 * q ^ 30 + 15 * q ^ 28 - 21 * q ^ 26 + 19 * q ^ 24 - 8 * q ^ 22 - q ^ 20 +
      4 * q ^ 18 - 3 * q ^ 16 + q ^ 14 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S13_eq,
      m42S23_eq, m42S34_eq,
      m42F8_1_eq, m42F8_2_eq, m42F8_3_eq, m42F8_4_eq, m42F8_5_eq, m42F8_6_eq, m42B8_1_eq,
      m42B8_2_eq, m42B8_3_eq, m42B8_tr]
  rw [map_mul, LinearMap.trace_mul_comm, h, trace_eq_sum]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  change ent _ 0 0 + (ent _ 1 1 + (ent _ 2 2 + (ent _ 3 3 + (ent _ 4 4 + (ent _ 5 5 + (ent _ 6 6 +
    (ent _ 7 7 + (ent _ 8 8 + 0)))))))) = _
  rw [h0, h1, h2, h3, h4, h5, h6, h7, h8]
  ring

variable {q qi} in
/-- The `(4,2)` character, `B10`. -/
theorem closed_b42 (hq : q * qi = 1) :
    q ^ 8 * char42 hq (free6 q qi * b10 q qi 5 (by omega)) = nb42 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m42rep hq).toLinearMap) (six_b10 hq)
  rw [map_smul, map_smul] at h
  change _ • char42 hq _ = _ • LinearMap.trace R _ (m42rep hq _) at h
  rw [m42trB, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 16 8 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [nb42]; ring

variable {q qi} in
theorem m42trC (hq : q * qi = 1) :
    LinearMap.trace R _ (m42rep hq (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3 *
      wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3))) =
      q ^ 40 - 8 * q ^ 38 + 30 * q ^ 36 - 70 * q ^ 34 + 105 * q ^ 32 - 81 * q ^ 30 - 44 * q ^ 28 +
      255 * q ^ 26 - 450 * q ^ 24 + 517 * q ^ 22 - 424 * q ^ 20 + 239 * q ^ 18 - 73 * q ^ 16 -
      16 * q ^ 14 + 34 * q ^ 12 - 21 * q ^ 10 + 7 * q ^ 8 - q ^ 6 := by
  have h : m42rep hq (wC (q ^ 2) (T q qi 5 1) (T q qi 5 2) (T q qi 5 3)) *
      m42rep hq (vT q qi 5 (by omega) ^ 3 * yT q qi ^ 3) =
      m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3) := by
    simp only [wC, vT, yT, map_mul, map_pow, map_sub, map_smul, map_one, mul_assoc,
      m42S01, m42S34, m42S13, m42S23, m42S12]
    rfl
  have h0 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 0 0 =
      q ^ 28 - 5 * q ^ 26 + 13 * q ^ 24 - 21 * q ^ 22 + 24 * q ^ 20 - 20 * q ^ 18 + 12 * q ^ 16 -
      5 * q ^ 14 + q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F0_1_eq, m42F0_2_eq, m42F0_3_eq, m42F0_4_eq, m42F0_5_eq, m42F0_6_eq, m42C0_1_eq,
      m42C0_2_eq, m42C0_3_eq, m42C0_4_eq, m42C0_tr]
  have h1 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 1 1 =
      q ^ 34 - 7 * q ^ 32 + 26 * q ^ 30 - 64 * q ^ 28 + 117 * q ^ 26 - 161 * q ^ 24 +
      169 * q ^ 22 - 127 * q ^ 20 + 51 * q ^ 18 + 22 * q ^ 16 - 57 * q ^ 14 + 51 * q ^ 12 -
      27 * q ^ 10 + 8 * q ^ 8 - q ^ 6 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F1_1_eq, m42F1_2_eq, m42F1_3_eq, m42F1_4_eq, m42F1_5_eq, m42F1_6_eq, m42C1_1_eq,
      m42C1_2_eq, m42C1_3_eq, m42C1_4_eq, m42C1_tr]
  have h2 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 2 2 =
      -q ^ 38 + 7 * q ^ 36 - 25 * q ^ 34 + 61 * q ^ 32 - 113 * q ^ 30 + 167 * q ^ 28 -
      201 * q ^ 26 + 196 * q ^ 24 - 151 * q ^ 22 + 84 * q ^ 20 - 24 * q ^ 18 - 12 * q ^ 16 +
      21 * q ^ 14 - 15 * q ^ 12 + 6 * q ^ 10 - q ^ 8 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F2_1_eq, m42F2_2_eq, m42F2_3_eq, m42F2_4_eq, m42F2_5_eq, m42F2_6_eq, m42C2_1_eq,
      m42C2_2_eq, m42C2_3_eq, m42C2_4_eq, m42C2_tr]
  have h3 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 3 3 =
      -q ^ 32 + 4 * q ^ 30 - 8 * q ^ 28 + 12 * q ^ 26 - 14 * q ^ 24 + 13 * q ^ 22 - 8 * q ^ 20 +
      4 * q ^ 18 - q ^ 16 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F3_1_eq, m42F3_2_eq, m42F3_3_eq, m42F3_4_eq, m42F3_5_eq, m42F3_6_eq, m42C3_1_eq,
      m42C3_2_eq, m42C3_3_eq, m42C3_4_eq, m42C3_tr]
  have h4 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 4 4 =
      -q ^ 38 + 7 * q ^ 36 - 22 * q ^ 34 + 39 * q ^ 32 - 30 * q ^ 30 - 39 * q ^ 28 + 166 * q ^ 26 -
      291 * q ^ 24 + 330 * q ^ 22 - 263 * q ^ 20 + 147 * q ^ 18 - 55 * q ^ 16 + 12 * q ^ 14 -
      q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F4_1_eq, m42F4_2_eq, m42F4_3_eq, m42F4_4_eq, m42F4_5_eq, m42F4_6_eq, m42C4_1_eq,
      m42C4_2_eq, m42C4_3_eq, m42C4_4_eq, m42C4_tr]
  have h5 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 5 5 =
      q ^ 40 - 6 * q ^ 38 + 16 * q ^ 36 - 25 * q ^ 34 + 19 * q ^ 32 + 17 * q ^ 30 - 81 * q ^ 28 +
      151 * q ^ 26 - 194 * q ^ 24 + 190 * q ^ 22 - 147 * q ^ 20 + 89 * q ^ 18 - 41 * q ^ 16 +
      13 * q ^ 14 - 2 * q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F5_1_eq, m42F5_2_eq, m42F5_3_eq, m42F5_4_eq, m42F5_5_eq, m42F5_6_eq, m42C5_1_eq,
      m42C5_2_eq, m42C5_3_eq, m42C5_4_eq, m42C5_tr]
  have h6 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 6 6 =
      q ^ 34 - 4 * q ^ 32 + 6 * q ^ 30 - 5 * q ^ 28 + 2 * q ^ 26 + 2 * q ^ 24 - 3 * q ^ 22 +
      2 * q ^ 20 - q ^ 18 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F6_1_eq, m42F6_2_eq, m42F6_3_eq, m42F6_4_eq, m42F6_5_eq, m42F6_6_eq, m42C6_1_eq,
      m42C6_2_eq, m42C6_3_eq, m42C6_4_eq, m42C6_tr]
  have h7 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 7 7 =
      -q ^ 40 + 7 * q ^ 38 - 22 * q ^ 36 + 44 * q ^ 34 - 64 * q ^ 32 + 72 * q ^ 30 - 67 * q ^ 28 +
      58 * q ^ 26 - 53 * q ^ 24 + 51 * q ^ 22 - 47 * q ^ 20 + 35 * q ^ 18 - 20 * q ^ 16 +
      7 * q ^ 14 - q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F7_1_eq, m42F7_2_eq, m42F7_3_eq, m42F7_4_eq, m42F7_5_eq, m42F7_6_eq, m42C7_1_eq,
      m42C7_2_eq, m42C7_3_eq, m42C7_4_eq, m42C7_tr]
  have h8 : ent (m42S23 hq * m42S23 hq * m42S13 hq * m42S23 hq * m42S12 hq * (m42S01 hq ^ 3 * m42S34 hq ^ 3)) 8 8 =
      q ^ 40 - 7 * q ^ 38 + 22 * q ^ 36 - 44 * q ^ 34 + 62 * q ^ 32 - 63 * q ^ 30 + 52 * q ^ 28 -
      45 * q ^ 26 + 52 * q ^ 24 - 61 * q ^ 22 + 58 * q ^ 20 - 42 * q ^ 18 + 22 * q ^ 16 -
      7 * q ^ 14 + q ^ 12 := by
    simp only [ent, pow_succ, pow_zero, one_mul, Module.End.mul_apply, m42S01_eq, m42S12_eq,
      m42S13_eq, m42S23_eq, m42S34_eq,
      m42F8_1_eq, m42F8_2_eq, m42F8_3_eq, m42F8_4_eq, m42F8_5_eq, m42F8_6_eq, m42C8_1_eq,
      m42C8_2_eq, m42C8_3_eq, m42C8_4_eq, m42C8_tr]
  rw [map_mul, LinearMap.trace_mul_comm, h, trace_eq_sum]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  change ent _ 0 0 + (ent _ 1 1 + (ent _ 2 2 + (ent _ 3 3 + (ent _ 4 4 + (ent _ 5 5 + (ent _ 6 6 +
    (ent _ 7 7 + (ent _ 8 8 + 0)))))))) = _
  rw [h0, h1, h2, h3, h4, h5, h6, h7, h8]
  ring

variable {q qi} in
/-- The `(4,2)` character, reverse word. -/
theorem closed_c42 (hq : q * qi = 1) :
    q ^ 16 * char42 hq (free6 q qi * b10rev q qi 5 (by omega)) = nc42 (q ^ 2) := by
  have h := congrArg (LinearMap.trace R _ ∘ₗ (m42rep hq).toLinearMap) (six_b10rev hq)
  rw [map_smul, map_smul] at h
  change _ • char42 hq _ = _ • LinearMap.trace R _ (m42rep hq _) at h
  rw [m42trC, smul_eq_mul, smul_eq_mul] at h
  refine unscale hq 8 16 ?_
  calc _ = _ := by ring
    _ = _ := h
    _ = _ := by rw [nc42]; ring

end QOU.Nuclear.BondWordB10Characters
