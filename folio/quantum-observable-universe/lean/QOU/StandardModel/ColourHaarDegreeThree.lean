import HeckeTemperleyLieb.Sl3ThreeBoxWeights

set_option autoImplicit false

/-!
# The link integral of `O_q(SL₃)` up to degree three, from the paper's Hecke algebra (S6)

`QuantumHaarGluing` (S6 branch `claude/confinement-trace-surface-s6-2026-12-25`) names the link
integral that gluing coloured surfaces needs. This file builds its degree-three piece from objects
already in the library: the three-strand `q`-antisymmetriser `Alt₃` and the `sl₃` Jimbo–Markov
trace `jTrace` (`HeckeTemperleyLieb.Sl3ThreeBoxWeights`). It also checks that the hypothesis is
consistent with that trace.

## Results

* `alt3_sq`: `Alt₃ · Alt₃ = Q · Alt₃` with `Q = Σ_w qi^{2ℓ(w)}`. Ring-first, from the library's
  `alt3_mul_σ`.
* `Q_eq`: `Q = qi³ · [2] · [3]`. So `Q` is a unit exactly when `[2]` and `[3]` are units.
* `haarProj = Q⁻¹ · Alt₃` is an idempotent on which every generator acts by `−qi`
  (`haarProj_idem`, `haarProj_mul_σ`). On `V^{⊗3}` it is the projection onto the invariant line
  `Λ³_q V ≅ 𝟙`. This is the Haar integral on degree-three matrix coefficients.
* **Consistency check (`raw_trace_inconsistent`).** The trivial channel arises from the empty
  diagram (weight `1`) and from the column `(1,1,1)` (weight `τ(haarProj) = q⁶`). A quantum
  dimension that depends only on the channel, as `QuantumHaarGluing.qdim` does, would force
  `q⁶ = 1`. So **with the library's trace normalisation (colour weights `1, q², q⁴`) the hypothesis
  has no instance for generic `q`.**
* **Repair (`balanced_trace_haarProj`).** Rescale the trace on `n` strands by `qi^{2n}` (colour
  weights `q⁻², 1, q²`, the balanced or pivotal normalisation). Then `τ'(haarProj) = 1`, matching
  the empty diagram. The rescaling is a normalisation of the trace and changes no block ratio.

No division except by the unit `Q`; no matrices; no field.
-/

namespace QOU.StandardModel.ColourHaarDegreeThree

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower
  HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.Sl3ThreeBoxWeights

variable {R : Type*} [CommRing R] {q qi : R}

/-- The Hecke normalisation of the antisymmetriser, `Q = Σ_w qi^{2ℓ(w)}`. -/
def Qn (qi : R) : R := 1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6

/-- `Q = qi³ · [2] · [3]`, with `[2] = q + qi` and `[3] = q² + 1 + qi²`. -/
theorem Q_eq (hqi : q * qi = 1) : Qn qi = qi ^ 3 * (q + qi) * (q ^ 2 + 1 + qi ^ 2) := by
  unfold Qn
  linear_combination (-((q * qi) ^ 2 + q * qi + 1 + qi ^ 2 + qi ^ 2 * (q * qi + 1) + qi ^ 4)) * hqi

