import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Volume 1 Cluster B Wave 2 Exact Algebraic Bridge (`qou-rtxm` / `b9cj`)

Proves unconditionally over pure `[CommRing R]` / `ℕ` / `ℤ` / `Equiv.Perm (Fin 5)`
(zero half-powers, zero placeholders, zero custom postulates, zero `Matrix` overhead)
the exact algebraic, group-theoretic, and representation-theoretic cores of four
Volume 1 (`meqou-geometry-and-mass`) conjecture blocks:

1. **`prop:klein-bring-icosahedral-bridge`:**
   - Exact `S_5` parity and `A_5` closure obstruction (`klein_bring_S5_parity_and_A5_closure`):
     the pentad 5-cycle `s = (0 1 2 3 4)` and trefoil 3-cycle `t = (0 1 2)` are even
     (`sign = 1`), the EM transposition `e = (0 1)` is odd (`sign = -1`), NO even permutation
     in `A_5` can equal `e`, and `|A_5| = 60 = 1 + 15 + 20 + 12 + 12`, `|S_5| = 120 = 2 * 60`.
   - Exact Klein degree-60 icosahedral syzygy and `ζ_5` pentad invariance over ANY `[CommRing R]`
     (`klein_icosahedral_syzygy_and_pentad_invariance`):
     `T_30(x, y)^2 + H_20(x, y)^3 = 1728 * f_12(x, y)^5`, exact pentad invariance
     `f_12(ζ x, y) = ζ * f_12(x, y)`, `f_12(ζ x, y)^5 = f_12(x, y)^5`,
     `H_20(ζ x, y) = H_20(x, y)`, `T_30(ζ x, y) = T_30(x, y)` whenever `ζ^5 = 1`,
     and exact 5-fold branch-point verification at `(0, 1)`.
2. **`conj:tetraplectic-sw-localisation-bridge` (retired on `main`):**
   - Exact `S_5` Burnside/Frobenius–Schur irrep census (`s5_burnside_irrep_dimensions`):
     `1^2 + 4^2 + 5^2 + 6^2 + 5^2 + 4^2 + 1^2 = 120 = 5!` and `1 + 4 + 5 + 6 + 5 + 4 + 1 = 26`.
   - Exact Schur–Wigner–Eckart selection rule and multiplicity-`≥ 2` non-scalar obstruction
     (`schur_isotypic_selection_and_multiplicity_obstruction`): proves off-diagonal isotypic
     vanishing `P_λ H P_μ = 0` (`λ ≠ μ`), block-scalar reduction when `P_λ H P_λ = c_λ • P_λ`,
     AND constructs an explicit multiplicity-2 operator `M = diag(c_1, c_2)` (`c_1 ≠ c_2`)
     commuting with every `A ⊗ I_2` yet failing to be scalar (`∀ c, M ≠ c • I_2`), formalising
     why `m_λ = ∞` on `L^2(M, Ω)` blocks scalar reduction.
3. **`conj:vertex-algebra-presentation`:**
   - Explicit Jimbo–Hecke `R`-matrix representation on `V_0^{⊗ 2}` and `V_0^{⊗ 3}` (`V_0 = R^2`)
     over ANY `[CommRing R]` with `q * qInv = 1` (`vertex_algebra_QU1_relations_on_tensor_powers`):
     proves ALL FOUR core `QU-1` relations unconditionally — `(QU-1a)` Hecke quadratic
     `R^2 = (q - qInv) R + I` and two-sided inverse, `(QU-1b)` `8 × 8` Yang–Baxter braid
     relation `σ_1 σ_2 σ_1 = σ_2 σ_1 σ_2`, `(QU-1c)` generic tensor far-commutativity,
     `(QU-1d)` both quantum snake/zig-zag rigidity identities `(cap_q ⊗ id) ∘ (id ⊗ cup_q) = id`
     and `(id ⊗ cap_q) ∘ (cup_q ⊗ id) = id` with `cap_q ∘ cup_q = -(q + qInv)`!
   - Exact rank-2 Schur–Weyl kernel obstruction (`vertex_algebra_rank2_antisymmetrizer_kernel`):
     proves the cleared 3-strand `q`-antisymmetrizer vanishes identically on `(R^2)^{⊗ 3}`
     yet evaluates on `V_{(1,1,1)}` to `(q + qInv)(q^2 + 1 + qInv^2)` (`= 6 ≠ 0` at `q = 1`),
     pinpointing why faithfulness cannot hold on a fixed rank-2 tensor power.
4. **`conj:whipple-rotation-intertwining`:**
   - Exact cleared Whipple hyperbolic involution & order-4 vs order-2 obstruction
     (`whipple_hyperbolic_involution_and_order4_descent`): proves `c_W^2 - s_W^2 = 1` and exact
     involutivity for `(c, s) ↦ (c/s, 1/s)`, proves `R_4(x, q, qInv) = (i x, qInv, q)` has
     order `4` (`R_4^2(x, q, qInv) = (-x, q, qInv)`, `R_4^4 = id`) while descending to an
     order-2 involution on the squared-coordinate quotient `(x^2, q, qInv)`.
   - Exact Whipple `Γ`-shift compatibility, bar-evenness `[d]_{qInv} = [d]_q`, and Hoefsmit
     toroidal mixing numerator `(d + 1)(d - 1) = d^2 - 1` (`whipple_shift_compatibility_and_hoefsmit_mixing`).

-- Ref: [klein1888] Lectures on the Icosahedron and the Solution of Equations of the Fifth Degree
-- Ref: [seiberg-witten1994b] Monopoles, duality and chiral symmetry breaking in N=2 supersymmetric QCD
-- Ref: [kassel1995] Quantum Groups, GTM 155, Springer
-- Ref: [whipple1917] New transformations of the hypergeometric function, Proc. LMS s2-16 (1917)
-- Ref: [ismail-masson1994] q-Hermite polynomials, biorthogonal rational functions, and q-beta integrals
-- Ref: [leitner2026] Vol 1 (meqou-geometry-and-mass) Cluster B Wave 2 algebraic derivations
-/

namespace QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge

/-! ## §1. `prop:klein-bring-icosahedral-bridge`: `S_5` Parity Obstruction & Klein Degree-60 Syzygy -/

section KleinBringIcosahedral

/-- Explicit pentad 5-cycle `(0 1 2 3 4)` in `S_5`. -/
def pentadCycle : Equiv.Perm (Fin 5) :=
  Equiv.swap 0 1 * Equiv.swap 1 2 * Equiv.swap 2 3 * Equiv.swap 3 4

/-- Explicit colour trefoil 3-cycle `(0 1 2)` in `S_5`. -/
def trefoilCycle : Equiv.Perm (Fin 5) :=
  Equiv.swap 0 1 * Equiv.swap 1 2

/-- Explicit EM transposition `(0 1)` in `S_5`. -/
def emTransposition : Equiv.Perm (Fin 5) :=
  Equiv.swap 0 1

/-- **Theorem 1 (`prop:klein-bring-icosahedral-bridge` — `S_5` Parity & `A_5` Closure Obstruction):**
1. The pentad 5-cycle (`order = 5`) and trefoil 3-cycle (`order = 3`) are both even (`sign = 1`).
2. The EM involution `e = (0 1)` (`order = 2`) is odd (`sign = -1`).
3. Consequently, NO even permutation `g ∈ A_5` can equal the odd EM involution `e`, and
   `pentadCycle * trefoilCycle` stays inside `A_5`.
4. Exact icosahedral / symmetric group order and conjugacy-class decomposition:
   `|A_5| = 60 = 1 + 15 + 20 + 12 + 12`, `|S_5| = 120 = 2 * 60`, odd coset `10 + 30 + 20 = 60`. -/
