/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MuonBlochRelation

/-!
# QOU.MassTheory.ProtonBlochRelation — the proton identity before the archimedean step

Owner, 2026-12-15 (thread "Plan the attack on the proton mass law"): "go" on the card option
"Restate small, then attack", after asking whether to restate the proton law in terms of the cone
sum and the Bloch class, as the muon premise was restated in `MuonBlochRelation`.

The proton identity (`conj:proton-borromean-assembly`) reads

  `m_p / m_e = 2 · Vol(4₁) / ħ_q² · F_Bor(q) − 12`,

with `Vol(4₁)` a real number. Here `2 · Vol(4₁)` is replaced by its pre-archimedean source: the
class `letterClass ζ = 2 • 2[ζ] = 4[ζ] ∈ B(F)` (`ζ² − ζ + 1 = 0`). The regular shape `ζ` solves
the gluing equations of the mapping torus `M_V` (census `m203`) of the letter `V = σ₁σ₂⁻¹`, on all
four of its tetrahedra (`MappingTorusLetterVolume.gluing_holds`), so `4[ζ]` is the class of that
triangulation and its regulator is `Vol(M_V) = 2 · Vol(4₁)`. The restated identity lives in a
commutative `K`-algebra `E` that receives Bloch classes through an additive map `ι : P(F) →+ E`:

  `ħ_q² · π = m_e · (F_Bor · ι (4[ζ]) − 12 ħ_q²)`     (`ProtonBlochRelation`)

with `π ∈ E` the pre-archimedean proton mass and `F_Bor ∈ K` the Borromean observable. Nothing
here is archimedean:

* `ProtonBlochRelation.toProtonIdentity` (readout): every additive readout `reg : E →+ K` that
  commutes with the scalars of `K` turns the restated identity into the numeric identity
  `reg π = m_e · v · F_Bor · ħ_q⁻² − 12 m_e` with `v = reg (ι (4[ζ]))`, the readout of the class,
  applied once, at the end.
* `ProtonBlochRelation.of_protonIdentity` (nothing lost): conversely, in `E = K` the numeric
  identity with `v = ι (4[ζ])` is the restated identity.
* `protonBlochRelation_of_muon` and `ProtonBlochRelation.eq_two_pin` (two-pin elimination at the
  class level): if `μ` satisfies the restated muon premise (`MuonBlochRelation`) with the same `ζ`
  and `ι`, then `π` satisfies the restated proton identity exactly when
  `π = 2 F_Bor · μ − 12 m_e`. So, given the muon premise, the proton identity says nothing more
  than this linear relation; the volume has dropped out.
* `protonBlochRelation_of_isUnit` (consistency) and `protonBlochRelation_consistent` (a model at
  `q = 2` over `ℚ`): the relation is not contradictory. No global instance is declared.

What stays a hypothesis: the factor `F_Bor` (its normaliser `q⁻³` and its sign), the constant `12`
(a fitted input, owner 2026-12-04), and the identification of the mass with the readout of the
class. `F_Bor` is a parameter here, not a definition, and nothing here derives `12`. No measured
value is used.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, ch. 4.
-- Ref: [zagier-dilogarithm] Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics, and Geometry II (2007) 3-65.
-/

namespace QOU.MassTheory.ProtonRelation

open QOU.Archimedean.PreArchimedeanBloch QOU.MassTheory.MuonRelation

section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- The class of the letter's mapping torus `M_V` (`m203`): `4[ζ] = 2 • 2[ζ]`. -/
noncomputable def letterClass (ζ : F) : PreBloch F := 2 • fig8Class ζ

/-- `4[ζ]` is in the Bloch group whenever `ζ² − ζ + 1 = 0`. -/
theorem letterClass_mem_blochGroup {ζ : F} (h : ζ ^ 2 - ζ + 1 = 0) :
    letterClass ζ ∈ BlochGroup F :=
  (BlochGroup F).nsmul_mem (fig8Class_mem_blochGroup h) 2

variable {K : Type*} [CommRing K] {E : Type*} [CommRing E] [Algebra K E]

