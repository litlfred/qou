import QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-!
# What supplies the triangle-flux condition `Φ = 0` of the strong-CP identification

`ident:strong-cp-nearest-neighbor-su3-coupling` needs every Cayley frame
`U = (I + K)(I - K)⁻¹` of the quark mass matrices `M_q = U_L D_q U_R†` to have `det U = 1`. For a
skew-Hermitian generator `K` this is the vanishing of `Im det(I + K)`, which for zero diagonal is
twice the triangle flux `Φ = Im(z₁₃ · conj(z₁₂ z₂₃))`
(`CkmCyclicSelectionRuleTexture.det_one_add_skew_im_is_triangle_flux`). This file asks which
premise on main supplies `Φ = 0` and builds models that separate the premises.

## Results

1. `selection_supported_im_det_zero` (standard): a generator supported on a `ℤ/5` selection
   rule with one non-zero step `±s` has `Im det(I + K) = 0`, for **any** three charges. No choice
   of coupling line, no labelling of the middle generation and no connectivity is used: `ℤ/5` has
   no triangle for a non-zero step (`zmod5_no_triangle`), so one edge of the generation triangle
   is absent and the flux has a zero factor. So the left-handed half of `Φ = 0` follows from the
   single-step selection rule alone, which `conj:ckm-three-plus-one-lines` contains.
2. `two_step_rule_has_triangle`, `hodge_shape_flux`, `real_steps_flux_zero`,
   `single_step_needed_model` (standard, models over `ℤ`): keep the charges `2, 3, 4` of the
   three-plus-one lines (coupling line `d = 1`) and the Hodge-dual phase shape (down steps real,
   up steps purely imaginary), but allow a second spurion step `±2`. Then all three edges are
   allowed, the down flux still vanishes (real steps), and the up flux is `-a b c`, non-zero for
   non-zero steps. So among the premises on main it is exactly the *single-step* clause that
   supplies `Φ_L = 0`; the Hodge-dual premise does not.
3. `det_one_sub_skew_eq_conj` (standard): `det(I - K) = conj det(I + K)`, so `det U = 1` iff
   `det(I + K)` is real.
4. `right_handed_frame_model` (standard, model over `ℤ`): every premise on main concerns the
   three *left-handed* generations. A right-handed generator with all three edges and purely
   imaginary steps has `det(I - K_R) ≠ det(I + K_R)`, so `det U_R ≠ 1`, while the left-handed
   generators satisfy every premise. Since `arg det M_q = arg det U_L - arg det U_R` for positive
   `D_q`, the right-handed frames are not constrained by anything on main.
5. `cyclic_selection_gives_real_frames` (standard): if the left-handed **and** right-handed
   generators of both sectors are supported on `ℤ/5` single-step selection rules (any charges,
   any non-zero steps), all four `Im det(I + K)` vanish. The right-handed clause is the one
   input that main does not supply.
6. `adj_neg_iff`, `per_generation_charge_gives_rh_rule` (standard): if one `ℤ/5` charge labels a
   whole generation (shared by `Q, u^c` in the `10` and by `d^c, L` in the `5̄` of
   `1 ⊕ 10 ⊕ 5̄`) and the right-handed generator has the same step, the right-handed fields carry
   minus the generation charge, which gives the same selection graph, so the right-handed rule
   follows. This per-generation reading is not stated on main: `conj:ckm-three-plus-one-lines`
   names only the left-handed quark generations.
7. `linking_number_charges_are_three_plus_one` (standard, `decide`): charge = linking number times
   a unit `u` of `ℤ/5` gives exactly the three-plus-one charges `2d, 3d, 4d` with `d = -u` and
   generation 2 in the middle, so the per-generation reading agrees with generation = linking
   number and with the tridiagonal charged-lepton generator of F10. Scope: the Cayley generator of
   the tri-bimaximal factor of F10 has all three off-diagonal entries non-zero (it is real, so its
   flux is zero anyway), so the single-step rule must be read on the Dirac frames of charged
   fermions only, not on the `A₄` neutrino frame.
8. `PerGenerationZ5ChargePremise` (`[Conditional]`, zero instances; `conj:per-generation-z5-charge`,
   owner card 2026-12-25 18:02Z), `per_generation_premise_gives_real_frames`,
   `perGenerationZ5ChargePremise_consistent_int`: the single named input of the strong-CP
   identification.

Ring-first: no `ℝ`, no `ℂ`, no measured input, no proof holes.

-- Ref: [grimus-joshipura-lavoura-tanimoto2004] abelian realisation of texture zeros
-- Ref: [branco-lavoura-mota1989-nni] nearest-neighbour weak basis
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrongCPFluxPremise

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

