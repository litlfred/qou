import QOU.Core.HeckeBlockTLHecke33
import QOU.Core.HeckeBlockTLHecke32
import HeckeTemperleyLieb.OcneanuExpectationHecke
import QOU.Nuclear.BondWordB10Kernels
set_option autoImplicit false
/-!
# The deuteron characters of the bond word `B10`, derived in the Hecke algebra

Bean `qou-prsx`. The audit `docs/audits/2026-11-29-bond-word-options-formalised.md` took the
characters of the deuteron `F · bond`, `F = V(0)³ V(3)³`, `V(i) = σ_i σ_{i+1}⁻¹`, for the bond
word `B10 = V(1) V(2)² V(1) V(2)²` and its reverse, from a script. This file derives five of them
from the Hecke relations, over any commutative ring with `q · qi = 1`:

| Character | Word | Theorem |
|---|---|---|
| `(3,3)` on six strands | `B10` | `trace33_b10` |
| `(3,3)` on six strands | reverse | `trace33_b10rev` |
| `(3,2)` on five strands | `B10` | `trace32_b10` |
| `(3,2)` on five strands | reverse | `trace32_b10rev` |
| `(5)` on five strands | both | `trace5_word`, `rep5_b10`, `rep5_b10rev` |

* The algebra is the Iwahori–Hecke algebra `Hecke R q qi 5 = H₆(q)`, by generators and relations.
* `rep33`, `rep32`, `rep5` are its representations and those of `H₅(q)`. `rep33_seminormal` and
  `rep32_seminormal`: they have the trace of Young's seminormal form, on every element, whenever
  the denominators of that form are units.
* The passage from six strands to five is the conditional expectation `condExp q qi z 4` of
  `HeckeTemperleyLieb.OcneanuExpectationHecke`, at the Markov parameter `z (q² + 1) = q³`.
  `condExp_vtx3_cube` computes `E(V(3)³)`.

Signs and thresholds are in `QOU.Nuclear.BondWordB10Threshold`. Nothing numerical enters.
-/

namespace QOU.Nuclear.BondWordB10Characters
open QOU.KernelOperator QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.Mass QOU.Nuclear.BondWordB10Kernels
variable {R : Type*} [CommRing R]
set_option maxHeartbeats 4000000

/-! ## 1. The numerators, in `t = q²` -/

section Polys
variable (t : R)

/-- Numerator of the `(3,3)` character of `B10`. -/
def p33 : R := 2 * t ^ 7 - 6 * t ^ 6 + 12 * t ^ 5 - 16 * t ^ 4 + 15 * t ^ 3 - 12 * t ^ 2 + 6 * t - 2

/-- Numerator of the `(3,3)` character of the reverse word. -/
def r33 : R :=
  -(t ^ 14 - 7 * t ^ 13 + 27 * t ^ 12 - 72 * t ^ 11 + 141 * t ^ 10 - 221 * t ^ 9 + 283 * t ^ 8 -
    301 * t ^ 7 + 271 * t ^ 6 - 203 * t ^ 5 + 127 * t ^ 4 - 64 * t ^ 3 + 25 * t ^ 2 - 7 * t + 1)

/-- Numerator of the `(3,2)` character of `B10`. -/
def p32 : R :=
  t ^ 10 - 2 * t ^ 9 + 4 * t ^ 8 - 4 * t ^ 7 + t ^ 6 + 6 * t ^ 5 - 15 * t ^ 4 + 15 * t ^ 3 -
    11 * t ^ 2 + 4 * t - 1

/-- Numerator of the `(3,2)` character of the reverse word. -/
def r32 : R :=
  -(2 * t ^ 15 - 12 * t ^ 14 + 36 * t ^ 13 - 74 * t ^ 12 + 102 * t ^ 11 - 93 * t ^ 10 +
    33 * t ^ 9 + 61 * t ^ 8 - 138 * t ^ 7 + 170 * t ^ 6 - 150 * t ^ 5 + 104 * t ^ 4 - 57 * t ^ 3 +
    24 * t ^ 2 - 7 * t + 1)

/-- Numerator of the `(5)` character, the same for both words. -/
def s5 : R := -(t ^ 3 - 3 * t ^ 2 + 2 * t - 2)

end Polys


/-! ## 2. The two representations -/

section Rep
variable (q qi : R)

/-- `σ_i` on `(3,3)`: `q - E_i` on the 0-defect Temperley–Lieb module of six strands. -/
def g33 (i : Fin 5) : Module.End R (Fin 5 → R) :=
  q • 1 - kop (![e0 (q + qi), e1 (q + qi), e2 (q + qi), e3 (q + qi), e4 (q + qi)] i)

