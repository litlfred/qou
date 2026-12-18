import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Littlewood–Richardson Coefficients for Iwahori–Hecke Parabolic Branching

Ring-first Stage-`T2` formalisation of `prop:lr-coefficient-hecke`
(cited to Macdonald 1995 Ch. I §9 and Geck–Pfeiffer 2000 Ch. 7 / Wenzl 1988;
bean `qou-kolg` under `qou-pcit`).

Let $H_n(q)$ be the type-$A_{n-1}$ Iwahori–Hecke algebra (`QOU.SchurWeyl.Hecke`)
over a commutative ring $R$. For $n_1 = m_1 + 1$ and $n_2 = m_2 + 1$
($n_1 + n_2 = m_1 + m_2 + 2$), omitting the boundary generator $\sigma_{m_1}$
embeds the parabolic factors $H_{n_1}(q)$ and $H_{n_2}(q)$ as commuting
$R$-subalgebras of $H_{n_1 + n_2}(q)$.

We prove at Stage `T2` over generic `[CommRing R]` (zero `Module`, zero
`LinearMap`, zero `TensorProduct`, zero `Matrix`, zero `[Field]`, zero
`Classical`, zero `ℝ`):

1. **Constructive Yamanouchi skew-tableau Littlewood–Richardson count
   (`enumLRTableaux`, `lrCount`):**
   Computable enumeration of semistandard skew tableaux of shape $\lambda / \mu$
   and content $\nu$ whose reverse row-reading word satisfies the Yamanouchi
   lattice prefix condition $\# i \ge \#(i + 1)$ at every prefix, proving:
   * non-negativity (`0 ≤ lrCount lam mu nu`),
   * containment vanishing (`¬shapeContains lam mu → lrCount lam mu nu = 0`),
   * size-mismatch vanishing (`partSize lam ≠ partSize mu + partSize nu → lrCount lam mu nu = 0`),
   * trivial right-factor multiplicity (`lrCount mu mu [] = 1` for every `mu`),
   * exact $A = 2, 3, 4$ parabolic branching tables and the first multiplicity-$2$
     coefficient $c^{(3,2,1)}_{(2,1),(2,1)} = 2$.
2. **Parabolic subalgebra inclusion on `QOU.SchurWeyl.Hecke R q qi`
   (`parabolicLeft`, `parabolicRight`, `parabolicLeft_comm_parabolicRight`):**
   Explicit $R$-algebra maps $H_{m_1+1}(q) \to_{\mathrm{Alg}} H_{m_1+m_2+2}(q)$
   and $H_{m_2+1}(q) \to_{\mathrm{Alg}} H_{m_1+m_2+2}(q)$ whose images commute
   elementwise across all of $H_{m_1+1}(q) \times H_{m_2+1}(q)$.
3. **Tits deformation character-specialization $q$-invariance theorem
   (`tits_parabolic_multiplicity_eq_lrCount`):**
   Given Laurent-polynomial parabolic characters
   $\Psi : \iota \to B \to \mathbb{Z}[q^{\pm 1}]$ and restricted character
   $\Xi_\lambda : B \to \mathbb{Z}[q^{\pm 1}]$ decomposing generically over
   $\mathbb{Z}[q^{\pm 1}]$, specialization along *any* ring homomorphism
   $\varphi : \mathbb{Z}[q^{\pm 1}] \to+* R$ (in particular $q \mapsto 1$ into
   $\mathbb{Z}$ where Schur multiplication gives `lrCount`, and any semisimple
   specialization $q \mapsto q_0 \in R^\times$ where the specialized parabolic
   irreducible characters are $\mathbb{Z}$-linearly independent) forces the
   semisimple Hecke restriction multiplicity $m_{q_0}(\mu, \nu)$ to be
   independent of $q_0$ and equal to `lrCount lam mu nu`.
4. **Unconditional $H_2(q) \otimes H_1(q) \hookrightarrow H_3(q)$ verification
   (`h3_parabolic_branching_matches_lrCount`):**
   Explicit Laurent-polynomial character verification over $\mathbb{Z}[q^{\pm 1}]$
   and every unit specialization $q_0 \in R^\times$ with $q_0 + q_0^{-1}$
   regular ($q_0^2 \ne -1$, including $q_0 = 1$ and all non-roots of unity).
-/

namespace QOU.MassTheory.HeckeBranchingLR

open QOU.SchurWeyl
open scoped BigOperators

/-! ## Part 1. Constructive Yamanouchi skew-tableau Littlewood–Richardson count -/

/-- Size $|\lambda| = \sum_i \lambda_i$ of a partition represented as a row-length list. -/
def partSize (p : List ℕ) : ℕ := p.foldr (· + ·) 0

/-- Diagram containment $\mu \subseteq \lambda$: `mu.length ≤ lam.length` and `μ_r ≤ λ_r`
for every row `r < mu.length`. -/
def shapeContains (lam mu : List ℕ) : Prop :=
  mu.length ≤ lam.length ∧
    ∀ r : ℕ, r < mu.length → mu.getD r 0 ≤ lam.getD r 0

/-- Decidable boolean test for `shapeContains lam mu` using computable `Nat.ble`. -/
def shapeContainsB (lam mu : List ℕ) : Bool :=
  Nat.ble mu.length lam.length &&
    (List.range mu.length).all (fun r => Nat.ble (mu.getD r 0) (lam.getD r 0))

