import QOU.Transcendental.MassTheory.RootHalfTurn.RootCover
import QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The motion of the three roots of the colour cubic

Off the zero set of the discriminant the colour cubic has three different roots
(`exists_isRoots`), two orders of them differ by a permutation (`exists_perm`), and along every
path of the parameter they move continuously and stay different (`exists_lift`).

Archimedean step: T3 exists_lift
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set
open _root_.KZHolonomy (confSet)

/-- The parameters with three different roots. -/
abbrev Base : Type := {z : ℂ // Δ z ≠ 0}

/-- `x` lists the roots of `P(·, z)`. -/
def IsRoots (x : confSet 3) (z : ℂ) : Prop :=
  ∀ X, P X z = (X - x.1 0) * (X - x.1 1) * (X - x.1 2)

lemma IsRoots.root {x : confSet 3} {z : ℂ} (h : IsRoots x z) (i : Fin 3) : P (x.1 i) z = 0 := by
  rw [h]; fin_cases i <;> simp

lemma isRoots_of_root {x : confSet 3} {z : ℂ} (h : ∀ i, P (x.1 i) z = 0) : IsRoots x z := by
  have h01 : x.1 0 ≠ x.1 1 := fun e => absurd (x.2 e) (by decide)
  have h20 : x.1 2 ≠ x.1 0 := fun e => absurd (x.2 e) (by decide)
  have h21 : x.1 2 ≠ x.1 1 := fun e => absurd (x.2 e) (by decide)
  have hp := P_eq_prod (h 0) (h 1) h01
  have h2 : x.1 2 = -(z + 1) - x.1 0 - x.1 1 := by
    have := (hp (x.1 2)).symm.trans (h 2)
    rcases mul_eq_zero.mp this with h' | h'
    · rcases mul_eq_zero.mp h' with h' | h'
      · exact absurd (sub_eq_zero.mp h') h20
      · exact absurd (sub_eq_zero.mp h') h21
    · exact sub_eq_zero.mp h'
  intro X
  rw [hp, h2]

/-- Three different roots force a nonzero discriminant. -/
lemma IsRoots.disc_ne {x : confSet 3} {z : ℂ} (h : IsRoots x z) : Δ z ≠ 0 := by
  have h01 : x.1 0 - x.1 1 ≠ 0 := sub_ne_zero.mpr fun e => absurd (x.2 e) (by decide)
  have h02 : x.1 0 - x.1 2 ≠ 0 := sub_ne_zero.mpr fun e => absurd (x.2 e) (by decide)
  have h12 : x.1 1 - x.1 2 ≠ 0 := sub_ne_zero.mpr fun e => absurd (x.2 e) (by decide)
  have e0 := h 0
  have e1 := h 1
  have e2 := h (-1)
  generalize x.1 0 = a at *
  generalize x.1 1 = b at *
  generalize x.1 2 = c at *
  unfold P at e0 e1 e2
  have s1 : a + b + c = -(z + 1) := by linear_combination (e1 + e2 - 2 * e0) / 2
  have s3 : a * b * c = -(z ^ 3 + z ^ 2 + z + 1) := by linear_combination e0
  have s2 : a * b + a * c + b * c = z ^ 2 + z + 1 := by linear_combination (e2 - e1) / 2
  have key : ((a - b) * (a - c) * (b - c)) ^ 2 = Δ z := by
    have : ((a - b) * (a - c) * (b - c)) ^ 2 =
        (a + b + c) ^ 2 * (a * b + a * c + b * c) ^ 2 - 4 * (a * b + a * c + b * c) ^ 3
          - 4 * (a + b + c) ^ 3 * (a * b * c)
          + 18 * (a + b + c) * (a * b + a * c + b * c) * (a * b * c) - 27 * (a * b * c) ^ 2 := by
      ring
    rw [this, s1, s2, s3]; unfold Δ; ring
  rw [← key]
  exact pow_ne_zero _ (mul_ne_zero (mul_ne_zero h01 h02) h12)

/-- **Off the discriminant there are three different roots.** -/
lemma exists_isRoots (z : Base) : ∃ x : confSet 3, IsRoots x z := by
  obtain ⟨z, hz⟩ := z
  obtain ⟨r, hr⟩ : ∃ r : ℂ, P r z = 0 := by
    let p : Cubic ℂ := ⟨1, z + 1, z ^ 2 + z + 1, z ^ 3 + z ^ 2 + z + 1⟩
    obtain ⟨r, hr⟩ := IsAlgClosed.exists_root p.toPoly (by
      rw [Cubic.degree_of_a_ne_zero (show p.a ≠ 0 from one_ne_zero)]; decide)
    refine ⟨r, ?_⟩
    simp only [Polynomial.IsRoot, Cubic.toPoly, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, p] at hr
    unfold P; linear_combination hr
  obtain ⟨s, hs⟩ : ∃ s : ℂ, s ^ 2 + (r + z + 1) * s + (r ^ 2 + (z + 1) * r + z ^ 2 + z +
      1) = 0 := by
    let p : Cubic ℂ := ⟨0, 1, r + z + 1, r ^ 2 + (z + 1) * r + z ^ 2 + z + 1⟩
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_root p.toPoly (by
      rw [Cubic.degree_of_b_ne_zero rfl (show p.b ≠ 0 from one_ne_zero)]; decide)
    refine ⟨s, ?_⟩
    simp only [Polynomial.IsRoot, Cubic.toPoly, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, p] at hs
    linear_combination hs
  have hP : ∀ X, P X z = (X - r) * (X - s) * (X - (-(z + 1) - r - s)) := fun X => by
    unfold P at *
    linear_combination hr + (X - r) * hs
  have hPX : ∀ X, PX X z = (X - s) * (X - (-(z + 1) - r - s)) + (X - r) * (X - (-(z + 1) - r - s))
      + (X - r) * (X - s) := fun X => by
    unfold PX
    linear_combination hs
  have hd : ∀ X, P X z = 0 → PX X z ≠ 0 := fun X h h' => hz (disc_of_critical _ _ h h')
  have h01 : r ≠ s := fun e => hd r (by rw [hP]; ring) (by rw [hPX, ← e]; ring)
  have h02 : r ≠ -(z + 1) - r - s := fun e => hd r (by rw [hP]; ring) (by rw [hPX, ← e]; ring)
  have h12 : s ≠ -(z + 1) - r - s := fun e => hd s (by rw [hP]; ring) (by rw [hPX, ← e]; ring)
  refine ⟨⟨![r, s, -(z + 1) - r - s], fun i j h => ?_⟩, hP⟩
  fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; revert h; simp_all [eq_comm])

/-- Two orders of the roots differ by a permutation. -/
lemma exists_perm {x y : confSet 3} {z : ℂ} (hx : IsRoots x z) (hy : IsRoots y z) :
    ∃ π, y = permC π x := by
  have h : ∀ i, ∃ j, y.1 i = x.1 j := fun i => by
    have := (hx (y.1 i)).symm.trans (hy.root i)
    rcases mul_eq_zero.mp this with h' | h'
    · rcases mul_eq_zero.mp h' with h' | h'
      · exact ⟨0, sub_eq_zero.mp h'⟩
      · exact ⟨1, sub_eq_zero.mp h'⟩
    · exact ⟨2, sub_eq_zero.mp h'⟩
  choose f hf using h
  have hinj : Function.Injective f := fun i j e => y.2 (by rw [hf, hf, e])
  exact ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.mp hinj),
    Subtype.ext (funext fun i => hf i)⟩

