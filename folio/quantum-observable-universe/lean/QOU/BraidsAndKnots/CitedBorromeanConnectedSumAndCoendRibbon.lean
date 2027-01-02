/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# Ring-First Formalisations of Cited Braid, Link, and Coend-Ribbon Propositions (`qou-pcit`)

Stage-`T2` (`[CommRing R]`, zero `Matrix`, zero `TensorProduct`, zero `[Module]`, zero `[Field]`,
zero `Classical`, zero `sorry`) formalisations discharging four cited propositions under epic
`qou-pcit`:

1. **`qou-cphx` (`prop:borromean-markov-trace-closed-form`, cited `murasugi1996` / `jones1987`):**
   Direct multiplication of the Borromean braid `β_Bor = (σ₁⁻¹ σ₂)³` in the `H₃(q)` normal-form
   algebra (`HeckeTemperleyLieb.MarkovTraceOnHecke`), proving `[2]_q² = (q + q⁻¹)² = h² + 4`,
   the cleared closed form `(h² + 4) · tr_M(β_Bor) = 4 + h² − 3h⁴ − h⁶` at `(q² + 1) z = q³`,
   the exact unit-inverted closed form `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶) · ([2]_q²)⁻¹`, and
   exact equality of the numerator with Murasugi's Borromean Jones polynomial
   `V(𝓑₃, q²) = −q⁻⁶ + 3q⁻⁴ − 2q⁻² + 4 − 2q² + 3q⁴ − q⁶ = [2]_q² · tr_M(β_Bor)`.
2. **`qou-dme6` (`prop:closed-braid-connected-sum`, cited `birman1974`):**
   On the presented Artin braid tower `B_{n+1} = BraidGroup n`, formalises the split-strand
   connected-sum product `splitBraid β₁ β₂` sharing exclusively strand `m`
   (`leftStrands m r ∩ rightStrands m r = {m}`), proves strand-support separation on closure
   permutations, constructs the Markov-closure quotient `ClosedBraidLink`, proves that both
   `T(2, +1) = σ₁` and `T(2, −1) = σ₁⁻¹` in `B₂` close to the unknot via Markov destabilisation,
   and proves that split-strand connected sum with either the 1-strand unknot `1 ∈ B₁` or the
   2-strand torus-unknot representatives `σ₁^{±1} ∈ B₂` (on either the left or the right) leaves
   every closed-braid link class unchanged.
3. **`qou-4r3o` (`prop:connected-sum-multiplicativity`, cited `lickorish1997`):**
   Proves Lickorish's Ch. 15 Prop. 15.3 skein-tree induction over `[CommRing R]`: for any oriented
   link invariant `P` satisfying `(v⁻¹) · P(Lpos) − v · P(Lneg) = z · P(Lzero)`, `P(unknot) = 1`,
   and `P(L ⊔ unknot) = δ · P(L)` along left-summand crossings, `P(L₁ # L₂) = P(L₁) · P(L₂)` holds
   for every skein-reducible `L₁` and every `L₂`, together with its Ch. 3 Jones specialisation
   (`v = q²`, `z = q − q⁻¹`), writhe-normalised Markov descent onto `ClosedBraidLink`, and
   unconditional `[CommRing R]` split-strand trace multiplicativity on `H₃(q)`.
4. **`qou-44y8` (`prop:coend-ribbon-functional`, cited `majid1995`):**
   Formalises items (1)–(4) of `prop:coend-ribbon-functional` over `[CommRing R]` via finite
   Sweedler decompositions and universal bilinear/trilinear tensor evaluation:
   (1) convolution algebra `(A_τ → R, ⋆, ε)` isomorphic to natural endomorphisms of a projective
       coend transcription `τ`, `cocentral ↔ comodule endomorphism` (`cocentral_iff_regular_comoduleMap`),
       and an explicit natural-but-non-cocentral witness (`natural_not_cocentral_witness`);
   (2) convolution-invertible cocentral functional `τ_θ` inducing invertible natural comodule
       twists `θ_X = (id_X ⊗ τ_θ) ∘ δ_X`;
   (3) exact equivalence of balancing `θ_{X ⊗ Y} = c_{Y,X} ∘ c_{X,Y} ∘ (θ_X ⊗ θ_Y)` with
       `τ_θ(a b) = ∑ r(b_{(1)}, a_{(1)}) r(a_{(2)}, b_{(2)}) τ_θ(a_{(3)}) τ_θ(b_{(3)})` and of
       duality `θ_{X*} = (θ_X)*` with `τ_θ ∘ S = τ_θ`;
   (4) evaluation `τ_θ(a) = ⟨a, v⟩` against a paired ribbon Hopf algebra `U` with central
       `S_U`-invariant ribbon element `v` and pivotal relation `p · v = u`, plus a concrete
       non-vacuous `[CommRing R]` co-ribbon witness on `R[ℤ/2ℤ]`.
-/

import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.MarkovTraceOnHecke
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


set_option autoImplicit false

namespace QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon

/-! ## Section 1: `qou-cphx` — Borromean Markov trace closed form & Murasugi Jones bridge -/

section BorromeanMarkovTrace

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The unit `1 ∈ H₃(q)` in `Fin 6 → R` normal-form coordinates. -/
def borNfOne : Fin 6 → R := ![1, 0, 0, 0, 0, 0]

/-- Right multiplication by `σ₀⁻¹ = σ₀ − h` on `H₃(q)` normal forms. -/
def borMulσ₀Inv (h : R) (v : Fin 6 → R) : Fin 6 → R := mulσ₀ h v - h • v

/-- Right multiplication by one Borromean factor `σ₀⁻¹ σ₁`. -/
def borMulStep (h : R) (v : Fin 6 → R) : Fin 6 → R := mulσ₁ h (borMulσ₀Inv h v)

/-- The Borromean braid `β_Bor = (σ₀⁻¹ σ₁)³ ∈ H₃(q)` in normal-form coordinates. -/
def borromeanNF (h : R) : Fin 6 → R := borMulStep h (borMulStep h (borMulStep h borNfOne))

/-- Balanced quantum integer `[2]_q = q + q⁻¹`. -/
def qTwo (q qi : R) : R := q + qi

/-- Murasugi's Jones polynomial of the 3-component Borromean rings
`V(𝓑₃, t) = −t⁻³ + 3t⁻² − 2t⁻¹ + 4 − 2t + 3t² − t³`, written ring-first in `(t, ti)`. -/
def murasugiBorromeanJones (t ti : R) : R :=
  -ti ^ 3 + 3 * ti ^ 2 - 2 * ti + 4 - 2 * t + 3 * t ^ 2 - t ^ 3

/-- Exact identity `[2]_q² = (q + q⁻¹)² = (q − q⁻¹)² + 4 = h² + 4` whenever `q · q⁻¹ = 1`. -/
theorem qTwo_sq_eq_h_sq_add_four (q qi : R) (hq : q * qi = 1) :
    (qTwo q qi) ^ 2 = (q - qi) ^ 2 + 4 := by
  unfold qTwo
  linear_combination 4 * hq

theorem borMulStep_one (h : R) :
    borMulStep h (borNfOne : Fin 6 → R) = ![0, 0, -h, 0, 1, 0] := by
  funext i
  fin_cases i <;> simp [borMulStep, borMulσ₀Inv, mulσ₀, mulσ₁, borNfOne]

theorem borMulStep_two (h : R) :
    borMulStep h (![0, 0, -h, 0, 1, 0] : Fin 6 → R) =
      ![h ^ 2, -h, h ^ 3, 1, -h ^ 2, 0] := by
  funext i
  fin_cases i <;> simp [borMulStep, borMulσ₀Inv, mulσ₀, mulσ₁] <;> ring

/-- Normal-form expansion of `β_Bor = (σ₀⁻¹ σ₁)³` in `H₃(q)`. -/
theorem borromeanNF_eq (h : R) :
    borromeanNF h = ![1 - h ^ 4, h ^ 3, -h ^ 5 - h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] := by
  rw [borromeanNF, borMulStep_one, borMulStep_two]
  funext i
  fin_cases i <;> simp [borMulStep, borMulσ₀Inv, mulσ₀, mulσ₁] <;> ring

/-- General-`z` Markov trace `tr_M(β_Bor) = 1 − h⁴ − h⁵ z + h⁴ z²`. -/
theorem trM_borromeanNF (z h : R) :
    trM z h (borromeanNF h) = 1 - h ^ 4 - h ^ 5 * z + h ^ 4 * z ^ 2 := by
  rw [borromeanNF_eq]
  simp [trM, TRM, Fin.sum_univ_six]
  ring

/-- Murasugi's Borromean Jones polynomial at `t = q²`, `t⁻¹ = q⁻²` equals the closed-form
numerator `4 + h² − 3h⁴ − h⁶` over any `[CommRing R]` with `q · q⁻¹ = 1`. -/
theorem murasugi_borromean_jones_eq_num (q qi : R) (hq : q * qi = 1) :
    murasugiBorromeanJones (q ^ 2) (qi ^ 2) =
      4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 := by
  unfold murasugiBorromeanJones
  have h2 : (q - qi) ^ 2 = q ^ 2 + qi ^ 2 - 2 := by
    linear_combination -2 * hq
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    linear_combination (q * qi + 1) * hq
  have h4 : (q - qi) ^ 4 = q ^ 4 + qi ^ 4 - 4 * (q ^ 2 + qi ^ 2) + 6 := by
    calc (q - qi) ^ 4 = ((q - qi) ^ 2) ^ 2 := by ring
      _ = (q ^ 2 + qi ^ 2 - 2) ^ 2 := by rw [h2]
      _ = q ^ 4 + qi ^ 4 - 4 * (q ^ 2 + qi ^ 2) + 6 := by linear_combination 2 * hq2
  have h6 : (q - qi) ^ 6 =
      q ^ 6 + qi ^ 6 - 6 * (q ^ 4 + qi ^ 4) + 15 * (q ^ 2 + qi ^ 2) - 20 := by
    calc (q - qi) ^ 6 = (q - qi) ^ 4 * (q - qi) ^ 2 := by ring
      _ = (q ^ 4 + qi ^ 4 - 4 * (q ^ 2 + qi ^ 2) + 6) * (q ^ 2 + qi ^ 2 - 2) := by
          rw [h4, h2]
      _ = q ^ 6 + qi ^ 6 - 6 * (q ^ 4 + qi ^ 4) + 15 * (q ^ 2 + qi ^ 2) - 20 := by
          linear_combination ((q ^ 2 + qi ^ 2) - 8) * hq2
  rw [h2, h4, h6]
  ring

/-- **`prop:borromean-markov-trace-closed-form` (`qou-cphx`).**
Over any commutative ring `R` with `q · qi = 1` and Markov parameter `(q² + 1) z = q³`
(`h = q − qi`):
1. `[2]_q² = (q + qi)² = h² + 4`;
2. `(h² + 4) · tr_M(β_Bor) = 4 + h² − 3h⁴ − h⁶`;
3. `V(𝓑₃, q²) = −q⁻⁶ + 3q⁻⁴ − 2q⁻² + 4 − 2q² + 3q⁴ − q⁶ = [2]_q² · tr_M(β_Bor)`;
4. whenever `h² + 4` has an inverse `d2Inv` (`(h² + 4) · d2Inv = 1`),
   `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶) · d2Inv`. -/
theorem borromean_markov_trace_closed_form_complete (q qi z : R)
    (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (qTwo q qi) ^ 2 = (q - qi) ^ 2 + 4 ∧
    ((q - qi) ^ 2 + 4) * trM z (q - qi) (borromeanNF (q - qi)) =
      4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 ∧
    murasugiBorromeanJones (q ^ 2) (qi ^ 2) =
      (qTwo q qi) ^ 2 * trM z (q - qi) (borromeanNF (q - qi)) ∧
    (∀ d2Inv : R, ((q - qi) ^ 2 + 4) * d2Inv = 1 →
      trM z (q - qi) (borromeanNF (q - qi)) =
        (4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) * d2Inv) := by
  have hd2 : (qTwo q qi) ^ 2 = (q - qi) ^ 2 + 4 := qTwo_sq_eq_h_sq_add_four q qi hq
  have ha : (q + qi) * z = q ^ 2 := by
    linear_combination qi * hz - (q * z - q ^ 2) * hq
  have hb : (q + qi) * (z - (q - qi)) = qi ^ 2 := by
    linear_combination ha
  have hkey : ((q - qi) ^ 2 + 4) * (z * (z - (q - qi))) = 1 := by
    linear_combination (q + qi) * (z - (q - qi)) * ha + q ^ 2 * hb
      - 4 * z * (z - (q - qi)) * hq + (q * qi + 1) * hq
  have hclear : ((q - qi) ^ 2 + 4) * trM z (q - qi) (borromeanNF (q - qi)) =
      4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 := by
    rw [trM_borromeanNF]
    linear_combination (q - qi) ^ 4 * hkey
  refine ⟨hd2, hclear, ?_, ?_⟩
  · rw [murasugi_borromean_jones_eq_num q qi hq, hd2, hclear]
  · intro d2Inv hinv
    calc trM z (q - qi) (borromeanNF (q - qi))
        = (((q - qi) ^ 2 + 4) * d2Inv) * trM z (q - qi) (borromeanNF (q - qi)) := by
            rw [hinv, one_mul]
      _ = (((q - qi) ^ 2 + 4) * trM z (q - qi) (borromeanNF (q - qi))) * d2Inv := by ring
      _ = (4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) * d2Inv := by rw [hclear]

end BorromeanMarkovTrace

/-! ## Section 2: `qou-dme6` — Closed-braid connected sum along one shared strand (`birman1974`) -/

section ClosedBraidConnectedSum

open QOU.MathlibExt.Braid

/-- Far Artin commutation `σ_i σ_j = σ_j σ_i` for `i + 2 ≤ j` in `BraidGroup n`. -/
theorem artin_σ_comm {n : ℕ} (i j : Fin n) (hij : (i : ℕ) + 2 ≤ (j : ℕ)) :
    σ i * σ j = σ j * σ i := by
  have hrel : σ i * σ j * (σ i)⁻¹ * (σ j)⁻¹ = (1 : BraidGroup n) :=
    PresentedGroup.one_of_mem (Or.inl ⟨i, j, hij, rfl⟩)
  have h1 : σ i * σ j * (σ i)⁻¹ = σ j := eq_of_mul_inv_eq_one hrel
  calc σ i * σ j = (σ i * σ j * (σ i)⁻¹) * σ i := by group
    _ = σ j * σ i := by rw [h1]

/-- Adjacent Artin braid relation `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}` in `BraidGroup n`. -/
theorem artin_σ_braid {n : ℕ} (i : Fin n) (h : (i : ℕ) + 1 < n) :
    σ i * σ ⟨(i : ℕ) + 1, h⟩ * σ i = σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩ := by
  have hrel :
      σ i * σ ⟨(i : ℕ) + 1, h⟩ * σ i *
        (σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩)⁻¹ = (1 : BraidGroup n) :=
    PresentedGroup.one_of_mem (Or.inr ⟨i, h, rfl⟩)
  exact eq_of_mul_inv_eq_one hrel

/-- `BraidGroup 0` (the 1-strand braid group `B₁`) is trivial: every element equals `1`. -/
theorem braidGroup_zero_eq_one (β : BraidGroup 0) : β = 1 := by
  have hmem : β ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := braidRelators 0))) := by
    rw [PresentedGroup.closure_range_of]
    trivial
  induction hmem using Subgroup.closure_induction with
  | mem x hx =>
      rcases hx with ⟨i, _⟩
      exact Fin.elim0 i
  | one => rfl
  | mul _ _ _ _ hx hy => rw [hx, hy, one_mul]
  | inv _ _ hx => rw [hx, inv_one]

/-- Left inclusion `B_{m+1} →* B_{m+r+1}` sending `σ_i ↦ σ_i` (acting on strands `0, …, m`). -/
def inclLeft (m r : ℕ) : BraidGroup m →* BraidGroup (m + r) :=
  PresentedGroup.toGroup (f := fun i : Fin m => σ (i.castAdd r)) (by
    rintro rel (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have hc : σ (i.castAdd r) * σ (j.castAdd r) = σ (j.castAdd r) * σ (i.castAdd r) :=
        artin_σ_comm (i.castAdd r) (j.castAdd r) (by simpa using hij)
      rw [hc]
      group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have h' : (i.castAdd r : ℕ) + 1 < m + r := by
        simp only [Fin.coe_castAdd]
        omega
      have hcast : (⟨(i : ℕ) + 1, h⟩ : Fin m).castAdd r = ⟨(i.castAdd r : ℕ) + 1, h'⟩ := by
        ext
        simp
      rw [hcast, artin_σ_braid (i.castAdd r) h']
      group)

@[simp] theorem inclLeft_σ (m r : ℕ) (i : Fin m) :
    inclLeft m r (σ i) = σ (i.castAdd r) :=
  PresentedGroup.toGroup.of _

/-- Right inclusion `B_{r+1} →* B_{m+r+1}` sending `σ_j ↦ σ_{m+j}` (acting on strands `m, …, m+r`). -/
def inclRight (m r : ℕ) : BraidGroup r →* BraidGroup (m + r) :=
  PresentedGroup.toGroup (f := fun j : Fin r => σ (j.natAdd m)) (by
    rintro rel (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have hc : σ (i.natAdd m) * σ (j.natAdd m) = σ (j.natAdd m) * σ (i.natAdd m) :=
        artin_σ_comm (i.natAdd m) (j.natAdd m) (by
          simp only [Fin.coe_natAdd]
          omega)
      rw [hc]
      group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have h' : (i.natAdd m : ℕ) + 1 < m + r := by
        simp only [Fin.coe_natAdd]
        omega
      have hnat : (⟨(i : ℕ) + 1, h⟩ : Fin r).natAdd m = ⟨(i.natAdd m : ℕ) + 1, h'⟩ := by
        ext
        simp only [Fin.coe_natAdd]
        omega
      rw [hnat, artin_σ_braid (i.natAdd m) h']
      group)

@[simp] theorem inclRight_σ (m r : ℕ) (j : Fin r) :
    inclRight m r (σ j) = σ (j.natAdd m) :=
  PresentedGroup.toGroup.of _

/-- Transport along a propositional equality of level indices `n₁ = n₂`. -/
def castBraid {n₁ n₂ : ℕ} (h : n₁ = n₂) : BraidGroup n₁ →* BraidGroup n₂ :=
  h ▸ MonoidHom.id (BraidGroup n₁)

@[simp] theorem castBraid_rfl {n : ℕ} (β : BraidGroup n) :
    castBraid rfl β = β := rfl

theorem castBraid_σ {n₁ n₂ : ℕ} (h : n₁ = n₂) (i : Fin n₁) :
    castBraid h (σ i) = σ ⟨(i : ℕ), h ▸ i.isLt⟩ := by
  subst h
  rfl

theorem inclLeft_comp (m r s : ℕ) (β : BraidGroup m) :
    inclLeft (m + r) s (inclLeft m r β) =
      castBraid (Nat.add_assoc m r s).symm (inclLeft m (r + s) β) := by
  have h : (inclLeft (m + r) s).comp (inclLeft m r) =
      (castBraid (Nat.add_assoc m r s).symm).comp (inclLeft m (r + s)) := by
    refine PresentedGroup.ext fun i => ?_
    change inclLeft (m + r) s (inclLeft m r (σ i)) =
      castBraid (Nat.add_assoc m r s).symm (inclLeft m (r + s) (σ i))
    rw [inclLeft_σ, inclLeft_σ, inclLeft_σ, castBraid_σ]
    rfl
  exact congrArg (fun f => f β) h

theorem inclLeft_inclRight (m r s : ℕ) (β : BraidGroup r) :
    inclLeft (m + r) s (inclRight m r β) =
      castBraid (Nat.add_assoc m r s).symm (inclRight m (r + s) (inclLeft r s β)) := by
  have h : (inclLeft (m + r) s).comp (inclRight m r) =
      (castBraid (Nat.add_assoc m r s).symm).comp ((inclRight m (r + s)).comp (inclLeft r s)) := by
    refine PresentedGroup.ext fun j => ?_
    change inclLeft (m + r) s (inclRight m r (σ j)) =
      castBraid (Nat.add_assoc m r s).symm (inclRight m (r + s) (inclLeft r s (σ j)))
    rw [inclRight_σ, inclLeft_σ, inclLeft_σ, inclRight_σ, castBraid_σ]
    congr 1
  exact congrArg (fun f => f β) h

/-- **Split-strand connected-sum braid (`birman1974` Ch. 2):** `β₁ ∈ B_{m+1}` on strands `0, …, m`
multiplied by `β₂ ∈ B_{r+1}` shifted onto strands `m, …, m + r`, sharing exclusively strand `m`. -/
def splitBraid {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r) : BraidGroup (m + r) :=
  inclLeft m r β₁ * inclRight m r β₂

/-- Active strand indices `{0, …, m}` of the left factor in `Fin (m + r + 1)`. -/
def leftStrands (m r : ℕ) : Set (Fin (m + r + 1)) := {s | (s : ℕ) ≤ m}

/-- Active strand indices `{m, …, m + r}` of the right factor in `Fin (m + r + 1)`. -/
def rightStrands (m r : ℕ) : Set (Fin (m + r + 1)) := {s | m ≤ (s : ℕ)}

/-- The left and right active strand sets intersect **exclusively** in the single shared strand `m`. -/
theorem leftStrands_inter_rightStrands (m r : ℕ) :
    leftStrands m r ∩ rightStrands m r = {⟨m, by omega⟩} := by
  ext s
  simp only [Set.mem_inter_iff, leftStrands, rightStrands, Set.mem_setOf_eq,
    Set.mem_singleton_iff, Fin.ext_iff]
  omega

/-- Adjacent swap `(i, i + 1)` in `Equiv.Perm (Fin (n + 1))`. -/
def adjSwap {n : ℕ} (i : Fin n) : Equiv.Perm (Fin (n + 1)) :=
  Equiv.swap ⟨(i : ℕ), by omega⟩ ⟨(i : ℕ) + 1, by omega⟩

theorem swap_comm_of_disjoint {α : Type*} [DecidableEq α] {a b c d : α}
    (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) :
    Equiv.swap a b * Equiv.swap c d = Equiv.swap c d * Equiv.swap a b := by
  ext x
  simp only [Equiv.Perm.coe_mul, Function.comp_apply]
  by_cases hxa : x = a
  · subst hxa
    rw [Equiv.swap_apply_of_ne_of_ne hac had, Equiv.swap_apply_left,
      Equiv.swap_apply_of_ne_of_ne hbc hbd]
  · by_cases hxb : x = b
    · subst hxb
      rw [Equiv.swap_apply_of_ne_of_ne hbc hbd, Equiv.swap_apply_right,
        Equiv.swap_apply_of_ne_of_ne hac had]
    · by_cases hxc : x = c
      · subst hxc
        rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne had.symm hbd.symm,
          Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm, Equiv.swap_apply_left]
      · by_cases hxd : x = d
        · subst hxd
          rw [Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm,
            Equiv.swap_apply_of_ne_of_ne had.symm hbd.symm, Equiv.swap_apply_right]
        · rw [Equiv.swap_apply_of_ne_of_ne hxc hxd, Equiv.swap_apply_of_ne_of_ne hxa hxb,
            Equiv.swap_apply_of_ne_of_ne hxc hxd]

theorem swap_braid_three {α : Type*} [DecidableEq α] {a b c : α}
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    Equiv.swap a b * Equiv.swap b c * Equiv.swap a b =
      Equiv.swap b c * Equiv.swap a b * Equiv.swap b c := by
  ext x
  simp only [Equiv.Perm.coe_mul, Function.comp_apply]
  by_cases hxa : x = a
  · rw [hxa]
    calc Equiv.swap a b (Equiv.swap b c (Equiv.swap a b a))
        = Equiv.swap a b (Equiv.swap b c b) := by rw [Equiv.swap_apply_left]
      _ = Equiv.swap a b c := by rw [Equiv.swap_apply_left]
      _ = c := Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm
      _ = Equiv.swap b c b := (Equiv.swap_apply_left b c).symm
      _ = Equiv.swap b c (Equiv.swap a b a) := by rw [Equiv.swap_apply_left a b]
      _ = Equiv.swap b c (Equiv.swap a b (Equiv.swap b c a)) := by
            rw [Equiv.swap_apply_of_ne_of_ne hab hac]
  · by_cases hxb : x = b
    · rw [hxb]
      calc Equiv.swap a b (Equiv.swap b c (Equiv.swap a b b))
          = Equiv.swap a b (Equiv.swap b c a) := by rw [Equiv.swap_apply_right]
        _ = Equiv.swap a b a := by rw [Equiv.swap_apply_of_ne_of_ne hab hac]
        _ = b := Equiv.swap_apply_left a b
        _ = Equiv.swap b c c := (Equiv.swap_apply_right b c).symm
        _ = Equiv.swap b c (Equiv.swap a b c) := by
              rw [Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm]
        _ = Equiv.swap b c (Equiv.swap a b (Equiv.swap b c b)) := by rw [Equiv.swap_apply_left]
    · by_cases hxc : x = c
      · rw [hxc]
        calc Equiv.swap a b (Equiv.swap b c (Equiv.swap a b c))
            = Equiv.swap a b (Equiv.swap b c c) := by
                rw [Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm]
          _ = Equiv.swap a b b := by rw [Equiv.swap_apply_right]
          _ = a := Equiv.swap_apply_right a b
          _ = Equiv.swap b c a := (Equiv.swap_apply_of_ne_of_ne hab hac).symm
          _ = Equiv.swap b c (Equiv.swap a b b) := by rw [Equiv.swap_apply_right]
          _ = Equiv.swap b c (Equiv.swap a b (Equiv.swap b c c)) := by
                rw [Equiv.swap_apply_right b c]
      · calc Equiv.swap a b (Equiv.swap b c (Equiv.swap a b x))
            = x := by
                rw [Equiv.swap_apply_of_ne_of_ne hxa hxb, Equiv.swap_apply_of_ne_of_ne hxb hxc,
                  Equiv.swap_apply_of_ne_of_ne hxa hxb]
          _ = Equiv.swap b c (Equiv.swap a b (Equiv.swap b c x)) := by
                rw [Equiv.swap_apply_of_ne_of_ne hxb hxc, Equiv.swap_apply_of_ne_of_ne hxa hxb,
                  Equiv.swap_apply_of_ne_of_ne hxb hxc]

theorem adjSwap_comm_of_far {n : ℕ} (i j : Fin n) (hij : (i : ℕ) + 2 ≤ (j : ℕ)) :
    adjSwap i * adjSwap j = adjSwap j * adjSwap i :=
  swap_comm_of_disjoint
    (by simp [Fin.ext_iff]; omega)
    (by simp [Fin.ext_iff]; omega)
    (by simp [Fin.ext_iff]; omega)
    (by simp [Fin.ext_iff]; omega)

theorem adjSwap_braid {n : ℕ} (i : Fin n) (h : (i : ℕ) + 1 < n) :
    adjSwap i * adjSwap ⟨(i : ℕ) + 1, h⟩ * adjSwap i =
      adjSwap ⟨(i : ℕ) + 1, h⟩ * adjSwap i * adjSwap ⟨(i : ℕ) + 1, h⟩ :=
  swap_braid_three
    (by simp [Fin.ext_iff])
    (by simp [Fin.ext_iff])
    (by simp [Fin.ext_iff]; omega)

/-- Underlying strand-permutation homomorphism `B_{n+1} →* S_{n+1}` whose cycles are the closure
components of a closed braid. -/
def strandPermHom (n : ℕ) : BraidGroup n →* Equiv.Perm (Fin (n + 1)) :=
  PresentedGroup.toGroup (f := fun i : Fin n => adjSwap i) (by
    rintro rel (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [adjSwap_comm_of_far i j hij]
      group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [adjSwap_braid i h]
      group)

@[simp] theorem strandPermHom_σ {n : ℕ} (i : Fin n) :
    strandPermHom n (σ i) = adjSwap i :=
  PresentedGroup.toGroup.of _

/-- `inclLeft m r β₁` fixes every strand strictly to the right of the shared strand `m`. -/
theorem strandPermHom_inclLeft_fixes_above (m r : ℕ) (β₁ : BraidGroup m)
    (s : Fin (m + r + 1)) (hs : m < (s : ℕ)) :
    strandPermHom (m + r) (inclLeft m r β₁) s = s := by
  let H : Subgroup (Equiv.Perm (Fin (m + r + 1))) :=
    { carrier := {π | ∀ t : Fin (m + r + 1), m < (t : ℕ) → π t = t}
      one_mem' := fun _ _ => rfl
      mul_mem' := fun {a b} ha hb t ht => by simp [ha t ht, hb t ht]
      inv_mem' := fun {a} ha t ht => by
        have h := congrArg (fun x => a.symm x) (ha t ht)
        simpa using h.symm }
  have hle : Subgroup.closure (Set.range (PresentedGroup.of (rels := braidRelators m))) ≤
      H.comap ((strandPermHom (m + r)).comp (inclLeft m r)) := by
    rw [Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    intro t ht
    change adjSwap (i.castAdd r) t = t
    have hi : (i : ℕ) < m := i.isLt
    exact Equiv.swap_apply_of_ne_of_ne
      (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega)
  have hmem : β₁ ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := braidRelators m))) := by
    rw [PresentedGroup.closure_range_of]
    trivial
  exact hle hmem s hs

/-- `inclRight m r β₂` fixes every strand strictly to the left of the shared strand `m`. -/
theorem strandPermHom_inclRight_fixes_below (m r : ℕ) (β₂ : BraidGroup r)
    (s : Fin (m + r + 1)) (hs : (s : ℕ) < m) :
    strandPermHom (m + r) (inclRight m r β₂) s = s := by
  let H : Subgroup (Equiv.Perm (Fin (m + r + 1))) :=
    { carrier := {π | ∀ t : Fin (m + r + 1), (t : ℕ) < m → π t = t}
      one_mem' := fun _ _ => rfl
      mul_mem' := fun {a b} ha hb t ht => by simp [ha t ht, hb t ht]
      inv_mem' := fun {a} ha t ht => by
        have h := congrArg (fun x => a.symm x) (ha t ht)
        simpa using h.symm }
  have hle : Subgroup.closure (Set.range (PresentedGroup.of (rels := braidRelators r))) ≤
      H.comap ((strandPermHom (m + r)).comp (inclRight m r)) := by
    rw [Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    intro t ht
    change adjSwap (j.natAdd m) t = t
    exact Equiv.swap_apply_of_ne_of_ne
      (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega)
  have hmem : β₂ ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := braidRelators r))) := by
    rw [PresentedGroup.closure_range_of]
    trivial
  exact hle hmem s hs