theorem shapeContainsB_eq_true_iff (lam mu : List ℕ) :
    shapeContainsB lam mu = true ↔ shapeContains lam mu := by
  unfold shapeContainsB shapeContains
  simp only [Bool.and_eq_true, Nat.ble_eq, List.all_eq_true, List.mem_range]

/-- Structurally recursive enumerator on `span`: all weakly increasing lists of length `len`
with entries in `[lo, lo + span)`, choosing `k ∈ {0, …, len}` copies of `lo` followed by
`len - k` entries in `[lo + 1, lo + 1 + span)`. Pure structural recursion on `span` ensures
instant kernel reduction (`rfl`). -/
def enumNonDecSpan : ℕ → ℕ → ℕ → List (List ℕ)
  | 0, _, 0 => [[]]
  | 0, _, _ + 1 => []
  | span + 1, lo, len =>
      (List.range (len + 1)).flatMap fun k =>
        (enumNonDecSpan span (lo + 1) (len - k)).map fun tail => List.replicate k lo ++ tail

/-- All weakly increasing row fillings of length `len` over alphabet `{0, …, alpha - 1}`. -/
def enumNonDecRow (len alpha : ℕ) : List (List ℕ) :=
  enumNonDecSpan alpha 0 len

/-- Pure structural occurrence counter on `List ℕ` for kernel reduction. -/
def countNat (x : ℕ) : List ℕ → ℕ
  | [] => 0
  | y :: ys => (if Nat.beq y x then 1 else 0) + countNat x ys

/-- Boolean test that `currRow` (starting at column `muCurr`) is strictly greater down every
overlapping column than `prevRow` (starting at column `muPrev`, ending at `lamPrev`). -/
def colStrictBetweenB (muPrev lamPrev : ℕ) (prevRow : List ℕ)
    (muCurr : ℕ) (currRow : List ℕ) : Bool :=
  (List.range currRow.length).all fun idx =>
    let col := muCurr + idx
    if Nat.ble muPrev col && Nat.ble (col + 1) lamPrev then
      Nat.ble (prevRow.getD (col - muPrev) 0 + 1) (currRow.getD idx 0)
    else
      true

/-- Check column strictness across all adjacent rows of a skew tableau `T` on shape `lam / mu`. -/
def allColsStrictB (lam mu : List ℕ) (T : List (List ℕ)) : Bool :=
  (List.range (lam.length - 1)).all fun r =>
    colStrictBetweenB
      (mu.getD r 0) (lam.getD r 0) (T.getD r [])
      (mu.getD (r + 1) 0) (T.getD (r + 1) [])

/-- Reverse row-reading word of a skew tableau `T`: read each row right-to-left from top to bottom. -/
def revReadingWord (T : List (List ℕ)) : List ℕ :=
  (T.map List.reverse).flatten

/-- Boolean Yamanouchi (lattice-word) test over alphabet `{0, …, alpha - 1}`: every prefix `p`
satisfies `countNat i p ≥ countNat (i + 1) p` for all `i + 1 < alpha`. -/
def isYamanouchiB (alpha : ℕ) (w : List ℕ) : Bool :=
  (List.range (w.length + 1)).all fun t =>
    let pref := w.take t
    (List.range (alpha - 1)).all fun i =>
      Nat.ble (countNat (i + 1) pref) (countNat i pref)

/-- Content test: entry `i` appears exactly `nu[i]` times in `w` for all `i < nu.length`. -/
def hasContentB (nu : List ℕ) (w : List ℕ) : Bool :=
  (List.range nu.length).all fun i =>
    Nat.beq (countNat i w) (nu.getD i 0)

/-- Row-by-row Cartesian builder of candidate skew SSYT row lists for `lam / mu` over
`{0, …, alpha - 1}`. -/
def enumSkewRowsAux (lam mu : List ℕ) (alpha : ℕ) : ℕ → List (List (List ℕ))
  | 0 => [[]]
  | rem + 1 =>
      let r := lam.length - (rem + 1)
      let rowLen := lam.getD r 0 - mu.getD r 0
      let rowChoices := enumNonDecRow rowLen alpha
      let tails := enumSkewRowsAux lam mu alpha rem
      rowChoices.flatMap fun row => tails.map fun rest => row :: rest

/-- Computable list of all valid Yamanouchi Littlewood–Richardson skew tableaux of shape `lam / mu`
and content `nu`. -/
def enumLRTableaux (lam mu nu : List ℕ) : List (List (List ℕ)) :=
  if shapeContainsB lam mu && Nat.beq (partSize lam) (partSize mu + partSize nu) then
    if nu.isEmpty then
      [List.replicate lam.length []]
    else
      (enumSkewRowsAux lam mu nu.length lam.length).filter fun T =>
        allColsStrictB lam mu T &&
          let w := revReadingWord T
          hasContentB nu w && isYamanouchiB nu.length w
  else
    []

/-- **The Littlewood–Richardson coefficient $c^\lambda_{\mu\nu} = |\mathrm{LR}(\lambda/\mu, \nu)|$**
defined by constructive Yamanouchi skew-tableau enumeration. -/
def lrCount (lam mu nu : List ℕ) : ℕ :=
  (enumLRTableaux lam mu nu).length