/-- `σ_i` on `(3,2)`: the restriction of `(3,3)` to the last four generators, which is the 1-defect
Temperley–Lieb module of five strands (`rep32_seminormal` identifies it). -/
def g32 (i : Fin 4) : Module.End R (Fin 5 → R) := g33 q qi i.succ

variable {q qi} in
/-- `σ = q - e` solves the quadratic Hecke relation when `e² = (q + q⁻¹) e`. -/
theorem quad_of_tl {A : Type*} [Ring A] [Algebra R A] {e : A} (h : e * e = (q + qi) • e) :
    (q • 1 - e) * (q • 1 - e) = (q - qi) • (q • 1 - e) + (q * qi) • (1 : A) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h]
  module

variable {q qi} in
/-- `σ = q - e` solves the braid relation when `e`, `f` solve the Temperley–Lieb relations. -/
theorem braid_of_tl {A : Type*} [Ring A] [Algebra R A] (hq : q * qi = 1) {e f : A}
    (he : e * e = (q + qi) • e) (hf : f * f = (q + qi) • f) (h1 : e * f * e = e)
    (h2 : f * e * f = f) :
    (q • 1 - e) * (q • 1 - f) * (q • 1 - e) = (q • 1 - f) * (q • 1 - e) * (q • 1 - f) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, he, hf, h1, h2]
  have h : q * (q + qi) = q ^ 2 + 1 := by linear_combination hq
  match_scalars <;> first | ring1 | linear_combination hq | linear_combination -hq

theorem comm_of_tl {A : Type*} [Ring A] [Algebra R A] {e f : A} (h : e * f = f * e) :
    (q • 1 - e) * (q • 1 - f) = (q • 1 - f) * (q • 1 - e) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h]
  module

theorem g33_quad (i : Fin 5) : g33 q qi i * g33 q qi i = (q - qi) • g33 q qi i + (q * qi) • 1 := by
  have tl := @quad_of_tl R _ q qi (Module.End R (Fin 5 → R)) _ _
  fin_cases i
  exacts [tl (e0_sq _), tl (e1_sq _), tl (e2_sq _), tl (e3_sq _), tl (e4_sq _)]

variable {q qi}

theorem g33_braid (hq : q * qi = 1) (i : Fin 5) (hi : (i : ℕ) + 1 < 5) :
    g33 q qi i * g33 q qi ⟨(i : ℕ) + 1, hi⟩ * g33 q qi i =
      g33 q qi ⟨(i : ℕ) + 1, hi⟩ * g33 q qi i * g33 q qi ⟨(i : ℕ) + 1, hi⟩ := by
  fin_cases i
  · exact braid_of_tl hq (e0_sq _) (e1_sq _) (e010 _) (e101 _)
  · exact braid_of_tl hq (e1_sq _) (e2_sq _) (e121 _) (e212 _)
  · exact braid_of_tl hq (e2_sq _) (e3_sq _) (e232 _) (e323 _)
  · exact braid_of_tl hq (e3_sq _) (e4_sq _) (e343 _) (e434 _)
  · exact absurd hi (by decide)

theorem g33_comm (i j : Fin 5) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    g33 q qi i * g33 q qi j = g33 q qi j * g33 q qi i := by
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)
  exacts [comm_of_tl q (e20_comm _), comm_of_tl q (e30_comm _), comm_of_tl q (e31_comm _),
    comm_of_tl q (e40_comm _), comm_of_tl q (e41_comm _), comm_of_tl q (e42_comm _)]

/-- The representation `(3,3)` of `H₆(q)`. -/
def rep33 (hq : q * qi = 1) : Hecke R q qi 5 →ₐ[R] Module.End R (Fin 5 → R) :=
  Hecke.lift R q qi 5 (g33 q qi) (g33_quad q qi) (g33_braid hq) g33_comm

/-- The representation `(3,2)` of `H₅(q)`. -/
def rep32 (hq : q * qi = 1) : Hecke R q qi 4 →ₐ[R] Module.End R (Fin 5 → R) :=
  Hecke.lift R q qi 4 (g32 q qi) (fun i => g33_quad q qi i.succ)
    (fun i hi => g33_braid hq i.succ (by rw [Fin.val_succ]; omega))
    (fun i j h => g33_comm i.succ j.succ (by simp only [Fin.val_succ]; omega))

/-- The `(3,3)` character of `H₆(q)`. -/
noncomputable def char33 (hq : q * qi = 1) (x : Hecke R q qi 5) : R := LinearMap.trace R _ (rep33 hq x)

/-- The `(3,2)` character of `H₅(q)`. -/
noncomputable def char32 (hq : q * qi = 1) (x : Hecke R q qi 4) : R := LinearMap.trace R _ (rep32 hq x)

/-- The representation `(5)` of `H₅(q)`: every generator acts as `q`. -/
def rep5 (q qi : R) : Hecke R q qi 4 →ₐ[R] R :=
  Hecke.lift R q qi 4 (fun _ => q) (fun _ => by simp only [smul_eq_mul]; ring) (fun _ _ => rfl)
    (fun _ _ _ => rfl)

