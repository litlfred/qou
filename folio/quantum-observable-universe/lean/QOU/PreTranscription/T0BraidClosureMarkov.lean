import MathlibExt.PivotalTrace
import QOU.PreTranscription.T0VacuumScalars

/-!
# Stage `T0`: braid closure is the categorical trace; Markov moves are trace identities

In a braided pivotal category `C`:

* `braidClosure ρ β` — the closure of `β` under a representation `ρ : G →* Aut Y` (for the braid
  group `B_n` acting on `V^{⊗n}` by braidings) is the right categorical trace `qTrRight (ρ β)`.
* `markov_moves_trace_identities` —
  1. **Markov I**: closure is a class function, `closure (g β g⁻¹) = closure β` (cyclicity);
  2. **partial trace**: the trace of `g : Y ⊗ V ⟶ Y ⊗ V` is the trace of its partial trace over
     `V`, `tr g = tr (ptr_V g)`;
  3. **Markov II**: for `β : X ⊗ V ⟶ X ⊗ V`, the stabilisation `β σ^{±1}` by one braiding with a
     fresh strand `V` has `ptr_V (β σ^{±1}) = β ≫ (X ◁ κ^{±}_V)` with the *curl*
     `κ^{±}_V = ptr_V (β^{±1}_{V,V})` (a Reidemeister-I loop), so
     `tr(β σ^{±1}) = tr(β ≫ X ◁ κ^{±}_V)`; if the curl is a closed diagram `s` acting on `V`,
     `tr(β σ^{±1}) = s ≫ tr β`;
  4. stabilisation with no crossing multiplies by the loop: `tr(β ⊗ 𝟙_V) = tr β ≫ d_V`.

No ground ring, no `q`, no `classical`, no `sorry`, no axioms.

## References

* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. X, XIV.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
* [joyal1993] A. Joyal, R. Street, *Braided tensor categories*, Adv. Math. 102 (1993).
* [markov1936], [alexander1923].
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0BraidClosureMarkov

open CategoryTheory MonoidalCategory MathlibExt MathlibExt.PivotalCategory
open QOU.PreTranscription.T0VacuumScalars

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C]

/-- The **closure** of a group element `β` acting on `Y` through `ρ : G →* Aut Y`: the categorical
trace of `ρ β`.  For the braid group acting on `V^{⊗n}` this is Alexander's closure of the braid,
drawn with nested cups and caps. -/
noncomputable def braidClosure {G : Type w} [Group G] {Y : C} (ρ : G →* Aut Y) (β : G) :
    𝟙_ C ⟶ 𝟙_ C :=
  qTrRight (ρ β).asIso.hom

/-- **Markov I**: the closure is a class function. -/
theorem braidClosure_conj {G : Type w} [Group G] {Y : C} (ρ : G →* Aut Y) (g β : G) :
    braidClosure ρ (g * β * g⁻¹) = braidClosure ρ β := by
  unfold braidClosure
  rw [map_mul, map_mul, map_inv]
  simp only [Aut.Aut_mul_def, Aut.Aut_inv_def, Iso.trans_hom, Iso.symm_hom]
  exact qTrRight_conj ((ρ g).asIso.symm) (ρ β).asIso.hom

/-- The **right partial trace** over the last tensor factor `V`. -/
noncomputable def ptrRight {Y V : C} (g : Y ⊗ V ⟶ Y ⊗ V) : Y ⟶ Y :=
  (ρ_ Y).inv ≫ (Y ◁ η_ V (HasRightDual.rightDual V)) ≫ (α_ Y V _).inv ≫
    (g ▷ HasRightDual.rightDual V) ≫ (α_ Y V _).hom ≫ (Y ◁ pivEv V) ≫ (ρ_ Y).hom