variable {R : Type*} [CommRing R]

/-- The triangle flux `Φ = Im(z₁₃ · conj(z₁₂ z₂₃))` of a zero-diagonal generator. -/
def flux (z12 z13 z23 : CkmGauss R) : R :=
  (CkmGauss.mul z13 (CkmGauss.conj (CkmGauss.mul z12 z23))).im

theorem flux_z12_zero (z13 z23 : CkmGauss R) : flux CkmGauss.zero z13 z23 = 0 := by
  dsimp [flux, CkmGauss.mul, CkmGauss.conj, CkmGauss.zero]; ring

theorem flux_z13_zero (z12 z23 : CkmGauss R) : flux z12 CkmGauss.zero z23 = 0 := by
  dsimp [flux, CkmGauss.mul, CkmGauss.conj, CkmGauss.zero]; ring

theorem flux_z23_zero (z12 z13 : CkmGauss R) : flux z12 z13 CkmGauss.zero = 0 := by
  dsimp [flux, CkmGauss.mul, CkmGauss.conj, CkmGauss.zero]; ring

/-- `Im det(I + K) = 2 Φ` for a zero-diagonal generator (restated with `flux`). -/
theorem im_det_eq_two_flux (z12 z13 z23 : CkmGauss R) :
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewGeneral3 0 0 0 z12 z13 z23))).im =
      2 * flux z12 z13 z23 := by
  rw [det_one_add_skew_im_is_triangle_flux]; rfl

/-! ## §1. The single-step rule forces `Φ = 0` for any charges -/

/-- **Single-step selection ⇒ real `det(I + K)` (standard).** Any charges in `ℤ/5`, any non-zero
step: the generator has zero diagonal and one edge of the triangle is absent. -/
theorem selection_supported_im_det_zero (s q1 q2 q3 : ZMod 5) (hs : s ≠ 0)
    (d1 d2 d3 : R) (z12 z13 z23 : CkmGauss R)
    (hsel : SelectionSupported s q1 q2 q3 d1 d2 d3 z12 z13 z23) :
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewGeneral3 d1 d2 d3 z12 z13 z23))).im = 0 := by
  obtain ⟨hd1, hd2, hd3, h12, h13, h23⟩ := hsel
  have e1 := hd1 (not_adj_self s q1 hs)
  have e2 := hd2 (not_adj_self s q2 hs)
  have e3 := hd3 (not_adj_self s q3 hs)
  subst e1 e2 e3
  rw [im_det_eq_two_flux]
  by_cases a12 : Adj s q1 q2
  · by_cases a23 : Adj s q2 q3
    · have a13 : ¬ Adj s q1 q3 := fun h => zmod5_no_triangle s q1 q2 q3 hs ⟨a12, a23, h⟩
      rw [h13 a13, flux_z13_zero, mul_zero]
    · rw [h23 a23, flux_z23_zero, mul_zero]
  · rw [h12 a12, flux_z12_zero, mul_zero]

/-! ## §2. The single-step clause is the one that matters (models) -/

/-- Two spurion steps `±s` or `±t`. -/
def Adj2 (s t a b : ZMod 5) : Prop := Adj s a b ∨ Adj t a b

/-- With steps `±1` and `±2`, the three-plus-one charges `2, 3, 4` (coupling line `d = 1`) are
pairwise adjacent: the selection graph is a triangle. -/
theorem two_step_rule_has_triangle :
    Adj2 1 2 (2 : ZMod 5) 3 ∧ Adj2 1 2 (3 : ZMod 5) 4 ∧ Adj2 1 2 (2 : ZMod 5) 4 := by
  unfold Adj2; decide

/-- Hodge-dual phase shape extended to the `1 3` entry (up steps purely imaginary):
`Φ = -a b c`. -/
theorem hodge_shape_flux (a b c : R) :
    flux (⟨0, a⟩ : CkmGauss R) ⟨0, b⟩ ⟨0, c⟩ = -(a * b * c) := by
  dsimp [flux, CkmGauss.mul, CkmGauss.conj]; ring

/-- Real steps (the down sector of the Hodge-dual shape) have zero flux even on a triangle. -/
theorem real_steps_flux_zero (a b c : R) :
    flux (⟨a, 0⟩ : CkmGauss R) ⟨b, 0⟩ ⟨c, 0⟩ = 0 := by
  dsimp [flux, CkmGauss.mul, CkmGauss.conj]; ring