@[simp] theorem rep33_σ (hq : q * qi = 1) (i : Fin 5) :
    rep33 hq (Hecke.σ R q qi 5 i) = g33 q qi i := Hecke.lift_σ ..
@[simp] theorem rep32_σ (hq : q * qi = 1) (i : Fin 4) :
    rep32 hq (Hecke.σ R q qi 4 i) = g32 q qi i := Hecke.lift_σ ..
@[simp] theorem rep5_σ (i : Fin 4) : rep5 q qi (Hecke.σ R q qi 4 i) = q := Hecke.lift_σ ..

end Rep

/-! ## 3. They are Young's seminormal representations -/

section Seminormal
variable {q qi : R}

/-- Conjugating a representation by an intertwiner that is invertible up to a unit scalar. -/
theorem exists_conj {A : Type*} [Ring A] [Algebra R A] {n : Type*} [Fintype n] [DecidableEq n]
    (ρ : A →ₐ[R] Module.End R (n → R)) {T S : Module.End R (n → R)} {c : R} (hc : IsUnit c)
    (hTS : T * S = c • 1) (hST : S * T = c • 1) :
    ∃ φ : A →ₐ[R] Module.End R (n → R), (∀ x, φ x * T = T * ρ x) ∧
      ∀ x, LinearMap.trace R _ (φ x) = LinearMap.trace R _ (ρ x) := by
  have e : Ring.inverse c * c = 1 := Ring.inverse_mul_cancel _ hc
  have h1 : T * (Ring.inverse c • S) = 1 := by rw [mul_smul_comm, hTS, smul_smul, e, one_smul]
  have h2 : (Ring.inverse c • S) * T = 1 := by rw [smul_mul_assoc, hST, smul_smul, e, one_smul]
  refine ⟨AlgHom.ofLinearMap ((LinearMap.mulLeft R T ∘ₗ LinearMap.mulRight R
    (Ring.inverse c • S)) ∘ₗ
    ρ.toLinearMap) ?_ ?_, ?_, ?_⟩
  · simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_one, LinearMap.mulRight_apply,
      LinearMap.mulLeft_apply, one_mul]
    exact h1
  · intro x y
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul, LinearMap.mulRight_apply,
      LinearMap.mulLeft_apply]
    calc T * (ρ x * ρ y * (Ring.inverse c • S))
        = T * (ρ x * 1 * (ρ y * (Ring.inverse c • S))) := by rw [mul_one, mul_assoc]
      _ = _ := by rw [← h2]; simp only [mul_assoc]
  · intro x
    change T * (ρ x * (Ring.inverse c • S)) * T = _
    rw [mul_assoc, mul_assoc, h2, mul_one]
  · intro x
    change LinearMap.trace R _ (T * (ρ x * (Ring.inverse c • S))) = _
    rw [LinearMap.trace_mul_comm, mul_assoc, h2, mul_one]

theorem conj_gen {n : Type*} [Fintype n] [DecidableEq n] {T S g y φg : Module.End R (n → R)}
    {c d : R} (hc : IsUnit c) (hd : IsUnit d) (hTS : T * S = c • 1) (hφ : φg * T = T * g)
    (hy : T * (d • g) = y * T) : φg = Ring.inverse d • y := by
  have ec : Ring.inverse c * c = 1 := Ring.inverse_mul_cancel _ hc
  have ed : Ring.inverse d * d = 1 := Ring.inverse_mul_cancel _ hd
  have h : φg * T = (Ring.inverse d • y) * T := by
    rw [hφ, smul_mul_assoc, ← hy, mul_smul_comm, smul_smul, ed, one_smul]
  have a : ∀ X : Module.End R (n → R), Ring.inverse c • (X * T * S) = X := fun X => by
    rw [mul_assoc, hTS, mul_smul_comm, mul_one, smul_smul, ec, one_smul]
  rw [← a φg, h, a]

