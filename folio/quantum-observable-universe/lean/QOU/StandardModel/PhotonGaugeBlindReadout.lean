/-
  Trace readouts of a photon are blind to its conjugation gauge.

  `def:photon` is `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`. `PhotonVertexConjugacyGauge` shows, in
  any group with the braid relation, that the half twist `Δ = σ₀σ₁σ₀` swaps `σ₀` and `σ₁` and
  that the four neutral vertices are one conjugacy class. `HeckeH3Model.mirror_not_mem_W` shows
  that the image `σ₁σ₀⁻¹` of the vertex under `Ad(Δ)` is not in `W = span{σ₀, σ₁, V}`. So the
  plane `1 + W` is not stable under conjugation: only its conjugacy class is intrinsic.

  This file shows what every trace readout sees of that gauge. Let `τ : A → R` be any additive,
  `R`-homogeneous map (`τ(x + y) = τ x + τ y`, `τ(r • x) = r * τ x`) with `τ(xy) = τ(yx)` (the Markov trace, a pivotal trace, any character). Then:

  * `trace_conj_unit`: `τ(u x u⁻¹) = τ(x)` for every unit `u`;
  * `delta_conj_photon`: `Δ γ(φ₀, φ₁, φ₀₁) Δ⁻¹ = 1 + φ₀σ₁ + φ₁σ₀ + φ₀₁·σ₁σ₀⁻¹`, so conjugation
    swaps the two crossing weights and replaces the vertex by its mirror;
  * `trace_s0_eq_s1`: `τ(σ₀) = τ(σ₁)`;
  * `trace_vertex_gauge`: `τ` takes one value on the four neutral vertices `σ₀σ₁⁻¹`,
    `σ₁σ₀⁻¹`, `σ₀⁻¹σ₁`, `σ₁⁻¹σ₀`;
  * `trace_photon_swap`, `trace_photon_vertex_gauge`: hence `τ(γ(φ₀, φ₁, φ₀₁)) = τ(γ(φ₁, φ₀, φ₀₁))`,
    and replacing the vertex by any of the four neutral vertices leaves `τ ∘ γ` unchanged.

  Everything holds in any algebra over a commutative ring `R` whose elements `a = σ₀`, `b = σ₁`
  satisfy the `H₃(q)` relations (`HeckeH3Rel`), with `h = q − q⁻¹` (§7c). No field, no order and
  no numerical value of `q` enters.

  -- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §1.3 (Garside element)
  -- Ref: [leitner2026] def:photon, prop:photon-gauge-blind-readout
-/
import QOU.StandardModel.HeckeH3Model
import QOU.StandardModel.PhotonVertexConjugacyGauge
import QOU.MassTheory.BorromeanPhotonFactorisation

set_option autoImplicit false

namespace QOU.StandardModel.PhotonGaugeBlindReadout

open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)
open QOU.Photon (photon Colour)

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

section Trace

omit [CommRing R] [Algebra R A] in
/-- **A cyclic trace is a class function on units.** -/
theorem trace_conj_unit (τ : A → R) (hτ : ∀ x y : A, τ (x * y) = τ (y * x)) (u : Aˣ)
    (x : A) : τ ((u : A) * x * ((u⁻¹ : Aˣ) : A)) = τ x := by
  rw [hτ, ← mul_assoc, Units.inv_mul, one_mul]

omit [CommRing R] [Algebra R A] in
/-- A cyclic trace takes one value on a conjugacy class of units. -/
theorem trace_eq_of_isConj (τ : A → R) (hτ : ∀ x y : A, τ (x * y) = τ (y * x))
    {u v : Aˣ} (huv : IsConj u v) : τ (u : A) = τ (v : A) := by
  obtain ⟨c, rfl⟩ := isConj_iff.mp huv
  simp only [Units.val_mul]
  rw [trace_conj_unit τ hτ c]

end Trace

variable {h : R} {a b : A}

