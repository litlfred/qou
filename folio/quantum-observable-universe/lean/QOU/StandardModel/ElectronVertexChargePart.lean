import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import QOU.StandardModel.LeptonPhotonResponse

set_option autoImplicit false

/-!
# The charge part of an electron vertex

`s`, `t` generate an image of the three-strand Hecke algebra in an algebra `A` over a commutative
ring, `q` is a unit and `τ` is any trace on `A`. `A` can be the Hecke algebra on any number of
strands. The electron is `s * t * s`.

A *charge part* of `X` is an element `Y` that commutes with `s` and `t` and has the same trace as
`X` against the two central elements `symm` and `alt`. Every trace-preserving projection that is
linear over the centre gives one, with values in the centre or in the commutant.

* `charge_forced`: the trace of the electron against `Y` depends only on `X`, not on `Y`.
* `vertex_pauli_zero`: for `X = s * t⁻¹` the rest, the second form factor, is zero, for every trace.
* `outside_vertex`: for a vertex `t * u⁻¹` on a further strand it is `-q / (q² + 1)³` for the Markov
  trace.
-/

namespace QOU.StandardModel.ElectronVertex

open QOU.StandardModel.LeptonPhotonResponse

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- Two generators of the Hecke algebra. -/
structure HeckePair (s t : A) : Prop where
  sq_s : s * s = ((q : R) - p) • s + 1
  sq_t : t * t = ((q : R) - p) • t + 1
  braid : t * s * t = s * t * s

/-- The inverse of a Hecke generator. -/
def inv (s : A) : A := s - ((q : R) - p) • 1

/-- `q³ [3]!` times the idempotent of the shape `(3)`. -/
def symm (s t : A) : A :=
  1 + (q : R) • (s + t) + (q : R) ^ 2 • (s * t + t * s) + (q : R) ^ 3 • (s * t * s)

/-- `q⁻³ [3]!` times the idempotent of the shape `(1,1,1)`. -/
def alt (s t : A) : A := 1 - p • (s + t) + p ^ 2 • (s * t + t * s) - p ^ 3 • (s * t * s)

/-- `[3]! = [2] [3]`. -/
def fac : R := (q + p) * (q ^ 2 + 1 + p ^ 2)

variable {q} {s t : A} (h : HeckePair q s t) (τ : RLinearTrace R A) (hτ : ∀ x y, τ (x * y) = τ (y * x))

include h

theorem inv_mul : inv q s * s = 1 := by
  simp only [inv, sub_mul, h.sq_s, smul_mul_assoc, one_mul]; abel

theorem mul_inv : t * inv q t = 1 := by
  simp only [inv, mul_sub, h.sq_t, mul_smul_comm, mul_one]; abel

include hτ

/-- On elements that commute with `s` and `t`, the traces against `s` and `t` agree. -/
theorem trace_gen {Y : A} (hs : s * Y = Y * s) (ht : t * Y = Y * t) : τ (t * Y) = τ (s * Y) := by
  have h1 : t = s * (t * (s * (inv q t * inv q s))) := by
    have e1 := mul_inv h
    have e2 : s * inv q s = 1 := by
      simp only [inv, mul_sub, h.sq_s, mul_smul_comm, mul_one]; abel
    calc t = t * (s * (t * inv q t) * inv q s) := by rw [e1, mul_one, e2, mul_one]
      _ = (t * s * t) * (inv q t * inv q s) := by simp only [mul_assoc]
      _ = _ := by rw [h.braid]; simp only [mul_assoc]
  have e3 : inv q t * t = 1 := by
    simp only [inv, sub_mul, h.sq_t, smul_mul_assoc, one_mul]; abel
  have h2 : (inv q t * inv q s) * Y * (s * t) = 1 * Y := by
    calc (inv q t * inv q s) * Y * (s * t) = inv q t * (inv q s * (Y * s) * t) := by
          simp only [mul_assoc]
      _ = inv q t * ((inv q s * s) * (Y * t)) := by rw [← hs]; simp only [mul_assoc]
      _ = (inv q t * t) * Y := by rw [inv_mul h, ← ht]; simp only [one_mul, mul_assoc]
      _ = 1 * Y := by rw [e3]
  calc τ (t * Y) = τ ((s * t) * (s * ((inv q t * inv q s) * Y))) := by
        conv_lhs => rw [h1]
        simp only [mul_assoc]
    _ = τ (s * (((inv q t * inv q s) * Y) * (s * t))) := by rw [hτ]; simp only [mul_assoc]
    _ = τ (s * Y) := by rw [h2, one_mul]

omit h in
theorem trace_ts {Y : A} (ht : t * Y = Y * t) : τ (t * s * Y) = τ (s * t * Y) := by
  rw [mul_assoc, hτ, mul_assoc, ← ht, ← mul_assoc]