/-- **`rep33` has the trace of Young's seminormal `(3,3)`** (generators `(dY q)⁻¹ • youngP_k` in the
basis of standard tableaux), on every element of `H₆(q)`. -/
theorem rep33_seminormal (hq : q * qi = 1) (hdY : IsUnit (TLHecke33.dY q))
    (hdT : IsUnit (TLHecke33.dT q)) :
    ∃ φ : Hecke R q qi 5 →ₐ[R] Module.End R (Fin 5 → R),
      (∀ k, φ (Hecke.σ R q qi 5 k) = Ring.inverse (TLHecke33.dY q) •
        ![TLHecke33.youngP_1 q, TLHecke33.youngP_2 q, TLHecke33.youngP_3 q, TLHecke33.youngP_4 q,
          TLHecke33.youngP_5 q] k) ∧
      ∀ x, LinearMap.trace R _ (φ x) = LinearMap.trace R _ (rep33 hq x) := by
  obtain ⟨φ, h1, h2⟩ := exists_conj (rep33 hq) hdT (TLHecke33.tlIso_mul_adj q)
    (TLHecke33.tlIso_adj_mul q)
  refine ⟨φ, fun k => conj_gen hdT hdY (TLHecke33.tlIso_mul_adj q) (h1 _) ?_, h2⟩
  rw [rep33_σ]
  fin_cases k
  exacts [TLHecke33.intertwineP_1 q qi hq, TLHecke33.intertwineP_2 q qi hq,
    TLHecke33.intertwineP_3 q qi hq, TLHecke33.intertwineP_4 q qi hq,
    TLHecke33.intertwineP_5 q qi hq]

/-- **`rep32` has the trace of Young's seminormal `(3,2)`**, on every element of `H₅(q)`. -/
theorem rep32_seminormal (hq : q * qi = 1) (hdY : IsUnit (TLHecke32.dY q))
    (hdT : IsUnit (TLHecke32.dT q)) :
    ∃ φ : Hecke R q qi 4 →ₐ[R] Module.End R (Fin 5 → R),
      (∀ k, φ (Hecke.σ R q qi 4 k) = Ring.inverse (TLHecke32.dY q) •
        ![TLHecke32.youngP_1 q, TLHecke32.youngP_2 q, TLHecke32.youngP_3 q, TLHecke32.youngP_4 q]
          k) ∧
      ∀ x, LinearMap.trace R _ (φ x) = LinearMap.trace R _ (rep32 hq x) := by
  obtain ⟨φ, h1, h2⟩ := exists_conj (rep32 hq) hdT (TLHecke32.tlIso_mul_adj q)
    (TLHecke32.tlIso_adj_mul q)
  refine ⟨φ, fun k => conj_gen hdT hdY (TLHecke32.tlIso_mul_adj q) (h1 _) ?_, h2⟩
  rw [rep32_σ]
  fin_cases k
  exacts [TLHecke32.intertwineP_1 q qi hq, TLHecke32.intertwineP_2 q qi hq,
    TLHecke32.intertwineP_3 q qi hq, TLHecke32.intertwineP_4 q qi hq]

end Seminormal

/-! ## 4. The words in `H₆(q)`, and the expectation onto `H₅(q)` -/

section Words
variable (q qi : R)

/-- The vertex `V(i) = σ_i σ_{i+1}⁻¹`. -/
def vtx (n : ℕ) (i : ℕ) (h : i + 1 < n) : Hecke R q qi n :=
  Hecke.σ R q qi n ⟨i, by omega⟩ * Hecke.σInv R q qi n ⟨i + 1, h⟩

/-- `B10 = V(1) V(2)² V(1) V(2)²`, for any number of strands from four on. -/
def b10 (n : ℕ) (h : 3 < n) : Hecke R q qi n :=
  (vtx q qi n 1 (by omega) * vtx q qi n 2 h ^ 2) ^ 2

/-- The reverse word `V(2)² V(1) V(2)² V(1)`. -/
def b10rev (n : ℕ) (h : 3 < n) : Hecke R q qi n :=
  (vtx q qi n 2 h ^ 2 * vtx q qi n 1 (by omega)) ^ 2

/-- The two free nucleons `F = V(0)³ V(3)³`. -/
def free6 : Hecke R q qi 5 := vtx q qi 5 0 (by omega) ^ 3 * vtx q qi 5 3 (by omega) ^ 3

theorem incl_vtx (n i : ℕ) (h : i + 1 < n) :
    heckeIncl R q qi n (vtx q qi n i h) = vtx q qi (n + 1) i (by omega) := by
  simp only [vtx, Hecke.σInv, map_mul, map_sub, map_smul, map_one, heckeIncl_σ]
  rfl

variable {q qi}

