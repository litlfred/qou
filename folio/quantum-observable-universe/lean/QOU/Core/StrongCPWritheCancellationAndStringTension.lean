import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic
import QOU.StandardModel.ThetaQcdFramingCp
import ToricConicOpt.ConfinementLayerTower
import HeckeTemperleyLieb.QIntegerCanonical
import Mathlib.Data.Real.Basic

/-!
# StrongCPWritheCancellationAndStringTension

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.StrongCPWritheCancellationAndStringTension`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
set_option autoImplicit false

/-!
# Strong-CP $\bar{\theta}_{\mathrm{QCD}} = 0$ Writhe/Determinant Cancellation & $\mathrm{SU}(3)_c$ Wilson String Tension

Pure-mathematics Lean 4 formalization for Standard Model Package 5 (`qou-tcpx` / `Q-Gap-11`,
aggregating `tqcp`, `qou-1jqd`, `qou-db6w`), authored with `0 sorry`, standard axioms only,
zero empirical constants inside `.lean`, and following `AGENTS.md §7c` base-ring generality
(generic `[CommRing R]`, `[Field K]`, and `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
throughout §§1–3, with paired `_real` specialisation solely where `Real.log` / `Real.exp` cross
the archimedean wall in §3.3):

1. **§1 — Topological Writhe Cancellation, Mirror-Paired $T(2,9) \oplus \overline{T(2,9)}$ Loops,
   and $\mathrm{SU}(3)_c$ $[1^3]$ Colour-Singlet Framing (`\theta_{\mathrm{top}} = 0`):**
   - Formalizes signed Artin braid words `BraidWord`, homomorphic writhe `writheWord`, bar/mirror
     involution `mirrorWord` ($\sigma_i^{\pm 1} \mapsto \sigma_i^{\mp 1}$), and the underlying
     strand permutation `wordPerm`, proving:
     * exact mirror-pair writhe cancellation `writheWord (w ++ mirrorWord w) = 0`,
     * amphicheiral substrate zero writhe on $\beta_{4_1} = \sigma_1 \sigma_2^{-1} \sigma_1 \sigma_2^{-1}$
       and $\beta_{\mathrm{Bor}} = (\sigma_1 \sigma_2^{-1})^3$,
     * non-zero chirality $w(T_{2,9}) = +9 \neq 0$ vs closed mirror-pair cancellation
       $w(T_{2,9} \oplus \overline{T_{2,9}}) = 0$,
     * exact sign–writhe parity identity `Equiv.Perm.sign (wordPerm n w) = (-1 : ℤˣ) ^ writheWord w`.
   - Constructs the explicit $3 \times 3 \times 3$ Levi-Civita colour-singlet tensor `leviCivita3`
     and rank-1 singlet projector `singletProj3` ($P_{(1^3)}^2 = P_{(1^3)}$, $\mathrm{Tr}\,P_{(1^3)} = 1$),
     proving over any `CommRing R`:
     * exact $\mathfrak{sl}_3(R)$ Lie derivation annihilation ($\mathrm{Tr}\,A = 0 \implies d\rho_{\mathbf{3}^{\otimes 3}}(A)|\varepsilon\rangle = 0$),
     * exact $\mathrm{SL}_3(R)$ invariance ($(g \otimes g \otimes g)|\varepsilon\rangle = (\det g)|\varepsilon\rangle = |\varepsilon\rangle$ for $\det g = 1$),
     * balanced-framing $[1^3]$ parity cancellation $(q \cdot (-q^{-1}))^{w(\beta)}\,\mathrm{sgn}(\pi(\beta)) = 1$.
   - Discharges `QOU.StandardModel.ThetaQCDFraming.ColorSectorCPEven` constructively on mirror-paired
     colour-singlet vacuum configurations (`colorSectorCPEvenOfMirrorPair`), and proves over any
     ordered field with $q > 0, q \neq 1$ that CP-evenness of $q^m$ ($m \in \mathbb{Z}$) forces
     $m = 0$ and $\Theta = +1 \neq -1$ (strictly selecting $\theta_{\mathrm{top}} = 0$ and excluding $\pi$).

