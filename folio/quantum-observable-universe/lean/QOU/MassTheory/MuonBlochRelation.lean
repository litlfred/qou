/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MuonLeptonRelation
import QOU.MassTheory.PreArchimedeanBloch

/-!
# QOU.MassTheory.MuonBlochRelation — the muon premise before the archimedean step

Owner card 2026-12-15 ("Yes: Bloch class + restated premise", thread "Build the muon premise
instance"), after the owner's "archimedian limit? Vol(4_1) pre-archimedan" and "motivic approach?".

`conj:muon-lepton-relation` states `m_μ / m_e = Vol(4₁) / ħ_q²` with `Vol(4₁)` a real number. A ring
mass lies in `ℚ(q)`, so the relation as stated mixes a ring element with a transcendental period.
Here the period is replaced by its pre-archimedean source, the Bloch class of the figure-eight
complement, `fig8Class ζ = 2[ζ] ∈ B(F)` with `ζ² − ζ + 1 = 0` (`fig8Class_mem_blochGroup`,
ring-level, in `PreArchimedeanBloch`). The restated premise lives in a commutative
`K`-algebra `E` that receives Bloch classes through an additive map `ι : P(F) →+ E`:

  `ħ_q² · μ = m_e · ι (2[ζ])`     (`MuonBlochRelation`, scalars through `algebraMap K E`)

with `μ ∈ E` the pre-archimedean muon mass. Nothing here is archimedean:

* `MuonBlochRelation.toLeptonRelation`: every additive readout `reg : E →+ K` commuting with the
  scalars of `K` turns the
  restated premise into `MuonLeptonRelation q (reg (ι (2[ζ]))) (reg μ) m_e`. The volume is the
  readout of the Bloch class, applied once, at the end.
* `MuonBlochRelation.of_leptonRelation`: conversely, in `E = K` with `ι` given, the numeric relation
  with `v = ι (2[ζ])` is the restated premise. So the restatement loses nothing.
* `muonBlochRelation_of_isUnit`: whenever `ħ_q` is a unit the relation has a solution for every `ζ`
  and `ι` (non-vacuity; `muonBlochRelation_consistent` is the `q = 2` model over `ℚ`). No global
  instance is declared.

The archimedean step is the Bloch–Wigner regulator `D : P(ℂ) →+ ℝ` at `ζ = e^{iπ/3}`, where
`D (2[ζ]) = 2·Cl₂(π/3) = Vol(4₁)` (`regulator_fig8Class`, under `QOU/Transcendental/`); taking
`E = K = ℝ`, `ι = D` and `reg = id` gives back `conj:muon-lepton-relation` verbatim. This file does not import it.

What stays a hypothesis: that the muon carries the Bloch class of its connector `g = μe⁻¹`
(rem:vol41-from-connector), with the factor `ħ_q⁻²`. No instance is declared; no measured value
is used.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [zagier-dilogarithm] Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics, and Geometry II (2007) 3-65.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MuonRelation

open QOU.Archimedean.PreArchimedeanBloch

section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
variable {K : Type*} [CommRing K] {E : Type*} [CommRing E] [Algebra K E]

/-- **Conjecture (no instance): the muon premise before the archimedean step.** The
pre-archimedean muon mass `μ ∈ E` satisfies `ħ_q² · μ = m_e · ι (2[ζ])`, where `2[ζ]`
(`ζ² − ζ + 1 = 0`) is the Bloch class of the figure-eight complement and the scalars act through
`algebraMap K E`. -/
class MuonBlochRelation (q mE : K) (ζ : F) (ι : PreBloch F →+ E) (μ : E) : Prop where
  /-- `ħ_q` is a unit. -/
  hbar_unit : IsUnit (hbarQ q)
  /-- `ζ` is a root of the sixth cyclotomic polynomial, so `2[ζ] ∈ B(F)`. -/
  phi6 : ζ ^ 2 - ζ + 1 = 0
  /-- The relation, with the Bloch class in place of the volume. -/
  relation : algebraMap K E (hbarQ q ^ 2) * μ = algebraMap K E mE * ι (fig8Class ζ)

/-- Under the restated premise the class on the right is a Bloch class (`B(F)`, ring-level). -/
theorem MuonBlochRelation.fig8_mem {q mE : K} {ζ : F} {ι : PreBloch F →+ E} {μ : E}
    (h : MuonBlochRelation q mE ζ ι μ) : fig8Class ζ ∈ BlochGroup F :=
  fig8Class_mem_blochGroup h.phi6

/-- **Readout.** Every additive readout `reg : E →+ K` that commutes with the scalars of `K`
sends the restated premise to the numeric lepton relation, with volume `reg (ι (2[ζ]))` and muon
mass `reg μ`. -/
theorem MuonBlochRelation.toLeptonRelation {q mE : K} {ζ : F} {ι : PreBloch F →+ E} {μ : E}
    (h : MuonBlochRelation q mE ζ ι μ) (reg : E →+ K)
    (hreg : ∀ (k : K) (x : E), reg (algebraMap K E k * x) = k * reg x) :
    MuonLeptonRelation q (reg (ι (fig8Class ζ))) (reg μ) mE where
  hbar_unit := h.hbar_unit
  relation := by
    have hu := h.hbar_unit.pow 2
    have e : hbarQ q ^ 2 * reg μ = mE * reg (ι (fig8Class ζ)) := by
      rw [← hreg, ← hreg, h.relation]
    calc reg μ = Ring.inverse (hbarQ q ^ 2) * (hbarQ q ^ 2 * reg μ) := by
          rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]
      _ = mE * reg (ι (fig8Class ζ)) * Ring.inverse (hbarQ q ^ 2) := by rw [e]; ring

