import QOU.Core.GluingSignParity.Reference
import QOU.Transcendental.HyperbolicVolume.Neumann.ExactValue.SumRogQuadOfOrder
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SurgeryValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns.ExistsSigns

/-!
# The exact constant in Neumann's formula, step 2 of 3: `Surgery.exists_eq_of_signs`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeExact`.

Archimedean step: T3 Surgery.exists_eq_of_signs
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing QOU.Core.GluingFlags QOU.Core.GluingSignParity
open MathlibExt.PermFourWeight

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The Chern–Simons invariant, with its constant.** The vertices of the tetrahedra have an order `W`, and the integral solution `p`, `q` has the parity of a
system of signs `T`. Then the constant in Neumann's formula is known modulo `π²`. -/
theorem Surgery.exists_eq_of_signs (M : Surgery B) (W : VertexOrder G) (T : Signs h) {p q : Fin n → ℤ}
    (hc : IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ)) (hp : ∀ i, (p i : ZMod 2) = numA (T.s i))
    (hq : ∀ i, (q i : ZMod 2) = numB (T.s i)) {c e : ℤ} (hW : (c : ZMod 3) = ∑ i, orderNumber (W.r i)) (hT : (e : ZMod 2) = T.number) {x : ℝ}
    (hx : IsChernSimons M.Γ x) : ∃ k : ℤ, x = (n / 6 + c / 3 + e / 2 + k) * Real.pi ^ 2 - Real.pi / 2 * ∑ j, (M.lam j).im -
      (simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape).re := by
  obtain ⟨C, hCW, hC⟩ := exists_sum_rogQuad_of_order h W
  obtain ⟨E, N, -, -, h3, j, hj⟩ := M.exists_value hC hc hx
  obtain ⟨S, hS, hSχ⟩ := E.exists_signs
  obtain ⟨U⟩ := E.exists_directions
  have key := T.sum_eq_number S U hp hq
  have hχ : ∀ p : Fin n × Fin 4, ∑ a ∈ univ.erase p.2, S.χ p.1 p.2 a = ((∑ a ∈ univ.erase p.2, E.L.χ p.1 p.2 a : ℤ) : ZMod 2) := fun p => by
    push_cast
    exact sum_congr rfl fun a ha => hSχ _ _ _ (mem_erase.1 ha).1
  have h2 : (((∑ i, (N (i, 1) * p i + N (i, 0) * q i) + E.L.total N : ℤ)) : ZMod 2) = e := by
    rw [hT, ← key]
    unfold Signs.number TileLabels.total
    simp only [hχ, hS]
    push_cast
    simp only [E.L.sign_eq, (h3 _).1, (h3 _).2]
    rw [CharTwo.sub_eq_add]
    congr 2
    refine sum_congr rfl fun i _ => ?_
    unfold numA
    rw [← sub_eq_zero, CharTwo.sub_eq_add]
    ring_nf
    simp only [show (2 : ZMod 2) = 0 from rfl, mul_zero, add_zero]
  obtain ⟨a, ha⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ 2).1 h2.symm
  obtain ⟨b, hb⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ 3).1 (hW.trans hCW.symm)
  refine ⟨j + a + b, ?_⟩
  have e1 : (n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * (∑ i, (N (i, 1) * (p i : ℂ) + N (i, 0) * (q i : ℂ)) + E.L.total N) : ℂ) =
      ((n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * ((∑ i, (N (i, 1) * p i + N (i, 0) * q i) + E.L.total N : ℤ) : ℝ) : ℝ) : ℂ) := by
    push_cast; ring
  rw [e1, ofReal_re] at hj
  have ha' := congrArg (Int.cast (R := ℝ)) ha
  have hb' := congrArg (Int.cast (R := ℝ)) hb
  rw [Int.cast_sub] at ha'
  rw [hj]
  push_cast at ha' hb' ⊢
  linear_combination (Real.pi ^ 2 / 2) * ha' + (Real.pi ^ 2 / 3) * hb'

end QOU.HyperbolicVolume.Neumann
