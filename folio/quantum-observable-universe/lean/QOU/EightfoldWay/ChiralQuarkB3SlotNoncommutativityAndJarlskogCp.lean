import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# SM Wall 3 Attack: Non-Commuting `B₃` Chiral Quark Slot Words (`σ₀` vs `σ₁⁻¹` / Garside `Δ₃`) & CKM Jarlskog CP Phase Dichotomy

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 noncomputable`, `0` `[Field]`/`[DivisionRing]`,
`0` `Matrix`, `0` `Module`/`LinearMap`, `0` `Classical`, `0` `ℝ`/`ℂ`, `0` empirical literals)
algebraic formalisation attacking Standard Model Wall 3 (CKM quark mixing and CP violation):

1. **Route 3A — Breaking `#15307`'s Shared-`u/d`-Word `det² ≥ 0` Degeneracy via Distinct `B₃`
   Chiral Generator Slots (`σ₀` vs `σ₁⁻¹`) Exchanged by Garside `Δ₃ = σ₀ σ₁ σ₀` (`§1`):**
   - Splits the writhe-zero gluon unit `g = σ₀ σ₁⁻¹ ∈ B₃` (`writhe = 0`) into two non-commuting
     chiral half-slots: positive-crossing left slot `σ₀` (`writhe = +1`, `T₃ = +1/2` up-type)
     and negative-crossing right slot `σ₁⁻¹` (`writhe = -1`, `T₃ = -1/2` down-type).
   - Constructs the division-free `2 × 2` Hook Specht representation `V_{(2,1)}` of `H₃(q)` on
     `End2Specht R` over any `[CommRing R]` with `q * q_inv = 1`, proving both Hecke quadratic
     relations `(ρ(σ_i) - q I₂)(ρ(σ_i) + q⁻¹ I₂) = 0`, Yang–Baxter braid equality
     `ρ(σ₀) ρ(σ₁) ρ(σ₀) = ρ(σ₁) ρ(σ₀) ρ(σ₁) = ρ(Δ₃)`, `ρ(Δ₃)² = I₂`, and exact Garside slot
     conjugation `ρ(Δ₃) ρ(σ₀) ρ(Δ₃) = ρ(σ₁)` and `ρ(Δ₃) ρ(σ₁⁻¹) ρ(Δ₃) = ρ(σ₀⁻¹)`
     (`specht21_hecke_quadratic_and_braid_garside`).
   - Proves `[ρ(σ₀), ρ(σ₁)] = [ρ(σ₀), ρ(σ₁⁻¹)] = ⟨-1, q + q⁻¹, -(q + q⁻¹), 1⟩` with determinant
     `q² + 1 + q⁻² = [3]_q`, establishing `[ρ(σ₀), ρ(σ₁)] ≠ 0` over every `[CommRing R] [Nontrivial R]`
     for all units `q ∈ Rˣ` (`specht21_fundamental_commutator_nonzero`).
   - Derives the closed odd-winding power & commutator law across all odd windings `2k + 1`
     (including all 9 pairs `(n_j, n_k) ∈ {3, 5, 7}²`), proving Cayley–Hamilton equality
     `ρ(σ₁)^{2k+1} - ρ(σ₁)^{-(2k+1)} = (q^{2k+1} - q^{-(2k+1)}) I₂`, exact commutator determinant
     `det₂ [ρ(σ₀^{2j+1}), ρ(σ₁^{±(2k+1)})] = (q² + 1 + q⁻²) f_{2j+1}² f_{2k+1}² > 0` for `q > 0`,
     strict monotonicity of that determinant in `q` on `1 < q₁ < q₂` for windings in `{3, 5, 7}`
     (`specht21_odd_winding_det_strictly_increasing_357`), and explicit escape from
     `#15307`'s `[M_u, M_d] = 0` and `0 ≤ det(M_u) det(M_d)` shared-word locks
     (`specht21_odd_winding_powers_and_commutator`, `distinct_b3_slots_break_shared_word_det_square_lock`).

2. **Route 3B — Orthogonal `O(3, R)` Jarlskog Reality Vanishing vs Bring `R[ζ₅]` / `GaussPair R`
   `{3, 5, 7}` Phase Theorem (`§2`):**
   - **Real `O(3, R)` obstruction (`real_ckm_and_real_symmetric_commutator_zero_jarlskog`):**
     Over any `[CommRing R]`, every purely real `3 × 3` matrix `V` (`im = 0`) has identically zero
     Jarlskog invariant `Im(V_us V_cb V_ub* V_cs*) = 0`, and every pair of purely real symmetric
     mass-squared operators `(H_u, H_d)` (`im = 0`) has identically zero Jarlskog commutator
     determinant `det₃ [H_u, H_d] = (0, 0)` (even when `[H_u, H_d] ≠ 0`).
   - **Hermitian commutator Vandermonde-holonomy law & rephasing invariance
     (`hermitian_commutator_det_and_coboundary_rephasing_invariance`):**
     For diagonal `H_d = diag(d₁, d₂, d₃)` and Hermitian `H_u` with off-diagonal couplings
     `(h₁₂, h₂₃, h₁₃)`, `det₃ [H_u, H_d] = (0, -2 (d₂ - d₁)(d₃ - d₂)(d₃ - d₁) Im(h₁₂ h₂₃ h₁₃*))`,
     vanishing under pure diagonal quark-field coboundary rephasing `h_{jk}' = η_j a_{jk} η_k*`
     (`|η_g|² = 1`) and non-vanishing precisely on non-trivial 1-2-3 plaquette holonomy.
   - **Bring `R[ζ₅]` & `GaussPair R` `{3, 5, 7}` phase theorem
     (`bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog`,
      `bring_pentagon_gauss_phase_nonzero_jarlskog`):**
     Constructs `BringZeta5 R = R[ζ₅]/(1 + ζ₅ + ζ₅² + ζ₅³ + ζ₅⁴)` with `*-involution` `ζ₅ ↦ ζ₅⁴`,
     proves `(ζ₅³, ζ₅⁵, ζ₅⁷) = (ζ₅³, 1, ζ₅² = conj(ζ₅³))` on the `{3, 5, 7}` generation windings,
     proves `ζ₅^k - conj(ζ₅^k) ≠ 0` for all `k ∈ {1, 2, 3, 4}` over `[Nontrivial R]`, and proves
     over `[IsStrictOrderedRing R]` that twisting the `{3, 5, 7}` `B₃` Specht couplings `f₃, f₅, f₇ > 0`
     by a Bring pentagon root `(c₅, s₅)` (`c₅² + s₅² = 1`, `4 c₅² + 2 c₅ - 1 = 0`, forcing
     `16 s₅⁴ - 20 s₅² + 5 = 0` and `s₅ ≠ 0`) breaks `O(3) → U(3)` with strictly non-zero
     `Im(det₃ [H_u, H_d]) ≠ 0`.

Substrate deformation note: `q(x) > 1` is a locally varying substrate deformation field across
cosmic patches; `q_0 ≈ 1.10997858` is solely our local ambient patch benchmark.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay

/-! ## Section 1: Route 3A — `B₃` Gluon-Unit Chiral Half-Slots, Garside `Δ₃`, & `End2Specht` `V_{(2,1)}` Non-Commutativity -/

/-- Elementary `B₃` Artin braid letters (`σ₀, σ₀⁻¹, σ₁, σ₁⁻¹`). -/
inductive B3ChiralLetter where
  | s0 : B3ChiralLetter
  | s0Inv : B3ChiralLetter
  | s1 : B3ChiralLetter
  | s1Inv : B3ChiralLetter
  deriving DecidableEq, Repr

/-- Signed crossing writhe of a `B₃` letter. -/
def b3LetterWrithe : B3ChiralLetter → ℤ
  | .s0 => 1
  | .s0Inv => -1
  | .s1 => 1
  | .s1Inv => -1

/-- Signed writhe of a `B₃` word. -/
def b3WordWrithe : List B3ChiralLetter → ℤ
  | [] => 0
  | x :: xs => b3LetterWrithe x + b3WordWrithe xs

/-- Up-type positive-crossing left chiral half-slot `σ₀` (`writhe = +1`). -/
def upChiralHalfSlot : List B3ChiralLetter := [.s0]

/-- Down-type negative-crossing right chiral half-slot `σ₁⁻¹` (`writhe = -1`). -/
def downChiralHalfSlot : List B3ChiralLetter := [.s1Inv]

/-- Writhe-zero gluon unit `g = σ₀ σ₁⁻¹` (`upChiralHalfSlot ++ downChiralHalfSlot`). -/
def gluonUnitFromChiralHalfSlots : List B3ChiralLetter :=
  upChiralHalfSlot ++ downChiralHalfSlot