/-- **Model (standard).** Same charges `2, 3, 4`, same Hodge-dual shape (down real, up purely
imaginary, all steps `1`). Under the single-step rule (`s = 1`) the up generator is selection
supported only with `w₁₃ = 0`, and `Im det(I + K_u) = 0`. Under the two-step rule all edges are
allowed, and the up generator `(i, i, i)` has `Im det(I + K_u) = -2` while the down generator
stays real. -/
theorem single_step_needed_model :
    SelectionSupported (1 : ZMod 5) 2 3 4 (0 : ℤ) 0 0 ⟨0, 1⟩ CkmGauss.zero ⟨0, 1⟩ ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 (0 : ℤ) 0 0 ⟨0, 1⟩ CkmGauss.zero ⟨0, 1⟩))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 (0 : ℤ) 0 0 ⟨0, 1⟩ ⟨0, 1⟩ ⟨0, 1⟩))).im = -2 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 (0 : ℤ) 0 0 ⟨1, 0⟩ ⟨1, 0⟩ ⟨1, 0⟩))).im = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, ?_, fun _ => rfl, ?_⟩
    · intro h; exact absurd (by decide : Adj (1 : ZMod 5) 2 3) h
    · intro h; exact absurd (by decide : Adj (1 : ZMod 5) 3 4) h
  · rw [im_det_eq_two_flux, flux_z13_zero, mul_zero]
  · rw [im_det_eq_two_flux, hodge_shape_flux]; norm_num
  · rw [im_det_eq_two_flux, real_steps_flux_zero, mul_zero]

/-! ## §3. Right-handed frames -/

/-- `det(I - K) = conj det(I + K)` for a zero-diagonal skew-Hermitian generator. So the Cayley
frame has `det U = 1` exactly when `det(I + K)` is real. -/
theorem det_one_sub_skew_eq_conj (z12 z13 z23 : CkmGauss R) :
    CkmMat3.det3 (CkmMat3.sub CkmMat3.one3 (skewGeneral3 0 0 0 z12 z13 z23)) =
      CkmGauss.conj (CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewGeneral3 0 0 0 z12 z13 z23))) := by
  ext <;>
    dsimp [CkmMat3.det3, CkmMat3.add, CkmMat3.sub, CkmMat3.one3, skewGeneral3, CkmGauss.add,
      CkmGauss.sub, CkmGauss.mul, CkmGauss.neg, CkmGauss.conj, CkmGauss.one, CkmGauss.zero] <;>
    ring

/-- **Model (standard).** The left-handed generators of the model above satisfy every premise
on main; a right-handed generator `(i, i, i)`, which no premise on main constrains, has
`det(I - K_R) ≠ det(I + K_R)`, so its Cayley frame has `det U_R ≠ 1`. -/
theorem right_handed_frame_model :
    CkmMat3.det3 (CkmMat3.sub CkmMat3.one3 (skewGeneral3 (0 : ℤ) 0 0 ⟨0, 1⟩ ⟨0, 1⟩ ⟨0, 1⟩)) ≠
      CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewGeneral3 (0 : ℤ) 0 0 ⟨0, 1⟩ ⟨0, 1⟩ ⟨0, 1⟩)) := by
  rw [det_one_sub_skew_eq_conj]
  intro h
  have him := congrArg CkmGauss.im h
  rw [im_det_eq_two_flux] at him
  dsimp only [CkmGauss.conj] at him
  rw [im_det_eq_two_flux, hodge_shape_flux] at him
  norm_num at him

/-! ## §4. The one missing input -/