/-- `a − h` is a two-sided inverse of `a`. -/
theorem mul_inv_a (H : HeckeH3Rel h a b) : a * (a - h • 1) = 1 := by
  rw [mul_sub, mul_smul_comm, mul_one, H.quad_a]; abel

theorem inv_mul_a (H : HeckeH3Rel h a b) : (a - h • 1) * a = 1 := by
  rw [sub_mul, smul_mul_assoc, one_mul, H.quad_a]; abel

/-- `a = σ₀` as a unit of `A`, with inverse `a − h`. -/
def unitA (H : HeckeH3Rel h a b) : Aˣ := ⟨a, a - h • 1, mul_inv_a H, inv_mul_a H⟩

@[simp] theorem unitA_val (H : HeckeH3Rel h a b) : (unitA H : A) = a := rfl

/-- The braid relation, read in the group of units. -/
theorem units_braid (H : HeckeH3Rel h a b) :
    unitA H * H.unitB * unitA H = H.unitB * unitA H * H.unitB :=
  Units.ext (by simpa using H.braid)

/-- The half twist `Δ = σ₀σ₁σ₀` as a unit. -/
def delta (H : HeckeH3Rel h a b) : Aˣ :=
  PhotonVertexConjugacyGauge.delta (unitA H) H.unitB

open PhotonVertexConjugacyGauge in
/-- **Conjugation by the half twist moves a photon off `1 + W`.** It swaps the two crossing
weights and replaces the vertex `σ₀σ₁⁻¹` by its mirror `σ₁σ₀⁻¹`, which is not in `W`
(`QOU.HeckeH3Model.mirror_not_mem_W`). -/
theorem delta_conj_photon (H : HeckeH3Rel h a b) (c : Colour R) :
    (delta H : A) * photon a H.unitB c * ((delta H)⁻¹ : Aˣ)
      = 1 + c.phi0 • b + c.phi1 • a + c.phi01 • (b * ((unitA H)⁻¹ : Aˣ)) := by
  have hb := units_braid H
  have e0 := congrArg Units.val (delta_conj_s0 hb)
  have e1 := congrArg Units.val (delta_conj_s1 hb)
  have ev := congrArg Units.val (delta_conj_vertex hb)
  simp only [Units.val_mul, unitA_val, HeckeH3Rel.unitB_val] at e0 e1 ev
  unfold delta
  set D : Aˣ := PhotonVertexConjugacyGauge.delta (unitA H) H.unitB
  have hv : QOU.Photon.vertex a H.unitB
      = ((PhotonVertexConjugacyGauge.vertex (unitA H) H.unitB : Aˣ) : A) := by
    simp [QOU.Photon.vertex, PhotonVertexConjugacyGauge.vertex]
  simp only [photon, mul_add, add_mul, mul_one, Units.mul_inv, mul_smul_comm, smul_mul_assoc,
    HeckeH3Rel.unitB_val]
  rw [e0, e1, hv, ev]

/-- **A cyclic trace does not see the strand reflection:** `τ(σ₀) = τ(σ₁)`. -/
theorem trace_s0_eq_s1 (H : HeckeH3Rel h a b) (τ : A → R)
    (hτ : ∀ x y : A, τ (x * y) = τ (y * x)) : τ a = τ b := by
  have hb := units_braid H
  have e0 := congrArg Units.val (PhotonVertexConjugacyGauge.delta_conj_s0 hb)
  simp only [Units.val_mul, unitA_val, HeckeH3Rel.unitB_val] at e0
  rw [← e0, trace_conj_unit τ hτ]

