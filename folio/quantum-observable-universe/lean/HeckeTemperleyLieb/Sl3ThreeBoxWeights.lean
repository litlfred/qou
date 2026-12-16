import HeckeTemperleyLieb.Sl3JimboTower

/-!
# Three-box block weights of the `𝔰𝔩₃` Jimbo–Markov trace

On three strands (`H₃(q) = Hecke R q qi 2`, generators `a = σ₀`, `b = σ₁`) the
`q`-symmetriser `Sym₃ = Σ_w q^{ℓ(w)} T_w` and the `q`-antisymmetriser
`Alt₃ = Σ_w (−qi)^{ℓ(w)} T_w` have Jimbo–Markov traces (rank 3, colour weights `1, q², q⁴`)

* `τ(Sym₃) = P · h₃(1, q², q⁴)` with `P = Σ_w q^{2ℓ(w)} = 1 + 2q² + 2q⁴ + q⁶`,
* `τ(Alt₃) = Q · e₃(1, q², q⁴)` with `Q = Σ_w qi^{2ℓ(w)}` and `e₃(1,q²,q⁴) = q⁶`,

and the remainder `PQ·1 − Q·Sym₃ − P·Alt₃` has trace `2PQ · s_{(2,1)}(1, q², q⁴)`, with
`s_{(2,1)}(1,q²,q⁴) = q²(1+q²)²(1+q⁴)`. These are the principal Schur specialisations of the
three-box diagrams, each weighted by its Hecke normalisation. The blocks are identified in the
algebra, not only through the trace: \`sym3_mul_σ\` (each generator acts on \`Sym₃\` by \`q\`) and
\`alt3_mul_σ\` (by \`−qi\`), from the right factorisations \`sym3_factor_a/b\`, \`alt3_factor_a/b\`. Ring-first, no division, no matrix:
every trace is computed from the Markov axioms `jTrace_one`, `jTrace_embed`,
`jTrace_markov_pos`, `jTrace_symm` and the quadratic relation.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace HeckeTemperleyLieb.Sl3ThreeBoxWeights

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  QOU.MassTheory.BridgeASl3Tower HeckeTemperleyLieb.Sl3JimboTower

variable {R : Type*} [CommRing R] {q qi : R}

variable (R q qi) in
/-- The first generator `σ₀` of `H₃`. -/
noncomputable abbrev ga : Hecke R q qi 2 := Hecke.σ R q qi 2 0

variable (R q qi) in
/-- The last generator `σ₁` of `H₃`. -/
noncomputable abbrev gb : Hecke R q qi 2 := Hecke.σ R q qi 2 (Fin.last 1)

variable (R q qi) in
/-- The three-strand `q`-symmetriser `Σ_w q^{ℓ(w)} T_w`. -/
noncomputable def sym3 : Hecke R q qi 2 :=
  1 + q • ga R q qi + q • gb R q qi + q ^ 2 • (ga R q qi * gb R q qi) +
    q ^ 2 • (gb R q qi * ga R q qi) + q ^ 3 • (ga R q qi * gb R q qi * ga R q qi)

variable (R q qi) in
/-- The three-strand `q`-antisymmetriser `Σ_w (−qi)^{ℓ(w)} T_w`. -/
noncomputable def alt3 : Hecke R q qi 2 :=
  1 - qi • ga R q qi - qi • gb R q qi + qi ^ 2 • (ga R q qi * gb R q qi) +
    qi ^ 2 • (gb R q qi * ga R q qi) - qi ^ 3 • (ga R q qi * gb R q qi * ga R q qi)

section Absorb

variable (R q qi) in
theorem braid3 : ga R q qi * gb R q qi * ga R q qi = gb R q qi * ga R q qi * gb R q qi :=
  Hecke.σ_braid R q qi 2 0 (by norm_num)

variable (R q qi) in
/-- \`Sym₃\` factors through \`1 + q σ₁\` on the right. -/
theorem sym3_factor_b :
    sym3 R q qi = (1 + q • ga R q qi + q ^ 2 • (gb R q qi * ga R q qi)) * (1 + q • gb R q qi) := by
  have h := braid3 R q qi
  simp only [sym3, mul_add, add_mul, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [h]; module

variable (R q qi) in
/-- \`Sym₃\` factors through \`1 + q σ₀\` on the right. -/
theorem sym3_factor_a :
    sym3 R q qi = (1 + q • gb R q qi + q ^ 2 • (ga R q qi * gb R q qi)) * (1 + q • ga R q qi) := by
  simp only [sym3, mul_add, add_mul, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_smul]
  module

variable (R q qi) in
/-- \`Alt₃\` factors through \`1 − qi σ₁\` on the right. -/
theorem alt3_factor_b :
    alt3 R q qi = (1 - qi • ga R q qi + qi ^ 2 • (gb R q qi * ga R q qi)) * (1 - qi • gb R q qi) := by
  have h := braid3 R q qi
  simp only [alt3, mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one, smul_mul_assoc,
    mul_smul_comm, smul_smul]
  rw [h]; module

variable (R q qi) in
/-- \`Alt₃\` factors through \`1 − qi σ₀\` on the right. -/
theorem alt3_factor_a :
    alt3 R q qi = (1 - qi • gb R q qi + qi ^ 2 • (ga R q qi * gb R q qi)) * (1 - qi • ga R q qi) := by
  simp only [alt3, mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one, smul_mul_assoc,
    mul_smul_comm, smul_smul]
  module

variable (hqi : q * qi = 1)

include hqi in
theorem plus_absorb (i : Fin 2) :
    (1 + q • Hecke.σ R q qi 2 i) * Hecke.σ R q qi 2 i = q • (1 + q • Hecke.σ R q qi 2 i) := by
  have hq := Hecke.σ_quadratic_qou R q qi 2 hqi i
  rw [add_mul, one_mul, smul_mul_assoc, hq, smul_add, smul_smul, mul_sub, hqi]
  module

include hqi in
theorem minus_absorb (i : Fin 2) :
    (1 - qi • Hecke.σ R q qi 2 i) * Hecke.σ R q qi 2 i = (-qi) • (1 - qi • Hecke.σ R q qi 2 i) := by
  have hq := Hecke.σ_quadratic_qou R q qi 2 hqi i
  rw [sub_mul, one_mul, smul_mul_assoc, hq, smul_add, smul_smul, mul_sub, mul_comm qi q, hqi]
  module

include hqi in
/-- **\`Sym₃\` is the \`S³\` (trivial) block:** each generator acts on it by \`q\`. -/
theorem sym3_mul_σ :
    sym3 R q qi * ga R q qi = q • sym3 R q qi ∧ sym3 R q qi * gb R q qi = q • sym3 R q qi := by
  constructor
  · rw [sym3_factor_a, mul_assoc, plus_absorb hqi, mul_smul_comm]
  · rw [sym3_factor_b, mul_assoc, plus_absorb hqi, mul_smul_comm]

include hqi in
/-- **\`Alt₃\` is the \`Λ³\` (sign) block:** each generator acts on it by \`−qi\`. -/
theorem alt3_mul_σ :
    alt3 R q qi * ga R q qi = (-qi) • alt3 R q qi ∧
      alt3 R q qi * gb R q qi = (-qi) • alt3 R q qi := by
  constructor
  · rw [alt3_factor_a, mul_assoc, minus_absorb hqi, mul_smul_comm]
  · rw [alt3_factor_b, mul_assoc, minus_absorb hqi, mul_smul_comm]

end Absorb

variable (hqi : q * qi = 1)

/-- The six Jimbo–Markov traces on `H₃` at rank 3, `D = 1 + q² + q⁴`. -/
theorem jTrace_three_words :
    let D := 1 + q ^ 2 + q ^ 4
    jTrace R hqi 2 3 1 = D ^ 3 ∧
    jTrace R hqi 2 3 (ga R q qi) = q ^ 5 * D ^ 2 ∧
    jTrace R hqi 2 3 (gb R q qi) = q ^ 5 * D ^ 2 ∧
    jTrace R hqi 2 3 (ga R q qi * gb R q qi) = q ^ 10 * D ∧
    jTrace R hqi 2 3 (gb R q qi * ga R q qi) = q ^ 10 * D ∧
    jTrace R hqi 2 3 (ga R q qi * gb R q qi * ga R q qi) =
      q ^ 5 * ((q - qi) * (q ^ 5 * D) + D ^ 2) := by
  intro D
  have hD : qDimPoly q 3 = D := qDimPoly_three q
  -- level one (two strands)
  have t1one : jTrace R hqi 1 3 1 = D ^ 2 := by rw [jTrace_one, hD]
  have t1σ : jTrace R hqi 1 3 (Hecke.σ R q qi 1 0) = q ^ 5 * D := by
    have h := jTrace_markov_pos (d := 3) hqi (by norm_num) (1 : Hecke R q qi 0)
    rw [map_one, one_mul, jTrace_one, pow_one, hD] at h
    exact h
  have t1σσ : jTrace R hqi 1 3 (Hecke.σ R q qi 1 0 * Hecke.σ R q qi 1 0) =
      (q - qi) * (q ^ 5 * D) + D ^ 2 := by
    rw [Hecke.σ_quadratic_qou R q qi 1 hqi 0, jTrace_add, jTrace_smul, t1σ, t1one]
  have ea : ga R q qi = heckeEmbed R q qi 1 (Hecke.σ R q qi 1 0) := by
    rw [heckeEmbed_σ]; rfl
  have mk : ∀ x : Hecke R q qi 1, jTrace R hqi 2 3 (heckeEmbed R q qi 1 x * gb R q qi) =
      q ^ 5 * jTrace R hqi 1 3 x := fun x => by
    have h := jTrace_markov_pos (d := 3) hqi (by norm_num) x
    norm_num at h
    exact h
  have tA : jTrace R hqi 2 3 (ga R q qi) = q ^ 5 * D ^ 2 := by
    rw [ea, jTrace_embed, hD, t1σ]; ring
  have tB : jTrace R hqi 2 3 (gb R q qi) = q ^ 5 * D ^ 2 := by
    have h := mk 1
    rw [map_one, one_mul, t1one] at h
    exact h
  have tAB : jTrace R hqi 2 3 (ga R q qi * gb R q qi) = q ^ 10 * D := by
    rw [ea, mk, t1σ]; ring
  refine ⟨by rw [jTrace_one, hD], tA, tB, tAB, ?_, ?_⟩
  · rw [jTrace_symm, tAB]
  · rw [jTrace_symm, ← mul_assoc, ea, ← map_mul, mk, t1σσ]

/-- **`S³` block:** `τ(Sym₃) = (1 + 2q² + 2q⁴ + q⁶) · h₃(1, q², q⁴)`. -/
theorem jTrace_sym3 :
    jTrace R hqi 2 3 (sym3 R q qi) = (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) *
      (1 + q ^ 2 + 2 * q ^ 4 + 2 * q ^ 6 + 2 * q ^ 8 + q ^ 10 + q ^ 12) := by
  obtain ⟨h1, hA, hB, hAB, hBA, hABA⟩ := jTrace_three_words hqi
  simp only [sym3, jTrace_add, jTrace_smul, h1, hA, hB, hAB, hBA, hABA]
  linear_combination (-q^16 - q^14 - q^12) * hqi

/-- **`Λ³` block:** `τ(Alt₃) = (1 + 2qi² + 2qi⁴ + qi⁶) · e₃(1, q², q⁴)`, `e₃ = q⁶`. -/
theorem jTrace_alt3 :
    jTrace R hqi 2 3 (alt3 R q qi) = (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6) * q ^ 6 := by
  obtain ⟨h1, hA, hB, hAB, hBA, hABA⟩ := jTrace_three_words hqi
  simp only [alt3, jTrace_add, jTrace_sub, jTrace_smul, h1, hA, hB, hAB, hBA, hABA]
  linear_combination (-q^14*qi^2 + q^13*qi^3 + q^13*qi - q^12*qi^2 - q^12 + q^11*qi^3 + q^11*qi - 2*q^10*qi^2 - 3*q^10 + q^9*qi^3 - 2*q^8*qi^2 - 6*q^8 - 2*q^7*qi - 2*q^6*qi^2 - 6*q^6 - q^5*qi^5 - 2*q^5*qi^3 - 4*q^5*qi - q^4*qi^4 - 3*q^4*qi^2 - 6*q^4 - q^3*qi^3 - 3*q^3*qi - q^2*qi^2 - 3*q^2 - q*qi - 1) * hqi

/-- **`(2,1)` block:** with `P = 1 + 2q² + 2q⁴ + q⁶` and `Q = 1 + 2qi² + 2qi⁴ + qi⁶`, the
remainder `PQ·1 − Q·Sym₃ − P·Alt₃` has trace `2PQ · s_{(2,1)}(1, q², q⁴)`. -/
theorem jTrace_hook3 :
    let P := 1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6
    let Q := 1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6
    jTrace R hqi 2 3 ((P * Q) • 1 - Q • sym3 R q qi - P • alt3 R q qi) =
      2 * P * Q * (q ^ 2 * (1 + q ^ 2) ^ 2 * (1 + q ^ 4)) := by
  intro P Q
  have hS := jTrace_sym3 hqi
  have hA := jTrace_alt3 hqi
  obtain ⟨h1, -⟩ := jTrace_three_words hqi
  rw [jTrace_sub, jTrace_sub, jTrace_smul, jTrace_smul, jTrace_smul, h1, hS, hA]
  ring

end HeckeTemperleyLieb.Sl3ThreeBoxWeights