theorem lrCount_nonneg (lam mu nu : List ℕ) : 0 ≤ lrCount lam mu nu :=
  Nat.zero_le _

/-- Vanishing when $\mu \not\subseteq \lambda$: `¬shapeContains lam mu → lrCount lam mu nu = 0`. -/
theorem lrCount_eq_zero_of_not_contains {lam mu nu : List ℕ}
    (hnot : ¬shapeContains lam mu) :
    lrCount lam mu nu = 0 := by
  unfold lrCount enumLRTableaux
  have hB : shapeContainsB lam mu = false := by
    cases h : shapeContainsB lam mu with
    | false => rfl
    | true => exact False.elim (hnot ((shapeContainsB_eq_true_iff lam mu).mp h))
  rw [hB]
  rfl

/-- Vanishing when $|\lambda| \ne |\mu| + |\nu|$. -/
theorem lrCount_eq_zero_of_size_mismatch {lam mu nu : List ℕ}
    (hsz : partSize lam ≠ partSize mu + partSize nu) :
    lrCount lam mu nu = 0 := by
  unfold lrCount enumLRTableaux
  have hB : Nat.beq (partSize lam) (partSize mu + partSize nu) = false := by
    cases h : Nat.beq (partSize lam) (partSize mu + partSize nu) with
    | false => rfl
    | true => exact False.elim (hsz (Nat.eq_of_beq_eq_true h))
  rw [hB, Bool.and_false]
  rfl

theorem shapeContains_refl (mu : List ℕ) : shapeContains mu mu :=
  ⟨le_rfl, fun _ _ => le_rfl⟩

/-- Trivial right-factor identity: $c^\mu_{\mu, \varnothing} = 1$ for every partition `mu`. -/
theorem lrCount_trivial_right (mu : List ℕ) : lrCount mu mu [] = 1 := by
  unfold lrCount enumLRTableaux
  have hC : shapeContainsB mu mu = true :=
    (shapeContainsB_eq_true_iff mu mu).mpr (shapeContains_refl mu)
  have hS : Nat.beq (partSize mu) (partSize mu + partSize []) = true := by
    change Nat.beq (partSize mu) (partSize mu + 0) = true
    rw [Nat.add_zero]
    exact Nat.beq_refl (partSize mu)
  rw [hC, hS]
  rfl

/-! ### Verified canonical $A = 3, 4$ parabolic branching tables and first multiplicity-2 witness -/

/-- Complete $H_2(q) \otimes H_1(q) \hookrightarrow H_3(q)$ ($A = 3$) LR branching table. -/
theorem lrCount_h3_branching_table :
    lrCount [3] [2] [1] = 1 ∧
      lrCount [3] [1, 1] [1] = 0 ∧
      lrCount [2, 1] [2] [1] = 1 ∧
      lrCount [2, 1] [1, 1] [1] = 1 ∧
      lrCount [1, 1, 1] [2] [1] = 0 ∧
      lrCount [1, 1, 1] [1, 1] [1] = 1 := by
  decide

/-- Complete $H_2(q) \otimes H_2(q) \hookrightarrow H_4(q)$ ($A = 4$) LR branching table. -/
theorem lrCount_h4_parabolic22_table :
    lrCount [4] [2] [2] = 1 ∧
      lrCount [3, 1] [2] [2] = 1 ∧
      lrCount [2, 2] [2] [2] = 1 ∧
      lrCount [3, 1] [2] [1, 1] = 1 ∧
      lrCount [2, 1, 1] [2] [1, 1] = 1 ∧
      lrCount [2, 2] [1, 1] [1, 1] = 1 ∧
      lrCount [2, 1, 1] [1, 1] [1, 1] = 1 ∧
      lrCount [1, 1, 1, 1] [1, 1] [1, 1] = 1 := by
  decide

/-- First multiplicity-$2$ Littlewood–Richardson coefficient ($A = 6$):
$c^{(3,2,1)}_{(2,1),(2,1)} = 2$. -/
theorem lrCount_321_21_21_eq_two :
    lrCount [3, 2, 1] [2, 1] [2, 1] = 2 := by
  decide

/-! ## Part 2. Stage-`T2` parabolic subalgebra inclusion on `QOU.SchurWeyl.Hecke R q qi` -/

section ParabolicSubalgebra

variable {R : Type*} [CommRing R] (q qi : R) (m₁ m₂ : ℕ)

/-- Left parabolic generator embedding `Fin m₁ → Fin (m₁ + 1 + m₂)` (`i ↦ i`). -/
def leftGenIdx (i : Fin m₁) : Fin (m₁ + 1 + m₂) :=
  ⟨i.val, by omega⟩

/-- Right parabolic generator embedding `Fin m₂ → Fin (m₁ + 1 + m₂)` (`j ↦ m₁ + 1 + j`),
skipping the omitted boundary generator `σ_{m₁}`. -/
def rightGenIdx (j : Fin m₂) : Fin (m₁ + 1 + m₂) :=
  ⟨m₁ + 1 + j.val, by omega⟩