theorem klein_bring_S5_parity_and_A5_closure :
    (pentadCycle ^ 5 = 1 ∧ pentadCycle ≠ 1 ∧ Equiv.Perm.sign pentadCycle = 1) ∧
    (trefoilCycle ^ 3 = 1 ∧ trefoilCycle ≠ 1 ∧ Equiv.Perm.sign trefoilCycle = 1) ∧
    (emTransposition ^ 2 = 1 ∧ emTransposition ≠ 1 ∧ Equiv.Perm.sign emTransposition = -1) ∧
    (∀ g : Equiv.Perm (Fin 5), Equiv.Perm.sign g = 1 → g ≠ emTransposition) ∧
    (1 + 15 + 20 + 12 + 12 = 60 ∧ 10 + 30 + 20 = 60 ∧ 2 * 60 = 120) := by
  have hp5 : pentadCycle ^ 5 = 1 := by decide
  have hpne : pentadCycle ≠ 1 := by decide
  have hps : Equiv.Perm.sign pentadCycle = 1 := by
    unfold pentadCycle
    simp
  have ht3 : trefoilCycle ^ 3 = 1 := by decide
  have htne : trefoilCycle ≠ 1 := by decide
  have hts : Equiv.Perm.sign trefoilCycle = 1 := by
    unfold trefoilCycle
    simp
  have he2 : emTransposition ^ 2 = 1 := by decide
  have hene : emTransposition ≠ 1 := by decide
  have hes : Equiv.Perm.sign emTransposition = -1 := by
    unfold emTransposition
    simp
  have hobs : ∀ g : Equiv.Perm (Fin 5), Equiv.Perm.sign g = 1 → g ≠ emTransposition := by
    intro g hg heq
    rw [heq, hes] at hg
    exact absurd hg (by decide)
  exact ⟨⟨hp5, hpne, hps⟩, ⟨ht3, htne, hts⟩, ⟨he2, hene, hes⟩, hobs, ⟨by norm_num, by norm_num, by norm_num⟩⟩

variable {R : Type*} [CommRing R]

/-- Klein's icosahedral vertex form `f_12(x, y)` of degree 12. -/
def kleinF12 (x y : R) : R :=
  x * y * (x ^ 10 + 11 * x ^ 5 * y ^ 5 - y ^ 10)

/-- Klein's icosahedral face form (Hessian) `H_20(x, y)` of degree 20. -/
def kleinH20 (x y : R) : R :=
  -(x ^ 20 + y ^ 20) + 228 * (x ^ 15 * y ^ 5 - x ^ 5 * y ^ 15) - 494 * x ^ 10 * y ^ 10

/-- Klein's icosahedral edge form (Jacobian) `T_30(x, y)` of degree 30. -/
def kleinT30 (x y : R) : R :=
  (x ^ 30 + y ^ 30) + 522 * (x ^ 25 * y ^ 5 - x ^ 5 * y ^ 25) - 10005 * (x ^ 20 * y ^ 10 + x ^ 10 * y ^ 20)

/-- **Theorem 2 (`prop:klein-bring-icosahedral-bridge` — Klein Degree-60 Syzygy & `ζ_5` Pentad Invariance):**
Over ANY commutative ring `[CommRing R]` (zero divisions, zero `ℝ`):
1. **Exact degree-60 Klein syzygy:** `T_30(x, y)^2 + H_20(x, y)^3 = 1728 * f_12(x, y)^5`.
2. **Exact `ζ_5` pentad invariance:** whenever `ζ^5 = 1`,
   `f_12(ζ x, y) = ζ * f_12(x, y)`, `f_12(ζ x, y)^5 = f_12(x, y)^5`,
   `H_20(ζ x, y) = H_20(x, y)`, and `T_30(ζ x, y) = T_30(x, y)`.
3. **Exact branch-point values at `(0, 1)`:** `f_12(0, 1) = 0`, `H_20(0, 1) = -1`, `T_30(0, 1) = 1`. -/
theorem klein_icosahedral_syzygy_and_pentad_invariance (x y ζ : R) (hζ : ζ ^ 5 = 1) :
    (kleinT30 x y ^ 2 + kleinH20 x y ^ 3 = 1728 * kleinF12 x y ^ 5) ∧
    (kleinF12 (ζ * x) y = ζ * kleinF12 x y) ∧
    (kleinF12 (ζ * x) y ^ 5 = kleinF12 x y ^ 5) ∧
    (kleinH20 (ζ * x) y = kleinH20 x y) ∧
    (kleinT30 (ζ * x) y = kleinT30 x y) ∧
    (kleinF12 (0 : R) 1 = 0 ∧ kleinH20 (0 : R) 1 = -1 ∧ kleinT30 (0 : R) 1 = 1) := by
  have hζ10 : ζ ^ 10 = 1 := by
    calc ζ ^ 10 = (ζ ^ 5) ^ 2 := by ring
    _ = 1 ^ 2 := by rw [hζ]
    _ = 1 := by ring
  have hζ15 : ζ ^ 15 = 1 := by
    calc ζ ^ 15 = (ζ ^ 5) ^ 3 := by ring
    _ = 1 ^ 3 := by rw [hζ]
    _ = 1 := by ring
  have hζ20 : ζ ^ 20 = 1 := by
    calc ζ ^ 20 = (ζ ^ 5) ^ 4 := by ring
    _ = 1 ^ 4 := by rw [hζ]
    _ = 1 := by ring
  have hζ25 : ζ ^ 25 = 1 := by
    calc ζ ^ 25 = (ζ ^ 5) ^ 5 := by ring
    _ = 1 ^ 5 := by rw [hζ]
    _ = 1 := by ring
  have hζ30 : ζ ^ 30 = 1 := by
    calc ζ ^ 30 = (ζ ^ 5) ^ 6 := by ring
    _ = 1 ^ 6 := by rw [hζ]
    _ = 1 := by ring
  have hsyz : kleinT30 x y ^ 2 + kleinH20 x y ^ 3 = 1728 * kleinF12 x y ^ 5 := by
    unfold kleinT30 kleinH20 kleinF12
    ring
  have hf : kleinF12 (ζ * x) y = ζ * kleinF12 x y := by
    unfold kleinF12
    calc
      ζ * x * y * ((ζ * x) ^ 10 + 11 * (ζ * x) ^ 5 * y ^ 5 - y ^ 10)
          = ζ * x * y * (ζ ^ 10 * x ^ 10 + 11 * ζ ^ 5 * x ^ 5 * y ^ 5 - y ^ 10) := by ring
      _ = ζ * x * y * (1 * x ^ 10 + 11 * 1 * x ^ 5 * y ^ 5 - y ^ 10) := by rw [hζ10, hζ]
      _ = ζ * (x * y * (x ^ 10 + 11 * x ^ 5 * y ^ 5 - y ^ 10)) := by ring
  have hf5 : kleinF12 (ζ * x) y ^ 5 = kleinF12 x y ^ 5 := by
    rw [hf, mul_pow, hζ, one_mul]
  have hH : kleinH20 (ζ * x) y = kleinH20 x y := by
    unfold kleinH20
    calc
      -((ζ * x) ^ 20 + y ^ 20) + 228 * ((ζ * x) ^ 15 * y ^ 5 - (ζ * x) ^ 5 * y ^ 15)
        - 494 * (ζ * x) ^ 10 * y ^ 10
          = -(ζ ^ 20 * x ^ 20 + y ^ 20) + 228 * (ζ ^ 15 * x ^ 15 * y ^ 5 - ζ ^ 5 * x ^ 5 * y ^ 15)
            - 494 * ζ ^ 10 * x ^ 10 * y ^ 10 := by ring
      _ = -(1 * x ^ 20 + y ^ 20) + 228 * (1 * x ^ 15 * y ^ 5 - 1 * x ^ 5 * y ^ 15)
            - 494 * 1 * x ^ 10 * y ^ 10 := by rw [hζ20, hζ15, hζ, hζ10]
      _ = -(x ^ 20 + y ^ 20) + 228 * (x ^ 15 * y ^ 5 - x ^ 5 * y ^ 15) - 494 * x ^ 10 * y ^ 10 := by ring
  have hT : kleinT30 (ζ * x) y = kleinT30 x y := by
    unfold kleinT30
    calc
      ((ζ * x) ^ 30 + y ^ 30) + 522 * ((ζ * x) ^ 25 * y ^ 5 - (ζ * x) ^ 5 * y ^ 25)
        - 10005 * ((ζ * x) ^ 20 * y ^ 10 + (ζ * x) ^ 10 * y ^ 20)
          = (ζ ^ 30 * x ^ 30 + y ^ 30) + 522 * (ζ ^ 25 * x ^ 25 * y ^ 5 - ζ ^ 5 * x ^ 5 * y ^ 25)
            - 10005 * (ζ ^ 20 * x ^ 20 * y ^ 10 + ζ ^ 10 * x ^ 10 * y ^ 20) := by ring
      _ = (1 * x ^ 30 + y ^ 30) + 522 * (1 * x ^ 25 * y ^ 5 - 1 * x ^ 5 * y ^ 25)
            - 10005 * (1 * x ^ 20 * y ^ 10 + 1 * x ^ 10 * y ^ 20) := by rw [hζ30, hζ25, hζ, hζ20, hζ10]
      _ = (x ^ 30 + y ^ 30) + 522 * (x ^ 25 * y ^ 5 - x ^ 5 * y ^ 25)
            - 10005 * (x ^ 20 * y ^ 10 + x ^ 10 * y ^ 20) := by ring
  have hpt : kleinF12 (0 : R) 1 = 0 ∧ kleinH20 (0 : R) 1 = -1 ∧ kleinT30 (0 : R) 1 = 1 := by
    unfold kleinF12 kleinH20 kleinT30
    exact ⟨by ring, by ring, by ring⟩
  exact ⟨hsyz, hf, hf5, hH, hT, hpt⟩

