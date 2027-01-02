import MathlibExt.VolumeFormActionChain

/-!
# The volume form as a stationary action

LaTeX label: `thm:volume-form-stationary`
-/

set_option autoImplicit false

open MathlibExt.VolumeFormAction

namespace QOU.QuantumObservableUniverses

/-- **The volume form as a stationary action.** Let `ω` be a form of degree `k ≥ 2` on finitely
many letters, and let `P ω k m` be spanned by its partials of length `m`, taken from both ends.

1. The laws of length `m` hold at a point iff every element of `P ω k (m + 1)` is stationary there.
2. A point passes all `k - 2` stages iff every law of length two holds there, iff it extends to a
   map out of the ring of the form, and that map is unique.
3. The laws do not change when `ω` is multiplied by a unit, and an invertible change of letters
   carries them to the laws of the new form.
4. Every form gives one identity among its partials.
5. If `ω ≠ 0` satisfies `ExactAt` at every length from 2 to `k`, then partials from the left
   suffice, the laws determine `ω` up to a nonzero scalar, and no form of degree `k + 1` obeys the
   laws in every two neighbouring slots.
6. `x³ + y³` and `x³ - y³` have the same laws over `ℤ`, and neither is a multiple of the other.
7. Over a field, if the chain `B_t ⊗ L (m + 1) → B_{t+1} ⊗ L m` of a form `η` is exact, then `η ≠ 0`
   and the condition of item 5 holds. -/
theorem volume_form_stationary {R X : Type*} [CommRing R] [Fintype X] [DecidableEq X]
    (ω : List X → R) {k : ℕ} (hk : 2 ≤ k) :
    (∀ {B : Type*} [Ring B] [Algebra R B] (x : X → B),
      (∀ m < k, Holds ω k x m ↔ ∀ t ∈ P ω k (m + 1), Stationary x m t) ∧
      (Tower ω k x (k - 2) ↔ Holds ω k x 2) ∧
      (Tower ω k x (k - 2) ↔ ∃! φ : FormRing ω k →ₐ[R] B, ∀ a, φ (letter ω k a) = x a) ∧
      ∀ (m : ℕ) (t : List X → R),
        ∑ a, x a * ev x m (win t [a] []) = ∑ a, ev x m (win t [] [a]) * x a) ∧
    (∀ (u : Rˣ) (m : ℕ), P (fun w => (u : R) * ω w) k m = P ω k m) ∧
    (∀ {Y : Type*} [Fintype Y] [DecidableEq Y] (g : X → Y → R) (h : Y → X → R),
      (∀ a b, ∑ c, g a c * h c b = if a = b then 1 else 0) →
      (∀ a b, ∑ c, h a c * g c b = if a = b then 1 else 0) →
      ∀ m, P (chart g ω) k m = (P ω k m).map (chartL g)) ∧
    (Deg k ω → ω ≠ 0 → (∀ m, 2 ≤ m → m ≤ k → ExactAt (L ω k) m) →
      (∀ m, 2 ≤ m → m ≤ k → P ω k m = L ω k m) ∧
      (∀ ω' : List X → R, Deg k ω' → P ω' k 2 = P ω k 2 → ∃ c : R, c ≠ 0 ∧ ω' = c • ω) ∧
      ∀ t : List X → R, Obeys (P ω k 2) (k + 1) t → t = 0) ∧
    (P (cubes (-1)) 3 2 = P (cubes 1) 3 2 ∧
      (¬ ∃ c : ℤ, cubes (-1) = c • cubes 1) ∧ ¬ ∃ c : ℤ, cubes 1 = c • cubes (-1)) ∧
    (∀ {K : Type*} [Field K] (η : List X → K), Deg k η →
      (MathlibExt.RegularRank.formChain η k).Exact k →
      η ≠ 0 ∧ ∀ m, 2 ≤ m → m ≤ k → ExactAt (L η k) m) := by
  have basis : ∀ {K A : Type _} [Field K] [Ring A] [Algebra K A] (x : X → A),
      Nonempty (Module.Basis (Fin _) K (MathlibExt.RegularRank.part K x 2)) :=
    fun x => ⟨Module.finBasis _ _⟩
  refine ⟨fun x => ⟨fun m hm => holds_iff_stationary ω hm x, ?_, ?_, noether_identity x⟩,
    fun u m => P_smul_unit ω u k m, fun g h e e' m => P_chart e e' ω k m, ?_,
    ⟨cubes_same_laws, cubes_not_multiple, cubes_not_multiple'⟩,
    fun η hd hE => ⟨ne_zero_of_exact hE, fun m h _ =>
      let ⟨e⟩ := basis (MathlibExt.RegularRank.FormRing.letter η k)
      exactAt_of_exact e hd hE (by omega)⟩⟩
  · rw [tower_iff_holds ω x _ (by omega), show k - (k - 2) = 2 by omega]
  · exact (existsUnique_hom_iff_tower ω hk x).symm
  · intro hd h0 hE
    have hE' : ∀ m, 2 ≤ m → m < k → ExactAt (L ω k) m := fun m h1 h2 => hE m h1 h2.le
    refine ⟨fun m h1 h2 => P_eq_L hE' hd h1 h2,
      fun ω' hd' h => ne_zero_smul_of_same_laws hk hE' hd hd' h0 h, fun t ht => ?_⟩
    rw [laws_of_exact hk hE' hd] at ht
    exact eq_zero_above hk hE ht

end QOU.QuantumObservableUniverses
