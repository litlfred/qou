import MathlibExt.QuantumCoordinate.GammaPhi
import MathlibExt.QuantumCoordinate.LoweringOperators
import MathlibExt.QuantumCoordinate.TypeG2PBWFam
import MathlibExt.PBWCrystal.TypeG2Kashiwara

/-!
# `γ = Φ` in type `G₂`

Let `K` be a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units. The words are `1 2 1 2 1 2` and
`2 1 2 1 2 1`, with `1` the long root (Kuniba, Okado and Yamada number the roots in the other order).

* `existsUnique_phi`: the intertwiner `Φ` of the two Fock representations exists and is unique;
* `gamma_eq_phi`: `B'_{b} = ∑_a ⟨b| Φ |a⟩ B_a` for the PBW bases `B` and `B'` of `TypeG2PBW`: the transition matrix of the bases is the matrix of `Φ`;
* `existsUnique_phi'`, `gamma_eq_phi'`: the same with the two words exchanged.

*Idea.* The theorem for two words with PBW bases (`PBWFam.gamma_eq_phi`) needs the braid relation for Lusztig's operators (`T_six`), the PBW bases
(`fam01`, `fam10`) and the operators `E_i` of the Verma modules (`LowOps.of`).

-- Ref: [kuniba-okado-yamada2013] Thm 5, §4.4
-/

set_option autoImplicit false

universe v

namespace MathlibExt.QuantumCoordinate.G2

open QuantumWeight QuantumWeight.PBWCrystal
open QuantumWeight.PBWCrystal.Lusztig (Lab)
open QuantumWeight.PBWCrystal.G2 (cartan B B' coords coords')

variable {K : Type v} [CommRing K] {q : Kˣ}

/-- The operators `E_i` of the Verma modules of type `G₂`. -/
noncomputable def lowOps (n : Fin 2 → ℕ) : LowOps cartan q n := .of (PBWCrystal.G2.serre_bos q) (PBWCrystal.G2.serre_bos q⁻¹) n

variable (G : Gen q)

/-- **`γ = Φ` in type `G₂`**, with the existence and uniqueness of `Φ`. -/
theorem exists_phi : ∃ Φ : (Lab w01 →₀ K) →ₗ[K] (Lab w10 →₀ K), (∀ Ψ, IsPhi G cartan w01 w10 Ψ ↔ Ψ = Φ) ∧
    ∀ a b, (coords (hu G) (unit_br G)).basis.repr (B' q b) a = Φ (ket (eq01 a)) (eq10 b) := by
  obtain ⟨Φ, h1, h2⟩ := (fam01 G).gamma_eq_phi (fam10 G) posDef red10 lowOps fun V _ _ M => T_six M G
  refine ⟨Φ, h1, fun a b => ?_⟩
  rw [← h2]
  simp [fam01, fam10]

theorem exists_phi' : ∃ Φ : (Lab w10 →₀ K) →ₗ[K] (Lab w01 →₀ K), (∀ Ψ, IsPhi G cartan w10 w01 Ψ ↔ Ψ = Φ) ∧
    ∀ a b, (coords' (hu G) (unit_br G)).basis.repr (B q b) a = Φ (ket (eq10 a)) (eq01 b) := by
  obtain ⟨Φ, h1, h2⟩ := (fam10 G).gamma_eq_phi (fam01 G) posDef red01 lowOps fun V _ _ M => (T_six M G).symm
  refine ⟨Φ, h1, fun a b => ?_⟩
  rw [← h2]
  simp [fam01, fam10]

/-- There is exactly one intertwiner `Φ` from the Fock space of `1 2 1 2 1 2` to that of `2 1 2 1 2 1` with `Φ|0⟩ = |0⟩`. -/
theorem existsUnique_phi : ∃! Φ : (Lab w01 →₀ K) →ₗ[K] (Lab w10 →₀ K), IsPhi G cartan w01 w10 Φ := by
  obtain ⟨Φ, h, -⟩ := exists_phi G
  exact ⟨Φ, (h Φ).2 rfl, fun Ψ => (h Ψ).1⟩

/-- There is exactly one intertwiner `Φ` from the Fock space of `2 1 2 1 2 1` to that of `1 2 1 2 1 2` with `Φ|0⟩ = |0⟩`. -/
theorem existsUnique_phi' : ∃! Φ : (Lab w10 →₀ K) →ₗ[K] (Lab w01 →₀ K), IsPhi G cartan w10 w01 Φ := by
  obtain ⟨Φ, h, -⟩ := exists_phi' G
  exact ⟨Φ, (h Φ).2 rfl, fun Ψ => (h Ψ).1⟩

/-- **The theorem of Kuniba, Okado and Yamada in type `G₂`**: the coefficient of `F₁^{(a₁)} F₁₂^{(a₂)} F₁₁₂₂₂^{(a₃)} F₁₂₂^{(a₄)} F₁₂₂₂^{(a₅)} F₂^{(a₆)}` in
`F₂^{(b₁)} F₂₂₂₁^{(b₂)} F₂₂₁^{(b₃)} F₂₂₂₁₁^{(b₄)} F₂₁^{(b₅)} F₁^{(b₆)}` is `⟨b₁ … b₆| Φ |a₁ … a₆⟩`. -/
theorem gamma_eq_phi {Φ : (Lab w01 →₀ K) →ₗ[K] (Lab w10 →₀ K)} (h : IsPhi G cartan w01 w10 Φ) (a₁ a₂ a₃ a₄ a₅ a₆ b₁ b₂ b₃ b₄ b₅ b₆ : ℕ) :
    (coords (hu G) (unit_br G)).basis.repr (B' q (b₆, b₅, b₄, b₃, b₂, b₁)) (a₁, a₂, a₃, a₄, a₅, a₆) =
      Φ (ket (l01 a₁ a₂ a₃ a₄ a₅ a₆)) (l10 b₁ b₂ b₃ b₄ b₅ b₆) := by
  obtain ⟨Φ', h1, h2⟩ := exists_phi G
  rw [h2, (h1 Φ).1 h]; rfl

/-- The same with the two words exchanged. -/
theorem gamma_eq_phi' {Φ : (Lab w10 →₀ K) →ₗ[K] (Lab w01 →₀ K)} (h : IsPhi G cartan w10 w01 Φ) (a₁ a₂ a₃ a₄ a₅ a₆ b₁ b₂ b₃ b₄ b₅ b₆ : ℕ) :
    (coords' (hu G) (unit_br G)).basis.repr (B q (b₁, b₂, b₃, b₄, b₅, b₆)) (a₆, a₅, a₄, a₃, a₂, a₁) =
      Φ (ket (l10 a₁ a₂ a₃ a₄ a₅ a₆)) (l01 b₁ b₂ b₃ b₄ b₅ b₆) := by
  obtain ⟨Φ', h1, h2⟩ := exists_phi' G
  rw [h2, (h1 Φ).1 h]; rfl

end MathlibExt.QuantumCoordinate.G2