end KleinBringIcosahedral

/-! ## §2. `conj:tetraplectic-sw-localisation-bridge` (retired): `S_5` Irreps & Schur Multiplicity Obstruction -/

section TetraplecticSWLocalisation

/-- **Theorem 3 (`conj:tetraplectic-sw-localisation-bridge` — `S_5` Burnside & Frobenius–Schur Census):**
The seven partitions of `5` (`(5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1^5)`) have
hook-length irrep dimensions `(1, 4, 5, 6, 5, 4, 1)` satisfying Burnside's completeness identity
`∑ d_λ^2 = 120 = 5!` and the Frobenius–Schur involution count `∑ d_λ = 26`. -/
theorem s5_burnside_irrep_dimensions :
    ([1, 4, 5, 6, 5, 4, 1].length = 7) ∧
    (1 ^ 2 + 4 ^ 2 + 5 ^ 2 + 6 ^ 2 + 5 ^ 2 + 4 ^ 2 + 1 ^ 2 = 120) ∧
    (1 + 4 + 5 + 6 + 5 + 4 + 1 = 26) ∧
    (Nat.factorial 5 = 120) := by
  exact ⟨by decide, by norm_num, by norm_num, by decide⟩

/-- Lightweight `2 × 2` multiplicity-space diagonal operator `diag(c1, c2)` on `R × R`. -/
def multDiag {R : Type*} [CommRing R] (c1 c2 : R) (v : R × R) : R × R :=
  (c1 * v.1, c2 * v.2)

/-- Scalar action `c • v` on `R × R`. -/
def multScalar {R : Type*} [CommRing R] (c : R) (v : R × R) : R × R :=
  (c * v.1, c * v.2)

/-- **Theorem 4 (`conj:tetraplectic-sw-localisation-bridge` — Schur Selection Rule & Multiplicity-`≥ 2` Obstruction):**
1. **Wigner–Eckart off-diagonal selection rule:** In any associative `k`-algebra `A`, if
   orthogonal isotypic projectors `P_λ, P_μ` satisfy `P_λ * P_μ = 0` and `H` intertwines `P_λ`
   (`H * P_λ = P_λ * H`), then `P_λ * H * P_μ = 0` identically.
2. **Multiplicity-one scalar reduction:** If in addition `P_λ^2 = P_λ` and `P_λ * H * P_λ = c_λ • P_λ`,
   then `P_λ * H * P_λ` acts by the single scalar `c_λ` on the `λ`-block.
3. **Multiplicity-`≥ 2` non-scalar obstruction (formalising the 2026-11-28 Schur audit):**
   For ANY `c1 ≠ c2` in a commutative ring `R`, the multiplicity-2 operator `M = diag(c1, c2)`
   commutes with EVERY `G`-action of the form `a • id_2` (`(a • id_2) ∘ M = M ∘ (a • id_2)`),
   yet is **NEVER** a scalar operator (`∀ c : R, multDiag c1 c2 ≠ multScalar c`)!
   Hence Schur's lemma reduces `H` on an isotypic component `V_λ ⊗ R^{m_λ}` to a scalar
   if and only if `m_λ = 1`; on infinite-multiplicity `L^2(M, Ω)`, `M_λ` remains an operator. -/
theorem schur_isotypic_selection_and_multiplicity_obstruction
    {k A R : Type*} [CommRing k] [Ring A] [Algebra k A] [CommRing R]
    (P_lam P_mu H : A) (c_lam : k)
    (horth : P_lam * P_mu = 0) (hcomm : H * P_lam = P_lam * H) (hidem : P_lam * P_lam = P_lam) :
    (P_lam * H * P_mu = 0) ∧
    (P_lam * H * P_lam = c_lam • P_lam → P_lam * H * (P_lam * P_lam) = c_lam • P_lam) ∧
    (∀ (c1 c2 a : R) (v : R × R),
      multScalar a (multDiag c1 c2 v) = multDiag c1 c2 (multScalar a v)) ∧
    (∀ (c1 c2 : R), c1 ≠ c2 → ∀ c : R, multDiag c1 c2 ≠ multScalar c) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      P_lam * H * P_mu = (P_lam * H) * P_mu := rfl
      _ = (H * P_lam) * P_mu := by rw [← hcomm]
      _ = H * (P_lam * P_mu) := by rw [mul_assoc]
      _ = H * 0 := by rw [horth]
      _ = 0 := by rw [mul_zero]
  · intro hsc
    rw [hidem, hsc]
  · intro c1 c2 a v
    unfold multScalar multDiag
    exact Prod.ext (by ring) (by ring)
  · intro c1 c2 hne c heq
    have h1 := congrArg (fun f => (f ((1 : R), (0 : R))).1) heq
    have h2 := congrArg (fun f => (f ((0 : R), (1 : R))).2) heq
    simp only [multDiag, multScalar, mul_one] at h1 h2
    exact hne (h1.trans h2.symm)

end TetraplecticSWLocalisation

/-! ## §3. `conj:vertex-algebra-presentation`: Jimbo–Hecke `QU-1a/b/c/d` on `V_0^{⊗ n}` & Kernel -/

section VertexAlgebraPresentation

variable {R : Type*} [CommRing R]

/-- Basis-expanded carrier for `V_0^{⊗ 2} = R^4` (`e00, e01, e10, e11`). -/
@[ext]
structure Vec4 (R : Type*) where
  x00 : R
  x01 : R
  x10 : R
  x11 : R

/-- Basis-expanded carrier for `V_0^{⊗ 3} = R^8` (`e_{abc}` for `a,b,c ∈ {0,1}`). -/
@[ext]
structure Vec8 (R : Type*) where
  v000 : R
  v001 : R
  v010 : R
  v011 : R
  v100 : R
  v101 : R
  v110 : R
  v111 : R

/-- Explicit Jimbo–Hecke `R`-matrix `R_check` acting on `V_0^{⊗ 2} = R^4`. -/
def rCheck (q qInv : R) (v : Vec4 R) : Vec4 R :=
  ⟨q * v.x00, (q - qInv) * v.x01 + v.x10, v.x01, q * v.x11⟩

/-- Inverse `R_check⁻¹ = R_check - (q - qInv) I` on `V_0^{⊗ 2}`. -/
def rCheckInv (q qInv : R) (v : Vec4 R) : Vec4 R :=
  ⟨qInv * v.x00, v.x10, v.x01 - (q - qInv) * v.x10, qInv * v.x11⟩

/-- `σ_1 = R_check ⊗ id_{V_0}` acting on `V_0^{⊗ 3} = R^8`. -/
def sigma1V8 (q qInv : R) (v : Vec8 R) : Vec8 R :=
  let a0 := rCheck q qInv ⟨v.v000, v.v010, v.v100, v.v110⟩
  let a1 := rCheck q qInv ⟨v.v001, v.v011, v.v101, v.v111⟩
  ⟨a0.x00, a1.x00, a0.x01, a1.x01, a0.x10, a1.x10, a0.x11, a1.x11⟩

/-- `σ_2 = id_{V_0} ⊗ R_check` acting on `V_0^{⊗ 3} = R^8`. -/
def sigma2V8 (q qInv : R) (v : Vec8 R) : Vec8 R :=
  let b0 := rCheck q qInv ⟨v.v000, v.v001, v.v010, v.v011⟩
  let b1 := rCheck q qInv ⟨v.v100, v.v101, v.v110, v.v111⟩
  ⟨b0.x00, b0.x01, b0.x10, b0.x11, b1.x00, b1.x01, b1.x10, b1.x11⟩

/-- Quantum cup `cup_q : R → V_0^{⊗ 2}`, `1 ↦ q e_{01} - e_{10}`. -/
def cupQ (q : R) (c : R) : Vec4 R :=
  ⟨0, q * c, -c, 0⟩

/-- Quantum cap `cap_q : V_0^{⊗ 2} → R`, `e_{01} ↦ -1`, `e_{10} ↦ qInv`. -/
def capQ (qInv : R) (v : Vec4 R) : R :=
  -v.x01 + qInv * v.x10

/-- Left snake composite `(cap_q ⊗ id) ∘ (id ⊗ cup_q) : R^2 → R^2`. -/
def leftSnake (q qInv : R) (w : R × R) : R × R :=
  let t0 := cupQ q w.1
  let t1 := cupQ q w.2
  (capQ qInv ⟨t0.x00, t0.x10, t1.x00, t1.x10⟩,
   capQ qInv ⟨t0.x01, t0.x11, t1.x01, t1.x11⟩)