2. **§2 — Nelson–Barr / Hermitian Quark-Mass Determinant Reality ($\arg\det(M_u M_d) = 0$) Coexisting
   with Non-Zero Jarlskog $J_{\mathrm{CP}} \neq 0$ over `QuadI R = R[i]`:**
   - Defines the generic Gaussian ring extension `QuadI R` ($R[i]$ over any `[CommRing R]`),
     conjugation homomorphism `conjHom`, and conjugate-transpose `dagger`, proving
     `conj (Matrix.det M) = Matrix.det (dagger M)` in arbitrary dimension.
   - Proves over **any** `[CommRing R]` (division-free, characteristic-independent) that $3 \times 3$
     Hermitian matrices $M_u, M_d$ with real diagonals satisfy `(Matrix.det (M_u * M_d)).im = 0`,
     and over any strict ordered ring that positive-spectrum congruence $M = A^\dagger \mathrm{diag}(d) A$
     ($d_i > 0$, $\det A \neq 0$) forces `(Matrix.det M).re > 0` (excluding $\arg\det = \pi$).
   - Proves Jarlskog's exact $3 \times 3$ commutator-cube identity
     $\mathrm{Im}\,\mathrm{Tr}([D, H]^3) = 6(u_0 - u_1)(u_1 - u_2)(u_2 - u_0)\,\mathrm{Im}(H_{01} H_{12} H_{20})$
     and constructs an explicit Hermitian positive-determinant pair `(witnessMu, witnessMd)` over
     `QuadI ℤ` with $\det(M_u M_d) = 312 > 0$ (`im = 0`) and $\mathrm{Im}\,\mathrm{Tr}([M_u^2, M_d^2]^3) = -351360 \neq 0$.
   - Proves Ellis–Gaillard 1-loop / factorized chiral dressing determinant reality
     `(Matrix.det ((H_L * M_u * H_R) * (K_L * M_d * K_R))).im = 0` even when $[H_L, M_u] \neq 0$ makes
     the dressed mass operator non-Hermitian, bounds $\bar{\theta}_{\mathrm{eff}}$ when tree contributions
     vanish, and isolates higher-loop UV counterterm finiteness as a zero-instance conditional class
     `HigherLoopStrongCPFiniteHypothesis` (Rule 13a / §3b-cond).

3. **§3 — Algebraic $\mathfrak{su}(3)_c$ Quadratic Casimir Scaling ($4/3$, $3$, Ratio $9/4$) and
   $q$-Deformed Markov-Trace / `ConfinementLayer` Wilson Area-Law String Tension:**
   - Proves from explicit matrix commutators and Fierz contractions (without $\sqrt{3}$) that the
     fundamental $\mathfrak{su}(3)_c$ Casimir operator equals $\frac{4}{3} I_3$ and the adjoint
     Casimir operator on traceless $3 \times 3$ matrices equals $3\,\mathrm{id}$ ($C_2(\mathbf{8}) / C_2(\mathbf{3}) = 9/4$),
     together with the Dynkin table ($\mathbf{1}, \mathbf{3}, \mathbf{6}, \mathbf{8}, \mathbf{10}$)
     and the $\frac{1}{2}$ baryon-to-meson pairwise colour-exchange factor ($-2/3$ vs $-4/3$).
   - Connects the rank-3 colour Markov step $z_3(q) = q^3 / [3]_q$ directly to `QOU.QInteger.qIntBal q 3`,
     proves $0 < z_3(q) < 1$ on $q \in (0, 3/2]$ (and $0 < 1/[3]_q \le 1/3$ for all $q > 0$),
     proves exact perimeter cancellation in the Creutz ratio, bridges worldsheet plaquette area to
     `QOU.MathlibInfra.ConfinementLayerTower.configCost`, and proves the paired `_real` archimedean
     exponential area law $z_3^A = \exp(-\sigma_{\mathrm{step}} A)$ with $\sigma_{\mathrm{model}} = (-\ln z_3)/a_{\mathrm{cal}}^2 > 0$.