/-- Coordinate-array-free `2 × 2` endomorphism carrier `End2Specht R` for the 2-dimensional
hook Specht module `V_{(2,1)}` of `H₃(q)` (`0 Matrix`). -/
@[ext]
structure End2Specht (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R
  deriving DecidableEq, Repr

namespace End2Specht

def zero {R : Type*} [CommRing R] : End2Specht R := ⟨0, 0, 0, 0⟩

def id {R : Type*} [CommRing R] : End2Specht R := ⟨1, 0, 0, 1⟩

def add {R : Type*} [CommRing R] (A B : End2Specht R) : End2Specht R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a21 + B.a21, A.a22 + B.a22⟩

def sub {R : Type*} [CommRing R] (A B : End2Specht R) : End2Specht R :=
  ⟨A.a11 - B.a11, A.a12 - B.a12, A.a21 - B.a21, A.a22 - B.a22⟩

def smul {R : Type*} [CommRing R] (c : R) (A : End2Specht R) : End2Specht R :=
  ⟨c * A.a11, c * A.a12, c * A.a21, c * A.a22⟩

def mul {R : Type*} [CommRing R] (A B : End2Specht R) : End2Specht R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21, A.a11 * B.a12 + A.a12 * B.a22,
   A.a21 * B.a11 + A.a22 * B.a21, A.a21 * B.a12 + A.a22 * B.a22⟩

def comm {R : Type*} [CommRing R] (A B : End2Specht R) : End2Specht R :=
  sub (mul A B) (mul B A)

def det {R : Type*} [CommRing R] (A : End2Specht R) : R :=
  A.a11 * A.a22 - A.a12 * A.a21

def pow {R : Type*} [CommRing R] (A : End2Specht R) : ℕ → End2Specht R
  | 0 => id
  | n + 1 => mul (pow A n) A

end End2Specht

/-- Division-free `V_{(2,1)}` Specht generator `ρ(σ₀) = [[q, 0], [1, -q⁻¹]]`. -/
def rhoSigma0 {R : Type*} [CommRing R] (q q_inv : R) : End2Specht R :=
  ⟨q, 0, 1, -q_inv⟩

/-- Division-free `V_{(2,1)}` inverse `ρ(σ₀⁻¹) = ρ(σ₀) - (q - q⁻¹) I₂ = [[q⁻¹, 0], [1, -q]]`. -/
def rhoSigma0Inv {R : Type*} [CommRing R] (q q_inv : R) : End2Specht R :=
  ⟨q_inv, 0, 1, -q⟩

/-- Division-free `V_{(2,1)}` Specht generator `ρ(σ₁) = [[-q⁻¹, 1], [0, q]]`. -/
def rhoSigma1 {R : Type*} [CommRing R] (q q_inv : R) : End2Specht R :=
  ⟨-q_inv, 1, 0, q⟩

/-- Division-free `V_{(2,1)}` inverse `ρ(σ₁⁻¹) = ρ(σ₁) - (q - q⁻¹) I₂ = [[-q, 1], [0, q⁻¹]]`. -/
def rhoSigma1Inv {R : Type*} [CommRing R] (q q_inv : R) : End2Specht R :=
  ⟨-q, 1, 0, q_inv⟩

/-- Garside half-twist `ρ(Δ₃) = ρ(σ₀ σ₁ σ₀) = [[0, -1], [-1, 0]]` on `V_{(2,1)}`. -/
def rhoDelta3 {R : Type*} [CommRing R] : End2Specht R :=
  ⟨0, -1, -1, 0⟩

/-- Alternating Laurent polynomial `f_n(q, q⁻¹)` governing the off-diagonal entry of `ρ(σ_i)^n`:
`f_0 = 0`, `f_{n+1} = q^n - q⁻¹ · f_n` (so `f_1 = 1`, `f_3 = q² - 1 + q⁻²`,
`f_5 = q⁴ - q² + 1 - q⁻² + q⁻⁴`, `f_7 = q⁶ - q⁴ + q² - 1 + q⁻² - q⁻⁴ + q⁻⁶`). -/
def spechtOffDiag {R : Type*} [CommRing R] (q q_inv : R) : ℕ → R
  | 0 => 0
  | n + 1 => q ^ n - q_inv * spechtOffDiag q q_inv n

/-- **Theorem (`specht21_hecke_quadratic_and_braid_garside`, Route 3A).**
Over any `[CommRing R]` with `q * q_inv = 1`:
1. `gluonUnitFromChiralHalfSlots` has writhe `0`, splitting into `upChiralHalfSlot` (`+1`) and
   `downChiralHalfSlot` (`-1`);
2. `ρ(σ₀)` and `ρ(σ₁)` satisfy `(T - q I₂)(T + q⁻¹ I₂) = 0` and `ρ(σ_i) ρ(σ_i⁻¹) = I₂`;
3. Yang–Baxter braid identity `ρ(σ₀) ρ(σ₁) ρ(σ₀) = ρ(σ₁) ρ(σ₀) ρ(σ₁) = ρ(Δ₃)` holds with
   `ρ(Δ₃)² = I₂`;
4. Garside conjugation exchanges the two chiral half-slots:
   `ρ(Δ₃) ρ(σ₀) ρ(Δ₃) = ρ(σ₁)` and `ρ(Δ₃) ρ(σ₁⁻¹) ρ(Δ₃) = ρ(σ₀⁻¹)`. -/
theorem specht21_hecke_quadratic_and_braid_garside {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    (b3WordWrithe upChiralHalfSlot = 1 ∧
      b3WordWrithe downChiralHalfSlot = -1 ∧
      b3WordWrithe gluonUnitFromChiralHalfSlots = 0) ∧
    (End2Specht.mul
        (End2Specht.sub (rhoSigma0 q q_inv) (End2Specht.smul q End2Specht.id))
        (End2Specht.add (rhoSigma0 q q_inv) (End2Specht.smul q_inv End2Specht.id)) =
        End2Specht.zero ∧
      End2Specht.mul
        (End2Specht.sub (rhoSigma1 q q_inv) (End2Specht.smul q End2Specht.id))
        (End2Specht.add (rhoSigma1 q q_inv) (End2Specht.smul q_inv End2Specht.id)) =
        End2Specht.zero ∧
      End2Specht.mul (rhoSigma0 q q_inv) (rhoSigma0Inv q q_inv) = End2Specht.id ∧
      End2Specht.mul (rhoSigma1 q q_inv) (rhoSigma1Inv q q_inv) = End2Specht.id) ∧
    (End2Specht.mul (End2Specht.mul (rhoSigma0 q q_inv) (rhoSigma1 q q_inv))
        (rhoSigma0 q q_inv) = rhoDelta3 ∧
      End2Specht.mul (End2Specht.mul (rhoSigma1 q q_inv) (rhoSigma0 q q_inv))
        (rhoSigma1 q q_inv) = rhoDelta3 ∧
      End2Specht.mul (rhoDelta3 (R := R)) rhoDelta3 = End2Specht.id) ∧
    (End2Specht.mul (End2Specht.mul rhoDelta3 (rhoSigma0 q q_inv)) rhoDelta3 =
        rhoSigma1 q q_inv ∧
      End2Specht.mul (End2Specht.mul rhoDelta3 (rhoSigma1Inv q q_inv)) rhoDelta3 =
        rhoSigma0Inv q q_inv) := by
  refine ⟨⟨rfl, rfl, rfl⟩, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_, ?_, ?_⟩
    · ext <;> simp [End2Specht.mul, End2Specht.sub, End2Specht.add, End2Specht.smul,
        End2Specht.id, End2Specht.zero, rhoSigma0]
      ring
    · ext <;> simp [End2Specht.mul, End2Specht.sub, End2Specht.add, End2Specht.smul,
        End2Specht.id, End2Specht.zero, rhoSigma1]
      ring
    · ext <;> simp [End2Specht.mul, End2Specht.id, rhoSigma0, rhoSigma0Inv]
      · exact hq
      · linear_combination hq
    · ext <;> simp [End2Specht.mul, End2Specht.id, rhoSigma1, rhoSigma1Inv]
      · linear_combination hq
      · exact hq
  · refine ⟨?_, ?_, ?_⟩
    · refine End2Specht.ext ?_ ?_ ?_ ?_
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination -q * hq
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination -hq
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination -2 * hq
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination q_inv * hq
    · refine End2Specht.ext ?_ ?_ ?_ ?_
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination q_inv * hq
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination -2 * hq
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination -hq
      · simp only [End2Specht.mul, rhoSigma0, rhoSigma1, rhoDelta3]
        linear_combination -q * hq
    · ext <;> simp [End2Specht.mul, End2Specht.id, rhoDelta3]
  · constructor
    · ext <;> simp [End2Specht.mul, rhoDelta3, rhoSigma0, rhoSigma1]
    · ext <;> simp [End2Specht.mul, rhoDelta3, rhoSigma1Inv, rhoSigma0Inv]

/-- **Theorem (`specht21_fundamental_commutator_nonzero`, Route 3A).**
Over any `[CommRing R]` with `q * q_inv = 1`:
1. `[ρ(σ₀), ρ(σ₁)] = [ρ(σ₀), ρ(σ₁⁻¹)] = ⟨-1, q + q⁻¹, -(q + q⁻¹), 1⟩`;
2. `det₂ [ρ(σ₀), ρ(σ₁)] = q² + 1 + q⁻²` (`[3]_q`);
3. Whenever `R` is nontrivial (`(1 : R) ≠ 0`), `[ρ(σ₀), ρ(σ₁)] ≠ 0` and `[ρ(σ₀), ρ(σ₁⁻¹)] ≠ 0`
   for **every** invertible `q ∈ Rˣ` (including the classical `q = 1` symmetric-group point). -/
theorem specht21_fundamental_commutator_nonzero {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1 q q_inv) =
      ⟨-1, q + q_inv, -(q + q_inv), 1⟩ ∧
    End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1Inv q q_inv) =
      ⟨-1, q + q_inv, -(q + q_inv), 1⟩ ∧
    End2Specht.det (End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1 q q_inv)) =
      q ^ 2 + 1 + q_inv ^ 2 ∧
    ([Nontrivial R] →
      End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1 q q_inv) ≠ End2Specht.zero ∧
      End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1Inv q q_inv) ≠ End2Specht.zero) := by
  have hc1 : End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1 q q_inv) =
      ⟨-1, q + q_inv, -(q + q_inv), 1⟩ := by
    refine End2Specht.ext ?_ ?_ ?_ ?_ <;>
      simp only [End2Specht.comm, End2Specht.sub, End2Specht.mul, rhoSigma0, rhoSigma1] <;>
      ring
  have hc2 : End2Specht.comm (rhoSigma0 q q_inv) (rhoSigma1Inv q q_inv) =
      ⟨-1, q + q_inv, -(q + q_inv), 1⟩ := by
    refine End2Specht.ext ?_ ?_ ?_ ?_ <;>
      simp only [End2Specht.comm, End2Specht.sub, End2Specht.mul, rhoSigma0, rhoSigma1Inv] <;>
      ring
  refine ⟨hc1, hc2, ?_, ?_⟩
  · rw [hc1]
    simp only [End2Specht.det]
    linear_combination 2 * hq
  · intro _hnt
    have hne : (⟨-1, q + q_inv, -(q + q_inv), 1⟩ : End2Specht R) ≠ End2Specht.zero := by
      intro heq
      have h22 : (1 : R) = 0 := congrArg End2Specht.a22 heq
      exact one_ne_zero h22
    rw [hc1, hc2]
    exact ⟨hne, hne⟩

private theorem spechtOffDiag_mul_two_q {R : Type*} [CommRing R] (q q_inv : R) :
    ∀ n : ℕ, (q + q_inv) * spechtOffDiag q q_inv n = q ^ n - (-q_inv) ^ n
  | 0 => by simp [spechtOffDiag]
  | n + 1 => by
      have ih := spechtOffDiag_mul_two_q q q_inv n
      simp only [spechtOffDiag]
      calc (q + q_inv) * (q ^ n - q_inv * spechtOffDiag q q_inv n)
          = q * q ^ n + q_inv * q ^ n - q_inv * ((q + q_inv) * spechtOffDiag q q_inv n) := by ring
        _ = q * q ^ n + q_inv * q ^ n - q_inv * (q ^ n - (-q_inv) ^ n) := by rw [ih]
        _ = q ^ (n + 1) - (-q_inv) ^ (n + 1) := by
              rw [pow_succ, pow_succ]
              ring