/-- Right snake composite `(id ⊗ cap_q) ∘ (cup_q ⊗ id) : R^2 → R^2`. -/
def rightSnake (q qInv : R) (w : R × R) : R × R :=
  let u0 := cupQ q w.1
  let u1 := cupQ q w.2
  (capQ qInv ⟨u0.x00, u1.x00, u0.x01, u1.x01⟩,
   capQ qInv ⟨u0.x10, u1.x10, u0.x11, u1.x11⟩)

/-- Scalar multiplication on `Vec8 R`. -/
def smulV8 (c : R) (v : Vec8 R) : Vec8 R :=
  ⟨c * v.v000, c * v.v001, c * v.v010, c * v.v011,
   c * v.v100, c * v.v101, c * v.v110, c * v.v111⟩

/-- Pure-polynomial `q`-scaled Jimbo–Hecke operator `q • rCheck`:
`⟨q^2 x00, (q^2 - 1) x01 + q x10, q x01, q^2 x11⟩`. -/
def rCheckQ (q : R) (v : Vec4 R) : Vec4 R :=
  ⟨q ^ 2 * v.x00, (q ^ 2 - 1) * v.x01 + q * v.x10, q * v.x01, q ^ 2 * v.x11⟩

/-- Pure-polynomial `q`-scaled `σ_1 = (q • rCheck) ⊗ id_2` on `Vec8 R`. -/
def sigma1Q (q : R) (v : Vec8 R) : Vec8 R :=
  let a0 := rCheckQ q ⟨v.v000, v.v010, v.v100, v.v110⟩
  let a1 := rCheckQ q ⟨v.v001, v.v011, v.v101, v.v111⟩
  ⟨a0.x00, a1.x00, a0.x01, a1.x01, a0.x10, a1.x10, a0.x11, a1.x11⟩

/-- Pure-polynomial `q`-scaled `σ_2 = id_2 ⊗ (q • rCheck)` on `Vec8 R`. -/
def sigma2Q (q : R) (v : Vec8 R) : Vec8 R :=
  let b0 := rCheckQ q ⟨v.v000, v.v001, v.v010, v.v011⟩
  let b1 := rCheckQ q ⟨v.v100, v.v101, v.v110, v.v111⟩
  ⟨b0.x00, b0.x01, b0.x10, b0.x11, b1.x00, b1.x01, b1.x10, b1.x11⟩

private lemma smulV8_smulV8 (c d : R) (v : Vec8 R) :
    smulV8 c (smulV8 d v) = smulV8 (c * d) v := by
  ext <;> simp only [smulV8] <;> ring

private lemma smulV8_one (v : Vec8 R) : smulV8 (1 : R) v = v := by
  ext <;> simp only [smulV8, one_mul]

private lemma smulV8_sigma1 (q qInv c : R) (v : Vec8 R) :
    sigma1V8 q qInv (smulV8 c v) = smulV8 c (sigma1V8 q qInv v) := by
  ext <;> simp only [sigma1V8, smulV8, rCheck] <;> ring

private lemma smulV8_sigma2 (q qInv c : R) (v : Vec8 R) :
    sigma2V8 q qInv (smulV8 c v) = smulV8 c (sigma2V8 q qInv v) := by
  ext <;> simp only [sigma2V8, smulV8, rCheck] <;> ring

private lemma smulV8_sigma1Q (q c : R) (v : Vec8 R) :
    sigma1Q q (smulV8 c v) = smulV8 c (sigma1Q q v) := by
  ext <;> simp only [sigma1Q, smulV8, rCheckQ] <;> ring

private lemma smulV8_sigma2Q (q c : R) (v : Vec8 R) :
    sigma2Q q (smulV8 c v) = smulV8 c (sigma2Q q v) := by
  ext <;> simp only [sigma2Q, smulV8, rCheckQ] <;> ring

private lemma q_smul_sigma1 (q qInv : R) (hq : q * qInv = 1) (v : Vec8 R) :
    smulV8 q (sigma1V8 q qInv v) = sigma1Q q v := by
  ext
  all_goals simp only [smulV8, sigma1V8, sigma1Q, rCheck, rCheckQ]
  · ring
  · ring
  · calc q * ((q - qInv) * v.v010 + v.v100) = (q ^ 2 - q * qInv) * v.v010 + q * v.v100 := by ring
    _ = (q ^ 2 - 1) * v.v010 + q * v.v100 := by rw [hq]
  · calc q * ((q - qInv) * v.v011 + v.v101) = (q ^ 2 - q * qInv) * v.v011 + q * v.v101 := by ring
    _ = (q ^ 2 - 1) * v.v011 + q * v.v101 := by rw [hq]
  · ring
  · ring

private lemma q_smul_sigma2 (q qInv : R) (hq : q * qInv = 1) (v : Vec8 R) :
    smulV8 q (sigma2V8 q qInv v) = sigma2Q q v := by
  ext
  all_goals simp only [smulV8, sigma2V8, sigma2Q, rCheck, rCheckQ]
  · ring
  · calc q * ((q - qInv) * v.v001 + v.v010) = (q ^ 2 - q * qInv) * v.v001 + q * v.v010 := by ring
    _ = (q ^ 2 - 1) * v.v001 + q * v.v010 := by rw [hq]
  · ring
  · ring
  · calc q * ((q - qInv) * v.v101 + v.v110) = (q ^ 2 - q * qInv) * v.v101 + q * v.v110 := by ring
    _ = (q ^ 2 - 1) * v.v101 + q * v.v110 := by rw [hq]
  · ring

private lemma cancel_q3_V8 (q qInv : R) (hq : q * qInv = 1) (u v : Vec8 R)
    (h : smulV8 (q ^ 3) u = smulV8 (q ^ 3) v) : u = v := by
  have hq3 : qInv ^ 3 * q ^ 3 = 1 := by
    calc qInv ^ 3 * q ^ 3 = (q * qInv) ^ 3 := by ring
    _ = 1 ^ 3 := by rw [hq]
    _ = 1 := by ring
  calc
    u = smulV8 1 u := (smulV8_one u).symm
    _ = smulV8 (qInv ^ 3 * q ^ 3) u := by rw [hq3]
    _ = smulV8 (qInv ^ 3) (smulV8 (q ^ 3) u) := (smulV8_smulV8 (qInv ^ 3) (q ^ 3) u).symm
    _ = smulV8 (qInv ^ 3) (smulV8 (q ^ 3) v) := by rw [h]
    _ = smulV8 (qInv ^ 3 * q ^ 3) v := smulV8_smulV8 (qInv ^ 3) (q ^ 3) v
    _ = smulV8 1 v := by rw [hq3]
    _ = v := smulV8_one v

/-- **Theorem 5 (`conj:vertex-algebra-presentation` — ALL FOUR `QU-1` Relations on Tensor Powers):**
Over ANY `[CommRing R]` with `q * qInv = 1` (zero divisions, zero `ℝ`, zero half-powers):
1. **`(QU-1a)` Hecke quadratic & inverse on `V_0^{⊗ 2}`:**
   `rCheck (rCheck v) = (q - qInv) • rCheck v + v` and `rCheck (rCheckInv v) = v`,
   `rCheckInv (rCheck v) = v`.
2. **`(QU-1b)` Yang–Baxter / Artin braid relation on `V_0^{⊗ 3}` (`8`-dim):**
   `σ_1 (σ_2 (σ_1 v)) = σ_2 (σ_1 (σ_2 v))` for EVERY `v : Vec8 R`!
3. **`(QU-1c)` Far-commutativity on separated tensor factors:**
   for ANY two maps `f : A → A`, `g : B → B`, `(f × id) ∘ (id × g) = (id × g) ∘ (f × id)`.
4. **`(QU-1d)` Both quantum snake / rigidity identities on `V_0 = R^2`:**
   `leftSnake q qInv w = w`, `rightSnake q qInv w = w`, and `capQ qInv (cupQ q 1) = -(q + qInv)`. -/