/-- Under any additive class map, the letter class reads as twice the figure-eight class. -/
theorem map_letterClass (ι : PreBloch F →+ E) (ζ : F) :
    ι (letterClass ζ) = 2 * ι (fig8Class ζ) := by
  rw [letterClass, map_nsmul, nsmul_eq_mul, Nat.cast_ofNat]

/-- **Conjecture (no instance): the proton identity before the archimedean step.** The
pre-archimedean proton mass `π ∈ E` satisfies `ħ_q² · π = m_e · (F_Bor · ι (4[ζ]) − 12 ħ_q²)`,
where `4[ζ]` (`ζ² − ζ + 1 = 0`) is the class of the letter's mapping torus and the scalars act
through `algebraMap K E`. -/
class ProtonBlochRelation (q mE fBor : K) (ζ : F) (ι : PreBloch F →+ E) (π : E) : Prop where
  /-- `ħ_q` is a unit. -/
  hbar_unit : IsUnit (hbarQ q)
  /-- `ζ` is a root of the sixth cyclotomic polynomial, so `4[ζ] ∈ B(F)`. -/
  phi6 : ζ ^ 2 - ζ + 1 = 0
  /-- The identity, with the class `4[ζ]` in place of `2 · Vol(4₁)`. -/
  relation : algebraMap K E (hbarQ q ^ 2) * π =
    algebraMap K E mE * (algebraMap K E fBor * ι (letterClass ζ) - algebraMap K E (12 * hbarQ q ^ 2))

/-- Under the restated identity the class on the right is a Bloch class. -/
theorem ProtonBlochRelation.letter_mem {q mE fBor : K} {ζ : F} {ι : PreBloch F →+ E} {π : E}
    (h : ProtonBlochRelation q mE fBor ζ ι π) : letterClass ζ ∈ BlochGroup F :=
  letterClass_mem_blochGroup h.phi6

/-- **Readout.** Every additive readout `reg : E →+ K` that commutes with the scalars of `K` and
is unital (`reg 1 = 1`: the weight-0 part is read as itself) sends the restated identity to the
numeric proton identity, with volume `reg (ι (4[ζ]))`. -/
theorem ProtonBlochRelation.toProtonIdentity {q mE fBor : K} {ζ : F} {ι : PreBloch F →+ E}
    {π : E} (h : ProtonBlochRelation q mE fBor ζ ι π) (reg : E →+ K)
    (hreg : ∀ (k : K) (x : E), reg (algebraMap K E k * x) = k * reg x) (hreg1 : reg 1 = 1) :
    reg π = mE * reg (ι (letterClass ζ)) * fBor * Ring.inverse (hbarQ q ^ 2) - 12 * mE := by
  have hc : ∀ k : K, reg (algebraMap K E k) = k := by
    intro k
    have := hreg k 1
    rwa [mul_one, hreg1, mul_one] at this
  have e : hbarQ q ^ 2 * reg π = mE * (fBor * reg (ι (letterClass ζ)) - 12 * hbarQ q ^ 2) := by
    have h1 := congrArg reg h.relation
    rw [hreg, hreg, map_sub, hreg, hc] at h1
    exact h1
  have hinv := Ring.inverse_mul_cancel _ (h.hbar_unit.pow 2)
  calc reg π = Ring.inverse (hbarQ q ^ 2) * (hbarQ q ^ 2 * reg π) := by
        rw [← mul_assoc, hinv, one_mul]
    _ = Ring.inverse (hbarQ q ^ 2) * (mE * (fBor * reg (ι (letterClass ζ)) - 12 * hbarQ q ^ 2)) := by
        rw [e]
    _ = mE * reg (ι (letterClass ζ)) * fBor * Ring.inverse (hbarQ q ^ 2) - 12 * mE := by
        linear_combination (-12 * mE) * hinv

/-- **Nothing is lost.** In `E = K`, the numeric proton identity with volume `ι (4[ζ])` is the
restated identity. -/
theorem ProtonBlochRelation.of_protonIdentity {q mE fBor π : K} {ζ : F} {ι : PreBloch F →+ K}
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0)
    (h : π = mE * ι (letterClass ζ) * fBor * Ring.inverse (hbarQ q ^ 2) - 12 * mE) :
    ProtonBlochRelation q mE fBor ζ ι π where
  hbar_unit := hu
  phi6 := hζ
  relation := by
    simp only [Algebra.algebraMap_self, RingHom.id_apply]
    have hmi := Ring.mul_inverse_cancel _ (hu.pow 2)
    rw [h]
    linear_combination (mE * ι (letterClass ζ) * fBor) * hmi