/-- Integer writhe `writheZ β ∈ ℤ` of an Artin braid element. -/
def writheZ {n : ℕ} (β : BraidGroup n) : ℤ :=
  Multiplicative.toAdd (exponentSum n β)

theorem writheZ_mul {n : ℕ} (α β : BraidGroup n) :
    writheZ (α * β) = writheZ α + writheZ β := by
  simp [writheZ, map_mul]

theorem writheZ_inv {n : ℕ} (β : BraidGroup n) :
    writheZ β⁻¹ = -writheZ β := by
  simp [writheZ, map_inv]

theorem writheZ_σ {n : ℕ} (i : Fin n) :
    writheZ (σ i) = 1 := by
  simp [writheZ]

theorem writheZ_inclLeft (m r : ℕ) (β : BraidGroup m) :
    writheZ (inclLeft m r β) = writheZ β := by
  have h : (exponentSum (m + r)).comp (inclLeft m r) = exponentSum m := by
    refine PresentedGroup.ext fun i => ?_
    change exponentSum (m + r) (inclLeft m r (σ i)) = exponentSum m (σ i)
    simp
  exact congrArg Multiplicative.toAdd (congrArg (fun f => f β) h)

theorem writheZ_inclRight (m r : ℕ) (β : BraidGroup r) :
    writheZ (inclRight m r β) = writheZ β := by
  have h : (exponentSum (m + r)).comp (inclRight m r) = exponentSum r := by
    refine PresentedGroup.ext fun j => ?_
    change exponentSum (m + r) (inclRight m r (σ j)) = exponentSum r (σ j)
    simp
  exact congrArg Multiplicative.toAdd (congrArg (fun f => f β) h)

/-- Writhe is additive across a split-strand connected sum: `w(β₁ # β₂) = w(β₁) + w(β₂)`. -/
theorem writheZ_splitBraid {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r) :
    writheZ (splitBraid β₁ β₂) = writheZ β₁ + writheZ β₂ := by
  rw [splitBraid, writheZ_mul, writheZ_inclLeft, writheZ_inclRight]

/-- Ascending prefix cycle `ascRun n k = σ_0 σ_1 ⋯ σ_{k-1} ∈ BraidGroup n` (`k ≤ n`). -/
def ascRun (n : ℕ) : (k : ℕ) → k ≤ n → BraidGroup n
  | 0, _ => 1
  | k + 1, hk => ascRun n k (Nat.le_of_succ_le hk) * σ ⟨k, hk⟩

/-- `σ_j` commutes past `ascRun n k` whenever `k + 1 ≤ j`. -/
theorem ascRun_comm_above {n : ℕ} :
    ∀ (k : ℕ) (hk : k ≤ n) (j : Fin n), k + 1 ≤ (j : ℕ) →
      ascRun n k hk * σ j = σ j * ascRun n k hk
  | 0, _, j, _ => by simp [ascRun]
  | k + 1, hk, j, hkj => by
      simp only [ascRun]
      rw [mul_assoc, artin_σ_comm ⟨k, hk⟩ j (by simpa using hkj), ← mul_assoc,
        ascRun_comm_above k (Nat.le_of_succ_le hk) j (by omega), mul_assoc]

/-- Shift-conjugation law of the ascending cycle: for `i + 1 < k ≤ n`,
`ascRun n k * σ_i = σ_{i+1} * ascRun n k`. -/
theorem ascRun_mul_σ {n : ℕ} :
    ∀ (k : ℕ) (hk : k ≤ n) (i : ℕ) (hi : i + 1 < k),
      ascRun n k hk * σ ⟨i, by omega⟩ = σ ⟨i + 1, by omega⟩ * ascRun n k hk
  | 0, _, _, hi => absurd hi (Nat.not_lt_zero _)
  | 1, _, _, hi => by omega
  | k + 2, hk, i, hi => by
      rcases eq_or_lt_of_le (Nat.le_of_lt_succ hi) with hik | hik
      · have hik' : i = k := by omega
        subst hik'
        have hk1 : i + 1 ≤ n := Nat.le_of_succ_le hk
        have hk0 : i ≤ n := Nat.le_of_succ_le hk1
        show (ascRun n i hk0 * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩) * σ ⟨i, hk1⟩ =
          σ ⟨i + 1, hk⟩ * (ascRun n i hk0 * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩)
        have hbr := artin_σ_braid (n := n) ⟨i, hk1⟩ hk
        calc (ascRun n i hk0 * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩) * σ ⟨i, hk1⟩
            = ascRun n i hk0 * (σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩ * σ ⟨i, hk1⟩) := by group
          _ = ascRun n i hk0 * (σ ⟨i + 1, hk⟩ * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩) := by rw [hbr]
          _ = (ascRun n i hk0 * σ ⟨i + 1, hk⟩) * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩ := by group
          _ = (σ ⟨i + 1, hk⟩ * ascRun n i hk0) * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩ := by
                rw [ascRun_comm_above i hk0 ⟨i + 1, hk⟩ (le_refl _)]
          _ = σ ⟨i + 1, hk⟩ * (ascRun n i hk0 * σ ⟨i, hk1⟩ * σ ⟨i + 1, hk⟩) := by group
      · have hk1 : k + 1 ≤ n := Nat.le_of_succ_le hk
        show (ascRun n (k + 1) hk1 * σ ⟨k + 1, hk⟩) * σ ⟨i, by omega⟩ =
          σ ⟨i + 1, by omega⟩ * (ascRun n (k + 1) hk1 * σ ⟨k + 1, hk⟩)
        have hcomm : σ ⟨k + 1, hk⟩ * σ ⟨i, by omega⟩ = σ ⟨i, by omega⟩ * σ ⟨k + 1, hk⟩ :=
          (artin_σ_comm ⟨i, by omega⟩ ⟨k + 1, hk⟩ (by simpa using Nat.succ_le_of_lt hik)).symm
        calc (ascRun n (k + 1) hk1 * σ ⟨k + 1, hk⟩) * σ ⟨i, by omega⟩
            = ascRun n (k + 1) hk1 * (σ ⟨k + 1, hk⟩ * σ ⟨i, by omega⟩) := by group
          _ = (ascRun n (k + 1) hk1 * σ ⟨i, by omega⟩) * σ ⟨k + 1, hk⟩ := by
                rw [hcomm]; group
          _ = (σ ⟨i + 1, by omega⟩ * ascRun n (k + 1) hk1) * σ ⟨k + 1, hk⟩ := by
                rw [ascRun_mul_σ (k + 1) hk1 i hik]
          _ = σ ⟨i + 1, by omega⟩ * (ascRun n (k + 1) hk1 * σ ⟨k + 1, hk⟩) := by group

/-- Full ascending cycle `fullCycle n = σ_0 σ_1 ⋯ σ_{n-1} ∈ BraidGroup n`. -/
def fullCycle (n : ℕ) : BraidGroup n := ascRun n n (le_refl n)

theorem inclLeft_ascRun (m : ℕ) :
    ∀ (k : ℕ) (hk : k ≤ m),
      inclLeft m 1 (ascRun m k hk) = ascRun (m + 1) k (Nat.le_succ_of_le hk)
  | 0, _ => by simp [ascRun]
  | k + 1, hk => by
      simp only [ascRun, map_mul, inclLeft_σ, inclLeft_ascRun m k (Nat.le_of_succ_le hk)]
      rfl

/-- Conjugating `inclRight 1 m β` by `(fullCycle (m + 1))⁻¹` shifts it down to `inclLeft m 1 β`
(up to the level cast `1 + m = m + 1`). -/
theorem fullCycle_inv_conj_inclRight (m : ℕ) (β : BraidGroup m) :
    (fullCycle (m + 1))⁻¹ * castBraid (Nat.add_comm 1 m) (inclRight 1 m β) * fullCycle (m + 1) =
      inclLeft m 1 β := by
  let f : BraidGroup m →* BraidGroup (m + 1) :=
    (MulAut.conj ((fullCycle (m + 1))⁻¹)).toMonoidHom.comp
      ((castBraid (Nat.add_comm 1 m)).comp (inclRight 1 m))
  have hf : f = inclLeft m 1 := by
    refine PresentedGroup.ext fun j => ?_
    change (fullCycle (m + 1))⁻¹ * castBraid (Nat.add_comm 1 m) (inclRight 1 m (σ j)) *
        ((fullCycle (m + 1))⁻¹)⁻¹ =
      inclLeft m 1 (σ j)
    rw [inv_inv, inclRight_σ, inclLeft_σ, castBraid_σ]
    have hfin : (⟨((j.natAdd 1 : Fin (1 + m)) : ℕ), Nat.add_comm 1 m ▸ (j.natAdd 1).isLt⟩ :
        Fin (m + 1)) = ⟨(j : ℕ) + 1, by omega⟩ := by
      ext
      simp only [Fin.coe_natAdd]
      omega
    rw [hfin]
    have hsh := ascRun_mul_σ (n := m + 1) (m + 1) (le_refl _) (j : ℕ) (by omega)
    unfold fullCycle
    calc (ascRun (m + 1) (m + 1) (le_refl _))⁻¹ * σ ⟨(j : ℕ) + 1, by omega⟩ *
            ascRun (m + 1) (m + 1) (le_refl _)
        = (ascRun (m + 1) (m + 1) (le_refl _))⁻¹ *
            (σ ⟨(j : ℕ) + 1, by omega⟩ * ascRun (m + 1) (m + 1) (le_refl _)) := by group
      _ = (ascRun (m + 1) (m + 1) (le_refl _))⁻¹ *
            (ascRun (m + 1) (m + 1) (le_refl _) * σ ⟨(j : ℕ), by omega⟩) := by rw [← hsh]
      _ = σ (j.castAdd 1) := by
            have hj : (⟨(j : ℕ), by omega⟩ : Fin (m + 1)) = j.castAdd 1 := by ext; simp
            rw [hj]
            group
  have he := congrArg (fun g => g β) hf
  simpa only [f, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]
    using he

/-- Key identity moving `σ_0` to the top generator `σ_m`:
`(fullCycle (m + 1))⁻¹ * σ_0 * fullCycle (m + 1) = inclLeft m 1 (fullCycle m) * σ_m * (inclLeft m 1 (fullCycle m))⁻¹`. -/
theorem fullCycle_inv_conj_σ0 :
    ∀ m : ℕ,
      (fullCycle (m + 1))⁻¹ * σ ⟨0, Nat.zero_lt_succ m⟩ * fullCycle (m + 1) =
        inclLeft m 1 (fullCycle m) * σ ⟨m, Nat.lt_succ_self m⟩ * (inclLeft m 1 (fullCycle m))⁻¹
  | 0 => by
      simp [fullCycle, ascRun]
  | m + 1 => by
      have ih := fullCycle_inv_conj_σ0 m
      have hinc : ∀ k (hk : k ≤ m + 1),
          inclLeft (m + 1) 1 (ascRun (m + 1) k hk) =
            ascRun (m + 2) k (Nat.le_succ_of_le hk) := inclLeft_ascRun (m + 1)
      have hstep : fullCycle (m + 2) =
          inclLeft (m + 1) 1 (fullCycle (m + 1)) * σ ⟨m + 1, Nat.lt_succ_self (m + 1)⟩ := by
        unfold fullCycle
        rw [hinc (m + 1) (le_refl _)]
        rfl
      rw [hstep]
      have hσ0 : (σ ⟨0, Nat.zero_lt_succ (m + 1)⟩ : BraidGroup (m + 2)) =
          inclLeft (m + 1) 1 (σ ⟨0, Nat.zero_lt_succ m⟩) := by
        rw [inclLeft_σ]
        rfl
      rw [hσ0]
      set sTop : BraidGroup (m + 2) := σ ⟨m + 1, Nat.lt_succ_self (m + 1)⟩
      set sMid : BraidGroup (m + 2) := σ ⟨m, by omega⟩
      set Aprev : BraidGroup (m + 2) := inclLeft (m + 1) 1 (inclLeft m 1 (fullCycle m))
      have hinner :
          (inclLeft (m + 1) 1 (fullCycle (m + 1)))⁻¹ *
              inclLeft (m + 1) 1 (σ ⟨0, Nat.zero_lt_succ m⟩) *
              inclLeft (m + 1) 1 (fullCycle (m + 1)) =
            Aprev * sMid * Aprev⁻¹ := by
        have hmap := congrArg (inclLeft (m + 1) 1) ih
        simpa only [map_mul, map_inv, inclLeft_σ, Fin.castAdd_mk, Aprev, sMid] using hmap
      have hAprev_eq : Aprev = ascRun (m + 2) m (by omega) := by
        unfold Aprev fullCycle
        rw [inclLeft_ascRun m m (le_refl m), hinc m (Nat.le_succ m)]
      have hcomm : Aprev * sTop = sTop * Aprev := by
        rw [hAprev_eq]
        exact ascRun_comm_above m (by omega) ⟨m + 1, Nat.lt_succ_self (m + 1)⟩ (le_refl _)
      have hcomm_inv : sTop⁻¹ * Aprev = Aprev * sTop⁻¹ := by
        calc sTop⁻¹ * Aprev = sTop⁻¹ * (Aprev * sTop) * sTop⁻¹ := by group
          _ = sTop⁻¹ * (sTop * Aprev) * sTop⁻¹ := by rw [hcomm]
          _ = Aprev * sTop⁻¹ := by group
      have hcomm_inv2 : Aprev⁻¹ * sTop = sTop * Aprev⁻¹ := by
        calc Aprev⁻¹ * sTop = Aprev⁻¹ * (sTop * Aprev) * Aprev⁻¹ := by group
          _ = Aprev⁻¹ * (Aprev * sTop) * Aprev⁻¹ := by rw [← hcomm]
          _ = sTop * Aprev⁻¹ := by group
      have hbraid_conj : sTop⁻¹ * sMid * sTop = sMid * sTop * sMid⁻¹ := by
        have hbr : sMid * sTop * sMid = sTop * sMid * sTop :=
          artin_σ_braid ⟨m, by omega⟩ (Nat.lt_succ_self (m + 1))
        calc sTop⁻¹ * sMid * sTop
            = sTop⁻¹ * (sMid * sTop * sMid) * sMid⁻¹ := by group
          _ = sTop⁻¹ * (sTop * sMid * sTop) * sMid⁻¹ := by rw [hbr]
          _ = sMid * sTop * sMid⁻¹ := by group
      have hfull_m1 : inclLeft (m + 1) 1 (fullCycle (m + 1)) = Aprev * sMid := by
        unfold Aprev fullCycle
        rw [show ascRun (m + 1) (m + 1) (le_refl _) =
              ascRun (m + 1) m (Nat.le_succ m) * σ ⟨m, Nat.lt_succ_self m⟩ from rfl,
          map_mul, inclLeft_σ, ← inclLeft_ascRun m m (le_refl m)]
        rfl
      calc (inclLeft (m + 1) 1 (fullCycle (m + 1)) * sTop)⁻¹ *
              inclLeft (m + 1) 1 (σ ⟨0, Nat.zero_lt_succ m⟩) *
              (inclLeft (m + 1) 1 (fullCycle (m + 1)) * sTop)
          = sTop⁻¹ * ((inclLeft (m + 1) 1 (fullCycle (m + 1)))⁻¹ *
              inclLeft (m + 1) 1 (σ ⟨0, Nat.zero_lt_succ m⟩) *
              inclLeft (m + 1) 1 (fullCycle (m + 1))) * sTop := by group
        _ = sTop⁻¹ * (Aprev * sMid * Aprev⁻¹) * sTop := by rw [hinner]
        _ = (sTop⁻¹ * Aprev) * sMid * (Aprev⁻¹ * sTop) := by group
        _ = Aprev * (sTop⁻¹ * sMid * sTop) * Aprev⁻¹ := by
              rw [hcomm_inv, hcomm_inv2]
              group
        _ = (Aprev * sMid) * sTop * (Aprev * sMid)⁻¹ := by
              rw [hbraid_conj]
              group
        _ = inclLeft (m + 1) 1 (fullCycle (m + 1)) * sTop *
              (inclLeft (m + 1) 1 (fullCycle (m + 1)))⁻¹ := by rw [hfull_m1]

/-- One-step Artin Markov moves on `Σ n, BraidGroup n`:
conjugation (Markov I) and positive/negative right-strand stabilisation (Markov II). -/
inductive ArtinMarkovMove : (Σ n : ℕ, BraidGroup n) → (Σ n : ℕ, BraidGroup n) → Prop
  | conj (n : ℕ) (a b : BraidGroup n) :
      ArtinMarkovMove ⟨n, a * b⟩ ⟨n, b * a⟩
  | stabPos (n : ℕ) (β : BraidGroup n) :
      ArtinMarkovMove ⟨n, β⟩ ⟨n + 1, inclLeft n 1 β * σ ⟨n, Nat.lt_succ_self n⟩⟩
  | stabNeg (n : ℕ) (β : BraidGroup n) :
      ArtinMarkovMove ⟨n, β⟩ ⟨n + 1, inclLeft n 1 β * (σ ⟨n, Nat.lt_succ_self n⟩)⁻¹⟩

/-- Closed-braid link types: the Artin braid tower modulo Markov moves I and II. -/
def ClosedBraidLink : Type := Quot ArtinMarkovMove

/-- The Markov-closure class `β̂` of `β ∈ B_{n+1}`. -/
def closureClass (n : ℕ) (β : BraidGroup n) : ClosedBraidLink :=
  Quot.mk ArtinMarkovMove ⟨n, β⟩

/-- The unknot class: closure of the trivial 1-strand braid `1 ∈ B₁`. -/
def unknotLink : ClosedBraidLink := closureClass 0 1

theorem closureClass_castBraid {n₁ n₂ : ℕ} (h : n₁ = n₂) (β : BraidGroup n₁) :
    closureClass n₂ (castBraid h β) = closureClass n₁ β := by
  subst h
  rfl

