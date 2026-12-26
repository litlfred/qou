import QOU.Transcendental.HyperbolicVolume.FourVertex.SmulEqConjInv
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `vol_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `vol_idealTet`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **The volume of an ideal tetrahedron with four finite vertices** `a, b, c, d` is
`|D(z)|`, `z` their cross-ratio `(a − c)(b − d)/((a − b)(c − d))`. -/
theorem vol_idealTet {a b c d : ℂ} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d) (hcd : c ≠ d) :
    H3.vol (idealTet ![some a, some b, some c, some d])
      = ENNReal.ofReal |blochD ((a - c) * (b - d) / ((a - b) * (c - d)))| := by
  have ha : a - d ≠ 0 := sub_ne_zero.2 had
  have hb : b - d ≠ 0 := sub_ne_zero.2 hbd
  have hc : c - d ≠ 0 := sub_ne_zero.2 hcd
  set A := ((starRingEnd ℂ) (a - d))⁻¹
  set B := ((starRingEnd ℂ) (b - d))⁻¹
  set C := ((starRingEnd ℂ) (c - d))⁻¹
  have h1 : (fun i => ((![some a, some b, some c, some d] : Fin 4 → Option ℂ) i).map (· + -d))
      = ![some (a - d), some (b - d), some (c - d), some 0] := by
    funext i; fin_cases i <;> simp [sub_eq_add_neg]
  have h2 : bInv ∘ (![some (a - d), some (b - d), some (c - d), some 0] : Fin 4 → Option ℂ)
      = ![some A, some B, some C, none] := by
    funext i; fin_cases i
    · show bInv (some (a - d)) = some A
      simp only [bInv, if_neg ha, smul_eq_conj_inv ha, A]
    · show bInv (some (b - d)) = some B
      simp only [bInv, if_neg hb, smul_eq_conj_inv hb, B]
    · show bInv (some (c - d)) = some C
      simp only [bInv, if_neg hc, smul_eq_conj_inv hc, C]
    · show bInv (some 0) = none
      simp [bInv]
  have h3 : (![some A, some B, some C, none] : Fin 4 → Option ℂ) ∘ (finRotate 4).symm
      = ![none, some A, some B, some C] := by
    funext i; fin_cases i <;> rfl
  have hAB : A ≠ B := by
    intro h
    apply hab
    have := congrArg (fun w => (starRingEnd ℂ) w⁻¹) h
    simp only [inv_inv, Complex.conj_conj, A, B] at this
    linear_combination this
  rw [← vol_idealTet_map_add (-d), h1, ← vol_idealTet_bInv, h2, ← idealTet_perm _ (finRotate 4).symm,
    h3, vol_idealTet_infty hAB]
  have hz : (C - A) / (B - A) = (starRingEnd ℂ) ((a - c) * (b - d) / ((a - b) * (c - d))) := by
    have ha' : (starRingEnd ℂ) (a - d) ≠ 0 := (map_ne_zero _).2 ha
    have hb' : (starRingEnd ℂ) (b - d) ≠ 0 := (map_ne_zero _).2 hb
    have hc' : (starRingEnd ℂ) (c - d) ≠ 0 := (map_ne_zero _).2 hc
    have hab' : (starRingEnd ℂ) (a - b) ≠ 0 := (map_ne_zero _).2 (sub_ne_zero.2 hab)
    simp only [A, B, C, map_div₀, map_mul, map_sub] at hab' ha' hb' hc' ⊢
    generalize (starRingEnd ℂ) a = x at *
    generalize (starRingEnd ℂ) b = y at *
    generalize (starRingEnd ℂ) c = w at *
    generalize (starRingEnd ℂ) d = u at *
    have e1 : x - u ≠ 0 := ha'
    have e2 : y - u ≠ 0 := hb'
    have e3 : w - u ≠ 0 := hc'
    have e4 : x - y ≠ 0 := hab'
    rw [div_eq_div_iff (by
        intro h; apply e4
        have : (y - u)⁻¹ = (x - u)⁻¹ := sub_eq_zero.1 h
        rw [inv_inj] at this; linear_combination -this) (mul_ne_zero e4 e3)]
    field_simp
    ring
  rw [hz, blochD_conj, abs_neg]

end QOU.HyperbolicVolume
