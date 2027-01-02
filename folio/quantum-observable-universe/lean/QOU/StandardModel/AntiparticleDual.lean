import QOU.StandardModel.AntiparticleCPImageMass

/-!
# QOU.StandardModel.AntiparticleDual: the antiparticle as the dual process

Owner card 2026-12-29 14:54Z: the antiparticle of a word is its **dual process** (axiom W0 of
`def:quantum-observable-universe`), the same picture turned by half a turn: the letters in the
opposite order, the strands counted from the other side, every crossing with its sign, and every
strand weight replaced by its dual. The mirror word is its picture, read at `q⁻¹`.

On three strands, over any commutative ring `R` with `q * qi = 1`:

* `trace_reverse`: the weighted trace of the reversed word is that of the word.
* `trace_dual`: the dual process has the weighted trace of the particle, at the same `q`.
* `massDual_eq`: **the antiparticle has its particle's mass**, for every word.
* `massDual_eq_mirror_at_inverse`: the CP image (mirror word, dual weights) read at `q⁻¹` has that
  same mass, so the mirror word read at `q⁻¹` is a picture of the antiparticle. This is proved, not
  chosen.

The general statement, in any braided category with a time, is `CategoryTheory.DualTrace.loop_dualMap`.
No numerical value of `q` and no measured value enters.

Ref: [leitner2026] `def:antiparticle`, `def:antiparticle-mass-readout`, `def:mass-identity`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.AntiparticleDual

open Finset QOU.StandardModel.AntiparticleDualWeightTrace QOU.StandardModel.AntiparticleCPImageMass

variable {R : Type*} [CommRing R] (q qi : R)

/-- The transpose of an operator on `V^{⊗3}`. -/
def tp (A : M8 (R := R)) : M8 (R := R) := kop fun i j => ent A j i

theorem tp_apply (A : M8 (R := R)) (i j : Fin 8) : ent (tp A) i j = ent A j i := ent_kop _ i j

theorem tp_mul (A B : M8 (R := R)) : tp (A * B) = tp B * tp A := by
  refine ext_ent fun i j => ?_
  rw [tp_apply, ent_mul, ent_mul]
  exact Finset.sum_congr rfl fun k _ => by rw [tp_apply, tp_apply, mul_comm]

theorem tp_one : tp (1 : M8 (R := R)) = 1 := by
  refine ext_ent fun i j => ?_
  simp [tp_apply, ent_one, eq_comm]

theorem trace_tp (A : M8 (R := R)) : trace (tp A) = trace A := by
  rw [trace_eq_sum_ent, trace_eq_sum_ent]
  simp only [tp_apply]

theorem tp_gen (s : Fin 2 × Bool) : tp (gen q qi s) = gen q qi s := by
  refine ext_ent fun i j => ?_
  rw [tp_apply]
  obtain ⟨k, b⟩ := s
  fin_cases k <;> cases b <;> fin_cases i <;> fin_cases j <;>
    simp [gen, g0, g1, g0inv, g1inv, ent_kop]

theorem tp_Kp : tp (Kp q qi) = Kp q qi := by
  refine ext_ent fun i j => ?_
  rw [tp_apply]; fin_cases i <;> fin_cases j <;> simp [Kp, ent_kop]

theorem rho_append (v w : Word) : rho q qi (v ++ w) = rho q qi v * rho q qi w := by
  induction v with
  | nil => simp [rho]
  | cons s v ih => simp only [List.cons_append, rho, ih, mul_assoc]

theorem tp_rho (w : Word) : tp (rho q qi w) = rho q qi w.reverse := by
  induction w with
  | nil => simp [rho, tp_one]
  | cons s w ih => rw [rho, tp_mul, ih, tp_gen, List.reverse_cons, rho_append]; simp [rho]

/-- The reversed word has the weighted trace of the word. -/
theorem trace_reverse (w : Word) :
    trace (Kp q qi * rho q qi w.reverse) = trace (Kp q qi * rho q qi w) := by
  have e : tp (Kp q qi * rho q qi w) = rho q qi w.reverse * Kp q qi := by
    rw [tp_mul, tp_Kp, tp_rho]
  rw [trace_mul_comm, ← e, trace_tp]

/-- The word of the **dual process**: the picture turned by half a turn. The letters come in the
opposite order and `σ₀ ↔ σ₁`; every crossing keeps its sign. -/
def dualW (w : Word) : Word := flipW w.reverse

theorem dualW_dualW (w : Word) : dualW (dualW w) = w := by
  simp [dualW, flipW, List.map_reverse, Function.comp_def]

/-- **The dual process has the particle's weighted trace**, at the same `q`. -/
theorem trace_dual (h : q * qi = 1) (w : Word) :
    trace (Km q qi * rho q qi (dualW w)) = trace (Kp q qi * rho q qi w) := by
  rw [trace_dual_weight q qi h, dualW, trace_flip q qi h _ (delta_K q qi h), trace_reverse]

theorem npos_dualW (w : Word) : npos (dualW w) = npos w := by
  simp [npos, dualW, flipW, List.filter_map, List.filter_reverse, Function.comp_def]

theorem nneg_dualW (w : Word) : nneg (dualW w) = nneg w := by
  simp [nneg, dualW, flipW, List.filter_map, List.filter_reverse, Function.comp_def]

/-- The mass of the antiparticle: the dual word, its own framing correction, the dual weights. -/
noncomputable def massDual (w : Word) : R :=
  qi ^ (2 * npos (dualW w)) * q ^ (2 * nneg (dualW w)) * trace (Km q qi * rho q qi (dualW w))

/-- **The antiparticle has its particle's mass**, at the same `q`, for every three-strand word. -/
theorem massDual_eq (h : q * qi = 1) (w : Word) : massDual q qi w = mass q qi w := by
  rw [massDual, mass, trace_dual q qi h, npos_dualW, nneg_dualW]

/-- **The mirror word is a picture of the antiparticle**: the CP image read at `q⁻¹` has the
antiparticle's mass at `q`. -/
theorem massDual_eq_mirror_at_inverse (h : q * qi = 1) (w : Word) :
    massDual q qi w = massCP qi q w := by
  rw [massDual_eq q qi h, massCP_eq_bar qi q (by rw [mul_comm]; exact h)]

/-- The electron word is its own dual word up to the braid relation: `σ₀σ₁σ₀ ↦ σ₁σ₀σ₁`. -/
theorem dualW_electron : dualW electron = [(1, true), (0, true), (1, true)] := by decide

end QOU.StandardModel.AntiparticleDual