theorem trace_sts {Y : A} (hs : s * Y = Y * s) (ht : t * Y = Y * t) :
    τ (s * t * s * Y) = ((q : R) - p) * τ (s * t * Y) + τ (s * Y) := by
  have e : τ (s * t * s * Y) = τ (s * s * t * Y) := by
    rw [mul_assoc (s * t), hs, ← mul_assoc, hτ]; simp only [mul_assoc]
  rw [e, h.sq_s, ← trace_gen h τ hτ hs ht]
  simp [add_mul]

/-- **The traces of the electron against its commutant** are fixed by the two central elements. -/
theorem electron_trace {Y : A} (hs : s * Y = Y * s) (ht : t * Y = Y * t) :
    fac q * τ (s * t * s * Y) = τ (symm q s t * Y) - τ (alt q s t * Y) := by
  have e : (q : R) * p = 1 := q.mul_inv
  simp only [symm, alt, add_mul, sub_mul, smul_mul_assoc, map_add, map_sub, RLinearTrace.map_smul,
    trace_gen h τ hτ hs ht, trace_ts τ hτ ht, trace_sts h τ hτ hs ht, fac]
  grind

omit hτ

theorem s_symm : s * symm q s t = (q : R) • symm q s t := by
  have e : (q : R) * p = 1 := q.mul_inv
  have h1 : s * (s * t * s) = ((q : R) - p) • (s * t * s) + t * s := by
    rw [← mul_assoc, ← mul_assoc, h.sq_s]; simp [add_mul]
  have h2 : s * (s * t) = ((q : R) - p) • (s * t) + t := by
    rw [← mul_assoc, h.sq_s]; simp [add_mul]
  simp only [symm, mul_add, mul_one, mul_smul_comm, h1, h2, h.sq_s, ← mul_assoc s t s]
  match_scalars <;> grind

theorem s_alt : s * alt q s t = -p • alt q s t := by
  have e : (q : R) * p = 1 := q.mul_inv
  have h1 : s * (s * t * s) = ((q : R) - p) • (s * t * s) + t * s := by
    rw [← mul_assoc, ← mul_assoc, h.sq_s]; simp [add_mul]
  have h2 : s * (s * t) = ((q : R) - p) • (s * t) + t := by
    rw [← mul_assoc, h.sq_s]; simp [add_mul]
  simp only [alt, mul_add, mul_sub, mul_one, mul_smul_comm, h1, h2, h.sq_s, ← mul_assoc s t s]
  match_scalars <;> grind

theorem symm_s : symm q s t * s = (q : R) • symm q s t := by
  have e : (q : R) * p = 1 := q.mul_inv
  have h1 : s * t * s * s = ((q : R) - p) • (s * t * s) + s * t := by
    rw [mul_assoc (s * t), h.sq_s]; simp [mul_add]
  have h2 : t * s * s = ((q : R) - p) • (t * s) + t := by
    rw [mul_assoc, h.sq_s]; simp [mul_add]
  simp only [symm, add_mul, one_mul, smul_mul_assoc, h1, h2, h.sq_s]
  match_scalars <;> grind

theorem alt_s : alt q s t * s = -p • alt q s t := by
  have e : (q : R) * p = 1 := q.mul_inv
  have h1 : s * t * s * s = ((q : R) - p) • (s * t * s) + s * t := by
    rw [mul_assoc (s * t), h.sq_s]; simp [mul_add]
  have h2 : t * s * s = ((q : R) - p) • (t * s) + t := by
    rw [mul_assoc, h.sq_s]; simp [mul_add]
  simp only [alt, add_mul, sub_mul, one_mul, smul_mul_assoc, h1, h2, h.sq_s]
  match_scalars <;> grind

theorem HeckePair.swap : HeckePair q t s := ⟨h.sq_t, h.sq_s, h.braid.symm⟩

theorem symm_swap : symm q t s = symm q s t := by
  simp only [symm, h.braid, add_comm s t, add_comm (s * t)]

theorem alt_swap : alt q t s = alt q s t := by
  simp only [alt, h.braid, add_comm s t, add_comm (s * t)]

theorem symm_t : symm q s t * t = (q : R) • symm q s t := by
  rw [← symm_swap h, symm_s h.swap]

theorem alt_t : alt q s t * t = -p • alt q s t := by
  rw [← alt_swap h, alt_s h.swap]

omit h

variable (q s t) in
/-- `Y` is a charge part of `X`: it commutes with the algebra of the electron and has the same trace
as `X` against `symm` and `alt`. -/
structure IsChargePart (X Y : A) : Prop where
  comm_s : s * Y = Y * s
  comm_t : t * Y = Y * t
  symm : τ (symm q s t * Y) = τ (symm q s t * X)
  alt : τ (alt q s t * Y) = τ (alt q s t * X)

