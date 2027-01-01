import MathlibExt.JointVolumeForm.Laws

/-!
# The volume form of a sum of two strands

LaTeX label: `thm:volume-form-of-a-sum`
-/

set_option autoImplicit false

open MathlibExt.VolumeFormAction MathlibExt.JointVolumeForm

namespace QOU.DynamicsOfTheVacuum

/-- **The volume form of a sum.** Let `ω` and `η` be forms of degrees `k` and `l` on the letters `X`
and `Y`, each with every letter among its left partials, and let the crossing `c` slide through both.
Let `Ω` be all interleavings of `ω` and `η`, with a factor `-c` for each crossing.

1. `Ω` has degree `k + l`, equals `ω ⊗ η` on sorted words, and obeys the crossing rule of `-c`.
2. Its laws are the laws of `ω`, the laws of `η` and `x ⊗ y - c (x ⊗ y)`.
3. Its points are a point of `ω` and a point of `η` whose letters cross by `c`.
4. A form that obeys the crossing rule and is `m (ω ⊗ η)` on sorted words is `m Ω`.
5. If `k` and `l` are coprime and `s c` slides through both forms too, then `s = 1`.
6. The plain exchange of letters slides through every pair of forms. -/
theorem volume_form_of_a_sum {R X Y : Type*} [CommRing R] [Fintype X] [Fintype Y] [DecidableEq X]
    [DecidableEq Y] [Nonempty X] [Nonempty Y] (c : X → Y → Y → X → R) (ω : List X → R)
    (η : List Y → R) {k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l) (h : Slides c 1 1 ω η) (hω : Deg k ω)
    (hη : Deg l η) (hX : ∀ x, single [x] ∈ L ω k 1) (hY : ∀ y, single [y] ∈ L η l 1) :
    (Deg (k + l) (joint (fun x y y' x' => -c x y y' x') ω η) ∧
      (∀ a b, joint (fun x y y' x' => -c x y y' x') ω η (a.map .inl ++ b.map .inr) = ω a * η b) ∧
      Crosses (fun x y y' x' => -c x y y' x') (joint (fun x y y' x' => -c x y y' x') ω η)) ∧
    P (joint (fun x y y' x' => -c x y y' x') ω η) (k + l) 2 = laws c ω η k l ∧
    (∀ {B : Type*} [Ring B] [Algebra R B] (z : X ⊕ Y → B),
      Holds (joint (fun x y y' x' => -c x y y' x') ω η) (k + l) z 2 ↔
        Holds ω k (fun x => z (.inl x)) 2 ∧ Holds η l (fun y => z (.inr y)) 2 ∧
        ∀ x₀ y₀, z (.inl x₀) * z (.inr y₀)
          = ∑ y, ∑ x, c x₀ y₀ y x • (z (.inr y) * z (.inl x))) ∧
    (∀ (t : List (X ⊕ Y) → R) (m : R), Crosses (fun x y y' x' => -c x y y' x') t →
      (∀ a b, t (a.map .inl ++ b.map .inr) = m * (ω a * η b)) →
      t = m • joint (fun x y y' x' => -c x y y' x') ω η) ∧
    (k.Coprime l → ∀ s : R, Slides (fun x y y' x' => s * c x y y' x') 1 1 ω η → s = 1) ∧
    ∀ (ω' : List X → R) (η' : List Y → R), Slides (flip : X → Y → Y → X → R) 1 1 ω' η' :=
  have hn := h.neg hω hη
  ⟨⟨joint_deg hω hη, fun a b => inter_sorted _ _ a b, inter_crosses _ _⟩,
    P_joint_two hk hl hn hω hη hX hY, fun z => holds_joint_iff hk hl hn hω hη hX hY z,
    fun _ _ ht hs => eq_smul_joint ht hs,
    fun hkl _ hs => phase_eq_one hkl h hs hω hη (fun _ => eq_zero_of_smul hX)
      (fun _ => eq_zero_of_smul hY), slides_flip⟩

end QOU.DynamicsOfTheVacuum