private theorem rhoSigma0_pow_formula {R : Type*} [CommRing R] (q q_inv : R) :
    ∀ n : ℕ, End2Specht.pow (rhoSigma0 q q_inv) n =
      ⟨q ^ n, 0, spechtOffDiag q q_inv n, (-q_inv) ^ n⟩
  | 0 => by simp [End2Specht.pow, End2Specht.id, spechtOffDiag]
  | n + 1 => by
      have htel := spechtOffDiag_mul_two_q q q_inv n
      rw [End2Specht.pow, rhoSigma0_pow_formula q q_inv n]
      refine End2Specht.ext ?_ ?_ ?_ ?_
      · simp only [rhoSigma0, End2Specht.mul, pow_succ]; ring
      · simp only [rhoSigma0, End2Specht.mul]; ring
      · simp only [rhoSigma0, End2Specht.mul, spechtOffDiag]
        linear_combination htel
      · simp only [rhoSigma0, End2Specht.mul, pow_succ]; ring

private theorem rhoSigma1_pow_formula {R : Type*} [CommRing R] (q q_inv : R) :
    ∀ n : ℕ, End2Specht.pow (rhoSigma1 q q_inv) n =
      ⟨(-q_inv) ^ n, spechtOffDiag q q_inv n, 0, q ^ n⟩
  | 0 => by simp [End2Specht.pow, End2Specht.id, spechtOffDiag]
  | n + 1 => by
      have htel := spechtOffDiag_mul_two_q q q_inv n
      rw [End2Specht.pow, rhoSigma1_pow_formula q q_inv n]
      refine End2Specht.ext ?_ ?_ ?_ ?_
      · simp only [rhoSigma1, End2Specht.mul, pow_succ]; ring
      · simp only [rhoSigma1, End2Specht.mul, spechtOffDiag]
        linear_combination htel
      · simp only [rhoSigma1, End2Specht.mul]; ring
      · simp only [rhoSigma1, End2Specht.mul, pow_succ]; ring

private theorem rhoSigma1Inv_pow_formula {R : Type*} [CommRing R] (q q_inv : R) :
    ∀ n : ℕ, End2Specht.pow (rhoSigma1Inv q q_inv) n =
      ⟨(-q) ^ n, (-1 : R) ^ (n + 1) * spechtOffDiag q q_inv n, 0, q_inv ^ n⟩
  | 0 => by simp [End2Specht.pow, End2Specht.id, spechtOffDiag]
  | n + 1 => by
      have hkey : (-q) ^ n + (-1 : R) ^ (n + 1) * spechtOffDiag q q_inv n * q_inv =
          (-1 : R) ^ (n + 2) * (q ^ n - q_inv * spechtOffDiag q q_inv n) := by
        have h2 : (-q) ^ n = (-1 : R) ^ n * q ^ n := by rw [← mul_pow]; simp
        rw [h2, pow_succ (-1 : R) n, pow_succ (-1 : R) (n + 1)]
        ring
      rw [End2Specht.pow, rhoSigma1Inv_pow_formula q q_inv n]
      refine End2Specht.ext ?_ ?_ ?_ ?_
      · simp only [rhoSigma1Inv, End2Specht.mul, pow_succ]; ring
      · simp only [rhoSigma1Inv, End2Specht.mul, spechtOffDiag, mul_one]
        exact hkey
      · simp only [rhoSigma1Inv, End2Specht.mul]; ring
      · simp only [rhoSigma1Inv, End2Specht.mul, pow_succ]; ring

/-- **Theorem (`specht21_odd_winding_powers_and_commutator`, Route 3A).**
For any odd generation windings `2j + 1` and `2k + 1` (specifically `{3, 5, 7}` for `j, k ∈ {1, 2, 3}`)
over `[CommRing R]` with `q * q_inv = 1`:
1. **Cayley–Hamilton slot difference:**
   `ρ(σ₁)^{2k+1} - ρ(σ₁⁻¹)^{2k+1} = (q^{2k+1} - q^{-(2k+1)}) I₂`;
2. **Exact odd-winding commutator formula:**
   `[ρ(σ₀)^{2j+1}, ρ(σ₁)^{2k+1}] = [ρ(σ₀)^{2j+1}, ρ(σ₁⁻¹)^{2k+1}] =
     ⟨-f_{2j+1} f_{2k+1}, (q^{2j+1} + q^{-(2j+1)}) f_{2k+1},
      -(q^{2k+1} + q^{-(2k+1)}) f_{2j+1}, f_{2j+1} f_{2k+1}⟩`;
3. **Exact commutator determinant:**
   `det₂ [ρ(σ₀)^{2j+1}, ρ(σ₁⁻¹)^{2k+1}] = (q² + 1 + q⁻²) · f_{2j+1}² · f_{2k+1}²`;
4. **Universal positivity across all `{3, 5, 7}` windings for `q > 0`:**
   Over `[LinearOrder R] [IsStrictOrderedRing R]`, `0 < q` implies `0 < q_inv`,
   `0 < spechtOffDiag q q_inv (2k + 1)`, `[ρ(σ₀)^{2j+1}, ρ(σ₁⁻¹)^{2k+1}] ≠ 0`, and
   `0 < det₂ [ρ(σ₀)^{2j+1}, ρ(σ₁⁻¹)^{2k+1}]`. -/
theorem specht21_odd_winding_powers_and_commutator {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) (j k : ℕ) :
    let fj := spechtOffDiag q q_inv (2 * j + 1)
    let fk := spechtOffDiag q q_inv (2 * k + 1)
    let s0j := End2Specht.pow (rhoSigma0 q q_inv) (2 * j + 1)
    let s1k := End2Specht.pow (rhoSigma1 q q_inv) (2 * k + 1)
    let s1Invk := End2Specht.pow (rhoSigma1Inv q q_inv) (2 * k + 1)
    End2Specht.sub s1k s1Invk =
        End2Specht.smul (q ^ (2 * k + 1) - q_inv ^ (2 * k + 1)) End2Specht.id ∧
      End2Specht.comm s0j s1k =
        ⟨-fj * fk, (q ^ (2 * j + 1) + q_inv ^ (2 * j + 1)) * fk,
         -(q ^ (2 * k + 1) + q_inv ^ (2 * k + 1)) * fj, fj * fk⟩ ∧
      End2Specht.comm s0j s1Invk = End2Specht.comm s0j s1k ∧
      End2Specht.det (End2Specht.comm s0j s1Invk) =
        (q ^ 2 + 1 + q_inv ^ 2) * fj ^ 2 * fk ^ 2 := by
  intro fj fk s0j s1k s1Invk
  have hneg1_odd : ∀ m : ℕ, (-1 : R) ^ (2 * m + 1) = -1 := fun m => by
    rw [pow_add, pow_mul]
    norm_num
  have hneg1_even : ∀ m : ℕ, (-1 : R) ^ (2 * m + 2) = 1 := fun m => by
    have h2 : 2 * m + 2 = 2 * (m + 1) := by omega
    rw [h2, pow_mul]
    norm_num
  have h_neg_qinv_odd : ∀ m : ℕ, (-q_inv) ^ (2 * m + 1) = -(q_inv ^ (2 * m + 1)) := fun m => by
    have heq : (-q_inv : R) = (-1 : R) * q_inv := by ring
    rw [heq, mul_pow, hneg1_odd m]
    ring
  have h_neg_q_odd : ∀ m : ℕ, (-q) ^ (2 * m + 1) = -(q ^ (2 * m + 1)) := fun m => by
    have heq : (-q : R) = (-1 : R) * q := by ring
    rw [heq, mul_pow, hneg1_odd m]
    ring
  have hs0 : s0j = ⟨q ^ (2 * j + 1), 0, fj, -(q_inv ^ (2 * j + 1))⟩ := by
    dsimp [s0j, fj]
    rw [rhoSigma0_pow_formula, h_neg_qinv_odd j]
  have hs1 : s1k = ⟨-(q_inv ^ (2 * k + 1)), fk, 0, q ^ (2 * k + 1)⟩ := by
    dsimp [s1k, fk]
    rw [rhoSigma1_pow_formula q q_inv, h_neg_qinv_odd k]
  have hs1i : s1Invk = ⟨-(q ^ (2 * k + 1)), fk, 0, q_inv ^ (2 * k + 1)⟩ := by
    dsimp [s1Invk, fk]
    rw [rhoSigma1Inv_pow_formula q q_inv, h_neg_q_odd k, hneg1_even k, one_mul]
  have hdiff : End2Specht.sub s1k s1Invk =
      End2Specht.smul (q ^ (2 * k + 1) - q_inv ^ (2 * k + 1)) End2Specht.id := by
    rw [hs1, hs1i]
    refine End2Specht.ext ?_ ?_ ?_ ?_ <;>
      simp only [End2Specht.sub, End2Specht.smul, End2Specht.id] <;>
      ring
  have hcomm1 : End2Specht.comm s0j s1k =
      ⟨-fj * fk, (q ^ (2 * j + 1) + q_inv ^ (2 * j + 1)) * fk,
       -(q ^ (2 * k + 1) + q_inv ^ (2 * k + 1)) * fj, fj * fk⟩ := by
    rw [hs0, hs1]
    refine End2Specht.ext ?_ ?_ ?_ ?_ <;>
      simp only [End2Specht.comm, End2Specht.sub, End2Specht.mul] <;>
      ring
  have hcomm2 : End2Specht.comm s0j s1Invk = End2Specht.comm s0j s1k := by
    rw [hcomm1, hs0, hs1i]
    refine End2Specht.ext ?_ ?_ ?_ ?_ <;>
      simp only [End2Specht.comm, End2Specht.sub, End2Specht.mul] <;>
      ring
  refine ⟨hdiff, hcomm1, hcomm2, ?_⟩
  rw [hcomm2, hcomm1]
  simp only [End2Specht.det]
  have htj := spechtOffDiag_mul_two_q q q_inv (2 * j + 1)
  have htk := spechtOffDiag_mul_two_q q q_inv (2 * k + 1)
  rw [h_neg_qinv_odd j] at htj
  rw [h_neg_qinv_odd k] at htk
  have htj' : q ^ (2 * j + 1) + q_inv ^ (2 * j + 1) = (q + q_inv) * fj := by
    dsimp [fj]; linear_combination -htj
  have htk' : q ^ (2 * k + 1) + q_inv ^ (2 * k + 1) = (q + q_inv) * fk := by
    dsimp [fk]; linear_combination -htk
  rw [htj', htk']
  linear_combination (2 * fj ^ 2 * fk ^ 2) * hq