/-- The trace is the trace of the partial trace. -/
theorem qTrRight_eq_qTrRight_ptrRight {Y V : C} (g : Y ⊗ V ⟶ Y ⊗ V) :
    qTrRight g = qTrRight (ptrRight g) := by
  have hco := coev_comp_rightDualIso (HasRightDual.exact (X := Y ⊗ V))
    (tensorExactPairing Y (HasRightDual.rightDual Y) V (HasRightDual.rightDual V))
  have hc : @ExactPairing.coevaluation C _ _ _ _
      (tensorExactPairing Y (HasRightDual.rightDual Y) V (HasRightDual.rightDual V))
      = η_ Y (HasRightDual.rightDual Y) ⊗≫ Y ◁ η_ V (HasRightDual.rightDual V)
          ▷ (HasRightDual.rightDual Y) ⊗≫ 𝟙 _ := rfl
  rw [hc] at hco
  rw [qTrRight_eq_pivEv, pivEv_tensor, ← whisker_exchange_assoc]
  simp only [tensorRightDualIso]
  rw [reassoc_of% hco, qTrRight_eq_pivEv]
  unfold ptrRight
  monoidal

/-- The partial trace is natural in the open strand. -/
theorem ptrRight_whiskerRight_comp {Y V : C} (h : Y ⟶ Y) (g : Y ⊗ V ⟶ Y ⊗ V) :
    ptrRight ((h ▷ V) ≫ g) = h ≫ ptrRight g := by
  calc ptrRight ((h ▷ V) ≫ g)
      = 𝟙 _ ⊗≫ (Y ◁ η_ V (HasRightDual.rightDual V) ≫ h ▷ (V ⊗ HasRightDual.rightDual V))
          ⊗≫ (g ▷ HasRightDual.rightDual V) ⊗≫ (Y ◁ pivEv V) ⊗≫ 𝟙 _ := by
        unfold ptrRight; monoidal
    _ = 𝟙 _ ⊗≫ (h ▷ 𝟙_ C ≫ Y ◁ η_ V (HasRightDual.rightDual V))
          ⊗≫ (g ▷ HasRightDual.rightDual V) ⊗≫ (Y ◁ pivEv V) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]
    _ = h ≫ ptrRight g := by unfold ptrRight; monoidal

/-- The partial trace commutes with whiskering on the left by an untouched strand. -/
theorem ptrRight_whiskerLeft {X V : C} (c : V ⊗ V ⟶ V ⊗ V) :
    ptrRight ((α_ X V V).hom ≫ (X ◁ c) ≫ (α_ X V V).inv) = X ◁ ptrRight c := by
  unfold ptrRight
  monoidal

/-- **Stabilisation** of `β : X ⊗ V ⟶ X ⊗ V` by one crossing `c` with a fresh strand `V`. -/
def stabilise {X V : C} (β : X ⊗ V ⟶ X ⊗ V) (c : V ⊗ V ⟶ V ⊗ V) :
    (X ⊗ V) ⊗ V ⟶ (X ⊗ V) ⊗ V :=
  (β ▷ V) ≫ (α_ X V V).hom ≫ (X ◁ c) ≫ (α_ X V V).inv

/-- **Markov II, open form**: the partial trace of a stabilised braid is the braid followed by the
curl `ptr_V c` on its last strand. -/
theorem ptrRight_stabilise {X V : C} (β : X ⊗ V ⟶ X ⊗ V) (c : V ⊗ V ⟶ V ⊗ V) :
    ptrRight (stabilise β c) = β ≫ (X ◁ ptrRight c) := by
  unfold stabilise
  rw [ptrRight_whiskerRight_comp, ← ptrRight_whiskerLeft]