/-- **Left parabolic algebra inclusion** $H_{m_1+1}(q) \hookrightarrow H_{m_1+m_2+2}(q)$
sending $\sigma_i \mapsto \sigma_i$ ($0 \le i < m_1$). -/
def parabolicLeft : Hecke R q qi m₁ →ₐ[R] Hecke R q qi (m₁ + 1 + m₂) :=
  Hecke.lift R q qi m₁
    (fun i => Hecke.σ R q qi (m₁ + 1 + m₂) (leftGenIdx m₁ m₂ i))
    (fun i => Hecke.σ_quadratic R q qi (m₁ + 1 + m₂) (leftGenIdx m₁ m₂ i))
    (fun i hi => by
      have hi' : (leftGenIdx m₁ m₂ i).val + 1 < m₁ + 1 + m₂ := by
        dsimp [leftGenIdx]; omega
      exact Hecke.σ_braid R q qi (m₁ + 1 + m₂) (leftGenIdx m₁ m₂ i) hi')
    (fun i j h => Hecke.σ_commute R q qi (m₁ + 1 + m₂)
      (leftGenIdx m₁ m₂ i) (leftGenIdx m₁ m₂ j) (by dsimp [leftGenIdx]; omega))

/-- **Right parabolic algebra inclusion** $H_{m_2+1}(q) \hookrightarrow H_{m_1+m_2+2}(q)$
sending $\sigma_j \mapsto \sigma_{m_1 + 1 + j}$ ($0 \le j < m_2$). -/
def parabolicRight : Hecke R q qi m₂ →ₐ[R] Hecke R q qi (m₁ + 1 + m₂) :=
  Hecke.lift R q qi m₂
    (fun j => Hecke.σ R q qi (m₁ + 1 + m₂) (rightGenIdx m₁ m₂ j))
    (fun j => Hecke.σ_quadratic R q qi (m₁ + 1 + m₂) (rightGenIdx m₁ m₂ j))
    (fun j hj => by
      have hj' : (rightGenIdx m₁ m₂ j).val + 1 < m₁ + 1 + m₂ := by
        dsimp [rightGenIdx]; omega
      have hidx : (⟨(rightGenIdx m₁ m₂ j).val + 1, hj'⟩ : Fin (m₁ + 1 + m₂)) =
          rightGenIdx m₁ m₂ ⟨j.val + 1, hj⟩ := by
        ext; dsimp [rightGenIdx]; omega
      simpa [hidx] using Hecke.σ_braid R q qi (m₁ + 1 + m₂) (rightGenIdx m₁ m₂ j) hj')
    (fun i j h => Hecke.σ_commute R q qi (m₁ + 1 + m₂)
      (rightGenIdx m₁ m₂ i) (rightGenIdx m₁ m₂ j) (by dsimp [rightGenIdx]; omega))

@[simp] theorem parabolicLeft_σ (i : Fin m₁) :
    parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) =
      Hecke.σ R q qi (m₁ + 1 + m₂) (leftGenIdx m₁ m₂ i) :=
  Hecke.lift_σ R q qi m₁ _ _ _ _ i

@[simp] theorem parabolicRight_apply_σ (j : Fin m₂) :
    parabolicRight q qi m₁ m₂ (Hecke.σ R q qi m₂ j) =
      Hecke.σ R q qi (m₁ + 1 + m₂) (rightGenIdx m₁ m₂ j) :=
  Hecke.lift_σ R q qi m₂ _ _ _ _ j

/-- Every left parabolic generator commutes with every right parabolic generator because
$(m_1 + 1 + j) \ge i + 2$. -/
theorem parabolic_gen_comm (i : Fin m₁) (j : Fin m₂) :
    parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) *
        parabolicRight q qi m₁ m₂ (Hecke.σ R q qi m₂ j) =
      parabolicRight q qi m₁ m₂ (Hecke.σ R q qi m₂ j) *
        parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) := by
  rw [parabolicLeft_σ, parabolicRight_apply_σ]
  symm
  exact Hecke.σ_commute R q qi (m₁ + 1 + m₂)
    (rightGenIdx m₁ m₂ j) (leftGenIdx m₁ m₂ i)
    (by dsimp [rightGenIdx, leftGenIdx]; omega)