/-- **Cyclic selection on both chiralities ⇒ all four frames real (standard).** Left-handed
charges `q`, right-handed charges `p`, non-zero steps; each of the four generators supported on
its selection rule. Then every `det(I + K)` is real, so every Cayley frame lies in `SU(3)`. The
left-handed clauses are contained in `conj:ckm-three-plus-one-lines`; the right-handed clauses
are not stated anywhere on main. -/
theorem cyclic_selection_gives_real_frames
    (sL sR q1 q2 q3 p1 p2 p3 : ZMod 5) (hsL : sL ≠ 0) (hsR : sR ≠ 0)
    (uL dL uR dR : R × R × R) (zuL zdL zuR zdR : CkmGauss R × CkmGauss R × CkmGauss R)
    (huL : SelectionSupported sL q1 q2 q3 uL.1 uL.2.1 uL.2.2 zuL.1 zuL.2.1 zuL.2.2)
    (hdL : SelectionSupported sL q1 q2 q3 dL.1 dL.2.1 dL.2.2 zdL.1 zdL.2.1 zdL.2.2)
    (huR : SelectionSupported sR p1 p2 p3 uR.1 uR.2.1 uR.2.2 zuR.1 zuR.2.1 zuR.2.2)
    (hdR : SelectionSupported sR p1 p2 p3 dR.1 dR.2.1 dR.2.2 zdR.1 zdR.2.1 zdR.2.2) :
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 uL.1 uL.2.1 uL.2.2 zuL.1 zuL.2.1 zuL.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 dL.1 dL.2.1 dL.2.2 zdL.1 zdL.2.1 zdL.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 uR.1 uR.2.1 uR.2.2 zuR.1 zuR.2.1 zuR.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 dR.1 dR.2.1 dR.2.2 zdR.1 zdR.2.1 zdR.2.2))).im = 0 :=
  ⟨selection_supported_im_det_zero sL q1 q2 q3 hsL _ _ _ _ _ _ huL,
    selection_supported_im_det_zero sL q1 q2 q3 hsL _ _ _ _ _ _ hdL,
    selection_supported_im_det_zero sR p1 p2 p3 hsR _ _ _ _ _ _ huR,
    selection_supported_im_det_zero sR p1 p2 p3 hsR _ _ _ _ _ _ hdR⟩

/-! ## §5. Inheritance through the matter multiplets -/

/-- Adjacency is invariant under negating all charges: a conjugate field (`u^c`, `d^c`) with
charge `q` gives the right-handed field charge `-q` and the same selection graph. -/
theorem adj_neg_iff {G : Type*} [AddCommGroup G] (s a b : G) : Adj s (-a) (-b) ↔ Adj s a b := by
  have e : -a - -b = -(a - b) := by abel
  unfold Adj
  rw [e]
  constructor
  · rintro (h | h)
    · right; rw [← h, neg_neg]
    · left; exact neg_injective h
  · rintro (h | h)
    · right; rw [h]
    · left; rw [h, neg_neg]

/-- **Per-generation charge ⇒ the right-handed rule (standard).** If the right-handed fields of
a generation carry minus the charge of its conjugate field, and the conjugate field carries the
generation charge `q i` (one charge per generation, shared by `Q`, `u^c` in the `10` and by
`d^c`, `L` in the `5̄`), then a right-handed generator with the same step is supported on
exactly the left-handed selection graph, so its `det(I + K)` is real. -/
theorem per_generation_charge_gives_rh_rule (s q1 q2 q3 : ZMod 5) (hs : s ≠ 0)
    (d1 d2 d3 : R) (z12 z13 z23 : CkmGauss R)
    (hsel : SelectionSupported s (-q1) (-q2) (-q3) d1 d2 d3 z12 z13 z23) :
    SelectionSupported s q1 q2 q3 d1 d2 d3 z12 z13 z23 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3 (skewGeneral3 d1 d2 d3 z12 z13 z23))).im = 0 := by
  obtain ⟨h1, h2, h3, h12, h13, h23⟩ := hsel
  have hs' : SelectionSupported s q1 q2 q3 d1 d2 d3 z12 z13 z23 :=
    ⟨fun h => h1 (by rwa [adj_neg_iff]), fun h => h2 (by rwa [adj_neg_iff]),
      fun h => h3 (by rwa [adj_neg_iff]), fun h => h12 (by rwa [adj_neg_iff]),
      fun h => h13 (by rwa [adj_neg_iff]), fun h => h23 (by rwa [adj_neg_iff])⟩
  exact ⟨hs', selection_supported_im_det_zero s q1 q2 q3 hs _ _ _ _ _ _ hs'⟩

/-- **Generation = linking number is consistent with the three-plus-one charges (standard).**
For every unit `u` of `ℤ/5`, the charges `n u` of linking numbers `n = 1, 2, 3` are the
three-plus-one charges `2d, 3d, 4d` of the coupling line `d = -u` (as a set, with generation 2 the
middle line `3d`), and consecutive generations are `±d`-adjacent while generations 1 and 3 are
not. -/
theorem linking_number_charges_are_three_plus_one :
    ∀ u : ZMod 5, u ≠ 0 →
      (u = 4 * (-u) ∧ 2 * u = 3 * (-u) ∧ 3 * u = 2 * (-u)) ∧
      Adj (-u) u (2 * u) ∧ Adj (-u) (2 * u) (3 * u) ∧ ¬ Adj (-u) u (3 * u) := by
  decide

/-! ## §6. `[Conditional]` the per-generation charge premise (zero instances) -/

