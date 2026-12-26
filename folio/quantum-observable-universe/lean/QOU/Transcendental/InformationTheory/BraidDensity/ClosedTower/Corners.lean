import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ExtMemTanSpan

/-!
# corners

Both off-diagonal corners of every generator.

One step of `ClosedTower.lean`.

Archimedean step: T3 `corners`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- Both off-diagonal corners of every generator. -/
theorem corners {n : ℕ} (i : Fin n) {X : Alg B.toData (n + 1)} (hX : X ∈ tanSpan B (n + 1)) :
    gen n i * X * (B.δ • 1 - gen n i) ∈ tanSpan B (n + 1) ∧
      (B.δ • 1 - gen n i) * X * gen n i ∈ tanSpan B (n + 1) := by
  rw [mem_tanSpan] at hX
  have h := corner_mem_span (star_proj B n i) B.hab B.hab' B.ha B.hb (gate_coe B n i)
    (fun g hg => conj_mem_Cl B (gate_mem B n i) hg)
    (fun g hg => by
      have := conj_mem_Cl B ((Grp B (n + 1)).inv_mem (gate_mem B n i)) hg
      rwa [inv_inv] at this) hX
  have e : (toAlg B.toData (n + 1)).symm (gen n i) = B.δ • proj B n i := by
    rw [proj, smul_smul, mul_inv_cancel₀ B.δ_ne, one_smul]
  constructor
  · rw [mem_tanSpan]
    have := Submodule.smul_mem _ (B.δ * B.δ) h.1
    convert this using 1
    rw [map_mul, map_mul, map_sub, map_smul, map_one, e, ← smul_sub, smul_mul_assoc,
      smul_mul_assoc, mul_smul_comm, smul_smul]
  · rw [mem_tanSpan]
    have := Submodule.smul_mem _ (B.δ * B.δ) h.2
    convert this using 1
    rw [map_mul, map_mul, map_sub, map_smul, map_one, e, ← smul_sub, smul_mul_assoc,
      smul_mul_assoc, mul_smul_comm, smul_smul]

end QOU.PathTower
