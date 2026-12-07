import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Multi-Strand Photon Tower Vertex and `H₁₂ → H₆ → H₃` Ocneanu Factorisation

Division-free `[CommRing R]` formalization accompanying content block
`prop:gamma-gamma-two-nucleon-tower-vertex`.

Establishes four algebraic invariants of multi-strand two-photon pair-creation
towers across the three-, six-, nine-, and twelve-strand Hecke algebras:

1. **Linking-neutral chiral-vertex reduction and cabled climbing exclusion**:
   every monomial in a multi-strand product of four-term photons
   `1 + φ₀ σᵢ + φ₁ σᵢ₊₁ + φ₀₁ (σᵢ σᵢ₊₁⁻¹)` has total writhe equal to the count
   of single-crossing factors (`monomialWrithe_eq_singleCrossingCount`), so
   vanishing writhe forces pure chiral-vertex words
   (`writhe_zero_iff_pure_chiral_vertices`), whereas the cabled climbing support
   `(q - σ₀)(q - σ₂) Σ₁ᶜ` has writhes in `[4c, 4c + 2]` and admits zero
   writhe-neutral terms for `c ≥ 1` (`cabledSupportWrithe_ne_zero`).
2. **Upward `+1`-staircase telescoping** (`staircaseProduct_eq_endpoints`): in
   any group `G`, `∏_{j=0}^{k-1} (gⱼ gⱼ₊₁⁻¹) = g₀ gₖ⁻¹`.
3. **Three-strand Hecke chiral-vertex trace and quark-parity decomposition**:
   proves `(s₂ - h • 1)` is the two-sided inverse of `s₂` under
   `s₂ * s₂ = h • s₂ + 1`, expands `V = s₁ s₂ - h • s₁` in the six-word
   normal-form basis with `trH3(V) = z^2 - h * z`, and establishes the
   division-free quark-parity identities `s - s⁻¹ = h • 1` and
   `s + s⁻¹ = 2 • s - h • 1`.
4. **Iterated `H₁₂ → H₉ → H₆ → H₃` Ocneanu tower factorisation**: proves both
   the two-nucleon descent `two_nucleon_H12_to_H6_descent` onto `B₆` and the
   complete four-block descent `full_tower_H12_to_H3_descent` onto `B₃`, plus a
   constructive `[CommRing R]` inhabitation witness `scalarOcneanuBlockStep`.
-/

-- Ref: [jones1985] Jones, Bull. Amer. Math. Soc. 12 (1985) 103-111
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987) 335-388
-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988) 349-383
-- Ref: [hoefsmit1974] Hoefsmit, Representations of Hecke algebras of finite groups with BN-pairs

namespace QOU.NuclearInteractions.GammaGammaTwoNucleonTowerVertex

section PhotonMonomialNeutralityAndStaircase

/-- Term selected from one four-term photon factor
`γᵢ = 1 + φ₀ σᵢ + φ₁ σᵢ₊₁ + φ₀₁ (σᵢ σᵢ₊₁⁻¹)`. -/
inductive PhotonTermChoice
  | one
  | leftCrossing
  | rightCrossing
  | chiralVertex
  deriving DecidableEq, Repr

/-- Writhe of a single photon-factor term (`0` on `1` and `Vᵢ`, `+1` on single
positive crossings `σᵢ` and `σᵢ₊₁`). -/
def choiceWrithe : PhotonTermChoice → ℤ
  | .one => 0
  | .leftCrossing => 1
  | .rightCrossing => 1
  | .chiralVertex => 0

/-- Count of single-crossing terms (`σᵢ` or `σᵢ₊₁`) chosen in a multi-photon
monomial. -/
def singleCrossingCount : List PhotonTermChoice → ℕ
  | [] => 0
  | .leftCrossing :: cs => 1 + singleCrossingCount cs
  | .rightCrossing :: cs => 1 + singleCrossingCount cs
  | .one :: cs => singleCrossingCount cs
  | .chiralVertex :: cs => singleCrossingCount cs

/-- Total writhe of a multi-photon monomial across any number of strands `N`. -/
def monomialWrithe : List PhotonTermChoice → ℤ
  | [] => 0
  | c :: cs => choiceWrithe c + monomialWrithe cs