include q in
/-- **`Alt₃` is a quasi-idempotent:** `Alt₃ · Alt₃ = Q · Alt₃`. -/
theorem alt3_sq (hqi : q * qi = 1) : alt3 R q qi * alt3 R q qi = Qn qi • alt3 R q qi := by
  obtain ⟨ha, hb⟩ := alt3_mul_σ (R := R) hqi
  have hab : alt3 R q qi * (ga R q qi * gb R q qi) = qi ^ 2 • alt3 R q qi := by
    rw [← mul_assoc, ha, smul_mul_assoc, hb, smul_smul]; congr 1; ring
  have hba : alt3 R q qi * (gb R q qi * ga R q qi) = qi ^ 2 • alt3 R q qi := by
    rw [← mul_assoc, hb, smul_mul_assoc, ha, smul_smul]; congr 1; ring
  have haba : alt3 R q qi * (ga R q qi * gb R q qi * ga R q qi) = (-qi ^ 3) • alt3 R q qi := by
    rw [← mul_assoc, hab, smul_mul_assoc, ha, smul_smul]; congr 1; ring
  conv_lhs => rw [show alt3 R q qi * alt3 R q qi = alt3 R q qi * (1 - qi • ga R q qi -
    qi • gb R q qi + qi ^ 2 • (ga R q qi * gb R q qi) + qi ^ 2 • (gb R q qi * ga R q qi) -
    qi ^ 3 • (ga R q qi * gb R q qi * ga R q qi)) from rfl]
  simp only [mul_add, mul_sub, mul_one, mul_smul_comm, ha, hb, hab, hba, haba, smul_smul, Qn]
  module

variable (hqi : q * qi = 1) (hQ : IsUnit (Qn qi))

/-- **The degree-three Haar projection:** `haarProj = Q⁻¹ · Alt₃`. -/
noncomputable def haarProj (q : R) : Hecke R q qi 2 := (hQ.unit⁻¹ : Rˣ) • alt3 R q qi

include hqi in
theorem haarProj_idem : haarProj hQ q * haarProj hQ q = haarProj hQ q := by
  have hinv : ((hQ.unit⁻¹ : Rˣ) : R) * Qn qi = 1 := hQ.val_inv_mul
  simp only [haarProj, Units.smul_def]
  rw [smul_mul_smul_comm, alt3_sq hqi, smul_smul]
  congr 1
  linear_combination ((hQ.unit⁻¹ : Rˣ) : R) * hinv

include hqi in
/-- Every generator acts on `haarProj` by `−qi`: on `V^{⊗3}` its image is the invariant line. -/
theorem haarProj_mul_σ :
    haarProj hQ q * ga R q qi = (-qi) • haarProj hQ q ∧
      haarProj hQ q * gb R q qi = (-qi) • haarProj hQ q := by
  obtain ⟨ha, hb⟩ := alt3_mul_σ (R := R) hqi
  unfold haarProj
  refine ⟨?_, ?_⟩
  · rw [smul_mul_assoc, ha, smul_comm]
  · rw [smul_mul_assoc, hb, smul_comm]

include hqi in
/-- The raw (library-normalised) trace of the Haar projection is `q⁶`. -/
theorem jTrace_haarProj : jTrace R hqi 2 3 (haarProj hQ q) = q ^ 6 := by
  unfold haarProj
  rw [Units.smul_def, jTrace_smul, jTrace_alt3 hqi]
  rw [show (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6 : R) = Qn qi from rfl, ← mul_assoc,
    hQ.val_inv_mul, one_mul]

include hqi in
/-- **Consistency check.** If the trivial channel's quantum dimension is `1` (the empty diagram)
and also equals the raw trace of the degree-three Haar projection (the column `(1,1,1)`), then
`q⁶ = 1`. So a channel-indexed `qdim` with the library's normalisation has no instance at generic
`q`. -/
theorem raw_trace_inconsistent (qdTriv : R) (h_empty : qdTriv = 1)
    (h_column : qdTriv = jTrace R hqi 2 3 (haarProj hQ q)) : q ^ 6 = 1 := by
  rw [← jTrace_haarProj hqi hQ, ← h_column, h_empty]

include hqi in
/-- **Repair.** With the balanced normalisation `τ' = qi^{2n} τ` on `n` strands, the Haar projection
has trace `1`, matching the empty diagram. -/
theorem balanced_trace_haarProj : qi ^ 6 * jTrace R hqi 2 3 (haarProj hQ q) = 1 := by
  rw [jTrace_haarProj hqi hQ, ← mul_pow, mul_comm, hqi, one_pow]

end QOU.StandardModel.ColourHaarDegreeThree
