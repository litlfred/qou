import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.ExistsSplit
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgSymm

/-!
# Goursat's argument for additive functions of paths: `tri_step`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `tri_step`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

/-- **One step of the subdivision.** -/
lemma tri_step (hU : IsOpen U) (gen : Generic U) {a b c : U} (h : SidesIn a b c) {d : ℝ} (hd : 0 < d) (hs : SidesLe d a b c) (hF : F.tri a b c ≠ 0) :
    ∃ a' b' c' : U, SidesIn a' b' c' ∧ SidesLe (3 / 4 * d) a' b' c' ∧ F.tri a' b' c' ≠ 0 ∧ ‖(a' : V) - a‖ ≤ d := by
  have hη : 0 < d / 8 := by positivity
  obtain ⟨p, p1, p2, p3, p4, p5⟩ := exists_split (A := A) hU gen h.1 (s := {(c : V)}) (toFinite _) (by simp) hη
  obtain ⟨q, q1, q2, q3, q4, q5⟩ := exists_split (A := A) hU gen h.2.1 (s := {(p : V)}) (toFinite _) (by simp) hη
  obtain ⟨r, r1, r2, r3, r4, r5⟩ := exists_split (A := A) hU gen h.2.2 (s := {(p : V), (q : V)}) (toFinite _) (by simp [insert_subset_iff]) hη
  have pq := q1 p (by simp)
  have pr := r1 p (by simp)
  have qr := r1 q (by simp)
  have e : F.tri a b c = F.tri a p r + F.tri p b q + F.tri r q c + F.tri p q r := by
    simp only [tri, p5 F, q5 F, r5 F, sg_symm p r, sg_symm q r, sg_symm p q]; abel
  obtain ⟨s1, s2, s3⟩ := hs
  have n1 : ∀ {u v w x y : V}, ‖v - (2 : ℝ)⁻¹ • (u + w)‖ ≤ d / 8 → ‖x - (2 : ℝ)⁻¹ • (w + y)‖ ≤ d / 8 → ‖y - u‖ ≤ d → ‖v - x‖ ≤ 3 / 4 * d :=
      fun {u v w x y} h1 h2 h3 => by
    have : v - x = (v - (2 : ℝ)⁻¹ • (u + w)) - (x - (2 : ℝ)⁻¹ • (w + y)) - (2 : ℝ)⁻¹ • (y - u) := by module
    rw [this]
    refine (norm_sub_le _ _).trans ?_
    have := norm_sub_le (v - (2 : ℝ)⁻¹ • (u + w)) (x - (2 : ℝ)⁻¹ • (w + y))
    rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2⁻¹)]
    linarith
  have n2 : ∀ {u v w : V}, ‖v - (2 : ℝ)⁻¹ • (u + w)‖ ≤ d / 8 → ‖u - w‖ ≤ d → ‖u - v‖ ≤ 3 / 4 * d ∧ ‖v - w‖ ≤ 3 / 4 * d := fun {u v w} h1 h2 => by
    have e1 : u - v = (2 : ℝ)⁻¹ • (u - w) - (v - (2 : ℝ)⁻¹ • (u + w)) := by module
    have e2 : v - w = (2 : ℝ)⁻¹ • (u - w) + (v - (2 : ℝ)⁻¹ • (u + w)) := by module
    have e3 : ‖(2 : ℝ)⁻¹ • (u - w)‖ ≤ d / 2 := by rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2⁻¹)]; linarith
    constructor
    · rw [e1]; exact (norm_sub_le _ _).trans (by linarith)
    · rw [e2]; exact (norm_add_le _ _).trans (by linarith)
  have pq' : ‖(p : V) - q‖ ≤ 3 / 4 * d := n1 p4 q4 s3
  have qr' : ‖(q : V) - r‖ ≤ 3 / 4 * d := n1 q4 r4 s1
  have rp' : ‖(r : V) - p‖ ≤ 3 / 4 * d := n1 r4 p4 s2
  have P := n2 p4 s1
  have Q := n2 q4 s2
  have R := n2 r4 s3
  have by4 : ¬(F.tri a p r = 0 ∧ F.tri p b q = 0 ∧ F.tri r q c = 0 ∧ F.tri p q r = 0) := fun ⟨h1, h2, h3, h4⟩ => hF (by rw [e, h1, h2, h3, h4]; simp)
  have sy : ∀ {x y : V}, segment ℝ x y ⊆ U → segment ℝ y x ⊆ U := fun h => by rwa [segment_symm]
  have ny : ∀ {x y : V} {k : ℝ}, ‖x - y‖ ≤ k → ‖y - x‖ ≤ k := fun h => by rwa [norm_sub_rev]
  by_cases h1 : F.tri a p r = 0
  · by_cases h2 : F.tri p b q = 0
    · by_cases h3 : F.tri r q c = 0
      · exact ⟨p, q, r, ⟨pq, qr, sy pr⟩, ⟨pq', qr', rp'⟩, fun h4 => by4 ⟨h1, h2, h3, h4⟩, (ny P.1).trans (by linarith)⟩
      · exact ⟨r, q, c, ⟨sy qr, q3, r2⟩, ⟨ny qr', Q.2, R.1⟩, h3, R.2.trans (by linarith)⟩
    · exact ⟨p, b, q, ⟨p3, q2, sy pq⟩, ⟨P.2, Q.1, ny pq'⟩, h2, (ny P.1).trans (by linarith)⟩
  · exact ⟨a, p, r, ⟨p2, pr, r3⟩, ⟨P.1, ny rp', R.2⟩, h1, by rw [sub_self, norm_zero]; exact hd.le⟩

end PathHom

end QOU.TripleLinking