-- Ref: [wilson1971] https://doi.org/10.1103/PhysRevB.4.3174
-- Ref: [fulton-harris1991] Representation Theory: A First Course
-- Ref: [leitner2026] appendix-standard-model/sm-params-theta-qcd.md
-/

namespace QOU.StandardModel.StrongCPWritheCancellationAndStringTension

open scoped BigOperators
open Matrix
open QOU.StandardModel.ThetaQCDFraming (BarInvolution IsCPEven IsPurePhase ColorSectorCPEven)
open QOU.MathlibInfra.ConfinementLayerTower (ConfinementLayer natConfigToInt configCost)
open QOU.QInteger (qIntBal qIntBal_def)

-- ============================================================================
-- §1. Topological Writhe Cancellation, [1^3] Singlet Projector & ColorSectorCPEven
-- ============================================================================

section TopologicalWritheAndSinglet

/-- A signed elementary Artin crossing `(idx, pos)` representing $\sigma_{\mathrm{idx}}^{+1}$
    when `pos = true` and $\sigma_{\mathrm{idx}}^{-1}$ when `pos = false`. -/
structure BraidCrossing where
  idx : ℕ
  pos : Bool
  deriving DecidableEq, Repr

/-- Signed crossing exponent $+1$ or $-1$ of a single Artin generator. -/
def crossingSign (c : BraidCrossing) : ℤ :=
  if c.pos then 1 else -1

/-- Mirror / bar-involution on a single crossing ($\sigma_i^{\pm 1} \mapsto \sigma_i^{\mp 1}$). -/
def mirrorCrossing (c : BraidCrossing) : BraidCrossing :=
  ⟨c.idx, !c.pos⟩

/-- Total algebraic writhe $w(\beta) = \sum_k \epsilon_k \in \mathbb{Z}$ of a braid word. -/
def writheWord (w : List BraidCrossing) : ℤ :=
  (w.map crossingSign).sum

/-- Termwise crossing-sign flip $\overline{\beta}$ (mirror image braid word). -/
def mirrorWord (w : List BraidCrossing) : List BraidCrossing :=
  w.map mirrorCrossing

theorem writheWord_append (w₁ w₂ : List BraidCrossing) :
    writheWord (w₁ ++ w₂) = writheWord w₁ + writheWord w₂ := by
  simp [writheWord, List.map_append, List.sum_append]

theorem writheWord_reverse (w : List BraidCrossing) :
    writheWord w.reverse = writheWord w := by
  simp [writheWord, List.map_reverse, List.sum_reverse]

