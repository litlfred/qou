import QOU.Transcendental.MathlibExt.ReebFlow.Flow.EqOfReparam
import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.ExistsReebSimulation
import QOU.InformationTheory.UniversalTuringMachine

/-!
# A Reeb flow on the 3-sphere with an undecidable reachability problem

The main theorem of `prop:reeb-turing-completeness-classical`. The simulation theorem
`MathlibExt.SliceFlow.exists_reeb_simulation` holds for every machine with finitely many states and symbols;
here it is applied to one universal machine. The proof is a construction and cites nothing.

Archimedean step: T3 flows of smooth vector fields on the 3-sphere.
-/

set_option autoImplicit false

open Set Turing
open scoped ContDiff

noncomputable section

namespace QOU.InformationTheory

open Nat.Partrec (Code)
open MathlibExt.ReebSphere MathlibExt.SliceFlow MathlibExt.LipschitzFlow MathlibExt.TapeBlocks

/-- **There is a Reeb flow on the 3-sphere whose reachability problem is undecidable.** There are a smooth
contact form `α` on the unit sphere of `ℂ²` with Reeb field `R`, an open set `U`, and explicit starting
points `p n` in the disc of the points of the sphere whose second coordinate is real and positive,
over the point `(a n / b n, c)` of the unit disc with computable `a` and `b` and
a rational constant `c`, such that every point has exactly one orbit, defined for all times, orbits that start
on the sphere stay on it, and the orbit of `p n` enters `U` in finite time exactly when the `n`-th partial
recursive program halts on input `0`. So no algorithm decides from `n` whether it does.

Archimedean step: T3 flows of smooth vector fields on the 3-sphere. -/
theorem exists_reeb_reachability_not_computable :
    ∃ (α : E → E →L[ℝ] ℝ) (R : E → E) (U : Set E) (a b : ℕ → ℕ) (c : ℚ),
      ContDiff ℝ ∞ α ∧ IsContact α ∧ ContDiff ℝ ∞ R ∧ IsReeb α R ∧ IsOpen U ∧
      Computable a ∧ Computable b ∧ (∀ n, 0 < b n) ∧ (∀ n, over (a n / b n) c ∈ disc) ∧
      (∀ p, ∃! φ : ℝ → E, φ 0 = p ∧ ∀ t, HasDerivAt φ (R (φ t)) t) ∧
      (∀ φ : ℝ → E, φ 0 ∈ sphere → (∀ t, HasDerivAt φ (R (φ t)) t) → ∀ t, φ t ∈ sphere) ∧
      (∀ (n : ℕ) (φ : ℝ → E), φ 0 = over (a n / b n) c → (∀ t, HasDerivAt φ (R (φ t)) t) →
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (Code.eval (Denumerable.ofNat Code n) 0).Dom)) ∧
      ¬ ComputablePred fun n : ℕ => ∃ φ : ℝ → E, φ 0 = over (a n / b n) c ∧
        (∀ t, HasDerivAt φ (R (φ t)) t) ∧ ∃ t, 0 ≤ t ∧ φ t ∈ U := by
  obtain ⟨k, k', M, w, hw, hM⟩ := exists_universal_machine
  obtain ⟨α, R, U, place, hα, hc, hR, hRs, hRt, hreeb, hU, -, hdisc, -, H, N, κ₀, m, d, c, hN, hm, hs⟩ :=
    exists_reeb_simulation M
  have hsph : ∀ n, over (num κ₀ d m (w n) / den N d m (w n)) c ∈ disc := fun n => by
    rw [← hs]; exact hdisc _
  obtain ⟨C, hC⟩ := exists_lipschitz hR hRs
  have hH : ∀ (n : ℕ) (φ : ℝ → E), φ 0 = over (num κ₀ d m (w n) / den N d m (w n)) c →
      (∀ t, HasDerivAt φ (R (φ t)) t) →
      ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (Code.eval (Denumerable.ofNat Code n) 0).Dom) := fun n φ h0 hφ =>
    (H (w n) φ (h0.trans (hs _).symm) hφ).trans (hM n)
  have ht : Primrec fun l : List (Fin (k' + 1)) =>
      horner (fun x => d (x, some none, false)) (2 * m) l.tail :=
    (primrec_horner (Primrec.dom_finite _) _).comp Primrec.list_tail
  have hnum : Primrec (num κ₀ d m) :=
    Primrec.nat_add.comp (Primrec.nat_mul.comp (Primrec.nat_add.comp (Primrec.const _)
      (Primrec.nat_mul.comp (Primrec.const 2) ((Primrec.dom_finite fun x => d (x, none, false)).comp
        Primrec.list_headI))) (Primrec.snd.comp ht)) (Primrec.fst.comp ht)
  have hden : Primrec (den N d m) := Primrec.nat_mul.comp (Primrec.const _) (Primrec.snd.comp ht)
  refine ⟨α, R, U, fun n => num κ₀ d m (w n), fun n => den N d m (w n), c, hα, hc, hR, hreeb, hU,
    hnum.to_comp.comp hw, hden.to_comp.comp hw,
    fun n => Nat.mul_pos (Nat.mul_pos hN (by omega)) (horner_pos _ (by omega) _), hsph, fun p => ?_,
    fun φ h0 hφ => mem_sphere_of_tangent hRt hφ h0, hH, fun hcp => ComputablePred.halting_problem 0 ?_⟩
  · obtain ⟨φ, h0, hφ⟩ := exists_integralCurve hR hRs p
    exact ⟨φ, ⟨h0, hφ⟩, fun ψ hψ => integralCurve_unique hC hψ.2 hφ (hψ.1.trans h0.symm)⟩
  · obtain ⟨D, hD, hp⟩ := ComputablePred.computable_iff.1 hcp
    refine ComputablePred.computable_iff.2
      ⟨fun c => D (Encodable.encode c), hD.comp Computable.encode, funext fun e => ?_⟩
    rw [← congrFun hp (Encodable.encode e)]
    refine propext ⟨fun h => ?_, fun h => ?_⟩
    · obtain ⟨φ, h0, hφ⟩ := exists_integralCurve hR hRs
        (over (num κ₀ d m (w (Encodable.encode e)) / den N d m (w (Encodable.encode e))) c)
      exact ⟨φ, h0, hφ, (hH _ φ h0 hφ).2 (by rwa [Denumerable.ofNat_encode])⟩
    · obtain ⟨φ, h0, hφ, h1⟩ := h
      have := (hH _ φ h0 hφ).1 h1
      rwa [Denumerable.ofNat_encode] at this

end QOU.InformationTheory