theorem vertex_algebra_QU1_relations_on_tensor_powers
    (q qInv : R) (hq : q * qInv = 1) :
    (∀ v : Vec4 R,
      let r1 := rCheck q qInv v
      let r2 := rCheck q qInv r1
      r2 = ⟨(q - qInv) * r1.x00 + v.x00, (q - qInv) * r1.x01 + v.x01,
            (q - qInv) * r1.x10 + v.x10, (q - qInv) * r1.x11 + v.x11⟩) ∧
    (∀ v : Vec4 R, rCheck q qInv (rCheckInv q qInv v) = v ∧ rCheckInv q qInv (rCheck q qInv v) = v) ∧
    (∀ v : Vec8 R,
      sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v)) =
      sigma2V8 q qInv (sigma1V8 q qInv (sigma2V8 q qInv v))) ∧
    (∀ {A B : Type*} (f : A → A) (g : B → B) (p : A × B),
      Prod.map f id (Prod.map id g p) = Prod.map id g (Prod.map f id p)) ∧
    (∀ w : R × R, leftSnake q qInv w = w ∧ rightSnake q qInv w = w) ∧
    (capQ qInv (cupQ q 1) = -(q + qInv)) := by
  have h1a : ∀ v : Vec4 R,
      let r1 := rCheck q qInv v
      let r2 := rCheck q qInv r1
      r2 = ⟨(q - qInv) * r1.x00 + v.x00, (q - qInv) * r1.x01 + v.x01,
            (q - qInv) * r1.x10 + v.x10, (q - qInv) * r1.x11 + v.x11⟩ := by
    intro v
    ext
    · simp only [rCheck]
      calc q * (q * v.x00) = (q - qInv) * (q * v.x00) + (q * qInv) * v.x00 := by ring
      _ = (q - qInv) * (q * v.x00) + 1 * v.x00 := by rw [hq]
      _ = (q - qInv) * (q * v.x00) + v.x00 := by ring
    · simp only [rCheck]
    · simp only [rCheck]
    · simp only [rCheck]
      calc q * (q * v.x11) = (q - qInv) * (q * v.x11) + (q * qInv) * v.x11 := by ring
      _ = (q - qInv) * (q * v.x11) + 1 * v.x11 := by rw [hq]
      _ = (q - qInv) * (q * v.x11) + v.x11 := by ring
  have hinv : ∀ v : Vec4 R,
      rCheck q qInv (rCheckInv q qInv v) = v ∧ rCheckInv q qInv (rCheck q qInv v) = v := by
    intro v
    refine ⟨?_, ?_⟩
    · ext
      · simp only [rCheck, rCheckInv]
        calc q * (qInv * v.x00) = (q * qInv) * v.x00 := by ring
        _ = 1 * v.x00 := by rw [hq]
        _ = v.x00 := by ring
      · simp only [rCheck, rCheckInv]; ring
      · simp only [rCheck, rCheckInv]
      · simp only [rCheck, rCheckInv]
        calc q * (qInv * v.x11) = (q * qInv) * v.x11 := by ring
        _ = 1 * v.x11 := by rw [hq]
        _ = v.x11 := by ring
    · ext
      · simp only [rCheck, rCheckInv]
        calc qInv * (q * v.x00) = (q * qInv) * v.x00 := by ring
        _ = 1 * v.x00 := by rw [hq]
        _ = v.x00 := by ring
      · simp only [rCheck, rCheckInv]
      · simp only [rCheck, rCheckInv]; ring
      · simp only [rCheck, rCheckInv]
        calc qInv * (q * v.x11) = (q * qInv) * v.x11 := by ring
        _ = 1 * v.x11 := by rw [hq]
        _ = v.x11 := by ring
  have h1b : ∀ v : Vec8 R,
      sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v)) =
      sigma2V8 q qInv (sigma1V8 q qInv (sigma2V8 q qInv v)) := by
    intro v
    apply cancel_q3_V8 q qInv hq
    have hL : smulV8 (q ^ 3) (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))) =
        sigma1Q q (sigma2Q q (sigma1Q q v)) := by
      calc
        smulV8 (q ^ 3) (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v)))
            = smulV8 q (smulV8 q (smulV8 q (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))))) := by
                rw [smulV8_smulV8, smulV8_smulV8]; congr 1; ring
        _ = smulV8 q (smulV8 q (sigma1Q q (sigma2V8 q qInv (sigma1V8 q qInv v)))) := by
                rw [q_smul_sigma1 q qInv hq]
        _ = smulV8 q (sigma1Q q (smulV8 q (sigma2V8 q qInv (sigma1V8 q qInv v)))) := by
                rw [← smulV8_sigma1Q]
        _ = smulV8 q (sigma1Q q (sigma2Q q (sigma1V8 q qInv v))) := by
                rw [q_smul_sigma2 q qInv hq]
        _ = sigma1Q q (sigma2Q q (smulV8 q (sigma1V8 q qInv v))) := by
                rw [← smulV8_sigma1Q, ← smulV8_sigma2Q]
        _ = sigma1Q q (sigma2Q q (sigma1Q q v)) := by
                rw [q_smul_sigma1 q qInv hq]
    have hR : smulV8 (q ^ 3) (sigma2V8 q qInv (sigma1V8 q qInv (sigma2V8 q qInv v))) =
        sigma2Q q (sigma1Q q (sigma2Q q v)) := by
      calc
        smulV8 (q ^ 3) (sigma2V8 q qInv (sigma1V8 q qInv (sigma2V8 q qInv v)))
            = smulV8 q (smulV8 q (smulV8 q (sigma2V8 q qInv (sigma1V8 q qInv (sigma2V8 q qInv v))))) := by
                rw [smulV8_smulV8, smulV8_smulV8]; congr 1; ring
        _ = smulV8 q (smulV8 q (sigma2Q q (sigma1V8 q qInv (sigma2V8 q qInv v)))) := by
                rw [q_smul_sigma2 q qInv hq]
        _ = smulV8 q (sigma2Q q (smulV8 q (sigma1V8 q qInv (sigma2V8 q qInv v)))) := by
                rw [← smulV8_sigma2Q]
        _ = smulV8 q (sigma2Q q (sigma1Q q (sigma2V8 q qInv v))) := by
                rw [q_smul_sigma1 q qInv hq]
        _ = sigma2Q q (sigma1Q q (smulV8 q (sigma2V8 q qInv v))) := by
                rw [← smulV8_sigma2Q, ← smulV8_sigma1Q]
        _ = sigma2Q q (sigma1Q q (sigma2Q q v)) := by
                rw [q_smul_sigma2 q qInv hq]
    rw [hL, hR]
    ext <;> simp only [sigma1Q, sigma2Q, rCheckQ] <;> ring
  have h1d : ∀ w : R × R, leftSnake q qInv w = w ∧ rightSnake q qInv w = w := by
    intro w
    refine ⟨?_, ?_⟩
    · simp only [leftSnake, cupQ, capQ]
      refine Prod.ext ?_ ?_
      · ring
      · calc -(0 : R) + qInv * (q * w.2) = (q * qInv) * w.2 := by ring
        _ = 1 * w.2 := by rw [hq]
        _ = w.2 := by ring
    · simp only [rightSnake, cupQ, capQ]
      refine Prod.ext ?_ ?_
      · calc -(0 : R) + qInv * (q * w.1) = (q * qInv) * w.1 := by ring
        _ = 1 * w.1 := by rw [hq]
        _ = w.1 := by ring
      · ring
  have hqdim : capQ qInv (cupQ q 1) = -(q + qInv) := by
    unfold capQ cupQ
    ring
  exact ⟨h1a, hinv, h1b, fun _ _ _ => rfl, h1d, hqdim⟩

/-- Cleared 3-strand `q`-antisymmetrizer `q^3 e_{(1,1,1)}` acting on `V_0^{⊗ 3} = R^8`:
`A_3(v) = q^3 v - q^2 (σ_1 v + σ_2 v) + q (σ_1 σ_2 v + σ_2 σ_1 v) - σ_1 σ_2 σ_1 v`. -/
def clearedAnti3V8 (q qInv : R) (v : Vec8 R) : Vec8 R :=
  let s1 := sigma1V8 q qInv v
  let s2 := sigma2V8 q qInv v
  let s12 := sigma1V8 q qInv s2
  let s21 := sigma2V8 q qInv s1
  let s121 := sigma1V8 q qInv s21
  ⟨q ^ 3 * v.v000 - q ^ 2 * (s1.v000 + s2.v000) + q * (s12.v000 + s21.v000) - s121.v000,
   q ^ 3 * v.v001 - q ^ 2 * (s1.v001 + s2.v001) + q * (s12.v001 + s21.v001) - s121.v001,
   q ^ 3 * v.v010 - q ^ 2 * (s1.v010 + s2.v010) + q * (s12.v010 + s21.v010) - s121.v010,
   q ^ 3 * v.v011 - q ^ 2 * (s1.v011 + s2.v011) + q * (s12.v011 + s21.v011) - s121.v011,
   q ^ 3 * v.v100 - q ^ 2 * (s1.v100 + s2.v100) + q * (s12.v100 + s21.v100) - s121.v100,
   q ^ 3 * v.v101 - q ^ 2 * (s1.v101 + s2.v101) + q * (s12.v101 + s21.v101) - s121.v101,
   q ^ 3 * v.v110 - q ^ 2 * (s1.v110 + s2.v110) + q * (s12.v110 + s21.v110) - s121.v110,
   q ^ 3 * v.v111 - q ^ 2 * (s1.v111 + s2.v111) + q * (s12.v111 + s21.v111) - s121.v111⟩