/-- **The four neutral vertices have one trace.** -/
theorem trace_vertex_gauge (H : HeckeH3Rel h a b) (τ : A → R)
    (hτ : ∀ x y : A, τ (x * y) = τ (y * x)) :
    τ (QOU.Photon.vertex a H.unitB) = τ (b * ((unitA H)⁻¹ : Aˣ)) ∧
    τ (QOU.Photon.vertex a H.unitB) = τ (((unitA H)⁻¹ : Aˣ) * b) ∧
    τ (QOU.Photon.vertex a H.unitB) = τ (((H.unitB)⁻¹ : Aˣ) * a) := by
  have hb := units_braid H
  have hv : QOU.Photon.vertex a H.unitB
      = ((PhotonVertexConjugacyGauge.vertex (unitA H) H.unitB : Aˣ) : A) := by
    simp [QOU.Photon.vertex, PhotonVertexConjugacyGauge.vertex]
  refine ⟨?_, ?_, ?_⟩
  · have := trace_eq_of_isConj τ hτ (PhotonVertexConjugacyGauge.vertex_isConj_flip hb)
    rw [hv, this]; simp
  · have := trace_eq_of_isConj τ hτ (PhotonVertexConjugacyGauge.vertex_isConj_mirror hb)
    rw [hv, this]; simp
  · have := trace_eq_of_isConj τ hτ
      (PhotonVertexConjugacyGauge.vertex_isConj_rotate (unitA H) H.unitB)
    rw [hv, this]; simp

/-- **Trace readouts are symmetric in the two crossing weights:**
`τ(γ(φ₀, φ₁, φ₀₁)) = τ(γ(φ₁, φ₀, φ₀₁))`. -/
theorem trace_photon_swap (H : HeckeH3Rel h a b) (τ : A → R)
    (hτ : ∀ x y : A, τ (x * y) = τ (y * x))
    (hadd : ∀ x y : A, τ (x + y) = τ x + τ y) (hsmul : ∀ (r : R) (x : A), τ (r • x) = r * τ x) (c : Colour R) :
    τ (photon a H.unitB c) = τ (photon a H.unitB ⟨c.phi1, c.phi0, c.phi01⟩) := by
  have hs := trace_s0_eq_s1 H τ hτ
  simp only [photon, hadd, hsmul, HeckeH3Rel.unitB_val, hs]
  ring

/-- **Trace readouts are blind to the choice of neutral vertex.** Replacing `σ₀σ₁⁻¹` in the
photon by its mirror `σ₁σ₀⁻¹` (the image under `Ad(Δ)`) leaves every cyclic trace unchanged;
the same holds for `σ₀⁻¹σ₁` and `σ₁⁻¹σ₀` (`trace_vertex_gauge`). -/
theorem trace_photon_vertex_gauge (H : HeckeH3Rel h a b) (τ : A → R)
    (hτ : ∀ x y : A, τ (x * y) = τ (y * x))
    (hadd : ∀ x y : A, τ (x + y) = τ x + τ y) (hsmul : ∀ (r : R) (x : A), τ (r • x) = r * τ x) (c : Colour R) :
    τ (1 + c.phi0 • a + c.phi1 • b + c.phi01 • (b * ((unitA H)⁻¹ : Aˣ)))
      = τ (photon a H.unitB c) := by
  have hv := (trace_vertex_gauge H τ hτ).1
  simp only [photon, hadd, hsmul, HeckeH3Rel.unitB_val, hv]

/-- In the algebra `H₃(R, q)` itself, that is in any algebra which is universal for the relations,
the mirror vertex `σ₁σ₀⁻¹` is not a combination of `σ₀`, `σ₁` and `σ₀σ₁⁻¹`. -/
theorem mirror_not_mem_W_universal {R : Type*} [CommRing R] [Nontrivial R] {A : Type*} [Ring A]
    [Algebra R A] {h : R} {a b : A} (H : HeckeH3Rel h a b)
    (huniv : ∃ f : A →ₐ[R] QOU.HeckeH3Model.M6 R,
      f a = QOU.HeckeH3Model.heckeL0 h ∧ f b = QOU.HeckeH3Model.heckeL1 h) (c₁ c₂ c₃ : R) :
    b * ((unitA H)⁻¹ : Aˣ) ≠ c₁ • a + c₂ • b + c₃ • (a * ((H.unitB)⁻¹ : Aˣ)) := by
  obtain ⟨f, fa, fb⟩ := huniv
  intro hc
  have e : b * (a - h • 1) = c₁ • a + c₂ • b + c₃ • (a * (b - h • 1)) := hc
  have e' := congrArg f e
  simp only [map_mul, map_add, map_sub, map_smul, map_one, fa, fb] at e'
  exact QOU.HeckeH3Model.mirror_not_mem_W h c₁ c₂ c₃ e'