/-- Total writhe of any multi-photon monomial equals the integer cast of its
single-crossing factor count. -/
theorem monomialWrithe_eq_singleCrossingCount (cs : List PhotonTermChoice) :
    monomialWrithe cs = (singleCrossingCount cs : ℤ) := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    cases c <;> simp [monomialWrithe, choiceWrithe, singleCrossingCount, ih]

/-- Vanishing of `singleCrossingCount` characterizes monomials built solely from
identity and chiral-vertex factors. -/
theorem singleCrossingCount_eq_zero_iff (cs : List PhotonTermChoice) :
    singleCrossingCount cs = 0 ↔
      ∀ c ∈ cs, c = .one ∨ c = .chiralVertex := by
  induction cs with
  | nil => simp [singleCrossingCount]
  | cons c cs ih =>
    cases c <;> simp [singleCrossingCount, ih]

/-- Arbitrary-strand linking-neutral chiral-vertex reduction: a photon-product
monomial has total writhe `0` if and only if every factor contributed `1` or a
chiral vertex `Vᵢ = σᵢ σᵢ₊₁⁻¹`. -/
theorem writhe_zero_iff_pure_chiral_vertices (cs : List PhotonTermChoice) :
    monomialWrithe cs = 0 ↔
      ∀ c ∈ cs, c = .one ∨ c = .chiralVertex := by
  rw [monomialWrithe_eq_singleCrossingCount, Nat.cast_eq_zero, singleCrossingCount_eq_zero_iff]

/-- Writhe of each support word in `(q · 1 - σ₀)(q · 1 - σ₂) Σ₁ᶜ`, indexed by
whether `σ₀` (`b₀`) and `σ₂` (`b₂`) are selected alongside `c` powers of the
writhe-`4` cabled crossing `Σ₁ = σ₁ σ₀ σ₂ σ₁`. -/
def cabledSupportWrithe (b₀ b₂ : Bool) (c : ℕ) : ℤ :=
  (if b₀ then 1 else 0) + (if b₂ then 1 else 0) + 4 * (c : ℤ)

/-- Every support word of `(q · 1 - σ₀)(q · 1 - σ₂) Σ₁ᶜ` has writhe in
`[4c, 4c + 2]`. -/
theorem cabledSupportWrithe_bounds (b₀ b₂ : Bool) (c : ℕ) :
    4 * (c : ℤ) ≤ cabledSupportWrithe b₀ b₂ c ∧
      cabledSupportWrithe b₀ b₂ c ≤ 4 * (c : ℤ) + 2 := by
  cases b₀ <;> cases b₂ <;> simp [cabledSupportWrithe] <;> omega

/-- For every `c ≥ 1`, no support word of the cabled climbing family has
vanishing writhe. -/
theorem cabledSupportWrithe_ne_zero (b₀ b₂ : Bool) {c : ℕ} (hc : 1 ≤ c) :
    cabledSupportWrithe b₀ b₂ c ≠ 0 := by
  have hb := (cabledSupportWrithe_bounds b₀ b₂ c).1
  omega

/-- Left-to-right product `∏_{j=0}^{k-1} (gⱼ gⱼ₊₁⁻¹)` of `+1`-shifted chiral
vertices in an arbitrary group `G`. -/
def staircaseProduct {G : Type*} [Group G] (g : ℕ → G) : ℕ → G
  | 0 => 1
  | k + 1 => staircaseProduct g k * (g k * (g (k + 1))⁻¹)

/-- Upward `+1`-staircase telescoping: for every `k`, the shifted product
collapses to the endpoint element `g 0 * (g k)⁻¹`. -/
theorem staircaseProduct_eq_endpoints {G : Type*} [Group G] (g : ℕ → G) (k : ℕ) :
    staircaseProduct g k = g 0 * (g k)⁻¹ := by
  induction k with
  | zero => simp [staircaseProduct]
  | succ k ih =>
    rw [staircaseProduct, ih, mul_assoc, inv_mul_cancel_left]

end PhotonMonomialNeutralityAndStaircase

section HeckeChiralVertexAndQuarkParity

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

private theorem sum_fin6 {M : Type*} [AddCommMonoid M] (f : Fin 6 → M) :
    (∑ i : Fin 6, f i) = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 := by
  have huniv : (Finset.univ : Finset (Fin 6)) = {0, 1, 2, 3, 4, 5} := by decide
  rw [huniv,
    Finset.sum_insert (by decide),
    Finset.sum_insert (by decide),
    Finset.sum_insert (by decide),
    Finset.sum_insert (by decide),
    Finset.sum_insert (by decide),
    Finset.sum_singleton]
  ac_rfl

/-- Six-element Jones--Wenzl normal-form word basis `1, s₁, s₂, s₁s₂, s₂s₁, s₁s₂s₁`
of a three-strand Hecke subalgebra. -/
def word3 (s₁ s₂ : A) : Fin 6 → A
  | 0 => 1
  | 1 => s₁
  | 2 => s₂
  | 3 => s₁ * s₂
  | 4 => s₂ * s₁
  | 5 => s₁ * s₂ * s₁

/-- Markov trace values on the six normal-form words of `H₃` with parameter `z`
and Hecke difference `h = q - q⁻¹`. -/
def trWord3 (h z : R) : Fin 6 → R
  | 0 => 1
  | 1 => z
  | 2 => z
  | 3 => z ^ 2
  | 4 => z ^ 2
  | 5 => h * z ^ 2 + z

/-- Linear combination `∑ᵢ cᵢ • word3ᵢ` in a three-strand Hecke block. -/
def elt3 (s₁ s₂ : A) (c : Fin 6 → R) : A :=
  ∑ i, c i • word3 s₁ s₂ i

/-- Three-strand Markov trace `∑ᵢ cᵢ * trWord3ᵢ` on normal-form coordinate vectors. -/
def trH3 (h z : R) (c : Fin 6 → R) : R :=
  ∑ i, c i * trWord3 h z i