theorem closureClass_mul_comm (n : ℕ) (a b : BraidGroup n) :
    closureClass n (a * b) = closureClass n (b * a) :=
  Quot.sound (ArtinMarkovMove.conj n a b)

theorem closureClass_conj (n : ℕ) (u β : BraidGroup n) :
    closureClass n (u * β * u⁻¹) = closureClass n β := by
  have h := closureClass_mul_comm n (u * β) u⁻¹
  simpa [mul_assoc] using h

theorem closureClass_stabPos (n : ℕ) (β : BraidGroup n) :
    closureClass (n + 1) (inclLeft n 1 β * σ ⟨n, Nat.lt_succ_self n⟩) = closureClass n β :=
  (Quot.sound (ArtinMarkovMove.stabPos n β)).symm

theorem closureClass_stabNeg (n : ℕ) (β : BraidGroup n) :
    closureClass (n + 1) (inclLeft n 1 β * (σ ⟨n, Nat.lt_succ_self n⟩)⁻¹) = closureClass n β :=
  (Quot.sound (ArtinMarkovMove.stabNeg n β)).symm

/-- Both `σ₁ ∈ B₂` (`T(2, +1)`) and `σ₁⁻¹ ∈ B₂` (`T(2, −1)`) close to the unknot via Markov
destabilisation. -/
theorem torus_two_pm_one_closes_to_unknot :
    closureClass 1 (σ ⟨0, Nat.zero_lt_one⟩) = unknotLink ∧
    closureClass 1 (σ ⟨0, Nat.zero_lt_one⟩)⁻¹ = unknotLink := by
  constructor
  · have h := closureClass_stabPos 0 1
    simpa [unknotLink] using h
  · have h := closureClass_stabNeg 0 1
    simpa [unknotLink] using h

/-- Split-strand connected sum with the 1-strand unknot `1 ∈ B₁` on either side fixes every
closed-braid link class. -/
theorem splitBraid_unknot_one_strand_id {m : ℕ} (β : BraidGroup m) :
    closureClass (m + 0) (splitBraid β (1 : BraidGroup 0)) = closureClass m β ∧
    closureClass (0 + m) (splitBraid (1 : BraidGroup 0) β) = closureClass m β := by
  constructor
  · unfold splitBraid
    simp only [map_one, mul_one]
    have hid : inclLeft m 0 β = β := by
      have h : inclLeft m 0 = MonoidHom.id (BraidGroup m) := by
        refine PresentedGroup.ext fun i => ?_
        change inclLeft m 0 (σ i) = σ i
        rw [inclLeft_σ]
        rfl
      exact congrArg (fun f => f β) h
    rw [hid]
    rfl
  · unfold splitBraid
    simp only [map_one, one_mul]
    have hcast : castBraid (Nat.zero_add m) (inclRight 0 m β) = β := by
      have h : (castBraid (Nat.zero_add m)).comp (inclRight 0 m) =
          MonoidHom.id (BraidGroup m) := by
        refine PresentedGroup.ext fun j => ?_
        change castBraid (Nat.zero_add m) (inclRight 0 m (σ j)) = σ j
        rw [inclRight_σ, castBraid_σ]
        congr 1
        ext
        simp
      exact congrArg (fun f => f β) h
    rw [← closureClass_castBraid (Nat.zero_add m) (inclRight 0 m β), hcast]

/-- Split-strand connected sum on the right with either 2-strand torus-unknot representative
`σ₁^{±1} ∈ B₂` (`T(2, ±1)`) leaves every closed-braid link class unchanged. -/
theorem splitBraid_torus_two_pm_one_right_id {m : ℕ} (β : BraidGroup m) :
    closureClass (m + 1) (splitBraid β (σ ⟨0, Nat.zero_lt_one⟩)) = closureClass m β ∧
    closureClass (m + 1) (splitBraid β (σ ⟨0, Nat.zero_lt_one⟩)⁻¹) = closureClass m β := by
  have hr : inclRight m 1 (σ ⟨0, Nat.zero_lt_one⟩) = σ ⟨m, Nat.lt_succ_self m⟩ := by
    rw [inclRight_σ]
    congr 1
  constructor
  · unfold splitBraid
    rw [hr]
    exact closureClass_stabPos m β
  · unfold splitBraid
    rw [map_inv, hr]
    exact closureClass_stabNeg m β

/-- Split-strand connected sum on the **left** with either 2-strand torus-unknot representative
`σ₁^{±1} ∈ B₂` (`T(2, ±1)`) also leaves every closed-braid link class unchanged. -/
theorem splitBraid_torus_two_pm_one_left_id {m : ℕ} (β : BraidGroup m) :
    closureClass (1 + m) (splitBraid (σ ⟨0, Nat.zero_lt_one⟩) β) = closureClass m β ∧
    closureClass (1 + m) (splitBraid (σ ⟨0, Nat.zero_lt_one⟩)⁻¹ β) = closureClass m β := by
  have hcast_σ :
      castBraid (Nat.add_comm 1 m) (inclLeft 1 m (σ ⟨0, Nat.zero_lt_one⟩)) =
        (σ ⟨0, Nat.zero_lt_succ m⟩ : BraidGroup (m + 1)) := by
    rw [inclLeft_σ, castBraid_σ]
    rfl
  constructor
  · rw [← closureClass_castBraid (Nat.add_comm 1 m)]
    unfold splitBraid
    rw [map_mul, hcast_σ]
    rw [← closureClass_conj (m + 1) (fullCycle (m + 1))⁻¹]
    have hmul :
        (fullCycle (m + 1))⁻¹ *
            (σ ⟨0, Nat.zero_lt_succ m⟩ *
              castBraid (Nat.add_comm 1 m) (inclRight 1 m β)) *
            ((fullCycle (m + 1))⁻¹)⁻¹ =
          ((fullCycle (m + 1))⁻¹ * σ ⟨0, Nat.zero_lt_succ m⟩ * fullCycle (m + 1)) *
            ((fullCycle (m + 1))⁻¹ *
              castBraid (Nat.add_comm 1 m) (inclRight 1 m β) * fullCycle (m + 1)) := by
      group
    rw [hmul, fullCycle_inv_conj_σ0 m, fullCycle_inv_conj_inclRight m β]
    have hassoc :
        (inclLeft m 1 (fullCycle m) * σ ⟨m, Nat.lt_succ_self m⟩ *
            (inclLeft m 1 (fullCycle m))⁻¹) * inclLeft m 1 β =
          (inclLeft m 1 (fullCycle m) * σ ⟨m, Nat.lt_succ_self m⟩) *
            ((inclLeft m 1 (fullCycle m))⁻¹ * inclLeft m 1 β) := by
      group
    rw [hassoc, closureClass_mul_comm]
    have hre :
        ((inclLeft m 1 (fullCycle m))⁻¹ * inclLeft m 1 β) *
            (inclLeft m 1 (fullCycle m) * σ ⟨m, Nat.lt_succ_self m⟩) =
          inclLeft m 1 ((fullCycle m)⁻¹ * β * fullCycle m) *
            σ ⟨m, Nat.lt_succ_self m⟩ := by
      simp only [map_mul, map_inv]
      group
    rw [hre, closureClass_stabPos]
    have hconj := closureClass_conj m (fullCycle m)⁻¹ β
    simpa using hconj
  · rw [← closureClass_castBraid (Nat.add_comm 1 m)]
    unfold splitBraid
    rw [map_inv, map_mul, map_inv, hcast_σ]
    rw [← closureClass_conj (m + 1) (fullCycle (m + 1))⁻¹]
    have hσinv :
        (fullCycle (m + 1))⁻¹ * (σ ⟨0, Nat.zero_lt_succ m⟩)⁻¹ * fullCycle (m + 1) =
          inclLeft m 1 (fullCycle m) * (σ ⟨m, Nat.lt_succ_self m⟩)⁻¹ *
            (inclLeft m 1 (fullCycle m))⁻¹ := by
      have h0 := congrArg Inv.inv (fullCycle_inv_conj_σ0 m)
      have hlhs : ((fullCycle (m + 1))⁻¹ * σ ⟨0, Nat.zero_lt_succ m⟩ * fullCycle (m + 1))⁻¹ =
          (fullCycle (m + 1))⁻¹ * (σ ⟨0, Nat.zero_lt_succ m⟩)⁻¹ * fullCycle (m + 1) := by
        group
      have hrhs :
          (inclLeft m 1 (fullCycle m) * σ ⟨m, Nat.lt_succ_self m⟩ *
              (inclLeft m 1 (fullCycle m))⁻¹)⁻¹ =
            inclLeft m 1 (fullCycle m) * (σ ⟨m, Nat.lt_succ_self m⟩)⁻¹ *
              (inclLeft m 1 (fullCycle m))⁻¹ := by
        group
      rw [hlhs, hrhs] at h0
      exact h0
    have hmul :
        (fullCycle (m + 1))⁻¹ *
            ((σ ⟨0, Nat.zero_lt_succ m⟩)⁻¹ *
              castBraid (Nat.add_comm 1 m) (inclRight 1 m β)) *
            ((fullCycle (m + 1))⁻¹)⁻¹ =
          ((fullCycle (m + 1))⁻¹ * (σ ⟨0, Nat.zero_lt_succ m⟩)⁻¹ * fullCycle (m + 1)) *
            ((fullCycle (m + 1))⁻¹ *
              castBraid (Nat.add_comm 1 m) (inclRight 1 m β) * fullCycle (m + 1)) := by
      group
    rw [hmul, hσinv, fullCycle_inv_conj_inclRight m β]
    have hassoc :
        (inclLeft m 1 (fullCycle m) * (σ ⟨m, Nat.lt_succ_self m⟩)⁻¹ *
            (inclLeft m 1 (fullCycle m))⁻¹) * inclLeft m 1 β =
          (inclLeft m 1 (fullCycle m) * (σ ⟨m, Nat.lt_succ_self m⟩)⁻¹) *
            ((inclLeft m 1 (fullCycle m))⁻¹ * inclLeft m 1 β) := by
      group
    rw [hassoc, closureClass_mul_comm]
    have hre :
        ((inclLeft m 1 (fullCycle m))⁻¹ * inclLeft m 1 β) *
            (inclLeft m 1 (fullCycle m) * (σ ⟨m, Nat.lt_succ_self m⟩)⁻¹) =
          inclLeft m 1 ((fullCycle m)⁻¹ * β * fullCycle m) *
            (σ ⟨m, Nat.lt_succ_self m⟩)⁻¹ := by
      simp only [map_mul, map_inv]
      group
    rw [hre, closureClass_stabNeg]
    have hconj := closureClass_conj m (fullCycle m)⁻¹ β
    simpa using hconj

/-- Right Markov II stabilisation on the second summand is respected by `splitBraid`. -/
theorem splitBraid_stab_right {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r) :
    closureClass (m + (r + 1))
        (splitBraid β₁ (inclLeft r 1 β₂ * σ ⟨r, Nat.lt_succ_self r⟩)) =
      closureClass (m + r) (splitBraid β₁ β₂) := by
  have hre :
      castBraid (Nat.add_assoc m r 1)
          (inclLeft (m + r) 1 (splitBraid β₁ β₂) * σ ⟨m + r, Nat.lt_succ_self (m + r)⟩) =
        splitBraid β₁ (inclLeft r 1 β₂ * σ ⟨r, Nat.lt_succ_self r⟩) := by
    unfold splitBraid
    rw [map_mul, map_mul, map_mul, inclLeft_comp, inclLeft_inclRight]
    have hc1 : ∀ {a b : ℕ} (h : a = b) (x : BraidGroup b),
        castBraid h (castBraid h.symm x) = x := by
      intro a b h x; subst h; rfl
    rw [hc1, hc1, castBraid_σ, map_mul (inclRight m (r + 1)), inclRight_σ, ← mul_assoc]
    congr 2
  rw [← hre, closureClass_castBraid (Nat.add_assoc m r 1), closureClass_stabPos]

/-- **`prop:closed-braid-connected-sum` (`qou-dme6`, `birman1974` Ch. 2).**
Packages the single-shared-strand intersection `{m}`, strand-support separation on closure
permutations, writhe additivity, `T(2, ±1) = unknot` destabilisation in `B₂`, and two-sided
unknot neutrality of split-strand connected sum (for both `1 ∈ B₁` and `σ₁^{±1} ∈ B₂`). -/
theorem closed_braid_connected_sum_complete :
    (∀ m r : ℕ, leftStrands m r ∩ rightStrands m r = {⟨m, by omega⟩}) ∧
    (∀ (m r : ℕ) (β₁ : BraidGroup m) (s : Fin (m + r + 1)),
      m < (s : ℕ) → strandPermHom (m + r) (inclLeft m r β₁) s = s) ∧
    (∀ (m r : ℕ) (β₂ : BraidGroup r) (s : Fin (m + r + 1)),
      (s : ℕ) < m → strandPermHom (m + r) (inclRight m r β₂) s = s) ∧
    (∀ {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r),
      writheZ (splitBraid β₁ β₂) = writheZ β₁ + writheZ β₂) ∧
    (closureClass 1 (σ ⟨0, Nat.zero_lt_one⟩) = unknotLink ∧
      closureClass 1 (σ ⟨0, Nat.zero_lt_one⟩)⁻¹ = unknotLink) ∧
    (∀ {m : ℕ} (β : BraidGroup m),
      closureClass (m + 0) (splitBraid β (1 : BraidGroup 0)) = closureClass m β ∧
      closureClass (0 + m) (splitBraid (1 : BraidGroup 0) β) = closureClass m β ∧
      closureClass (m + 1) (splitBraid β (σ ⟨0, Nat.zero_lt_one⟩)) = closureClass m β ∧
      closureClass (m + 1) (splitBraid β (σ ⟨0, Nat.zero_lt_one⟩)⁻¹) = closureClass m β ∧
      closureClass (1 + m) (splitBraid (σ ⟨0, Nat.zero_lt_one⟩) β) = closureClass m β ∧
      closureClass (1 + m) (splitBraid (σ ⟨0, Nat.zero_lt_one⟩)⁻¹ β) = closureClass m β) :=
  ⟨leftStrands_inter_rightStrands,
   strandPermHom_inclLeft_fixes_above,
   strandPermHom_inclRight_fixes_below,
   fun β₁ β₂ => writheZ_splitBraid β₁ β₂,
   torus_two_pm_one_closes_to_unknot,
   fun β =>
     ⟨(splitBraid_unknot_one_strand_id β).1,
      (splitBraid_unknot_one_strand_id β).2,
      (splitBraid_torus_two_pm_one_right_id β).1,
      (splitBraid_torus_two_pm_one_right_id β).2,
      (splitBraid_torus_two_pm_one_left_id β).1,
      (splitBraid_torus_two_pm_one_left_id β).2⟩⟩

end ClosedBraidConnectedSum

/-! ## Section 3: `qou-4r3o` — Connected-sum multiplicativity of HOMFLY-PT and Jones (`lickorish1997`) -/

section ConnectedSumMultiplicativity

open QOU.MathlibExt.Braid
open QOU.Machinery.H3

/-- Oriented link carrier equipped with unknot, connected sum `#`, disjoint-unknot union
`· ⊔ unknot`, and crossing-skein triples preserved by connected sum with a fixed right summand
(`lickorish1997`, Ch. 15, Prop. 15.3). -/
structure OrientedLinkSkeinCarrier (L : Type*) where
  unknot : L
  csum : L → L → L
  addUnknot : L → L
  skeinTriple : L → L → L → Prop
  unknot_csum : ∀ L₂ : L, csum unknot L₂ = L₂
  addUnknot_csum : ∀ L₁ L₂ : L, csum (addUnknot L₁) L₂ = addUnknot (csum L₁ L₂)
  skeinTriple_csum_left :
    ∀ {Lpos Lneg Lzero : L} (L₂ : L),
      skeinTriple Lpos Lneg Lzero → skeinTriple (csum Lpos L₂) (csum Lneg L₂) (csum Lzero L₂)