universe u v

/-- **Trace readouts of a photon are blind to its conjugation gauge**, every item of
`prop:photon-gauge-blind-readout`.
(1) Conjugation by the half twist `Δ` sends the photon with vertex `σ₀σ₁⁻¹` to the one with crossing
weights exchanged and vertex `σ₁σ₀⁻¹`; if `A` is `H₃(R, q)`, the universal algebra for the relations,
and `R` is nontrivial, `σ₁σ₀⁻¹` is not in `W`.
(2) A trace takes one value on `σ₀` and `σ₁`, one value on the four neutral vertices, does not see the
exchange of the crossing weights, and does not see which of the four vertices the photon has. -/
theorem photon_gauge_blind {R : Type u} {A : Type v} [CommRing R] [Ring A] [Algebra R A]
    {h : R} {a b : A} (H : HeckeH3Rel h a b) :
    (((delta H : Aˣ) : A) = a * b * a ∧
      (∀ c : Colour R, (delta H : A) * photon a H.unitB c * ((delta H)⁻¹ : Aˣ)
        = 1 + c.phi0 • b + c.phi1 • a + c.phi01 • (b * ((unitA H)⁻¹ : Aˣ))) ∧
      (Nontrivial R →
        (∀ (B : Type u) [Ring B] [Algebra R B] (x y : B), HeckeH3Rel h x y →
          ∃ f : A →ₐ[R] B, f a = x ∧ f b = y) →
        ∀ c₁ c₂ c₃ : R,
          b * ((unitA H)⁻¹ : Aˣ) ≠ c₁ • a + c₂ • b + c₃ • (a * ((H.unitB)⁻¹ : Aˣ)))) ∧
    ∀ τ : A → R, (∀ x y, τ (x + y) = τ x + τ y) → (∀ (r : R) x, τ (r • x) = r * τ x) →
      (∀ x y, τ (x * y) = τ (y * x)) →
      τ a = τ b ∧
      (∀ v ∈ [b * ((unitA H)⁻¹ : Aˣ), ((unitA H)⁻¹ : Aˣ) * b, ((H.unitB)⁻¹ : Aˣ) * a],
        τ (a * ((H.unitB)⁻¹ : Aˣ)) = τ v ∧
        ∀ c : Colour R, τ (1 + c.phi0 • a + c.phi1 • b + c.phi01 • v) = τ (photon a H.unitB c)) ∧
      ∀ c : Colour R, τ (photon a H.unitB c) = τ (photon a H.unitB ⟨c.phi1, c.phi0, c.phi01⟩) := by
  refine ⟨⟨rfl, delta_conj_photon H, fun _ hu => mirror_not_mem_W_universal H
      (hu _ _ _ (QOU.HeckeH3Model.model_rel h))⟩, fun τ hadd hsmul hτ =>
    ⟨trace_s0_eq_s1 H τ hτ, ?_, trace_photon_swap H τ hτ hadd hsmul⟩⟩
  obtain ⟨h1, h2, h3⟩ := trace_vertex_gauge H τ hτ
  have key : ∀ v : A, τ (QOU.Photon.vertex a H.unitB) = τ v →
      τ (a * ((H.unitB)⁻¹ : Aˣ)) = τ v ∧
      ∀ c : Colour R, τ (1 + c.phi0 • a + c.phi1 • b + c.phi01 • v) = τ (photon a H.unitB c) := by
    intro v hv
    refine ⟨hv, fun c => ?_⟩
    rw [hadd, hsmul, ← hv, ← hsmul, ← hadd]
    rfl
  intro v hv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
  rcases hv with rfl | rfl | rfl
  · exact key _ h1
  · exact key _ h2
  · exact key _ h3

end QOU.StandardModel.PhotonGaugeBlindReadout