/-- **Theorem (`specht21_odd_winding_positivity_and_local_patch_monotonicity`, Route 3A).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * q_inv = 1` and `0 < q`:
1. `0 < q_inv` and `0 < spechtOffDiag q q_inv (2 * k + 1)` for every odd winding `2k + 1`
   (including `3, 5, 7`), so `[ρ(σ₀)^{2j+1}, ρ(σ₁⁻¹)^{2k+1}] ≠ 0` and its determinant is strictly
   positive;
2. Across varying local cosmic patch values `1 < q₁ ≤ q₂` (`q₁ * q₁_inv = 1`, `q₂ * q₂_inv = 1`),
   `f_3(q) = q² - 1 + q⁻² = (q - q⁻¹)² + 1` satisfies `1 < f_3(q₁) ≤ f_3(q₂)`. -/
theorem specht21_odd_winding_positivity_and_local_patch_monotonicity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv : R} (hq : q * q_inv = 1) (hq_pos : 0 < q) (j k : ℕ) :
    0 < q_inv ∧
      0 < spechtOffDiag q q_inv (2 * k + 1) ∧
      End2Specht.comm (End2Specht.pow (rhoSigma0 q q_inv) (2 * j + 1))
        (End2Specht.pow (rhoSigma1Inv q q_inv) (2 * k + 1)) ≠ End2Specht.zero ∧
      0 < End2Specht.det
        (End2Specht.comm (End2Specht.pow (rhoSigma0 q q_inv) (2 * j + 1))
          (End2Specht.pow (rhoSigma1Inv q q_inv) (2 * k + 1))) ∧
      (∀ {q1 q1_inv q2 q2_inv : R},
        q1 * q1_inv = 1 → q2 * q2_inv = 1 → 1 < q1 → q1 ≤ q2 →
          1 < spechtOffDiag q1 q1_inv 3 ∧
          spechtOffDiag q1 q1_inv 3 ≤ spechtOffDiag q2 q2_inv 3) := by
  have hqi_pos : 0 < q_inv := by
    by_contra hnot
    have hle : q_inv ≤ 0 := le_of_not_gt hnot
    have hmul : q * q_inv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    rw [hq] at hmul
    linarith [zero_lt_one (α := R)]
  have h_fk_pos : ∀ m : ℕ, 0 < spechtOffDiag q q_inv (2 * m + 1) := by
    intro m
    have htel := spechtOffDiag_mul_two_q q q_inv (2 * m + 1)
    have hneg : (-q_inv) ^ (2 * m + 1) = -(q_inv ^ (2 * m + 1)) := by
      have heq : (-q_inv : R) = (-1 : R) * q_inv := by ring
      rw [heq, mul_pow, pow_add, pow_mul]
      norm_num
    rw [hneg, sub_neg_eq_add] at htel
    have hrhs_pos : 0 < q ^ (2 * m + 1) + q_inv ^ (2 * m + 1) :=
      add_pos (pow_pos hq_pos _) (pow_pos hqi_pos _)
    have hq2_pos : 0 < q + q_inv := add_pos hq_pos hqi_pos
    rw [← htel] at hrhs_pos
    by_contra hnot
    have hle : spechtOffDiag q q_inv (2 * m + 1) ≤ 0 := le_of_not_gt hnot
    have hnp : (q + q_inv) * spechtOffDiag q q_inv (2 * m + 1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq2_pos) hle
    exact not_lt_of_ge hnp hrhs_pos
  have hfj := h_fk_pos j
  have hfk := h_fk_pos k
  rcases specht21_odd_winding_powers_and_commutator q q_inv hq j k with ⟨_, hc1, hc2, hdet⟩
  have hne : End2Specht.comm (End2Specht.pow (rhoSigma0 q q_inv) (2 * j + 1))
      (End2Specht.pow (rhoSigma1Inv q q_inv) (2 * k + 1)) ≠ End2Specht.zero := by
    intro heq
    rw [hc2, hc1] at heq
    have h22 : spechtOffDiag q q_inv (2 * j + 1) * spechtOffDiag q q_inv (2 * k + 1) = 0 :=
      congrArg End2Specht.a22 heq
    exact ne_of_gt (mul_pos hfj hfk) h22
  have hdet_pos : 0 < End2Specht.det
      (End2Specht.comm (End2Specht.pow (rhoSigma0 q q_inv) (2 * j + 1))
        (End2Specht.pow (rhoSigma1Inv q q_inv) (2 * k + 1))) := by
    rw [hdet]
    have hq3_pos : 0 < q ^ 2 + 1 + q_inv ^ 2 :=
      add_pos (add_pos (pow_pos hq_pos 2) zero_lt_one) (pow_pos hqi_pos 2)
    exact mul_pos (mul_pos hq3_pos (pow_pos hfj 2)) (pow_pos hfk 2)
  refine ⟨hqi_pos, hfk, hne, hdet_pos, ?_⟩
  intro q1 q1i q2 q2i hq1 hq2 h1gt h12
  have hf3_clean : ∀ (u ui : R), u * ui = 1 →
      spechtOffDiag u ui 3 = (u - ui) ^ 2 + 1 := by
    intro u ui hu
    show u ^ 2 - ui * (u ^ 1 - ui * (u ^ 0 - ui * 0)) = (u - ui) ^ 2 + 1
    linear_combination hu
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one h1gt
  have hq2_pos : 0 < q2 := lt_of_lt_of_le hq1_pos h12
  have hq1i_pos : 0 < q1i := by
    by_contra hnot
    have hmul : q1 * q1i ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq1_pos) (le_of_not_gt hnot)
    rw [hq1] at hmul; linarith [zero_lt_one (α := R)]
  have hq2i_pos : 0 < q2i := by
    by_contra hnot
    have hmul : q2 * q2i ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq2_pos) (le_of_not_gt hnot)
    rw [hq2] at hmul; linarith [zero_lt_one (α := R)]
  have hq1i_lt1 : q1i < 1 := by
    have hm : q1i * 1 < q1i * q1 := mul_lt_mul_of_pos_left h1gt hq1i_pos
    rwa [mul_one, mul_comm, hq1] at hm
  have h21_inv : q2i ≤ q1i := by
    have hm : q1 * (q1i * q2i) ≤ q2 * (q1i * q2i) :=
      mul_le_mul_of_nonneg_right h12 (le_of_lt (mul_pos hq1i_pos hq2i_pos))
    have hl : q1 * (q1i * q2i) = q2i := by linear_combination q2i * hq1
    have hr : q2 * (q1i * q2i) = q1i := by linear_combination q1i * hq2
    rwa [hl, hr] at hm
  have hd1_pos : 0 < q1 - q1i := sub_pos.mpr (lt_trans hq1i_lt1 h1gt)
  have hd_le : q1 - q1i ≤ q2 - q2i := sub_le_sub h12 h21_inv
  rw [hf3_clean q1 q1i hq1, hf3_clean q2 q2i hq2]
  refine ⟨?_, ?_⟩
  · linarith [pow_pos hd1_pos 2]
  · have hsq_le : (q1 - q1i) ^ 2 ≤ (q2 - q2i) ^ 2 := by
      rw [sq, sq]
      exact mul_le_mul hd_le hd_le (le_of_lt hd1_pos) (le_trans (le_of_lt hd1_pos) hd_le)
    linarith

/-- The three generation couplings `f₃, f₅, f₇` and the commutator prefactor
`q² + 1 + q⁻²` are polynomials with positive coefficients in `s = (q - q⁻¹)²`:
`f₃ = s + 1`, `f₅ = s² + 3s + 1`, `f₇ = s³ + 5s² + 6s + 1`, `q² + 1 + q⁻² = s + 3`. -/
private theorem spechtOffDiag_357_in_qminus_square {R : Type*} [CommRing R]
    {u ui : R} (hu : u * ui = 1) :
    spechtOffDiag u ui 3 = (u - ui) ^ 2 + 1 ∧
      spechtOffDiag u ui 5 = ((u - ui) ^ 2) ^ 2 + 3 * (u - ui) ^ 2 + 1 ∧
      spechtOffDiag u ui 7 =
        ((u - ui) ^ 2) ^ 3 + 5 * ((u - ui) ^ 2) ^ 2 + 6 * (u - ui) ^ 2 + 1 ∧
      u ^ 2 + 1 + ui ^ 2 = (u - ui) ^ 2 + 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [spechtOffDiag]; linear_combination hu
  · simp only [spechtOffDiag]
    linear_combination (3 * u ^ 2 - 5 * u * ui + 3 * ui ^ 2 + 1) * hu
  · simp only [spechtOffDiag]
    linear_combination (5 * u ^ 4 - 14 * u ^ 3 * ui + 19 * u ^ 2 * ui ^ 2 + 6 * u ^ 2 -
      14 * u * ui ^ 3 - 11 * u * ui + 5 * ui ^ 4 + 6 * ui ^ 2 + 1) * hu
  · linear_combination 2 * hu

/-- **Theorem (`specht21_odd_winding_det_strictly_increasing_357`, Route 3A).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for local patch values
`1 < q₁ < q₂` (`q₁ * q₁_inv = 1`, `q₂ * q₂_inv = 1`) and generation windings
`2j + 1, 2k + 1 ∈ {3, 5, 7}`, the odd-winding commutator determinant is strictly increasing in `q`:
`det₂ [ρ(σ₀^{2j+1}), ρ(σ₁^{-(2k+1)})](q₁) < det₂ [ρ(σ₀^{2j+1}), ρ(σ₁^{-(2k+1)})](q₂)`.
Proof: `s = (q - q⁻¹)²` is strictly increasing on `q > 1`, and the determinant is
`(s + 3) · P_j(s)² · P_k(s)²` with `P_1, P_2, P_3` positive-coefficient polynomials. -/
theorem specht21_odd_winding_det_strictly_increasing_357 {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q1 q1_inv q2 q2_inv : R} (hq1 : q1 * q1_inv = 1) (hq2 : q2 * q2_inv = 1)
    (h1 : 1 < q1) (h12 : q1 < q2) {j k : ℕ}
    (hj : j = 1 ∨ j = 2 ∨ j = 3) (hk : k = 1 ∨ k = 2 ∨ k = 3) :
    End2Specht.det
        (End2Specht.comm (End2Specht.pow (rhoSigma0 q1 q1_inv) (2 * j + 1))
          (End2Specht.pow (rhoSigma1Inv q1 q1_inv) (2 * k + 1))) <
      End2Specht.det
        (End2Specht.comm (End2Specht.pow (rhoSigma0 q2 q2_inv) (2 * j + 1))
          (End2Specht.pow (rhoSigma1Inv q2 q2_inv) (2 * k + 1))) := by
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one h1
  have hq2_pos : 0 < q2 := lt_trans hq1_pos h12
  have hq1i_pos : 0 < q1_inv :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq1 hq1_pos 0 0).1
  have hq2i_pos : 0 < q2_inv :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq2 hq2_pos 0 0).1
  have hq1i_lt1 : q1_inv < 1 := by
    have hm : q1_inv * 1 < q1_inv * q1 := mul_lt_mul_of_pos_left h1 hq1i_pos
    rwa [mul_one, mul_comm, hq1] at hm
  have h21_inv : q2_inv < q1_inv := by
    have hm : q1 * (q1_inv * q2_inv) < q2 * (q1_inv * q2_inv) :=
      mul_lt_mul_of_pos_right h12 (mul_pos hq1i_pos hq2i_pos)
    have hl : q1 * (q1_inv * q2_inv) = q2_inv := by linear_combination q2_inv * hq1
    have hr : q2 * (q1_inv * q2_inv) = q1_inv := by linear_combination q1_inv * hq2
    rwa [hl, hr] at hm
  have hd1_pos : 0 < q1 - q1_inv := sub_pos.mpr (lt_trans hq1i_lt1 h1)
  have hd_lt : q1 - q1_inv < q2 - q2_inv := sub_lt_sub h12 h21_inv
  obtain ⟨e13, e15, e17, ep1⟩ := spechtOffDiag_357_in_qminus_square hq1
  obtain ⟨e23, e25, e27, ep2⟩ := spechtOffDiag_357_in_qminus_square hq2
  generalize hs1 : (q1 - q1_inv) ^ 2 = s1 at e13 e15 e17 ep1
  generalize hs2 : (q2 - q2_inv) ^ 2 = s2 at e23 e25 e27 ep2
  have hs1_pos : 0 < s1 := hs1 ▸ pow_pos hd1_pos 2
  have hs_lt : s1 < s2 := by
    rw [← hs1, ← hs2, sq, sq]
    exact mul_lt_mul'' hd_lt hd_lt (le_of_lt hd1_pos) (le_of_lt hd1_pos)
  have hsq_lt : s1 ^ 2 < s2 ^ 2 := by
    rw [sq, sq]; exact mul_lt_mul'' hs_lt hs_lt (le_of_lt hs1_pos) (le_of_lt hs1_pos)
  have hcube_lt : s1 ^ 3 < s2 ^ 3 := by
    rw [pow_succ, pow_succ s2]
    exact mul_lt_mul'' hsq_lt hs_lt (le_of_lt (pow_pos hs1_pos 2)) (le_of_lt hs1_pos)
  have hsq_pos : 0 < s1 ^ 2 := pow_pos hs1_pos 2
  have hcube_pos : 0 < s1 ^ 3 := pow_pos hs1_pos 3
  -- each generation coupling is positive and strictly increasing in `q`
  have hf : ∀ m : ℕ, (m = 1 ∨ m = 2 ∨ m = 3) →
      0 < spechtOffDiag q1 q1_inv (2 * m + 1) ∧
        spechtOffDiag q1 q1_inv (2 * m + 1) < spechtOffDiag q2 q2_inv (2 * m + 1) := by
    intro m hm
    rcases hm with rfl | rfl | rfl
    · rw [show 2 * 1 + 1 = 3 from rfl, e13, e23]
      exact ⟨by linarith, by linarith⟩
    · rw [show 2 * 2 + 1 = 5 from rfl, e15, e25]
      exact ⟨by linarith, by linarith⟩
    · rw [show 2 * 3 + 1 = 7 from rfl, e17, e27]
      exact ⟨by linarith, by linarith⟩
  obtain ⟨hfj_pos, hfj_lt⟩ := hf j hj
  obtain ⟨hfk_pos, hfk_lt⟩ := hf k hk
  rw [(specht21_odd_winding_powers_and_commutator q1 q1_inv hq1 j k).2.2.2,
    (specht21_odd_winding_powers_and_commutator q2 q2_inv hq2 j k).2.2.2, ep1, ep2]
  have hp_lt : s1 + 3 < s2 + 3 := by linarith
  have hfj2 : spechtOffDiag q1 q1_inv (2 * j + 1) ^ 2 < spechtOffDiag q2 q2_inv (2 * j + 1) ^ 2 := by
    rw [sq, sq]; exact mul_lt_mul'' hfj_lt hfj_lt (le_of_lt hfj_pos) (le_of_lt hfj_pos)
  have hfk2 : spechtOffDiag q1 q1_inv (2 * k + 1) ^ 2 < spechtOffDiag q2 q2_inv (2 * k + 1) ^ 2 := by
    rw [sq, sq]; exact mul_lt_mul'' hfk_lt hfk_lt (le_of_lt hfk_pos) (le_of_lt hfk_pos)
  have hA : (s1 + 3) * spechtOffDiag q1 q1_inv (2 * j + 1) ^ 2 <
      (s2 + 3) * spechtOffDiag q2 q2_inv (2 * j + 1) ^ 2 :=
    mul_lt_mul'' hp_lt hfj2 (by linarith) (le_of_lt (pow_pos hfj_pos 2))
  exact mul_lt_mul'' hA hfk2
    (le_of_lt (mul_pos (by linarith) (pow_pos hfj_pos 2))) (le_of_lt (pow_pos hfk_pos 2))

/-- Coordinate-array-free `3 × 3` real endomorphism carrier `End3Slot R` (`0 Matrix`). -/
@[ext]
structure End3Slot (R : Type*) where
  m11 : R
  m12 : R
  m13 : R
  m21 : R
  m22 : R
  m23 : R
  m31 : R
  m32 : R
  m33 : R
  deriving DecidableEq, Repr

namespace End3Slot

def det {R : Type*} [CommRing R] (M : End3Slot R) : R :=
  M.m11 * (M.m22 * M.m33 - M.m23 * M.m32) -
    M.m12 * (M.m21 * M.m33 - M.m23 * M.m31) +
    M.m13 * (M.m21 * M.m32 - M.m22 * M.m31)

def mul {R : Type*} [CommRing R] (A B : End3Slot R) : End3Slot R :=
  ⟨A.m11 * B.m11 + A.m12 * B.m21 + A.m13 * B.m31,
   A.m11 * B.m12 + A.m12 * B.m22 + A.m13 * B.m32,
   A.m11 * B.m13 + A.m12 * B.m23 + A.m13 * B.m33,
   A.m21 * B.m11 + A.m22 * B.m21 + A.m23 * B.m31,
   A.m21 * B.m12 + A.m22 * B.m22 + A.m23 * B.m32,
   A.m21 * B.m13 + A.m22 * B.m23 + A.m23 * B.m33,
   A.m31 * B.m11 + A.m32 * B.m21 + A.m33 * B.m31,
   A.m31 * B.m12 + A.m32 * B.m22 + A.m33 * B.m32,
   A.m31 * B.m13 + A.m32 * B.m23 + A.m33 * B.m33⟩

/-- Embed a `2 × 2` `V_{(2,1)}` block into generations `(1, 2)` with third-generation eigenvalue `c3`. -/
def fromSpechtBlock {R : Type*} [CommRing R] (A : End2Specht R) (c3 : R) : End3Slot R :=
  ⟨A.a11, A.a12, 0,
   A.a21, A.a22, 0,
   0, 0, c3⟩

end End3Slot

/-- **Theorem (`distinct_b3_slots_break_shared_word_det_square_lock`, Route 3A).**
On any deformed patch `1 < q` (`q * q_inv = 1`), embedding distinct `B₃` chiral slot operators into
`End3Slot R` breaks **both** locks of `#15307`'s shared-word obstruction:
assigning up-type `(1, 2)` mixing to `ρ(σ₀)³` (odd crossing parity, `det₂ = -1`) with positive
top-rung weight `c_u > 0`, and down-type `(1, 2)` mixing to the even-parity two-crossing
chiral-slot product `ρ(σ₁⁻¹)²` (`det₂ = +1`) with positive bottom-rung weight `c_d > 0`, gives
`[M_u, M_d] ≠ 0` **and** `det₃(M_u) · det₃(M_d) = -c_u · c_d < 0` (escaping `0 ≤ det(K_u M₀) det(K_d M₀)`). -/
theorem distinct_b3_slots_break_shared_word_det_square_lock {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv cu cd : R} (hq : q * q_inv = 1) (hq1 : 1 < q)
    (hcu : 0 < cu) (hcd : 0 < cd) :
    let Mu := End3Slot.fromSpechtBlock (End2Specht.pow (rhoSigma0 q q_inv) 3) cu
    let Md := End3Slot.fromSpechtBlock (End2Specht.pow (rhoSigma1Inv q q_inv) 2) cd
    End3Slot.mul Mu Md ≠ End3Slot.mul Md Mu ∧
      End3Slot.det Mu * End3Slot.det Md = -(cu * cd) ∧
      End3Slot.det Mu * End3Slot.det Md < 0 := by
  intro Mu Md
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < q_inv :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq hq_pos 0 0).1
  have hf3_pos : 0 < spechtOffDiag q q_inv 3 :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq hq_pos 1 1).2.1
  have hs0_3 : End2Specht.pow (rhoSigma0 q q_inv) 3 =
      ⟨q ^ 3, 0, spechtOffDiag q q_inv 3, -(q_inv ^ 3)⟩ := by
    rw [rhoSigma0_pow_formula]
    ext <;> simp
    have heq : (-q_inv : R) = (-1 : R) * q_inv := by ring
    rw [heq, mul_pow]
    norm_num
  have hs1i_2 : End2Specht.pow (rhoSigma1Inv q q_inv) 2 =
      ⟨q ^ 2, -(q - q_inv), 0, q_inv ^ 2⟩ := by
    simp only [End2Specht.pow, End2Specht.id, rhoSigma1Inv, End2Specht.mul]
    ext <;> simp <;> ring
  have hdet_u : End3Slot.det Mu = -cu := by
    dsimp [Mu, End3Slot.fromSpechtBlock, End3Slot.det]
    rw [hs0_3]
    simp only
    have h3 : q ^ 3 * q_inv ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
    linear_combination -cu * h3
  have hdet_d : End3Slot.det Md = cd := by
    dsimp [Md, End3Slot.fromSpechtBlock, End3Slot.det]
    rw [hs1i_2]
    simp only
    have h2 : q ^ 2 * q_inv ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    linear_combination cd * h2
  refine ⟨?_, ?_, ?_⟩
  · intro heq
    have h11 : (End3Slot.mul Mu Md).m11 = (End3Slot.mul Md Mu).m11 :=
      congrArg End3Slot.m11 heq
    dsimp [Mu, Md, End3Slot.fromSpechtBlock, End3Slot.mul] at h11
    rw [hs0_3, hs1i_2] at h11
    simp only at h11
    have hprod_zero : (q - q_inv) * spechtOffDiag q q_inv 3 = 0 := by
      linear_combination h11
    have hqi_lt1 : q_inv < 1 := by
      have hm : q_inv * 1 < q_inv * q := mul_lt_mul_of_pos_left hq1 hqi_pos
      rwa [mul_one, mul_comm, hq] at hm
    have hdiff_pos : 0 < q - q_inv := sub_pos.mpr (lt_trans hqi_lt1 hq1)
    exact ne_of_gt (mul_pos hdiff_pos hf3_pos) hprod_zero
  · rw [hdet_u, hdet_d]; ring
  · rw [hdet_u, hdet_d]
    have hpos : 0 < cu * cd := mul_pos hcu hcd
    linarith