/-- In any algebra with two generators of the Hecke braid relations, `(g s⁻¹)³` with at most one
`s` in each term. -/
theorem vertex_cube {A : Type*} [Ring A] [Algebra R A] (c : R) (g s : A)
    (hg : g * g = c • g + 1) (hs : s * s = c • s + 1) (hb : g * s * g = s * g * s) :
    (g * (s - c • 1)) ^ 3 = (1 - c ^ 4) • 1 + (-c ^ 5 - c ^ 3) • g + c ^ 3 • s +
      (c ^ 4 + c ^ 2) • (g * s) - c ^ 2 • (s * g) := by
  have t1 : g * (g * s) = c • (g * s) + s := by rw [← mul_assoc, hg, add_mul, smul_mul_assoc,
    one_mul]
  have t2 : g * s * (g * s) = c • (g * s * g) + s * g := by
    calc g * s * (g * s) = g * (s * g * s) := by simp only [mul_assoc]
      _ = g * (g * s * g) := by rw [hb]
      _ = g * (g * s) * g := by simp only [mul_assoc]
      _ = _ := by rw [t1, add_mul, smul_mul_assoc]
  have t3 : s * g * (g * s) = c • (g * s * g) + c • s + 1 := by
    calc s * g * (g * s) = s * (g * g) * s := by simp only [mul_assoc]
      _ = c • (s * g * s) + s * s := by
          rw [hg, mul_add, mul_smul_comm, mul_one, add_mul, smul_mul_assoc]
      _ = _ := by rw [hs, ← hb, add_assoc]
  have t4 : s * (g * s) = g * s * g := by rw [← mul_assoc, hb]
  have t5 : s * g * g = c • (s * g) + s := by
    rw [mul_assoc, hg, mul_add, mul_smul_comm, mul_one]
  have hx : g * (s - c • 1) = g * s - c • g := by rw [mul_sub, mul_smul_comm, mul_one]
  have h2 : (g * s - c • g) * (g * s - c • g) =
      (c ^ 2) • (1 : A) + (c ^ 3) • g - c • s - (c ^ 2) • (g * s) + s * g := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, t1, t2, hg]
    module
  rw [pow_succ, sq, hx, h2]
  simp only [sub_mul, mul_sub, add_mul, smul_mul_assoc, mul_smul_comm, t1, t2, t3, t4, t5, hg,
    one_mul]
  module

/-- **`E(V(3)³)`**: the expectation of the second nucleon onto `H₅`. -/
theorem condExp_vtx3_cube (z : R) (hq : q * qi = 1) :
    condExp q qi z 4 (vtx q qi 5 3 (by omega) ^ 3) =
      (1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z) • 1 +
        (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) • Hecke.σ R q qi 4 3 := by
  have e3 : Hecke.σ R q qi 5 ⟨3, by omega⟩ = heckeIncl R q qi 4 (Hecke.σ R q qi 4 3) :=
    (heckeIncl_σ R q qi 4 3).symm
  have h := vertex_cube (q - qi) (Hecke.σ R q qi 5 ⟨3, by omega⟩) (Hecke.σ R q qi 5 (Fin.last 4))
    (Hecke.σ_quadratic_qou R q qi 5 hq _) (Hecke.σ_quadratic_qou R q qi 5 hq _)
    (Hecke.σ_braid R q qi 5 ⟨3, by omega⟩ (by decide))
  have hv : vtx q qi 5 3 (by omega) ^ 3 = _ := h
  have c1 : condExp q qi z 4 1 = 1 := by
    simpa using condExp_incl q qi z 4 1
  have c2 : condExp q qi z 4 (heckeIncl R q qi 4 (Hecke.σ R q qi 4 3)) = Hecke.σ R q qi 4 3 :=
    condExp_incl q qi z 4 _
  have c3 : condExp q qi z 4 (Hecke.σ R q qi 5 (Fin.last 4)) = z • 1 := by
    simpa using condExp_sandwich q qi z 4 1 1
  have c4 : condExp q qi z 4 (heckeIncl R q qi 4 (Hecke.σ R q qi 4 3) *
      Hecke.σ R q qi 5 (Fin.last 4)) = z • Hecke.σ R q qi 4 3 := by
    simpa using condExp_sandwich q qi z 4 (Hecke.σ R q qi 4 3) 1
  have c5 : condExp q qi z 4 (Hecke.σ R q qi 5 (Fin.last 4) *
      heckeIncl R q qi 4 (Hecke.σ R q qi 4 3)) = z • Hecke.σ R q qi 4 3 := by
    simpa using condExp_sandwich q qi z 4 1 (Hecke.σ R q qi 4 3)
  rw [hv, e3]
  simp only [map_add, map_sub, map_smul, c1, c2, c3, c4, c5]
  module

/-- The expectation is a bimodule map, so only `V(3)³` changes. -/
theorem condExp_word (z : R) (hq : q * qi = 1) (B : Hecke R q qi 4) :
    condExp q qi z 4 (free6 q qi * heckeIncl R q qi 4 B) =
      vtx q qi 4 0 (by omega) ^ 3 *
        ((1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z) • 1 +
          (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) • Hecke.σ R q qi 4 3) * B := by
  have h0 : vtx q qi 5 0 (by omega) ^ 3 = heckeIncl R q qi 4 (vtx q qi 4 0 (by omega) ^ 3) := by
    rw [map_pow, incl_vtx]
  rw [condExp_mul_incl, free6, h0, condExp_incl_mul, condExp_vtx3_cube z hq]

theorem incl_b10 : heckeIncl R q qi 4 (b10 q qi 4 (by omega)) = b10 q qi 5 (by omega) := by
  simp only [b10, map_mul, map_pow, incl_vtx]