/-- **`[Conditional]` `PerGenerationZ5ChargePremise` (zero instances;
`conj:per-generation-z5-charge`).** One `ℤ/5` charge `q i` labels each whole generation (`Q`,
`u^c`, `e^c` in the `10` and `d^c`, `L` in the `5̄` of `1 ⊕ 10 ⊕ 5̄`), and every
charged-fermion frame generator is a spurion of one non-zero step `±s`. Left-handed fields carry
`q i`, right-handed fields carry `-q i` (they are conjugates of `u^c`, `d^c`). The neutrino frame
is outside the premise. -/
class PerGenerationZ5ChargePremise {R : Type*} [CommRing R] (q1 q2 q3 s : ZMod 5)
    (uL dL uR dR : R × R × R) (zuL zdL zuR zdR : CkmGauss R × CkmGauss R × CkmGauss R) :
    Prop where
  step_ne_zero : s ≠ 0
  up_left : SelectionSupported s q1 q2 q3 uL.1 uL.2.1 uL.2.2 zuL.1 zuL.2.1 zuL.2.2
  down_left : SelectionSupported s q1 q2 q3 dL.1 dL.2.1 dL.2.2 zdL.1 zdL.2.1 zdL.2.2
  up_right : SelectionSupported s (-q1) (-q2) (-q3) uR.1 uR.2.1 uR.2.2 zuR.1 zuR.2.1 zuR.2.2
  down_right : SelectionSupported s (-q1) (-q2) (-q3) dR.1 dR.2.1 dR.2.2 zdR.1 zdR.2.1 zdR.2.2

/-- **If the per-generation premise holds**, all four charged-quark Cayley frames have real
`det(I + K)`, so all four lie in `SU(3)`. -/
theorem per_generation_premise_gives_real_frames {R : Type*} [CommRing R] (q1 q2 q3 s : ZMod 5)
    (uL dL uR dR : R × R × R) (zuL zdL zuR zdR : CkmGauss R × CkmGauss R × CkmGauss R)
    [h : PerGenerationZ5ChargePremise q1 q2 q3 s uL dL uR dR zuL zdL zuR zdR] :
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 uL.1 uL.2.1 uL.2.2 zuL.1 zuL.2.1 zuL.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 dL.1 dL.2.1 dL.2.2 zdL.1 zdL.2.1 zdL.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 uR.1 uR.2.1 uR.2.2 zuR.1 zuR.2.1 zuR.2.2))).im = 0 ∧
    (CkmMat3.det3 (CkmMat3.add CkmMat3.one3
      (skewGeneral3 dR.1 dR.2.1 dR.2.2 zdR.1 zdR.2.1 zdR.2.2))).im = 0 :=
  ⟨selection_supported_im_det_zero s q1 q2 q3 h.step_ne_zero _ _ _ _ _ _ h.up_left,
    selection_supported_im_det_zero s q1 q2 q3 h.step_ne_zero _ _ _ _ _ _ h.down_left,
    (per_generation_charge_gives_rh_rule s q1 q2 q3 h.step_ne_zero _ _ _ _ _ _ h.up_right).2,
    (per_generation_charge_gives_rh_rule s q1 q2 q3 h.step_ne_zero _ _ _ _ _ _ h.down_right).2⟩

/-- **Consistency witness (standard).** Linking-number charges `1, 2, 3` (`u = 1`), step `1`,
and the nearest-neighbour generator `(i, 0, i)` in all four frames satisfy every field of the
premise over `ℤ`, with non-zero hops. -/
theorem perGenerationZ5ChargePremise_consistent_int :
    PerGenerationZ5ChargePremise (R := ℤ) 1 2 3 1 (0, 0, 0) (0, 0, 0) (0, 0, 0) (0, 0, 0)
      (⟨0, 1⟩, CkmGauss.zero, ⟨0, 1⟩) (⟨0, 1⟩, CkmGauss.zero, ⟨0, 1⟩)
      (⟨0, 1⟩, CkmGauss.zero, ⟨0, 1⟩) (⟨0, 1⟩, CkmGauss.zero, ⟨0, 1⟩) where
  step_ne_zero := by decide
  up_left := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl,
    fun h => absurd (by decide) h, fun _ => rfl, fun h => absurd (by decide) h⟩
  down_left := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl,
    fun h => absurd (by decide) h, fun _ => rfl, fun h => absurd (by decide) h⟩
  up_right := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl,
    fun h => absurd (by decide) h, fun _ => rfl, fun h => absurd (by decide) h⟩
  down_right := ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl,
    fun h => absurd (by decide) h, fun _ => rfl, fun h => absurd (by decide) h⟩

end QOU.StandardModel.StrongCPFluxPremise