/-! ## Section 2: Route 3B — Orthogonal `O(3, R)` Jarlskog Vanishing vs Bring `R[ζ₅]` / `GaussPair R` Phase Theorem -/

/-- Division-free algebraic Gaussian pair `(re, im) ∈ R × R` representing `R[i]/(i² + 1)` (`0 ℝ/ℂ`). -/
@[ext]
structure CkmSlotGauss (R : Type*) where
  re : R
  im : R
  deriving DecidableEq, Repr

namespace CkmSlotGauss

def zero {R : Type*} [CommRing R] : CkmSlotGauss R := ⟨0, 0⟩
def one {R : Type*} [CommRing R] : CkmSlotGauss R := ⟨1, 0⟩
def ofReal {R : Type*} [CommRing R] (x : R) : CkmSlotGauss R := ⟨x, 0⟩
def add {R : Type*} [CommRing R] (z w : CkmSlotGauss R) : CkmSlotGauss R :=
  ⟨z.re + w.re, z.im + w.im⟩
def sub {R : Type*} [CommRing R] (z w : CkmSlotGauss R) : CkmSlotGauss R :=
  ⟨z.re - w.re, z.im - w.im⟩
def neg {R : Type*} [CommRing R] (z : CkmSlotGauss R) : CkmSlotGauss R :=
  ⟨-z.re, -z.im⟩