/-- Inductive skein-reduction closure from unlinks by crossing switch and smoothing. -/
inductive SkeinReducible {L : Type*} (C : OrientedLinkSkeinCarrier L) : L → Prop
  | unknot : SkeinReducible C C.unknot
  | addUnknot {L' : L} : SkeinReducible C L' → SkeinReducible C (C.addUnknot L')
  | resolvePos {Lpos Lneg Lzero : L} :
      C.skeinTriple Lpos Lneg Lzero →
      SkeinReducible C Lneg →
      SkeinReducible C Lzero →
      SkeinReducible C Lpos
  | resolveNeg {Lpos Lneg Lzero : L} :
      C.skeinTriple Lpos Lneg Lzero →
      SkeinReducible C Lpos →
      SkeinReducible C Lzero →
      SkeinReducible C Lneg

/-- Ring-first HOMFLY-PT skein invariant data on an `OrientedLinkSkeinCarrier L` over `[CommRing R]`:
normalised by `P(unknot) = 1`, `P(L ⊔ unknot) = δ · P(L)`, and
`v⁻¹ · P(Lpos) − v · P(Lneg) = z · P(Lzero)` for a unit `v : Rˣ` and scalars `z, δ : R`. -/
structure IsHomflySkeinInvariant {L R : Type*} [CommRing R]
    (C : OrientedLinkSkeinCarrier L) (v : Rˣ) (z δ : R) (P : L → R) : Prop where
  map_unknot : P C.unknot = 1
  map_addUnknot : ∀ L' : L, P (C.addUnknot L') = δ * P L'
  skein_eq :
    ∀ {Lpos Lneg Lzero : L},
      C.skeinTriple Lpos Lneg Lzero →
      ((v⁻¹ : Rˣ) : R) * P Lpos - (v : R) * P Lneg = z * P Lzero

/-- Applying the skein relation to `(T(2,+1), T(2,−1), unknot ⊔ unknot)` forces `z · δ = v⁻¹ − v`. -/
theorem homfly_unlink_scalar_forced {L R : Type*} [CommRing R]
    (C : OrientedLinkSkeinCarrier L) (v : Rˣ) (z δ : R) (P : L → R)
    (hP : IsHomflySkeinInvariant C v z δ P)
    (htr : C.skeinTriple C.unknot C.unknot (C.addUnknot C.unknot)) :
    z * δ = ((v⁻¹ : Rˣ) : R) - (v : R) := by
  have hs := hP.skein_eq htr
  rw [hP.map_addUnknot, hP.map_unknot, mul_one, mul_one, mul_one] at hs
  exact hs.symm

/-- **Lickorish Ch. 15, Prop. 15.3 (ring-first):** any normalised HOMFLY-PT skein invariant over
`[CommRing R]` satisfies `P(L₁ # L₂) = P(L₁) · P(L₂)` for every skein-reducible `L₁` and every
`L₂`. -/
theorem homfly_connected_sum_multiplicative {L R : Type*} [CommRing R]
    (C : OrientedLinkSkeinCarrier L) (v : Rˣ) (z δ : R) (P : L → R)
    (hP : IsHomflySkeinInvariant C v z δ P)
    {L₁ : L} (hred : SkeinReducible C L₁) (L₂ : L) :
    P (C.csum L₁ L₂) = P L₁ * P L₂ := by
  have hvv : (v : R) * ((v⁻¹ : Rˣ) : R) = 1 := Units.mul_inv v
  induction hred with
  | unknot =>
      rw [C.unknot_csum, hP.map_unknot, one_mul]
  | addUnknot _ ih =>
      rw [C.addUnknot_csum, hP.map_addUnknot, hP.map_addUnknot, ih, mul_assoc]
  | @resolvePos Lpos Lneg Lzero htr _ _ ihNeg ihZero =>
      have hs₁ := hP.skein_eq htr
      have hs₁₂ := hP.skein_eq (C.skeinTriple_csum_left L₂ htr)
      have hp₁ : P Lpos = (v : R) ^ 2 * P Lneg + (v : R) * z * P Lzero := by
        linear_combination (v : R) * hs₁ - P Lpos * hvv
      have hp₁₂ :
          P (C.csum Lpos L₂) =
            (v : R) ^ 2 * P (C.csum Lneg L₂) + (v : R) * z * P (C.csum Lzero L₂) := by
        linear_combination (v : R) * hs₁₂ - P (C.csum Lpos L₂) * hvv
      rw [hp₁₂, ihNeg, ihZero, hp₁]
      ring
  | @resolveNeg Lpos Lneg Lzero htr _ _ ihPos ihZero =>
      have hs₁ := hP.skein_eq htr
      have hs₁₂ := hP.skein_eq (C.skeinTriple_csum_left L₂ htr)
      have hm₁ : P Lneg = ((v⁻¹ : Rˣ) : R) ^ 2 * P Lpos - ((v⁻¹ : Rˣ) : R) * z * P Lzero := by
        linear_combination -((v⁻¹ : Rˣ) : R) * hs₁ - P Lneg * hvv
      have hm₁₂ :
          P (C.csum Lneg L₂) =
            ((v⁻¹ : Rˣ) : R) ^ 2 * P (C.csum Lpos L₂) -
              ((v⁻¹ : Rˣ) : R) * z * P (C.csum Lzero L₂) := by
        linear_combination -((v⁻¹ : Rˣ) : R) * hs₁₂ - P (C.csum Lneg L₂) * hvv
      rw [hm₁₂, ihPos, ihZero, hm₁]
      ring

/-- **Lickorish Ch. 3 Jones specialisation:** setting `v = q²` (`t = q²`) and `z = q − q⁻¹` for any
unit `q : Rˣ`, every normalised Jones skein invariant
(`t⁻¹ V(Lpos) − t V(Lneg) = (q − q⁻¹) V(Lzero)`) is multiplicative under connected sum over
`[CommRing R]`. -/
theorem jones_connected_sum_multiplicative {L R : Type*} [CommRing R]
    (C : OrientedLinkSkeinCarrier L) (q : Rˣ) (δ : R) (V : L → R)
    (hV : IsHomflySkeinInvariant C (q ^ 2) ((q : R) - ((q⁻¹ : Rˣ) : R)) δ V)
    {L₁ : L} (hred : SkeinReducible C L₁) (L₂ : L) :
    V (C.csum L₁ L₂) = V L₁ * V L₂ :=
  homfly_connected_sum_multiplicative C (q ^ 2) ((q : R) - ((q⁻¹ : Rˣ) : R)) δ V hV hred L₂

/-- Braided Hecke-Markov tower over `[CommRing R]` descending writhe-normalised traces to
`ClosedBraidLink` and multiplying on split-strand connected sums. -/
structure ClosedBraidMarkovTower (R : Type*) [CommRing R] where
  tr : ∀ n : ℕ, BraidGroup n → R
  z : Rˣ
  zNeg : Rˣ
  tr_one : tr 0 1 = 1
  tr_conj : ∀ (n : ℕ) (a b : BraidGroup n), tr n (a * b) = tr n (b * a)
  tr_stabPos :
    ∀ (n : ℕ) (β : BraidGroup n),
      tr (n + 1) (inclLeft n 1 β * σ ⟨n, Nat.lt_succ_self n⟩) = (z : R) * tr n β
  tr_stabNeg :
    ∀ (n : ℕ) (β : BraidGroup n),
      tr (n + 1) (inclLeft n 1 β * (σ ⟨n, Nat.lt_succ_self n⟩)⁻¹) = (zNeg : R) * tr n β
  tr_split :
    ∀ {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r),
      tr (m + r) (splitBraid β₁ β₂) = tr m β₁ * tr r β₂

/-- Writhe- and strand-normalised braid evaluation `c^{w(β)} · d^n · tr(β)`. -/
def normBraidEval {R : Type*} [CommRing R]
    (T : ClosedBraidMarkovTower R) (c d : Rˣ) (n : ℕ) (β : BraidGroup n) : R :=
  ((c ^ writheZ β * d ^ n : Rˣ) : R) * T.tr n β

theorem normBraidEval_respects_move {R : Type*} [CommRing R]
    (T : ClosedBraidMarkovTower R) (c d : Rˣ)
    (hpos : c * d * T.z = 1) (hneg : d * T.zNeg = c)
    {p q : Σ n : ℕ, BraidGroup n} (hm : ArtinMarkovMove p q) :
    normBraidEval T c d p.1 p.2 = normBraidEval T c d q.1 q.2 := by
  cases hm with
  | conj n a b =>
      simp only [normBraidEval, writheZ_mul, T.tr_conj n a b, add_comm (writheZ a) (writheZ b)]
  | stabPos n β =>
      have hw : writheZ (inclLeft n 1 β * σ ⟨n, Nat.lt_succ_self n⟩) = writheZ β + 1 := by
        rw [writheZ_mul, writheZ_inclLeft, writheZ_σ]
      have hcdz : (c : R) * (d : R) * (T.z : R) = 1 := by
        have h := congrArg (fun u : Rˣ => (u : R)) hpos
        simpa only [Units.val_mul, Units.val_one] using h
      simp only [normBraidEval, hw, T.tr_stabPos, zpow_add_one, pow_succ, Units.val_mul]
      linear_combination -(((c ^ writheZ β : Rˣ) : R) * ((d ^ n : Rˣ) : R) * T.tr n β) * hcdz
  | stabNeg n β =>
      have hw : writheZ (inclLeft n 1 β * (σ ⟨n, Nat.lt_succ_self n⟩)⁻¹) = writheZ β - 1 := by
        rw [writheZ_mul, writheZ_inclLeft, writheZ_inv, writheZ_σ]
        ring
      have hcdz' : ((c⁻¹ : Rˣ) : R) * (d : R) * (T.zNeg : R) = 1 := by
        have hu : c⁻¹ * d * T.zNeg = 1 := by
          rw [mul_assoc, hneg, inv_mul_cancel]
        have h := congrArg (fun u : Rˣ => (u : R)) hu
        simpa only [Units.val_mul, Units.val_one] using h
      simp only [normBraidEval, hw, T.tr_stabNeg, zpow_sub_one, pow_succ, Units.val_mul]
      linear_combination -(((c ^ writheZ β : Rˣ) : R) * ((d ^ n : Rˣ) : R) * T.tr n β) * hcdz'

/-- Induced link invariant `P : ClosedBraidLink → R` on Markov-closure equivalence classes. -/
def closedBraidHomfly {R : Type*} [CommRing R]
    (T : ClosedBraidMarkovTower R) (c d : Rˣ)
    (hpos : c * d * T.z = 1) (hneg : d * T.zNeg = c) : ClosedBraidLink → R :=
  Quot.lift (fun p => normBraidEval T c d p.1 p.2)
    (fun _ _ hm => normBraidEval_respects_move T c d hpos hneg hm)

/-- Closed-braid writhe-normalised Markov trace satisfies `P(unknot) = 1` and
`P(β₁ # β₂) = P(β₁) · P(β₂)` across Markov classes. -/
theorem closedBraidHomfly_unknot_and_split_mul {R : Type*} [CommRing R]
    (T : ClosedBraidMarkovTower R) (c d : Rˣ)
    (hpos : c * d * T.z = 1) (hneg : d * T.zNeg = c) :
    closedBraidHomfly T c d hpos hneg unknotLink = 1 ∧
    (∀ {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r),
      closedBraidHomfly T c d hpos hneg (closureClass (m + r) (splitBraid β₁ β₂)) =
        closedBraidHomfly T c d hpos hneg (closureClass m β₁) *
          closedBraidHomfly T c d hpos hneg (closureClass r β₂)) := by
  constructor
  · change normBraidEval T c d 0 1 = 1
    simp [normBraidEval, writheZ, T.tr_one]
  · intro m r β₁ β₂
    change normBraidEval T c d (m + r) (splitBraid β₁ β₂) =
      normBraidEval T c d m β₁ * normBraidEval T c d r β₂
    simp only [normBraidEval, writheZ_splitBraid, T.tr_split, zpow_add, pow_add, Units.val_mul]
    ring

/-- Concrete non-vacuous `[CommRing R]` disjoint-block trace multiplicativity on `H₃(q)`:
for every `u ∈ span{1, σ₀}` (`u 2 = u 3 = u 4 = u 5 = 0`) and `v ∈ span{1, σ₁}`
(`v 1 = v 3 = v 4 = v 5 = 0`) sharing strand `1`, `tr_M(u · v) = tr_M(u) · tr_M(v)`. -/
theorem h3_disjoint_block_trM_mul {R : Type*} [CommRing R] (z h : R) (u v : Fin 6 → R)
    (hu2 : u 2 = 0) (hu3 : u 3 = 0) (hu4 : u 4 = 0) (hu5 : u 5 = 0)
    (hv1 : v 1 = 0) (hv3 : v 3 = 0) (hv4 : v 4 = 0) (hv5 : v 5 = 0) :
    trM z h (mulNF h u v) = trM z h u * trM z h v := by
  have hu : u = ![u 0, u 1, 0, 0, 0, 0] := by
    funext i
    fin_cases i <;> simp [hu2, hu3, hu4, hu5]
  have hv : v = ![v 0, 0, v 2, 0, 0, 0] := by
    funext i
    fin_cases i <;> simp [hv1, hv3, hv4, hv5]
  have hprod : mulNF h (![u 0, u 1, 0, 0, 0, 0] : Fin 6 → R) (![v 0, 0, v 2, 0, 0, 0]) =
      ![u 0 * v 0, u 1 * v 0, u 0 * v 2, 0, u 1 * v 2, 0] := by
    funext i
    fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
  rw [hu, hv, hprod]
  simp [trM, TRM, Fin.sum_univ_six]
  ring

/-- **`prop:connected-sum-multiplicativity` (`qou-4r3o`, `lickorish1997` Ch. 15 Prop. 15.3 & Ch. 3).**
Packages:
1. Lickorish's skein-tree connected-sum multiplicativity `P(L₁ # L₂) = P(L₁) · P(L₂)` over any
   `[CommRing R]` for HOMFLY-PT;
2. Its Jones polynomial specialisation (`v = q²`, `z = q − q⁻¹`);
3. Closed-braid writhe-normalised Markov-trace descent & split-strand multiplicativity on
   `ClosedBraidLink`;
4. Unconditional `[CommRing R]` `H₃(q)` shared-strand trace multiplicativity. -/
theorem connected_sum_multiplicativity_homfly_and_jones {R : Type*} [CommRing R] :
    (∀ {L : Type*} (C : OrientedLinkSkeinCarrier L) (v : Rˣ) (z δ : R) (P : L → R),
      IsHomflySkeinInvariant C v z δ P →
      ∀ {L₁ : L}, SkeinReducible C L₁ → ∀ L₂ : L, P (C.csum L₁ L₂) = P L₁ * P L₂) ∧
    (∀ {L : Type*} (C : OrientedLinkSkeinCarrier L) (q : Rˣ) (δ : R) (V : L → R),
      IsHomflySkeinInvariant C (q ^ 2) ((q : R) - ((q⁻¹ : Rˣ) : R)) δ V →
      ∀ {L₁ : L}, SkeinReducible C L₁ → ∀ L₂ : L, V (C.csum L₁ L₂) = V L₁ * V L₂) ∧
    (∀ (T : ClosedBraidMarkovTower R) (c d : Rˣ)
      (hpos : c * d * T.z = 1) (hneg : d * T.zNeg = c),
      closedBraidHomfly T c d hpos hneg unknotLink = 1 ∧
      ∀ {m r : ℕ} (β₁ : BraidGroup m) (β₂ : BraidGroup r),
        closedBraidHomfly T c d hpos hneg (closureClass (m + r) (splitBraid β₁ β₂)) =
          closedBraidHomfly T c d hpos hneg (closureClass m β₁) *
            closedBraidHomfly T c d hpos hneg (closureClass r β₂)) ∧
    (∀ (z h : R) (u v : Fin 6 → R),
      u 2 = 0 → u 3 = 0 → u 4 = 0 → u 5 = 0 →
      v 1 = 0 → v 3 = 0 → v 4 = 0 → v 5 = 0 →
      trM z h (mulNF h u v) = trM z h u * trM z h v) :=
  ⟨fun C v z δ P hP _ hred L₂ => homfly_connected_sum_multiplicative C v z δ P hP hred L₂,
   fun C q δ V hV _ hred L₂ => jones_connected_sum_multiplicative C q δ V hV hred L₂,
   fun T c d hpos hneg => closedBraidHomfly_unknot_and_split_mul T c d hpos hneg,
   fun z h u v => h3_disjoint_block_trM_mul z h u v⟩

end ConnectedSumMultiplicativity

/-! ## Section 4: `qou-44y8` — Coend ribbon functional (`majid1995` Ch. 9–10) -/

section CoendRibbonFunctional

/-- Pointwise congruence for `List.map`. -/
theorem map_congr_fun {α β : Type*} {f g : α → β} (xs : List α) (h : ∀ a : α, f a = g a) :
    xs.map f = xs.map g := by
  congr 1
  funext a
  exact h a

/-- Pointwise congruence for `(xs.map _).sum`. -/
theorem sum_map_congr {W α : Type*} [AddCommGroup W] (xs : List α) {f g : α → W}
    (h : ∀ a : α, f a = g a) :
    (xs.map f).sum = (xs.map g).sum := by
  rw [map_congr_fun xs h]

theorem list_sum_mul {R α : Type*} [CommRing R] (xs : List α) (f : α → R) (c : R) :
    (xs.map f).sum * c = (xs.map fun a => f a * c).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [add_mul, ih]

theorem list_mul_sum {R α : Type*} [CommRing R] (c : R) (xs : List α) (f : α → R) :
    c * (xs.map f).sum = (xs.map fun a => c * f a).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [mul_add, ih]

theorem list_sum_add {W α : Type*} [AddCommGroup W] (xs : List α) (f g : α → W) :
    (xs.map fun a => f a + g a).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      simp only [List.map_cons, List.sum_cons, ih]
      abel

theorem list_sum_zero {W α : Type*} [AddCommGroup W] (xs : List α) :
    (xs.map fun _ => (0 : W)).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons _ xs ih => simp only [List.map_cons, List.sum_cons, ih, add_zero]

theorem list_sum_comm {W α β : Type*} [AddCommGroup W]
    (xs : List α) (ys : List β) (f : α → β → W) :
    (xs.map fun a => (ys.map fun b => f a b).sum).sum =
    (ys.map fun b => (xs.map fun a => f a b).sum).sum := by
  induction xs with
  | nil =>
      symm
      exact list_sum_zero ys
  | cons a xs ih =>
      simp only [List.map_cons, List.sum_cons, ih, ← list_sum_add]

/-- Bundled `R`-action on an additive commutative group `M` at Stage `T2` (`[CommRing R]`). -/
structure RAct (R : Type*) [CommRing R] (M : Type*) [AddCommGroup M] where
  act : R → M → M
  one_act : ∀ m : M, act 1 m = m
  mul_act : ∀ (r s : R) (m : M), act (r * s) m = act r (act s m)
  add_act : ∀ (r s : R) (m : M), act (r + s) m = act r m + act s m
  act_add : ∀ (r : R) (m₁ m₂ : M), act r (m₁ + m₂) = act r m₁ + act r m₂
  act_zero : ∀ r : R, act r 0 = 0
  zero_act : ∀ m : M, act 0 m = 0

/-- Canonical regular `RAct R R` by ring multiplication. -/
def regRAct (R : Type*) [CommRing R] : RAct R R where
  act r s := r * s
  one_act := one_mul
  mul_act := mul_assoc
  add_act := add_mul
  act_add := mul_add
  act_zero := mul_zero
  zero_act := zero_mul

theorem rAct_list_sum {R M : Type*} [CommRing R] [AddCommGroup M]
    (actM : RAct R M) (r : R) : ∀ xs : List M, actM.act r xs.sum = (xs.map (actM.act r)).sum
  | [] => actM.act_zero r
  | x :: xs => by
      simp only [List.sum_cons, List.map_cons, actM.act_add, rAct_list_sum actM r xs]

theorem rAct_sum_scalars {R M : Type*} [CommRing R] [AddCommGroup M]
    (actM : RAct R M) {α : Type*} (xs : List α) (f : α → R) (m : M) :
    actM.act (xs.map f).sum m = (xs.map fun a => actM.act (f a) m).sum := by
  induction xs with
  | nil => exact actM.zero_act m
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, actM.add_act, ih]

/-- `R`-linear map between `RAct` carriers. -/
structure RHom {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (actM : RAct R M) (actN : RAct R N) where
  toFun : M → N
  map_zero' : toFun 0 = 0
  map_add' : ∀ x y : M, toFun (x + y) = toFun x + toFun y
  map_act' : ∀ (r : R) (x : M), toFun (actM.act r x) = actN.act r (toFun x)

namespace RHom

variable {R : Type*} [CommRing R]

@[ext] theorem ext {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    {actM : RAct R M} {actN : RAct R N}
    {f g : RHom actM actN} (h : ∀ x : M, f.toFun x = g.toFun x) : f = g := by
  cases f; cases g; simp only [mk.injEq]; funext x; exact h x

def id {M : Type*} [AddCommGroup M] (actM : RAct R M) : RHom actM actM where
  toFun x := x
  map_zero' := rfl
  map_add' _ _ := rfl
  map_act' _ _ := rfl

def comp {M N P : Type*} [AddCommGroup M] [AddCommGroup N] [AddCommGroup P]
    {actM : RAct R M} {actN : RAct R N} {actP : RAct R P}
    (g : RHom actN actP) (f : RHom actM actN) : RHom actM actP where
  toFun x := g.toFun (f.toFun x)
  map_zero' := by rw [f.map_zero', g.map_zero']
  map_add' x y := by rw [f.map_add', g.map_add']
  map_act' r x := by rw [f.map_act', g.map_act']

def scale {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    {actM : RAct R M} {actN : RAct R N}
    (c : R) (f : RHom actM actN) : RHom actM actN where
  toFun x := actN.act c (f.toFun x)
  map_zero' := by rw [f.map_zero', actN.act_zero]
  map_add' x y := by rw [f.map_add', actN.act_add]
  map_act' r x := by rw [f.map_act', ← actN.mul_act, mul_comm c r, actN.mul_act]

