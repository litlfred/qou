import CompactQuantumMetrics.DatumStrand
import QOU.StandardModel.StandardModelObservable

/-!
# The Standard Model in a quantum observable universe with its strands

`exists_standardModel`: over any field with a unit `s` no positive power of which is `1`, there is a datum with two strands of
degrees two and three and whole charges, such that

* its model satisfies W0 and W1 of `def:quantum-observable-universe` (`Observability`);
* every strand `D.Y j` satisfies N0, N1, N2, W2 and W3 of `def:fundamental-object`, in its degree and with the scalar of its
  exterior powers (`FundamentalStrand`); these include the two strands in the axioms below;
* the axioms of `def:standard-model` hold (`Axioms`).
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open QOU.QuantumUniverse QOU.AlgebraicSubstrate.OqMat QOU.Core.FunctorialModels MathlibExt.Noether

universe u

namespace QOU.StandardModel

open StrandGrid

variable {K : Type u} [CommRing K]

/-- **The Standard Model axioms hold in a quantum observable universe, whose strands satisfy the axioms of a fundamental
strand.** -/
theorem exists_standardModel (hK : IsField K) (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    ∃ D : UniverseDatum K, Observability D.model ∧
      (∀ j, ∃ S : FundamentalStrand D.model.transcribe D.model.fibre (show D.model.base.C from D.Y j),
        S.degree = (D.strand j).k ∧ S.crossing = (D.strand j).antiScalar) ∧
      ∃ (i j : Fin D.n) (g : D.G) (M : Fin 3 → Position → D.Cat), (D.strand i).k = 2 ∧ (D.strand j).k = 3 ∧
        Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
          (-2 * k) (3 * k) 3 M := by
  have hu : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1) := fun m hm =>
    let ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 (hs m hm))
    .of_mul_eq_one b hb
  have : Nontrivial K := hK.nontrivial
  have : IsDomain K := hK.isDomain
  let D := unitDatum s ![2, 3] (by decide)
  have hg : ∀ m : ℕ, 0 < m → ((D.χ ⟨.ofAdd 1⟩ ⟨.ofAdd 1⟩ : K) ^ 2) ^ m ≠ 1 := fun m hm => by
    change (((s ^ ((1 : ℤ) * 1) : Kˣ) : K) ^ 2) ^ m ≠ 1
    rw [_root_.mul_one, zpow_one, ← pow_mul]
    exact hs _ (Nat.mul_pos two_pos hm)
  have g : ∀ j, (D.strand j).Generic := fun j => unitStrand_generic s hu _
  obtain ⟨⟨M, hM⟩, hO⟩ := axioms_and_observability hK D (fun l => qIntNeZero_unitStrand s hs _)
    (i := (0 : Fin 2)) (j := (1 : Fin 2)) (show (0 : Fin 2) ≠ 1 by decide) rfl rfl (g _) (g _) ⟨.ofAdd 1⟩ hg hk
  exact ⟨D, hO, fun j => D.exists_fundamentalStrand_model j (g j).regular, (0 : Fin 2), (1 : Fin 2), ⟨.ofAdd 1⟩, M, rfl, rfl, hM⟩

end QOU.StandardModel