/-- The covering of the base by the roots. -/
lemma cov : IsCoveringMap ({z : ℂ | Δ z ≠ 0}.restrictPreimage fun e : Curve => e.1.2) :=
  isCoveringMapOn_root.isCoveringMap_restrictPreimage

/-- The point of the covering given by a root. -/
def pt {x : confSet 3} {z : Base} (h : IsRoots x z) (i : Fin 3) :
    (fun e : Curve => e.1.2) ⁻¹' {z : ℂ | Δ z ≠ 0} :=
  ⟨⟨(x.1 i, z.1), h.root i⟩, z.2⟩

/-- **The roots move continuously along every path.** -/
theorem exists_lift {z z' : Base} (γ : Path z z') {x : confSet 3} (hx : IsRoots x z) :
    ∃ (y : confSet 3) (Γ : Path x y), ∀ t, IsRoots (Γ t) (γ t) := by
  choose G hG hG0 using fun i : Fin 3 =>
    cov.exists_path_lifts γ.toContinuousMap (pt hx i) (by rw [Path.coe_toContinuousMap, γ.source]; rfl)
  have hz : ∀ i t, (G i t).1.1.2 = (γ t).1 := fun i t => congrArg Subtype.val (congrFun (hG i) t)
  have hinj : ∀ t, Function.Injective fun i => (G i t).1.1.1 := fun t i j e => by
    have h1 : G i t = G j t :=
      Subtype.ext (Subtype.ext (Prod.ext e ((hz i t).trans (hz j t).symm)))
    have h2 := cov.eq_of_comp_eq (G i).continuous (G j).continuous ((hG i).trans (hG j).symm) t h1
    have h3 := congrFun h2 0
    rw [hG0, hG0] at h3
    exact x.2 (congrArg (fun e => e.1.1.1) h3)
  let Γ : Path x ⟨_, hinj 1⟩ :=
    { toFun := fun t => ⟨fun i => (G i t).1.1.1, hinj t⟩
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
        exact continuous_fst.comp (continuous_subtype_val.comp
          (continuous_subtype_val.comp (G i).continuous))
      source' := Subtype.ext (funext fun i => by
        change (G i 0).1.1.1 = _
        rw [hG0]; rfl)
      target' := rfl }
  refine ⟨_, Γ, fun t => isRoots_of_root fun i => ?_⟩
  have := (G i t).1.2
  rw [hz i t] at this
  exact this

end QOU.Mass.RootHalfTurn