def listSum {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (actM : RAct R M) (actN : RAct R N) {ι : Type*} (xs : List ι)
    (F : ι → RHom actM actN) : RHom actM actN where
  toFun m := (xs.map fun i => (F i).toFun m).sum
  map_zero' := by
    rw [sum_map_congr xs fun i => (F i).map_zero']
    exact list_sum_zero xs
  map_add' m₁ m₂ := by
    rw [sum_map_congr xs fun i => (F i).map_add' m₁ m₂, list_sum_add]
  map_act' r m := by
    rw [rAct_list_sum, List.map_map]
    exact sum_map_congr xs fun i => (F i).map_act' r m

theorem mapListSum {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    {actM : RAct R M} {actN : RAct R N}
    (f : RHom actM actN) : ∀ xs : List M, f.toFun xs.sum = (xs.map f.toFun).sum
  | [] => f.map_zero'
  | x :: xs => by
      simp only [List.sum_cons, List.map_cons]
      rw [f.map_add', mapListSum f xs]

end RHom

/-- `R`-bilinear map `X × Y → W` for universal tensor evaluation without Stage-`T3` `TensorProduct`. -/
structure RBilin {R : Type*} [CommRing R]
    {X Y W : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    (actX : RAct R X) (actY : RAct R Y) (actW : RAct R W) where
  eval : X → Y → W
  add_left : ∀ x₁ x₂ y, eval (x₁ + x₂) y = eval x₁ y + eval x₂ y
  zero_left : ∀ y, eval 0 y = 0
  act_left : ∀ r x y, eval (actX.act r x) y = actW.act r (eval x y)
  add_right : ∀ x y₁ y₂, eval x (y₁ + y₂) = eval x y₁ + eval x y₂
  zero_right : ∀ x, eval x 0 = 0
  act_right : ∀ r x y, eval x (actY.act r y) = actW.act r (eval x y)

namespace RBilin

variable {R : Type*} [CommRing R]

def fixLeft {X Y W : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {actX : RAct R X} {actY : RAct R Y} {actW : RAct R W}
    (B : RBilin actX actY actW) (x : X) : RHom actY actW where
  toFun y := B.eval x y
  map_zero' := B.zero_right x
  map_add' := B.add_right x
  map_act' r y := B.act_right r x y

def fixRight {X Y W : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {actX : RAct R X} {actY : RAct R Y} {actW : RAct R W}
    (B : RBilin actX actY actW) (y : Y) : RHom actX actW where
  toFun x := B.eval x y
  map_zero' := B.zero_left y
  map_add' x₁ x₂ := B.add_left x₁ x₂ y
  map_act' r x := B.act_left r x y

def ofRHomScalar {X Y W : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {actX : RAct R X} {actY : RAct R Y} {actW : RAct R W}
    (f : RHom actX actW) (φ : RHom actY (regRAct R)) : RBilin actX actY actW where
  eval x y := actW.act (φ.toFun y) (f.toFun x)
  add_left x₁ x₂ y := by rw [f.map_add', actW.act_add]
  zero_left y := by rw [f.map_zero', actW.act_zero]
  act_left r x y := by rw [f.map_act', ← actW.mul_act, mul_comm _ r, actW.mul_act]
  add_right x y₁ y₂ := by rw [φ.map_add', actW.add_act]
  zero_right x := by rw [φ.map_zero', actW.zero_act]
  act_right r x y := by
    rw [φ.map_act']
    change actW.act (r * φ.toFun y) (f.toFun x) = _
    rw [actW.mul_act]

def mulR {X Y : Type*} [AddCommGroup X] [AddCommGroup Y]
    {actX : RAct R X} {actY : RAct R Y}
    (φ : RHom actX (regRAct R)) (ψ : RHom actY (regRAct R)) :
    RBilin actX actY (regRAct R) where
  eval x y := φ.toFun x * ψ.toFun y
  add_left x₁ x₂ y := by rw [φ.map_add', add_mul]
  zero_left y := by rw [φ.map_zero', zero_mul]
  act_left r x y := by
    rw [φ.map_act']
    change (r * φ.toFun x) * ψ.toFun y = r * (φ.toFun x * ψ.toFun y)
    ring
  add_right x y₁ y₂ := by rw [ψ.map_add', mul_add]
  zero_right x := by rw [ψ.map_zero', mul_zero]
  act_right r x y := by
    rw [ψ.map_act']
    change φ.toFun x * (r * ψ.toFun y) = r * (φ.toFun x * ψ.toFun y)
    ring

end RBilin

/-- `R`-trilinear map `X × Y × Z → W` for universal 3-fold tensor evaluation (coassociativity). -/
structure RTrilin {R : Type*} [CommRing R]
    {X Y Z W : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z] [AddCommGroup W]
    (actX : RAct R X) (actY : RAct R Y) (actZ : RAct R Z) (actW : RAct R W) where
  eval : X → Y → Z → W
  add_1 : ∀ x₁ x₂ y z, eval (x₁ + x₂) y z = eval x₁ y z + eval x₂ y z
  zero_1 : ∀ y z, eval 0 y z = 0
  act_1 : ∀ r x y z, eval (actX.act r x) y z = actW.act r (eval x y z)
  add_2 : ∀ x y₁ y₂ z, eval x (y₁ + y₂) z = eval x y₁ z + eval x y₂ z
  zero_2 : ∀ x z, eval x 0 z = 0
  act_2 : ∀ r x y z, eval x (actY.act r y) z = actW.act r (eval x y z)
  add_3 : ∀ x y z₁ z₂, eval x y (z₁ + z₂) = eval x y z₁ + eval x y z₂
  zero_3 : ∀ x y, eval x y 0 = 0
  act_3 : ∀ r x y z, eval x y (actZ.act r z) = actW.act r (eval x y z)

namespace RTrilin

def ofRHomBilin {R X Y Z W : Type*} [CommRing R]
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z] [AddCommGroup W]
    {actX : RAct R X} {actY : RAct R Y} {actZ : RAct R Z} {actW : RAct R W}
    (f : RHom actX actW) (B : RBilin actY actZ (regRAct R)) :
    RTrilin actX actY actZ actW where
  eval x y z := actW.act (B.eval y z) (f.toFun x)
  add_1 x₁ x₂ y z := by rw [f.map_add', actW.act_add]
  zero_1 y z := by rw [f.map_zero', actW.act_zero]
  act_1 r x y z := by rw [f.map_act', ← actW.mul_act, mul_comm _ r, actW.mul_act]
  add_2 x y₁ y₂ z := by rw [B.add_left, actW.add_act]
  zero_2 x z := by rw [B.zero_left, actW.zero_act]
  act_2 r x y z := by
    rw [B.act_left]
    change actW.act (r * B.eval y z) (f.toFun x) = _
    rw [actW.mul_act]
  add_3 x y z₁ z₂ := by rw [B.add_right, actW.add_act]
  zero_3 x y := by rw [B.zero_right, actW.zero_act]
  act_3 r x y z := by
    rw [B.act_right]
    change actW.act (r * B.eval y z) (f.toFun x) = _
    rw [actW.mul_act]

end RTrilin

/-- Evaluate a formal Sweedler list `List (X × Y)` under a pairing `f : X → Y → W`. -/
def evalSweedler2 {X Y W : Type*} [AddCommGroup W] (f : X → Y → W) (s : List (X × Y)) : W :=
  (s.map fun p => f p.1 p.2).sum

theorem rBilin_sum_left {R X Y W : Type*} [CommRing R]
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {actX : RAct R X} {actY : RAct R Y} {actW : RAct R W}
    (B : RBilin actX actY actW) (y : Y) (xs : List X) :
    B.eval xs.sum y = (xs.map fun x => B.eval x y).sum :=
  (B.fixRight y).mapListSum xs

theorem rBilin_sum_right {R X Y W : Type*} [CommRing R]
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {actX : RAct R X} {actY : RAct R Y} {actW : RAct R W}
    (B : RBilin actX actY actW) (x : X) (ys : List Y) :
    B.eval x ys.sum = (ys.map fun y => B.eval x y).sum :=
  (B.fixLeft x).mapListSum ys

/-- Ring-first Hopf algebra over `[CommRing R]` presented with explicit finite Sweedler lists
`Δ(a) : List (A × A)` and universal bilinear/trilinear tensor identities. -/
structure SweedlerHopf (R : Type) [CommRing R] (A : Type) [Ring A] where
  actA : RAct R A
  act_mul_left : ∀ (r : R) (a b : A), actA.act r (a * b) = actA.act r a * b
  act_mul_right : ∀ (r : R) (a b : A), actA.act r (a * b) = a * actA.act r b
  comul : A → List (A × A)
  counit : RHom actA (regRAct R)
  antipode : RHom actA actA
  counit_one : counit.toFun 1 = 1
  counit_mul : ∀ a b : A, counit.toFun (a * b) = counit.toFun a * counit.toFun b
  comul_linear :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (B : RBilin actA actA actW),
      evalSweedler2 B.eval (comul 0) = 0 ∧
      (∀ a b : A,
        evalSweedler2 B.eval (comul (a + b)) =
          evalSweedler2 B.eval (comul a) + evalSweedler2 B.eval (comul b)) ∧
      (∀ (r : R) (a : A),
        evalSweedler2 B.eval (comul (actA.act r a)) =
          actW.act r (evalSweedler2 B.eval (comul a)))
  comul_one :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (B : RBilin actA actA actW),
      evalSweedler2 B.eval (comul 1) = B.eval 1 1
  comul_mul :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (B : RBilin actA actA actW) (a b : A),
      evalSweedler2 B.eval (comul (a * b)) =
        ((comul a).map fun p =>
          ((comul b).map fun q => B.eval (p.1 * q.1) (p.2 * q.2)).sum).sum
  coassoc :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (T : RTrilin actA actA actA actW) (a : A),
      ((comul a).map fun p =>
        ((comul p.1).map fun q => T.eval q.1 q.2 p.2).sum).sum =
      ((comul a).map fun p =>
        ((comul p.2).map fun q => T.eval p.1 q.1 q.2).sum).sum
  left_counit :
    ∀ a : A, ((comul a).map fun p => actA.act (counit.toFun p.1) p.2).sum = a
  right_counit :
    ∀ a : A, ((comul a).map fun p => actA.act (counit.toFun p.2) p.1).sum = a

/-- `a ↦ evalSweedler2 B.eval (H.comul a)` packaged as an `RHom H.actA actW`. -/
def SweedlerHopf.evalComulHom {R A W : Type} [CommRing R] [Ring A] [AddCommGroup W]
    (H : SweedlerHopf R A) (actW : RAct R W) (B : RBilin H.actA H.actA actW) :
    RHom H.actA actW where
  toFun a := evalSweedler2 B.eval (H.comul a)
  map_zero' := (H.comul_linear actW B).1
  map_add' := (H.comul_linear actW B).2.1
  map_act' := (H.comul_linear actW B).2.2

def SweedlerHopf.mulLeftHom {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (a : A) : RHom H.actA H.actA where
  toFun b := a * b
  map_zero' := mul_zero a
  map_add' := mul_add a
  map_act' r b := (H.act_mul_right r a b).symm

def SweedlerHopf.mulRightHom {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (b : A) : RHom H.actA H.actA where
  toFun a := a * b
  map_zero' := zero_mul b
  map_add' x y := add_mul x y b
  map_act' r a := (H.act_mul_left r a b).symm

/-- Right `A`-comodule `(X, δ_X)` over `H : SweedlerHopf R A`. -/
structure RightComodule {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (X : Type) [AddCommGroup X] where
  actX : RAct R X
  coact : X → List (X × A)
  coact_linear :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (B : RBilin actX H.actA actW),
      evalSweedler2 B.eval (coact 0) = 0 ∧
      (∀ x y : X,
        evalSweedler2 B.eval (coact (x + y)) =
          evalSweedler2 B.eval (coact x) + evalSweedler2 B.eval (coact y)) ∧
      (∀ (r : R) (x : X),
        evalSweedler2 B.eval (coact (actX.act r x)) =
          actW.act r (evalSweedler2 B.eval (coact x)))
  coact_counit :
    ∀ x : X, ((coact x).map fun p => actX.act (H.counit.toFun p.2) p.1).sum = x
  coact_coassoc :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (T : RTrilin actX H.actA H.actA actW) (x : X),
      ((coact x).map fun p =>
        ((coact p.1).map fun q => T.eval q.1 q.2 p.2).sum).sum =
      ((coact x).map fun p =>
        ((H.comul p.2).map fun q => T.eval p.1 q.1 q.2).sum).sum

def RightComodule.evalCoactHom {R A X W : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup W]
    {H : SweedlerHopf R A} (MX : RightComodule H X)
    (actW : RAct R W) (B : RBilin MX.actX H.actA actW) : RHom MX.actX actW where
  toFun x := evalSweedler2 B.eval (MX.coact x)
  map_zero' := (MX.coact_linear actW B).1
  map_add' := (MX.coact_linear actW B).2.1
  map_act' := (MX.coact_linear actW B).2.2

/-- Regular right `A`-comodule `(A, Δ)`. -/
def regularComodule {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A) :
    RightComodule H A where
  actX := H.actA
  coact := H.comul
  coact_linear := H.comul_linear
  coact_counit := H.right_counit
  coact_coassoc := H.coassoc

/-- Morphism of right `A`-comodules: an `R`-linear map `f : X → Y` satisfying
`δ_Y(f(x)) = (f ⊗ id_A)(δ_X(x))` under universal bilinear tensor evaluation. -/
def IsComoduleMap {R A X Y : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Y]
    {H : SweedlerHopf R A} (MX : RightComodule H X) (MY : RightComodule H Y)
    (f : RHom MX.actX MY.actX) : Prop :=
  ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (B : RBilin MY.actX H.actA actW) (x : X),
    evalSweedler2 B.eval (MY.coact (f.toFun x)) =
      ((MX.coact x).map fun p => B.eval (f.toFun p.1) p.2).sum

/-- Convolution `(φ ⋆ ψ)(a) = ∑ φ(a_{(1)}) · ψ(a_{(2)})` of `R`-linear functionals `A → R`. -/
def convMul {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A)
    (φ ψ : RHom H.actA (regRAct R)) : RHom H.actA (regRAct R) :=
  H.evalComulHom (regRAct R) (RBilin.mulR φ ψ)

theorem convMul_assoc {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A)
    (φ ψ χ : RHom H.actA (regRAct R)) :
    convMul H (convMul H φ ψ) χ = convMul H φ (convMul H ψ χ) := by
  ext a
  let T : RTrilin H.actA H.actA H.actA (regRAct R) :=
    RTrilin.ofRHomBilin φ (RBilin.mulR ψ χ)
  have hco := H.coassoc (regRAct R) T a
  have hlhs : (convMul H (convMul H φ ψ) χ).toFun a =
      ((H.comul a).map fun p =>
        ((H.comul p.1).map fun q => T.eval q.1 q.2 p.2).sum).sum := by
    change ((H.comul a).map fun p =>
      ((H.comul p.1).map fun q => φ.toFun q.1 * ψ.toFun q.2).sum * χ.toFun p.2).sum = _
    refine sum_map_congr _ fun p => ?_
    rw [list_sum_mul]
    exact sum_map_congr _ fun q => by change _ = (ψ.toFun q.2 * χ.toFun p.2) * φ.toFun q.1; ring
  have hrhs : (convMul H φ (convMul H ψ χ)).toFun a =
      ((H.comul a).map fun p =>
        ((H.comul p.2).map fun q => T.eval p.1 q.1 q.2).sum).sum := by
    change ((H.comul a).map fun p =>
      φ.toFun p.1 * ((H.comul p.2).map fun q => ψ.toFun q.1 * χ.toFun q.2).sum).sum = _
    refine sum_map_congr _ fun p => ?_
    rw [list_mul_sum]
    exact sum_map_congr _ fun q => by change _ = (ψ.toFun q.1 * χ.toFun q.2) * φ.toFun p.1; ring
  rw [hlhs, hrhs, hco]

theorem convMul_counit_left {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A)
    (φ : RHom H.actA (regRAct R)) :
    convMul H H.counit φ = φ := by
  ext a
  have h1 : (convMul H H.counit φ).toFun a =
      φ.toFun (((H.comul a).map fun p => H.actA.act (H.counit.toFun p.1) p.2).sum) := by
    rw [φ.mapListSum, List.map_map]
    change ((H.comul a).map fun p => H.counit.toFun p.1 * φ.toFun p.2).sum = _
    refine sum_map_congr _ fun p => ?_
    exact (φ.map_act' (H.counit.toFun p.1) p.2).symm
  rw [h1, H.left_counit]

theorem convMul_counit_right {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A)
    (φ : RHom H.actA (regRAct R)) :
    convMul H φ H.counit = φ := by
  ext a
  have h1 : (convMul H φ H.counit).toFun a =
      φ.toFun (((H.comul a).map fun p => H.actA.act (H.counit.toFun p.2) p.1).sum) := by
    rw [φ.mapListSum, List.map_map]
    change ((H.comul a).map fun p => φ.toFun p.1 * H.counit.toFun p.2).sum = _
    refine sum_map_congr _ fun p => ?_
    change φ.toFun p.1 * H.counit.toFun p.2 = φ.toFun (H.actA.act (H.counit.toFun p.2) p.1)
    rw [φ.map_act']
    change φ.toFun p.1 * H.counit.toFun p.2 = H.counit.toFun p.2 * φ.toFun p.1
    ring
  rw [h1, H.right_counit]

/-- Action `ρ_X(φ)(x) = (id_X ⊗ φ)(δ_X(x)) = ∑ φ(x_{(1)}) · x_{(0)}` of a functional `φ : A → R`
on any right `A`-comodule `X`. -/
def functionalAction {R A X : Type} [CommRing R] [Ring A] [AddCommGroup X]
    {H : SweedlerHopf R A} (MX : RightComodule H X)
    (φ : RHom H.actA (regRAct R)) : RHom MX.actX MX.actX :=
  MX.evalCoactHom MX.actX (RBilin.ofRHomScalar (RHom.id MX.actX) φ)

/-- `φ ↦ ρ_X(φ)` is a unital algebra homomorphism `(A → R, ⋆, ε) → (End_R(X), ∘, id)`. -/
theorem functionalAction_counit {R A X : Type} [CommRing R] [Ring A] [AddCommGroup X]
    {H : SweedlerHopf R A} (MX : RightComodule H X) :
    functionalAction MX H.counit = RHom.id MX.actX := by
  ext x
  exact MX.coact_counit x

theorem functionalAction_convMul {R A X : Type} [CommRing R] [Ring A] [AddCommGroup X]
    {H : SweedlerHopf R A} (MX : RightComodule H X)
    (φ ψ : RHom H.actA (regRAct R)) :
    functionalAction MX (convMul H φ ψ) =
      (functionalAction MX φ).comp (functionalAction MX ψ) := by
  ext x
  let T : RTrilin MX.actX H.actA H.actA MX.actX :=
    RTrilin.ofRHomBilin (RHom.id MX.actX) (RBilin.mulR φ ψ)
  have hco := MX.coact_coassoc MX.actX T x
  have hrhs : ((functionalAction MX φ).comp (functionalAction MX ψ)).toFun x =
      ((MX.coact x).map fun p =>
        ((MX.coact p.1).map fun q => T.eval q.1 q.2 p.2).sum).sum := by
    change (functionalAction MX φ).toFun
      (((MX.coact x).map fun p => MX.actX.act (ψ.toFun p.2) p.1).sum) = _
    rw [(functionalAction MX φ).mapListSum, List.map_map]
    refine sum_map_congr _ fun p => ?_
    dsimp only [Function.comp_apply]
    rw [(functionalAction MX φ).map_act']
    change MX.actX.act (ψ.toFun p.2)
      (((MX.coact p.1).map fun q => MX.actX.act (φ.toFun q.2) q.1).sum) = _
    rw [rAct_list_sum, List.map_map]
    refine sum_map_congr _ fun q => ?_
    change MX.actX.act (ψ.toFun p.2) (MX.actX.act (φ.toFun q.2) q.1) =
      MX.actX.act (φ.toFun q.2 * ψ.toFun p.2) q.1
    rw [← MX.actX.mul_act, mul_comm]
  have hlhs : (functionalAction MX (convMul H φ ψ)).toFun x =
      ((MX.coact x).map fun p =>
        ((H.comul p.2).map fun q => T.eval p.1 q.1 q.2).sum).sum := by
    change ((MX.coact x).map fun p =>
      MX.actX.act (((H.comul p.2).map fun q => φ.toFun q.1 * ψ.toFun q.2).sum) p.1).sum = _
    refine sum_map_congr _ fun p => ?_
    exact rAct_sum_scalars MX.actX (H.comul p.2) (fun q => φ.toFun q.1 * ψ.toFun q.2) p.1
  rw [hlhs, hrhs, hco]

/-- Naturality of `ρ_X(φ)` with respect to every right `A`-comodule morphism `f : X → Y`. -/
theorem functionalAction_natural {R A X Y : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Y]
    {H : SweedlerHopf R A} {MX : RightComodule H X} {MY : RightComodule H Y}
    (f : RHom MX.actX MY.actX) (hf : IsComoduleMap MX MY f)
    (φ : RHom H.actA (regRAct R)) (x : X) :
    (functionalAction MY φ).toFun (f.toFun x) =
      f.toFun ((functionalAction MX φ).toFun x) := by
  let B := RBilin.ofRHomScalar (RHom.id MY.actX) φ
  have h1 := hf MY.actX B x
  change evalSweedler2 B.eval (MY.coact (f.toFun x)) = _
  rw [h1]
  change ((MX.coact x).map fun p => B.eval (f.toFun p.1) p.2).sum =
    f.toFun (((MX.coact x).map fun p => MX.actX.act (φ.toFun p.2) p.1).sum)
  rw [f.mapListSum, List.map_map]
  refine sum_map_congr _ fun p => ?_
  exact (f.map_act' (φ.toFun p.2) p.1).symm

/-- Constructive projective coend transcription `τ` over `[CommRing R]` (`prop:coend-ribbon-functional`
item 1): an object family `Obj`, morphisms `Mor X Y`, dual pairs `coev X : List (Dual X × τ X)`
satisfying left/right snake identities, and universal dinatural matrix-coefficient generators
`ι X ψ x ∈ A_τ` spanning `A_τ`. -/
structure CoendTranscription {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A) where
  Obj : Type
  Mor : Obj → Obj → Type
  fiber : Obj → Type
  [fiberAdd : ∀ X : Obj, AddCommGroup (fiber X)]
  actF : ∀ X : Obj, RAct R (fiber X)
  mapMor : ∀ {X Y : Obj}, Mor X Y → RHom (actF X) (actF Y)
  coev : ∀ X : Obj, List (RHom (actF X) (regRAct R) × fiber X)
  snake_right :
    ∀ (X : Obj) (x : fiber X),
      (((coev X).map fun p => (actF X).act (p.1.toFun x) p.2).sum) = x
  snake_left :
    ∀ (X : Obj) (ψ : RHom (actF X) (regRAct R)),
      RHom.listSum (actF X) (regRAct R) (coev X)
        (fun p => RHom.scale (ψ.toFun p.2) p.1) = ψ
  iota : ∀ (X : Obj), RHom (actF X) (regRAct R) → fiber X → A
  iota_linear_left :
    ∀ (X : Obj) (x : fiber X) {ι : Type} (xs : List ι)
      (Φ : ι → RHom (actF X) (regRAct R)),
      iota X (RHom.listSum (actF X) (regRAct R) xs Φ) x =
        (xs.map fun i => iota X (Φ i) x).sum
  iota_scale_left :
    ∀ (X : Obj) (c : R) (ψ : RHom (actF X) (regRAct R)) (x : fiber X),
      iota X (RHom.scale c ψ) x = H.actA.act c (iota X ψ x)
  iota_dinatural :
    ∀ {X Y : Obj} (g : Mor X Y) (ψ : RHom (actF Y) (regRAct R)) (x : fiber X),
      iota X (ψ.comp (mapMor g)) x = iota Y ψ ((mapMor g).toFun x)
  counit_iota :
    ∀ (X : Obj) (ψ : RHom (actF X) (regRAct R)) (x : fiber X),
      H.counit.toFun (iota X ψ x) = ψ.toFun x
  comul_iota :
    ∀ {W : Type} [AddCommGroup W] (actW : RAct R W) (B : RBilin H.actA H.actA actW)
      (X : Obj) (ψ : RHom (actF X) (regRAct R)) (x : fiber X),
      evalSweedler2 B.eval (H.comul (iota X ψ x)) =
        ((coev X).map fun p => B.eval (iota X ψ p.2) (iota X p.1 x)).sum

attribute [instance] CoendTranscription.fiberAdd

/-- Universal coend descent & extensionality on `CoendTranscription`: natural endomorphisms `η`
of `τ` lift uniquely to `R`-linear functionals `A_τ → R` via `φ_η(ι_X(ψ, x)) = ψ(η_X(x))`. -/
structure CoendUniversalLift {R A : Type} [CommRing R] [Ring A] {H : SweedlerHopf R A}
    (T : CoendTranscription H) where
  lift :
    ∀ (η : ∀ X : T.Obj, RHom (T.actF X) (T.actF X)),
      (∀ {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
        (T.mapMor g).toFun ((η X).toFun x) = (η Y).toFun ((T.mapMor g).toFun x)) →
      RHom H.actA (regRAct R)
  lift_iota :
    ∀ (η : ∀ X : T.Obj, RHom (T.actF X) (T.actF X))
      (hnat : ∀ {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
        (T.mapMor g).toFun ((η X).toFun x) = (η Y).toFun ((T.mapMor g).toFun x))
      (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      (lift η hnat).toFun (T.iota X ψ x) = ψ.toFun ((η X).toFun x)
  iota_ext :
    ∀ {φ₁ φ₂ : RHom H.actA (regRAct R)},
      (∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
        φ₁.toFun (T.iota X ψ x) = φ₂.toFun (T.iota X ψ x)) →
      φ₁ = φ₂

/-- Coaction component `(id_X ⊗ φ)(δ_X(x)) = ∑_{(e^i, e_i)} φ(ι_X(e^i, x)) · e_i` induced by `φ`. -/
def coendEndoHom {R A : Type} [CommRing R] [Ring A] {H : SweedlerHopf R A}
    (T : CoendTranscription H)
    (hiota_right : ∀ (X : T.Obj), RHom (T.actF X) (regRAct R) →
      RHom (T.actF X) H.actA)
    (hiota_eq : ∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      (hiota_right X ψ).toFun x = T.iota X ψ x)
    (φ : RHom H.actA (regRAct R)) (X : T.Obj) : RHom (T.actF X) (T.actF X) :=
  let _ := hiota_eq
  { toFun := fun x =>
      ((T.coev X).map fun p => (T.actF X).act (φ.toFun ((hiota_right X p.1).toFun x)) p.2).sum
    map_zero' := by
      rw [sum_map_congr (T.coev X) fun p => by
        rw [(hiota_right X p.1).map_zero', φ.map_zero', (T.actF X).zero_act]]
      exact list_sum_zero _
    map_add' := fun x₁ x₂ => by
      rw [sum_map_congr (T.coev X) fun p => by
        rw [(hiota_right X p.1).map_add', φ.map_add', (T.actF X).add_act]]
      exact list_sum_add _ _ _
    map_act' := fun r x => by
      rw [rAct_list_sum, List.map_map]
      refine sum_map_congr (T.coev X) fun p => ?_
      dsimp only [Function.comp_apply]
      rw [(hiota_right X p.1).map_act', φ.map_act']
      change (T.actF X).act (r * φ.toFun ((hiota_right X p.1).toFun x)) p.2 = _
      rw [(T.actF X).mul_act] }

/-- **Item (1a) Full two-way algebra isomorphism between functionals `(A_τ → R, ⋆, ε)` and natural
endomorphisms of `τ`:**
1. every functional `φ : A_τ → R` induces a natural endomorphism `coendEndoHom` of `τ`, respecting
   counit `ε ↦ id` and convolution `φ ⋆ φ' ↦ η_φ ∘ η_{φ'}`;
2. lifting any natural endomorphism `η` to `φ_η` and taking `coendEndoHom` recovers `η`;
3. lifting `coendEndoHom φ` back to `A_τ → R` recovers `φ`. -/
theorem coend_functional_natural_endo_iso {R A : Type} [CommRing R] [Ring A]
    {H : SweedlerHopf R A} (T : CoendTranscription H) (U : CoendUniversalLift T)
    (hiota_right : ∀ (X : T.Obj), RHom (T.actF X) (regRAct R) →
      RHom (T.actF X) H.actA)
    (hiota_eq : ∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      (hiota_right X ψ).toFun x = T.iota X ψ x) :
    (∀ (φ : RHom H.actA (regRAct R)) {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
      (T.mapMor g).toFun ((coendEndoHom T hiota_right hiota_eq φ X).toFun x) =
        (coendEndoHom T hiota_right hiota_eq φ Y).toFun ((T.mapMor g).toFun x)) ∧
    (∀ (η : ∀ X : T.Obj, RHom (T.actF X) (T.actF X))
      (hnat : ∀ {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
        (T.mapMor g).toFun ((η X).toFun x) = (η Y).toFun ((T.mapMor g).toFun x))
      (X : T.Obj),
      coendEndoHom T hiota_right hiota_eq (U.lift η hnat) X = η X) ∧
    (∀ (φ : RHom H.actA (regRAct R))
      (hnat : ∀ {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
        (T.mapMor g).toFun ((coendEndoHom T hiota_right hiota_eq φ X).toFun x) =
          (coendEndoHom T hiota_right hiota_eq φ Y).toFun ((T.mapMor g).toFun x)),
      U.lift (coendEndoHom T hiota_right hiota_eq φ) hnat = φ) := by
  have hnat_all :
      ∀ (φ : RHom H.actA (regRAct R)) {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
        (T.mapMor g).toFun ((coendEndoHom T hiota_right hiota_eq φ X).toFun x) =
          (coendEndoHom T hiota_right hiota_eq φ Y).toFun ((T.mapMor g).toFun x) := by
    intro φ X Y g x
    change (T.mapMor g).toFun
      (((T.coev X).map fun p => (T.actF X).act (φ.toFun ((hiota_right X p.1).toFun x)) p.2).sum) =
      ((T.coev Y).map fun q =>
        (T.actF Y).act (φ.toFun ((hiota_right Y q.1).toFun ((T.mapMor g).toFun x))) q.2).sum
    rw [(T.mapMor g).mapListSum, List.map_map]
    have hstep1 :
        ((T.coev X).map ((T.mapMor g).toFun ∘ fun p =>
          (T.actF X).act (φ.toFun ((hiota_right X p.1).toFun x)) p.2)).sum =
        ((T.coev X).map fun p =>
          ((T.coev Y).map fun q =>
            (T.actF Y).act
              (q.1.toFun ((T.mapMor g).toFun p.2) * φ.toFun (T.iota X p.1 x)) q.2).sum).sum := by
      refine sum_map_congr _ fun p => ?_
      dsimp only [Function.comp_apply]
      rw [(T.mapMor g).map_act', hiota_eq]
      conv_lhs => rw [← T.snake_right Y ((T.mapMor g).toFun p.2)]
      rw [rAct_list_sum, List.map_map]
      exact sum_map_congr (T.coev Y) fun q => by
        dsimp only [Function.comp_apply]
        rw [← (T.actF Y).mul_act, mul_comm]
    rw [hstep1, list_sum_comm]
    refine sum_map_congr _ fun q => ?_
    rw [← rAct_sum_scalars, hiota_eq, ← T.iota_dinatural g q.1 x]
    congr 1
    conv_rhs => rw [← T.snake_left X (q.1.comp (T.mapMor g))]
    rw [T.iota_linear_left, φ.mapListSum, List.map_map]
    refine sum_map_congr _ fun p => ?_
    dsimp only [Function.comp_apply]
    rw [T.iota_scale_left, φ.map_act']
    rfl
  refine ⟨hnat_all, ?_, ?_⟩
  · intro η hnat X
    ext x
    change ((T.coev X).map fun p =>
      (T.actF X).act ((U.lift η hnat).toFun ((hiota_right X p.1).toFun x)) p.2).sum =
      (η X).toFun x
    rw [sum_map_congr (T.coev X) fun p => by rw [hiota_eq, U.lift_iota]]
    exact T.snake_right X ((η X).toFun x)
  · intro φ hnat
    apply U.iota_ext
    intro X ψ x
    rw [U.lift_iota]
    change ψ.toFun
      (((T.coev X).map fun p => (T.actF X).act (φ.toFun ((hiota_right X p.1).toFun x)) p.2).sum) =
      φ.toFun (T.iota X ψ x)
    rw [ψ.mapListSum, List.map_map]
    conv_rhs => rw [← T.snake_left X ψ]
    rw [T.iota_linear_left, φ.mapListSum, List.map_map]
    refine sum_map_congr _ fun p => ?_
    dsimp only [Function.comp_apply]
    rw [ψ.map_act', hiota_eq, T.iota_scale_left, φ.map_act']
    change φ.toFun (T.iota X p.1 x) * ψ.toFun p.2 = ψ.toFun p.2 * φ.toFun (T.iota X p.1 x)
    ring

/-- Cocentrality of a functional `φ : A → R`:
`∑ φ(a_{(1)}) · a_{(2)} = ∑ φ(a_{(2)}) · a_{(1)}` in `A` for every `a ∈ A`. -/
def IsCocentral {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A)
    (φ : RHom H.actA (regRAct R)) : Prop :=
  ∀ a : A,
    ((H.comul a).map fun p => H.actA.act (φ.toFun p.1) p.2).sum =
    ((H.comul a).map fun p => H.actA.act (φ.toFun p.2) p.1).sum

/-- **Item (1b, forward):** if `φ : A_τ → R` is cocentral, then `ρ_X(φ) = (id_X ⊗ φ) ∘ δ_X` is a
right `A_τ`-comodule morphism on **every** right `A_τ`-comodule `X`. -/
theorem cocentral_implies_comoduleMap {R A X : Type} [CommRing R] [Ring A] [AddCommGroup X]
    {H : SweedlerHopf R A} (MX : RightComodule H X)
    (φ : RHom H.actA (regRAct R)) (hcoc : IsCocentral H φ) :
    IsComoduleMap MX MX (functionalAction MX φ) := by
  intro W _ actW B x
  let T_lhs : RTrilin MX.actX H.actA H.actA actW :=
    { eval := fun x' a₁ a₂ => B.eval x' (H.actA.act (φ.toFun a₂) a₁)
      add_1 := fun x₁ x₂ a₁ a₂ => B.add_left x₁ x₂ _
      zero_1 := fun a₁ a₂ => B.zero_left _
      act_1 := fun r x' a₁ a₂ => B.act_left r x' _
      add_2 := fun x' a₁ a₁' a₂ => by rw [H.actA.act_add, B.add_right]
      zero_2 := fun x' a₂ => by rw [H.actA.act_zero, B.zero_right]
      act_2 := fun r x' a₁ a₂ => by
        rw [← H.actA.mul_act, mul_comm (φ.toFun a₂) r, H.actA.mul_act, B.act_right]
      add_3 := fun x' a₁ a₂ a₂' => by rw [φ.map_add', H.actA.add_act, B.add_right]
      zero_3 := fun x' a₁ => by rw [φ.map_zero', H.actA.zero_act, B.zero_right]
      act_3 := fun r x' a₁ a₂ => by
        rw [φ.map_act']
        change B.eval x' (H.actA.act (r * φ.toFun a₂) a₁) = _
        rw [H.actA.mul_act, B.act_right] }
  let T_rhs : RTrilin MX.actX H.actA H.actA actW :=
    { eval := fun x' a₁ a₂ => B.eval x' (H.actA.act (φ.toFun a₁) a₂)
      add_1 := fun x₁ x₂ a₁ a₂ => B.add_left x₁ x₂ _
      zero_1 := fun a₁ a₂ => B.zero_left _
      act_1 := fun r x' a₁ a₂ => B.act_left r x' _
      add_2 := fun x' a₁ a₁' a₂ => by rw [φ.map_add', H.actA.add_act, B.add_right]
      zero_2 := fun x' a₂ => by rw [φ.map_zero', H.actA.zero_act, B.zero_right]
      act_2 := fun r x' a₁ a₂ => by
        rw [φ.map_act']
        change B.eval x' (H.actA.act (r * φ.toFun a₁) a₂) = _
        rw [H.actA.mul_act, B.act_right]
      add_3 := fun x' a₁ a₂ a₂' => by rw [H.actA.act_add, B.add_right]
      zero_3 := fun x' a₁ => by rw [H.actA.act_zero, B.zero_right]
      act_3 := fun r x' a₁ a₂ => by
        rw [← H.actA.mul_act, mul_comm (φ.toFun a₁) r, H.actA.mul_act, B.act_right] }
  have hlhs_co := MX.coact_coassoc actW T_lhs x
  have hrhs_co := MX.coact_coassoc actW T_rhs x
  have hlhs :
      evalSweedler2 B.eval (MX.coact ((functionalAction MX φ).toFun x)) =
        ((MX.coact x).map fun p =>
          ((MX.coact p.1).map fun q => T_lhs.eval q.1 q.2 p.2).sum).sum := by
    let g := MX.evalCoactHom actW B
    change g.toFun (((MX.coact x).map fun p => MX.actX.act (φ.toFun p.2) p.1).sum) = _
    rw [g.mapListSum, List.map_map]
    refine sum_map_congr _ fun p => ?_
    dsimp only [Function.comp_apply]
    rw [g.map_act']
    change actW.act (φ.toFun p.2) (((MX.coact p.1).map fun q => B.eval q.1 q.2).sum) = _
    rw [rAct_list_sum, List.map_map]
    exact sum_map_congr _ fun q => (B.act_right (φ.toFun p.2) q.1 q.2).symm
  have hrhs :
      ((MX.coact x).map fun p => B.eval ((functionalAction MX φ).toFun p.1) p.2).sum =
        ((MX.coact x).map fun p =>
          ((MX.coact p.1).map fun q => T_rhs.eval q.1 q.2 p.2).sum).sum := by
    refine sum_map_congr _ fun p => ?_
    change B.eval (((MX.coact p.1).map fun q => MX.actX.act (φ.toFun q.2) q.1).sum) p.2 = _
    rw [rBilin_sum_left B p.2, List.map_map]
    exact sum_map_congr _ fun q => by
      dsimp only [Function.comp_apply]
      rw [B.act_left]
      exact (B.act_right (φ.toFun q.2) q.1 p.2).symm
  rw [hlhs, hlhs_co, hrhs, hrhs_co]
  refine sum_map_congr _ fun p => ?_
  have hB := congrArg (B.eval p.1) (hcoc p.2)
  rw [rBilin_sum_right B p.1, rBilin_sum_right B p.1, List.map_map, List.map_map] at hB
  exact hB.symm

/-- **Item (1b, equivalence):** `φ : A_τ → R` is cocentral **if and only if** its components are
`A_τ`-comodule morphisms (tested already on the regular comodule `A_τ`). -/
theorem cocentral_iff_regular_comoduleMap {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (φ : RHom H.actA (regRAct R)) :
    IsCocentral H φ ↔ IsComoduleMap (regularComodule H) (regularComodule H)
      (functionalAction (regularComodule H) φ) := by
  constructor
  · exact fun hcoc => cocentral_implies_comoduleMap (regularComodule H) φ hcoc
  · intro hcom a
    let B : RBilin H.actA H.actA H.actA :=
      { eval := fun x y => H.actA.act (H.counit.toFun x) y
        add_left := fun x₁ x₂ y => by rw [H.counit.map_add', H.actA.add_act]
        zero_left := fun y => by rw [H.counit.map_zero', H.actA.zero_act]
        act_left := fun r x y => by
          rw [H.counit.map_act']
          change H.actA.act (r * H.counit.toFun x) y = _
          rw [H.actA.mul_act]
        add_right := fun x y₁ y₂ => H.actA.act_add _ y₁ y₂
        zero_right := fun x => H.actA.act_zero _
        act_right := fun r x y => by
          rw [← H.actA.mul_act, mul_comm, H.actA.mul_act] }
    have heq := hcom H.actA B a
    have hlhs : evalSweedler2 B.eval (H.comul ((functionalAction (regularComodule H) φ).toFun a)) =
        ((H.comul a).map fun p => H.actA.act (φ.toFun p.2) p.1).sum :=
      H.left_counit ((functionalAction (regularComodule H) φ).toFun a)
    have hcounit_rho : ∀ z : A,
        H.counit.toFun ((functionalAction (regularComodule H) φ).toFun z) = φ.toFun z := by
      intro z
      change H.counit.toFun (((H.comul z).map fun p => H.actA.act (φ.toFun p.2) p.1).sum) =
        φ.toFun z
      rw [H.counit.mapListSum, List.map_map]
      have h1 :
          ((H.comul z).map (H.counit.toFun ∘ fun p => H.actA.act (φ.toFun p.2) p.1)).sum =
            φ.toFun (((H.comul z).map fun p => H.actA.act (H.counit.toFun p.1) p.2).sum) := by
        rw [φ.mapListSum, List.map_map]
        refine sum_map_congr _ fun p => ?_
        dsimp only [Function.comp_apply]
        rw [H.counit.map_act', φ.map_act']
        change φ.toFun p.2 * H.counit.toFun p.1 = H.counit.toFun p.1 * φ.toFun p.2
        ring
      rw [h1, H.left_counit]
    have hrhs :
        ((H.comul a).map fun p =>
          B.eval ((functionalAction (regularComodule H) φ).toFun p.1) p.2).sum =
        ((H.comul a).map fun p => H.actA.act (φ.toFun p.1) p.2).sum := by
      refine sum_map_congr _ fun p => ?_
      simp only [B, hcounit_rho]
    change evalSweedler2 B.eval (H.comul ((functionalAction (regularComodule H) φ).toFun a)) =
      ((H.comul a).map fun p =>
        B.eval ((functionalAction (regularComodule H) φ).toFun p.1) p.2).sum at heq
    rw [hlhs, hrhs] at heq
    exact heq.symm

/-- **Item (1c, "Naturality alone does not"):** on the `2 × 2` upper-triangular coalgebra
`{(c₀₀, c₀₁, c₁₁)} = ℤ × ℤ × ℤ` (`Δ e₀₀ = e₀₀ ⊗ e₀₀`, `Δ e₁₁ = e₁₁ ⊗ e₁₁`,
`Δ e₀₁ = e₀₀ ⊗ e₀₁ + e₀₁ ⊗ e₁₁`), the coordinate functional `φ(c₀₀, c₀₁, c₁₁) = c₀₀` induces a
natural endomorphism of the underlying forgetful functor (`functionalAction_natural`), yet fails
cocentrality on `e₀₁` (`(0, 1, 0) ≠ (0, 0, 0)`). -/
theorem natural_not_cocentral_witness :
    let comul2 : (ℤ × ℤ × ℤ) → List ((ℤ × ℤ × ℤ) × (ℤ × ℤ × ℤ))
      | (a, b, d) =>
          [((a, 0, 0), (1, 0, 0)),
           ((0, 0, d), (0, 0, 1)),
           ((1, 0, 0), (0, b, 0)),
           ((0, b, 0), (0, 0, 1))]
    let φ : (ℤ × ℤ × ℤ) → ℤ := fun p => p.1
    let e01 : ℤ × ℤ × ℤ := (0, 1, 0)
    (((comul2 e01).map fun p => (φ p.1 * p.2.1, φ p.1 * p.2.2.1, φ p.1 * p.2.2.2)).sum ≠
     ((comul2 e01).map fun p => (φ p.2 * p.1.1, φ p.2 * p.1.2.1, φ p.2 * p.1.2.2)).sum) := by
  decide

/-- **Item (2) Twist from a convolution-invertible cocentral functional:**
if `τ_θ` is cocentral and has convolution inverse `τ_θ⁻¹`, then `θ_X = ρ_X(τ_θ)` is an
invertible right `A_τ`-comodule automorphism natural in all comodule morphisms. -/
theorem twist_from_cocentral_invertible {R A X : Type} [CommRing R] [Ring A] [AddCommGroup X]
    {H : SweedlerHopf R A} (MX : RightComodule H X)
    (τθ τθInv : RHom H.actA (regRAct R))
    (hcoc : IsCocentral H τθ)
    (hL : convMul H τθ τθInv = H.counit)
    (hR : convMul H τθInv τθ = H.counit) :
    IsComoduleMap MX MX (functionalAction MX τθ) ∧
    (functionalAction MX τθ).comp (functionalAction MX τθInv) = RHom.id MX.actX ∧
    (functionalAction MX τθInv).comp (functionalAction MX τθ) = RHom.id MX.actX := by
  refine ⟨cocentral_implies_comoduleMap MX τθ hcoc, ?_, ?_⟩
  · rw [← functionalAction_convMul, hL, functionalAction_counit]
  · rw [← functionalAction_convMul, hR, functionalAction_counit]

/-- Universal bilinear `R`-form `r : A × A → R` on `H : SweedlerHopf R A`. -/
abbrev CoQuasiForm {R A : Type} [CommRing R] [Ring A] (H : SweedlerHopf R A) :=
  RBilin H.actA H.actA (regRAct R)

/-- Evaluation of `θ_{X ⊗ Y}(x ⊗ y)` against any `R`-bilinear map `B : X × Y → W`, where the
tensor-product coaction is `δ_{X ⊗ Y}(x ⊗ y) = ∑ (x_{(0)} ⊗ y_{(0)}) ⊗ (x_{(1)} · y_{(1)})`. -/
def thetaTensorEval {R A X Y W : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {H : SweedlerHopf R A} (MX : RightComodule H X) (MY : RightComodule H Y)
    {actW : RAct R W} (τθ : RHom H.actA (regRAct R))
    (B : RBilin MX.actX MY.actX actW) (x : X) (y : Y) : W :=
  ((MX.coact x).map fun px =>
    ((MY.coact y).map fun py =>
      actW.act (τθ.toFun (px.2 * py.2)) (B.eval px.1 py.1)).sum).sum

/-- Evaluation of `c_{Y,X}(c_{X,Y}(θ_X(x) ⊗ θ_Y(y)))` against `B : X × Y → W`, using the
dual-quasitriangular braiding `c_{X,Y}(u ⊗ v) = ∑ r(u_{(1)}, v_{(1)}) · (v_{(0)} ⊗ u_{(0)})`. -/
def doubleBraidingTwistEval {R A X Y W : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {H : SweedlerHopf R A} (MX : RightComodule H X) (MY : RightComodule H Y)
    {actW : RAct R W} (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R))
    (B : RBilin MX.actX MY.actX actW) (x : X) (y : Y) : W :=
  let u := (functionalAction MX τθ).toFun x
  let v := (functionalAction MY τθ).toFun y
  ((MX.coact u).map fun pu =>
    ((MY.coact v).map fun pv =>
      actW.act (r.eval pu.2 pv.2)
        (((MY.coact pv.1).map fun qv =>
          ((MX.coact pu.1).map fun qu =>
            actW.act (r.eval qv.2 qu.2) (B.eval qu.1 qv.1)).sum).sum)).sum).sum

/-- Majid's right-hand double-braiding convolution formula
`∑ r(b_{(1)}, a_{(1)}) · r(a_{(2)}, b_{(2)}) · τ_θ(a_{(3)}) · τ_θ(b_{(3)})`. -/
def doubleBraidingForm {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R)) (a b : A) : R :=
  ((H.comul a).map fun pa =>
    ((H.comul pa.1).map fun qa =>
      ((H.comul b).map fun pb =>
        ((H.comul pb.1).map fun qb =>
          r.eval qb.1 qa.1 * r.eval qa.2 qb.2 * τθ.toFun pa.2 * τθ.toFun pb.2).sum).sum).sum).sum

/-- Left-linear functional `a ↦ ∑_{(qa₁, qa₂) ∈ Δ(a)} r(b₁, qa₁) · r(qa₂, b₂)` for fixed `(b₁, b₂)`. -/
def rDoubleSlice {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (b₁ b₂ : A) : RHom H.actA (regRAct R) :=
  H.evalComulHom (regRAct R) (RBilin.mulR (r.fixLeft b₁) (r.fixRight b₂))

/-- Symmetric right-linear functional `b ↦ ∑_{(qb₁, qb₂) ∈ Δ(b)} r(qb₁, a₁) · r(a₂, qb₂)` for fixed
`(a₁, a₂)`. -/
def rDoubleSliceRight {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (a₁ a₂ : A) : RHom H.actA (regRAct R) :=
  H.evalComulHom (regRAct R) (RBilin.mulR (r.fixRight a₁) (r.fixLeft a₂))

/-- Key multi-stage comodule expansion of `doubleBraidingTwistEval`: unfolds `u = θ_X(x)` and
`v = θ_Y(y)` and applies comodule coassociativity twice on `X` and twice on `Y`. -/
theorem doubleBraidingTwistEval_eq_sweedler {R A X Y W : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
    {H : SweedlerHopf R A} (MX : RightComodule H X) (MY : RightComodule H Y)
    (actW : RAct R W) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R))
    (B : RBilin MX.actX MY.actX actW) (x : X) (y : Y) :
    doubleBraidingTwistEval MX MY r τθ B x y =
      ((MX.coact x).map fun px =>
        ((MY.coact y).map fun py =>
          actW.act (doubleBraidingForm H r τθ px.2 py.2) (B.eval px.1 py.1)).sum).sum := by
  have hX_inner : ∀ (u : X) (b₁ b₂ : A) (yv : Y),
      ((MX.coact u).map fun pu =>
        actW.act (r.eval pu.2 b₂)
          (((MX.coact pu.1).map fun qu =>
            actW.act (r.eval b₁ qu.2) (B.eval qu.1 yv)).sum)).sum =
      ((MX.coact u).map fun pu =>
        ((H.comul pu.2).map fun qa =>
          actW.act (r.eval b₁ qa.1 * r.eval qa.2 b₂) (B.eval pu.1 yv)).sum).sum := by
    intro u b₁ b₂ yv
    let T₁ : RTrilin MX.actX H.actA H.actA actW :=
      RTrilin.ofRHomBilin (B.fixRight yv) (RBilin.mulR (r.fixLeft b₁) (r.fixRight b₂))
    have hco := MX.coact_coassoc actW T₁ u
    have hl :
        ((MX.coact u).map fun pu =>
          actW.act (r.eval pu.2 b₂)
            (((MX.coact pu.1).map fun qu =>
              actW.act (r.eval b₁ qu.2) (B.eval qu.1 yv)).sum)).sum =
        ((MX.coact u).map fun pu =>
          ((MX.coact pu.1).map fun qu => T₁.eval qu.1 qu.2 pu.2).sum).sum := by
      refine sum_map_congr _ fun pu => ?_
      rw [rAct_list_sum, List.map_map]
      exact sum_map_congr _ fun qu => by
        dsimp only [Function.comp_apply]
        change actW.act (r.eval pu.2 b₂) (actW.act (r.eval b₁ qu.2) (B.eval qu.1 yv)) =
          actW.act (r.eval b₁ qu.2 * r.eval pu.2 b₂) (B.eval qu.1 yv)
        rw [← actW.mul_act, mul_comm]
    rw [hl, hco]
    rfl
  unfold doubleBraidingTwistEval
  dsimp only
  set u := (functionalAction MX τθ).toFun x
  set v := (functionalAction MY τθ).toFun y
  have hstep1 :
      ((MX.coact u).map fun pu =>
        ((MY.coact v).map fun pv =>
          actW.act (r.eval pu.2 pv.2)
            (((MY.coact pv.1).map fun qv =>
              ((MX.coact pu.1).map fun qu =>
                actW.act (r.eval qv.2 qu.2) (B.eval qu.1 qv.1)).sum).sum)).sum).sum =
      ((MX.coact u).map fun pu =>
        ((H.comul pu.2).map fun qa =>
          ((MY.coact v).map fun pv =>
            ((H.comul pv.2).map fun qb =>
              actW.act (r.eval qb.1 qa.1 * r.eval qa.2 qb.2) (B.eval pu.1 pv.1)).sum).sum).sum).sum := by
    rw [list_sum_comm (MX.coact u) (MY.coact v)]
    have h1 :
        ((MY.coact v).map fun pv =>
          ((MX.coact u).map fun pu =>
            actW.act (r.eval pu.2 pv.2)
              (((MY.coact pv.1).map fun qv =>
                ((MX.coact pu.1).map fun qu =>
                  actW.act (r.eval qv.2 qu.2) (B.eval qu.1 qv.1)).sum).sum)).sum).sum =
        ((MX.coact u).map fun pu =>
          ((H.comul pu.2).map fun qa =>
            ((MY.coact v).map fun pv =>
              ((MY.coact pv.1).map fun qv =>
                actW.act (r.eval qv.2 qa.1 * r.eval qa.2 pv.2) (B.eval pu.1 qv.1)).sum).sum).sum).sum := by
      have ha :
          ((MY.coact v).map fun pv =>
            ((MX.coact u).map fun pu =>
              actW.act (r.eval pu.2 pv.2)
                (((MY.coact pv.1).map fun qv =>
                  ((MX.coact pu.1).map fun qu =>
                    actW.act (r.eval qv.2 qu.2) (B.eval qu.1 qv.1)).sum).sum)).sum).sum =
          ((MY.coact v).map fun pv =>
            ((MY.coact pv.1).map fun qv =>
              ((MX.coact u).map fun pu =>
                ((H.comul pu.2).map fun qa =>
                  actW.act (r.eval qv.2 qa.1 * r.eval qa.2 pv.2) (B.eval pu.1 qv.1)).sum).sum).sum).sum := by
        refine sum_map_congr _ fun pv => ?_
        have hpush :
            ((MX.coact u).map fun pu =>
              actW.act (r.eval pu.2 pv.2)
                (((MY.coact pv.1).map fun qv =>
                  ((MX.coact pu.1).map fun qu =>
                    actW.act (r.eval qv.2 qu.2) (B.eval qu.1 qv.1)).sum).sum)).sum =
            ((MX.coact u).map fun pu =>
              ((MY.coact pv.1).map fun qv =>
                actW.act (r.eval pu.2 pv.2)
                  (((MX.coact pu.1).map fun qu =>
                    actW.act (r.eval qv.2 qu.2) (B.eval qu.1 qv.1)).sum)).sum).sum := by
          refine sum_map_congr (MX.coact u) fun pu => ?_
          rw [rAct_list_sum, List.map_map]
          rfl
        rw [hpush, list_sum_comm (MX.coact u) (MY.coact pv.1)]
        refine sum_map_congr _ fun qv => ?_
        exact hX_inner u qv.2 pv.2 qv.1
      rw [ha]
      trans ((MY.coact v).map fun pv =>
        ((MX.coact u).map fun pu =>
          ((H.comul pu.2).map fun qa =>
            ((MY.coact pv.1).map fun qv =>
              actW.act (r.eval qv.2 qa.1 * r.eval qa.2 pv.2) (B.eval pu.1 qv.1)).sum).sum).sum).sum
      · refine sum_map_congr _ fun pv => ?_
        rw [list_sum_comm (MY.coact pv.1) (MX.coact u)]
        refine sum_map_congr _ fun pu => ?_
        exact list_sum_comm (MY.coact pv.1) (H.comul pu.2) _
      · rw [list_sum_comm (MY.coact v) (MX.coact u)]
        refine sum_map_congr _ fun pu => ?_
        exact list_sum_comm (MY.coact v) (H.comul pu.2) _
    rw [h1]
    refine sum_map_congr _ fun pu => sum_map_congr _ fun qa => ?_
    let T₂ : RTrilin MY.actX H.actA H.actA actW :=
      RTrilin.ofRHomBilin (B.fixLeft pu.1) (RBilin.mulR (r.fixRight qa.1) (r.fixLeft qa.2))
    exact MY.coact_coassoc actW T₂ v
  rw [hstep1]
  have hexp_v : ∀ (x₀ : X) (qa : A × A),
      ((MY.coact v).map fun pv =>
        ((H.comul pv.2).map fun qb =>
          actW.act (r.eval qb.1 qa.1 * r.eval qa.2 qb.2) (B.eval x₀ pv.1)).sum).sum =
      ((MY.coact y).map fun py =>
        ((H.comul py.2).map fun pb =>
          ((H.comul pb.1).map fun qb =>
            actW.act (r.eval qb.1 qa.1 * r.eval qa.2 qb.2 * τθ.toFun pb.2)
              (B.eval x₀ py.1)).sum).sum).sum := by
    intro x₀ qa
    let φb := rDoubleSliceRight H r qa.1 qa.2
    let By := RBilin.ofRHomScalar (B.fixLeft x₀) φb
    let gy := MY.evalCoactHom actW By
    let Ty := RTrilin.ofRHomBilin (B.fixLeft x₀) (RBilin.mulR φb τθ)
    have h0 :
        ((MY.coact v).map fun pv =>
          ((H.comul pv.2).map fun qb =>
            actW.act (r.eval qb.1 qa.1 * r.eval qa.2 qb.2) (B.eval x₀ pv.1)).sum).sum =
        gy.toFun v := by
      change _ = ((MY.coact v).map fun pv => actW.act (φb.toFun pv.2) (B.eval x₀ pv.1)).sum
      refine sum_map_congr _ fun pv => ?_
      exact (rAct_sum_scalars actW (H.comul pv.2) _ (B.eval x₀ pv.1)).symm
    rw [h0]
    have h1 : gy.toFun v =
        ((MY.coact y).map fun py =>
          ((MY.coact py.1).map fun qy => Ty.eval qy.1 qy.2 py.2).sum).sum := by
      change gy.toFun (((MY.coact y).map fun py => MY.actX.act (τθ.toFun py.2) py.1).sum) = _
      rw [gy.mapListSum, List.map_map]
      refine sum_map_congr _ fun py => ?_
      dsimp only [Function.comp_apply]
      rw [gy.map_act']
      change actW.act (τθ.toFun py.2)
        (((MY.coact py.1).map fun qy => actW.act (φb.toFun qy.2) (B.eval x₀ qy.1)).sum) = _
      rw [rAct_list_sum, List.map_map]
      exact sum_map_congr _ fun qy => by
        dsimp only [Function.comp_apply]
        change actW.act (τθ.toFun py.2) (actW.act (φb.toFun qy.2) (B.eval x₀ qy.1)) =
          actW.act (φb.toFun qy.2 * τθ.toFun py.2) (B.eval x₀ qy.1)
        rw [← actW.mul_act, mul_comm]
    rw [h1, MY.coact_coassoc actW Ty y]
    refine sum_map_congr _ fun py => sum_map_congr _ fun pb => ?_
    change actW.act (((H.comul pb.1).map fun qb => r.eval qb.1 qa.1 * r.eval qa.2 qb.2).sum *
        τθ.toFun pb.2) (B.eval x₀ py.1) = _
    rw [list_sum_mul]
    exact rAct_sum_scalars actW (H.comul pb.1) _ (B.eval x₀ py.1)
  rw [sum_map_congr (MX.coact u) fun pu =>
    sum_map_congr (H.comul pu.2) fun qa => hexp_v pu.1 qa]
  have hexp_u : ∀ (y₀ : Y) (b₁ b₂ : A) (c : R),
      ((MX.coact u).map fun pu =>
        ((H.comul pu.2).map fun qa =>
          actW.act (r.eval b₁ qa.1 * r.eval qa.2 b₂ * c) (B.eval pu.1 y₀)).sum).sum =
      ((MX.coact x).map fun px =>
        ((H.comul px.2).map fun pa =>
          ((H.comul pa.1).map fun qa =>
            actW.act (r.eval b₁ qa.1 * r.eval qa.2 b₂ * τθ.toFun pa.2 * c)
              (B.eval px.1 y₀)).sum).sum).sum := by
    intro y₀ b₁ b₂ c
    let φa := RHom.scale c (rDoubleSlice H r b₁ b₂)
    let Bx := RBilin.ofRHomScalar (B.fixRight y₀) φa
    let gx := MX.evalCoactHom actW Bx
    let Tx := RTrilin.ofRHomBilin (B.fixRight y₀) (RBilin.mulR φa τθ)
    have h0 :
        ((MX.coact u).map fun pu =>
          ((H.comul pu.2).map fun qa =>
            actW.act (r.eval b₁ qa.1 * r.eval qa.2 b₂ * c) (B.eval pu.1 y₀)).sum).sum =
        gx.toFun u := by
      change _ = ((MX.coact u).map fun pu => actW.act (φa.toFun pu.2) (B.eval pu.1 y₀)).sum
      refine sum_map_congr _ fun pu => ?_
      change _ = actW.act (c * ((H.comul pu.2).map fun qa =>
        r.eval b₁ qa.1 * r.eval qa.2 b₂).sum) (B.eval pu.1 y₀)
      rw [list_mul_sum, rAct_sum_scalars]
      exact sum_map_congr _ fun qa => by rw [mul_comm c _]
    rw [h0]
    have h1 : gx.toFun u =
        ((MX.coact x).map fun px =>
          ((MX.coact px.1).map fun qx => Tx.eval qx.1 qx.2 px.2).sum).sum := by
      change gx.toFun (((MX.coact x).map fun px => MX.actX.act (τθ.toFun px.2) px.1).sum) = _
      rw [gx.mapListSum, List.map_map]
      refine sum_map_congr _ fun px => ?_
      dsimp only [Function.comp_apply]
      rw [gx.map_act']
      change actW.act (τθ.toFun px.2)
        (((MX.coact px.1).map fun qx => actW.act (φa.toFun qx.2) (B.eval qx.1 y₀)).sum) = _
      rw [rAct_list_sum, List.map_map]
      exact sum_map_congr _ fun qx => by
        dsimp only [Function.comp_apply]
        change actW.act (τθ.toFun px.2) (actW.act (φa.toFun qx.2) (B.eval qx.1 y₀)) =
          actW.act (φa.toFun qx.2 * τθ.toFun px.2) (B.eval qx.1 y₀)
        rw [← actW.mul_act, mul_comm]
    rw [h1, MX.coact_coassoc actW Tx x]
    refine sum_map_congr _ fun px => sum_map_congr _ fun pa => ?_
    change actW.act ((c * ((H.comul pa.1).map fun qa =>
        r.eval b₁ qa.1 * r.eval qa.2 b₂).sum) * τθ.toFun pa.2) (B.eval px.1 y₀) = _
    rw [list_mul_sum, list_sum_mul, rAct_sum_scalars]
    exact sum_map_congr _ fun qa => by
      congr 1
      ring
  trans ((MY.coact y).map fun py =>
    ((H.comul py.2).map fun pb =>
      ((H.comul pb.1).map fun qb =>
        ((MX.coact u).map fun pu =>
          ((H.comul pu.2).map fun qa =>
            actW.act (r.eval qb.1 qa.1 * r.eval qa.2 qb.2 * τθ.toFun pb.2)
              (B.eval pu.1 py.1)).sum).sum).sum).sum).sum
  · rw [sum_map_congr (MX.coact u) fun pu => list_sum_comm (H.comul pu.2) (MY.coact y) _]
    rw [list_sum_comm (MX.coact u) (MY.coact y)]
    refine sum_map_congr _ fun py => ?_
    rw [sum_map_congr (MX.coact u) fun pu => list_sum_comm (H.comul pu.2) (H.comul py.2) _]
    rw [list_sum_comm (MX.coact u) (H.comul py.2)]
    refine sum_map_congr _ fun pb => ?_
    rw [sum_map_congr (MX.coact u) fun pu => list_sum_comm (H.comul pu.2) (H.comul pb.1) _]
    exact list_sum_comm (MX.coact u) (H.comul pb.1) _
  · rw [sum_map_congr (MY.coact y) fun py =>
      sum_map_congr (H.comul py.2) fun pb =>
        sum_map_congr (H.comul pb.1) fun qb => hexp_u py.1 qb.1 qb.2 (τθ.toFun pb.2)]
    symm
    trans ((MX.coact x).map fun px =>
      ((MY.coact y).map fun py =>
        ((H.comul px.2).map fun pa =>
          ((H.comul pa.1).map fun qa =>
            ((H.comul py.2).map fun pb =>
              ((H.comul pb.1).map fun qb =>
                actW.act (r.eval qb.1 qa.1 * r.eval qa.2 qb.2 * τθ.toFun pa.2 * τθ.toFun pb.2)
                  (B.eval px.1 py.1)).sum).sum).sum).sum).sum).sum
    · refine sum_map_congr _ fun px => sum_map_congr _ fun py => ?_
      unfold doubleBraidingForm
      rw [rAct_sum_scalars]
      refine sum_map_congr _ fun pa => ?_
      rw [rAct_sum_scalars]
      refine sum_map_congr _ fun qa => ?_
      rw [rAct_sum_scalars]
      refine sum_map_congr _ fun pb => ?_
      exact rAct_sum_scalars actW (H.comul pb.1) _ (B.eval px.1 py.1)
    · rw [list_sum_comm (MX.coact x) (MY.coact y)]
      refine sum_map_congr _ fun py => ?_
      rw [sum_map_congr (MX.coact x) fun px =>
        sum_map_congr (H.comul px.2) fun pa =>
          list_sum_comm (H.comul pa.1) (H.comul py.2) _]
      rw [sum_map_congr (MX.coact x) fun px => list_sum_comm (H.comul px.2) (H.comul py.2) _]
      rw [list_sum_comm (MX.coact x) (H.comul py.2)]
      refine sum_map_congr _ fun pb => ?_
      rw [sum_map_congr (MX.coact x) fun px =>
        sum_map_congr (H.comul px.2) fun pa =>
          list_sum_comm (H.comul pa.1) (H.comul pb.1) _]
      rw [sum_map_congr (MX.coact x) fun px => list_sum_comm (H.comul px.2) (H.comul pb.1) _]
      exact list_sum_comm (MX.coact x) (H.comul pb.1) _

/-- `doubleBraidingForm H r τθ` is `R`-linear in its first argument. -/
def doubleBraidingFormLeftHom {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R)) (b : A) :
    RHom H.actA (regRAct R) :=
  let φ_pa1 : RHom H.actA (regRAct R) :=
    RHom.listSum H.actA (regRAct R) (H.comul b) fun pb =>
      RHom.listSum H.actA (regRAct R) (H.comul pb.1) fun qb =>
        RHom.scale (τθ.toFun pb.2) (rDoubleSlice H r qb.1 qb.2)
  H.evalComulHom (regRAct R) (RBilin.mulR φ_pa1 τθ)

theorem doubleBraidingFormLeftHom_apply {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R)) (a b : A) :
    (doubleBraidingFormLeftHom H r τθ b).toFun a = doubleBraidingForm H r τθ a b := by
  unfold doubleBraidingFormLeftHom doubleBraidingForm
  change ((H.comul a).map fun pa =>
    ((H.comul b).map fun pb =>
      ((H.comul pb.1).map fun qb =>
        τθ.toFun pb.2 * ((H.comul pa.1).map fun qa =>
          r.eval qb.1 qa.1 * r.eval qa.2 qb.2).sum).sum).sum * τθ.toFun pa.2).sum = _
  refine sum_map_congr _ fun pa => ?_
  have hpa :
      ((H.comul b).map fun pb =>
        ((H.comul pb.1).map fun qb =>
          τθ.toFun pb.2 * ((H.comul pa.1).map fun qa =>
            r.eval qb.1 qa.1 * r.eval qa.2 qb.2).sum).sum).sum * τθ.toFun pa.2 =
      ((H.comul b).map fun pb =>
        ((H.comul pb.1).map fun qb =>
          ((H.comul pa.1).map fun qa =>
            r.eval qb.1 qa.1 * r.eval qa.2 qb.2 * τθ.toFun pa.2 * τθ.toFun pb.2).sum).sum).sum := by
    rw [list_sum_mul]
    refine sum_map_congr (H.comul b) fun pb => ?_
    rw [list_sum_mul]
    refine sum_map_congr (H.comul pb.1) fun qb => ?_
    rw [list_mul_sum, list_sum_mul]
    exact sum_map_congr (H.comul pa.1) fun qa => by ring
  rw [hpa]
  rw [sum_map_congr (H.comul b) fun pb => list_sum_comm (H.comul pb.1) (H.comul pa.1) _]
  exact list_sum_comm (H.comul b) (H.comul pa.1) _

/-- `doubleBraidingForm H r τθ` is `R`-linear in its second argument. -/
def doubleBraidingFormRightHom {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R)) (a : A) :
    RHom H.actA (regRAct R) :=
  RHom.listSum H.actA (regRAct R) (H.comul a) fun pa =>
    RHom.listSum H.actA (regRAct R) (H.comul pa.1) fun qa =>
      RHom.scale (τθ.toFun pa.2)
        (H.evalComulHom (regRAct R) (RBilin.mulR (rDoubleSliceRight H r qa.1 qa.2) τθ))

theorem doubleBraidingFormRightHom_apply {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R)) (a b : A) :
    (doubleBraidingFormRightHom H r τθ a).toFun b = doubleBraidingForm H r τθ a b := by
  unfold doubleBraidingFormRightHom doubleBraidingForm
  change ((H.comul a).map fun pa =>
    ((H.comul pa.1).map fun qa =>
      τθ.toFun pa.2 * ((H.comul b).map fun pb =>
        ((H.comul pb.1).map fun qb =>
          r.eval qb.1 qa.1 * r.eval qa.2 qb.2).sum * τθ.toFun pb.2).sum).sum).sum = _
  refine sum_map_congr _ fun pa => sum_map_congr _ fun qa => ?_
  rw [list_mul_sum]
  refine sum_map_congr _ fun pb => ?_
  rw [list_sum_mul, list_mul_sum]
  exact sum_map_congr (H.comul pb.1) fun qb => by ring

/-- **Item (3a) Balancing equivalence (`majid1995` Ch. 9):**
the balancing identity `θ_{X ⊗ Y} = c_{Y,X} ∘ c_{X,Y} ∘ (θ_X ⊗ θ_Y)` holds across all right
`A_τ`-comodules `X, Y` (under universal bilinear tensor evaluation) **if and only if**
`τ_θ(a b) = ∑ r(b_{(1)}, a_{(1)}) · r(a_{(2)}, b_{(2)}) · τ_θ(a_{(3)}) · τ_θ(b_{(3)})`
for all `a, b ∈ A_τ`. -/
theorem balancing_iff_doubleBraidingForm {R A : Type} [CommRing R] [Ring A]
    (H : SweedlerHopf R A) (r : CoQuasiForm H) (τθ : RHom H.actA (regRAct R)) :
    (∀ {X Y W : Type} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
      (MX : RightComodule H X) (MY : RightComodule H Y) (actW : RAct R W)
      (B : RBilin MX.actX MY.actX actW) (x : X) (y : Y),
      thetaTensorEval MX MY τθ B x y = doubleBraidingTwistEval MX MY r τθ B x y) ↔
    (∀ a b : A, τθ.toFun (a * b) = doubleBraidingForm H r τθ a b) := by
  constructor
  · intro hbal a b
    let Bcounit := RBilin.mulR H.counit H.counit
    have heq := hbal (regularComodule H) (regularComodule H) (regRAct R) Bcounit a b
    rw [doubleBraidingTwistEval_eq_sweedler] at heq
    have collapse2 : ∀ (Φ : A → A → R)
        (hL : ∀ b' : A, RHom H.actA (regRAct R))
        (hL_eq : ∀ a' b' : A, (hL b').toFun a' = Φ a' b')
        (hR : ∀ a' : A, RHom H.actA (regRAct R))
        (hR_eq : ∀ a' b' : A, (hR a').toFun b' = Φ a' b'),
        ((H.comul a).map fun pa =>
          ((H.comul b).map fun pb =>
            (regRAct R).act (Φ pa.2 pb.2) (Bcounit.eval pa.1 pb.1)).sum).sum = Φ a b := by
      intro Φ hL hL_eq hR hR_eq
      have h1 :
          ((H.comul a).map fun pa =>
            ((H.comul b).map fun pb =>
              (regRAct R).act (Φ pa.2 pb.2) (Bcounit.eval pa.1 pb.1)).sum).sum =
          ((H.comul a).map fun pa => H.counit.toFun pa.1 * Φ pa.2 b).sum := by
        refine sum_map_congr _ fun pa => ?_
        have hb :
            ((H.comul b).map fun pb =>
              (regRAct R).act (Φ pa.2 pb.2) (Bcounit.eval pa.1 pb.1)).sum =
            H.counit.toFun pa.1 *
              (hR pa.2).toFun (((H.comul b).map fun pb =>
                H.actA.act (H.counit.toFun pb.1) pb.2).sum) := by
          rw [(hR pa.2).mapListSum, List.map_map, list_mul_sum]
          refine sum_map_congr _ fun pb => ?_
          dsimp only [Function.comp_apply]
          rw [(hR pa.2).map_act', hR_eq]
          change Φ pa.2 pb.2 * (H.counit.toFun pa.1 * H.counit.toFun pb.1) =
            H.counit.toFun pa.1 * (H.counit.toFun pb.1 * Φ pa.2 pb.2)
          ring
        rw [hb, H.left_counit, hR_eq]
      rw [h1]
      have ha :
          ((H.comul a).map fun pa => H.counit.toFun pa.1 * Φ pa.2 b).sum =
          (hL b).toFun (((H.comul a).map fun pa => H.actA.act (H.counit.toFun pa.1) pa.2).sum) := by
        rw [(hL b).mapListSum, List.map_map]
        refine sum_map_congr _ fun pa => ?_
        dsimp only [Function.comp_apply]
        rw [(hL b).map_act', hL_eq]
        rfl
      rw [ha, H.left_counit, hL_eq]
    have hlhs := collapse2
      (fun a' b' => τθ.toFun (a' * b'))
      (fun b' => τθ.comp (H.mulRightHom b')) (fun _ _ => rfl)
      (fun a' => τθ.comp (H.mulLeftHom a')) (fun _ _ => rfl)
    have hrhs := collapse2
      (fun a' b' => doubleBraidingForm H r τθ a' b')
      (fun b' => doubleBraidingFormLeftHom H r τθ b')
      (fun a' b' => doubleBraidingFormLeftHom_apply H r τθ a' b')
      (fun a' => doubleBraidingFormRightHom H r τθ a')
      (fun a' b' => doubleBraidingFormRightHom_apply H r τθ a' b')
    change ((H.comul a).map fun pa =>
      ((H.comul b).map fun pb =>
        (regRAct R).act (τθ.toFun (pa.2 * pb.2)) (Bcounit.eval pa.1 pb.1)).sum).sum =
      ((H.comul a).map fun px =>
        ((H.comul b).map fun py =>
          (regRAct R).act (doubleBraidingForm H r τθ px.2 py.2) (Bcounit.eval px.1 py.1)).sum).sum
      at heq
    rw [hlhs, hrhs] at heq
    exact heq
  · intro hform X Y W _ _ _ MX MY actW B x y
    rw [doubleBraidingTwistEval_eq_sweedler]
    unfold thetaTensorEval
    refine sum_map_congr _ fun px => sum_map_congr _ fun py => ?_
    rw [hform px.2 py.2]

/-- Contragredient pairing between right `A`-comodules `MX` and `MXstar`:
`∑ ⟨f_{(0)}, x⟩ · f_{(1)} = ∑ ⟨f, x_{(0)}⟩ · S(x_{(1)})` in `A`. -/
structure DualComodulePairing {R A X Xstar : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Xstar]
    (H : SweedlerHopf R A) (MX : RightComodule H X) (MXstar : RightComodule H Xstar) where
  ev : RBilin MXstar.actX MX.actX (regRAct R)
  coact_dual :
    ∀ (f : Xstar) (x : X),
      ((MXstar.coact f).map fun pf => H.actA.act (ev.eval pf.1 x) pf.2).sum =
      ((MX.coact x).map fun px => H.actA.act (ev.eval f px.1) (H.antipode.toFun px.2)).sum

/-- **Item (3b, contragredient comodule form):** for every contragredient dual comodule pair
`(X, X*)`, `⟨θ_{X*}(f), x⟩ = (τ_θ ∘ S)(∑ ⟨f, x_{(0)}⟩ · x_{(1)})`, so `τ_θ ∘ S = τ_θ` implies
`θ_{X*} = (θ_X)*` (`⟨θ_{X*}(f), x⟩ = ⟨f, θ_X(x)⟩`). -/
theorem duality_twist_on_dualPair {R A X Xstar : Type} [CommRing R] [Ring A]
    [AddCommGroup X] [AddCommGroup Xstar]
    {H : SweedlerHopf R A} {MX : RightComodule H X} {MXstar : RightComodule H Xstar}
    (P : DualComodulePairing H MX MXstar) (τθ : RHom H.actA (regRAct R))
    (f : Xstar) (x : X) :
    P.ev.eval ((functionalAction MXstar τθ).toFun f) x =
      ((MX.coact x).map fun px => P.ev.eval f px.1 * τθ.toFun (H.antipode.toFun px.2)).sum ∧
    (τθ.comp H.antipode = τθ →
      P.ev.eval ((functionalAction MXstar τθ).toFun f) x =
        P.ev.eval f ((functionalAction MX τθ).toFun x)) := by
  have h1 : P.ev.eval ((functionalAction MXstar τθ).toFun f) x =
      τθ.toFun (((MXstar.coact f).map fun pf => H.actA.act (P.ev.eval pf.1 x) pf.2).sum) := by
    change P.ev.eval (((MXstar.coact f).map fun pf => MXstar.actX.act (τθ.toFun pf.2) pf.1).sum) x = _
    rw [rBilin_sum_left P.ev x, τθ.mapListSum, List.map_map, List.map_map]
    refine sum_map_congr _ fun pf => ?_
    dsimp only [Function.comp_apply]
    rw [P.ev.act_left, τθ.map_act']
    exact mul_comm _ _
  have h2 :
      τθ.toFun (((MX.coact x).map fun px =>
        H.actA.act (P.ev.eval f px.1) (H.antipode.toFun px.2)).sum) =
      ((MX.coact x).map fun px => P.ev.eval f px.1 * τθ.toFun (H.antipode.toFun px.2)).sum := by
    rw [τθ.mapListSum, List.map_map]
    refine sum_map_congr _ fun px => ?_
    exact τθ.map_act' (P.ev.eval f px.1) (H.antipode.toFun px.2)
  rw [P.coact_dual f x] at h1
  rw [h2] at h1
  refine ⟨h1, fun hS => ?_⟩
  rw [h1]
  change _ = P.ev.eval f (((MX.coact x).map fun px => MX.actX.act (τθ.toFun px.2) px.1).sum)
  rw [rBilin_sum_right P.ev f, List.map_map]
  refine sum_map_congr _ fun px => ?_
  dsimp only [Function.comp_apply]
  have hSpx : τθ.toFun (H.antipode.toFun px.2) = τθ.toFun px.2 :=
    congrArg (fun g => g.toFun px.2) hS
  rw [hSpx, P.ev.act_right]
  change P.ev.eval f px.1 * τθ.toFun px.2 = τθ.toFun px.2 * P.ev.eval f px.1
  ring

/-- Contragredient twist `θ_{X*}(ψ)` on the dual fiber `τ(X)*` of a `CoendTranscription`, defined
by `(id_{X*} ⊗ τ_θ)(δ_{X*}(ψ)) = ∑_{(e^i, e_i)} τ_θ(S(ι_X(ψ, e_i))) · e^i`. -/
def coendDualTwist {R A : Type} [CommRing R] [Ring A] {H : SweedlerHopf R A}
    (T : CoendTranscription H) (τθ : RHom H.actA (regRAct R))
    (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) : RHom (T.actF X) (regRAct R) :=
  RHom.listSum (T.actF X) (regRAct R) (T.coev X) fun p =>
    RHom.scale (τθ.toFun (H.antipode.toFun (T.iota X ψ p.2))) p.1

/-- **Item (3b, full equivalence on projective coend transcriptions):**
on any `CoendTranscription` `(T, U)` where `ι_X(ψ, -)` is `R`-linear in `x`,
the duality law `θ_{X*} = (θ_X)*` holds for all `X, ψ, x` **if and only if**
`τ_θ ∘ S = τ_θ`. -/
theorem duality_iff_antipode_invariant {R A : Type} [CommRing R] [Ring A]
    {H : SweedlerHopf R A} (T : CoendTranscription H) (U : CoendUniversalLift T)
    (hiota_right : ∀ (X : T.Obj), RHom (T.actF X) (regRAct R) → RHom (T.actF X) H.actA)
    (hiota_eq : ∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      (hiota_right X ψ).toFun x = T.iota X ψ x)
    (τθ : RHom H.actA (regRAct R)) :
    (∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      (coendDualTwist T τθ X ψ).toFun x =
        ψ.toFun ((coendEndoHom T hiota_right hiota_eq τθ X).toFun x)) ↔
    τθ.comp H.antipode = τθ := by
  have hlhs_eval : ∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      (coendDualTwist T τθ X ψ).toFun x = τθ.toFun (H.antipode.toFun (T.iota X ψ x)) := by
    intro X ψ x
    let g : RHom (T.actF X) (regRAct R) := τθ.comp (H.antipode.comp (hiota_right X ψ))
    change ((T.coev X).map fun p =>
      τθ.toFun (H.antipode.toFun (T.iota X ψ p.2)) * p.1.toFun x).sum = _
    have hgx : τθ.toFun (H.antipode.toFun (T.iota X ψ x)) = g.toFun x := by
      change _ = τθ.toFun (H.antipode.toFun ((hiota_right X ψ).toFun x))
      rw [hiota_eq]
    rw [hgx]
    conv_rhs => rw [← T.snake_right X x]
    rw [g.mapListSum, List.map_map]
    refine sum_map_congr _ fun p => ?_
    dsimp only [Function.comp_apply]
    rw [g.map_act']
    change τθ.toFun (H.antipode.toFun (T.iota X ψ p.2)) * p.1.toFun x =
      p.1.toFun x * τθ.toFun (H.antipode.toFun ((hiota_right X ψ).toFun p.2))
    rw [hiota_eq]
    ring
  have hrhs_eval : ∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
      ψ.toFun ((coendEndoHom T hiota_right hiota_eq τθ X).toFun x) =
        τθ.toFun (T.iota X ψ x) := by
    intro X ψ x
    change ψ.toFun (((T.coev X).map fun p =>
      (T.actF X).act (τθ.toFun ((hiota_right X p.1).toFun x)) p.2).sum) = _
    rw [ψ.mapListSum, List.map_map]
    conv_rhs => rw [← T.snake_left X ψ]
    rw [T.iota_linear_left, τθ.mapListSum, List.map_map]
    refine sum_map_congr _ fun p => ?_
    dsimp only [Function.comp_apply]
    rw [ψ.map_act', hiota_eq, T.iota_scale_left, τθ.map_act']
    change τθ.toFun (T.iota X p.1 x) * ψ.toFun p.2 = ψ.toFun p.2 * τθ.toFun (T.iota X p.1 x)
    ring
  constructor
  · intro hdual
    apply U.iota_ext
    intro X ψ x
    have h := hdual X ψ x
    rw [hlhs_eval, hrhs_eval] at h
    exact h
  · intro hS X ψ x
    rw [hlhs_eval, hrhs_eval]
    exact congrArg (fun g => g.toFun (T.iota X ψ x)) hS

/-- Hopf pairing `⟨-, -⟩ : A_τ × U → R` between `H : SweedlerHopf R A` and a ribbon algebra `U`
with antipode `antipodeU` (`prop:coend-ribbon-functional` item 4). -/
structure RibbonHopfPairing {R A U : Type} [CommRing R] [Ring A] [Ring U]
    (H : SweedlerHopf R A) where
  pair : U → RHom H.actA (regRAct R)
  pair_one : pair 1 = H.counit
  pair_mul : ∀ u₁ u₂ : U, pair (u₁ * u₂) = convMul H (pair u₁) (pair u₂)
  antipodeU : U → U
  pair_antipode : ∀ (a : A) (u : U), (pair u).toFun (H.antipode.toFun a) = (pair (antipodeU u)).toFun a

/-- **Item (4) Ribbon Hopf pairing evaluation `τ_θ(a) = ⟨a, v⟩` (`kassel1995` Ch. XIV):**
for any central `S_U`-invariant ribbon unit `v : Uˣ` and Drinfeld unit `u_D : Uˣ`:
1. `τ_v := ⟨-, v⟩` is convolution-invertible with inverse `τ_{v⁻¹} := ⟨-, v⁻¹⟩`;
2. `τ_v ∘ S = τ_v`;
3. for every `a ∈ A_τ` and `u ∈ U`,
   `⟨∑ τ_v(a_{(1)}) a_{(2)}, u⟩ = ⟨∑ τ_v(a_{(2)}) a_{(1)}, u⟩`, hence `τ_v` is cocentral whenever
   the pairing separates `A_τ`;
4. the pivotal element `p := u_D * v⁻¹ : Uˣ` satisfies `p * v = u_D`. -/
theorem ribbonHopfPairing_functional_properties {R A U : Type} [CommRing R] [Ring A] [Ring U]
    {H : SweedlerHopf R A} (P : RibbonHopfPairing (U := U) H)
    (v u_D : Uˣ)
    (hv_central : ∀ u : U, u * (v : U) = (v : U) * u)
    (hv_antipode : P.antipodeU (v : U) = (v : U)) :
    let τv := P.pair (v : U)
    let τvInv := P.pair ((v⁻¹ : Uˣ) : U)
    let p_piv : Uˣ := u_D * v⁻¹
    convMul H τv τvInv = H.counit ∧
    convMul H τvInv τv = H.counit ∧
    τv.comp H.antipode = τv ∧
    (∀ (a : A) (u : U),
      (P.pair u).toFun (((H.comul a).map fun p => H.actA.act (τv.toFun p.1) p.2).sum) =
      (P.pair u).toFun (((H.comul a).map fun p => H.actA.act (τv.toFun p.2) p.1).sum)) ∧
    ((∀ x y : A, (∀ u : U, (P.pair u).toFun x = (P.pair u).toFun y) → x = y) →
      IsCocentral H τv) ∧
    p_piv * v = u_D := by
  dsimp only
  have hL : convMul H (P.pair (v : U)) (P.pair ((v⁻¹ : Uˣ) : U)) = H.counit := by
    rw [← P.pair_mul, Units.mul_inv, P.pair_one]
  have hR : convMul H (P.pair ((v⁻¹ : Uˣ) : U)) (P.pair (v : U)) = H.counit := by
    rw [← P.pair_mul, Units.inv_mul, P.pair_one]
  have hS : (P.pair (v : U)).comp H.antipode = P.pair (v : U) := by
    ext a
    change (P.pair (v : U)).toFun (H.antipode.toFun a) = (P.pair (v : U)).toFun a
    rw [P.pair_antipode, hv_antipode]
  have hpair_coc : ∀ (a : A) (u : U),
      (P.pair u).toFun (((H.comul a).map fun p =>
        H.actA.act ((P.pair (v : U)).toFun p.1) p.2).sum) =
      (P.pair u).toFun (((H.comul a).map fun p =>
        H.actA.act ((P.pair (v : U)).toFun p.2) p.1).sum) := by
    intro a u
    have hl :
        (P.pair u).toFun (((H.comul a).map fun p =>
          H.actA.act ((P.pair (v : U)).toFun p.1) p.2).sum) =
        (P.pair ((v : U) * u)).toFun a := by
      rw [P.pair_mul, (P.pair u).mapListSum, List.map_map]
      change _ = ((H.comul a).map fun p => (P.pair (v : U)).toFun p.1 * (P.pair u).toFun p.2).sum
      refine sum_map_congr _ fun p => ?_
      exact (P.pair u).map_act' ((P.pair (v : U)).toFun p.1) p.2
    have hr :
        (P.pair u).toFun (((H.comul a).map fun p =>
          H.actA.act ((P.pair (v : U)).toFun p.2) p.1).sum) =
        (P.pair (u * (v : U))).toFun a := by
      rw [P.pair_mul, (P.pair u).mapListSum, List.map_map]
      change _ = ((H.comul a).map fun p => (P.pair u).toFun p.1 * (P.pair (v : U)).toFun p.2).sum
      refine sum_map_congr _ fun p => ?_
      dsimp only [Function.comp_apply]
      rw [(P.pair u).map_act']
      change (P.pair (v : U)).toFun p.2 * (P.pair u).toFun p.1 =
        (P.pair u).toFun p.1 * (P.pair (v : U)).toFun p.2
      ring
    rw [hl, hr, hv_central u]
  refine ⟨hL, hR, hS, hpair_coc, ?_, by group⟩
  intro hsep a
  exact hsep _ _ (hpair_coc a)

/-- Concrete non-vacuous `[CommRing R]` co-ribbon Hopf algebra witness on the group algebra
`R[ℤ/2ℤ]` (`Z2Alg R`): `1 = (1, 0)`, `g = (0, 1)`, `g² = 1`, super-braiding form
`r(g^i, g^j) = (−1)^{ij}`, and non-counital ribbon functional `τ_θ(a₀ + a₁ g) = a₀ − a₁`. -/
structure Z2Alg (R : Type*) where
  c0 : R
  c1 : R

namespace Z2Alg

@[ext] theorem ext {R : Type*} {x y : Z2Alg R} (h0 : x.c0 = y.c0) (h1 : x.c1 = y.c1) : x = y := by
  cases x; cases y; simp only [mk.injEq]; exact ⟨h0, h1⟩

section Z2Ring

variable {R : Type*} [CommRing R]

instance : Zero (Z2Alg R) := ⟨⟨0, 0⟩⟩
instance : One (Z2Alg R) := ⟨⟨1, 0⟩⟩
instance : Add (Z2Alg R) := ⟨fun x y => ⟨x.c0 + y.c0, x.c1 + y.c1⟩⟩
instance : Neg (Z2Alg R) := ⟨fun x => ⟨-x.c0, -x.c1⟩⟩
instance : Sub (Z2Alg R) := ⟨fun x y => ⟨x.c0 - y.c0, x.c1 - y.c1⟩⟩
instance : Mul (Z2Alg R) := ⟨fun x y => ⟨x.c0 * y.c0 + x.c1 * y.c1, x.c0 * y.c1 + x.c1 * y.c0⟩⟩

@[simp] theorem c0_zero : (0 : Z2Alg R).c0 = 0 := rfl
@[simp] theorem c1_zero : (0 : Z2Alg R).c1 = 0 := rfl
@[simp] theorem c0_one : (1 : Z2Alg R).c0 = 1 := rfl
@[simp] theorem c1_one : (1 : Z2Alg R).c1 = 0 := rfl
@[simp] theorem c0_add (x y : Z2Alg R) : (x + y).c0 = x.c0 + y.c0 := rfl
@[simp] theorem c1_add (x y : Z2Alg R) : (x + y).c1 = x.c1 + y.c1 := rfl
@[simp] theorem c0_neg (x : Z2Alg R) : (-x).c0 = -x.c0 := rfl
@[simp] theorem c1_neg (x : Z2Alg R) : (-x).c1 = -x.c1 := rfl
@[simp] theorem c0_sub (x y : Z2Alg R) : (x - y).c0 = x.c0 - y.c0 := rfl
@[simp] theorem c1_sub (x y : Z2Alg R) : (x - y).c1 = x.c1 - y.c1 := rfl
@[simp] theorem c0_mul (x y : Z2Alg R) : (x * y).c0 = x.c0 * y.c0 + x.c1 * y.c1 := rfl
@[simp] theorem c1_mul (x y : Z2Alg R) : (x * y).c1 = x.c0 * y.c1 + x.c1 * y.c0 := rfl

instance : CommRing (Z2Alg R) where
  add_assoc a b c := by ext <;> simp [add_assoc]
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  add_comm a b := by ext <;> simp [add_comm]
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  mul_comm a b := by ext <;> simp <;> ring

end Z2Ring

def actZ2 (R : Type) [CommRing R] : RAct R (Z2Alg R) where
  act r x := ⟨r * x.c0, r * x.c1⟩
  one_act x := by ext <;> simp
  mul_act r s x := by ext <;> simp [mul_assoc]
  add_act r s x := by ext <;> simp [add_mul]
  act_add r x y := by ext <;> simp [mul_add]
  act_zero r := by ext <;> simp
  zero_act x := by ext <;> simp

@[simp] theorem c0_act {R : Type} [CommRing R] (r : R) (x : Z2Alg R) :
    ((actZ2 R).act r x).c0 = r * x.c0 := rfl

@[simp] theorem c1_act {R : Type} [CommRing R] (r : R) (x : Z2Alg R) :
    ((actZ2 R).act r x).c1 = r * x.c1 := rfl

def hopfZ2 (R : Type) [CommRing R] : SweedlerHopf R (Z2Alg R) where
  actA := actZ2 R
  act_mul_left r a b := by ext <;> simp <;> ring
  act_mul_right r a b := by ext <;> simp <;> ring
  comul a := [(⟨a.c0, 0⟩, ⟨1, 0⟩), (⟨0, a.c1⟩, ⟨0, 1⟩)]
  counit :=
    { toFun := fun a => a.c0 + a.c1
      map_zero' := by simp
      map_add' := fun a b => by simp; ring
      map_act' := fun r a => by simp [regRAct]; ring }
  antipode := RHom.id (actZ2 R)
  counit_one := by simp
  counit_mul a b := by simp; ring
  comul_linear := by
    intro W _ actW B
    have heval : ∀ a : Z2Alg R,
        evalSweedler2 B.eval [(⟨a.c0, 0⟩, ⟨1, 0⟩), (⟨0, a.c1⟩, ⟨0, 1⟩)] =
          actW.act a.c0 (B.eval ⟨1, 0⟩ ⟨1, 0⟩) + actW.act a.c1 (B.eval ⟨0, 1⟩ ⟨0, 1⟩) := by
      intro a
      have h0 : (⟨a.c0, 0⟩ : Z2Alg R) = (actZ2 R).act a.c0 ⟨1, 0⟩ := by ext <;> simp
      have h1 : (⟨0, a.c1⟩ : Z2Alg R) = (actZ2 R).act a.c1 ⟨0, 1⟩ := by ext <;> simp
      simp only [evalSweedler2, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
      rw [h0, h1, B.act_left, B.act_left]
    refine ⟨?_, ?_, ?_⟩
    · rw [heval]; simp [actW.zero_act]
    · intro a b
      rw [heval, heval, heval]
      simp only [c0_add, c1_add, actW.add_act]
      abel
    · intro r a
      rw [heval, heval]
      simp only [c0_act, c1_act, actW.mul_act, actW.act_add]
  comul_one := by
    intro W _ actW B
    simp only [evalSweedler2, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      add_zero, c0_one, c1_one]
    have hz : (⟨0, (0 : R)⟩ : Z2Alg R) = 0 := rfl
    rw [hz, B.zero_left, add_zero]
    rfl
  comul_mul := by
    intro W _ actW B a b
    have hl : ∀ x : Z2Alg R,
        evalSweedler2 B.eval [(⟨x.c0, 0⟩, ⟨1, 0⟩), (⟨0, x.c1⟩, ⟨0, 1⟩)] =
          actW.act x.c0 (B.eval ⟨1, 0⟩ ⟨1, 0⟩) + actW.act x.c1 (B.eval ⟨0, 1⟩ ⟨0, 1⟩) := by
      intro x
      have h0 : (⟨x.c0, 0⟩ : Z2Alg R) = (actZ2 R).act x.c0 ⟨1, 0⟩ := by ext <;> simp
      have h1 : (⟨0, x.c1⟩ : Z2Alg R) = (actZ2 R).act x.c1 ⟨0, 1⟩ := by ext <;> simp
      simp only [evalSweedler2, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
      rw [h0, h1, B.act_left, B.act_left]
    rw [hl]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
    have p00 : (⟨a.c0, 0⟩ : Z2Alg R) * ⟨b.c0, 0⟩ = (actZ2 R).act (a.c0 * b.c0) ⟨1, 0⟩ := by
      ext <;> simp
    have p01 : (⟨a.c0, 0⟩ : Z2Alg R) * ⟨0, b.c1⟩ = (actZ2 R).act (a.c0 * b.c1) ⟨0, 1⟩ := by
      ext <;> simp
    have p10 : (⟨0, a.c1⟩ : Z2Alg R) * ⟨b.c0, 0⟩ = (actZ2 R).act (a.c1 * b.c0) ⟨0, 1⟩ := by
      ext <;> simp
    have p11 : (⟨0, a.c1⟩ : Z2Alg R) * ⟨0, b.c1⟩ = (actZ2 R).act (a.c1 * b.c1) ⟨1, 0⟩ := by
      ext <;> simp
    have u00 : (⟨1, 0⟩ : Z2Alg R) * ⟨1, 0⟩ = ⟨1, 0⟩ := by ext <;> simp
    have u01 : (⟨1, 0⟩ : Z2Alg R) * ⟨0, 1⟩ = ⟨0, 1⟩ := by ext <;> simp
    have u10 : (⟨0, 1⟩ : Z2Alg R) * ⟨1, 0⟩ = ⟨0, 1⟩ := by ext <;> simp
    have u11 : (⟨0, 1⟩ : Z2Alg R) * ⟨0, 1⟩ = ⟨1, 0⟩ := by ext <;> simp
    rw [p00, p01, p10, p11, u00, u01, u10, u11,
      B.act_left, B.act_left, B.act_left, B.act_left]
    simp only [c0_mul, c1_mul, actW.add_act]
    abel
  coassoc := by
    intro W _ actW T a
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
    have z0 : (⟨0, (0 : R)⟩ : Z2Alg R) = 0 := rfl
    simp only [z0, T.zero_1, T.zero_2]
  left_counit a := by
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
    ext <;> simp
  right_counit a := by
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
    ext <;> simp

@[simp] theorem c0_hopfAct {R : Type} [CommRing R] (r : R) (x : Z2Alg R) :
    ((hopfZ2 R).actA.act r x).c0 = r * x.c0 := rfl

@[simp] theorem c1_hopfAct {R : Type} [CommRing R] (r : R) (x : Z2Alg R) :
    ((hopfZ2 R).actA.act r x).c1 = r * x.c1 := rfl

def superFormZ2 (R : Type) [CommRing R] : CoQuasiForm (hopfZ2 R) where
  eval a b := a.c0 * b.c0 + a.c0 * b.c1 + a.c1 * b.c0 - a.c1 * b.c1
  add_left x₁ x₂ y := by simp; ring
  zero_left y := by simp
  act_left r x y := by simp [regRAct]; ring
  add_right x y₁ y₂ := by simp; ring
  zero_right x := by simp
  act_right r x y := by simp [regRAct]; ring

def ribbonFunctionalZ2 (R : Type) [CommRing R] : RHom (hopfZ2 R).actA (regRAct R) where
  toFun a := a.c0 - a.c1
  map_zero' := by simp
  map_add' a b := by simp; ring
  map_act' r a := by simp [regRAct]; ring

/-- Concrete non-vacuity over every `[CommRing R]`: `ribbonFunctionalZ2` on `hopfZ2 R` is
cocentral, self-inverse under convolution, antipode-invariant, satisfies Majid's double-braiding
balancing equation with `superFormZ2 R`, and over `ℤ` is strictly distinct from `ε` (`−1 ≠ 1`). -/
theorem z2CoRibbonHopf_nonvacuous (R : Type) [CommRing R] :
    IsCocentral (hopfZ2 R) (ribbonFunctionalZ2 R) ∧
    convMul (hopfZ2 R) (ribbonFunctionalZ2 R) (ribbonFunctionalZ2 R) = (hopfZ2 R).counit ∧
    (ribbonFunctionalZ2 R).comp (hopfZ2 R).antipode = ribbonFunctionalZ2 R ∧
    (∀ a b : Z2Alg R,
      (ribbonFunctionalZ2 R).toFun (a * b) =
        doubleBraidingForm (hopfZ2 R) (superFormZ2 R) (ribbonFunctionalZ2 R) a b) ∧
    (ribbonFunctionalZ2 ℤ).toFun ⟨0, 1⟩ ≠ (hopfZ2 ℤ).counit.toFun ⟨0, 1⟩ := by
  refine ⟨?_, ?_, rfl, ?_, by decide⟩
  · intro a
    simp only [hopfZ2, ribbonFunctionalZ2, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_nil, add_zero]
    ext <;> simp
  · ext a
    simp only [convMul, SweedlerHopf.evalComulHom, evalSweedler2, RBilin.mulR,
      hopfZ2, ribbonFunctionalZ2, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    ring
  · intro a b
    simp only [doubleBraidingForm, hopfZ2, superFormZ2, ribbonFunctionalZ2,
      List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, c0_mul, c1_mul]
    ring

end Z2Alg

/-- **`prop:coend-ribbon-functional` (`qou-44y8`, `majid1995` Ch. 9–10).**
Packages items (1)–(4) over any `[CommRing R]`:
1. Convolution associativity/unitality, natural comodule action, `IsCocentral ↔` comodule morphism,
   two-way bijection with natural endomorphisms of `τ`, and the natural-but-non-cocentral witness;
2. Invertible natural comodule twist `θ_X = (id_X ⊗ τ_θ) ∘ δ_X` from cocentral convolution-invertible
   `τ_θ`;
3. Exact equivalences `θ_{X ⊗ Y} = c_{Y,X} c_{X,Y} (θ_X ⊗ θ_Y) ↔ τ_θ(ab) = r_{21} * r * (τ_θ ⊗ τ_θ)`
   and `θ_{X*} = (θ_X)* ↔ τ_θ ∘ S = τ_θ`;
4. Ribbon Hopf pairing evaluation `τ_θ(a) = ⟨a, v⟩` and concrete non-vacuous `R[ℤ/2ℤ]` instance. -/
theorem coend_ribbon_functional_complete {R : Type} [CommRing R] :
    (∀ {A : Type} [Ring A] (H : SweedlerHopf R A) (φ ψ χ : RHom H.actA (regRAct R)),
      convMul H (convMul H φ ψ) χ = convMul H φ (convMul H ψ χ) ∧
      convMul H H.counit φ = φ ∧
      convMul H φ H.counit = φ ∧
      (IsCocentral H φ ↔
        IsComoduleMap (regularComodule H) (regularComodule H)
          (functionalAction (regularComodule H) φ))) ∧
    (∀ {A X : Type} [Ring A] [AddCommGroup X] {H : SweedlerHopf R A}
      (MX : RightComodule H X) (τθ τθInv : RHom H.actA (regRAct R)),
      IsCocentral H τθ →
      convMul H τθ τθInv = H.counit →
      convMul H τθInv τθ = H.counit →
      IsComoduleMap MX MX (functionalAction MX τθ) ∧
      (functionalAction MX τθ).comp (functionalAction MX τθInv) = RHom.id MX.actX ∧
      (functionalAction MX τθInv).comp (functionalAction MX τθ) = RHom.id MX.actX) ∧
    (∀ {A : Type} [Ring A] (H : SweedlerHopf R A) (r : CoQuasiForm H)
      (τθ : RHom H.actA (regRAct R)),
      ((∀ {X Y W : Type} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup W]
          (MX : RightComodule H X) (MY : RightComodule H Y) (actW : RAct R W)
          (B : RBilin MX.actX MY.actX actW) (x : X) (y : Y),
          thetaTensorEval MX MY τθ B x y = doubleBraidingTwistEval MX MY r τθ B x y) ↔
        (∀ a b : A, τθ.toFun (a * b) = doubleBraidingForm H r τθ a b))) ∧
    (∀ {A : Type} [Ring A] {H : SweedlerHopf R A}
      (T : CoendTranscription H) (U : CoendUniversalLift T)
      (hiota_right : ∀ (X : T.Obj), RHom (T.actF X) (regRAct R) → RHom (T.actF X) H.actA)
      (hiota_eq : ∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
        (hiota_right X ψ).toFun x = T.iota X ψ x)
      (τθ : RHom H.actA (regRAct R)),
      (∀ (η : ∀ X : T.Obj, RHom (T.actF X) (T.actF X))
        (hnat : ∀ {X Y : T.Obj} (g : T.Mor X Y) (x : T.fiber X),
          (T.mapMor g).toFun ((η X).toFun x) = (η Y).toFun ((T.mapMor g).toFun x))
        (X : T.Obj),
        coendEndoHom T hiota_right hiota_eq (U.lift η hnat) X = η X) ∧
      ((∀ (X : T.Obj) (ψ : RHom (T.actF X) (regRAct R)) (x : T.fiber X),
          (coendDualTwist T τθ X ψ).toFun x =
            ψ.toFun ((coendEndoHom T hiota_right hiota_eq τθ X).toFun x)) ↔
        τθ.comp H.antipode = τθ)) ∧
    (∀ {A U : Type} [Ring A] [Ring U] {H : SweedlerHopf R A}
      (P : RibbonHopfPairing (U := U) H) (v u_D : Uˣ),
      (∀ u : U, u * (v : U) = (v : U) * u) →
      P.antipodeU (v : U) = (v : U) →
      convMul H (P.pair (v : U)) (P.pair ((v⁻¹ : Uˣ) : U)) = H.counit ∧
      (P.pair (v : U)).comp H.antipode = P.pair (v : U) ∧
      (u_D * v⁻¹) * v = u_D) ∧
    (IsCocentral (Z2Alg.hopfZ2 R) (Z2Alg.ribbonFunctionalZ2 R) ∧
      convMul (Z2Alg.hopfZ2 R) (Z2Alg.ribbonFunctionalZ2 R) (Z2Alg.ribbonFunctionalZ2 R) =
        (Z2Alg.hopfZ2 R).counit ∧
      (∀ a b : Z2Alg R,
        (Z2Alg.ribbonFunctionalZ2 R).toFun (a * b) =
          doubleBraidingForm (Z2Alg.hopfZ2 R) (Z2Alg.superFormZ2 R)
            (Z2Alg.ribbonFunctionalZ2 R) a b)) :=
  ⟨fun H φ ψ χ =>
     ⟨convMul_assoc H φ ψ χ,
      convMul_counit_left H φ,
      convMul_counit_right H φ,
      cocentral_iff_regular_comoduleMap H φ⟩,
   fun MX τθ τθInv hcoc hL hR => twist_from_cocentral_invertible MX τθ τθInv hcoc hL hR,
   fun H r τθ => balancing_iff_doubleBraidingForm H r τθ,
   fun T U hiota_right hiota_eq τθ =>
     ⟨(coend_functional_natural_endo_iso T U hiota_right hiota_eq).2.1,
      duality_iff_antipode_invariant T U hiota_right hiota_eq τθ⟩,
   fun P v u_D hcent hanti =>
     ⟨(ribbonHopfPairing_functional_properties P v u_D hcent hanti).1,
      (ribbonHopfPairing_functional_properties P v u_D hcent hanti).2.2.1,
      (ribbonHopfPairing_functional_properties P v u_D hcent hanti).2.2.2.2.2⟩,
   ⟨(Z2Alg.z2CoRibbonHopf_nonvacuous R).1,
    (Z2Alg.z2CoRibbonHopf_nonvacuous R).2.1,
    (Z2Alg.z2CoRibbonHopf_nonvacuous R).2.2.2.1⟩⟩

end CoendRibbonFunctional

end QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon
