import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Vacuum-Ring `(k, δ)`, Quadratic Aether Extension `AetherExt k δ`, Formal-Group Pullback, and Pre-Fibre Hypothesis Separation (`qou-dq3c` / `qou-64k5`)

Foundational pre-transcription `[CommRing]` formalization in `QOU/PreTranscription/` (`0` unproved
goals, `0` custom axioms, `0` `ℝ`/`ℂ` or analytic imports, `0` `[Field]` or `field_simp`, `0` array
or linear-space imports, `0` `pre-transcription-audit.py` zone violations):

1. **Section 1 — Vacuum-Ring `(K, δ)` Chebyshev Pullback (`V1`, Zero Chiral Root `q`):**
   - Defines `chebS δ : ℕ → K` (`s_0 = 2, s_1 = δ, s_{n+2} = δ s_{n+1} - s_n`) and
     `chebU δ : ℕ → K` (`u_0 = 0, u_1 = 1, u_{n+2} = δ u_{n+1} - u_n`) over **any** `[CommRing K]`.
   - Proves over `(K, δ)` alone (with **zero** chiral parameter `q`):
     * Cassini determinant identity `chebU δ (n + 1) ^ 2 - chebU δ n * chebU δ (n + 2) = 1` (`chebU_cassini`);
     * General `s_n`-to-`u_n` bridge `chebS δ (n + 1) = chebU δ (n + 2) - chebU δ n` (`chebS_succ_eq_chebU_sub`);
     * Exact vacuum evaluations `chebU δ 2 = δ`, `chebU δ 3 = δ² - 1 = hSq δ + 3`,
       `chebU δ 4 = δ * (δ² - 2)`, palindromic Borromean core
       `borromeanCoreVacuum δ = 3 - (hSq δ)² * chebU δ 3`, Higgs Plancherel-to-Coleman–Weinberg
       identity `2 * chebU δ 3 - (chebU δ 3 + 3) = δ² - 4`, and bulk quantum-pressure scalar
       `qBulkVacuum δ := δ - 2` (`vacuum_ring_chebyshev_and_observables`).

2. **Section 2 — Quadratic Aether Extension `AetherExt K δ` (`V2`, `K[x] / (x² - δ x + 1)`):**
   - Constructs `[CommRing (AetherExt K δ)]` on the explicit rank-2 pair carrier `K × K` with
     multiplication `(a₁, b₁) * (a₂, b₂) = (a₁ a₂ - b₁ b₂, a₁ b₂ + b₁ a₂ + δ b₁ b₂)` (`0` polynomial
     quotient or linear-map overhead).
   - Exhibits canonical base ring map `ofBase K δ : K →+* AetherExt K δ`, fundamental chiral root
     `qRoot δ = ⟨0, 1⟩`, and inverse `qiRoot δ = ⟨δ, -1⟩` satisfying
     `qRoot δ ^ 2 - ofBase K δ δ * qRoot δ + 1 = 0`, `qRoot δ * qiRoot δ = 1`, and
     `qRoot δ + qiRoot δ = ofBase K δ δ`.
   - Constructs the Galois deck involution `deck K δ : AetherExt K δ →+* AetherExt K δ`
     (`⟨a, b⟩ ↦ ⟨a + δ b, -b⟩`) satisfying `deck (deck u) = u`, `deck (ofBase c) = ofBase c`,
     `deck (qRoot δ) = qiRoot δ`, and `deck (qiRoot δ) = qRoot δ`.
   - Proves the **universal `AetherExt` specialization & uniqueness theorem** (`liftAetherExt_spec_and_unique`)
     and the **Chebyshev pullback theorem** (`cheb_pullback_specialization`): in **any** `[CommRing R]`
     with `q * qi = 1` and `δ = q + qi`, `chebS (q + qi) n = q ^ n + qi ^ n` and
     `chebU (q + qi) n = ∑ j ∈ Finset.range n, q ^ (n - 1 - j) * qi ^ j`.

3. **Section 3 — Multiplicative Formal-Group Law Pulled Back from `[Field]` to Any `[CommRing R]`
   (`aether-parameter-formal-group` Pullback):**
   - For **any** units `q * qi = 1` and `q' * qi' = 1` in `[CommRing R]`, with `ħ := 1 - qi`,
     `ħ' := 1 - qi'`, and `ħ_prod := 1 - qi * qi'`, proves `ħ_prod = ħ + ħ' - ħ * ħ'` and
     `q * (q + qi - 2) = (q - 1) ^ 2` (plus its universal `AetherExt K δ` specialization) with
     **zero** field or division hypothesis (`aether_formal_group_law_commRing`).

4. **Section 4 — Explicit `V1`-vs-`V2` and Pre-`τ`-vs-Post-`τ` Algebraic Separation Witnesses:**
   - Proves over `AetherExt ℤ δ` that `id` and `deck ℤ δ` agree identically on all `V1` vacuum scalars
     `ofBase ℤ δ c` while `qRoot δ ≠ qiRoot δ` (`V1` does not determine chirality `V2`), and exhibits
     identical `V2` `(ℤ, δ, AetherExt ℤ δ)` algebra coexisting with distinct post-`τ` fibre ranks
     `n = 2` (`Nat.choose 2 2 = 1`) vs `n = 3` (`Nat.choose 3 2 = 3 ≠ 1`).
-/

namespace QOU.PreTranscription.T2VacuumAetherHypothesisStrata

/-! ## Section 1: Vacuum-Ring `(K, δ)` Chebyshev Pullback (`V1`, Zero Chiral Root `q`) -/

/-- First-kind Chebyshev / power-sum polynomial `s_n(δ)` (`s_0 = 2, s_1 = δ, s_{n+2} = δ s_{n+1} - s_n`)
over any `[CommRing K]` (`V1` vacuum ring, `0` chiral root `q`). -/
def chebS {K : Type*} [CommRing K] (δ : K) : ℕ → K
  | 0 => 2
  | 1 => δ
  | n + 2 => δ * chebS δ (n + 1) - chebS δ n

/-- Second-kind Chebyshev / quantum-dimension polynomial `u_n(δ)` (`u_0 = 0, u_1 = 1, u_{n+2} = δ u_{n+1} - u_n`)
over any `[CommRing K]` (`V1` vacuum ring, `0` chiral root `q`). -/
def chebU {K : Type*} [CommRing K] (δ : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * chebU δ (n + 1) - chebU δ n

/-- Bar-even squared Hecke skein discriminant `h² = δ² - 4` in the vacuum ring `(K, δ)`. -/
def hSq {K : Type*} [CommRing K] (δ : K) : K :=
  δ ^ 2 - 4

/-- Bar-even Borromean symmetric core `3 - (δ² - 4)² (δ² - 1)` pulled back to the vacuum ring `(K, δ)`. -/
def borromeanCoreVacuum {K : Type*} [CommRing K] (δ : K) : K :=
  3 - (δ ^ 2 - 4) ^ 2 * (δ ^ 2 - 1)

/-- Bar-invariant bulk quantum-pressure coordinate `δ - 2` at the classical point `δ = 2`. -/
def qBulkVacuum {K : Type*} [CommRing K] (δ : K) : K :=
  δ - 2

/-- **Cassini Identity in the Vacuum Ring `(K, δ)` (`Section 1A`, Zero `q`):**
For every `[CommRing K]`, `δ : K`, and `n : ℕ`,
`chebU δ (n + 1) ^ 2 - chebU δ n * chebU δ (n + 2) = 1`. -/
theorem chebU_cassini {K : Type*} [CommRing K] (δ : K) (n : ℕ) :
    chebU δ (n + 1) ^ 2 - chebU δ n * chebU δ (n + 2) = 1 := by
  induction n with
  | zero => simp [chebU]
  | succ k ih =>
    have hstep2 : chebU δ (k + 2) = δ * chebU δ (k + 1) - chebU δ k := rfl
    have hstep3 : chebU δ (k + 3) = δ * chebU δ (k + 2) - chebU δ (k + 1) := rfl
    change chebU δ (k + 2) ^ 2 - chebU δ (k + 1) * chebU δ (k + 3) = 1
    linear_combination ih + chebU δ (k + 2) * hstep2 - chebU δ (k + 1) * hstep3

/-- **General `s_{n+1} = u_{n+2} - u_n` Bridge in the Vacuum Ring `(K, δ)` (`Section 1B`):** -/
theorem chebS_succ_eq_chebU_sub {K : Type*} [CommRing K] (δ : K) (n : ℕ) :
    chebS δ (n + 1) = chebU δ (n + 2) - chebU δ n := by
  induction n using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | _ | m
    · simp [chebS, chebU]
    · simp [chebS, chebU]; ring
    · have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      have hS : chebS δ (m + 3) = δ * chebS δ (m + 2) - chebS δ (m + 1) := rfl
      have hU4 : chebU δ (m + 4) = δ * chebU δ (m + 3) - chebU δ (m + 2) := rfl
      have hU2 : chebU δ (m + 2) = δ * chebU δ (m + 1) - chebU δ m := rfl
      change chebS δ (m + 3) = chebU δ (m + 4) - chebU δ (m + 2)
      linear_combination hS + δ * h1 - h0 - hU4 + hU2

/-- **Vacuum-Ring `(K, δ)` Observable & Chebyshev Evaluations (`Section 1C`, Zero `q`):**
Proves purely over `(K, δ)`:
1. `chebU δ 2 = δ`, `chebU δ 3 = δ ^ 2 - 1`, `chebU δ 3 = hSq δ + 3`, `chebU δ 4 = δ * (δ ^ 2 - 2)`;
2. Palindromic Borromean core: `borromeanCoreVacuum δ = 3 - (hSq δ) ^ 2 * chebU δ 3` (`= 3` at `δ = 2`);
3. Higgs Plancherel-to-Coleman–Weinberg identity: `2 * chebU δ 3 - (chebU δ 3 + 3) = δ ^ 2 - 4`;
4. Classical `δ = 2` boundary: `hSq (2 : K) = 0`, `qBulkVacuum (2 : K) = 0`, `borromeanCoreVacuum (2 : K) = 3`. -/
theorem vacuum_ring_chebyshev_and_observables {K : Type*} [CommRing K] (δ : K) :
    chebU δ 2 = δ ∧
      chebU δ 3 = δ ^ 2 - 1 ∧
      chebU δ 3 = hSq δ + 3 ∧
      chebU δ 4 = δ * (δ ^ 2 - 2) ∧
      borromeanCoreVacuum δ = 3 - (hSq δ) ^ 2 * chebU δ 3 ∧
      2 * chebU δ 3 - (chebU δ 3 + 3) = δ ^ 2 - 4 ∧
      hSq (2 : K) = 0 ∧
      qBulkVacuum (2 : K) = 0 ∧
      borromeanCoreVacuum (2 : K) = 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [chebU]
  · simp [chebU]; ring
  · simp [chebU, hSq]; ring
  · simp [chebU]; ring
  · simp [borromeanCoreVacuum, hSq, chebU]; ring
  · simp [chebU]; ring
  · unfold hSq; norm_num
  · unfold qBulkVacuum; norm_num
  · unfold borromeanCoreVacuum; norm_num

/-! ## Section 2: Quadratic Aether Extension `AetherExt K δ` (`V2`, `K[x] / (x² - δ x + 1)`) -/

/-- Explicit rank-2 coordinate pair `⟨fst, snd⟩` representing `fst + snd · x` in the quadratic
aether extension `K_q = K[x] / (x² - δ x + 1)` over any `[CommRing K]`. -/
@[ext]
structure AetherExt (K : Type*) (δ : K) where
  fst : K
  snd : K
  deriving DecidableEq

namespace AetherExt

section RingStructure

variable {K : Type*} [CommRing K] {δ : K}

instance : Zero (AetherExt K δ) := ⟨⟨0, 0⟩⟩
instance : One (AetherExt K δ) := ⟨⟨1, 0⟩⟩
instance : Add (AetherExt K δ) := ⟨fun u v => ⟨u.fst + v.fst, u.snd + v.snd⟩⟩
instance : Neg (AetherExt K δ) := ⟨fun u => ⟨-u.fst, -u.snd⟩⟩
instance : Sub (AetherExt K δ) := ⟨fun u v => ⟨u.fst - v.fst, u.snd - v.snd⟩⟩
instance : Mul (AetherExt K δ) :=
  ⟨fun u v => ⟨u.fst * v.fst - u.snd * v.snd, u.fst * v.snd + u.snd * v.fst + δ * u.snd * v.snd⟩⟩
instance : NatCast (AetherExt K δ) := ⟨fun n => ⟨n, 0⟩⟩
instance : IntCast (AetherExt K δ) := ⟨fun z => ⟨z, 0⟩⟩

@[simp] lemma zero_fst : (0 : AetherExt K δ).fst = 0 := rfl
@[simp] lemma zero_snd : (0 : AetherExt K δ).snd = 0 := rfl
@[simp] lemma one_fst : (1 : AetherExt K δ).fst = 1 := rfl
@[simp] lemma one_snd : (1 : AetherExt K δ).snd = 0 := rfl
@[simp] lemma add_fst (u v : AetherExt K δ) : (u + v).fst = u.fst + v.fst := rfl
@[simp] lemma add_snd (u v : AetherExt K δ) : (u + v).snd = u.snd + v.snd := rfl
@[simp] lemma neg_fst (u : AetherExt K δ) : (-u).fst = -u.fst := rfl
@[simp] lemma neg_snd (u : AetherExt K δ) : (-u).snd = -u.snd := rfl
@[simp] lemma sub_fst (u v : AetherExt K δ) : (u - v).fst = u.fst - v.fst := rfl
@[simp] lemma sub_snd (u v : AetherExt K δ) : (u - v).snd = u.snd - v.snd := rfl
@[simp] lemma mul_fst (u v : AetherExt K δ) : (u * v).fst = u.fst * v.fst - u.snd * v.snd := rfl
@[simp] lemma mul_snd (u v : AetherExt K δ) :
    (u * v).snd = u.fst * v.snd + u.snd * v.fst + δ * u.snd * v.snd := rfl
@[simp] lemma natCast_fst (n : ℕ) : (n : AetherExt K δ).fst = n := rfl
@[simp] lemma natCast_snd (n : ℕ) : (n : AetherExt K δ).snd = 0 := rfl
@[simp] lemma intCast_fst (z : ℤ) : (z : AetherExt K δ).fst = z := rfl
@[simp] lemma intCast_snd (z : ℤ) : (z : AetherExt K δ).snd = 0 := rfl

instance instCommRing : CommRing (AetherExt K δ) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp [add_assoc]
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg := Neg.neg
  sub := Sub.sub
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp [add_comm]
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  natCast := Nat.cast
  natCast_zero := by ext <;> simp
  natCast_succ n := by ext <;> simp
  intCast := Int.cast
  intCast_ofNat n := by ext <;> simp
  intCast_negSucc n := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring

end RingStructure

/-- Canonical base-ring embedding `c ↦ ⟨c, 0⟩` from `(K, δ)` (`V1`) into `AetherExt K δ` (`V2`). -/
def ofBase (K : Type*) [CommRing K] (δ : K) : K →+* AetherExt K δ where
  toFun c := ⟨c, 0⟩
  map_one' := rfl
  map_mul' a b := by ext <;> simp
  map_zero' := rfl
  map_add' a b := by ext <;> simp

/-- Fundamental chiral root `q = ⟨0, 1⟩` (`x mod (x² - δ x + 1)`) in `AetherExt K δ`. -/
def qRoot {K : Type*} [CommRing K] (δ : K) : AetherExt K δ :=
  ⟨0, 1⟩

/-- Inverse chiral root `q⁻¹ = ⟨δ, -1⟩` (`δ - x mod (x² - δ x + 1)`) in `AetherExt K δ`. -/
def qiRoot {K : Type*} [CommRing K] (δ : K) : AetherExt K δ :=
  ⟨δ, -1⟩

/-- Galois deck involution `⟨a, b⟩ ↦ ⟨a + δ b, -b⟩` exchanging `qRoot δ ↔ qiRoot δ` over `K`. -/
def deck (K : Type*) [CommRing K] (δ : K) : AetherExt K δ →+* AetherExt K δ where
  toFun u := ⟨u.fst + δ * u.snd, -u.snd⟩
  map_one' := by ext <;> simp
  map_mul' u v := by ext <;> simp <;> ring
  map_zero' := by ext <;> simp
  map_add' u v := by ext <;> simp <;> ring

/-- **Fundamental Quadratic Aether Relations & Galois Deck Involution (`Section 2A`):** -/
theorem aetherExt_defining_relations_and_deck {K : Type*} [CommRing K] (δ : K)
    (c : K) (u : AetherExt K δ) :
    (qRoot δ) ^ 2 - ofBase K δ δ * qRoot δ + 1 = 0 ∧
      qRoot δ * qiRoot δ = 1 ∧
      qRoot δ + qiRoot δ = ofBase K δ δ ∧
      u = ofBase K δ u.fst + ofBase K δ u.snd * qRoot δ ∧
      deck K δ (deck K δ u) = u ∧
      deck K δ (ofBase K δ c) = ofBase K δ c ∧
      deck K δ (qRoot δ) = qiRoot δ ∧
      deck K δ (qiRoot δ) = qRoot δ := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [qRoot, ofBase, sq]
  · ext <;> simp [qRoot, qiRoot]
  · ext <;> simp [qRoot, qiRoot, ofBase]
  · ext <;> simp [ofBase, qRoot]
  · ext <;> simp [deck]
  · ext <;> simp [deck, ofBase]
  · ext <;> simp [deck, qRoot, qiRoot]
  · ext <;> simp [deck, qRoot, qiRoot]

/-- Universal ring homomorphism `AetherExt K δ →+* R` sending `ofBase c ↦ f c` and `qRoot δ ↦ q`
whenever `q * qi = 1` and `q + qi = f δ`. -/
def liftAetherExt {K R : Type*} [CommRing K] [CommRing R] {δ : K}
    (f : K →+* R) {q qi : R} (hq : q * qi = 1) (hδ : q + qi = f δ) :
    AetherExt K δ →+* R where
  toFun u := f u.fst + f u.snd * q
  map_one' := by simp
  map_zero' := by simp
  map_add' u v := by simp [map_add]; ring
  map_mul' u v := by
    have hq2 : q ^ 2 = f δ * q - 1 := by
      linear_combination q * hδ - hq
    simp only [mul_fst, mul_snd, map_sub, map_add, map_mul]
    calc f u.fst * f v.fst - f u.snd * f v.snd +
          (f u.fst * f v.snd + f u.snd * f v.fst + f δ * f u.snd * f v.snd) * q
        = f u.fst * f v.fst + (f u.fst * f v.snd + f u.snd * f v.fst) * q +
            f u.snd * f v.snd * (f δ * q - 1) := by ring
      _ = f u.fst * f v.fst + (f u.fst * f v.snd + f u.snd * f v.fst) * q +
            f u.snd * f v.snd * q ^ 2 := by rw [hq2]
      _ = (f u.fst + f u.snd * q) * (f v.fst + f v.snd * q) := by ring

/-- **Universal Property & Uniqueness of `AetherExt K δ` Specialization (`Section 2B`):** -/
theorem liftAetherExt_spec_and_unique {K R : Type*} [CommRing K] [CommRing R] {δ : K}
    (f : K →+* R) {q qi : R} (hq : q * qi = 1) (hδ : q + qi = f δ) :
    (liftAetherExt f hq hδ).comp (ofBase K δ) = f ∧
      liftAetherExt f hq hδ (qRoot δ) = q ∧
      liftAetherExt f hq hδ (qiRoot δ) = qi ∧
      (∀ g : AetherExt K δ →+* R,
        g.comp (ofBase K δ) = f → g (qRoot δ) = q → g = liftAetherExt f hq hδ) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext c; simp [liftAetherExt, ofBase]
  · simp [liftAetherExt, qRoot]
  · simp only [liftAetherExt, qiRoot, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk,
      map_neg, map_one]
    linear_combination -hδ
  · intro g hgf hgq
    ext u
    have hu := (aetherExt_defining_relations_and_deck δ 0 u).2.2.2.1
    conv_lhs => rw [hu]
    have hbase : ∀ c : K, g (ofBase K δ c) = f c := fun c =>
      RingHom.congr_fun hgf c
    rw [map_add, map_mul, hbase u.fst, hbase u.snd, hgq]
    rfl

end AetherExt

/-- Division-free balanced Laurent sum `∑_{j=0}^{n-1} q^{n-1-j} qi^j` (`= ∑_{j<n} q^{n-1-2j}`). -/
def balancedLaurentSum {R : Type*} [CommRing R] (q qi : R) (n : ℕ) : R :=
  ∑ j ∈ Finset.range n, q ^ (n - 1 - j) * qi ^ j

/-- Helper step recurrence `B(n + 1) = q * B(n) + qi^n` for `balancedLaurentSum`. -/
lemma balancedLaurentSum_succ {R : Type*} [CommRing R] (q qi : R) (n : ℕ) :
    balancedLaurentSum q qi (n + 1) = q * balancedLaurentSum q qi n + qi ^ n := by
  unfold balancedLaurentSum
  rw [Finset.sum_range_succ, Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
  congr 1
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have hlt : j < n := Finset.mem_range.mp hj
  have hsub : n - j = (n - 1 - j) + 1 := by omega
  rw [hsub, pow_succ]
  ring

/-- **Chebyshev Pullback Specialization Theorem (`Section 2C`):**
In **any** `[CommRing R]` with `q * qi = 1` and `δ = q + qi`, for every `n : ℕ`:
1. `chebS (q + qi) n = q ^ n + qi ^ n`;
2. `chebU (q + qi) n = ∑ j ∈ Finset.range n, q ^ (n - 1 - j) * qi ^ j`;
3. `(q - qi) * chebU (q + qi) n = q ^ n - qi ^ n`. -/
theorem cheb_pullback_specialization {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    chebS (q + qi) n = q ^ n + qi ^ n ∧
      chebU (q + qi) n = balancedLaurentSum q qi n ∧
      (q - qi) * chebU (q + qi) n = q ^ n - qi ^ n := by
  have hs : ∀ m : ℕ, chebS (q + qi) m = q ^ m + qi ^ m := by
    intro m
    induction m using Nat.strong_induction_on with
    | h k ih =>
      rcases k with _ | _ | r
      · simp only [chebS, pow_zero]; norm_num
      · simp [chebS]
      · have h1 := ih (r + 1) (by omega)
        have h0 := ih r (by omega)
        have hstep : chebS (q + qi) (r + 2) = (q + qi) * chebS (q + qi) (r + 1) - chebS (q + qi) r := rfl
        rw [hstep, h1, h0, pow_succ q (r + 1), pow_succ qi (r + 1), pow_succ q r, pow_succ qi r]
        linear_combination (q ^ r + qi ^ r) * hq
  have hu : ∀ m : ℕ, chebU (q + qi) m = balancedLaurentSum q qi m := by
    intro m
    induction m using Nat.strong_induction_on with
    | h k ih =>
      rcases k with _ | _ | r
      · simp [chebU, balancedLaurentSum]
      · simp [chebU, balancedLaurentSum]
      · have h1 := ih (r + 1) (by omega)
        have h0 := ih r (by omega)
        have hstep : chebU (q + qi) (r + 2) = (q + qi) * chebU (q + qi) (r + 1) - chebU (q + qi) r := rfl
        rw [hstep, h1, h0, balancedLaurentSum_succ q qi (r + 1), balancedLaurentSum_succ q qi r, pow_succ qi r]
        linear_combination (balancedLaurentSum q qi r) * hq
  have hdiff : ∀ m : ℕ, (q - qi) * balancedLaurentSum q qi m = q ^ m - qi ^ m := by
    intro m
    induction m with
    | zero => simp [balancedLaurentSum]
    | succ k ih =>
      rw [balancedLaurentSum_succ]
      calc (q - qi) * (q * balancedLaurentSum q qi k + qi ^ k)
          = q * ((q - qi) * balancedLaurentSum q qi k) + q * qi ^ k - qi ^ k * qi := by ring
        _ = q * (q ^ k - qi ^ k) + q * qi ^ k - qi ^ k * qi := by rw [ih]
        _ = q ^ (k + 1) - qi ^ (k + 1) := by rw [pow_succ, pow_succ]; ring
  exact ⟨hs n, hu n, by rw [hu n, hdiff n]⟩

/-! ## Section 3: Multiplicative Formal-Group Law Pulled Back from `[Field]` to `[CommRing R]` -/

/-- Sub-leading formal-group coordinate `ħ(qi) = 1 - qi` (`= 1 - q⁻¹`). -/
def hbarCoord {R : Type*} [CommRing R] (qi : R) : R :=
  1 - qi

/-- **Multiplicative Formal-Group Law over Any `[CommRing R]` & `AetherExt K δ` (`Section 3`,
`aether-parameter-formal-group` Pullback with Zero `[Field]` Hypothesis):**
For **any** units `q * qi = 1` and `q' * qi' = 1` in `[CommRing R]`:
1. `(q * q') * (qi * qi') = 1`;
2. `hbarCoord (qi * qi') = hbarCoord qi + hbarCoord qi' - hbarCoord qi * hbarCoord qi'`;
3. `q * (1 - hbarCoord qi) = 1`;
4. Bar-invariant second-order contact at `q = 1`: `q * (q + qi - 2) = (q - 1) ^ 2` (and universally
   in `AetherExt K δ`: `qRoot δ * AetherExt.ofBase K δ (qBulkVacuum δ) = (qRoot δ - 1) ^ 2`). -/
theorem aether_formal_group_law_commRing {K R : Type*} [CommRing K] [CommRing R]
    (δ : K) {q qi q' qi' : R} (hq : q * qi = 1) (hq' : q' * qi' = 1) :
    (q * q') * (qi * qi') = 1 ∧
      hbarCoord (qi * qi') = hbarCoord qi + hbarCoord qi' - hbarCoord qi * hbarCoord qi' ∧
      q * (1 - hbarCoord qi) = 1 ∧
      q * (q + qi - 2) = (q - 1) ^ 2 ∧
      AetherExt.qRoot δ * AetherExt.ofBase K δ (qBulkVacuum δ) =
        (AetherExt.qRoot δ - 1) ^ 2 := by
  have hprod : (q * q') * (qi * qi') = 1 := by
    calc (q * q') * (qi * qi') = (q * qi) * (q' * qi') := by ring
      _ = 1 := by rw [hq, hq', mul_one]
  have hfg :
      hbarCoord (qi * qi') = hbarCoord qi + hbarCoord qi' - hbarCoord qi * hbarCoord qi' := by
    unfold hbarCoord
    ring
  have hinv : q * (1 - hbarCoord qi) = 1 := by
    unfold hbarCoord
    have h1 : 1 - (1 - qi) = qi := by ring
    rw [h1, hq]
  have hbar_inv : q * (q + qi - 2) = (q - 1) ^ 2 := by
    linear_combination hq
  have haether :
      AetherExt.qRoot δ * AetherExt.ofBase K δ (qBulkVacuum δ) =
        (AetherExt.qRoot δ - 1) ^ 2 := by
    ext
    · simp [AetherExt.qRoot, AetherExt.ofBase, qBulkVacuum, sq]
    · simp [AetherExt.qRoot, AetherExt.ofBase, qBulkVacuum, sq]; ring
  exact ⟨hprod, hfg, hinv, hbar_inv, haether⟩

/-! ## Section 4: Explicit `V1`-vs-`V2` and Pre-`τ`-vs-Post-`τ` Algebraic Separation Witnesses -/

/-- Pre-fibre + post-fibre rank witness structure pairing an identical `V2` quadratic aether algebra
`AetherExt K δ` with an independent post-`τ` free-module rank parameter `n ∈ ℕ`. -/
structure PreFibreVsPostTauRankModel (K : Type*) [CommRing K] where
  loopScalar : K
  chiralRoot : AetherExt K loopScalar
  postTauRank : ℕ

/-- **Algebraic Independence / Separation of `V1` from `V2` and `V2` (`T2`) from Post-`τ` Rank (`Section 4`):**
1. **`V1` does not determine `V2` chirality:** Over `ℤ`, for **every** `δ : ℤ`, the identity map and
   `AetherExt.deck ℤ δ` agree on every `V1` vacuum-ring scalar `ofBase ℤ δ c` (including all
   `chebS δ n`, `chebU δ n`, `borromeanCoreVacuum δ`), yet `qRoot δ ≠ qiRoot δ` and
   `hbarCoord (qiRoot δ) ≠ hbarCoord (qRoot δ)`;
2. **`V2` (`T2`) does not determine post-`τ` fibre rank `n` (`N46`):** Two models sharing the
   **identical** `(ℤ, δ, qRoot δ)` `V2` algebra carry distinct post-`τ` ranks `2` (`SU(2)` doublet,
   `Nat.choose 2 2 = 1` top exterior form) and `3` (`SU(3)` triplet, `Nat.choose 3 2 = 3 ≠ 1`). -/
theorem v1_v2_and_post_tau_rank_separation (δ : ℤ) :
    (∀ c : ℤ, AetherExt.deck ℤ δ (AetherExt.ofBase ℤ δ c) = AetherExt.ofBase ℤ δ c) ∧
      AetherExt.qRoot δ ≠ AetherExt.qiRoot δ ∧
      hbarCoord (AetherExt.qiRoot δ) ≠ hbarCoord (AetherExt.qRoot δ) ∧
      (let m2 : PreFibreVsPostTauRankModel ℤ := ⟨δ, AetherExt.qRoot δ, 2⟩
       let m3 : PreFibreVsPostTauRankModel ℤ := ⟨δ, AetherExt.qRoot δ, 3⟩
       m2.loopScalar = m3.loopScalar ∧
         m2.chiralRoot = m3.chiralRoot ∧
         m2.postTauRank ≠ m3.postTauRank ∧
         Nat.choose m2.postTauRank 2 = 1 ∧
         Nat.choose m3.postTauRank 2 = 3) := by
  have hne_q : AetherExt.qRoot δ ≠ AetherExt.qiRoot δ := by
    intro heq
    have hsnd := congrArg AetherExt.snd heq
    simp [AetherExt.qRoot, AetherExt.qiRoot] at hsnd
  have hne_hbar : hbarCoord (AetherExt.qiRoot δ) ≠ hbarCoord (AetherExt.qRoot δ) := by
    intro heq
    have hsnd := congrArg AetherExt.snd heq
    simp [hbarCoord, AetherExt.qRoot, AetherExt.qiRoot] at hsnd
  refine ⟨fun c => (AetherExt.aetherExt_defining_relations_and_deck δ c 0).2.2.2.2.2.1,
    hne_q, hne_hbar, rfl, rfl, by dsimp; omega, rfl, rfl⟩

end QOU.PreTranscription.T2VacuumAetherHypothesisStrata