/-- Trace-preserving projections with values in the commutant of `s` and `t`, linear over the two
central elements, give charge parts. -/
theorem IsChargePart.of_projection (π : A → A) (hs : ∀ X, s * π X = π X * s)
    (ht : ∀ X, t * π X = π X * t)
    (h1 : ∀ X, π (ElectronVertex.symm q s t * X) = ElectronVertex.symm q s t * π X)
    (h2 : ∀ X, π (ElectronVertex.alt q s t * X) = ElectronVertex.alt q s t * π X)
    (h3 : ∀ X, τ (π X) = τ X) (X : A) :
    IsChargePart q s t τ X (π X) :=
  ⟨hs X, ht X, by rw [← h1, h3], by rw [← h2, h3]⟩

include h hτ

/-- **The charge form factor does not depend on the charge part.** -/
theorem charge_forced {X Y : A} (hY : IsChargePart q s t τ X Y) :
    fac q * τ (s * t * s * Y) = τ (symm q s t * X) - τ (alt q s t * X) := by
  rw [electron_trace h τ hτ hY.comm_s hY.comm_t, hY.symm, hY.alt]

omit hτ in
/-- The vertex `s * t⁻¹` has charge part `1`. -/
theorem vertex_chargePart : IsChargePart q s t τ (s * inv q t) 1 := by
  have e : (q : R) * p = 1 := q.mul_inv
  refine ⟨by simp, by simp, ?_, ?_⟩
  · have : symm q s t * (s * inv q t) = symm q s t * 1 := by
      rw [← mul_assoc, symm_s h, inv, smul_mul_assoc, mul_sub, symm_t h, mul_smul_comm, mul_one]
      match_scalars; grind
    rw [this]
  · have : alt q s t * (s * inv q t) = alt q s t * 1 := by
      rw [← mul_assoc, alt_s h, inv, smul_mul_assoc, mul_sub, alt_t h, mul_smul_comm, mul_one]
      match_scalars; grind
    rw [this]

/-- The electron times the vertex is conjugate to the electron. -/
theorem electron_vertex : τ (s * t * s * (s * inv q t)) = τ (s * t * s) := by
  have e1 : s * t * s * s = t * (s * t * s) := by
    rw [← h.braid]; simp only [mul_assoc]
    rw [← mul_assoc s t s, ← h.braid]; simp only [mul_assoc]
  have e3 : inv q t * t = 1 := inv_mul h.swap
  rw [← mul_assoc, e1, mul_assoc, hτ, mul_assoc, e3, mul_one]

/-- **The second form factor of the electron vertex is zero**, for every trace and every charge
part, on any number of strands. -/
theorem vertex_pauli_zero (hf : ∀ x : R, fac q * x = 0 → x = 0) {Y : A}
    (hY : IsChargePart q s t τ (s * inv q t) Y) :
    τ (s * t * s * (s * inv q t)) - τ (s * t * s * Y) = 0 := by
  refine hf _ ?_
  have h1 := charge_forced h τ hτ hY
  have h2 := charge_forced h τ hτ (vertex_chargePart h τ)
  rw [electron_vertex h τ hτ, mul_sub, h1, ← h2, mul_one, sub_self]

omit h in
/-- The same in terms of `vertexAmplitude`, the coefficient of the chiral vertex in the response of
the electron to the photon: it equals the trace against every charge part. -/
theorem vertexAmplitude_eq (hf : ∀ x : R, fac q * x = 0 → x = 0) {s : A} {t : Aˣ}
    (h : HeckePair q s (t : A)) {Y : A} (hY : IsChargePart q s t τ (QOU.Photon.vertex s t) Y) :
    vertexAmplitude τ (s * t * s) s t = τ (s * t * s * Y) := by
  have e : ((t⁻¹ : Aˣ) : A) = inv q (t : A) := by
    rw [← mul_one ((t⁻¹ : Aˣ) : A), ← mul_inv h, ← mul_assoc, Units.inv_mul, one_mul]
  simp only [vertexAmplitude, QOU.Photon.vertex, e] at hY ⊢
  exact sub_eq_zero.1 (vertex_pauli_zero h τ hτ hf hY)

