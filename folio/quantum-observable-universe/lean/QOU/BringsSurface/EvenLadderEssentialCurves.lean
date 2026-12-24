/-
# Essential boundary curves for the even lepton ladder `T(2,2k)` on `Σ₄`

Thread "Derive generations, chirality and mixing" (stability epic, sibling S2, 2026-12-04).
Beans `qou-xtcl`, `qou-x4qm`. Attack on the open bridge `EquivariantGenerationBridge`
(`QOU/StandardModel/EvenLeptonLadderS5Equivariance.lean`).

**Premise reused, not new.** `EssentialSeparatingLeptonCount.lean` reads filter 1 as "the
lepton's minimal Seifert surface `F` embeds in the aether surface `Σ_g`", and adds the labelled
premise that each boundary curve of `F` is *essential* (not null-homotopic on `Σ_g`). On the old
odd ladder `F` has one boundary curve, which is automatically separating, and the premise gives
`T(2,3), T(2,5), T(2,7)`.

On the ruled even ladder (e = Hopf `T(2,2)`, μ = `T(2,4)`, τ = `T(2,6)` class, Carl's tap
2026-12-04) the Seifert surface of `T(2,2k)` (positive 2-braid `σ^{2k}`, Seifert's algorithm,
minimal by Stallings/Cromwell) has genus `k − 1` and **two** boundary curves. The complement
`C = Σ_g ∖ F` then falls into exactly two configurations:

* **(A) connected complement**: `C` has genus `h` and two boundary curves. Euler additivity gives
  `g = k + h`. Each boundary curve is non-separating, hence essential (a non-separating curve is
  never null-homologous). Admissible: `1 ≤ k ≤ g`, so **four** links on `Σ₄` (`configA_bring`).
* **(B) each boundary curve separating**: `C = C₁ ⊔ C₂`, each with one boundary curve, genera
  `h₁, h₂`. Euler additivity gives `g = (k − 1) + h₁ + h₂`. A separating curve is essential iff
  neither side is a disk (Epstein 1966, Thm 1.7, as in `EssentialSeparatingLeptonCount`); the
  outer side `Cᵢ` is a disk iff `hᵢ = 0`, and the inner side contains `F ∪ C_j`. So essential iff
  `h₁, h₂ ≥ 1`, i.e. `1 ≤ k ≤ g − 1`: **three** links on `Σ₄`, `k = 1, 2, 3` (`configB_bring`).

