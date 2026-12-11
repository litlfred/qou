import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

/-!
# QOU.StandardModel.ColourLeviA2 — the Levi colour object and its gl₃ braiding

Issue #12650; owner card 2026-12-07 07:03Z, *"Keep N34, Reading + Lean class"*. Probes
`computations/probes/colour_w_a2_spider/` and `computations/probes/colour_w_a2_followups/`;
audit `docs/audits/2026-12-07-colour-w-a2-spider.md`.

The colour object of N34 can be realised in the aether as the Levi object `W = V ⊕ det⁻¹`.
It carries Kuperberg's A₂ webs (exact probe), and its pivotal structure restricts to convention
D on `V^⊗n` (exact probe, T1). What it lacks is a Hecke braiding from the aether (T2). This
module states the extra datum as a Conditional class and proves the two algebraic facts behind
the reading.

## Results (over a commutative domain `k`, `q` a unit; sorry-free)

* `jimbo n q` — the Jimbo `gl_n` braiding on `kⁿ ⊗ kⁿ` (eigenvalues `q`, `−q⁻¹`).
* `jimbo_restrict` — the `gl_{n+1}` braiding restricted to the first `n` basis vectors is the
  `gl_n` braiding. For `n = 2`: on the `V ⊗ V` block of `W ⊗ W`, the gl₃ braiding is the
  aether's own gl₂ braiding.
* `scaled_flip_not_hecke` — the aether's braiding between `V` and the line `det⁻¹` is a scaled
  flip with eigenvalues `±y`. If the two `V ⊗ V` eigenvalues `x s` and `−x s⁻³` (`q = s²`) both lie
  in `{y, −y}`, then `s⁴ = 1`, i.e. `q² = 1`. So for `q² ≠ 1` the aether's braiding never makes
  `W` a Hecke strand.

## Conditional (no instance)

* `LeviColourGl3Braiding q R` — the braiding of the colour object on `W ⊗ W` is the gl₃ Jimbo
  braiding. This is the datum that the Levi construction adds to N34; no instance is declared.
-/

namespace QOU.StandardModel.ColourLeviA2

variable {k : Type*} [CommRing k]

/-- The Jimbo `gl_n` braiding on `kⁿ ⊗ kⁿ`, as a matrix indexed by basis pairs `(i, j)`;
column `c` is the image of `e_{c.1} ⊗ e_{c.2}`:
`e_i e_i ↦ q e_i e_i`, `e_i e_j ↦ e_j e_i` (`i < j`),
`e_i e_j ↦ e_j e_i + (q − q⁻¹) e_i e_j` (`i > j`). -/
def jimbo (n : ℕ) (q : kˣ) : Matrix (Fin n × Fin n) (Fin n × Fin n) k :=
  fun r c =>
    if c.1 = c.2 then (if r = c then (q : k) else 0)
    else if c.1 < c.2 then (if r = (c.2, c.1) then 1 else 0)
    else (if r = (c.2, c.1) then 1 else if r = c then (q : k) - ((q⁻¹ : kˣ) : k) else 0)

/-- Restricting the `gl_{n+1}` braiding to the first `n` basis vectors gives the `gl_n`
braiding (the Levi block). -/
theorem jimbo_restrict (n : ℕ) (q : kˣ) (i j a b : Fin n) :
    jimbo (n + 1) q (i.castSucc, j.castSucc) (a.castSucc, b.castSucc) = jimbo n q (i, j) (a, b) := by
  simp only [jimbo, Prod.mk.injEq, Fin.castSucc_inj, Fin.castSucc_lt_castSucc_iff]