/-- **Nothing is lost.** In `E = K`, the numeric relation with volume `ι (2[ζ])` is the restated
premise. -/
theorem MuonBlochRelation.of_leptonRelation {q mE mMu : K} {ζ : F} {ι : PreBloch F →+ K}
    (hζ : ζ ^ 2 - ζ + 1 = 0) (h : MuonLeptonRelation q (ι (fig8Class ζ)) mMu mE) :
    MuonBlochRelation q mE ζ ι mMu where
  hbar_unit := h.hbar_unit
  phi6 := hζ
  relation := by
    simp only [Algebra.algebraMap_self, RingHom.id_apply]
    exact (hbar_sq_mul_mMu (h := h)).trans (mul_comm _ _)

/-- **Consistency, in general.** Whenever `ħ_q` is a unit and `ζ² − ζ + 1 = 0`, every class map
`ι` admits a solution, `μ = ħ_q⁻² m_e · ι (2[ζ])`. This defines `μ` from the class, which is what
the conjecture asserts and does not prove; it shows only that the relation is not contradictory. -/
theorem muonBlochRelation_of_isUnit {q mE : K} {ζ : F} (ι : PreBloch F →+ E)
    (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0) :
    MuonBlochRelation q mE ζ ι (algebraMap K E (Ring.inverse (hbarQ q ^ 2) * mE) * ι (fig8Class ζ)) where
  hbar_unit := hu
  phi6 := hζ
  relation := by
    rw [← mul_assoc, ← map_mul, ← mul_assoc, Ring.mul_inverse_cancel _ (hu.pow 2), one_mul]

/-- **Bundled pre-archimedean muon–lepton relation**
(`prop:muon-lepton-relation-pre-archimedean`):
1. *Readout:* every `K`-homogeneous additive readout `reg : E →+ K` sends `MuonBlochRelation` to
   `MuonLeptonRelation` with volume `reg (ι (2[ζ]))`;
2. *Nothing is lost:* for `E = K` and `ζ² - ζ + 1 = 0`, `MuonLeptonRelation` with volume
   `ι (2[ζ])` holds if and only if `MuonBlochRelation` holds;
3. *Consistency:* whenever `ħ_q` is a unit and `ζ² - ζ + 1 = 0`,
   `μ = ħ_q⁻² m_e · ι (2[ζ])` satisfies `MuonBlochRelation`. -/
theorem muon_lepton_relation_pre_archimedean (q mE : K) (ζ : F) :
    (∀ (ι : PreBloch F →+ E) (μ : E),
      MuonBlochRelation q mE ζ ι μ →
      ∀ (reg : E →+ K),
        (∀ (k : K) (x : E), reg (algebraMap K E k * x) = k * reg x) →
        MuonLeptonRelation q (reg (ι (fig8Class ζ))) (reg μ) mE) ∧
    (ζ ^ 2 - ζ + 1 = 0 →
      ∀ (ι : PreBloch F →+ K) (mMu : K),
        MuonLeptonRelation q (ι (fig8Class ζ)) mMu mE ↔ MuonBlochRelation q mE ζ ι mMu) ∧
    (IsUnit (hbarQ q) → ζ ^ 2 - ζ + 1 = 0 →
      ∀ (ι : PreBloch F →+ E),
        MuonBlochRelation q mE ζ ι
          (algebraMap K E (Ring.inverse (hbarQ q ^ 2) * mE) * ι (fig8Class ζ))) := by
  refine ⟨fun ι μ h reg hreg => h.toLeptonRelation reg hreg,
    fun hζ ι mMu => ⟨MuonBlochRelation.of_leptonRelation hζ, fun h => ?_⟩,
    fun hu hζ ι => muonBlochRelation_of_isUnit ι hu hζ⟩
  simpa using h.toLeptonRelation (AddMonoidHom.id K) (fun k x => by simp)

end

/-- **Non-vacuity.** For any `ζ` with `ζ² − ζ + 1 = 0` and any class map `ι` into `ℚ`, the
class has a model at `q = 2` (`ħ_q = 1/2`), with `μ = 4 · ι (2[ζ])`. This is consistency only: the
model defines `μ` from the class, which is what the conjecture asserts and does not prove. -/
theorem muonBlochRelation_consistent {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    {ζ : F} (hζ : ζ ^ 2 - ζ + 1 = 0) (ι : PreBloch F →+ ℚ) :
    MuonBlochRelation (2 : ℚ) (1 : ℚ) ζ ι (4 * ι (fig8Class ζ)) where
  hbar_unit := by
    unfold hbarQ
    rw [Ring.inverse_eq_inv']
    exact isUnit_iff_ne_zero.mpr (by norm_num)
  phi6 := hζ
  relation := by
    simp only [Algebra.algebraMap_self, RingHom.id_apply]
    unfold hbarQ
    rw [Ring.inverse_eq_inv']
    ring

end QOU.MassTheory.MuonRelation