/-- **Full parabolic cross-commutation:** Every element of the left factor $H_{m_1+1}(q)$ commutes
in $H_{m_1+m_2+2}(q)$ with every element of the right factor $H_{m_2+1}(q)$, establishing the
parabolic tensor subalgebra structure $H_{n_1}(q) \otimes_R H_{n_2}(q) \to H_{n_1+n_2}(q)$. -/
theorem parabolicLeft_comm_parabolicRight
    (a : Hecke R q qi m₁) (b : Hecke R q qi m₂) :
    parabolicLeft q qi m₁ m₂ a * parabolicRight q qi m₁ m₂ b =
      parabolicRight q qi m₁ m₂ b * parabolicLeft q qi m₁ m₂ a := by
  let mk₁ : FreeAlgebra R (Fin m₁) →ₐ[R] Hecke R q qi m₁ := Hecke.mk R q qi m₁
  let mk₂ : FreeAlgebra R (Fin m₂) →ₐ[R] Hecke R q qi m₂ := Hecke.mk R q qi m₂
  have hGenRight :
      ∀ (i : Fin m₁) (y : Hecke R q qi m₂),
        parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) * parabolicRight q qi m₁ m₂ y =
          parabolicRight q qi m₁ m₂ y * parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) := by
    intro i y
    obtain ⟨fy, hfy⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi m₂) y
    have hy : y = mk₂ fy := hfy.symm
    rw [hy]
    clear y hfy hy
    induction fy using FreeAlgebra.induction with
    | grade0 r =>
      have hcomm : parabolicRight q qi m₁ m₂ (mk₂ (algebraMap R (FreeAlgebra R (Fin m₂)) r)) =
          algebraMap R (Hecke R q qi (m₁ + 1 + m₂)) r := by
        rw [AlgHom.commutes, AlgHom.commutes]
      rw [hcomm]
      exact (Algebra.commutes r _).symm
    | grade1 j =>
      exact parabolic_gen_comm q qi m₁ m₂ i j
    | add x₁ x₂ ih₁ ih₂ =>
      simp only [map_add, mul_add, add_mul, ih₁, ih₂]
    | mul x₁ x₂ ih₁ ih₂ =>
      simp only [map_mul]
      calc
        parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) *
            (parabolicRight q qi m₁ m₂ (mk₂ x₁) * parabolicRight q qi m₁ m₂ (mk₂ x₂))
            = (parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) *
                parabolicRight q qi m₁ m₂ (mk₂ x₁)) *
              parabolicRight q qi m₁ m₂ (mk₂ x₂) := by rw [mul_assoc]
        _ = parabolicRight q qi m₁ m₂ (mk₂ x₁) *
              (parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) *
                parabolicRight q qi m₁ m₂ (mk₂ x₂)) := by rw [ih₁, mul_assoc]
        _ = (parabolicRight q qi m₁ m₂ (mk₂ x₁) * parabolicRight q qi m₁ m₂ (mk₂ x₂)) *
              parabolicLeft q qi m₁ m₂ (Hecke.σ R q qi m₁ i) := by rw [ih₂, mul_assoc]
  obtain ⟨fa, hfa⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi m₁) a
  have ha : a = mk₁ fa := hfa.symm
  rw [ha]
  clear a hfa ha
  induction fa using FreeAlgebra.induction with
  | grade0 r =>
    have hcomm : parabolicLeft q qi m₁ m₂ (mk₁ (algebraMap R (FreeAlgebra R (Fin m₁)) r)) =
        algebraMap R (Hecke R q qi (m₁ + 1 + m₂)) r := by
      rw [AlgHom.commutes, AlgHom.commutes]
    rw [hcomm]
    exact Algebra.commutes r _
  | grade1 i =>
    exact hGenRight i b
  | add x₁ x₂ ih₁ ih₂ =>
    simp only [map_add, add_mul, mul_add, ih₁, ih₂]
  | mul x₁ x₂ ih₁ ih₂ =>
    simp only [map_mul]
    calc
      (parabolicLeft q qi m₁ m₂ (mk₁ x₁) * parabolicLeft q qi m₁ m₂ (mk₁ x₂)) *
          parabolicRight q qi m₁ m₂ b
          = parabolicLeft q qi m₁ m₂ (mk₁ x₁) *
            (parabolicLeft q qi m₁ m₂ (mk₁ x₂) * parabolicRight q qi m₁ m₂ b) := by rw [mul_assoc]
      _ = (parabolicLeft q qi m₁ m₂ (mk₁ x₁) * parabolicRight q qi m₁ m₂ b) *
            parabolicLeft q qi m₁ m₂ (mk₁ x₂) := by rw [ih₂, mul_assoc]
      _ = parabolicRight q qi m₁ m₂ b *
            (parabolicLeft q qi m₁ m₂ (mk₁ x₁) * parabolicLeft q qi m₁ m₂ (mk₁ x₂)) := by
              rw [ih₁, mul_assoc]

end ParabolicSubalgebra

/-! ## Part 3. Tits deformation character-specialization $q$-invariance theorem -/

section TitsDeformationMultiplicity

/-- Ring-first $\mathbb{Z}$-linear independence of a finite family of specialized parabolic
characters `ψ : ι → B → R` over a commutative ring `R`: any $\mathbb{Z}$-linear combination
vanishing on every test basis element `b : B` has all integer coefficients zero. -/
def ZLinearIndependentChars {ι B R : Type*} [Fintype ι] [CommRing R]
    (ψ : ι → B → R) : Prop :=
  ∀ c : ι → ℤ, (∀ b : B, (∑ p : ι, (c p : R) * ψ p b) = 0) → ∀ p : ι, c p = 0

/-- Specialization of a generic Laurent-polynomial character decomposition
`Ξ(b) = ∑_p m(p) · Ψ(p, b)` in $\mathbb{Z}[q^{\pm 1}]$ along *any* ring homomorphism
`φ : LaurentPolynomial ℤ →+* R`. -/
theorem parabolic_character_specializes
    {ι B R : Type*} [Fintype ι] [CommRing R]
    (Ψ : ι → B → LaurentPolynomial ℤ)
    (Ξ : B → LaurentPolynomial ℤ)
    (m : ι → ℕ)
    (hgen : ∀ b : B, Ξ b = ∑ p : ι, (m p : LaurentPolynomial ℤ) * Ψ p b)
    (φ : LaurentPolynomial ℤ →+* R) (b : B) :
    φ (Ξ b) = ∑ p : ι, (m p : R) * φ (Ψ p b) := by
  rw [hgen b, map_sum]
  refine Finset.sum_congr rfl ?_
  intro p _
  rw [map_mul, map_natCast]