/-- **A vertex that touches a further strand.** For a trace with the Markov property in the third
generator `u` the second form factor is `-q / (q² + 1)³`. -/
theorem outside_vertex (hf : ∀ x : R, fac q * x = 0 → x = 0) {u : A} {z : R}
    (hz : (q + p) * z = (q : R) ^ 2) (h1 : τ 1 = 1) (h2 : τ s = z) (h3 : τ (s * t) = z ^ 2)
    (hu : ∀ x ∈ Algebra.adjoin R {s, t}, τ (x * u) = z * τ x) {Y : A}
    (hY : IsChargePart q s t τ (t * inv q u) Y) :
    ((q : R) ^ 2 + 1) ^ 3 * (τ (s * t * s * (t * inv q u)) - τ (s * t * s * Y)) = -q := by
  have e : (q : R) * p = 1 := q.mul_inv
  have hsA : s ∈ Algebra.adjoin R {s, t} := Algebra.subset_adjoin (by simp)
  have htA : t ∈ Algebra.adjoin R {s, t} := Algebra.subset_adjoin (by simp)
  have hstA := mul_mem hsA htA
  have htsA := mul_mem htA hsA
  have heA := mul_mem hstA hsA
  have hSA : symm q s t ∈ Algebra.adjoin R {s, t} :=
    add_mem (add_mem (add_mem (one_mem _) (Subalgebra.smul_mem _ (add_mem hsA htA) _))
      (Subalgebra.smul_mem _ (add_mem hstA htsA) _)) (Subalgebra.smul_mem _ heA _)
  have hNA : alt q s t ∈ Algebra.adjoin R {s, t} :=
    sub_mem (add_mem (sub_mem (one_mem _) (Subalgebra.smul_mem _ (add_mem hsA htA) _))
      (Subalgebra.smul_mem _ (add_mem hstA htsA) _)) (Subalgebra.smul_mem _ heA _)
  have hv : ∀ x ∈ Algebra.adjoin R {s, t}, τ (x * inv q u) = (z - (q - p)) * τ x := by
    intro x hx
    simp only [inv, mul_sub, mul_smul_comm, mul_one, map_sub, RLinearTrace.map_smul, hu x hx]
    ring
  have c1 := charge_forced h τ hτ hY
  rw [← mul_assoc, ← mul_assoc, hv _ (mul_mem hSA htA), hv _ (mul_mem hNA htA), symm_t h,
    alt_t h] at c1
  have c2 := electron_trace h τ hτ (Y := 1) (by simp) (by simp)
  have t1 : τ t = z := by
    simpa [h2] using trace_gen h τ hτ (Y := 1) (by simp) (by simp)
  have t2 : τ (t * s) = z ^ 2 := by rw [hτ, h3]
  have t3 : τ (s * t * s) = (q - p) * z ^ 2 + z := by
    simpa [h2, h3] using trace_sts h τ hτ (Y := 1) (by simp) (by simp)
  have t4 : τ (s * t * s * t) = (q - p) * τ (s * t * s) + z ^ 2 := by
    rw [mul_assoc s t s, mul_assoc, h.braid, ← mul_assoc, ← mul_assoc, h.sq_s]
    simp [add_mul, t2, mul_assoc]
  have s1 : τ (symm q s t) = 1 + q * (z + z) + q ^ 2 * (z ^ 2 + z ^ 2) +
      q ^ 3 * ((q - p) * z ^ 2 + z) := by simp [symm, h1, h2, h3, t1, t2, t3]; ring
  have s2 : τ (alt q s t) = 1 - p * (z + z) + p ^ 2 * (z ^ 2 + z ^ 2) -
      p ^ 3 * ((q - p) * z ^ 2 + z) := by simp [alt, h1, h2, h3, t1, t2, t3]; ring
  rw [← mul_assoc, hv _ (mul_mem heA htA), t4, t3]
  simp only [RLinearTrace.map_smul, s1, s2] at c1
  refine sub_eq_zero.1 (hf _ ?_)
  have hk : (z - ((q : R) - p)) * (q + p) = p ^ 2 := by linear_combination hz
  have hd : (q : R) ^ 2 + 1 = q * (q + p) := by linear_combination -e
  obtain ⟨P, hP⟩ : ∃ P : R, P = fac q * ((q - p) * ((q - p) * z ^ 2 + z) + z ^ 2) -
      (q * (1 + q * (z + z) + q ^ 2 * (z ^ 2 + z ^ 2) + q ^ 3 * ((q - p) * z ^ 2 + z)) +
      p * (1 - p * (z + z) + p ^ 2 * (z ^ 2 + z ^ 2) - p ^ 3 * ((q - p) * z ^ 2 + z))) := ⟨_, rfl⟩
  have hP' : ((q : R) + p) ^ 2 * P = -fac q := by
    clear * - hz e hP
    rw [hP, fac]; grind
  rw [hd]
  linear_combination (-(q * (q + p)) ^ 3) * c1 - (q * (q + p)) ^ 3 * (z - (q - p)) * hP +
    q ^ 3 * (q + p) ^ 2 * P * hk + q ^ 3 * p ^ 2 * hP' - q * fac q * (1 + q * p) * e

end QOU.StandardModel.ElectronVertex