/-- **Markov moves as identities of the categorical trace.** -/
theorem markov_moves_trace_identities [BraidedCategory C] :
    (∀ {G : Type w} [Group G] {Y : C} (ρ : G →* Aut Y) (g β : G),
      braidClosure ρ (g * β * g⁻¹) = braidClosure ρ β) ∧
    (∀ {Y V : C} (g : Y ⊗ V ⟶ Y ⊗ V), qTrRight g = qTrRight (ptrRight g)) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V),
      qTrRight (stabilise β (β_ V V).hom) = qTrRight (β ≫ (X ◁ ptrRight (β_ V V).hom)) ∧
      qTrRight (stabilise β (β_ V V).inv) = qTrRight (β ≫ (X ◁ ptrRight (β_ V V).inv))) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V) (c : V ⊗ V ⟶ V ⊗ V) (s : 𝟙_ C ⟶ 𝟙_ C),
      ptrRight c = (λ_ V).inv ≫ (s ▷ V) ≫ (λ_ V).hom →
      qTrRight (stabilise β c) = s ≫ qTrRight β) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V),
      qTrRight (β ▷ V) = qTrRight β ≫ qTrRight (𝟙 V)) := by
  refine ⟨fun ρ g β => braidClosure_conj ρ g β, qTrRight_eq_qTrRight_ptrRight, ?_, ?_, ?_⟩
  · intro X V β
    exact ⟨by rw [qTrRight_eq_qTrRight_ptrRight, ptrRight_stabilise],
      by rw [qTrRight_eq_qTrRight_ptrRight, ptrRight_stabilise]⟩
  · intro X V β c s hc
    rw [qTrRight_eq_qTrRight_ptrRight, ptrRight_stabilise, hc,
      ← rightScalar_eq_leftScalar_of_braided V s]
    have hmid : X ◁ ((ρ_ V).inv ≫ (V ◁ s) ≫ (ρ_ V).hom)
        = (ρ_ (X ⊗ V)).inv ≫ ((X ⊗ V) ◁ s) ≫ (ρ_ (X ⊗ V)).hom := by
      monoidal
    rw [hmid, rightScalar_eq_leftScalar_of_braided (X ⊗ V) s]
    have hsl := scalar_slides s β
    rw [← hsl]
    exact qTrRight_leftScalar_comp s β
  · intro X V β
    rw [← tensorHom_id, qTrRight_tensorHom_of_braided]

/-- **`prop:markov-moves-trace-identities`, every item.** (1) The closure is a class function.
(2) The trace is the trace of the partial trace. (3) The partial trace of the stabilisation of `β` by any
`c : V ⊗ V ⟶ V ⊗ V` is `β` followed by the partial trace of `c` on the last strand, so the traces of
the two stabilisations by a crossing are the traces of `β` followed by the two curls. (4) If the partial
trace of `c` is a scalar `s`, the trace of the stabilisation is `s` times the trace of `β`.
(5) Without a crossing the trace is multiplied by the trace of the identity of `V`. -/
theorem markov_moves_every_item [BraidedCategory C] :
    (∀ {G : Type w} [Group G] {Y : C} (ρ : G →* Aut Y) (g β : G),
      braidClosure ρ (g * β * g⁻¹) = braidClosure ρ β) ∧
    (∀ {Y V : C} (g : Y ⊗ V ⟶ Y ⊗ V), qTrRight g = qTrRight (ptrRight g)) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V),
      (∀ c : V ⊗ V ⟶ V ⊗ V, ptrRight (stabilise β c) = β ≫ (X ◁ ptrRight c)) ∧
      qTrRight (stabilise β (β_ V V).hom) = qTrRight (β ≫ (X ◁ ptrRight (β_ V V).hom)) ∧
      qTrRight (stabilise β (β_ V V).inv) = qTrRight (β ≫ (X ◁ ptrRight (β_ V V).inv))) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V) (c : V ⊗ V ⟶ V ⊗ V) (s : 𝟙_ C ⟶ 𝟙_ C),
      ptrRight c = (λ_ V).inv ≫ (s ▷ V) ≫ (λ_ V).hom →
      qTrRight (stabilise β c) = s ≫ qTrRight β) ∧
    (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V),
      qTrRight (β ▷ V) = qTrRight β ≫ qTrRight (𝟙 V)) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := markov_moves_trace_identities.{v, u, w} (C := C)
  exact ⟨h1, h2, fun β => ⟨fun c => ptrRight_stabilise β c, h3 β⟩, h4, h5⟩

end QOU.PreTranscription.T0BraidClosureMarkov
