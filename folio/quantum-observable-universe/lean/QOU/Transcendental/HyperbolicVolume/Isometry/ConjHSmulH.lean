import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry

/-!
# The isometries of H³: `conjH_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `conjH_smulH`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The entrywise conjugate. -/
noncomputable def conjSL (g : SL2) : SL2 :=
  mkSL (conj (e00 (ent g))) (conj (e01 (ent g))) (conj (e10 (ent g))) (conj (e11 (ent g))) (by
    rw [← map_mul, ← map_mul, ← map_sub, det_SL, map_one])

/-- The reflection conjugates `g` to its entrywise conjugate. -/
theorem conjH_smulH (g : SL2) (p : H3) : conjH (smulH g p) = smulH (conjSL g) (conjH p) := by
  obtain ⟨r, hr, h⟩ := liftH_smulH g p
  symm
  refine smulH_eq_of (r := r⁻¹) ?_
  have h1 : hermAct (ent (conjSL g)) (liftH (conjH p)) =
      ((hermAct (ent g) (liftH p)).1, conj (hermAct (ent g) (liftH p)).2.1, (hermAct (ent g) (liftH p)).2.2) := by
    have e00' : A00 (ent (conjSL g)) (liftH (conjH p)) = conj (A00 (ent g) (liftH p)) := by
      simp only [A00, conjSL, ent_mkSL, e00_ofE, e01_ofE, liftH, conjH, map_add, map_mul, Complex.conj_conj,
        Complex.conj_ofReal, Complex.norm_conj]
    have e11' : A11 (ent (conjSL g)) (liftH (conjH p)) = conj (A11 (ent g) (liftH p)) := by
      simp only [A11, conjSL, ent_mkSL, e10_ofE, e11_ofE, liftH, conjH, map_add, map_mul, Complex.conj_conj,
        Complex.conj_ofReal, Complex.norm_conj]
    have e01' : A01 (ent (conjSL g)) (liftH (conjH p)) = conj (A01 (ent g) (liftH p)) := by
      simp only [A01, conjSL, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, liftH, conjH, map_add, map_mul,
        Complex.conj_conj, Complex.conj_ofReal, Complex.norm_conj]
    simp only [hermAct, e00', e11', e01', Complex.conj_re]
  have h2 : hermAct (ent g) (liftH p) = r⁻¹ • liftH (smulH g p) := by
    rw [h, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
  rw [h1, h2]
  refine Prod.ext ?_ (Prod.ext ?_ rfl)
  · simp only [liftH, conjH, Prod.smul_fst, Complex.norm_conj]
  · simp only [liftH, conjH, Prod.smul_fst, Prod.smul_snd, Complex.real_smul, map_mul, Complex.conj_ofReal]

end QOU.HyperbolicVolume