theorem incl_b10rev : heckeIncl R q qi 4 (b10rev q qi 4 (by omega)) = b10rev q qi 5 (by omega) := by
  simp only [b10rev, map_mul, map_pow, incl_vtx]

end Words

/-! ## 5. The closed forms -/

set_option linter.unreachableTactic false
set_option linter.unusedTactic false

section Closed
variable {q qi : R}

theorem sK0_eq (hq : q * qi = 1) : q • g33 q qi 0 = kop (sK0 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e0, sK0] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem sK1_eq (hq : q * qi = 1) : q • g33 q qi 1 = kop (sK1 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e1, sK1] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem tK1_eq (hq : q * qi = 1) :
    q • (g33 q qi 1 - (q - qi) • 1) = kop (tK1 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e1, tK1] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem sK2_eq (hq : q * qi = 1) : q • g33 q qi 2 = kop (sK2 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e2, sK2] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem tK2_eq (hq : q * qi = 1) :
    q • (g33 q qi 2 - (q - qi) • 1) = kop (tK2 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e2, tK2] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem sK3_eq (hq : q * qi = 1) : q • g33 q qi 3 = kop (sK3 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e3, sK3] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem tK3_eq (hq : q * qi = 1) :
    q • (g33 q qi 3 - (q - qi) • 1) = kop (tK3 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e3, tK3] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem sK4_eq (hq : q * qi = 1) : q • g33 q qi 4 = kop (sK4 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e4, sK4] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem tK4_eq (hq : q * qi = 1) :
    q • (g33 q qi 4 - (q - qi) • 1) = kop (tK4 q) := by
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [g33, ent_sub, ent_smul, ent_one, ent_kop, e4, tK4] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem scale_mul (X Y : Module.End R (Fin 5 → R)) : q ^ 2 • (X * Y) = q • X * q • Y := by
  rw [smul_mul_smul_comm, sq]

theorem rep33_vtx (hq : q * qi = 1) :
    q ^ 2 • rep33 hq (vtx q qi 5 0 (by omega)) = kop (aV0 q) ∧
    q ^ 2 • rep33 hq (vtx q qi 5 1 (by omega)) = kop (aV1 q) ∧
    q ^ 2 • rep33 hq (vtx q qi 5 2 (by omega)) = kop (aV2 q) ∧
    q ^ 2 • rep33 hq (vtx q qi 5 3 (by omega)) = kop (aV3 q) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [vtx, Hecke.σInv, map_mul, map_sub, map_smul, map_one, rep33_σ, scale_mul]
  · exact (congrArg₂ (· * ·) (sK0_eq hq) (tK1_eq hq)).trans (sK0_mul q)
  · exact (congrArg₂ (· * ·) (sK1_eq hq) (tK2_eq hq)).trans (sK1_mul q)
  · exact (congrArg₂ (· * ·) (sK2_eq hq) (tK3_eq hq)).trans (sK2_mul q)
  · exact (congrArg₂ (· * ·) (sK3_eq hq) (tK4_eq hq)).trans (sK3_mul q)

theorem rep32_vtx (hq : q * qi = 1) :
    q ^ 2 • rep32 hq (vtx q qi 4 0 (by omega)) = kop (aV1 q) ∧
    q ^ 2 • rep32 hq (vtx q qi 4 1 (by omega)) = kop (aV2 q) ∧
    q ^ 2 • rep32 hq (vtx q qi 4 2 (by omega)) = kop (aV3 q) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [vtx, Hecke.σInv, map_mul, map_sub, map_smul, map_one, rep32_σ, scale_mul]
  · exact (congrArg₂ (· * ·) (sK1_eq hq) (tK2_eq hq)).trans (sK1_mul q)
  · exact (congrArg₂ (· * ·) (sK2_eq hq) (tK3_eq hq)).trans (sK2_mul q)
  · exact (congrArg₂ (· * ·) (sK3_eq hq) (tK4_eq hq)).trans (sK3_mul q)

/-- Remove the scaling: `q^k x = q^m N` gives `q^n x = N` when `k = m + n`. -/
theorem unscale (hq : q * qi = 1) {x N : R} (m n : ℕ) (h : q ^ (m + n) * x = q ^ m * N) :
    q ^ n * x = N := by
  have hu : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hq, one_pow]
  calc q ^ n * x = (q ^ m * qi ^ m) * (q ^ n * x) := by rw [hu, one_mul]
    _ = qi ^ m * (q ^ (m + n) * x) := by rw [pow_add]; ring
    _ = (q ^ m * qi ^ m) * N := by rw [h]; ring
    _ = N := by rw [hu, one_mul]

