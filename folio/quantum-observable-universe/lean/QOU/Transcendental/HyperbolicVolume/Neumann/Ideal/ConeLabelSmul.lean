import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.ConeLabel
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.TriTermSmulScale

/-!
# The term of a triangle with an ideal vertex under the stabilizer of the vertex

Archimedean step: T1 ConeLabel.triTerm_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **A triangle with an ideal vertex** and its image under an element of the stabilizer. The logarithms of the ideal point change by `m`, and the terms
of the two triangles differ by a difference of two terms, one for each of the other vertices. -/
theorem ConeLabel.triTerm_smul {L : LabelSystem u A} {H : SL2} {C : Set (ℝ × ℂ × ℝ)} (hC : IsIdealCone C) (T : ConeLabel L (idealNbhd H C)) {r₀ : ℝ} (h0 : 0 ≤ r₀)
    (hz : hermAct (ent H) (hermVec ![T.z.re, T.z.im, 0]) = r₀ • (1, 0, 0)) {g : SL2} {w₀ : ℝ} (hw₀ : 0 < w₀)
    (hgz : hermAct (ent g) (hermVec ![T.z.re, T.z.im, 0]) = w₀ • hermVec ![T.z.re, T.z.im, 0]) {e m : ℂ} (he : e ≠ 0)
    (hx : ∀ j, T.x 0 * toSL2C g 0 j + T.x 1 * toSL2C g 1 j = e * T.x j) (hl : ∀ p ∈ idealNbhd H C, T.l (toSL2C g • p) = T.l p + m)
    (hu : ∀ p ∈ upperHalfSpace, toSL2C g • p ∈ idealNbhd H C → SameFrame (u (toSL2C g • p)) (toSL2C g * u p)) {b b' : Fin 2 → A}
    (hbM : ∀ i, L.pos (b i) ∈ idealNbhd H C) (hbM' : ∀ i, L.pos (b' i) ∈ idealNbhd H C)
    (hpos : ∀ i, ∃ w : ℝ, 0 < w ∧ hermAct (ent g) (hermVec (L.pos (b i))) = w • hermVec (L.pos (b' i)))
    (hbx : ∀ i j, L.x (b' i) 0 * toSL2C g 0 j + L.x (b' i) 1 * toSL2C g 1 j = L.x (b i) j) (hbc : L.c (b' 0) (b' 1) = L.c (b 0) (b 1))
    (hbT : ∀ i, T.c (b' i) = T.c (b i) + m) (hbl : ∀ i, ∀ p ∈ L.N (b i), L.l (b' i) (toSL2C g • p) = L.l (b i) p)
    (hN : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, straightPt (L.pos ∘ b) ![t] ∈ L.N (b i)) (hN' : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, straightPt (L.pos ∘ b') ![t] ∈ L.N (b' i)) :
    T.sys.triTerm T.β (Fin.cons none (some ∘ b')) = T.sys.triTerm T.β (Fin.cons none (some ∘ b)) +
      cls (m / 2 * ((L.l (b 0) (L.pos (b 0)) - T.c (b 0)) - (L.l (b 1) (L.pos (b 1)) - T.c (b 1)))) := by
  have hv : ∀ (P Q R : Fin 3 → ℝ), 0 < Q 2 → 0 < R 2 → straightPt (![P, Q, R] : Fin 3 → Fin 3 → ℝ) ![1, 0] = Q ∧ straightPt (![P, Q, R] : Fin 3 → Fin 3 → ℝ) ![0, 1] = R ∧
      ∀ t : ℝ, straightPt (![P, Q, R] : Fin 3 → Fin 3 → ℝ) ![1 - t, t] = straightPt (![Q, R] : Fin 2 → Fin 3 → ℝ) ![t] := fun P Q R hQ hR => by
    have e1 : ∀ (t s : ℝ) k, meanCoord (![P, Q, R] : Fin 3 → Fin 3 → ℝ) ![t, s] k = (1 - (t + s)) * P k + t * Q k + s * R k := fun t s k => by
      simp [meanCoord, baryCoord, Fin.sum_univ_succ, add_assoc]
    have e2 : ∀ (t : ℝ) k, meanCoord (![Q, R] : Fin 2 → Fin 3 → ℝ) ![t] k = (1 - t) * Q k + t * R k := fun t k => by
      simp [meanCoord, baryCoord, Fin.sum_univ_succ]
    have e3 : ∀ (t s : ℝ), rad (![P, Q, R] : Fin 3 → Fin 3 → ℝ) ![t, s] = (1 - (t + s)) * (P 0 ^ 2 + P 1 ^ 2 + P 2 ^ 2) + t * (Q 0 ^ 2 + Q 1 ^ 2 + Q 2 ^ 2) +
        s * (R 0 ^ 2 + R 1 ^ 2 + R 2 ^ 2) - ((1 - (t + s)) * P 0 + t * Q 0 + s * R 0) ^ 2 - ((1 - (t + s)) * P 1 + t * Q 1 + s * R 1) ^ 2 := fun t s => by
      rw [rad, e1, e1]; simp [baryCoord, Fin.sum_univ_succ, add_assoc]
    have e4 : ∀ (t : ℝ), rad (![Q, R] : Fin 2 → Fin 3 → ℝ) ![t] = (1 - t) * (Q 0 ^ 2 + Q 1 ^ 2 + Q 2 ^ 2) + t * (R 0 ^ 2 + R 1 ^ 2 + R 2 ^ 2) -
        ((1 - t) * Q 0 + t * R 0) ^ 2 - ((1 - t) * Q 1 + t * R 1) ^ 2 := fun t => by
      rw [rad, e2, e2]; simp [baryCoord, Fin.sum_univ_succ]
    refine ⟨?_, ?_, fun t => ?_⟩
    · funext k
      fin_cases k
      · show meanCoord _ _ 0 = Q 0; rw [e1]; ring
      · show meanCoord _ _ 1 = Q 1; rw [e1]; ring
      · exact (congrArg Real.sqrt (by rw [e3]; ring : _ = Q 2 ^ 2)).trans (Real.sqrt_sq hQ.le)
    · funext k
      fin_cases k
      · show meanCoord _ _ 0 = R 0; rw [e1]; ring
      · show meanCoord _ _ 1 = R 1; rw [e1]; ring
      · exact (congrArg Real.sqrt (by rw [e3]; ring : _ = R 2 ^ 2)).trans (Real.sqrt_sq hR.le)
    · funext k
      fin_cases k
      · show meanCoord _ _ 0 = meanCoord _ _ 0; rw [e1, e2]; ring
      · show meanCoord _ _ 1 = meanCoord _ _ 1; rw [e1, e2]; ring
      · show Real.sqrt (rad _ _) = Real.sqrt (rad _ _); rw [e3, e4]; congr 1; ring
  have hs : ∀ b : Fin 2 → A, T.sys.pos ∘ (Fin.cons none (some ∘ b) : Fin 3 → Option A) = ![![T.z.re, T.z.im, 0], L.pos (b 0), L.pos (b 1)] := fun b =>
    funext fun j => by fin_cases j <;> rfl
  have hb2 : ∀ b : Fin 2 → A, L.pos ∘ b = ![L.pos (b 0), L.pos (b 1)] := fun b => funext fun j => by fin_cases j <;> rfl
  have hin : ∀ b : Fin 2 → A, (∀ i, L.pos (b i) ∈ idealNbhd H C) → ∀ r ∈ corner ℝ 2 \ {0}, 0 < rad (T.sys.pos ∘ (Fin.cons none (some ∘ b) : Fin 3 → Option A)) r ∧
      straightPt (T.sys.pos ∘ (Fin.cons none (some ∘ b) : Fin 3 → Option A)) r ∈ idealNbhd H C := fun b hb r hr => by
    have h1 : straightPt (T.sys.pos ∘ (Fin.cons none (some ∘ b) : Fin 3 → Option A)) r ∈ idealNbhd H C := by
      rw [hs]
      exact straightPt_mem_idealNbhd hC H (v := ![![T.z.re, T.z.im, 0], L.pos (b 0), L.pos (b 1)]) h0 hz (fun j => by fin_cases j; exacts [hb 0, hb 1]) r hr
    exact ⟨Real.sqrt_pos.1 h1.1, h1⟩
  choose w hw e1 using hpos
  have hp := hv ![T.z.re, T.z.im, 0] (L.pos (b 0)) (L.pos (b 1)) (hbM 0).1 (hbM 1).1
  have hp' := hv ![T.z.re, T.z.im, 0] (L.pos (b' 0)) (L.pos (b' 1)) (hbM' 0).1 (hbM' 1).1
  have key := T.sys.triTerm_smul_scale T.sys g (a := Fin.cons none (some ∘ b)) (b := Fin.cons none (some ∘ b')) (w := ![w₀, w 0, w 1])
    (fun i => by fin_cases i; exacts [hw₀, hw 0, hw 1]) (fun i => by fin_cases i; exacts [hgz, e1 0, e1 1]) (ε := 1) (e := e) (m := m) (one_pow 2) he
    (fun j => by rw [one_mul]; exact hx j) (fun i hi j => by
      rw [one_mul]; fin_cases i
      exacts [absurd rfl hi, hbx 0 j, hbx 1 j])
    (fun i hi => by
      fin_cases i
      exacts [absurd rfl hi, hbT 0, hbT 1]) hbc (fun p hp => hl p hp) (fun i hi => by
      fin_cases i
      exacts [absurd rfl hi, hbl 0, hbl 1]) hu T.chart.sheet T.chart.sheet (fun r hr => (hin b hbM r hr).1) (fun r hr => (hin b' hbM' r hr).1)
    (fun r hr => ⟨(hin b hbM r hr).2, (hin b hbM r hr).2⟩) (fun r hr => ⟨(hin b' hbM' r hr).2, (hin b' hbM' r hr).2⟩)
    (fun i hi t ht => by
      rw [hs, hp.2.2 t, ← hb2]
      fin_cases i
      exacts [absurd rfl hi, hN 0 t ht, hN 1 t ht])
    (fun i hi t ht => by
      rw [hs, hp'.2.2 t, ← hb2]
      fin_cases i
      exacts [absurd rfl hi, hN' 0 t ht, hN' 1 t ht])
  rw [hs, hp.1, hp.2.1] at key
  exact key

end QOU.HyperbolicVolume.Neumann
