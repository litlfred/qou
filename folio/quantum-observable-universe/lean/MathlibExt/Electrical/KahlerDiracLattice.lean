import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases
import MathlibExt.Electrical.KahlerDiracSpin

/-!
# The Kähler–Dirac operator on the cubical lattice, in difference-operator form

A cochain on the cubical complex of `ℤ³` has, at each site, one component per face type
`S ⊆ {0, 1, 2}`: eight components, indexed by `Fin 8` read as a bitmask (as in
`MathlibExt.Electrical.KahlerDiracSpin`). Translation by the unit vector `e_i` is an
operator `s_i`; the translations commute. Write

* `a i = s_i - 1` (forward difference) and
* `b i = 1 - s_i⁻¹` (backward difference).

Then the coboundary and its adjoint are

* `d c (t) = Σ_{i ∈ t} σL i (fl i t) • a i • c (fl i t)`,
* `δ c (t) = Σ_{i ∉ t} -σL i (fl i t) • b i • c (fl i t)`.

The statements below take `a i`, `b i` to be **arbitrary** elements of a commutative ring
`A` acting on a module `M`. Commutativity of `A` is exactly the commutativity of the
lattice translations; nothing else about them is used. The lattice is recovered with
`M` the functions `ℤ³ → R` and `A` the translation-invariant difference operators.

Proved here:
* `dOp_dOp`, `δOp_δOp`: `d ∘ d = 0`, `δ ∘ δ = 0`;
* `dOp_transpose`: `δ` is the transpose of `d` with `a i` replaced by `-a i`. Under the
  `ℓ²` pairing of the lattice the adjoint of `s_i - 1` is `s_i⁻¹ - 1 = -(1 - s_i⁻¹)`, so
  this is `δ = d†`. The summation by parts step is not formalised;
* `kd_sq`: with `D = d + δ`, `D (D c) = -Σᵢ (a i * b i) • c` on every one of the eight
  components. On the lattice `a i * b i = s_i - 2 + s_i⁻¹`, the second difference, so
  `D² = -Δ` (lattice Laplacian);
* `kd_split`: `2 • D c = Σᵢ Gᵢ ((a i + b i) • c) + Σᵢ Lᵢ ((a i - b i) • c)`, where `Lᵢ`
  is left Kähler–Clifford multiplication and `Gᵢ` is `Lᵢ` twisted by the grade sign in
  direction `i`. On the lattice `a + b = s - s⁻¹` (central difference) and
  `a - b = s - 2 + s⁻¹` (second difference): this is the Becher–Joos decomposition of the
  Kähler–Dirac operator into a naive Dirac term and a taste-breaking term one order higher
  in the lattice spacing;
* `Gop_clifford`: the `Gᵢ` satisfy `GᵢGⱼ + GⱼGᵢ = -2δᵢⱼ` (a Clifford algebra with
  `γ² = -1`); `Gop_Rop_comm`: they commute with the right (taste) action.

References: Kähler 1962; Becher–Joos 1982; Rabin 1982. No statement here identifies the
four tastes with anything physical; see
`docs/audits/2026-12-13-metallic-conductance-draft-review.md` §8.
-/

namespace MathlibExt.Electrical.KahlerDirac

open Finset

/-- Grade-twisted left sign: `σL` times `-1` when bit `i` of the source is set. -/
def σG (i : Fin 3) (s : Fin 8) : ℤ := σL i s * (if s.val.testBit i.val then -1 else 1)

theorem σG_clifford (i j : Fin 3) (t : Fin 8) :
    σG i (fl i t) * σG j (fl j (fl i t)) + σG j (fl j t) * σG i (fl i (fl j t)) =
      if i = j then -2 else 0 := by
  revert i j t; decide

/-- Grade-twisted right sign: `σR` times `-1` when bit `i` of the source is set. -/
def σT (i : Fin 3) (s : Fin 8) : ℤ := σR i s * (if s.val.testBit i.val then -1 else 1)

theorem σT_clifford (i j : Fin 3) (t : Fin 8) :
    σT i (fl i t) * σT j (fl j (fl i t)) + σT j (fl j t) * σT i (fl i (fl j t)) =
      if i = j then -2 else 0 := by
  revert i j t; decide

theorem σG_σT_comm (i j : Fin 3) (t : Fin 8) :
    σG i (fl i t) * σT j (fl j (fl i t)) = σT j (fl j t) * σG i (fl i (fl j t)) := by
  revert i j t; decide

section lattice

variable {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M]