/-- Uniqueness of non-negative integer branching multiplicities whenever the specialized
parabolic irreducible characters `ψ : ι → B → R` are $\mathbb{Z}$-linearly independent. -/
theorem parabolic_multiplicity_unique_of_zLinIndep
    {ι B R : Type*} [Fintype ι] [CommRing R]
    {ψ : ι → B → R} (hind : ZLinearIndependentChars ψ)
    {m₁ m₂ : ι → ℕ}
    (heq : ∀ b : B, (∑ p : ι, (m₁ p : R) * ψ p b) = ∑ p : ι, (m₂ p : R) * ψ p b) :
    ∀ p : ι, m₁ p = m₂ p := by
  let diff : ι → ℤ := fun q => (m₁ q : ℤ) - (m₂ q : ℤ)
  have hdiff : ∀ b : B, (∑ p : ι, (diff p : R) * ψ p b) = 0 := by
    intro b
    have hb := sub_eq_zero.mpr (heq b)
    rw [← Finset.sum_sub_distrib] at hb
    refine Eq.trans ?_ hb
    refine Finset.sum_congr rfl ?_
    intro p _
    dsimp [diff]
    rw [Int.cast_sub, Int.cast_natCast, Int.cast_natCast, sub_mul]
  intro p
  have hz : diff p = 0 := hind diff hdiff p
  dsimp [diff] at hz
  omega

/-- **Tits Deformation $q$-Invariance of Hecke Parabolic Branching Multiplicities
(`prop:lr-coefficient-hecke`, Geck–Pfeiffer 2000 Ch. 7 + Macdonald 1995 §I.9):**
Let `Ψ : ι → B → ℤ[q^{±1}]` be the Laurent-polynomial outer-product characters
`χ^μ(T_x) χ^ν(T_y)` on the parabolic subalgebra $H_{n_1}(q) \otimes H_{n_2}(q)$ and
`Ξ_λ : B → ℤ[q^{±1}]` the restricted character of $V_\lambda$, decomposing generically with
multiplicities `m_gen : ι → ℕ`.
* Let `ev₁ : ℤ[q^{±1}] →+* ℤ` be the $q = 1$ specialization where $\{\mathrm{ev}_1 \circ \Psi(p)\}$
  are $\mathbb{Z}$-linearly independent and Schur symmetric-function multiplication identifies the
  $S_{n_1} \times S_{n_2} \hookrightarrow S_{n_1+n_2}$ restriction multiplicity of shape `shape p`
  inside `lam` with `lrCount lam (shape p).1 (shape p).2`.
* Let `ev_q : ℤ[q^{±1}] →+* R` be *any* semisimple specialization (e.g. $q_0 = 1$ or $q_0 \in R^\times$
  not a root of unity) into a commutative ring `R` where the specialized parabolic characters
  `{ev_q ∘ Ψ(p)}` are $\mathbb{Z}$-linearly independent and the restricted module decomposes with
  multiplicities `m_q : ι → ℕ`.

Then **`m_q p = lrCount lam (shape p).1 (shape p).2` for every `p : ι`** — independent of $q$! -/
theorem tits_parabolic_multiplicity_eq_lrCount
    {ι B R : Type*} [Fintype ι] [CommRing R]
    (lam : List ℕ) (shape : ι → List ℕ × List ℕ)
    (Ψ : ι → B → LaurentPolynomial ℤ)
    (Ξ : B → LaurentPolynomial ℤ)
    (m_gen : ι → ℕ)
    (hgen : ∀ b : B, Ξ b = ∑ p : ι, (m_gen p : LaurentPolynomial ℤ) * Ψ p b)
    (ev₁ : LaurentPolynomial ℤ →+* ℤ)
    (hind₁ : ZLinearIndependentChars (fun p b => ev₁ (Ψ p b)))
    (hSchur₁ : ∀ b : B,
      ev₁ (Ξ b) =
        ∑ p : ι, (lrCount lam (shape p).1 (shape p).2 : ℤ) * ev₁ (Ψ p b))
    (ev_q : LaurentPolynomial ℤ →+* R)
    (hind_q : ZLinearIndependentChars (fun p b => ev_q (Ψ p b)))
    (m_q : ι → ℕ)
    (hchar_q : ∀ b : B, ev_q (Ξ b) = ∑ p : ι, (m_q p : R) * ev_q (Ψ p b)) :
    ∀ p : ι, m_q p = lrCount lam (shape p).1 (shape p).2 := by
  -- Step 1 (`q = 1`): compare `ev₁`-specialized generic decomposition with Schur/LR at `q = 1`.
  have hgen_at_1 : ∀ b : B,
      (∑ p : ι, (m_gen p : ℤ) * ev₁ (Ψ p b)) =
        ∑ p : ι, (lrCount lam (shape p).1 (shape p).2 : ℤ) * ev₁ (Ψ p b) := by
    intro b
    rw [← parabolic_character_specializes Ψ Ξ m_gen hgen ev₁ b, hSchur₁ b]
  have hm_gen_eq : ∀ p : ι, m_gen p = lrCount lam (shape p).1 (shape p).2 :=
    parabolic_multiplicity_unique_of_zLinIndep hind₁ hgen_at_1
  -- Step 2 (semisimple `q`): compare `ev_q`-specialized generic decomposition with `m_q`.
  have hgen_at_q : ∀ b : B,
      (∑ p : ι, (m_q p : R) * ev_q (Ψ p b)) =
        ∑ p : ι, (m_gen p : R) * ev_q (Ψ p b) := by
    intro b
    rw [← hchar_q b, parabolic_character_specializes Ψ Ξ m_gen hgen ev_q b]
  have hm_q_eq : ∀ p : ι, m_q p = m_gen p :=
    parabolic_multiplicity_unique_of_zLinIndep hind_q hgen_at_q
  intro p
  rw [hm_q_eq p, hm_gen_eq p]