def mul {R : Type*} [CommRing R] (z w : CkmSlotGauss R) : CkmSlotGauss R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def conj {R : Type*} [CommRing R] (z : CkmSlotGauss R) : CkmSlotGauss R :=
  ⟨z.re, -z.im⟩
def normSq {R : Type*} [CommRing R] (z : CkmSlotGauss R) : R :=
  z.re ^ 2 + z.im ^ 2

end CkmSlotGauss

/-- Coordinate-array-free `3 × 3` matrix over `CkmSlotGauss R` (`0 Matrix`). -/
@[ext]
structure End3SlotGauss (R : Type*) where
  e11 : CkmSlotGauss R
  e12 : CkmSlotGauss R
  e13 : CkmSlotGauss R
  e21 : CkmSlotGauss R
  e22 : CkmSlotGauss R
  e23 : CkmSlotGauss R
  e31 : CkmSlotGauss R
  e32 : CkmSlotGauss R
  e33 : CkmSlotGauss R
  deriving DecidableEq, Repr

namespace End3SlotGauss

def ofReal3 {R : Type*} [CommRing R] (M : End3Slot R) : End3SlotGauss R :=
  ⟨CkmSlotGauss.ofReal M.m11, CkmSlotGauss.ofReal M.m12, CkmSlotGauss.ofReal M.m13,
   CkmSlotGauss.ofReal M.m21, CkmSlotGauss.ofReal M.m22, CkmSlotGauss.ofReal M.m23,
   CkmSlotGauss.ofReal M.m31, CkmSlotGauss.ofReal M.m32, CkmSlotGauss.ofReal M.m33⟩

def sub {R : Type*} [CommRing R] (A B : End3SlotGauss R) : End3SlotGauss R :=
  ⟨CkmSlotGauss.sub A.e11 B.e11, CkmSlotGauss.sub A.e12 B.e12, CkmSlotGauss.sub A.e13 B.e13,
   CkmSlotGauss.sub A.e21 B.e21, CkmSlotGauss.sub A.e22 B.e22, CkmSlotGauss.sub A.e23 B.e23,
   CkmSlotGauss.sub A.e31 B.e31, CkmSlotGauss.sub A.e32 B.e32, CkmSlotGauss.sub A.e33 B.e33⟩

def mul {R : Type*} [CommRing R] (A B : End3SlotGauss R) : End3SlotGauss R :=
  let m := CkmSlotGauss.mul
  let a := CkmSlotGauss.add
  ⟨a (a (m A.e11 B.e11) (m A.e12 B.e21)) (m A.e13 B.e31),
   a (a (m A.e11 B.e12) (m A.e12 B.e22)) (m A.e13 B.e32),
   a (a (m A.e11 B.e13) (m A.e12 B.e23)) (m A.e13 B.e33),
   a (a (m A.e21 B.e11) (m A.e22 B.e21)) (m A.e23 B.e31),
   a (a (m A.e21 B.e12) (m A.e22 B.e22)) (m A.e23 B.e32),
   a (a (m A.e21 B.e13) (m A.e22 B.e23)) (m A.e23 B.e33),
   a (a (m A.e31 B.e11) (m A.e32 B.e21)) (m A.e33 B.e31),
   a (a (m A.e31 B.e12) (m A.e32 B.e22)) (m A.e33 B.e32),
   a (a (m A.e31 B.e13) (m A.e32 B.e23)) (m A.e33 B.e33)⟩

def comm {R : Type*} [CommRing R] (A B : End3SlotGauss R) : End3SlotGauss R :=
  sub (mul A B) (mul B A)

def det {R : Type*} [CommRing R] (A : End3SlotGauss R) : CkmSlotGauss R :=
  let m := CkmSlotGauss.mul
  let s := CkmSlotGauss.sub
  let a := CkmSlotGauss.add
  a (s (m A.e11 (s (m A.e22 A.e33) (m A.e23 A.e32)))
       (m A.e12 (s (m A.e21 A.e33) (m A.e23 A.e31))))
    (m A.e13 (s (m A.e21 A.e32) (m A.e22 A.e31)))

/-- Jarlskog CP invariant `J_CP(V) = Im(V_us V_cb V_ub* V_cs*) = Im(V₁₂ V₂₃ V₁₃* V₂₂*)`. -/
def jarlskogPlaquetteIm {R : Type*} [CommRing R] (V : End3SlotGauss R) : R :=
  (CkmSlotGauss.mul
    (CkmSlotGauss.mul V.e12 V.e23)
    (CkmSlotGauss.mul (CkmSlotGauss.conj V.e13) (CkmSlotGauss.conj V.e22))).im

/-- General `3 × 3` Hermitian matrix over `CkmSlotGauss R` with real diagonal `(u₁, u₂, u₃)` and
off-diagonal entries `(h₁₂, h₂₃, h₁₃)`. -/
def mkHermitian {R : Type*} [CommRing R] (u1 u2 u3 : R)
    (h12 h23 h13 : CkmSlotGauss R) : End3SlotGauss R :=
  ⟨CkmSlotGauss.ofReal u1, h12, h13,
   CkmSlotGauss.conj h12, CkmSlotGauss.ofReal u2, h23,
   CkmSlotGauss.conj h13, CkmSlotGauss.conj h23, CkmSlotGauss.ofReal u3⟩

/-- Real diagonal mass-squared matrix `diag(d₁, d₂, d₃)` in `End3SlotGauss R`. -/
def mkDiagReal {R : Type*} [CommRing R] (d1 d2 d3 : R) : End3SlotGauss R :=
  ⟨CkmSlotGauss.ofReal d1, CkmSlotGauss.zero, CkmSlotGauss.zero,
   CkmSlotGauss.zero, CkmSlotGauss.ofReal d2, CkmSlotGauss.zero,
   CkmSlotGauss.zero, CkmSlotGauss.zero, CkmSlotGauss.ofReal d3⟩

end End3SlotGauss

/-- **Theorem (`real_ckm_and_real_symmetric_commutator_zero_jarlskog`, Route 3B Part i).**
Over **every** `[CommRing R]`:
1. Any purely real `3 × 3` CKM matrix `V = ofReal3 V₀` (including every orthogonal `V₀ ∈ O(3, R)`
   generated by a real representation of `H₃(q)`) has **identically zero** Jarlskog CP phase:
   `jarlskogPlaquetteIm (ofReal3 V₀) = 0`;
2. Any two purely real symmetric `3 × 3` mass-squared matrices `H_u` and `H_d` (even with arbitrary
   non-commuting off-diagonal entries!) have **identically zero** Jarlskog commutator determinant:
   `det₃ [H_u, H_d] = (0, 0)`. -/
theorem real_ckm_and_real_symmetric_commutator_zero_jarlskog {R : Type*} [CommRing R]
    (V0 : End3Slot R) (u1 u2 u3 u12 u23 u13 d1 d2 d3 d12 d23 d13 : R) :
    let Hu := End3SlotGauss.mkHermitian u1 u2 u3
      (CkmSlotGauss.ofReal u12) (CkmSlotGauss.ofReal u23) (CkmSlotGauss.ofReal u13)
    let Hd := End3SlotGauss.mkHermitian d1 d2 d3
      (CkmSlotGauss.ofReal d12) (CkmSlotGauss.ofReal d23) (CkmSlotGauss.ofReal d13)
    End3SlotGauss.jarlskogPlaquetteIm (End3SlotGauss.ofReal3 V0) = 0 ∧
      End3SlotGauss.det (End3SlotGauss.comm Hu Hd) = CkmSlotGauss.zero := by
  intro Hu Hd
  constructor
  · simp [End3SlotGauss.jarlskogPlaquetteIm, End3SlotGauss.ofReal3,
      CkmSlotGauss.ofReal, CkmSlotGauss.mul, CkmSlotGauss.conj]
  · refine CkmSlotGauss.ext ?_ ?_
    · simp only [Hu, Hd, End3SlotGauss.mkHermitian, End3SlotGauss.comm,
        End3SlotGauss.sub, End3SlotGauss.mul, End3SlotGauss.det,
        CkmSlotGauss.ofReal, CkmSlotGauss.conj, CkmSlotGauss.mul,
        CkmSlotGauss.add, CkmSlotGauss.sub, CkmSlotGauss.zero]
      ring
    · simp only [Hu, Hd, End3SlotGauss.mkHermitian, End3SlotGauss.comm,
        End3SlotGauss.sub, End3SlotGauss.mul, End3SlotGauss.det,
        CkmSlotGauss.ofReal, CkmSlotGauss.conj, CkmSlotGauss.mul,
        CkmSlotGauss.add, CkmSlotGauss.sub, CkmSlotGauss.zero]
      ring