/-- The aether's braiding cannot make `W = V ⊕ det⁻¹` a Hecke strand at `q² ≠ 1`:
the two `V ⊗ V` eigenvalues `x s`, `−x s⁻³` (with `q = s²`, `s` a unit) can both lie among the
scaled-flip eigenvalues `±y` only if `s⁴ = 1`. -/
theorem scaled_flip_not_hecke [IsDomain k] (s : kˣ) (x y : k) (hx : x ≠ 0)
    (h : (x * s = y ∧ -(x * ((s⁻¹ : kˣ) : k) ^ 3) = -y) ∨
         (x * s = -y ∧ -(x * ((s⁻¹ : kˣ) : k) ^ 3) = y)) :
    (s : k) ^ 4 = 1 := by
  have key : x * ((s⁻¹ : kˣ) : k) ^ 3 = x * s := by
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1]; linear_combination -h2
    · linear_combination -h2 - h1
  have hinv : ((s⁻¹ : kˣ) : k) * (s : k) = 1 := by simp
  have e : x * (s : k) ^ 4 - x = 0 := by
    have := congrArg (· * (s : k) ^ 3) key
    try simp only at this
    have h3 : x * ((s⁻¹ : kˣ) : k) ^ 3 * (s : k) ^ 3 = x := by
      calc x * ((s⁻¹ : kˣ) : k) ^ 3 * (s : k) ^ 3
          = x * (((s⁻¹ : kˣ) : k) * (s : k)) ^ 3 := by ring
        _ = x := by rw [hinv]; ring
    linear_combination h3 - this
  have : x * ((s : k) ^ 4 - 1) = 0 := by linear_combination e
  rcases mul_eq_zero.mp this with h0 | h0
  · exact absurd h0 hx
  · linear_combination h0

/-- **Conditional hypothesis (no instance).** The braiding `R` of the colour object `W`
(N34) on `W ⊗ W`, read as the Levi object `V ⊕ det⁻¹`, is the gl₃ Jimbo braiding. This is the
datum the Levi construction adds; by `scaled_flip_not_hecke` it is not the aether's own
braiding when `q² ≠ 1`. -/
class LeviColourGl3Braiding (q : kˣ) (R : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) k) : Prop where
  eq_jimbo : R = jimbo 3 q

/-- Under the hypothesis, the colour braiding agrees with the aether's gl₂ braiding on the
`V ⊗ V` block. -/
theorem LeviColourGl3Braiding.restrict_V (q : kˣ) (R : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) k)
    [h : LeviColourGl3Braiding q R] (i j a b : Fin 2) :
    R (i.castSucc, j.castSucc) (a.castSucc, b.castSucc) = jimbo 2 q (i, j) (a, b) := by
  rw [h.eq_jimbo]
  exact jimbo_restrict 2 q i j a b

/-- **Formal Refutation of `LeviColourGl3Braiding` for Symmetric Off-Block Aether Braidings:**
Every scaled-flip braiding between `V` and the line `det⁻¹` has equal `(0, 2)` and `(2, 0)`
diagonal entries (`R (0, 2) (0, 2) = R (2, 0) (2, 0)`, namely `0`), whereas `jimbo 3 q` has
`(0, 2) ↦ 0` and `(2, 0) ↦ q - q⁻¹`. Whenever `q - q⁻¹ ≠ 0` (`q² ≠ 1`), no such braiding can
satisfy `LeviColourGl3Braiding q R`. -/
theorem not_leviColourGl3Braiding_of_symmetric_offBlock
    (q : kˣ) (R : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) k)
    (hflip : R (0, 2) (0, 2) = R (2, 0) (2, 0))
    (hq : (q : k) - ((q⁻¹ : kˣ) : k) ≠ 0) :
    ¬ LeviColourGl3Braiding q R := by
  intro h
  rw [h.eq_jimbo] at hflip
  have h02 : jimbo 3 q (0, 2) (0, 2) = 0 := by
    simp [jimbo]
  have h20 : jimbo 3 q (2, 0) (2, 0) = (q : k) - ((q⁻¹ : kˣ) : k) := by
    simp [jimbo]
  rw [h02, h20] at hflip
  exact hq hflip.symm

end QOU.StandardModel.ColourLeviA2