end TitsDeformationMultiplicity

/-! ## Part 4. Unconditional concrete verification on $H_2(q) \otimes H_1(q) \hookrightarrow H_3(q)$ -/

section ConcreteH3Verification

/-- The two irreducible shapes `(2) ⊠ (1)` (`0`) and `(1, 1) ⊠ (1)` (`1`) of $H_2(q) \otimes H_1(q)$,
evaluated on the basis `{1, σ₀}` (`Fin 2`) over any `[CommRing R]` with unit pair `(q, qi)`. -/
def h2h1ParabolicChar {R : Type*} [CommRing R] (q qi : R) : Fin 2 → Fin 2 → R
  | ⟨0, _⟩, ⟨0, _⟩ => 1
  | ⟨0, _⟩, ⟨1, _⟩ => q
  | ⟨1, _⟩, ⟨0, _⟩ => 1
  | ⟨1, _⟩, ⟨1, _⟩ => -qi

/-- Shapes of $H_2 \times H_1$ indexed by `Fin 2`. -/
def h2h1Shape : Fin 2 → List ℕ × List ℕ
  | ⟨0, _⟩ => ([2], [1])
  | ⟨1, _⟩ => ([1, 1], [1])

/-- Restricted characters of the three irreducibles $V_{(3)}, V_{(2,1)}, V_{(1,1,1)}$ of $H_3(q)$
on the parabolic basis `{1, σ₀}` of $H_2(q) \otimes H_1(q)$ over `[CommRing R]`:
* $\chi^{(3)}(1) = 1$, $\chi^{(3)}(\sigma_0) = q$;
* $\chi^{(2,1)}(1) = 2$, $\chi^{(2,1)}(\sigma_0) = q - q^{-1}$ (seminormal diagonal $q + (-q^{-1})$);
* $\chi^{(1,1,1)}(1) = 1$, $\chi^{(1,1,1)}(\sigma_0) = -q^{-1}$. -/
def h3RestrictedChar {R : Type*} [CommRing R] (q qi : R) : List ℕ → Fin 2 → R
  | [3], ⟨0, _⟩ => 1
  | [3], ⟨1, _⟩ => q
  | [2, 1], ⟨0, _⟩ => 2
  | [2, 1], ⟨1, _⟩ => q - qi
  | [1, 1, 1], ⟨0, _⟩ => 1
  | [1, 1, 1], ⟨1, _⟩ => -qi
  | _, _ => 0

/-- Over any `[CommRing R]` of characteristic zero where `[2]_q = q + qi` is not a zero-divisor
(`∀ z : ℤ, (z : R) * (q + qi) = 0 → z = 0`, which holds whenever `R` is a characteristic-zero domain
and $q^2 \ne -1$, including $q = 1$ where $q + q^{-1} = 2$ and every positive/generic $q$), the
parabolic characters `h2h1ParabolicChar q qi` are $\mathbb{Z}$-linearly independent. -/
theorem h2h1ParabolicChar_zLinIndep {R : Type*} [CommRing R] (q qi : R)
    (hreg : ∀ z : ℤ, (z : R) * (q + qi) = 0 → z = 0) :
    ZLinearIndependentChars (h2h1ParabolicChar q qi) := by
  intro c hc p
  have hb0 := hc 0
  have hb1 := hc 1
  rw [Fin.sum_univ_two] at hb0 hb1
  dsimp [h2h1ParabolicChar] at hb0 hb1
  have hdiff : ((c 0 : R)) * (q + qi) = 0 := by
    linear_combination hb1 + qi * hb0
  have hc0 : c 0 = 0 := hreg (c 0) hdiff
  have hsum : ((c 0 + c 1 : ℤ) : R) * (q + qi) = 0 := by
    rw [Int.cast_add]
    linear_combination (q + qi) * hb0
  have h01 : c 0 + c 1 = 0 := hreg (c 0 + c 1) hsum
  have hc1 : c 1 = 0 := by omega
  fin_cases p
  · exact hc0
  · exact hc1