/-- The coboundary, in difference-operator form. -/
def dOp (a : Fin 3 → A) (c : Fin 8 → M) : Fin 8 → M := fun t =>
  ∑ i, if t.val.testBit i.val then σL i (fl i t) • a i • c (fl i t) else 0

/-- The codifferential, in difference-operator form. -/
def δOp (b : Fin 3 → A) (c : Fin 8 → M) : Fin 8 → M := fun t =>
  ∑ i, if t.val.testBit i.val then 0 else (-σL i (fl i t)) • b i • c (fl i t)

/-- The Kähler–Dirac operator `D = d + δ`. -/
def kd (a b : Fin 3 → A) (c : Fin 8 → M) : Fin 8 → M := fun t => dOp a c t + δOp b c t

/-- Grade-twisted Clifford multiplication. -/
def Gop (i : Fin 3) (c : Fin 8 → M) : Fin 8 → M := fun t => σG i (fl i t) • c (fl i t)

/-- Left Clifford multiplication, on a module. -/
def LopM (i : Fin 3) (c : Fin 8 → M) : Fin 8 → M := fun t => σL i (fl i t) • c (fl i t)

/-- Grade-twisted right Clifford multiplication (the taste action). -/
def Top (i : Fin 3) (c : Fin 8 → M) : Fin 8 → M := fun t => σT i (fl i t) • c (fl i t)

theorem dOp_dOp (a : Fin 3 → A) (c : Fin 8 → M) : dOp a (dOp a c) = 0 := by
  funext t
  fin_cases t <;>
    simp (config := {decide := true}) [dOp, Fin.sum_univ_three, fl, σL, List.finRange, smul_smul] <;> module

theorem δOp_δOp (b : Fin 3 → A) (c : Fin 8 → M) : δOp b (δOp b c) = 0 := by
  funext t
  fin_cases t <;>
    simp (config := {decide := true}) [δOp, Fin.sum_univ_three, fl, σL, List.finRange, smul_smul] <;> module

set_option maxHeartbeats 2000000 in
theorem kd_sq (a b : Fin 3 → A) (c : Fin 8 → M) (t : Fin 8) :
    kd a b (kd a b c) t = -∑ i, (a i * b i) • c t := by
  fin_cases t <;>
    simp (config := {decide := true}) [kd, dOp, δOp, Fin.sum_univ_three, fl, σL, List.finRange, smul_smul] <;> module

theorem kd_split (a b : Fin 3 → A) (c : Fin 8 → M) (t : Fin 8) :
    (2 : A) • kd a b c t =
      ∑ i, Gop i (fun u => (a i + b i) • c u) t + ∑ i, LopM i (fun u => (a i - b i) • c u) t := by
  fin_cases t <;>
    simp (config := {decide := true}) [kd, dOp, δOp, Gop, LopM, σG, Fin.sum_univ_three, fl, σL, List.finRange, smul_smul]
      <;> module

theorem Gop_clifford (i j : Fin 3) (c : Fin 8 → M) (t : Fin 8) :
    Gop i (Gop j c) t + Gop j (Gop i c) t = (if i = j then -2 else 0 : ℤ) • c (fl j (fl i t)) := by
  have h := σG_clifford i j t
  simp only [Gop, smul_smul]
  rw [fl_comm i j t] at h ⊢
  rw [← add_smul]
  congr 1

/-- Clifford relations for the taste action. -/
theorem Top_clifford (i j : Fin 3) (c : Fin 8 → M) (t : Fin 8) :
    Top i (Top j c) t + Top j (Top i c) t = (if i = j then -2 else 0 : ℤ) • c (fl j (fl i t)) := by
  have h := σT_clifford i j t
  simp only [Top, smul_smul]
  rw [fl_comm i j t] at h ⊢
  rw [← add_smul]
  congr 1

/-- The spin action `G` and the taste action `T` commute. -/
theorem Gop_Top_comm (i j : Fin 3) (c : Fin 8 → M) : Gop i (Top j c) = Top j (Gop i c) := by
  funext t
  have h := σG_σT_comm i j t
  simp only [Gop, Top, smul_smul]
  rw [fl_comm i j t] at h ⊢
  congr 1

end lattice

section transpose

variable {A : Type*} [CommRing A]

/-- `δ` is the transpose of `d` with `a i ↦ -a i`. -/
theorem dOp_transpose (a : Fin 3 → A) (c e : Fin 8 → A) :
    ∑ t, dOp a c t * e t = ∑ t, c t * δOp (fun i => -a i) e t := by
  simp (config := {decide := true}) [dOp, δOp, Fin.sum_univ_eight, Fin.sum_univ_three, fl, σL, List.finRange]
  ring

end transpose

end MathlibExt.Electrical.KahlerDirac