/-- **Two-pin elimination, class level (one direction).** If `μ` satisfies the restated muon
premise with the same `ζ` and `ι`, then `π = 2 F_Bor · μ − 12 m_e` satisfies the restated proton
identity. -/
theorem protonBlochRelation_of_muon {q mE fBor : K} {ζ : F} {ι : PreBloch F →+ E} {μ : E}
    (hμ : MuonBlochRelation q mE ζ ι μ) :
    ProtonBlochRelation q mE fBor ζ ι
      (algebraMap K E (2 * fBor) * μ - algebraMap K E (12 * mE)) where
  hbar_unit := hμ.hbar_unit
  phi6 := hμ.phi6
  relation := by
    have hm := hμ.relation
    rw [map_letterClass]
    simp only [map_mul, map_pow, map_ofNat] at hm ⊢
    linear_combination (2 * algebraMap K E fBor) * hm

/-- **Two-pin elimination, class level (other direction).** Under both restated premises, with
the same `ζ` and `ι`, the proton mass is `2 F_Bor · μ − 12 m_e`: the class has dropped out. -/
theorem ProtonBlochRelation.eq_two_pin {q mE fBor : K} {ζ : F} {ι : PreBloch F →+ E} {π μ : E}
    (hp : ProtonBlochRelation q mE fBor ζ ι π) (hμ : MuonBlochRelation q mE ζ ι μ) :
    π = algebraMap K E (2 * fBor) * μ - algebraMap K E (12 * mE) := by
  have hU : IsUnit (algebraMap K E (hbarQ q ^ 2)) := (hp.hbar_unit.pow 2).map (algebraMap K E)
  apply hU.mul_left_cancel
  have hr := hp.relation
  have hm := hμ.relation
  rw [map_letterClass] at hr
  simp only [map_mul, map_pow, map_ofNat] at hr hm ⊢
  linear_combination hr - 2 * algebraMap K E fBor * hm

/-- **Consistency, in general.** Whenever `ħ_q` is a unit and `ζ² − ζ + 1 = 0`, every class map
`ι` and every `F_Bor` admit a solution, built from the muon solution `μ = ħ_q⁻² m_e · ι (2[ζ])`.
This defines `π` from the class; it shows only that the relation is not contradictory. -/
theorem protonBlochRelation_of_isUnit {q mE : K} (fBor : K) {ζ : F} (ι : PreBloch F →+ E)
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0) :
    ProtonBlochRelation q mE fBor ζ ι
      (algebraMap K E (2 * fBor) *
          (algebraMap K E (Ring.inverse (hbarQ q ^ 2) * mE) * ι (fig8Class ζ)) -
        algebraMap K E (12 * mE)) :=
  protonBlochRelation_of_muon (muonBlochRelation_of_isUnit ι hu hζ)

end

/-- **Non-vacuity.** For any `ζ` with `ζ² − ζ + 1 = 0`, any class map `ι` into `ℚ` and any
`F_Bor`, the class has a model at `q = 2` (`ħ_q = 1/2`), `m_e = 1`, with
`π = 2 F_Bor · 4 ι (2[ζ]) − 12`. Consistency only: the model defines `π` from the class. -/
theorem protonBlochRelation_consistent {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    {ζ : F} (hζ : ζ ^ 2 - ζ + 1 = 0) (ι : PreBloch F →+ ℚ) (fBor : ℚ) :
    ProtonBlochRelation (2 : ℚ) (1 : ℚ) fBor ζ ι
      (algebraMap ℚ ℚ (2 * fBor) * (4 * ι (fig8Class ζ)) - algebraMap ℚ ℚ (12 * 1)) :=
  protonBlochRelation_of_muon (muonBlochRelation_consistent hζ ι)

end QOU.MassTheory.ProtonRelation