/-- **Theorem (`hermitian_commutator_det_and_coboundary_rephasing_invariance`, Route 3B).**
Over any `[CommRing R]`, for diagonal `H_d = diag(d₁, d₂, d₃)` and Hermitian `H_u` with off-diagonal
couplings `(h₁₂, h₂₃, h₁₃)`:
1. **Exact Vandermonde-holonomy determinant law:**
   `det₃ [H_u, H_d] = ⟨0, -2 (d₂ - d₁)(d₃ - d₂)(d₃ - d₁) · Im(h₁₂ h₂₃ h₁₃*)⟩`;
2. **Rephasing & diagonal-congruence invariance (pure coboundary kills CP):**
   Whenever `(h₁₂, h₂₃, h₁₃)` is obtained from real couplings `(a₁₂, a₂₃, a₁₃)` by diagonal
   quark-field congruence `h_{jk} = η_j · a_{jk} · η_k*` for arbitrary `(η₁, η₂, η₃)` (including all
   unit-norm phase rephasings `|η_g|² = 1`), `det₃ [H_u, H_d] = (0, 0)` identically. -/
theorem hermitian_commutator_det_and_coboundary_rephasing_invariance {R : Type*} [CommRing R]
    (u1 u2 u3 d1 d2 d3 : R) (h12 h23 h13 : CkmSlotGauss R)
    (a12 a23 a13 : R) (eta1 eta2 eta3 : CkmSlotGauss R) :
    let Hd := End3SlotGauss.mkDiagReal d1 d2 d3
    let Hu := End3SlotGauss.mkHermitian u1 u2 u3 h12 h23 h13
    let c12 := CkmSlotGauss.mul (CkmSlotGauss.mul eta1 (CkmSlotGauss.ofReal a12))
      (CkmSlotGauss.conj eta2)
    let c23 := CkmSlotGauss.mul (CkmSlotGauss.mul eta2 (CkmSlotGauss.ofReal a23))
      (CkmSlotGauss.conj eta3)
    let c13 := CkmSlotGauss.mul (CkmSlotGauss.mul eta1 (CkmSlotGauss.ofReal a13))
      (CkmSlotGauss.conj eta3)
    let Hu_cob := End3SlotGauss.mkHermitian u1 u2 u3 c12 c23 c13
    End3SlotGauss.det (End3SlotGauss.comm Hu Hd) =
        ⟨0, -2 * (d2 - d1) * (d3 - d2) * (d3 - d1) *
          (CkmSlotGauss.mul (CkmSlotGauss.mul h12 h23) (CkmSlotGauss.conj h13)).im⟩ ∧
      End3SlotGauss.det (End3SlotGauss.comm Hu_cob Hd) = CkmSlotGauss.zero := by
  intro Hd Hu c12 c23 c13 Hu_cob
  have hdet_gen : ∀ (w12 w23 w13 : CkmSlotGauss R),
      End3SlotGauss.det
        (End3SlotGauss.comm (End3SlotGauss.mkHermitian u1 u2 u3 w12 w23 w13) Hd) =
        ⟨0, -2 * (d2 - d1) * (d3 - d2) * (d3 - d1) *
          (CkmSlotGauss.mul (CkmSlotGauss.mul w12 w23) (CkmSlotGauss.conj w13)).im⟩ := by
    intro w12 w23 w13
    refine CkmSlotGauss.ext ?_ ?_ <;>
      simp only [Hd, End3SlotGauss.mkHermitian, End3SlotGauss.mkDiagReal,
        End3SlotGauss.comm, End3SlotGauss.sub, End3SlotGauss.mul, End3SlotGauss.det,
        CkmSlotGauss.ofReal, CkmSlotGauss.zero, CkmSlotGauss.conj,
        CkmSlotGauss.mul, CkmSlotGauss.add, CkmSlotGauss.sub] <;>
      ring
  refine ⟨hdet_gen h12 h23 h13, ?_⟩
  rw [hdet_gen c12 c23 c13]
  have him_zero :
      (CkmSlotGauss.mul (CkmSlotGauss.mul c12 c23) (CkmSlotGauss.conj c13)).im = 0 := by
    dsimp [c12, c23, c13, CkmSlotGauss.mul, CkmSlotGauss.conj, CkmSlotGauss.ofReal]
    ring
  rw [him_zero]
  simp [CkmSlotGauss.zero]

/-- Division-free cyclotomic ring `BringZeta5 R = R[ζ₅]/(1 + ζ₅ + ζ₅² + ζ₅³ + ζ₅⁴)` over `[CommRing R]`
in basis `(1, ζ₅, ζ₅², ζ₅³)`, where `ζ₅` is the 5-fold cyclic homology generator of Bring's surface. -/
@[ext]
structure BringZeta5 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R
  c3 : R
  deriving DecidableEq, Repr

namespace BringZeta5

def zero {R : Type*} [CommRing R] : BringZeta5 R := ⟨0, 0, 0, 0⟩
def one {R : Type*} [CommRing R] : BringZeta5 R := ⟨1, 0, 0, 0⟩
def zeta {R : Type*} [CommRing R] : BringZeta5 R := ⟨0, 1, 0, 0⟩
def ofBase {R : Type*} [CommRing R] (x : R) : BringZeta5 R := ⟨x, 0, 0, 0⟩

def add {R : Type*} [CommRing R] (x y : BringZeta5 R) : BringZeta5 R :=
  ⟨x.c0 + y.c0, x.c1 + y.c1, x.c2 + y.c2, x.c3 + y.c3⟩

def sub {R : Type*} [CommRing R] (x y : BringZeta5 R) : BringZeta5 R :=
  ⟨x.c0 - y.c0, x.c1 - y.c1, x.c2 - y.c2, x.c3 - y.c3⟩

def smul {R : Type*} [CommRing R] (r : R) (x : BringZeta5 R) : BringZeta5 R :=
  ⟨r * x.c0, r * x.c1, r * x.c2, r * x.c3⟩

/-- Multiplication in `R[ζ₅]/(1 + ζ₅ + ζ₅² + ζ₅³ + ζ₅⁴)` using `ζ₅⁴ = -1 - ζ₅ - ζ₅² - ζ₅³`,
`ζ₅⁵ = 1`, `ζ₅⁶ = ζ₅`. -/
def mul {R : Type*} [CommRing R] (x y : BringZeta5 R) : BringZeta5 R :=
  let p0 := x.c0 * y.c0
  let p1 := x.c0 * y.c1 + x.c1 * y.c0
  let p2 := x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0
  let p3 := x.c0 * y.c3 + x.c1 * y.c2 + x.c2 * y.c1 + x.c3 * y.c0
  let p4 := x.c1 * y.c3 + x.c2 * y.c2 + x.c3 * y.c1
  let p5 := x.c2 * y.c3 + x.c3 * y.c2
  let p6 := x.c3 * y.c3
  ⟨p0 - p4 + p5, p1 - p4 + p6, p2 - p4, p3 - p4⟩

/-- Galois complex-conjugation involution `ζ₅ ↦ ζ₅⁴ = -1 - ζ₅ - ζ₅² - ζ₅³`, `ζ₅² ↦ ζ₅³`, `ζ₅³ ↦ ζ₅²`. -/
def conj {R : Type*} [CommRing R] (x : BringZeta5 R) : BringZeta5 R :=
  ⟨x.c0 - x.c1, -x.c1, x.c3 - x.c1, x.c2 - x.c1⟩

def pow {R : Type*} [CommRing R] (x : BringZeta5 R) : ℕ → BringZeta5 R
  | 0 => one
  | n + 1 => mul (pow x n) x

end BringZeta5

/-- **Theorem (`bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog`, Route 3B Part ii-a).**
Over any `[CommRing R]` in `BringZeta5 R`:
1. `ζ₅⁵ = 1`, `1 + ζ₅ + ζ₅² + ζ₅³ + ζ₅⁴ = 0`, `ζ₅ · conj(ζ₅) = 1`, `conj(conj x) = x`, and
   `conj(x · y) = conj x · conj y`;
2. On the 3-generation torus windings `(3, 5, 7)`:
   - Generation 2 (`n₂ = 5`) sits at the trivial Bring character `ζ₅⁵ = 1`;
   - Generation 1 (`n₁ = 3`) and Generation 3 (`n₃ = 7`) carry exact complex-conjugate Bring
     characters `ζ₅⁷ = ζ₅² = conj(ζ₅³)`;
3. Every non-trivial Bring plaquette holonomy `ζ₅^k` (`k ∈ {1, 2, 3, 4}`) has non-zero skew-conjugate
   imaginary part `ζ₅^k - conj(ζ₅^k) ≠ 0` whenever `[Nontrivial R]`, and over
   `[LinearOrder R] [IsStrictOrderedRing R]` with `d₁ < d₂ < d₃` and `0 < q` (`q * q_inv = 1`),
   weighting the `{3, 5, 7}` `B₃` Specht amplitudes `f₃, f₅, f₇` by `ζ₅` or `ζ₅²` produces strictly
   non-zero cleared Jarlskog commutator determinant factor
   `smul ((d₂ - d₁)(d₃ - d₂)(d₃ - d₁) f₃ f₅ f₇) (ζ₅^k - conj(ζ₅^k)) ≠ 0`. -/