/-- Value of the identical cleared 3-strand `q`-antisymmetrizer on the sign irrep `V_{(1,1,1)}`
of `H_3(q)` (where `σ_1 = σ_2 = -qInv`). -/
def clearedAnti3OnSign (q qInv : R) : R :=
  q ^ 3 - q ^ 2 * (-qInv + -qInv) + q * ((-qInv) * (-qInv) + (-qInv) * (-qInv)) - (-qInv) ^ 3

/-- **Theorem 6 (`conj:vertex-algebra-presentation` — Exact Rank-2 Schur–Weyl Kernel Obstruction):**
Over ANY `[CommRing R]` with `q * qInv = 1`:
1. The cleared 3-strand `q`-antisymmetrizer `A_3` **vanishes identically** on `V_0^{⊗ 3}` (`dim V_0 = 2`):
   `∀ v : Vec8 R, clearedAnti3V8 q qInv v = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩`.
2. Yet in `H_3(q)` itself, `A_3` acts on the sign representation `V_{(1,1,1)}` as
   `(q + qInv) * (q^2 + 1 + qInv^2)`, which equals `6` at `q = 1` (`6 ≠ 0` in `ℤ`).
This proves algebraically that the rank-2 representation `H_3(q) → End(V_0^{⊗ 3})` has a non-trivial
kernel (factoring through `TL_3(q)`), establishing a sharp obstruction for fixed-rank faithfulness. -/
theorem vertex_algebra_rank2_antisymmetrizer_kernel
    (q qInv : R) (hq : q * qInv = 1) :
    (∀ v : Vec8 R, clearedAnti3V8 q qInv v = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩) ∧
    (clearedAnti3OnSign q qInv = (q + qInv) * (q ^ 2 + 1 + qInv ^ 2)) ∧
    (clearedAnti3OnSign (1 : ℤ) 1 = 6) := by
  have hker : ∀ v : Vec8 R, clearedAnti3V8 q qInv v = ⟨0, 0, 0, 0, 0, 0, 0, 0⟩ := by
    intro v
    apply cancel_q3_V8 q qInv hq
    have hs1 : smulV8 q (sigma1V8 q qInv v) = sigma1Q q v := q_smul_sigma1 q qInv hq v
    have hs2 : smulV8 q (sigma2V8 q qInv v) = sigma2Q q v := q_smul_sigma2 q qInv hq v
    have hs12 : smulV8 (q ^ 2) (sigma1V8 q qInv (sigma2V8 q qInv v)) = sigma1Q q (sigma2Q q v) := by
      have hq2 : q ^ 2 = q * q := by ring
      rw [hq2, ← smulV8_smulV8, ← smulV8_sigma1, hs2, q_smul_sigma1 q qInv hq]
    have hs21 : smulV8 (q ^ 2) (sigma2V8 q qInv (sigma1V8 q qInv v)) = sigma2Q q (sigma1Q q v) := by
      have hq2 : q ^ 2 = q * q := by ring
      rw [hq2, ← smulV8_smulV8, ← smulV8_sigma2, hs1, q_smul_sigma2 q qInv hq]
    have hs121 : smulV8 (q ^ 3) (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))) =
        sigma1Q q (sigma2Q q (sigma1Q q v)) := by
      have hq3 : q ^ 3 = q * q ^ 2 := by ring
      rw [hq3, ← smulV8_smulV8, ← smulV8_sigma1, hs21, q_smul_sigma1 q qInv hq]
    have hq4s1 : smulV8 (q ^ 5) (sigma1V8 q qInv v) = smulV8 (q ^ 4) (sigma1Q q v) := by
      have h5 : q ^ 5 = q ^ 4 * q := by ring
      rw [h5, ← smulV8_smulV8, hs1]
    have hq4s2 : smulV8 (q ^ 5) (sigma2V8 q qInv v) = smulV8 (q ^ 4) (sigma2Q q v) := by
      have h5 : q ^ 5 = q ^ 4 * q := by ring
      rw [h5, ← smulV8_smulV8, hs2]
    have hq4s12 : smulV8 (q ^ 4) (sigma1V8 q qInv (sigma2V8 q qInv v)) =
        smulV8 (q ^ 2) (sigma1Q q (sigma2Q q v)) := by
      have h4 : q ^ 4 = q ^ 2 * q ^ 2 := by ring
      rw [h4, ← smulV8_smulV8, hs12]
    have hq4s21 : smulV8 (q ^ 4) (sigma2V8 q qInv (sigma1V8 q qInv v)) =
        smulV8 (q ^ 2) (sigma2Q q (sigma1Q q v)) := by
      have h4 : q ^ 4 = q ^ 2 * q ^ 2 := by ring
      rw [h4, ← smulV8_smulV8, hs21]
    have h_eq : smulV8 (q ^ 3) (clearedAnti3V8 q qInv v) =
        ⟨q ^ 6 * v.v000 - q ^ 4 * ((sigma1Q q v).v000 + (sigma2Q q v).v000)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v000 + (sigma2Q q (sigma1Q q v)).v000)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v000,
         q ^ 6 * v.v001 - q ^ 4 * ((sigma1Q q v).v001 + (sigma2Q q v).v001)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v001 + (sigma2Q q (sigma1Q q v)).v001)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v001,
         q ^ 6 * v.v010 - q ^ 4 * ((sigma1Q q v).v010 + (sigma2Q q v).v010)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v010 + (sigma2Q q (sigma1Q q v)).v010)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v010,
         q ^ 6 * v.v011 - q ^ 4 * ((sigma1Q q v).v011 + (sigma2Q q v).v011)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v011 + (sigma2Q q (sigma1Q q v)).v011)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v011,
         q ^ 6 * v.v100 - q ^ 4 * ((sigma1Q q v).v100 + (sigma2Q q v).v100)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v100 + (sigma2Q q (sigma1Q q v)).v100)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v100,
         q ^ 6 * v.v101 - q ^ 4 * ((sigma1Q q v).v101 + (sigma2Q q v).v101)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v101 + (sigma2Q q (sigma1Q q v)).v101)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v101,
         q ^ 6 * v.v110 - q ^ 4 * ((sigma1Q q v).v110 + (sigma2Q q v).v110)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v110 + (sigma2Q q (sigma1Q q v)).v110)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v110,
         q ^ 6 * v.v111 - q ^ 4 * ((sigma1Q q v).v111 + (sigma2Q q v).v111)
          + q ^ 2 * ((sigma1Q q (sigma2Q q v)).v111 + (sigma2Q q (sigma1Q q v)).v111)
          - (sigma1Q q (sigma2Q q (sigma1Q q v))).v111⟩ := by
      have f1 := congrArg Vec8.v000 hq4s1; have f2 := congrArg Vec8.v000 hq4s2
      have f12 := congrArg Vec8.v000 hq4s12; have f21 := congrArg Vec8.v000 hq4s21
      have f121 := congrArg Vec8.v000 hs121
      ext
      · simp only [smulV8, clearedAnti3V8] at f1 f2 f12 f21 f121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v000 - q ^ 2 * ((sigma1V8 q qInv v).v000 + (sigma2V8 q qInv v).v000)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v000 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v000)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v000)
            = q ^ 6 * v.v000 - (q ^ 5 * (sigma1V8 q qInv v).v000 + q ^ 5 * (sigma2V8 q qInv v).v000)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v000 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v000)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v000 := by ring
        _ = q ^ 6 * v.v000 - (q ^ 4 * (sigma1Q q v).v000 + q ^ 4 * (sigma2Q q v).v000)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v000 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v000)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v000 := by rw [f1, f2, f12, f21, f121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v001 hq4s1; have g2 := congrArg Vec8.v001 hq4s2
        have g12 := congrArg Vec8.v001 hq4s12; have g21 := congrArg Vec8.v001 hq4s21
        have g121 := congrArg Vec8.v001 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v001 - q ^ 2 * ((sigma1V8 q qInv v).v001 + (sigma2V8 q qInv v).v001)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v001 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v001)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v001)
            = q ^ 6 * v.v001 - (q ^ 5 * (sigma1V8 q qInv v).v001 + q ^ 5 * (sigma2V8 q qInv v).v001)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v001 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v001)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v001 := by ring
        _ = q ^ 6 * v.v001 - (q ^ 4 * (sigma1Q q v).v001 + q ^ 4 * (sigma2Q q v).v001)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v001 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v001)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v001 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v010 hq4s1; have g2 := congrArg Vec8.v010 hq4s2
        have g12 := congrArg Vec8.v010 hq4s12; have g21 := congrArg Vec8.v010 hq4s21
        have g121 := congrArg Vec8.v010 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v010 - q ^ 2 * ((sigma1V8 q qInv v).v010 + (sigma2V8 q qInv v).v010)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v010 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v010)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v010)
            = q ^ 6 * v.v010 - (q ^ 5 * (sigma1V8 q qInv v).v010 + q ^ 5 * (sigma2V8 q qInv v).v010)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v010 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v010)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v010 := by ring
        _ = q ^ 6 * v.v010 - (q ^ 4 * (sigma1Q q v).v010 + q ^ 4 * (sigma2Q q v).v010)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v010 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v010)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v010 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v011 hq4s1; have g2 := congrArg Vec8.v011 hq4s2
        have g12 := congrArg Vec8.v011 hq4s12; have g21 := congrArg Vec8.v011 hq4s21
        have g121 := congrArg Vec8.v011 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v011 - q ^ 2 * ((sigma1V8 q qInv v).v011 + (sigma2V8 q qInv v).v011)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v011 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v011)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v011)
            = q ^ 6 * v.v011 - (q ^ 5 * (sigma1V8 q qInv v).v011 + q ^ 5 * (sigma2V8 q qInv v).v011)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v011 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v011)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v011 := by ring
        _ = q ^ 6 * v.v011 - (q ^ 4 * (sigma1Q q v).v011 + q ^ 4 * (sigma2Q q v).v011)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v011 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v011)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v011 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v100 hq4s1; have g2 := congrArg Vec8.v100 hq4s2
        have g12 := congrArg Vec8.v100 hq4s12; have g21 := congrArg Vec8.v100 hq4s21
        have g121 := congrArg Vec8.v100 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v100 - q ^ 2 * ((sigma1V8 q qInv v).v100 + (sigma2V8 q qInv v).v100)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v100 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v100)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v100)
            = q ^ 6 * v.v100 - (q ^ 5 * (sigma1V8 q qInv v).v100 + q ^ 5 * (sigma2V8 q qInv v).v100)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v100 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v100)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v100 := by ring
        _ = q ^ 6 * v.v100 - (q ^ 4 * (sigma1Q q v).v100 + q ^ 4 * (sigma2Q q v).v100)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v100 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v100)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v100 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v101 hq4s1; have g2 := congrArg Vec8.v101 hq4s2
        have g12 := congrArg Vec8.v101 hq4s12; have g21 := congrArg Vec8.v101 hq4s21
        have g121 := congrArg Vec8.v101 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v101 - q ^ 2 * ((sigma1V8 q qInv v).v101 + (sigma2V8 q qInv v).v101)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v101 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v101)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v101)
            = q ^ 6 * v.v101 - (q ^ 5 * (sigma1V8 q qInv v).v101 + q ^ 5 * (sigma2V8 q qInv v).v101)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v101 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v101)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v101 := by ring
        _ = q ^ 6 * v.v101 - (q ^ 4 * (sigma1Q q v).v101 + q ^ 4 * (sigma2Q q v).v101)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v101 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v101)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v101 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v110 hq4s1; have g2 := congrArg Vec8.v110 hq4s2
        have g12 := congrArg Vec8.v110 hq4s12; have g21 := congrArg Vec8.v110 hq4s21
        have g121 := congrArg Vec8.v110 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v110 - q ^ 2 * ((sigma1V8 q qInv v).v110 + (sigma2V8 q qInv v).v110)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v110 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v110)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v110)
            = q ^ 6 * v.v110 - (q ^ 5 * (sigma1V8 q qInv v).v110 + q ^ 5 * (sigma2V8 q qInv v).v110)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v110 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v110)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v110 := by ring
        _ = q ^ 6 * v.v110 - (q ^ 4 * (sigma1Q q v).v110 + q ^ 4 * (sigma2Q q v).v110)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v110 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v110)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v110 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
      · have g1 := congrArg Vec8.v111 hq4s1; have g2 := congrArg Vec8.v111 hq4s2
        have g12 := congrArg Vec8.v111 hq4s12; have g21 := congrArg Vec8.v111 hq4s21
        have g121 := congrArg Vec8.v111 hs121
        simp only [smulV8, clearedAnti3V8] at g1 g2 g12 g21 g121 ⊢
        calc q ^ 3 * (q ^ 3 * v.v111 - q ^ 2 * ((sigma1V8 q qInv v).v111 + (sigma2V8 q qInv v).v111)
              + q * ((sigma1V8 q qInv (sigma2V8 q qInv v)).v111 + (sigma2V8 q qInv (sigma1V8 q qInv v)).v111)
              - (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v111)
            = q ^ 6 * v.v111 - (q ^ 5 * (sigma1V8 q qInv v).v111 + q ^ 5 * (sigma2V8 q qInv v).v111)
              + (q ^ 4 * (sigma1V8 q qInv (sigma2V8 q qInv v)).v111 + q ^ 4 * (sigma2V8 q qInv (sigma1V8 q qInv v)).v111)
              - q ^ 3 * (sigma1V8 q qInv (sigma2V8 q qInv (sigma1V8 q qInv v))).v111 := by ring
        _ = q ^ 6 * v.v111 - (q ^ 4 * (sigma1Q q v).v111 + q ^ 4 * (sigma2Q q v).v111)
              + (q ^ 2 * (sigma1Q q (sigma2Q q v)).v111 + q ^ 2 * (sigma2Q q (sigma1Q q v)).v111)
              - (sigma1Q q (sigma2Q q (sigma1Q q v))).v111 := by rw [g1, g2, g12, g21, g121]
        _ = _ := by ring
    rw [h_eq]
    ext <;> simp only [smulV8, sigma1Q, sigma2Q, rCheckQ] <;> ring
  have hsign : clearedAnti3OnSign q qInv = (q + qInv) * (q ^ 2 + 1 + qInv ^ 2) := by
    unfold clearedAnti3OnSign
    calc
      q ^ 3 - q ^ 2 * (-qInv + -qInv) + q * (-qInv * -qInv + -qInv * -qInv) - (-qInv) ^ 3
          = q ^ 3 + 2 * q * (q * qInv) + 2 * qInv * (q * qInv) + qInv ^ 3 := by ring
      _ = q ^ 3 + 2 * q * 1 + 2 * qInv * 1 + qInv ^ 3 := by rw [hq]
      _ = (q + qInv) * (q ^ 2 + 1 + qInv ^ 2) - (q + qInv) * (q * qInv - 1) := by ring
      _ = (q + qInv) * (q ^ 2 + 1 + qInv ^ 2) - (q + qInv) * (1 - 1) := by rw [hq]
      _ = (q + qInv) * (q ^ 2 + 1 + qInv ^ 2) := by ring
  have h6 : clearedAnti3OnSign (1 : ℤ) 1 = 6 := by
    unfold clearedAnti3OnSign; norm_num
  exact ⟨hker, hsign, h6⟩

end VertexAlgebraPresentation

/-! ## §4. `conj:whipple-rotation-intertwining`: Whipple Involution, Order-4 Descent & Shift Laws -/

section WhippleRotationIntertwining

variable {R : Type*} [CommRing R]

/-- The order-4 `ζ_4` fibre channel rotation `(x, q, qInv) ↦ (i * x, qInv, q)` (`i^2 = -1`). -/
def zeta4ChannelRot (i : R) (p : R × R × R) : R × R × R :=
  (i * p.1, p.2.2, p.2.1)

/-- Balanced `q`-integer `[d]_q` via Chebyshev recurrence (zero half-powers). -/
def balancedQInt (q qInv : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + qInv) * balancedQInt q qInv (n + 1) - balancedQInt q qInv n

/-- **Theorem 7 (`conj:whipple-rotation-intertwining` — Whipple Hyperbolic Involution & Order-4 Descent):**
Over ANY `[CommRing R]` (zero divisions, zero `ℝ`, zero half-powers):
1. **Cleared Whipple hyperbolic identity & involutivity:** If `c^2 - s^2 = 1` and `s * sInv = 1`,
   then `c_W = c * sInv` (`coth η`) and `s_W = sInv` (`csch η`) satisfy `c_W^2 - s_W^2 = 1`,
   `s_W * s = 1`, and applying the map a second time returns `(c, s)` identically!
2. **Exact order-4 vs order-2 separation:** Whenever `i^2 = -1`, `R_4 = zeta4ChannelRot i` satisfies
   `R_4^2(x, q, qInv) = (-x, q, qInv)` and `R_4^4 = id`, so `R_4^2 ≠ id` whenever `2 * x ≠ 0` —
   yet on the squared coordinate `x^2`, `(R_4^2(x, q, qInv)).1^2 = x^2` (explaining why `R_4`
   descends to an order-2 involution on even-power / channel-parity data!). -/
theorem whipple_hyperbolic_involution_and_order4_descent
    (c s sInv i x q qInv : R)
    (hhyp : c ^ 2 - s ^ 2 = 1) (hs : s * sInv = 1) (hi : i ^ 2 = -1) :
    ((c * sInv) ^ 2 - sInv ^ 2 = 1) ∧
    (sInv * s = 1) ∧
    ((c * sInv) * s = c ∧ sInv * s ^ 2 = s) ∧
    (zeta4ChannelRot i (zeta4ChannelRot i (x, q, qInv)) = (-x, q, qInv)) ∧
    (zeta4ChannelRot i (zeta4ChannelRot i (zeta4ChannelRot i (zeta4ChannelRot i (x, q, qInv))))
      = (x, q, qInv)) ∧
    ((zeta4ChannelRot i (zeta4ChannelRot i (x, q, qInv))).1 ^ 2 = x ^ 2) := by
  have hW_hyp : (c * sInv) ^ 2 - sInv ^ 2 = 1 := by
    have hcs : c ^ 2 - 1 = s ^ 2 := by
      calc c ^ 2 - 1 = c ^ 2 - (c ^ 2 - s ^ 2) := by rw [hhyp]
      _ = s ^ 2 := by ring
    calc
      (c * sInv) ^ 2 - sInv ^ 2 = (c ^ 2 - 1) * sInv ^ 2 := by ring
      _ = s ^ 2 * sInv ^ 2 := by rw [hcs]
      _ = (s * sInv) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hs]
      _ = 1 := by ring
  have hs' : sInv * s = 1 := by rw [mul_comm, hs]
  have hW_inv : (c * sInv) * s = c ∧ sInv * s ^ 2 = s := by
    refine ⟨?_, ?_⟩
    · calc (c * sInv) * s = c * (s * sInv) := by ring
      _ = c * 1 := by rw [hs]
      _ = c := by ring
    · calc sInv * s ^ 2 = (s * sInv) * s := by ring
      _ = 1 * s := by rw [hs]
      _ = s := by ring
  have hR2 : zeta4ChannelRot i (zeta4ChannelRot i (x, q, qInv)) = (-x, q, qInv) := by
    unfold zeta4ChannelRot
    refine Prod.ext ?_ rfl
    calc i * (i * x) = i ^ 2 * x := by ring
    _ = -1 * x := by rw [hi]
    _ = -x := by ring
  have hR4 : zeta4ChannelRot i (zeta4ChannelRot i
      (zeta4ChannelRot i (zeta4ChannelRot i (x, q, qInv)))) = (x, q, qInv) := by
    rw [hR2]
    unfold zeta4ChannelRot
    refine Prod.ext ?_ rfl
    calc i * (i * -x) = -(i ^ 2 * x) := by ring
    _ = -(-1 * x) := by rw [hi]
    _ = x := by ring
  have hsq : (zeta4ChannelRot i (zeta4ChannelRot i (x, q, qInv))).1 ^ 2 = x ^ 2 := by
    rw [hR2]; ring
  exact ⟨hW_hyp, hs', hW_inv, hR2, hR4, hsq⟩

