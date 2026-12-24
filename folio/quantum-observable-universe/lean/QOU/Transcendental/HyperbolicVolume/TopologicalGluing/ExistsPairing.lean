import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsIsometryEquiv

/-!
# Glued ideal tetrahedra as topological spaces: `exists_pairing`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.TopologicalGluing`.

Archimedean step: T3 `exists_pairing`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

open TopologicalGluing QOU.Core.IdealGluingCombinatorics

/-- **Each face pairing is an isometry over the glued space.** Let `s` lift the tetrahedra to `H³`. For every face `(i, k)`
there is one isometry over the glued space that takes the lift of every point of the face to the lift of the point it is
glued to. -/
theorem exists_pairing {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {q : H3 → GluedSimplices G} (hq : IsHyperbolicCover q)
    {s : Fin n × IdealSimplex → H3} (hs : Continuous s) (hqs : ∀ a, q (s a) = Quot.mk _ a) (i : Fin n) (k : Fin 4) :
    ∃ f : H3 ≃ᵢ H3, (∀ z, q (f z) = q z) ∧ ∀ a b, a.1 = i → FaceGlue G k a b → f (s a) = s b := by
  obtain ⟨-, hpp, hopp, hinv, -⟩ := hG
  set j := (G.partner i k).1 with hj
  set l := (G.partner i k).2 with hl
  have h1 : ∀ m, G.perm j l (G.perm i k m) = m := hinv i k
  have h2 : ∀ m, G.perm i k (G.perm j l m) = m := fun m => by
    have h := hinv j l m
    rw [hpp i k] at h; exact h
  let e : Fin 4 ≃ Fin 4 := ⟨G.perm j l, G.perm i k, h2, h1⟩
  let F : Set (Fin 4 → ℝ) := {x | (x ∈ stdSimplex ℝ (Fin 4) ∧ ∀ m, x m ≠ 1) ∧ x k = 0}
  have hle : ∀ x ∈ stdSimplex ℝ (Fin 4), ∀ m, x m ≤ 1 := fun x hx m => by
    rw [← hx.2]; exact Finset.single_le_sum (fun j _ => hx.1 j) (Finset.mem_univ m)
  have hF : Convex ℝ F := by
    rintro x ⟨⟨hx, hx1⟩, hx0⟩ y ⟨⟨hy, hy1⟩, hy0⟩ a b ha hb hab
    refine ⟨⟨convex_stdSimplex ℝ (Fin 4) hx hy ha hb hab, fun m hm => ?_⟩, by simp [hx0, hy0]⟩
    have h3 : x m < 1 := lt_of_le_of_ne (hle x hx m) (hx1 m)
    have h4 : y m < 1 := lt_of_le_of_ne (hle y hy m) (hy1 m)
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hm
    rcases ha.eq_or_lt with h | h
    · subst h; rw [zero_add] at hab; subst hab; linarith
    · nlinarith
  haveI : PreconnectedSpace F := Subtype.preconnectedSpace hF.isPreconnected
  let ι : F → Fin n × IdealSimplex := fun x => (i, ⟨x.1, x.2.1⟩)
  let φ : F → Fin n × IdealSimplex := fun x => (j, ⟨fun m => x.1 (e m), ⟨fun m => x.2.1.1.1 _, by
    rw [Equiv.sum_comp e x.1]; exact x.2.1.1.2⟩, fun m => x.2.1.2 _⟩)
  have hι : Continuous ι := continuous_const.prodMk (continuous_subtype_val.subtype_mk _)
  have hφ : Continuous φ := by
    refine continuous_const.prodMk (Continuous.subtype_mk ?_ _)
    exact continuous_pi fun m => (continuous_apply (e m)).comp continuous_subtype_val
  have hg : ∀ x, FaceGlue G k (ι x) (φ x) := fun x => ⟨x.2.2, rfl, fun m => congrArg x.1 (h1 m)⟩
  have huniq : ∀ a b, a.1 = i → FaceGlue G k a b → ∃ x : F, ι x = a ∧ φ x = b := by
    rintro ⟨i', a⟩ ⟨j', b⟩ rfl ⟨h3, h4, h5⟩
    refine ⟨⟨a.1, a.2, h3⟩, rfl, Prod.ext h4.symm (Subtype.ext (funext fun m => ?_))⟩
    have h6 := h5 (e m)
    change b.1 (G.perm i' k (G.perm j l m)) = a.1 (e m) at h6
    rw [h2] at h6; exact h6.symm
  have hqq : ∀ x, q (s (ι x)) = q (s (φ x)) := fun x => by
    rw [hqs, hqs]; exact Quot.sound ⟨k, hg x⟩
  by_cases hne : Nonempty F
  · obtain ⟨x₀⟩ := hne
    obtain ⟨f, hf, hf0⟩ := hq.exists_isometryEquiv (hqq x₀)
    refine ⟨f, hf, fun a b ha hab => ?_⟩
    obtain ⟨x, rfl, rfl⟩ := huniq a b ha hab
    exact congrFun (hq.cov.eq_of_comp_eq (f.continuous.comp (hs.comp hι)) (hs.comp hφ)
      (funext fun x => by change q (f (s (ι x))) = _; rw [hf]; exact hqq x) x₀ hf0) x
  · exact ⟨1, fun _ => rfl, fun a b ha hab => by obtain ⟨x, -⟩ := huniq a b ha hab; exact absurd ⟨x⟩ hne⟩

end QOU.HyperbolicVolume