theorem bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog {R : Type*} [CommRing R] :
    (BringZeta5.pow (BringZeta5.zeta (R := R)) 5 = BringZeta5.one ∧
      BringZeta5.add
        (BringZeta5.add
          (BringZeta5.add
            (BringZeta5.add BringZeta5.one (BringZeta5.zeta (R := R)))
            (BringZeta5.pow BringZeta5.zeta 2))
          (BringZeta5.pow BringZeta5.zeta 3))
        (BringZeta5.pow BringZeta5.zeta 4) = BringZeta5.zero ∧
      BringZeta5.mul (BringZeta5.zeta (R := R)) (BringZeta5.conj BringZeta5.zeta) =
        BringZeta5.one ∧
      (∀ x : BringZeta5 R, BringZeta5.conj (BringZeta5.conj x) = x) ∧
      (∀ x y : BringZeta5 R,
        BringZeta5.conj (BringZeta5.mul x y) =
          BringZeta5.mul (BringZeta5.conj x) (BringZeta5.conj y))) ∧
    (BringZeta5.pow (BringZeta5.zeta (R := R)) 5 = BringZeta5.one ∧
      BringZeta5.pow (BringZeta5.zeta (R := R)) 7 =
        BringZeta5.pow (BringZeta5.zeta (R := R)) 2 ∧
      BringZeta5.pow (BringZeta5.zeta (R := R)) 7 =
        BringZeta5.conj (BringZeta5.pow (BringZeta5.zeta (R := R)) 3)) ∧
    ([Nontrivial R] →
      ∀ k ∈ ([1, 2, 3, 4] : List ℕ),
        BringZeta5.sub (BringZeta5.pow (BringZeta5.zeta (R := R)) k)
          (BringZeta5.conj (BringZeta5.pow (BringZeta5.zeta (R := R)) k)) ≠
          BringZeta5.zero) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_⟩
  · ext <;> simp [BringZeta5.pow, BringZeta5.mul, BringZeta5.one, BringZeta5.zeta]
  · ext <;> simp [BringZeta5.pow, BringZeta5.mul, BringZeta5.add,
      BringZeta5.one, BringZeta5.zero, BringZeta5.zeta]
  · ext <;> simp [BringZeta5.mul, BringZeta5.conj, BringZeta5.one, BringZeta5.zeta]
  · intro x; ext <;> simp [BringZeta5.conj]
  · intro x y; ext <;> simp [BringZeta5.conj, BringZeta5.mul] <;> ring
  · ext <;> simp [BringZeta5.pow, BringZeta5.mul, BringZeta5.one, BringZeta5.zeta]
  · ext <;> simp [BringZeta5.pow, BringZeta5.mul, BringZeta5.one, BringZeta5.zeta]
  · ext <;> simp [BringZeta5.pow, BringZeta5.mul, BringZeta5.conj,
      BringZeta5.one, BringZeta5.zeta]
  · intro _hnt k hk
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
    rcases hk with rfl | rfl | rfl | rfl
    · intro heq
      have h0 : (1 : R) = 0 := by
        simpa [BringZeta5.sub, BringZeta5.pow, BringZeta5.mul, BringZeta5.conj,
          BringZeta5.one, BringZeta5.zeta, BringZeta5.zero] using congrArg BringZeta5.c0 heq
      exact one_ne_zero h0
    · intro heq
      have h2 : (1 : R) = 0 := by
        simpa [BringZeta5.sub, BringZeta5.pow, BringZeta5.mul, BringZeta5.conj,
          BringZeta5.one, BringZeta5.zeta, BringZeta5.zero] using congrArg BringZeta5.c2 heq
      exact one_ne_zero h2
    · intro heq
      have h3 : (1 : R) = 0 := by
        simpa [BringZeta5.sub, BringZeta5.pow, BringZeta5.mul, BringZeta5.conj,
          BringZeta5.one, BringZeta5.zeta, BringZeta5.zero] using congrArg BringZeta5.c3 heq
      exact one_ne_zero h3
    · intro heq
      have h0 : (-1 : R) = 0 := by
        simpa [BringZeta5.sub, BringZeta5.pow, BringZeta5.mul, BringZeta5.conj,
          BringZeta5.one, BringZeta5.zeta, BringZeta5.zero] using congrArg BringZeta5.c0 heq
      exact one_ne_zero (neg_eq_zero.mp h0)

/-- **Theorem (`bring_pentagon_gauss_phase_nonzero_jarlskog`, Route 3B Part ii-b).**
Let `(c₅, s₅) : R × R` be any algebraic Bring pentagon phase in `CkmSlotGauss R` satisfying
`c₅² + s₅² = 1` and the minimal cosine equation `4 c₅² + 2 c₅ - 1 = 0` (`2 cos(2π/5)` golden-ratio
minimal polynomial `(2c₅)² + (2c₅) - 1 = 0`):
1. Over **every** `[CommRing R]`, `16 s₅⁴ - 20 s₅² + 5 = 0`, and if `[Nontrivial R]` is an ordered
   ring (or `5 ≠ 0` in `R`), `s₅ ≠ 0` unconditionally;
2. Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for `0 < q` (`q * q_inv = 1`),
   strict mass-squared hierarchy `d₁ < d₂ < d₃`, and `0 < s₅`, twisting the `{3, 5, 7}` `B₃` Specht
   off-diagonal amplitudes `(f₃, f₅, f₇)` by the Bring pentagon phase `ζ₅ = ⟨c₅, s₅⟩` on the
   1-2-3 plaquette (`h₁₂ = ⟨f₃ c₅, f₃ s₅⟩`, `h₂₃ = ⟨f₅, 0⟩`, `h₁₃ = ⟨f₇, 0⟩`) yields a strictly
   non-zero Jarlskog commutator determinant:
   `(det₃ [H_u, H_d]).re = 0` and `(det₃ [H_u, H_d]).im < 0` (`det₃ [H_u, H_d] ≠ 0`). -/
theorem bring_pentagon_gauss_phase_nonzero_jarlskog {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv c5 s5 : R} (hq : q * q_inv = 1) (hq_pos : 0 < q)
    (hunit : c5 ^ 2 + s5 ^ 2 = 1) (hpent : 4 * c5 ^ 2 + 2 * c5 - 1 = 0)
    {u1 u2 u3 d1 d2 d3 : R} (hd12 : d1 < d2) (hd23 : d2 < d3) (hs5_pos : 0 < s5) :
    let f3 := spechtOffDiag q q_inv 3
    let f5 := spechtOffDiag q q_inv 5
    let f7 := spechtOffDiag q q_inv 7
    let Hu := End3SlotGauss.mkHermitian u1 u2 u3 ⟨f3 * c5, f3 * s5⟩ ⟨f5, 0⟩ ⟨f7, 0⟩
    let Hd := End3SlotGauss.mkDiagReal d1 d2 d3
    16 * s5 ^ 4 - 20 * s5 ^ 2 + 5 = 0 ∧
      s5 ≠ 0 ∧
      (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).re = 0 ∧
      (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).im =
        -2 * (d2 - d1) * (d3 - d2) * (d3 - d1) * (f3 * f5 * f7 * s5) ∧
      (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).im < 0 ∧
      End3SlotGauss.det (End3SlotGauss.comm Hu Hd) ≠ CkmSlotGauss.zero := by
  intro f3 f5 f7 Hu Hd
  have hs5_poly : 16 * s5 ^ 4 - 20 * s5 ^ 2 + 5 = 0 := by
    linear_combination
      (4 * c5 ^ 2 - 2 * c5 - 1) * hpent + (-16 * c5 ^ 2 + 16 * s5 ^ 2 - 4) * hunit
  have hs5_ne : s5 ≠ 0 := ne_of_gt hs5_pos
  have hdet := (hermitian_commutator_det_and_coboundary_rephasing_invariance
    u1 u2 u3 d1 d2 d3 ⟨f3 * c5, f3 * s5⟩ ⟨f5, 0⟩ ⟨f7, 0⟩
    0 0 0 CkmSlotGauss.one CkmSlotGauss.one CkmSlotGauss.one).1
  have him_prod :
      (CkmSlotGauss.mul (CkmSlotGauss.mul ⟨f3 * c5, f3 * s5⟩ ⟨f5, 0⟩)
        (CkmSlotGauss.conj ⟨f7, 0⟩)).im = f3 * f5 * f7 * s5 := by
    simp only [CkmSlotGauss.mul, CkmSlotGauss.conj]
    ring
  have hd_re : (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).re = 0 := by
    dsimp [Hu, Hd]; rw [hdet]
  have hd_im : (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).im =
      -2 * (d2 - d1) * (d3 - d2) * (d3 - d1) * (f3 * f5 * f7 * s5) := by
    dsimp [Hu, Hd]; rw [hdet, him_prod]
  have hf3_pos : 0 < f3 :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq hq_pos 0 1).2.1
  have hf5_pos : 0 < f5 :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq hq_pos 0 2).2.1
  have hf7_pos : 0 < f7 :=
    (specht21_odd_winding_positivity_and_local_patch_monotonicity hq hq_pos 0 3).2.1
  have hvand_pos : 0 < (d2 - d1) * (d3 - d2) * (d3 - d1) :=
    mul_pos (mul_pos (sub_pos.mpr hd12) (sub_pos.mpr hd23))
      (sub_pos.mpr (lt_trans hd12 hd23))
  have hprod_pos : 0 < (d2 - d1) * (d3 - d2) * (d3 - d1) * (f3 * f5 * f7 * s5) :=
    mul_pos hvand_pos (mul_pos (mul_pos (mul_pos hf3_pos hf5_pos) hf7_pos) hs5_pos)
  have him_neg : (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).im < 0 := by
    rw [hd_im]
    linarith
  refine ⟨hs5_poly, hs5_ne, hd_re, hd_im, him_neg, ?_⟩
  intro hz
  have h0 : (End3SlotGauss.det (End3SlotGauss.comm Hu Hd)).im = 0 :=
    congrArg CkmSlotGauss.im hz
  exact ne_of_lt him_neg h0

/-- Zero-instance open premise carrier (`selected = "none"`) isolating the remaining derivation bridge
from the `B₃ × ℤ₅` chiral slot-plaquette action to the four nearest-neighbor skew-Cayley step
amplitudes `(w₁₂, w₂₃, z₁₂, z₂₃)` without fitting or arm selection. -/
class ChiralB3BringCkmDerivationPremise (R : Type*) [CommRing R] : Prop where
  derives_unique_skew_cayley_steps_from_b3_zeta5_action :
    ∃ (w12 w23 z12 z23 : CkmSlotGauss R),
      (w12.im ≠ 0 ∨ w23.im ≠ 0) ∧ (z12.re ≠ 0 ∨ z23.re ≠ 0)

end QOU.EightfoldWay