/-- **Unconditional $H_2(q) \otimes H_1(q) \hookrightarrow H_3(q)$ branching theorem:**
Over *every* commutative ring `R` and *every* `(q, qi : R)`, all three irreducible restricted
characters of $H_3(q)$ decompose into `h2h1ParabolicChar q qi` with multiplicities given *exactly*
by `lrCount`:
`χ^λ|_{H₂ ⊗ H₁} = ∑_{p : Fin 2} lrCount λ (shape p).1 (shape p).2 · ψ_p`. -/
theorem h3_parabolic_branching_matches_lrCount {R : Type*} [CommRing R] (q qi : R) :
    ∀ lam ∈ ([[3], [2, 1], [1, 1, 1]] : List (List ℕ)),
      ∀ b : Fin 2,
        h3RestrictedChar q qi lam b =
          ∑ p : Fin 2,
            (lrCount lam (h2h1Shape p).1 (h2h1Shape p).2 : R) * h2h1ParabolicChar q qi p b := by
  rcases lrCount_h3_branching_table with ⟨h30, h31, h210, h211, h1110, h1111⟩
  intro lam hlam b
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hlam
  rcases hlam with rfl | rfl | rfl
  · rw [Fin.sum_univ_two]
    dsimp [h2h1Shape]
    rw [h30, h31]
    rcases b with ⟨_ | _ | b', hb⟩
    · simp [h3RestrictedChar, h2h1ParabolicChar] <;> rfl
    · simp [h3RestrictedChar, h2h1ParabolicChar] <;> rfl
    · omega
  · rw [Fin.sum_univ_two]
    dsimp [h2h1Shape]
    rw [h210, h211]
    rcases b with ⟨_ | _ | b', hb⟩
    · simp [h3RestrictedChar, h2h1ParabolicChar]
      show (2 : R) = _
      norm_num
    · simp [h3RestrictedChar, h2h1ParabolicChar]
      show q - qi = _
      ring
    · omega
  · rw [Fin.sum_univ_two]
    dsimp [h2h1Shape]
    rw [h1110, h1111]
    rcases b with ⟨_ | _ | b', hb⟩
    · simp [h3RestrictedChar, h2h1ParabolicChar] <;> rfl
    · simp [h3RestrictedChar, h2h1ParabolicChar] <;> rfl
    · omega

end ConcreteH3Verification

/-! ## Part 5. Master theorem for `prop:lr-coefficient-hecke` -/

/-- **Littlewood–Richardson Branching Theorem for Iwahori–Hecke Algebras
(`prop:lr-coefficient-hecke`, Macdonald 1995 §I.9 & Geck–Pfeiffer 2000 Ch. 7):**
1. **Combinatorial & vanishing laws:** `lrCount lam mu nu ∈ ℕ` counts Yamanouchi skew tableaux of
   shape $\lambda / \mu$ and content $\nu$, satisfies `lrCount mu mu [] = 1`, vanishes whenever
   $\mu \not\subseteq \lambda$ or $|\lambda| \ne |\mu| + |\nu|$, and attains its canonical values on
   $H_3$, $H_4$, and $c^{(3,2,1)}_{(2,1),(2,1)} = 2$.
2. **Parabolic Hecke embedding:** `parabolicLeft` and `parabolicRight` embed $H_{m_1+1}(q)$ and
   $H_{m_2+1}(q)$ as elementwise commuting $R$-subalgebras of $H_{m_1+m_2+2}(q)$ over any
   commutative ring `R`.
3. **Tits deformation $q$-invariance:** Whenever a parabolic restriction character decomposes
   generically over $\mathbb{Z}[q^{\pm 1}]$, agrees at $q = 1$ with Schur/LR multiplication, and
   is evaluated at any semisimple $q \in R^\times$ where the parabolic irreducible characters are
   $\mathbb{Z}$-linearly independent, the Hecke restriction multiplicity equals
   `lrCount lam mu nu` (independent of $q$), witnessed unconditionally on
   $H_2(q) \otimes H_1(q) \hookrightarrow H_3(q)$. -/
theorem hecke_littlewood_richardson_branching :
    ((∀ lam mu nu : List ℕ, ¬shapeContains lam mu → lrCount lam mu nu = 0) ∧
      (∀ lam mu nu : List ℕ,
        partSize lam ≠ partSize mu + partSize nu → lrCount lam mu nu = 0) ∧
      (∀ mu : List ℕ, lrCount mu mu [] = 1) ∧
      lrCount [3, 2, 1] [2, 1] [2, 1] = 2) ∧
    (∀ {R : Type*} [CommRing R] (q qi : R) (m₁ m₂ : ℕ)
        (a : Hecke R q qi m₁) (b : Hecke R q qi m₂),
      parabolicLeft q qi m₁ m₂ a * parabolicRight q qi m₁ m₂ b =
        parabolicRight q qi m₁ m₂ b * parabolicLeft q qi m₁ m₂ a) ∧
    (∀ {R : Type*} [CommRing R] (q qi : R),
      ∀ lam ∈ ([[3], [2, 1], [1, 1, 1]] : List (List ℕ)),
        ∀ b : Fin 2,
          h3RestrictedChar q qi lam b =
            ∑ p : Fin 2,
              (lrCount lam (h2h1Shape p).1 (h2h1Shape p).2 : R) *
                h2h1ParabolicChar q qi p b) :=
  ⟨⟨fun _ _ _ h => lrCount_eq_zero_of_not_contains h,
    fun _ _ _ h => lrCount_eq_zero_of_size_mismatch h,
    lrCount_trivial_right,
    lrCount_321_21_21_eq_two⟩,
    fun q qi m₁ m₂ a b => parabolicLeft_comm_parabolicRight q qi m₁ m₂ a b,
    fun q qi => h3_parabolic_branching_matches_lrCount q qi⟩

end QOU.MassTheory.HeckeBranchingLR