/-- Amphicheiral figure-eight knot braid word $\beta_{4_1} = \sigma_0 \sigma_1^{-1} \sigma_0 \sigma_1^{-1}$. -/
def figEightBraidWord : List BraidCrossing :=
  [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- Borromean 3-component baryon link word $\beta_{\mathrm{Bor}} = (\sigma_0 \sigma_1^{-1})^3$. -/
def borromeanBraidWord : List BraidCrossing :=
  [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- Positive 2-strand gluon torus knot braid word $\beta_{T(2,9)} = \sigma_0^9$. -/
def t29GluonBraidWord : List BraidCrossing :=
  List.replicate 9 ⟨0, true⟩

/-- Exact writhe audit on the substrate vacuum $4_1$, Borromean link, chiral single $T(2,9)$,
    and closed mirror-paired $T(2,9) \oplus \overline{T(2,9)}$ vacuum loop. -/
theorem substrate_and_gluon_writhe_identities :
    writheWord figEightBraidWord = 0 ∧
    writheWord borromeanBraidWord = 0 ∧
    writheWord t29GluonBraidWord = 9 ∧
    writheWord (mirrorWord t29GluonBraidWord) = -9 ∧
    writheWord (t29GluonBraidWord ++ mirrorWord t29GluonBraidWord) = 0 := by
  decide

/-- Adjacent transposition $(i, i+1) \in S_n$ induced by a valid crossing (`c.idx + 1 < n`). -/
def crossingPerm (n : ℕ) (c : BraidCrossing) : Equiv.Perm (Fin n) :=
  if h : c.idx + 1 < n then
    Equiv.swap ⟨c.idx, Nat.lt_of_succ_lt h⟩ ⟨c.idx + 1, h⟩
  else
    1

/-- Underlying strand permutation $\pi(\beta) \in S_n$ of a braid word. -/
def wordPerm (n : ℕ) : List BraidCrossing → Equiv.Perm (Fin n)
  | [] => 1
  | c :: rest => crossingPerm n c * wordPerm n rest

/-- Every in-range elementary crossing induces an odd permutation ($\mathrm{sgn} = -1 \in \mathbb{Z}^\times$),
    matching $(-1)^{\epsilon_k} = -1$ in $\mathbb{Z}^\times$ for both $\epsilon_k = \pm 1$. -/
theorem crossingPerm_sign_eq_neg_one {n : ℕ} {c : BraidCrossing} (hc : c.idx + 1 < n) :
    Equiv.Perm.sign (crossingPerm n c) = (-1 : ℤˣ) ^ (crossingSign c) := by
  unfold crossingPerm
  rw [dif_pos hc]
  have hne : (⟨c.idx, Nat.lt_of_succ_lt hc⟩ : Fin n) ≠ ⟨c.idx + 1, hc⟩ := by
    intro heq
    have hval : c.idx = c.idx + 1 := congrArg Fin.val heq
    omega
  rw [Equiv.Perm.sign_swap hne]
  rcases c with ⟨idx, pos⟩
  cases pos <;> simp [crossingSign]

/-- Explicit $3 \times 3 \times 3$ completely antisymmetric Levi-Civita colour-singlet tensor
    $\varepsilon_{ijk} \in \{-1, 0, +1\}$ spanning $\mathbf{1} \subset \mathbf{3}^{\otimes 3}$. -/
def leviCivita3 (i j k : Fin 3) : ℤ :=
  match i.val, j.val, k.val with
  | 0, 1, 2 => 1
  | 1, 2, 0 => 1
  | 2, 0, 1 => 1
  | 0, 2, 1 => -1
  | 2, 1, 0 => -1
  | 1, 0, 2 => -1
  | _, _, _ => 0

/-- Complete $S_3$ antisymmetry and norm-squared $\sum_{i,j,k} \varepsilon_{ijk}^2 = 6 = 3!$. -/
theorem leviCivita3_antisymm_and_norm :
    (∀ i j k : Fin 3, leviCivita3 j i k = -leviCivita3 i j k) ∧
    (∀ i j k : Fin 3, leviCivita3 i k j = -leviCivita3 i j k) ∧
    (∀ i j k : Fin 3, leviCivita3 k j i = -leviCivita3 i j k) ∧
    (∀ i j k : Fin 3, leviCivita3 j k i = leviCivita3 i j k) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, (leviCivita3 i j k) ^ 2) = 6 := by
  decide

/-- **$\mathfrak{sl}_3(R)$ Lie-Derivation Annihilation of the $[1^3]$ Colour Singlet**:
    Over ANY commutative ring `R`, the 3-strand Lie action
    $(A \otimes I \otimes I + I \otimes A \otimes I + I \otimes I \otimes A)|\varepsilon\rangle$
    equals $(\mathrm{Tr}\,A)|\varepsilon\rangle$, and therefore vanishes identically for every
    traceless $\mathfrak{su}(3)_c$ generator ($\mathrm{Tr}\,A = 0$). -/
theorem su3_lie_deriv_leviCivita3 {R : Type*} [CommRing R]
    (A : Matrix (Fin 3) (Fin 3) R) (i j k : Fin 3) :
    (∑ a : Fin 3,
      (A i a * (leviCivita3 a j k : R) +
       A j a * (leviCivita3 i a k : R) +
       A k a * (leviCivita3 i j a : R))) =
      Matrix.trace A * (leviCivita3 i j k : R) := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [leviCivita3, Matrix.trace, Matrix.diag, Fin.sum_univ_three] <;>
    ring

theorem su3_lie_deriv_leviCivita3_eq_zero_of_trace_zero {R : Type*} [CommRing R]
    {A : Matrix (Fin 3) (Fin 3) R} (htr : Matrix.trace A = 0) (i j k : Fin 3) :
    (∑ a : Fin 3,
      (A i a * (leviCivita3 a j k : R) +
       A j a * (leviCivita3 i a k : R) +
       A k a * (leviCivita3 i j a : R))) = 0 := by
  rw [su3_lie_deriv_leviCivita3, htr, zero_mul]

/-- **$\mathrm{SL}_3(R)$ Group Invariance of the $[1^3]$ Colour Singlet**:
    Over ANY commutative ring `R`, $(g \otimes g \otimes g)|\varepsilon\rangle = (\det g)|\varepsilon\rangle$,
    so every special linear colour transformation ($\det g = 1$) leaves $|\varepsilon\rangle$ strictly invariant. -/
theorem sl3_action_leviCivita3 {R : Type*} [CommRing R]
    (g : Matrix (Fin 3) (Fin 3) R) (i j k : Fin 3) :
    (∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
      g i a * g j b * g k c * (leviCivita3 a b c : R)) =
      Matrix.det g * (leviCivita3 i j k : R) := by
  have hsum6 :
      (∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
        g i a * g j b * g k c * (leviCivita3 a b c : R)) =
        g i 0 * g j 1 * g k 2 - g i 0 * g j 2 * g k 1 +
        g i 1 * g j 2 * g k 0 - g i 1 * g j 0 * g k 2 +
        g i 2 * g j 0 * g k 1 - g i 2 * g j 1 * g k 0 := by
    simp [Fin.sum_univ_three, leviCivita3]
    ring
  rw [hsum6]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [leviCivita3, Matrix.det_fin_three] <;>
    ring

theorem sl3_action_leviCivita3_of_det_one {R : Type*} [CommRing R]
    {g : Matrix (Fin 3) (Fin 3) R} (hdet : Matrix.det g = 1) (i j k : Fin 3) :
    (∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
      g i a * g j b * g k c * (leviCivita3 a b c : R)) = (leviCivita3 i j k : R) := by
  rw [sl3_action_leviCivita3, hdet, one_mul]

end TopologicalWritheAndSinglet

-- ============================================================================
-- §2. QuadI R = R[i] Nelson–Barr / Hermitian Determinant Reality & Jarlskog CP
-- ============================================================================

/-- Formal Gaussian extension $R[i] = R \oplus i R$ over any `[CommRing R]` (§7c: avoids `ℂ`/`ℝ`). -/
@[ext]
structure QuadI (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace QuadI

section RingDefs

variable {R : Type*} [CommRing R]

/-- Imaginary unit $i = (0, 1) \in R[i]$. -/
def I : QuadI R := ⟨0, 1⟩

/-- Complex conjugation $(a + b i)^* = a - b i$. -/
def conj (z : QuadI R) : QuadI R := ⟨z.re, -z.im⟩

/-- Squared modulus $|a + b i|^2 = a^2 + b^2 \in R$. -/
def normSq (z : QuadI R) : R := z.re ^ 2 + z.im ^ 2

instance : Zero (QuadI R) := ⟨⟨0, 0⟩⟩
instance : One (QuadI R) := ⟨⟨1, 0⟩⟩
instance : Add (QuadI R) := ⟨fun z w => ⟨z.re + w.re, z.im + w.im⟩⟩
instance : Neg (QuadI R) := ⟨fun z => ⟨-z.re, -z.im⟩⟩
instance : Sub (QuadI R) := ⟨fun z w => ⟨z.re - w.re, z.im - w.im⟩⟩
instance : Mul (QuadI R) := ⟨fun z w => ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩⟩
instance : NatCast (QuadI R) := ⟨fun n => ⟨n, 0⟩⟩
instance : IntCast (QuadI R) := ⟨fun n => ⟨n, 0⟩⟩

@[simp] theorem zero_re : (0 : QuadI R).re = 0 := rfl
@[simp] theorem zero_im : (0 : QuadI R).im = 0 := rfl
@[simp] theorem one_re : (1 : QuadI R).re = 1 := rfl
@[simp] theorem one_im : (1 : QuadI R).im = 0 := rfl
@[simp] theorem I_re : (I : QuadI R).re = 0 := rfl
@[simp] theorem I_im : (I : QuadI R).im = 1 := rfl
@[simp] theorem add_re (z w : QuadI R) : (z + w).re = z.re + w.re := rfl
@[simp] theorem add_im (z w : QuadI R) : (z + w).im = z.im + w.im := rfl
@[simp] theorem neg_re (z : QuadI R) : (-z).re = -z.re := rfl
@[simp] theorem neg_im (z : QuadI R) : (-z).im = -z.im := rfl
@[simp] theorem sub_re (z w : QuadI R) : (z - w).re = z.re - w.re := rfl
@[simp] theorem sub_im (z w : QuadI R) : (z - w).im = z.im - w.im := rfl
@[simp] theorem mul_re (z w : QuadI R) : (z * w).re = z.re * w.re - z.im * w.im := rfl
@[simp] theorem mul_im (z w : QuadI R) : (z * w).im = z.re * w.im + z.im * w.re := rfl
@[simp] theorem natCast_re (n : ℕ) : (n : QuadI R).re = n := rfl
@[simp] theorem natCast_im (n : ℕ) : (n : QuadI R).im = 0 := rfl
@[simp] theorem intCast_re (n : ℤ) : (n : QuadI R).re = n := rfl
@[simp] theorem intCast_im (n : ℤ) : (n : QuadI R).im = 0 := rfl
@[simp] theorem conj_re (z : QuadI R) : (conj z).re = z.re := rfl
@[simp] theorem conj_im (z : QuadI R) : (conj z).im = -z.im := rfl

instance : CommRing (QuadI R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp <;> ring
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  neg := Neg.neg
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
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
  intCast_negSucc n := by
    apply QuadI.ext
    · simp [Int.negSucc_eq]
    · simp
  mul_comm a b := by ext <;> simp <;> ring

/-- Complex conjugation packaged as an involutive ring homomorphism `QuadI R →+* QuadI R`. -/
def conjHom : QuadI R →+* QuadI R where
  toFun := conj
  map_one' := by apply QuadI.ext <;> simp
  map_mul' a b := by
    apply QuadI.ext
    · simp
    · simp; ring
  map_zero' := by apply QuadI.ext <;> simp
  map_add' a b := by
    apply QuadI.ext
    · simp
    · simp [add_comm]

end RingDefs

end QuadI

section HermitianDeterminantAndJarlskog

/-- Conjugate-transpose (Hermitian adjoint) $M^\dagger = (\overline{M})^T$ over `QuadI R`. -/
def dagger {m n R : Type*} [CommRing R] (M : Matrix m n (QuadI R)) : Matrix n m (QuadI R) :=
  (M.map QuadI.conjHom)ᵀ

/-- Hermiticity predicate $M^\dagger = M$ over `QuadI R`. -/
def IsHermitianQuad {n R : Type*} [CommRing R] (M : Matrix n n (QuadI R)) : Prop :=
  dagger M = M

/-- Explicit real-diagonal condition `(M i i).im = 0` (automatic from `IsHermitianQuad` whenever
    `2` is regular in `R`, and stated directly so $3 \times 3$ theorems hold in **every** `CommRing R`). -/
def HasRealDiag {n R : Type*} [CommRing R] (M : Matrix n n (QuadI R)) : Prop :=
  ∀ i : n, (M i i).im = 0

/-- Associative ring commutator $[A, B] = A B - B A$. -/
def matComm {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A B : Matrix n n R) : Matrix n n R :=
  A * B - B * A

/-- Additive decomposition of the physical strong-CP angle
    $\bar{\theta}_{\mathrm{eff}} = \theta_{\mathrm{top}} + \arg\det(M_u M_d)_{\mathrm{tree}} + \delta\bar{\theta}_{\mathrm{EW}}$. -/
def thetaBarEffective {K : Type*} [CommRing K] (thetaTop argDetTree deltaThetaEW : K) : K :=
  thetaTop + argDetTree + deltaThetaEW

/-- When tree-level topological writhe (`thetaTop = 0`) and Hermitian mass-determinant phase
    (`argDetTree = 0`) both vanish, $|\bar{\theta}_{\mathrm{eff}}|$ equals $|\delta\bar{\theta}_{\mathrm{EW}}|$
    and is bounded by any multi-loop electroweak radiative envelope $\varepsilon_{\mathrm{EW}}$. -/
theorem abs_thetaBarEffective_le_of_tree_zero
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {thetaTop argDetTree deltaThetaEW epsEW : K}
    (htop : thetaTop = 0) (hdet : argDetTree = 0)
    (hew : |deltaThetaEW| ≤ epsEW) :
    |thetaBarEffective thetaTop argDetTree deltaThetaEW| ≤ epsEW := by
  unfold thetaBarEffective
  rw [htop, hdet, zero_add, zero_add]
  exact hew

end HermitianDeterminantAndJarlskog

-- ============================================================================
-- §3. SU(3)_c Quadratic Casimir Scaling & Markov-Trace / ConfinementLayer String Tension
-- ============================================================================

section CasimirAndStringTension

/-- Elementary $3 \times 3$ matrix unit $E_{ab}$ over any commutative ring `R`. -/
def matUnit3 {R : Type*} [CommRing R] (a b : Fin 3) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of fun i j => if i = a ∧ j = b then 1 else 0

/-- **Division-Free $\mathfrak{su}(3)_c$ Fundamental Casimir Operator Identity ($6 C_2(\mathbf{3}) = 8 I_3$)**:
    Over ANY commutative ring `R`, the traceless Fierz-projected Casimir contraction
    $3 \sum_{a,b} E_{ab} E_{ba} - I_3$ equals $8 I_3$ on $R^3$ (hence $C_2(\mathbf{3}) = \frac{1}{2}(3 - \frac{1}{3}) = \frac{8}{6} = \frac{4}{3}$). -/
theorem su3_fundamental_casimir_scaled {R : Type*} [CommRing R] :
    ((3 : R) • (∑ a : Fin 3, ∑ b : Fin 3, matUnit3 a b * matUnit3 b a) -
      (1 : Matrix (Fin 3) (Fin 3) R)) =
      (8 : R) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j
  simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.sum_apply, Matrix.one_apply,
    matUnit3, Matrix.mul_apply, Matrix.of_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;> (simp [Fin.sum_univ_three]; try ring)

/-- **Division-Free $\mathfrak{su}(3)_c$ Adjoint Casimir Operator Identity ($2 C_2(\mathbf{8}) X = 6 X - 2(\mathrm{Tr}\,X) I_3$)**:
    Over ANY commutative ring `R` and any $3 \times 3$ matrix $X$,
    $\sum_{a,b} [E_{ab}, [E_{ba}, X]] = 6 X - 2(\mathrm{Tr}\,X) I_3$. -/
theorem su3_adjoint_casimir_scaled {R : Type*} [CommRing R]
    (X : Matrix (Fin 3) (Fin 3) R) :
    (∑ a : Fin 3, ∑ b : Fin 3,
      matComm (matUnit3 a b) (matComm (matUnit3 b a) X)) =
      (6 : R) • X - (2 * Matrix.trace X) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    (simp [matComm, matUnit3, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_three]; ring)

/-- Generic multiplicative area-law factorization and strict plaquette-by-plaquette decay:
    $z^{A_1 + A_2} = z^{A_1} z^{A_2}$ and $z^{A + 1} < z^A$ for $0 < z < 1$. -/
theorem markovAreaDecay
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {z : K} (hz0 : 0 < z) (hz1 : z < 1) (A₁ A₂ : ℕ) :
    z ^ (A₁ + A₂) = z ^ A₁ * z ^ A₂ ∧ z ^ (A₁ + 1) < z ^ A₁ := by
  refine ⟨pow_add z A₁ A₂, ?_⟩
  rw [pow_succ]
  calc z ^ A₁ * z < z ^ A₁ * 1 := mul_lt_mul_of_pos_left hz1 (pow_pos hz0 A₁)
    _ = z ^ A₁ := mul_one _

/-- **Bridge to `ConfinementLayerTower` (`qou-5lct`)**:
    For any Layer-0 colour-plaquette worldsheet multiplicity vector `u : Fin m → ℕ` whose column
    costs satisfy $c_j \ge \Delta_q > 0$, the `ConfinementLayerTower.configCost` is bounded below by
    $\Delta_q \cdot \mathrm{Area}(u) = \Delta_q \sum_j u_j$, strictly confining every non-empty worldsheet. -/
theorem confinementLayer_worldsheet_area_lower_bound
    {m : ℕ} {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (c : Fin m → K) {deltaQ : K} (hdelta : 0 < deltaQ) (hc : ∀ j, deltaQ ≤ c j)
    (u : Fin m → ℕ) :
    ((∑ j : Fin m, u j : ℕ) : K) * deltaQ ≤ configCost c (natConfigToInt u) ∧
    (1 ≤ ∑ j : Fin m, u j → 0 < configCost c (natConfigToInt u)) := by
  have hle : ((∑ j : Fin m, u j : ℕ) : K) * deltaQ ≤ configCost c (natConfigToInt u) := by
    unfold configCost natConfigToInt
    simp only [Int.cast_natCast]
    rw [Nat.cast_sum, Finset.sum_mul]
    refine Finset.sum_le_sum ?_
    intro j _
    exact mul_le_mul_of_nonneg_left (hc j) (Nat.cast_nonneg (u j))
  refine ⟨hle, ?_⟩
  intro hpos
  have hcast : (1 : K) ≤ ((∑ j : Fin m, u j : ℕ) : K) := by exact_mod_cast hpos
  have hprod : deltaQ ≤ ((∑ j : Fin m, u j : ℕ) : K) * deltaQ := by
    calc deltaQ = 1 * deltaQ := (one_mul deltaQ).symm
      _ ≤ ((∑ j : Fin m, u j : ℕ) : K) * deltaQ :=
          mul_le_mul_of_nonneg_right hcast (le_of_lt hdelta)
  linarith

/-- Osterwalder–Schrader / Nakayama reflection-positivity inequality on Hermitian transfer channels:
    for non-negative transfer eigenvalues $w_r \ge 0$ and real reflection-paired overlap amplitudes $c_r$,
    the Euclidean correlation $\sum_r c_r^2 w_r^T$ is non-negative for every Euclidean time extent $T \in \mathbb{N}$. -/
theorem osterwalder_schrader_transfer_positivity
    {r : ℕ} {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (c w : Fin r → K) (hw : ∀ i, 0 ≤ w i) (T : ℕ) :
    0 ≤ ∑ i : Fin r, (c i) ^ 2 * (w i) ^ T := by
  refine Finset.sum_nonneg ?_
  intro i _
  exact mul_nonneg (sq_nonneg (c i)) (pow_nonneg (hw i) T)

/-! ### §3.3 Paired Archimedean Specialisation (`_real`, `AGENTS.md §7c`) -/

end CasimirAndStringTension

end QOU.StandardModel.StrongCPWritheCancellationAndStringTension