**Result.** Configuration (B) is the uniform extension of the odd-ladder premise ("every
boundary curve of the lepton's Seifert surface is an essential separating curve on the aether"):
on the odd ladder it is the old premise verbatim (one boundary curve), and it gives three there
too. On the even ladder it gives exactly `k ∈ {1,2,3}`, the same set as the `S₅` equivariance
test (`even_ladder_two_premises_agree`). On the old odd ladder the two premises **disagreed**
(`{3,5,7}` versus `{3,5}`); on the ruled even ladder they **agree**.

**Bridge reduction.** The open `EquivariantGenerationBridge` can therefore be replaced by a
purely topological named premise, `SeparatingEssentialGenerationBridge` (no instance): a
generation is carried by `T(2,2k)` iff its Seifert surface embeds in `Σ₄` in configuration (B)
with essential boundary curves. Under either bridge the count is three.

**Smallest remaining premise.** A simple closed curve on a closed orientable surface separates
iff it is null-homologous in `H₁(Σ; ℤ)` (Farb–Margalit, *Primer*, §1.3). Every knot in `S³` is
null-homologous (`H₁(S³) = 0`). So configuration (B) is exactly the premise "the embedding
`F ↪ Σ₄` keeps each link component null-homologous, as it is in `S³`". On the odd ladder this
holds automatically (the single boundary curve bounds `F`). Why the aether embedding must keep
components null-homologous is not derived here; that is the open content of the bridge.

Tier: the counting is standard surface topology (Euler characteristic, Epstein). The bridges are
framework and open. No measured value enters.
-/
import QOU.StandardModel.EvenLeptonLadderS5Equivariance

namespace QOU.BringsSurface.EvenLadderEssentialCurves

open Equiv Equiv.Perm

/-- Euler characteristic of a genus-`h` surface with `b` boundary curves. -/
def chi (h b : ℕ) : ℤ := 2 - 2 * (h : ℤ) - b

/-- Seifert surface of `T(2,2k)`: genus `k − 1`, two boundary curves; `χ = 2 − 2k`. -/
theorem chi_seifert_even (k : ℕ) (hk : 1 ≤ k) : chi (k - 1) 2 = 2 - 2 * (k : ℤ) := by
  unfold chi; rw [Nat.cast_sub hk]; push_cast; ring

/-! ## Configuration (A): connected complement -/

/-- Gluing `F` (genus `k − 1`, two boundary curves) to a connected complement of genus `h` with
two boundary curves along two circles gives `Σ_g` iff `g = k + h`. -/
theorem configA_euler (g k h : ℕ) (hk : 1 ≤ k) :
    chi (k - 1) 2 + chi h 2 = 2 - 2 * (g : ℤ) ↔ g = k + h := by
  unfold chi; rw [Nat.cast_sub hk]; push_cast; omega

/-- Configuration (A) is realisable on `Σ_g` iff `1 ≤ k ≤ g` (take `h = g − k`). Its boundary
curves are non-separating, hence essential, so this is also the essential count. -/
def ConfigA (g k : ℕ) : Prop := 1 ≤ k ∧ ∃ h, g = k + h

theorem configA_iff (g k : ℕ) : ConfigA g k ↔ 1 ≤ k ∧ k ≤ g := by
  unfold ConfigA
  constructor
  · rintro ⟨h1, h, rfl⟩; omega
  · rintro ⟨h1, h2⟩; exact ⟨h1, g - k, by omega⟩

/-- On `Σ₄`, configuration (A) admits four links: `k = 1, 2, 3, 4`. -/
theorem configA_bring (k : ℕ) : ConfigA 4 k ↔ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by
  rw [configA_iff]; omega

/-! ## Configuration (B): each boundary curve separating -/

/-- Gluing `F` to two one-boundary pieces of genera `h₁, h₂` gives `Σ_g` iff
`g = (k − 1) + h₁ + h₂`. -/
theorem configB_euler (g k h₁ h₂ : ℕ) (hk : 1 ≤ k) :
    chi (k - 1) 2 + chi h₁ 1 + chi h₂ 1 = 2 - 2 * (g : ℤ) ↔ g = (k - 1) + h₁ + h₂ := by
  unfold chi; rw [Nat.cast_sub hk]; push_cast; omega

/-- Configuration (B) with both boundary curves essential: neither outer piece is a disk
(`h₁, h₂ ≥ 1`). The inner side of curve `i` is `F ∪ C_j`, of genus `(k − 1) + h_j ≥ 1`, so it is
never a disk once `h_j ≥ 1`. -/
def ConfigBEssential (g k : ℕ) : Prop :=
  1 ≤ k ∧ ∃ h₁ h₂, 1 ≤ h₁ ∧ 1 ≤ h₂ ∧ g = (k - 1) + h₁ + h₂

theorem configB_iff (g k : ℕ) : ConfigBEssential g k ↔ 1 ≤ k ∧ k + 1 ≤ g := by
  unfold ConfigBEssential
  constructor
  · rintro ⟨h1, h₁, h₂, a, b, rfl⟩; omega
  · rintro ⟨h1, h2⟩; exact ⟨h1, 1, g - k, le_refl _, by omega, by omega⟩

/-- **On `Σ₄`, configuration (B) admits exactly three links: `k = 1, 2, 3`.** -/
theorem configB_bring (k : ℕ) : ConfigBEssential 4 k ↔ k = 1 ∨ k = 2 ∨ k = 3 := by
  rw [configB_iff]; omega

/-- The count of configuration (B) is `g − 1` for every genus, matching the odd-ladder count of
`EssentialSeparatingLeptonCount.lepton_admissible_iff` (`1 ≤ k ≤ g − 1`). -/
theorem configB_count_matches_odd (g k : ℕ) :
    ConfigBEssential g k ↔ 1 ≤ k ∧ k + 1 ≤ g := configB_iff g k

/-- `k = 4` (`T(2,8)`): configuration (A) only, whose complement is an annulus (`h = 0`), so the
two components are parallel on the aether; in configuration (B) one outer piece is a disk. -/
theorem k4_only_configA :
    ConfigA 4 4 ∧ ¬ ConfigBEssential 4 4 ∧ (∀ h, 4 = 4 + h → h = 0) := by
  refine ⟨(configA_bring 4).2 (by omega), fun h => by rw [configB_iff] at h; omega,
    fun h hh => by omega⟩

/-! ## Two independent premises agree on the even ladder -/

open QOU.StandardModel.EvenLeptonLadderS5Equivariance in
/-- **On the ruled even ladder the separating-essential premise and the `S₅` equivariance test
select the same three links.** (On the odd ladder they gave `{3,5,7}` and `{3,5}`.) -/
theorem even_ladder_two_premises_agree (k : ℕ) (hk : 1 ≤ k) :
    ConfigBEssential 4 k ↔ ∃ σ : Perm (Fin 5), orderOf σ = 2 * k := by
  rw [configB_bring, s5_has_order_two_mul_iff_even k hk]

/-- **Topological bridge (open, no instance).** A generation is carried by `T(2,2k)` iff its
Seifert surface embeds in `Σ₄` with each boundary curve separating and essential. -/
class SeparatingEssentialGenerationBridge (carriesGeneration : ℕ → Prop) : Prop where
  iff_configB : ∀ k, 1 ≤ k → (carriesGeneration k ↔ ConfigBEssential 4 k)

open QOU.StandardModel.EvenLeptonLadderS5Equivariance in
/-- The topological bridge implies the equivariance bridge, so the latter is reduced to a
statement about curves on `Σ₄`. -/
instance equivariant_of_separating (carriesGeneration : ℕ → Prop)
    [h : SeparatingEssentialGenerationBridge carriesGeneration] :
    EquivariantGenerationBridge carriesGeneration where
  iff_test k hk := by rw [h.iff_configB k hk, even_ladder_two_premises_agree k hk]

/-- Under the topological bridge there are exactly three generations. -/
theorem generation_count_three_of_separating (carriesGeneration : ℕ → Prop)
    [h : SeparatingEssentialGenerationBridge carriesGeneration] (k : ℕ) (hk : 1 ≤ k) :
    carriesGeneration k ↔ (k = 1 ∨ k = 2 ∨ k = 3) := by
  rw [h.iff_configB k hk, configB_bring]

open QOU.StandardModel.EvenLeptonLadderS5Equivariance in
/-- **`prop:three-generations-even-ladder`, unconditional part.** For `k ≥ 1`,
the Seifert surface of `T(2,2k)` (genus `k − 1`, two boundary curves) fits in
`Σ₄` with both boundary curves separating and essential exactly when
`k ∈ {1, 2, 3}`, and these are exactly the `k` for which `S₅` has an element
of order `2k`. The reduction of the embedding question to the Euler-characteristic
count `ConfigBEssential` is surface topology (Epstein 1966), not formalised here. -/
theorem three_generations_even_ladder (k : ℕ) (hk : 1 ≤ k) :
    (ConfigBEssential 4 k ↔ k = 1 ∨ k = 2 ∨ k = 3) ∧
    (ConfigBEssential 4 k ↔ ∃ σ : Perm (Fin 5), orderOf σ = 2 * k) :=
  ⟨configB_bring k, even_ladder_two_premises_agree k hk⟩

end QOU.BringsSurface.EvenLadderEssentialCurves