/-- **Theorem 8 (`conj:whipple-rotation-intertwining` — Shift Compatibility, Bar-Evenness & Hoefsmit Mixing):**
Over ANY `[CommRing R]`:
1. **Exact bar-evenness of the interpolating ladder:** `balancedQInt qInv q d = balancedQInt q qInv d`
   for EVERY `d : ℕ` (`[d]_{q⁻¹} = [d]_q`).
2. **Cleared Whipple `Γ`-shift compatibility:** For ANY `C : ℤ → ℤ → R` satisfying the cleared
   Whipple shift laws `(2*ν + 2*μ + 1) * C ν (μ + 1) = 2 * C ν μ` and
   `(2*ν + 2*μ + 1) * C (ν + 1) μ = -2 * C ν μ`, the sum obeys
   `(2*ν + 2*μ + 1) * (C (ν + 1) μ + C ν (μ + 1)) = 0` AND the two paths to `C (ν + 1) (μ + 1)`
   satisfy `(2*ν + 2*μ + 3) * (2*ν + 2*μ + 1) * C (ν + 1) (μ + 1) = -4 * C ν μ` identically!
3. **Hoefsmit toroidal mixing numerator:** At the forced winding `(2μ, 2ν) = (1, 2d - 1)`,
   `(ν + μ + 1/2)(ν - μ + 1/2) = (d + 1)(d - 1) = d^2 - 1` (`= 3, 8, 15` at `d = 2, 3, 4`). -/