/-- **Closed form, `(3,3)` at six strands, for `B10`.** -/
theorem trace33_b10 (hq : q * qi = 1) :
    q ^ 6 * char33 hq (free6 q qi * b10 q qi 5 (by omega)) = p33 (q ^ 2) := by
  unfold char33
  obtain ⟨h0, h1, h2, h3⟩ := rep33_vtx hq
  have hw : q ^ 24 • rep33 hq (free6 q qi * b10 q qi 5 (by omega)) =
      kop (aF q) * kop (aBs q) := by
    rw [← aF_eq, ← aB_sq, ← aB_eq, ← aV2_sq, ← aV0_cu, ← aV0_sq, ← aV3_cu, ← aV3_sq, ← h0, ← h1,
      ← h2, ← h3]
    simp only [free6, b10, map_mul, smul_mul_smul_comm, pow_two, pow_three, mul_assoc]
    congr 1
    ring
  refine unscale hq 18 6 ?_
  rw [← smul_eq_mul (q ^ (18 + 6)), ← map_smul, hw, atrB, p33]
  ring

/-- **Closed form, `(3,3)` at six strands, for the reverse word.** -/
theorem trace33_b10rev (hq : q * qi = 1) :
    q ^ 14 * char33 hq (free6 q qi * b10rev q qi 5 (by omega)) =
      r33 (q ^ 2) := by
  unfold char33
  obtain ⟨h0, h1, h2, h3⟩ := rep33_vtx hq
  have hw : q ^ 24 • rep33 hq (free6 q qi * b10rev q qi 5 (by omega)) =
      kop (aF q) * kop (aCs q) := by
    rw [← aF_eq, ← aC_sq, ← aC_eq, ← aV2_sq, ← aV0_cu, ← aV0_sq, ← aV3_cu, ← aV3_sq, ← h0, ← h1,
      ← h2, ← h3]
    simp only [free6, b10rev, map_mul, smul_mul_smul_comm, pow_two, pow_three, mul_assoc]
    congr 1
    ring
  refine unscale hq 10 14 ?_
  rw [← smul_eq_mul (q ^ (10 + 14)), ← map_smul, hw, atrC, r33]
  ring

/-- `(q² + 1) q⁶ E(V(3)³)` on `(3,2)`, at the Markov parameter `z` with `z (q² + 1) = q³`. -/
theorem rep32_exp (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    ((q ^ 2 + 1) * q ^ 6) • rep32 hq ((1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z) • 1 +
      (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) • Hecke.σ R q qi 4 3) = kop (bK q) := by
  have hc : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
  have hA : (q ^ 2 + 1) * q ^ 6 * (1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z) =
      q ^ 2 * (2 * q ^ 6 - 2 * q ^ 4 + 3 * q ^ 2 - 1) := by
    calc _ = (q ^ 2 + 1) * q ^ 2 * (q ^ 4 - (q * (q - qi)) ^ 4) +
          q ^ 3 * (q * (q - qi)) ^ 3 * (z * (q ^ 2 + 1)) := by ring
      _ = _ := by rw [hc, hz]; ring
  have hB : (q ^ 2 + 1) * q ^ 5 * (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) =
      -(q ^ 2 - 1) ^ 3 * (q ^ 4 + 1) := by
    calc _ = -(q ^ 2 + 1) * ((q * (q - qi)) ^ 5 + q ^ 2 * (q * (q - qi)) ^ 3) +
          q * (q * (q - qi)) ^ 4 * (z * (q ^ 2 + 1)) := by ring
      _ = _ := by rw [hc, hz]; ring
  have hs : q • rep32 hq (Hecke.σ R q qi 4 3) = kop (sK4 q) := by rw [rep32_σ]; exact sK4_eq hq
  simp only [map_add, map_smul, map_one]
  rw [smul_add, smul_smul, smul_smul, hA,
    show (q ^ 2 + 1) * q ^ 6 * (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) =
      (-(q ^ 2 - 1) ^ 3 * (q ^ 4 + 1)) * q by rw [← hB]; ring, mul_smul _ q, hs]
  refine ext_ent fun a b => ?_
  rw [ent_add, ent_smul, ent_smul, ent_one, ent_kop, ent_kop]
  fin_cases a <;> fin_cases b <;>
    simp [sK4, bK] <;> ring

/-- The scaled word on `(3,2)`. -/
theorem rep32_word (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3)
    (B : Hecke R q qi 4) {M : Module.End R (Fin 5 → R)} (hB : q ^ 12 • rep32 hq B = M) :
    ((q ^ 2 + 1) * q ^ 24) • rep32 hq (condExp q qi z 4 (free6 q qi * heckeIncl R q qi 4 B)) =
      kop (bF q) * M := by
  have h0 := (rep32_vtx hq).1
  rw [condExp_word z hq, ← bF_eq, ← bV0_cu, ← bV0_sq, ← h0, ← rep32_exp hq hz, ← hB]
  simp only [map_mul, smul_mul_smul_comm, pow_three, mul_assoc]
  congr 1
  ring

/-- **Closed form, `(3,2)` at five strands, for `B10`.** -/
theorem trace32_b10 (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 8 * ((q ^ 2 + 1) * char32 hq
      (condExp q qi z 4 (free6 q qi * b10 q qi 5 (by omega)))) = p32 (q ^ 2) := by
  unfold char32
  obtain ⟨-, h1, h2⟩ := rep32_vtx hq
  have hB : q ^ 12 • rep32 hq (b10 q qi 4 (by omega)) = kop (bBs q) := by
    rw [← bB_sq, ← bB_eq, ← aV3_sq, ← h1, ← h2]
    simp only [b10, map_mul, smul_mul_smul_comm, pow_two, mul_assoc]
    congr 1
    ring
  have hw := rep32_word hq hz _ hB
  rw [incl_b10] at hw
  refine unscale hq 16 8 ?_
  rw [show ∀ x : R, q ^ (16 + 8) * ((q ^ 2 + 1) * x) = ((q ^ 2 + 1) * q ^ 24) • x from
    fun x => by rw [smul_eq_mul]; ring, ← map_smul, hw, btrB, p32]
  ring

/-- **Closed form, `(3,2)` at five strands, for the reverse word.** -/
theorem trace32_b10rev (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * ((q ^ 2 + 1) * char32 hq
      (condExp q qi z 4 (free6 q qi * b10rev q qi 5 (by omega)))) = r32 (q ^ 2) := by
  unfold char32
  obtain ⟨-, h1, h2⟩ := rep32_vtx hq
  have hB : q ^ 12 • rep32 hq (b10rev q qi 4 (by omega)) = kop (bCs q) := by
    rw [← bC_sq, ← bC_eq, ← aV3_sq, ← h1, ← h2]
    simp only [b10rev, map_mul, smul_mul_smul_comm, pow_two, mul_assoc]
    congr 1
    ring
  have hw := rep32_word hq hz _ hB
  rw [incl_b10rev] at hw
  refine unscale hq 8 16 ?_
  rw [show ∀ x : R, q ^ (8 + 16) * ((q ^ 2 + 1) * x) = ((q ^ 2 + 1) * q ^ 24) • x from
    fun x => by rw [smul_eq_mul]; ring, ← map_smul, hw, btrC, r32]
  ring

/-- **Closed form, `(5)` at five strands**: the same for `B10`, its reverse and every bond word `B`
that acts as `1` there. -/
theorem trace5_word (hq : q * qi = 1) {z : R} (hz : z * (q ^ 2 + 1) = q ^ 3) (B : Hecke R q qi 4)
    (hB : rep5 q qi B = 1) :
    (q ^ 2 + 1) * rep5 q qi (condExp q qi z 4 (free6 q qi * heckeIncl R q qi 4 B)) =
      s5 (q ^ 2) := by
  have hv : rep5 q qi (vtx q qi 4 0 (by omega)) = 1 := by
    simp only [vtx, Hecke.σInv, map_mul, map_sub, map_smul, map_one, rep5_σ, smul_eq_mul]
    linear_combination hq
  have hc : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
  rw [condExp_word z hq, map_mul, map_mul, map_pow, hv, hB]
  simp only [map_add, map_smul, map_one, rep5_σ, smul_eq_mul, mul_one, one_pow, one_mul]
  have h := unscale hq (x := (q ^ 2 + 1) * (1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z +
    (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) * q)) (N := s5 (q ^ 2)) 4 0 (by
    calc _ = (q ^ 2 + 1) * (q ^ 4 - (q * (q - qi)) ^ 4 - (q * (q - qi)) ^ 5
              - q ^ 2 * (q * (q - qi)) ^ 3)
            + (q * (q * (q - qi)) ^ 3 + q * (q * (q - qi)) ^ 4) * (z * (q ^ 2 + 1)) := by ring
      _ = _ := by rw [hc, hz, s5]; ring)
  simpa using h

theorem rep5_vtx (hq : q * qi = 1) (i : ℕ) (h : i + 1 < 4) : rep5 q qi (vtx q qi 4 i h) = 1 := by
  simp only [vtx, Hecke.σInv, map_mul, map_sub, map_smul, map_one, rep5_σ, smul_eq_mul]
  linear_combination hq

theorem rep5_b10 (hq : q * qi = 1) : rep5 q qi (b10 q qi 4 (by omega)) = 1 := by
  simp [b10, rep5_vtx hq]
theorem rep5_b10rev (hq : q * qi = 1) : rep5 q qi (b10rev q qi 4 (by omega)) = 1 := by
  simp [b10rev, rep5_vtx hq]

end Closed

end QOU.Nuclear.BondWordB10Characters