/-- Under the quadratic Hecke relation `s * s = h • s + 1`, the element
`s - h • 1` is the two-sided multiplicative inverse of `s`. -/
theorem hecke_inv_mul_and_mul_inv (s : A) (h : R) (hs : s * s = h • s + 1) :
    s * (s - h • 1) = 1 ∧ (s - h • 1) * s = 1 := by
  let ch : A := algebraMap R A h
  have hs' : s * s = ch * s + 1 := by simpa [ch, Algebra.smul_def] using hs
  have h1 : h • (1 : A) = ch := by simp [ch, Algebra.smul_def]
  have hcomm : ch * s = s * ch := Algebra.commutes h s
  rw [h1]
  refine ⟨?_, ?_⟩
  · calc
      s * (s - ch) = s * s - s * ch := by noncomm_ring
      _ = (ch * s + 1) - ch * s := by rw [hs', ← hcomm]
      _ = 1 := by noncomm_ring
  · calc
      (s - ch) * s = s * s - ch * s := by noncomm_ring
      _ = (ch * s + 1) - ch * s := by rw [hs']
      _ = 1 := by noncomm_ring

/-- Normal-form coordinate vector of the chiral vertex `V = s₁ s₂⁻¹ = s₁ s₂ - h s₁`. -/
def chiralVertexCoeffs (h : R) : Fin 6 → R
  | 1 => -h
  | 3 => 1
  | _ => 0

/-- Expansion of the chiral vertex `s₁ * (s₂ - h • 1)` in the `word3` normal-form basis. -/
theorem chiralVertex_eq_elt3 (s₁ s₂ : A) (h : R) :
    s₁ * (s₂ - h • 1) = elt3 s₁ s₂ (chiralVertexCoeffs h) := by
  let ch : A := algebraMap R A h
  have hcomm : s₁ * ch = ch * s₁ := (Algebra.commutes h s₁).symm
  simp only [elt3, sum_fin6, chiralVertexCoeffs, word3, zero_smul, neg_smul, one_smul]
  have h1 : h • (1 : A) = ch := by simp [ch, Algebra.smul_def]
  have hs₁ : h • s₁ = ch * s₁ := by simp [ch, Algebra.smul_def]
  rw [h1, hs₁]
  calc
    s₁ * (s₂ - ch) = s₁ * s₂ - s₁ * ch := by noncomm_ring
    _ = s₁ * s₂ - ch * s₁ := by rw [hcomm]
    _ = 0 + -(ch * s₁) + 0 + s₁ * s₂ + 0 + 0 := by noncomm_ring

/-- Exact Markov trace `trH3(V) = z^2 - h * z` of the chiral vertex. -/
theorem trH3_chiralVertex (h z : R) :
    trH3 h z (chiralVertexCoeffs h) = z ^ 2 - h * z := by
  simp [trH3, sum_fin6, chiralVertexCoeffs, trWord3]
  ring

/-- Division-free difference and bar-symmetric sum identities for the
single-generator quark-parity letters `s` and `s⁻¹ = s - h • 1`. -/
theorem quarkParity_diff_and_barSum (s : A) (h : R) :
    s - (s - h • 1) = h • (1 : A) ∧
      s + (s - h • 1) = (2 : R) • s - h • (1 : A) := by
  let ch : A := algebraMap R A h
  have h1 : h • (1 : A) = ch := by simp [ch, Algebra.smul_def]
  have h2 : (2 : R) • s = s + s := by
    have two_eq : (2 : R) = 1 + 1 := by ring
    rw [two_eq, add_smul, one_smul]
  rw [h1, h2]
  refine ⟨by noncomm_ring, by noncomm_ring⟩

end HeckeChiralVertexAndQuarkParity

section IteratedOcneanuTowerFactorisation

/-- Two-step Jones--Ocneanu conditional-expectation datum collapsing a shifted
three-strand block `⟨s₁, s₂⟩` onto a lower tower subalgebra `B ≤ A₁ ≤ A` with
Hecke parameter `h` and Markov parameter `z`. -/
structure OcneanuBlockStep (R : Type*) (A : Type*)
    [CommRing R] [Ring A] [Algebra R A]
    (B A₁ : Subalgebra R A) (h z : R) where
  /-- Inclusion of the target tower level `B` into the intermediate level `A₁`. -/
  sub_le : B ≤ A₁
  /-- First shifted Hecke generator (lying in `A₁`). -/
  s₁ : A
  /-- Second shifted Hecke generator (top strand of the block). -/
  s₂ : A
  /-- Membership `s₁ ∈ A₁`. -/
  s₁_mem : s₁ ∈ A₁
  /-- Quadratic Hecke relation on `s₁`. -/
  s₁_hecke : s₁ * s₁ = h • s₁ + 1
  /-- Inner conditional expectation `A → A` onto `B` peeling `s₁`. -/
  E₁ : A →ₗ[R] A
  /-- Outer conditional expectation `A → A` onto `A₁` peeling `s₂`. -/
  E₂ : A →ₗ[R] A
  /-- `E₂` acts as the identity on `A₁`. -/
  E₂_id : ∀ a ∈ A₁, E₂ a = a
  /-- Markov peel identity for `E₂` along `s₂`. -/
  E₂_peel : ∀ a ∈ A₁, ∀ c ∈ A₁, E₂ (a * s₂ * c) = z • (a * c)
  /-- `E₁` acts as the identity on `B`. -/
  E₁_id : ∀ b ∈ B, E₁ b = b
  /-- Markov peel identity for `E₁` along `s₁`. -/
  E₁_peel : ∀ a ∈ B, ∀ c ∈ B, E₁ (a * s₁ * c) = z • (a * c)

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Composite block projection `𝒫 = E₁ ∘ E₂ : A → A` collapsing one three-strand
level onto `B`. -/
def OcneanuBlockStep.project {B A₁ : Subalgebra R A} {h z : R}
    (S : OcneanuBlockStep R A B A₁ h z) (x : A) : A :=
  S.E₁ (S.E₂ x)

/-- Per-word Ocneanu factorisation `𝒫(b * word3ᵢ) = trWord3ᵢ • b` for `b ∈ B`. -/
theorem OcneanuBlockStep.project_mul_word3 {B A₁ : Subalgebra R A} {h z : R}
    (S : OcneanuBlockStep R A B A₁ h z) {b : A} (hb : b ∈ B) (i : Fin 6) :
    S.project (b * word3 S.s₁ S.s₂ i) = trWord3 h z i • b := by
  have hbA : b ∈ A₁ := S.sub_le hb
  have h1B : (1 : A) ∈ B := B.one_mem
  have h1A : (1 : A) ∈ A₁ := A₁.one_mem
  have hbs : b * S.s₁ ∈ A₁ := A₁.mul_mem hbA S.s₁_mem
  have e_bs : S.E₁ (b * S.s₁) = z • b := by
    simpa using S.E₁_peel b hb 1 h1B
  fin_cases i
  · simp only [project, word3, trWord3, mul_one, one_smul]
    rw [S.E₂_id b hbA, S.E₁_id b hb]
  · simp only [project, word3, trWord3]
    rw [S.E₂_id _ hbs, e_bs]
  · simp only [project, word3, trWord3]
    have hpeel := S.E₂_peel b hbA 1 h1A
    simp only [mul_one] at hpeel
    rw [hpeel, map_smul, S.E₁_id b hb]
  · simp only [project, word3, trWord3]
    have hpeel := S.E₂_peel (b * S.s₁) hbs 1 h1A
    simp only [mul_one] at hpeel
    rw [← mul_assoc, hpeel, map_smul, e_bs, smul_smul, pow_two]
  · simp only [project, word3, trWord3]
    have hpeel := S.E₂_peel b hbA S.s₁ S.s₁_mem
    rw [← mul_assoc, hpeel, map_smul, e_bs, smul_smul, pow_two]
  · simp only [project, word3, trWord3]
    have hpeel := S.E₂_peel (b * S.s₁) hbs S.s₁ S.s₁_mem
    rw [show b * (S.s₁ * S.s₂ * S.s₁) = b * S.s₁ * S.s₂ * S.s₁ by simp only [mul_assoc],
      hpeel, map_smul, mul_assoc, S.s₁_hecke, mul_add, mul_one, mul_smul_comm,
      map_add, map_smul, e_bs, S.E₁_id b hb, smul_add, smul_smul, smul_smul, add_smul]
    congr 1
    ring_nf

/-- Linear Ocneanu block factorisation `𝒫(b * elt3 c) = trH3 c • b` for every
`b ∈ B` and every normal-form element `elt3 S.s₁ S.s₂ c`. -/
theorem OcneanuBlockStep.project_mul_elt3 {B A₁ : Subalgebra R A} {h z : R}
    (S : OcneanuBlockStep R A B A₁ h z) {b : A} (hb : b ∈ B) (c : Fin 6 → R) :
    S.project (b * elt3 S.s₁ S.s₂ c) = trH3 h z c • b := by
  simp only [project, elt3, trH3, Finset.mul_sum, mul_smul_comm, map_sum, map_smul, Finset.sum_smul]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hw := S.project_mul_word3 hb i
  simp only [project] at hw
  rw [hw, smul_smul]

/-- Two-nucleon `H₁₂ → H₆` Ocneanu tower descent: for any six-strand two-nucleon
element `w₁₂ ∈ B₆` and any two shifted three-strand elements on strands `6..8`
and `9..11`, sequential projection `𝒫_{9→6} ∘ 𝒫_{12→9}` evaluates to
`(trH3 c₃ * trH3 c₄) • w₁₂ ∈ B₆`. -/
theorem two_nucleon_H12_to_H6_descent
    {B₆ A₇ B₉ A₁₀ : Subalgebra R A} {h z : R}
    (h₆₉ : B₆ ≤ B₉)
    (S₉ : OcneanuBlockStep R A B₆ A₇ h z)
    (S₁₂ : OcneanuBlockStep R A B₉ A₁₀ h z)
    {w₁₂ : A} (hw : w₁₂ ∈ B₆)
    (c₃ c₄ : Fin 6 → R)
    (hc₃ : elt3 S₉.s₁ S₉.s₂ c₃ ∈ B₉) :
    S₉.project (S₁₂.project (w₁₂ * elt3 S₉.s₁ S₉.s₂ c₃ * elt3 S₁₂.s₁ S₁₂.s₂ c₄)) =
      (trH3 h z c₃ * trH3 h z c₄) • w₁₂ ∧
      (trH3 h z c₃ * trH3 h z c₄) • w₁₂ ∈ B₆ := by
  refine ⟨?_, B₆.smul_mem hw _⟩
  have hw₉ : w₁₂ * elt3 S₉.s₁ S₉.s₂ c₃ ∈ B₉ := B₉.mul_mem (h₆₉ hw) hc₃
  rw [S₁₂.project_mul_elt3 hw₉ c₄]
  simp only [OcneanuBlockStep.project, map_smul]
  change trH3 h z c₄ • S₉.project (w₁₂ * elt3 S₉.s₁ S₉.s₂ c₃) = _
  rw [S₉.project_mul_elt3 hw c₃, smul_smul, mul_comm]

/-- Complete `H₁₂ → H₉ → H₆ → H₃` Ocneanu tower factorisation when the six-strand
operator factors into `x₁ ∈ B₃` and a disjoint second-block element `y⁽²⁾` on
strands `3..5`. -/
theorem full_tower_H12_to_H3_descent
    {B₃ A₄ B₆ A₇ B₉ A₁₀ : Subalgebra R A} {h z : R}
    (h₃₆ : B₃ ≤ B₆) (h₆₉ : B₆ ≤ B₉)
    (S₆ : OcneanuBlockStep R A B₃ A₄ h z)
    (S₉ : OcneanuBlockStep R A B₆ A₇ h z)
    (S₁₂ : OcneanuBlockStep R A B₉ A₁₀ h z)
    {x₁ : A} (hx₁ : x₁ ∈ B₃)
    (c₂ c₃ c₄ : Fin 6 → R)
    (hc₂ : elt3 S₆.s₁ S₆.s₂ c₂ ∈ B₆)
    (hc₃ : elt3 S₉.s₁ S₉.s₂ c₃ ∈ B₉) :
    S₆.project (S₉.project (S₁₂.project
      (x₁ * elt3 S₆.s₁ S₆.s₂ c₂ * elt3 S₉.s₁ S₉.s₂ c₃ * elt3 S₁₂.s₁ S₁₂.s₂ c₄))) =
      (trH3 h z c₂ * trH3 h z c₃ * trH3 h z c₄) • x₁ ∧
      (trH3 h z c₂ * trH3 h z c₃ * trH3 h z c₄) • x₁ ∈ B₃ := by
  refine ⟨?_, B₃.smul_mem hx₁ _⟩
  have hw₆ : x₁ * elt3 S₆.s₁ S₆.s₂ c₂ ∈ B₆ := B₆.mul_mem (h₃₆ hx₁) hc₂
  have h12_6 := (two_nucleon_H12_to_H6_descent h₆₉ S₉ S₁₂ hw₆ c₃ c₄ hc₃).1
  rw [h12_6]
  simp only [OcneanuBlockStep.project, map_smul]
  change (trH3 h z c₃ * trH3 h z c₄) • S₆.project (x₁ * elt3 S₆.s₁ S₆.s₂ c₂) = _
  rw [S₆.project_mul_elt3 hx₁ c₂, smul_smul]
  congr 1
  ring

/-- Whole-ring `R`-subalgebra of `R` without requiring `OrderTop` imports. -/
def wholeSubalgebra (R : Type*) [CommRing R] : Subalgebra R R where
  carrier := Set.univ
  mul_mem' _ _ := trivial
  one_mem' := trivial
  add_mem' _ _ := trivial
  zero_mem' := trivial
  algebraMap_mem' _ := trivial

/-- Constructive index-character inhabitation witness of `OcneanuBlockStep` over
an arbitrary commutative ring `R` and invertible parameter `q : Rˣ`. -/
def scalarOcneanuBlockStep (R : Type*) [CommRing R] (q : Rˣ) :
    OcneanuBlockStep R R (wholeSubalgebra R) (wholeSubalgebra R) ((q : R) - (↑q⁻¹ : R)) (q : R) where
  sub_le := le_rfl
  s₁ := (q : R)
  s₂ := (q : R)
  s₁_mem := trivial
  s₁_hecke := by
    simp only [smul_eq_mul]
    have hq : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
    calc
      (q : R) * (q : R) = (q : R) * (q : R) - (↑q⁻¹ : R) * (q : R) + 1 := by
        rw [hq]; ring
      _ = ((q : R) - (↑q⁻¹ : R)) * (q : R) + 1 := by ring
  E₁ := LinearMap.id
  E₂ := LinearMap.id
  E₂_id _ _ := rfl
  E₂_peel a _ c _ := by simp [smul_eq_mul]; ring
  E₁_id _ _ := rfl
  E₁_peel a _ c _ := by simp [smul_eq_mul]; ring

end IteratedOcneanuTowerFactorisation

section WritheFromWords

/-- Writhe as the exponent-sum homomorphism on braid words (free group on the
generators `σⱼ`); it factors through `Bₙ` because the braid relations are
exponent-sum homogeneous. -/
def writheHom : FreeGroup ℕ →* Multiplicative ℤ :=
  FreeGroup.lift fun _ => Multiplicative.ofAdd 1

/-- The braid word of the term chosen from the photon on strands `(i, i+1, i+2)`:
`1`, `σᵢ`, `σᵢ₊₁`, or the chiral vertex `Vᵢ = σᵢ σᵢ₊₁⁻¹`. -/
def choiceWord (i : ℕ) : PhotonTermChoice → FreeGroup ℕ
  | .one => 1
  | .leftCrossing => FreeGroup.of i
  | .rightCrossing => FreeGroup.of (i + 1)
  | .chiralVertex => FreeGroup.of i * (FreeGroup.of (i + 1))⁻¹

/-- The writhe assigned to each photon term is the exponent sum of its braid word. -/
theorem writheHom_choiceWord (i : ℕ) (c : PhotonTermChoice) :
    Multiplicative.toAdd (writheHom (choiceWord i c)) = choiceWrithe c := by
  cases c <;> simp [writheHom, choiceWord, choiceWrithe]

/-- Braid word of a multi-photon monomial: the product of the chosen terms, each
photon placed on its own strand triple `(iₖ, iₖ+1, iₖ+2)`. -/
def monomialWord : List (ℕ × PhotonTermChoice) → FreeGroup ℕ
  | [] => 1
  | p :: ps => choiceWord p.1 p.2 * monomialWord ps

/-- **Part 1, derived.** The exponent-sum writhe of the braid word of any photon
monomial, on any strands, equals the number of single-crossing factors. -/
theorem writhe_monomialWord (l : List (ℕ × PhotonTermChoice)) :
    Multiplicative.toAdd (writheHom (monomialWord l)) =
      (singleCrossingCount (l.map Prod.snd) : ℤ) := by
  rw [← monomialWrithe_eq_singleCrossingCount]
  induction l with
  | nil => simp [monomialWord, monomialWrithe]
  | cons p ps ih =>
    simp only [monomialWord, map_mul, toAdd_mul, List.map_cons, monomialWrithe,
      writheHom_choiceWord, ih]

/-- **Part 1, linking-neutral reduction on braid words.** A photon monomial's braid
word has writhe `0` iff every factor contributed `1` or a chiral vertex `Vᵢ`. -/
theorem writhe_monomialWord_eq_zero_iff (l : List (ℕ × PhotonTermChoice)) :
    Multiplicative.toAdd (writheHom (monomialWord l)) = 0 ↔
      ∀ p ∈ l, p.2 = .one ∨ p.2 = .chiralVertex := by
  rw [writhe_monomialWord, Nat.cast_eq_zero, singleCrossingCount_eq_zero_iff]
  simp only [List.mem_map, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]

end WritheFromWords

section Headline

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Headline for `prop:gamma-gamma-two-nucleon-tower-vertex`**: the four parts.
(1) writhe of every photon-monomial braid word is the single-crossing count, so
writhe `0` forces pure chiral-vertex words, and the cabled support writhes avoid `0`
for `c ≥ 1`; (2) `+1`-staircase telescoping in any group; (3) the Hecke inverse
`s⁻¹ = s − h`, `V = s₁s₂ − h s₁`, `tr_{H₃}(V) = z² − h z`, and the quark-parity
identities; (4) the `H₁₂ → H₆` and `H₁₂ → H₃` Ocneanu descents. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gamma-gamma-two-nucleon-tower-vertex.md
theorem gamma_gamma_two_nucleon_tower_vertex
    {B₃ A₄ B₆ A₇ B₉ A₁₀ : Subalgebra R A} {h z : R}
    (h₃₆ : B₃ ≤ B₆) (h₆₉ : B₆ ≤ B₉)
    (S₆ : OcneanuBlockStep R A B₃ A₄ h z)
    (S₉ : OcneanuBlockStep R A B₆ A₇ h z)
    (S₁₂ : OcneanuBlockStep R A B₉ A₁₀ h z)
    (s₁ s₂ : A) (hs₂ : s₂ * s₂ = h • s₂ + 1) :
    -- (1)
    (∀ l : List (ℕ × PhotonTermChoice),
      Multiplicative.toAdd (writheHom (monomialWord l)) =
        (singleCrossingCount (l.map Prod.snd) : ℤ) ∧
      (Multiplicative.toAdd (writheHom (monomialWord l)) = 0 ↔
        ∀ p ∈ l, p.2 = .one ∨ p.2 = .chiralVertex)) ∧
    (∀ (b₀ b₂ : Bool) (c : ℕ), 1 ≤ c →
      4 * (c : ℤ) ≤ cabledSupportWrithe b₀ b₂ c ∧
        cabledSupportWrithe b₀ b₂ c ≤ 4 * (c : ℤ) + 2 ∧
        cabledSupportWrithe b₀ b₂ c ≠ 0) ∧
    -- (2)
    (∀ {G : Type} [Group G] (g : ℕ → G) (k : ℕ), staircaseProduct g k = g 0 * (g k)⁻¹) ∧
    -- (3)
    (s₂ * (s₂ - h • 1) = 1 ∧ (s₂ - h • 1) * s₂ = 1) ∧
    s₁ * (s₂ - h • 1) = elt3 s₁ s₂ (chiralVertexCoeffs h) ∧
    trH3 h z (chiralVertexCoeffs h) = z ^ 2 - h * z ∧
    (s₂ - (s₂ - h • 1) = h • (1 : A) ∧ s₂ + (s₂ - h • 1) = (2 : R) • s₂ - h • (1 : A)) ∧
    -- (4)
    (∀ w₁₂ : A, w₁₂ ∈ B₆ → ∀ c₃ c₄ : Fin 6 → R, elt3 S₉.s₁ S₉.s₂ c₃ ∈ B₉ →
      S₉.project (S₁₂.project (w₁₂ * elt3 S₉.s₁ S₉.s₂ c₃ * elt3 S₁₂.s₁ S₁₂.s₂ c₄)) =
        (trH3 h z c₃ * trH3 h z c₄) • w₁₂) ∧
    (∀ x₁ : A, x₁ ∈ B₃ → ∀ c₂ c₃ c₄ : Fin 6 → R,
      elt3 S₆.s₁ S₆.s₂ c₂ ∈ B₆ → elt3 S₉.s₁ S₉.s₂ c₃ ∈ B₉ →
      S₆.project (S₉.project (S₁₂.project
        (x₁ * elt3 S₆.s₁ S₆.s₂ c₂ * elt3 S₉.s₁ S₉.s₂ c₃ * elt3 S₁₂.s₁ S₁₂.s₂ c₄))) =
        (trH3 h z c₂ * trH3 h z c₃ * trH3 h z c₄) • x₁) :=
  ⟨fun l => ⟨writhe_monomialWord l, writhe_monomialWord_eq_zero_iff l⟩,
    fun b₀ b₂ _ hc => ⟨(cabledSupportWrithe_bounds b₀ b₂ _).1,
      (cabledSupportWrithe_bounds b₀ b₂ _).2, cabledSupportWrithe_ne_zero b₀ b₂ hc⟩,
    fun g k => staircaseProduct_eq_endpoints g k,
    hecke_inv_mul_and_mul_inv s₂ h hs₂,
    chiralVertex_eq_elt3 s₁ s₂ h,
    trH3_chiralVertex h z,
    quarkParity_diff_and_barSum s₂ h,
    fun _ hw c₃ c₄ hc₃ => (two_nucleon_H12_to_H6_descent h₆₉ S₉ S₁₂ hw c₃ c₄ hc₃).1,
    fun _ hx c₂ c₃ c₄ hc₂ hc₃ =>
      (full_tower_H12_to_H3_descent h₃₆ h₆₉ S₆ S₉ S₁₂ hx c₂ c₃ c₄ hc₂ hc₃).1⟩

end Headline

end QOU.NuclearInteractions.GammaGammaTwoNucleonTowerVertex