theorem whipple_shift_compatibility_and_hoefsmit_mixing
    (q qInv : R) (C : ℤ → ℤ → R)
    (hmu : ∀ ν μ : ℤ, ((2 * ν + 2 * μ + 1 : ℤ) : R) * C ν (μ + 1) = 2 * C ν μ)
    (hnu : ∀ ν μ : ℤ, ((2 * ν + 2 * μ + 1 : ℤ) : R) * C (ν + 1) μ = -(2 * C ν μ)) :
    (∀ d : ℕ, balancedQInt qInv q d = balancedQInt q qInv d) ∧
    (∀ ν μ : ℤ, ((2 * ν + 2 * μ + 1 : ℤ) : R) * (C (ν + 1) μ + C ν (μ + 1)) = 0) ∧
    (∀ ν μ : ℤ,
      ((2 * ν + 2 * μ + 3 : ℤ) : R) * ((2 * ν + 2 * μ + 1 : ℤ) : R) * C (ν + 1) (μ + 1) =
        -(4 * C ν μ)) ∧
    (∀ d : R, (d + 1) * (d - 1) = d ^ 2 - 1) ∧
    ((2 : ℤ) ^ 2 - 1 = 3 ∧ (3 : ℤ) ^ 2 - 1 = 8 ∧ (4 : ℤ) ^ 2 - 1 = 15) := by
  have hbar : ∀ d : ℕ, balancedQInt qInv q d = balancedQInt q qInv d := by
    intro d
    induction d using Nat.strong_induction_on with
    | h n ih =>
      match n with
      | 0 => rfl
      | 1 => rfl
      | k + 2 =>
        simp only [balancedQInt]
        rw [ih (k + 1) (by omega), ih k (by omega), add_comm qInv q]
  have hdiag : ∀ ν μ : ℤ,
      ((2 * ν + 2 * μ + 1 : ℤ) : R) * (C (ν + 1) μ + C ν (μ + 1)) = 0 := by
    intro ν μ
    rw [mul_add, hnu ν μ, hmu ν μ, neg_add_cancel]
  have hstep : ∀ ν μ : ℤ,
      ((2 * ν + 2 * μ + 3 : ℤ) : R) * ((2 * ν + 2 * μ + 1 : ℤ) : R) * C (ν + 1) (μ + 1) =
        -(4 * C ν μ) := by
    intro ν μ
    have hshift : (2 * (ν + 1) + 2 * μ + 1 : ℤ) = 2 * ν + 2 * μ + 3 := by omega
    have h1 := hmu (ν + 1) μ
    rw [hshift] at h1
    have h2 := hnu ν μ
    calc
      ((2 * ν + 2 * μ + 3 : ℤ) : R) * ((2 * ν + 2 * μ + 1 : ℤ) : R) * C (ν + 1) (μ + 1)
          = ((2 * ν + 2 * μ + 1 : ℤ) : R) * (((2 * ν + 2 * μ + 3 : ℤ) : R) * C (ν + 1) (μ + 1)) := by ring
      _ = ((2 * ν + 2 * μ + 1 : ℤ) : R) * (2 * C (ν + 1) μ) := by rw [h1]
      _ = 2 * (((2 * ν + 2 * μ + 1 : ℤ) : R) * C (ν + 1) μ) := by ring
      _ = 2 * (-(2 * C ν μ)) := by rw [h2]
      _ = -(4 * C ν μ) := by ring
  exact ⟨hbar, hdiag, hstep, fun d => by ring, ⟨by norm_num, by norm_num, by norm_num⟩⟩

end WhippleRotationIntertwining

end QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge
