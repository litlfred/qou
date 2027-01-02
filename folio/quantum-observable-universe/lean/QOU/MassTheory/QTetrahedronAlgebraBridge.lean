/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Sym.Card
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic
import QOU.BraidsAndKnots.QTetrahedron

/-!
# Ito–Terwilliger $q$-Tetrahedron Algebra ($\boxtimes_q$), Five-Edge Hinge Restriction, and Leonard Duality

Pure `[CommRing R]` (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) formalization of the
algebraic bridge between Ito–Terwilliger's $q$-tetrahedron algebra $\boxtimes_q$, the six-edge
simplex combinatorics of `QOU.QTetrahedron.QTet`, the five-edge $U_q(L(\mathfrak{sl}_2))$
butterfly hinge-fold restriction, and the Leonard-duality overlap formalism of
`QOU.MassEndomorphism.ChannelLeonardDuality`.

## Main Definitions and Theorems

1. **Leonard Overlap & Concrete `ChannelLeonardDuality` Witness (`QOU.MassEndomorphism`):**
   - `overlapColumn`, `IsEigencolumn`, `eigencolumn_eq_overlap`, `ChannelLeonardDuality`,
     `ChannelLeonardDuality.row_three_term` (relocated from `binding-qbeta-complex-volume.lean`
     into the `[CommRing R]` library tree so downstream modules resolve `ChannelLeonardDuality`
     without `ℝ`/`ℂ` imports).
   - `chebyshev_overlapColumn_closed_form` & `chebyshevCoshLeonardDuality`: explicit `0-sorry`
     witness of `ChannelLeonardDuality` on the bar-even Laurent $\cosh$ channel
     `θ_m = (1/2)(q^m + q⁻ᵐ)` over any `[CommRing R]` with `q, inv2 : Rˣ` (`2 * inv2 = 1`).

2. **Standard Generators of $\boxtimes_q$ vs Spatial $6j$ Simplex `QTet` (`QOU.MassTheory.QTetrahedronAlgebra`):**
   - `IsStdGenPair`, `stdGenPairs_and_K4_edges_card` (`8` standard generators `{x_{ij} | j - i ∈ {1, 2}}`
     on `Fin 4 = ℤ/4ℤ` covering all `6` undirected edges of `QTet.graph`).

3. **Dihedral Symmetry $D_4 \le S_4$ of Index `[S_4 : D_4] = 3` & Three Hinge Axes:**
   - `hingeAxisEdges`, `hingeAxes_partition_K4_edges`, `D4TetSubgroup`, and
     `d4_index_three_and_hinge_coset_bijection`: `|S_4| = 24`, `|D_4| = 8`, `[S_4 : D_4] = 3`,
     and explicit bijection `(Equiv.Perm (Fin 4) ⧸ D4TetSubgroup) ≃ Fin 3` onto the `3`
     opposite-edge hinge pairs `{{0,1},{2,3}}`, `{{0,2},{1,3}}`, `{{0,3},{1,2}}`.

4. **Equitable $U_q(\mathfrak{sl}_2)$ Face Loops, Cubic $q$-Serre Hinges, & 5-Edge $U_q(L(\mathfrak{sl}_2))$ Restriction:**
   - `EquitablePair`, `equitablePair_commutator_and_face_loop`, `equitableFace_dolan_grady_double_comm`,
     and `equitableCasimir_commutes` (centrality of the normalized face Casimir
     `Υ = q x + q⁻¹ y + q z - q x y z` over any `[CommRing R]`).
   - `QTetAlgebraRep`, `UqLoopSl2EquitableRep`, `QTetAlgebraRep.restrictToButterflyLoop`
     (dropping the 6th collapsed spine edge `{i+1, i+3}` across hinge `{i, i+2}` retains a closed
     5-edge equitable $U_q(L(\mathfrak{sl}_2))$ presentation), `restrictToFaceUqSl2`, and
     `restrictToOppositeHingeOnsager`.

5. **Explicit Spin-$1/2$ ($d = 1$, $2 \times 2$) $\boxtimes_q$ Evaluation Module $\mathbf{V}_1(t)$ & $q$-Racah Leonard Pair:**
   - `evalModV1` (proving all antipodal inversions, all 12 equitable face relations, and all 4
     cubic $q$-Serre relations for the $2 \times 2$ Ito–Rosengren–Terwilliger matrices over any
     `[CommRing R]`), `evalModV1_commutator_identity`, and `finite_d1_leonard_overlap_duality`.

## References

-- Ref: [hartwig-terwilliger2007] Hartwig and Terwilliger, The Tetrahedron algebra, the Onsager algebra, and the sl_2 loop algebra, J. Algebra 308 (2007) 840-863
-- Ref: [ito-terwilliger2007] Ito and Terwilliger, The q-tetrahedron algebra and its finite-dimensional irreducible modules, Comm. Algebra 35 (2007) 3415-3439
-- Ref: [ito-rosengren-terwilliger2014] Ito, Rosengren, and Terwilliger, Evaluation modules for the q-tetrahedron algebra, Linear Algebra Appl. 451 (2014) 107-168
-- Ref: [zhedanov1991] Zhedanov, Hidden symmetry of Askey-Wilson polynomials, Theor. Math. Phys. 89 (1991) 1146-1157
-- Ref: [terwilliger2001] Terwilliger, Two linear transformations each tridiagonal with respect to an eigenbasis of the other, Linear Algebra Appl. 330 (2001) 149-203
-/

set_option autoImplicit false

/-! ## §1. Leonard Overlap Columns & Concrete `ChannelLeonardDuality` Witness -/

namespace QOU.MassEndomorphism

section LeonardOverlap
variable {R : Type*} [CommRing R]

/-- The overlap ("rotation-matrix") column: the orthogonal-polynomial
    sequence of the tridiagonal data `(a, b, c)` evaluated at the spectral
    value `θ`. Super-diagonal entries `a` are units so the recursion is
    division-free-normalisable. -/
def overlapColumn (a : ℕ → Rˣ) (b c : ℕ → R) (θ : R) : ℕ → R
  | 0 => 1
  | 1 => ((a 0)⁻¹ : Rˣ) * (θ - b 0)
  | n + 2 =>
      ((a (n + 1))⁻¹ : Rˣ) *
        ((θ - b (n + 1)) * overlapColumn a b c θ (n + 1)
          - c (n + 1) * overlapColumn a b c θ n)

/-- `v` is a `θ`-eigencolumn of the tridiagonal (channel-basis) operator
    with sub/diag/super data `(c, b, a)`: the seed row plus the generic
    three-term row. -/
def IsEigencolumn (a : ℕ → Rˣ) (b c : ℕ → R) (θ : R) (v : ℕ → R) : Prop :=
  ((a 0 : R) * v 1 + b 0 * v 0 = θ * v 0) ∧
    ∀ n, (a (n + 1) : R) * v (n + 2) + b (n + 1) * v (n + 1)
        + c (n + 1) * v n = θ * v (n + 1)

/-- **Overlap coefficients are the orthogonal polynomials (rotation-matrix
    theorem), sorry-free.** Any `θ`-eigencolumn of the tridiagonal channel
    operator is `v 0 · p_n(θ)`: the intertwiner between the channel basis
    and the spectral basis is forced to have orthogonal-polynomial entries. -/
theorem eigencolumn_eq_overlap {a : ℕ → Rˣ} {b c : ℕ → R} {θ : R}
    {v : ℕ → R} (hv : IsEigencolumn a b c θ v) :
    ∀ n, v n = v 0 * overlapColumn a b c θ n := by
  have key : ∀ n, v n = v 0 * overlapColumn a b c θ n
      ∧ v (n + 1) = v 0 * overlapColumn a b c θ (n + 1) := by
    intro n
    induction n with
    | zero =>
      refine ⟨by simp [overlapColumn], ?_⟩
      have h0 := hv.1
      have : (a 0 : R) * v 1 = (a 0 : R) * (v 0 * overlapColumn a b c θ 1) := by
        have : (a 0 : R) * (v 0 * overlapColumn a b c θ 1)
            = v 0 * (θ - b 0) := by
          show (a 0 : R) * (v 0 * (((a 0)⁻¹ : Rˣ) * (θ - b 0))) = v 0 * (θ - b 0)
          rw [show (a 0 : R) * (v 0 * (((a 0)⁻¹ : Rˣ) * (θ - b 0)))
              = ((a 0 : R) * ((a 0)⁻¹ : Rˣ)) * (v 0 * (θ - b 0)) by ring,
            Units.mul_inv, one_mul]
        rw [this]
        linear_combination h0
      exact (Units.mul_right_inj (a 0)).mp this
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      have hrow := hv.2 k
      have hval : (a (k + 1) : R) * v (k + 2)
          = (a (k + 1) : R) * (v 0 * overlapColumn a b c θ (k + 2)) := by
        have hrhs : (a (k + 1) : R) * (v 0 * overlapColumn a b c θ (k + 2))
            = v 0 * ((θ - b (k + 1)) * overlapColumn a b c θ (k + 1)
                - c (k + 1) * overlapColumn a b c θ k) := by
          show (a (k + 1) : R) * (v 0 * (((a (k + 1))⁻¹ : Rˣ) *
              ((θ - b (k + 1)) * overlapColumn a b c θ (k + 1)
                - c (k + 1) * overlapColumn a b c θ k)))
            = v 0 * ((θ - b (k + 1)) * overlapColumn a b c θ (k + 1)
                - c (k + 1) * overlapColumn a b c θ k)
          rw [show ∀ u : R, (a (k + 1) : R) * (v 0 * (((a (k + 1))⁻¹ : Rˣ) * u))
              = ((a (k + 1) : R) * ((a (k + 1))⁻¹ : Rˣ)) * (v 0 * u) from
            fun u => by ring, Units.mul_inv, one_mul]
        rw [hrhs]
        linear_combination hrow + (θ - b (k + 1)) * ih.2 - c (k + 1) * ih.1
      exact (Units.mul_right_inj (a (k + 1))).mp hval
  exact fun n => (key n).1

/-- **Leonard-duality conjecture for the channel pair (§3b class;
    no global unconditional instance is registered, while explicit witnesses on
    self-dual / $\boxtimes_q$-evaluation loci are constructed below).** -/
class ChannelLeonardDuality (a : ℕ → Rˣ) (b c : ℕ → R) (θ : ℕ → R) where
  /-- dual super-diagonal (units). -/
  dualA : ℕ → Rˣ
  /-- dual diagonal. -/
  dualB : ℕ → R
  /-- dual sub-diagonal. -/
  dualC : ℕ → R
  /-- dual eigenvalue sequence. -/
  θstar : ℕ → R
  /-- Leonard self-duality of the overlap matrix: `p_n(θ_m) = p*_m(θ*_n)`. -/
  duality : ∀ n m,
    overlapColumn a b c (θ m) n = overlapColumn dualA dualB dualC (θstar n) m

/-- Derived (proved, conditional on the class): the **rows** of the overlap
    matrix satisfy the dual three-term recurrence. -/
theorem ChannelLeonardDuality.row_three_term
    {a : ℕ → Rˣ} {b c : ℕ → R} {θ : ℕ → R}
    [L : ChannelLeonardDuality a b c θ] (n m : ℕ) :
    (L.dualA (m + 1) : R) * overlapColumn a b c (θ (m + 2)) n
      = (L.θstar n - L.dualB (m + 1)) * overlapColumn a b c (θ (m + 1)) n
        - L.dualC (m + 1) * overlapColumn a b c (θ m) n := by
  rw [L.duality n (m + 2), L.duality n (m + 1), L.duality n m]
  show (L.dualA (m + 1) : R) * (((L.dualA (m + 1))⁻¹ : Rˣ) *
      ((L.θstar n - L.dualB (m + 1))
          * overlapColumn L.dualA L.dualB L.dualC (L.θstar n) (m + 1)
        - L.dualC (m + 1)
          * overlapColumn L.dualA L.dualB L.dualC (L.θstar n) m)) = _
  rw [← mul_assoc, Units.mul_inv, one_mul]

/-- Chebyshev / symmetric Askey–Wilson super-diagonal `(1, 1/2, 1/2, …)`. -/
def chebA (inv2 : Rˣ) : ℕ → Rˣ
  | 0 => 1
  | _ + 1 => inv2

/-- Zero diagonal on the symmetric Chebyshev / continuous-$q$-Hermite locus. -/
def chebB : ℕ → R := fun _ => 0

/-- Chebyshev / symmetric Askey–Wilson sub-diagonal `(0, 1/2, 1/2, …)`. -/
def chebC (inv2 : Rˣ) : ℕ → R
  | 0 => 0
  | _ + 1 => (inv2 : R)

/-- Bar-even Laurent `cosh` spectral locus `θ_m = (1/2)(q^m + q⁻ᵐ)`. -/
def chebTheta (q inv2 : Rˣ) (m : ℕ) : R :=
  (inv2 : R) * ((q : R) ^ m + ((q⁻¹ : Rˣ) : R) ^ m)

/-- **Closed-Form Overlap Evaluation on the Bar-Even Laurent `cosh` Channel (`[CommRing R]`).**
At `θ_m = (1/2)(q^m + q⁻ᵐ)`, `overlapColumn` evaluates identically to `(1/2)(q^{nm} + q^{-nm})`
for every `(n, m) ∈ ℕ × ℕ`. -/
theorem chebyshev_overlapColumn_closed_form (q inv2 : Rˣ)
    (h2 : (2 : R) * (inv2 : R) = 1) (n m : ℕ) :
    overlapColumn (chebA inv2) chebB (chebC inv2) (chebTheta q inv2 m) n =
      (inv2 : R) * ((q : R) ^ (n * m) + ((q⁻¹ : Rˣ) : R) ^ (n * m)) := by
  have hinv2_val : (((inv2⁻¹ : Rˣ) : R)) = 2 := by
    have hmul : (inv2 : R) * (((inv2⁻¹ : Rˣ) : R)) = (inv2 : R) * 2 := by
      rw [Units.mul_inv]
      linear_combination -h2
    exact (Units.mul_right_inj inv2).mp hmul
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hpair : ∀ k : ℕ,
      overlapColumn (chebA inv2) chebB (chebC inv2) (chebTheta q inv2 m) k =
        (inv2 : R) * ((q : R) ^ (k * m) + ((q⁻¹ : Rˣ) : R) ^ (k * m)) ∧
      overlapColumn (chebA inv2) chebB (chebC inv2) (chebTheta q inv2 m) (k + 1) =
        (inv2 : R) * ((q : R) ^ ((k + 1) * m) + ((q⁻¹ : Rˣ) : R) ^ ((k + 1) * m)) := by
    intro k
    induction k with
    | zero =>
      refine ⟨?_, ?_⟩
      · simp only [overlapColumn, zero_mul, pow_zero]
        linear_combination -h2
      · simp [overlapColumn, chebA, chebB, chebTheta]
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      simp only [overlapColumn, chebA, chebB, chebC, sub_zero, hinv2_val]
      rw [ih.2, ih.1]
      unfold chebTheta
      have hp1 : (q : R) ^ m * (q : R) ^ ((k + 1) * m) = (q : R) ^ ((k + 2) * m) := by
        rw [← pow_add]; congr 1; ring
      have hp2 : ((q⁻¹ : Rˣ) : R) ^ m * ((q⁻¹ : Rˣ) : R) ^ ((k + 1) * m) =
          ((q⁻¹ : Rˣ) : R) ^ ((k + 2) * m) := by
        rw [← pow_add]; congr 1; ring
      have hc1 : (q : R) ^ m * ((q⁻¹ : Rˣ) : R) ^ ((k + 1) * m) =
          ((q⁻¹ : Rˣ) : R) ^ (k * m) := by
        rw [show (k + 1) * m = m + k * m by ring, pow_add, ← mul_assoc, ← mul_pow, hqq,
          one_pow, one_mul]
      have hc2 : ((q⁻¹ : Rˣ) : R) ^ m * (q : R) ^ ((k + 1) * m) = (q : R) ^ (k * m) := by
        rw [show (k + 1) * m = m + k * m by ring, pow_add, ← mul_assoc, ← mul_pow,
          mul_comm (((q⁻¹ : Rˣ) : R)) (q : R), hqq, one_pow, one_mul]
      calc
        (2 : R) * ((inv2 : R) * ((q : R) ^ m + ((q⁻¹ : Rˣ) : R) ^ m) *
            ((inv2 : R) * ((q : R) ^ ((k + 1) * m) + ((q⁻¹ : Rˣ) : R) ^ ((k + 1) * m))) -
            (inv2 : R) * ((inv2 : R) * ((q : R) ^ (k * m) + ((q⁻¹ : Rˣ) : R) ^ (k * m))))
            = ((2 : R) * (inv2 : R)) * (inv2 : R) *
                (((q : R) ^ m * (q : R) ^ ((k + 1) * m) +
                  (q : R) ^ m * ((q⁻¹ : Rˣ) : R) ^ ((k + 1) * m) +
                  ((q⁻¹ : Rˣ) : R) ^ m * (q : R) ^ ((k + 1) * m) +
                  ((q⁻¹ : Rˣ) : R) ^ m * ((q⁻¹ : Rˣ) : R) ^ ((k + 1) * m)) -
                 ((q : R) ^ (k * m) + ((q⁻¹ : Rˣ) : R) ^ (k * m))) := by ring
        _ = (inv2 : R) * ((q : R) ^ ((k + 2) * m) + ((q⁻¹ : Rˣ) : R) ^ ((k + 2) * m)) := by
            rw [h2, hp1, hp2, hc1, hc2]; ring
  exact (hpair n).1

/-- **Concrete `0-sorry` Witness of `ChannelLeonardDuality` on the Bar-Even `cosh` Locus.** -/
def chebyshevCoshLeonardDuality (q inv2 : Rˣ) (h2 : (2 : R) * (inv2 : R) = 1) :
    ChannelLeonardDuality (chebA inv2) chebB (chebC inv2) (chebTheta q inv2) where
  dualA := chebA inv2
  dualB := chebB
  dualC := chebC inv2
  θstar := chebTheta q inv2
  duality n m := by
    rw [chebyshev_overlapColumn_closed_form q inv2 h2 n m,
      chebyshev_overlapColumn_closed_form q inv2 h2 m n, Nat.mul_comm]

end LeonardOverlap

end QOU.MassEndomorphism

/-! ## §2. Combinatorics of $\boxtimes_q$ Generators, `QTet` Simplex Edges, & $[S_4 : D_4] = 3$ Hinges -/

namespace QOU.MassTheory.QTetrahedronAlgebra

/-- Standard index pairs `(i, j) ∈ Fin 4 × Fin 4` of Ito–Terwilliger's $\boxtimes_q$:
`j - i = 1` (`4` cyclic perimeter edges) or `j - i = 2` (`4` oriented antipodal diagonals). -/
def IsStdGenPair (i j : Fin 4) : Prop :=
  j - i = 1 ∨ j - i = 2

instance (i j : Fin 4) : Decidable (IsStdGenPair i j) := by
  unfold IsStdGenPair; infer_instance

/-- **1a. Eight Standard Generators of $\boxtimes_q$ vs Six Undirected Edges of `QTet.graph`.**
1. Exactly `8` ordered pairs `(i, j) ∈ Fin 4 × Fin 4` satisfy `IsStdGenPair i j`;
2. `K₄` (`QTet.graph`) has exactly `6` non-diagonal undirected edges `Sym2 (Fin 4)`;
3. Every undirected edge of `K₄` is covered by `s(i, j)` for at least one standard generator
   pair (`1` orientation on each of the `4` perimeter edges `j - i = 1`, `2` inverse orientations
   on each of the `2` antipodal diagonals `j - i = 2`). -/
theorem stdGenPairs_and_K4_edges_card :
    ((Finset.univ : Finset (Fin 4 × Fin 4)).filter (fun p => IsStdGenPair p.1 p.2)).card = 8 ∧
    ((Finset.univ : Finset (Sym2 (Fin 4))).filter (fun e => ¬e.IsDiag)).card = 6 ∧
    (∀ e : Sym2 (Fin 4), ¬e.IsDiag →
      ∃ p : Fin 4 × Fin 4, IsStdGenPair p.1 p.2 ∧ s(p.1, p.2) = e) := by
  decide

/-- The three opposite-edge hinge axes (`2`-factors) of the tetrahedron `K₄`:
- `0`: `{{0, 1}, {2, 3}}` (perimeter opposite pair),
- `1`: `{{0, 2}, {1, 3}}` (antipodal diagonal pair in `ℤ/4ℤ`),
- `2`: `{{0, 3}, {1, 2}}` (perimeter opposite pair). -/
def hingeAxisEdges : Fin 3 → Finset (Sym2 (Fin 4))
  | 0 => {s(0, 1), s(2, 3)}
  | 1 => {s(0, 2), s(1, 3)}
  | 2 => {s(0, 3), s(1, 2)}

/-- The three opposite-edge hinge axes have size `2`, are pairwise disjoint, and partition all
`6` undirected edges of `K₄`. -/
theorem hingeAxes_partition_K4_edges :
    (∀ a : Fin 3, (hingeAxisEdges a).card = 2) ∧
    (∀ a b : Fin 3, a ≠ b → Disjoint (hingeAxisEdges a) (hingeAxisEdges b)) ∧
    (Finset.univ.biUnion hingeAxisEdges) =
      (Finset.univ : Finset (Sym2 (Fin 4))).filter (fun e => ¬e.IsDiag) := by
  decide

/-- Fixed-point-free involution on `Fin 4` sending each vertex to its edge-mate in hinge axis `a`. -/
def axisPartner (a : Fin 3) (v : Fin 4) : Fin 4 :=
  match a.val, v.val with
  | 0, 0 => 1 | 0, 1 => 0 | 0, 2 => 3 | 0, _ => 2
  | 1, 0 => 2 | 1, 1 => 3 | 1, 2 => 0 | 1, _ => 1
  | _, 0 => 3 | _, 1 => 2 | _, 2 => 1 | _, _ => 0

/-- Unique hinge axis `a ∈ Fin 3` in which `0` is paired with `v ∈ {1, 2, 3}`. -/
def partnerToAxis (v : Fin 4) : Fin 3 :=
  match v.val with
  | 1 => 0
  | 2 => 1
  | _ => 2

/-- Fast kernel-decidable action of `σ ∈ S₄` on the three opposite-edge hinge axes `Fin 3`. -/
def permHingeAxis (σ : Equiv.Perm (Fin 4)) (a : Fin 3) : Fin 3 :=
  partnerToAxis (σ (axisPartner a (σ.symm 0)))

private lemma axisPartner_invol (a : Fin 3) (v : Fin 4) :
    axisPartner a (axisPartner a v) = v := by decide +revert

private lemma axisPartner_ne (a : Fin 3) (v : Fin 4) :
    axisPartner a v ≠ v := by decide +revert

private lemma axisPartner_partnerToAxis {v : Fin 4} (hv : v ≠ 0) :
    axisPartner (partnerToAxis v) 0 = v := by decide +revert

/-- On `Fin 4`, a fixed-point-free involution `f` is uniquely determined by `f 0`. -/
private lemma fpf_involution_unique (b : Fin 3) (f : Fin 4 → Fin 4)
    (hinv : ∀ x, f (f x) = x) (hne : ∀ x, f x ≠ x) (h0 : f 0 = axisPartner b 0) :
    ∀ x, f x = axisPartner b x := by
  intro x
  have hp : f (axisPartner b 0) = 0 := by rw [← h0, hinv 0]
  have hfx_self : f x ≠ x := hne x
  have hfx_zero_iff : f x = 0 ↔ x = axisPartner b 0 := by
    constructor
    · intro hfx0; rw [← hinv x, hfx0, h0]
    · intro hxp; rw [hxp, hp]
  have hfx_p_iff : f x = axisPartner b 0 ↔ x = 0 := by
    constructor
    · intro hfxp; rw [← hinv x, hfxp, hp]
    · intro hx0; rw [hx0, h0]
  generalize hy : f x = y at hfx_self hfx_zero_iff hfx_p_iff
  fin_cases b <;> fin_cases x <;> fin_cases y <;>
    simp_all [axisPartner]

/--Conjugation equivariance of `axisPartner` under any `τ ∈ S₄`. -/
theorem axisPartner_permHingeAxis (τ : Equiv.Perm (Fin 4)) (a : Fin 3) (x : Fin 4) :
    axisPartner (permHingeAxis τ a) x = τ (axisPartner a (τ.symm x)) := by
  symm
  apply fpf_involution_unique (permHingeAxis τ a) (fun w => τ (axisPartner a (τ.symm w)))
  · intro w; simp [axisPartner_invol]
  · intro w heq
    apply axisPartner_ne a (τ.symm w)
    exact τ.injective (by simpa using heq)
  · unfold permHingeAxis
    symm
    apply axisPartner_partnerToAxis
    intro h0
    apply axisPartner_ne a (τ.symm 0)
    exact τ.injective (by simpa using h0)

/-- Compatibility of `permHingeAxis` with the edge sets `hingeAxisEdges`. -/
theorem permHingeAxis_mem_edges (σ : Equiv.Perm (Fin 4)) (a : Fin 3) (v : Fin 4) :
    s(σ v, σ (axisPartner a v)) ∈ hingeAxisEdges (permHingeAxis σ a) := by
  have heq : σ (axisPartner a v) = axisPartner (permHingeAxis σ a) (σ v) := by
    rw [axisPartner_permHingeAxis, Equiv.symm_apply_apply]
  rw [heq]
  generalize permHingeAxis σ a = b
  generalize σ v = w
  decide +revert

private lemma permHingeAxis_one (a : Fin 3) : permHingeAxis 1 a = a := by
  change partnerToAxis (axisPartner a 0) = a
  decide +revert

private lemma permHingeAxis_mul (σ τ : Equiv.Perm (Fin 4)) (a : Fin 3) :
    permHingeAxis (σ * τ) a = permHingeAxis σ (permHingeAxis τ a) := by
  unfold permHingeAxis
  apply congrArg partnerToAxis
  change σ (τ (axisPartner a (τ.symm (σ.symm 0)))) =
    σ (axisPartner (permHingeAxis τ a) (σ.symm 0))
  rw [axisPartner_permHingeAxis]

/-- `permHingeAxis` defines a group homomorphism `S₄ →* S₃`. -/
def permHingeHom : Equiv.Perm (Fin 4) →* Equiv.Perm (Fin 3) where
  toFun σ :=
    { toFun := permHingeAxis σ
      invFun := permHingeAxis σ⁻¹
      left_inv a := by rw [← permHingeAxis_mul, inv_mul_cancel, permHingeAxis_one]
      right_inv a := by rw [← permHingeAxis_mul, mul_inv_cancel, permHingeAxis_one] }
  map_one' := Equiv.ext permHingeAxis_one
  map_mul' σ τ := Equiv.ext (permHingeAxis_mul σ τ)

/-- The dihedral automorphism subgroup `D₄ ≤ S₄` stabilizing the antipodal hinge axis
`hingeAxisEdges 1 = {{0, 2}, {1, 3}}` of `ℤ/4ℤ`. -/
def D4TetSubgroup : Subgroup (Equiv.Perm (Fin 4)) where
  carrier := {σ | permHingeHom σ 1 = 1}
  one_mem' := by simp
  mul_mem' {σ τ} hσ hτ := by
    change permHingeHom (σ * τ) 1 = 1
    change permHingeHom σ 1 = 1 at hσ
    change permHingeHom τ 1 = 1 at hτ
    rw [map_mul, Equiv.Perm.mul_apply, hτ, hσ]
  inv_mem' {σ} hσ := by
    change permHingeHom σ 1 = 1 at hσ
    change permHingeHom σ⁻¹ 1 = 1
    have h := congrArg (permHingeHom σ⁻¹) hσ
    simpa [← map_mul] using h.symm

instance (σ : Equiv.Perm (Fin 4)) : Decidable (σ ∈ D4TetSubgroup) :=
  inferInstanceAs (Decidable (permHingeHom σ 1 = 1))

/-- Cyclic shift `ρ : i ↦ i + 1` of order `4` on `Fin 4`. -/
def cyclicShift4 : Equiv.Perm (Fin 4) where
  toFun i := i + 1
  invFun i := i - 1
  left_inv i := add_sub_cancel_right i 1
  right_inv i := sub_add_cancel i 1

/-- Reflection `ϑ : i ↦ 1 - i` (`0 ↔ 1, 2 ↔ 3`) of order `2` generating `D₄ = ⟨ρ, ϑ⟩`. -/
def dihedralFlip4 : Equiv.Perm (Fin 4) where
  toFun i := 1 - i
  invFun i := 1 - i
  left_inv i := by decide +revert
  right_inv i := by decide +revert

/-- Map from left cosets `S₄ ⧸ D₄` to the three opposite-edge hinge axes `Fin 3`. -/
def cosetToHingeAxis : (Equiv.Perm (Fin 4) ⧸ D4TetSubgroup) → Fin 3 :=
  Quotient.lift (fun σ => permHingeHom σ 1) (by
    intro σ τ hrel
    have hmem : σ⁻¹ * τ ∈ D4TetSubgroup := QuotientGroup.leftRel_apply.mp hrel
    change permHingeHom (σ⁻¹ * τ) 1 = 1 at hmem
    calc
      permHingeHom σ 1 = permHingeHom σ (permHingeHom (σ⁻¹ * τ) 1) := by rw [hmem]
      _ = permHingeHom (σ * (σ⁻¹ * τ)) 1 := by rw [← Equiv.Perm.mul_apply, ← map_mul]
      _ = permHingeHom τ 1 := by rw [mul_inv_cancel_left])

/-- Explicit coset representatives `0 ↦ (1 2)`, `1 ↦ 1`, `2 ↦ (2 3)` in `S₄`. -/
def hingeAxisCosetRep : Fin 3 → Equiv.Perm (Fin 4)
  | 0 => Equiv.swap 1 2
  | 1 => 1
  | 2 => Equiv.swap 2 3

/-- **1b. Dihedral Symmetry `D₄ ≤ S₄` (`|D₄| = 8`, `[S₄ : D₄] = 3`) & Bijection with the 3 Hinge Axes.** -/
theorem d4_index_three_and_hinge_coset_bijection :
    Fintype.card (Equiv.Perm (Fin 4)) = 24 ∧
    Fintype.card D4TetSubgroup = 8 ∧
    D4TetSubgroup.index = 3 ∧
    cyclicShift4 ∈ D4TetSubgroup ∧
    dihedralFlip4 ∈ D4TetSubgroup ∧
    cyclicShift4 ^ 4 = 1 ∧
    dihedralFlip4 ^ 2 = 1 ∧
    dihedralFlip4 * cyclicShift4 * dihedralFlip4 = cyclicShift4⁻¹ ∧
    Function.Bijective cosetToHingeAxis := by
  have hc4_fintype : Fintype.card (Equiv.Perm (Fin 4)) = 24 := by
    rw [Fintype.card_perm, Fintype.card_fin]; rfl
  have hbij : Function.Bijective cosetToHingeAxis := by
    refine ⟨?_, ?_⟩
    · intro q₁ q₂ hq
      refine Quotient.inductionOn₂ q₁ q₂ (fun σ τ h => ?_) hq
      apply Quotient.sound
      apply QuotientGroup.leftRel_apply.mpr
      change permHingeHom (σ⁻¹ * τ) 1 = 1
      change permHingeHom σ 1 = permHingeHom τ 1 at h
      calc
        permHingeHom (σ⁻¹ * τ) 1 = permHingeHom σ⁻¹ (permHingeHom τ 1) := by
          rw [map_mul, Equiv.Perm.mul_apply]
        _ = permHingeHom σ⁻¹ (permHingeHom σ 1) := by rw [← h]
        _ = permHingeHom (σ⁻¹ * σ) 1 := by rw [← Equiv.Perm.mul_apply, ← map_mul]
        _ = 1 := by simp
    · intro a
      refine ⟨⟦hingeAxisCosetRep a⟧, ?_⟩
      change permHingeAxis (hingeAxisCosetRep a) 1 = a
      fin_cases a <;> decide
  have hidx : D4TetSubgroup.index = 3 := by
    unfold Subgroup.index
    rw [Nat.card_congr (Equiv.ofBijective cosetToHingeAxis hbij), Nat.card_eq_fintype_card,
      Fintype.card_fin]
  have hcD_fintype : Fintype.card D4TetSubgroup = 8 := by
    have hmul := Subgroup.card_mul_index D4TetSubgroup
    rw [hidx, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, hc4_fintype] at hmul
    omega
  refine ⟨hc4_fintype, hcD_fintype, hidx, ?_, ?_, ?_, ?_, ?_, hbij⟩
  · change permHingeAxis cyclicShift4 1 = 1; decide
  · change permHingeAxis dihedralFlip4 1 = 1; decide
  · ext i; fin_cases i <;> decide
  · ext i; fin_cases i <;> decide
  · ext i; fin_cases i <;> decide

/-! ## §3. $\boxtimes_q$ Defining Relations Over `[CommRing R]`, Face Casimirs, & 5-Edge $U_q(L(\mathfrak{sl}_2))$ Restriction -/

section AlgebraicPresentation

variable {R : Type*} [CommRing R]

/-- Cleared Hecke/quantum step `h_A = q - q⁻¹` over any `[CommRing R]` with `q : Rˣ`. -/
def qH (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- Symmetric quantum integer `[3]_q = q² + 1 + q⁻²` over any `[CommRing R]` with `q : Rˣ`. -/
def qThree (q : Rˣ) : R := (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2

theorem qH_one_And_qThree_identities (q : Rˣ) :
    qH (1 : Rˣ) = 0 ∧
    qThree (1 : Rˣ) = 3 ∧
    qH q * qThree q = (q : R) ^ 3 - ((q⁻¹ : Rˣ) : R) ^ 3 := by
  refine ⟨by simp [qH], by simp [qThree]; norm_num, ?_⟩
  unfold qH qThree
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  linear_combination -(((q : R) - ((q⁻¹ : Rˣ) : R)) * hqq)

/-- Cleared equitable $U_q(\mathfrak{sl}_2)$ corner relation `q u v - q⁻¹ v u = q - q⁻¹`. -/
def EquitablePair (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (u v : A) : Prop :=
  (q : R) • (u * v) - ((q⁻¹ : Rˣ) : R) • (v * u) = algebraMap R A (qH q)

/-- Cubic $q$-Serre ($q$-Onsager) relation `u³ v - [3]_q u² v u + [3]_q u v u² - v u³ = 0`. -/
def QSerreCubic (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (u v : A) : Prop :=
  u ^ 3 * v - qThree q • (u ^ 2 * v * u) + qThree q • (u * v * u ^ 2) - v * u ^ 3 = 0

/-- **2a. Cleared Equitable Defect, Commutator, & Face Loop Law (`[CommRing R]`).**
1. From `EquitablePair R q u v` (`q u v - q⁻¹ v u = q - q⁻¹`), we have
   `q • (1 - u * v) = q⁻¹ • (1 - v * u)` and `[u, v] = (q * (q - q⁻¹)) • (1 - u * v)`
   (vanishing identically at `q = 1`);
2. Around any cyclic face `(u, v, w)` satisfying the three equitable relations, the $q$-skewed
   face corner currents sum to `3 • (q - q⁻¹)` (zero at `q = 1`). -/
theorem equitablePair_commutator_and_face_loop {A : Type*} [Ring A] [Algebra R A]
    (q : Rˣ) {u v w : A}
    (huv : EquitablePair R q u v)
    (hvw : EquitablePair R q v w)
    (hwu : EquitablePair R q w u) :
    (q : R) • (1 - u * v) = ((q⁻¹ : Rˣ) : R) • (1 - v * u) ∧
    u * v - v * u = ((q : R) * qH q) • (1 - u * v) ∧
    ((q : R) • (u * v) - ((q⁻¹ : Rˣ) : R) • (v * u)) +
      ((q : R) • (v * w) - ((q⁻¹ : Rˣ) : R) • (w * v)) +
      ((q : R) • (w * u) - ((q⁻¹ : Rˣ) : R) • (u * w)) =
        algebraMap R A (3 * qH q) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold EquitablePair at huv hvw hwu
  have huv_smul : (q : R) • (u * v) - ((q⁻¹ : Rˣ) : R) • (v * u) = qH q • (1 : A) := by
    rwa [Algebra.algebraMap_eq_smul_one] at huv
  have hdef : (q : R) • (1 - u * v) = ((q⁻¹ : Rˣ) : R) • (1 - v * u) := by
    apply sub_eq_zero.mp
    calc
      (q : R) • (1 - u * v) - ((q⁻¹ : Rˣ) : R) • (1 - v * u)
          = ((q : R) - ((q⁻¹ : Rˣ) : R)) • (1 : A) -
              ((q : R) • (u * v) - ((q⁻¹ : Rˣ) : R) • (v * u)) := by
            simp only [smul_sub, sub_smul]; abel
      _ = qH q • (1 : A) - qH q • (1 : A) := by rw [huv_smul]; rfl
      _ = 0 := sub_self _
  have hvu : v * u = ((q : R) ^ 2) • (u * v) - ((q : R) * qH q) • (1 : A) := by
    have hq := congrArg (fun z : A => (q : R) • z) huv_smul
    simp only [smul_sub, smul_smul, hqq, one_smul] at hq
    calc
      v * u = ((q : R) * (q : R)) • (u * v) -
          (((q : R) * (q : R)) • (u * v) - v * u) := by abel
      _ = ((q : R) ^ 2) • (u * v) - ((q : R) * qH q) • (1 : A) := by rw [hq, sq]
  refine ⟨hdef, ?_, ?_⟩
  · have hcoef : (q : R) * qH q = (q : R) ^ 2 - 1 := by
      unfold qH; linear_combination -hqq
    rw [hvu, hcoef]
    simp only [smul_sub, sub_smul, one_smul]
    abel
  · rw [huv, hvw, hwu, ← map_add, ← map_add]
    exact congrArg (algebraMap R A) (by ring)

/-- **2b. Equitable Dolan–Grady Double-Commutator Identity (`[v, [u, w]] = (q - q⁻¹)²(u - w)`).** -/
theorem equitableFace_dolan_grady_double_comm {A : Type*} [Ring A] [Algebra R A]
    (q : Rˣ) {u v w : A}
    (huv : EquitablePair R q u v)
    (hvw : EquitablePair R q v w) :
    v * (u * w) - (u * w) * v = ((q : R) * qH q) • (u - w) ∧
    v * (w * u) - (w * u) * v = (((q⁻¹ : Rˣ) : R) * qH q) • (u - w) ∧
    v * (u * w - w * u) - (u * w - w * u) * v = (qH q ^ 2) • (u - w) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold EquitablePair at huv hvw
  rw [Algebra.algebraMap_eq_smul_one] at huv hvw
  have hvu : v * u = ((q : R) ^ 2) • (u * v) - ((q : R) * qH q) • (1 : A) := by
    have hq_huv := congrArg (fun z : A => (q : R) • z) huv
    simp only [smul_sub, smul_smul, hqq, one_smul] at hq_huv
    calc
      v * u = ((q : R) * (q : R)) • (u * v) -
          (((q : R) * (q : R)) • (u * v) - v * u) := by abel
      _ = ((q : R) ^ 2) • (u * v) - ((q : R) * qH q) • (1 : A) := by rw [hq_huv, sq]
  have hvw_eq : v * w = (((q⁻¹ : Rˣ) : R) ^ 2) • (w * v) +
      (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A) := by
    have hqi_hvw := congrArg (fun z : A => ((q⁻¹ : Rˣ) : R) • z) hvw
    simp only [smul_sub, smul_smul, mul_comm (((q⁻¹ : Rˣ) : R)) (q : R), hqq, one_smul] at hqi_hvw
    calc
      v * w = (v * w - (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (w * v)) +
          (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (w * v) := by abel
      _ = (((q⁻¹ : Rˣ) : R) ^ 2) • (w * v) + (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A) := by
          rw [hqi_hvw, ← sq, add_comm]
  have hwv : w * v = ((q : R) ^ 2) • (v * w) - ((q : R) * qH q) • (1 : A) := by
    have hq_hvw := congrArg (fun z : A => (q : R) • z) hvw
    simp only [smul_sub, smul_smul, hqq, one_smul] at hq_hvw
    calc
      w * v = ((q : R) * (q : R)) • (v * w) -
          (((q : R) * (q : R)) • (v * w) - w * v) := by abel
      _ = ((q : R) ^ 2) • (v * w) - ((q : R) * qH q) • (1 : A) := by rw [hq_hvw, sq]
  have huv_eq : u * v = (((q⁻¹ : Rˣ) : R) ^ 2) • (v * u) +
      (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A) := by
    have hqi_huv := congrArg (fun z : A => ((q⁻¹ : Rˣ) : R) • z) huv
    simp only [smul_sub, smul_smul, mul_comm (((q⁻¹ : Rˣ) : R)) (q : R), hqq, one_smul] at hqi_huv
    calc
      u * v = (u * v - (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (v * u)) +
          (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (v * u) := by abel
      _ = (((q⁻¹ : Rˣ) : R) ^ 2) • (v * u) + (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A) := by
          rw [hqi_huv, ← sq, add_comm]
  have hp1 : v * (u * w) - (u * w) * v = ((q : R) * qH q) • (u - w) := by
    calc
      v * (u * w) - (u * w) * v
          = (v * u) * w - u * (w * v) := by simp [mul_assoc]
      _ = (((q : R) ^ 2) • (u * v) - ((q : R) * qH q) • (1 : A)) * w -
            u * (((q : R) ^ 2) • (v * w) - ((q : R) * qH q) • (1 : A)) := by
            rw [hvu, hwv]
      _ = ((q : R) * qH q) • (u - w) := by
            simp only [sub_mul, mul_sub, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
              one_mul, mul_one, mul_assoc, smul_sub]
            abel
  have hp2 : v * (w * u) - (w * u) * v = (((q⁻¹ : Rˣ) : R) * qH q) • (u - w) := by
    calc
      v * (w * u) - (w * u) * v
          = (v * w) * u - w * (u * v) := by simp [mul_assoc]
      _ = ((((q⁻¹ : Rˣ) : R) ^ 2) • (w * v) + (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A)) * u -
            w * ((((q⁻¹ : Rˣ) : R) ^ 2) • (v * u) + (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A)) := by
            rw [hvw_eq, huv_eq]
      _ = (((q⁻¹ : Rˣ) : R) * qH q) • (u - w) := by
            simp only [add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
              one_mul, mul_one, mul_assoc, smul_sub]
            abel
  refine ⟨hp1, hp2, ?_⟩
  calc
    v * (u * w - w * u) - (u * w - w * u) * v
        = (v * (u * w) - (u * w) * v) - (v * (w * u) - (w * u) * v) := by noncomm_ring
    _ = ((q : R) * qH q - ((q⁻¹ : Rˣ) : R) * qH q) • (u - w) := by
        rw [hp1, hp2, ← sub_smul]
    _ = (qH q ^ 2) • (u - w) := by
        congr 1; unfold qH; ring

/-- Normalized equitable Casimir `Υ = q x + q⁻¹ y + q z - q x y z` (`irt2014` Def. 3.6). -/
def equitableCasimir {A : Type*} [Ring A] [Algebra R A] (q : Rˣ) (x y z : A) : A :=
  (q : R) • x + ((q⁻¹ : Rˣ) : R) • y + (q : R) • z - (q : R) • (x * y * z)

/-- **2c. Centrality of the Normalized Face Casimir Over Any `[CommRing R]`.** -/
theorem equitableCasimir_commutes {A : Type*} [Ring A] [Algebra R A]
    (q : Rˣ) {x y z : A}
    (hxy : EquitablePair R q x y)
    (hyz : EquitablePair R q y z)
    (hzx : EquitablePair R q z x) :
    equitableCasimir q x y z * x = x * equitableCasimir q x y z ∧
    equitableCasimir q x y z * y = y * equitableCasimir q x y z ∧
    equitableCasimir q x y z * z = z * equitableCasimir q x y z := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold EquitablePair at hxy hyz hzx
  rw [Algebra.algebraMap_eq_smul_one] at hxy hyz hzx
  have hyx : y * x = ((q : R) ^ 2) • (x * y) - ((q : R) * qH q) • (1 : A) := by
    have h := congrArg (fun w : A => (q : R) • w) hxy
    simp only [smul_sub, smul_smul, hqq, one_smul] at h
    calc
      y * x = ((q : R) * (q : R)) • (x * y) - (((q : R) * (q : R)) • (x * y) - y * x) := by abel
      _ = ((q : R) ^ 2) • (x * y) - ((q : R) * qH q) • (1 : A) := by rw [h, sq]
  have hzy : z * y = ((q : R) ^ 2) • (y * z) - ((q : R) * qH q) • (1 : A) := by
    have h := congrArg (fun w : A => (q : R) • w) hyz
    simp only [smul_sub, smul_smul, hqq, one_smul] at h
    calc
      z * y = ((q : R) * (q : R)) • (y * z) - (((q : R) * (q : R)) • (y * z) - z * y) := by abel
      _ = ((q : R) ^ 2) • (y * z) - ((q : R) * qH q) • (1 : A) := by rw [h, sq]
  have hzx_eq : z * x = (((q⁻¹ : Rˣ) : R) ^ 2) • (x * z) +
      (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A) := by
    have h := congrArg (fun w : A => ((q⁻¹ : Rˣ) : R) • w) hzx
    simp only [smul_sub, smul_smul, mul_comm (((q⁻¹ : Rˣ) : R)) (q : R), hqq, one_smul] at h
    calc
      z * x = (z * x - (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (x * z)) +
          (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) • (x * z) := by abel
      _ = (((q⁻¹ : Rˣ) : R) ^ 2) • (x * z) + (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A) := by
          rw [h, ← sq, add_comm]
  have hq2qi2 : (((q⁻¹ : Rˣ) : R) ^ 2) * ((q : R) ^ 2) = 1 := by
    linear_combination (((q⁻¹ : Rˣ) : R) * (q : R) + 1) * hqq
  have c1 : ((q⁻¹ : Rˣ) : R) * ((q : R) ^ 2) = (q : R) := by linear_combination (q : R) * hqq
  have c2 : ((q⁻¹ : Rˣ) : R) * ((q : R) * qH q) = qH q := by linear_combination qH q * hqq
  have c3 : (q : R) * (((q⁻¹ : Rˣ) : R) ^ 2) = ((q⁻¹ : Rˣ) : R) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * hqq
  have c4 : (q : R) * (((q⁻¹ : Rˣ) : R) * qH q) = qH q := by linear_combination qH q * hqq
  refine ⟨?_, ?_, ?_⟩
  · -- Commutation with x:
    have hxyzx : x * (y * (z * x)) = x * (x * (y * z)) -
        (((q⁻¹ : Rˣ) : R) * qH q) • (x * z) +
        (((q⁻¹ : Rˣ) : R) * qH q) • (x * y) := by
      calc
        x * (y * (z * x))
            = x * (y * ((((q⁻¹ : Rˣ) : R) ^ 2) • (x * z) +
                (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A))) := by rw [hzx_eq]
        _ = (((q⁻¹ : Rˣ) : R) ^ 2) • (x * ((y * x) * z)) +
              (((q⁻¹ : Rˣ) : R) * qH q) • (x * y) := by
              simp only [mul_add, Algebra.mul_smul_comm, mul_one, mul_assoc]
        _ = (((q⁻¹ : Rˣ) : R) ^ 2) •
              (x * ((((q : R) ^ 2) • (x * y) - ((q : R) * qH q) • (1 : A)) * z)) +
              (((q⁻¹ : Rˣ) : R) * qH q) • (x * y) := by rw [hyx]
        _ = x * (x * (y * z)) - (((q⁻¹ : Rˣ) : R) * qH q) • (x * z) +
              (((q⁻¹ : Rˣ) : R) * qH q) • (x * y) := by
              simp only [sub_mul, mul_sub, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
                one_mul, smul_sub, smul_smul, hq2qi2, one_smul, mul_assoc]
              rw [show (((q⁻¹ : Rˣ) : R) ^ 2 * ((q : R) * qH q)) = ((q⁻¹ : Rˣ) : R) * qH q by
                linear_combination (((q⁻¹ : Rˣ) : R) * qH q) * hqq]
    apply sub_eq_zero.mp
    unfold equitableCasimir
    simp only [sub_mul, add_mul, mul_sub, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
      mul_assoc]
    rw [hxyzx, hyx, hzx_eq]
    simp only [smul_sub, smul_add, smul_smul, c1, c2, c3, c4]
    have hc_xy : (q : R) • (x * y) - qH q • (x * y) = ((q⁻¹ : Rˣ) : R) • (x * y) := by
      rw [← sub_smul]; congr 1; unfold qH; ring
    have hc_xz : ((q⁻¹ : Rˣ) : R) • (x * z) + qH q • (x * z) = (q : R) • (x * z) := by
      rw [← add_smul]; congr 1; unfold qH; ring
    calc
      (q : R) • (x * x) + ((q : R) • (x * y) - qH q • (1 : A)) +
          (((q⁻¹ : Rˣ) : R) • (x * z) + qH q • (1 : A)) -
          ((q : R) • (x * (x * (y * z))) - qH q • (x * z) + qH q • (x * y)) -
          ((q : R) • (x * x) + ((q⁻¹ : Rˣ) : R) • (x * y) + (q : R) • (x * z) -
            (q : R) • (x * (x * (y * z))))
          = ((q : R) • (x * y) - qH q • (x * y) - ((q⁻¹ : Rˣ) : R) • (x * y)) +
              (((q⁻¹ : Rˣ) : R) • (x * z) + qH q • (x * z) - (q : R) • (x * z)) := by abel
      _ = 0 := by rw [hc_xy, hc_xz, sub_self, sub_self, add_zero]
  · -- Commutation with y:
    have hcoef : (q : R) * qH q = (q : R) ^ 2 - 1 := by
      unfold qH; linear_combination -hqq
    have hdiff_y : x * (y * (z * y)) - y * (x * (y * z)) =
        ((q : R) ^ 2 - 1) • (y * z) - ((q : R) ^ 2 - 1) • (x * y) := by
      have lhs1 : x * (y * (z * y)) = ((q : R) ^ 2) • (x * (y * (y * z))) -
          ((q : R) * qH q) • (x * y) := by
        calc
          x * (y * (z * y))
              = x * (y * (((q : R) ^ 2) • (y * z) - ((q : R) * qH q) • (1 : A))) := by rw [hzy]
          _ = ((q : R) ^ 2) • (x * (y * (y * z))) - ((q : R) * qH q) • (x * y) := by
                simp only [mul_sub, Algebra.mul_smul_comm, mul_one]
      have rhs1 : y * (x * (y * z)) = ((q : R) ^ 2) • (x * (y * (y * z))) -
          ((q : R) * qH q) • (y * z) := by
        calc
          y * (x * (y * z)) = (y * x) * (y * z) := by simp [mul_assoc]
          _ = (((q : R) ^ 2) • (x * y) - ((q : R) * qH q) • (1 : A)) * (y * z) := by rw [hyx]
          _ = ((q : R) ^ 2) • (x * (y * (y * z))) - ((q : R) * qH q) • (y * z) := by
                simp only [sub_mul, Algebra.smul_mul_assoc, one_mul, mul_assoc]
      rw [lhs1, rhs1, hcoef]
      abel
    apply sub_eq_zero.mp
    unfold equitableCasimir
    have hexp : ((q : R) • x + ((q⁻¹ : Rˣ) : R) • y + (q : R) • z - (q : R) • (x * y * z)) * y -
        y * ((q : R) • x + ((q⁻¹ : Rˣ) : R) • y + (q : R) • z - (q : R) • (x * y * z)) =
        (q : R) • (x * y - y * x) + (q : R) • (z * y - y * z) -
        (q : R) • (x * (y * (z * y)) - y * (x * (y * z))) := by
      simp only [sub_mul, add_mul, mul_sub, mul_add, Algebra.smul_mul_assoc,
        Algebra.mul_smul_comm, mul_assoc, smul_sub]
      abel
    rw [hexp, hdiff_y, hyx, hzy, hcoef]
    simp only [smul_sub, sub_smul, one_smul]
    abel
  · -- Commutation with z:
    have hxyzz : z * (x * (y * z)) = x * (y * (z * z)) +
        (((q⁻¹ : Rˣ) : R) * qH q) • (y * z) -
        (((q⁻¹ : Rˣ) : R) * qH q) • (x * z) := by
      calc
        z * (x * (y * z)) = (z * x) * (y * z) := by simp [mul_assoc]
        _ = ((((q⁻¹ : Rˣ) : R) ^ 2) • (x * z) + (((q⁻¹ : Rˣ) : R) * qH q) • (1 : A)) *
              (y * z) := by rw [hzx_eq]
        _ = (((q⁻¹ : Rˣ) : R) ^ 2) • (x * ((z * y) * z)) +
              (((q⁻¹ : Rˣ) : R) * qH q) • (y * z) := by
              simp only [add_mul, Algebra.smul_mul_assoc, one_mul, mul_assoc]
        _ = (((q⁻¹ : Rˣ) : R) ^ 2) •
              (x * ((((q : R) ^ 2) • (y * z) - ((q : R) * qH q) • (1 : A)) * z)) +
              (((q⁻¹ : Rˣ) : R) * qH q) • (y * z) := by rw [hzy]
        _ = x * (y * (z * z)) + (((q⁻¹ : Rˣ) : R) * qH q) • (y * z) -
              (((q⁻¹ : Rˣ) : R) * qH q) • (x * z) := by
              simp only [sub_mul, mul_sub, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
                one_mul, smul_sub, smul_smul, hq2qi2, one_smul, mul_assoc]
              rw [show (((q⁻¹ : Rˣ) : R) ^ 2 * ((q : R) * qH q)) = ((q⁻¹ : Rˣ) : R) * qH q by
                linear_combination (((q⁻¹ : Rˣ) : R) * qH q) * hqq]
              abel
    have hd1 : (q : R) • (x * z - z * x) = qH q • (x * z) - qH q • (1 : A) := by
      rw [hzx_eq]
      simp only [smul_sub, smul_add, smul_smul, c3, c4]
      have hqsub : (q : R) • (x * z) - ((q⁻¹ : Rˣ) : R) • (x * z) = qH q • (x * z) := by
        rw [← sub_smul]; rfl
      calc
        (q : R) • (x * z) - (((q⁻¹ : Rˣ) : R) • (x * z) + qH q • (1 : A))
            = ((q : R) • (x * z) - ((q⁻¹ : Rˣ) : R) • (x * z)) - qH q • (1 : A) := by abel
        _ = qH q • (x * z) - qH q • (1 : A) := by rw [hqsub]
    have hd2 : ((q⁻¹ : Rˣ) : R) • (y * z - z * y) = -(qH q • (y * z)) + qH q • (1 : A) := by
      have hqsub : ((q⁻¹ : Rˣ) : R) • (y * z) - (q : R) • (y * z) = -(qH q • (y * z)) := by
        rw [← sub_smul, ← neg_smul]; congr 1; unfold qH; ring
      calc
        ((q⁻¹ : Rˣ) : R) • (y * z - z * y)
            = (((q⁻¹ : Rˣ) : R) • (y * z) - (q : R) • (y * z)) +
                ((q : R) • (y * z) - ((q⁻¹ : Rˣ) : R) • (z * y)) := by
              simp only [smul_sub]; abel
        _ = -(qH q • (y * z)) + qH q • (1 : A) := by rw [hqsub, hyz]
    have hd3 : (q : R) • (z * (x * (y * z)) - x * (y * (z * z))) =
        qH q • (y * z) - qH q • (x * z) := by
      rw [hxyzz]
      have hsub : x * (y * (z * z)) + (((q⁻¹ : Rˣ) : R) * qH q) • (y * z) -
          (((q⁻¹ : Rˣ) : R) * qH q) • (x * z) - x * (y * (z * z)) =
          (((q⁻¹ : Rˣ) : R) * qH q) • (y * z) - (((q⁻¹ : Rˣ) : R) * qH q) • (x * z) := by abel
      rw [hsub, smul_sub, smul_smul, smul_smul, c4]
    apply sub_eq_zero.mp
    unfold equitableCasimir
    have hexp : ((q : R) • x + ((q⁻¹ : Rˣ) : R) • y + (q : R) • z - (q : R) • (x * y * z)) * z -
        z * ((q : R) • x + ((q⁻¹ : Rˣ) : R) • y + (q : R) • z - (q : R) • (x * y * z)) =
        (q : R) • (x * z - z * x) + ((q⁻¹ : Rˣ) : R) • (y * z - z * y) +
        (q : R) • (z * (x * (y * z)) - x * (y * (z * z))) := by
      simp only [sub_mul, add_mul, mul_sub, mul_add, Algebra.smul_mul_assoc,
        Algebra.mul_smul_comm, mul_assoc, smul_sub]
      abel
    rw [hexp, hd1, hd2, hd3]
    abel

/-- Equitable presentation of $U_q(\mathfrak{sl}_2)$ (`Ito–Terwilliger–Weng 2006`) over `[CommRing R]`. -/
structure UqSl2EquitableRep (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) where
  x : A
  y : A
  yInv : A
  z : A
  y_mul_inv : y * yInv = 1
  inv_mul_y : yInv * y = 1
  eq_xy : EquitablePair R q x y
  eq_yz : EquitablePair R q y z
  eq_zx : EquitablePair R q z x

/-- Opposite-edge cubic $q$-Serre ($q$-Onsager / $\mathcal{A}_q$) pair representation. -/
structure QOnsagerPairRep (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) where
  u : A
  v : A
  serre_uv : QSerreCubic R q u v
  serre_vu : QSerreCubic R q v u

/-- Equitable butterfly presentation of the $U_q(\mathfrak{sl}_2)$ loop algebra $U_q(L(\mathfrak{sl}_2))$
(`Ito–Terwilliger 2007`, Theorem 8.2) on the `5` undirected edges of two butterfly faces sharing
a hinge edge (`x₀ * x₁ = 1`). -/
structure UqLoopSl2EquitableRep (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) where
  x₀ : A
  x₁ : A
  y₀ : A
  z₀ : A
  y₁ : A
  z₁ : A
  hinge_01 : x₀ * x₁ = 1
  hinge_10 : x₁ * x₀ = 1
  eq_xy0 : EquitablePair R q x₀ y₀
  eq_yz0 : EquitablePair R q y₀ z₀
  eq_zx0 : EquitablePair R q z₀ x₀
  eq_xy1 : EquitablePair R q x₁ y₁
  eq_yz1 : EquitablePair R q y₁ z₁
  eq_zx1 : EquitablePair R q z₁ x₁
  eq_z0y1 : EquitablePair R q z₀ y₁
  eq_z1y0 : EquitablePair R q z₁ y₀
  serre_y01 : QSerreCubic R q y₀ y₁
  serre_y10 : QSerreCubic R q y₁ y₀
  serre_z01 : QSerreCubic R q z₀ z₁
  serre_z10 : QSerreCubic R q z₁ z₀

/-- **Ito–Terwilliger $q$-Tetrahedron Algebra Representation ($\boxtimes_q$, Definition 6.1)**
over any `[CommRing R]` with `q : Rˣ`. -/
structure QTetAlgebraRep (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) where
  /-- Standard generators `x i j` (meaningful on the 8 pairs `j - i ∈ {1, 2}` in `Fin 4`). -/
  x : Fin 4 → Fin 4 → A
  /-- (i) Antipodal inversion `x_{ij} x_{ji} = 1` for `j - i = 2`. -/
  inv_antipodal : ∀ i j : Fin 4, j - i = 2 → x i j * x j i = 1
  /-- (ii) Twelve cleared equitable face relations across the four tetrahedral faces. -/
  equitable_face : ∀ i j k : Fin 4,
    ((j - i = 1 ∧ k - j = 1) ∨ (j - i = 1 ∧ k - j = 2) ∨ (j - i = 2 ∧ k - j = 1)) →
    EquitablePair R q (x i j) (x j k)
  /-- (iii) Four opposite-edge cubic $q$-Serre ($q$-Onsager) relations. -/
  serre_hinge : ∀ i : Fin 4, QSerreCubic R q (x i (i + 1)) (x (i + 2) (i + 3))

/-- **3a. Cyclic `ℤ₄` Shift (`ρ^4 = 1`) & Sign-Flip (`x_{ij} ↦ -x_{ij}`) Automorphisms of $\boxtimes_q$.** -/
def QTetAlgebraRep.shift {A : Type*} [Ring A] [Algebra R A] {q : Rˣ}
    (rep : QTetAlgebraRep R A q) : QTetAlgebraRep R A q where
  x i j := rep.x (i + 1) (j + 1)
  inv_antipodal i j hij := rep.inv_antipodal (i + 1) (j + 1) (by decide +revert)
  equitable_face i j k h := rep.equitable_face (i + 1) (j + 1) (k + 1) (by decide +revert)
  serre_hinge i := by
    have h1 : i + 1 + 1 = i + 1 + 1 := rfl
    have h2 : i + 1 + 2 = i + 2 + 1 := by decide +revert
    have h3 : i + 1 + 3 = i + 3 + 1 := by decide +revert
    have hs := rep.serre_hinge (i + 1)
    rw [h2, h3] at hs
    exact hs

def QTetAlgebraRep.negate {A : Type*} [Ring A] [Algebra R A] {q : Rˣ}
    (rep : QTetAlgebraRep R A q) : QTetAlgebraRep R A q where
  x i j := -rep.x i j
  inv_antipodal i j hij := by simp [rep.inv_antipodal i j hij]
  equitable_face i j k h := by
    have hf := rep.equitable_face i j k h
    unfold EquitablePair at hf ⊢
    simpa [neg_mul_neg] using hf
  serre_hinge i := by
    have hs := rep.serre_hinge i
    unfold QSerreCubic at hs ⊢
    have hneg : (-rep.x i (i + 1)) ^ 3 * (-rep.x (i + 2) (i + 3)) -
        qThree q • ((-rep.x i (i + 1)) ^ 2 * (-rep.x (i + 2) (i + 3)) * (-rep.x i (i + 1))) +
        qThree q • ((-rep.x i (i + 1)) * (-rep.x (i + 2) (i + 3)) * (-rep.x i (i + 1)) ^ 2) -
        (-rep.x (i + 2) (i + 3)) * (-rep.x i (i + 1)) ^ 3 =
        rep.x i (i + 1) ^ 3 * rep.x (i + 2) (i + 3) -
        qThree q • (rep.x i (i + 1) ^ 2 * rep.x (i + 2) (i + 3) * rep.x i (i + 1)) +
        qThree q • (rep.x i (i + 1) * rep.x (i + 2) (i + 3) * rep.x i (i + 1) ^ 2) -
        rep.x (i + 2) (i + 3) * rep.x i (i + 1) ^ 3 := by
      simp only [Odd.neg_pow (by decide : Odd 3), Even.neg_pow (by decide : Even 2),
        neg_mul, mul_neg, neg_neg]
    rw [hneg, hs]

/-- **3b. Four-Face Equitable $U_q(\mathfrak{sl}_2)$ Restrictions (`Ito–Terwilliger` Prop. 7.4 / Miki Lemma 4.5).** -/
def QTetAlgebraRep.restrictToFaceUqSl2 {A : Type*} [Ring A] [Algebra R A] {q : Rˣ}
    (rep : QTetAlgebraRep R A q) (i : Fin 4) : UqSl2EquitableRep R A q where
  x := rep.x (i + 2) (i + 3)
  y := rep.x (i + 3) (i + 1)
  yInv := rep.x (i + 1) (i + 3)
  z := rep.x (i + 1) (i + 2)
  y_mul_inv := rep.inv_antipodal (i + 3) (i + 1) (by decide +revert)
  inv_mul_y := rep.inv_antipodal (i + 1) (i + 3) (by decide +revert)
  eq_xy := rep.equitable_face (i + 2) (i + 3) (i + 1) (by decide +revert)
  eq_yz := rep.equitable_face (i + 3) (i + 1) (i + 2) (by decide +revert)
  eq_zx := rep.equitable_face (i + 1) (i + 2) (i + 3) (by decide +revert)

/-- **3c. Opposite-Edge $q$-Onsager Pair Restriction (`Ito–Terwilliger` Prop. 9.3).** -/
def QTetAlgebraRep.restrictToOppositeHingeOnsager {A : Type*} [Ring A] [Algebra R A] {q : Rˣ}
    (rep : QTetAlgebraRep R A q) (i : Fin 4) : QOnsagerPairRep R A q where
  u := rep.x i (i + 1)
  v := rep.x (i + 2) (i + 3)
  serre_uv := rep.serre_hinge i
  serre_vu := by
    have h0 : i + 2 + 1 = i + 3 := by decide +revert
    have h1 : i + 2 + 2 = i := by decide +revert
    have h2 : i + 2 + 3 = i + 1 := by decide +revert
    have h := rep.serre_hinge (i + 2)
    rw [h0, h1, h2] at h
    exact h

/-- **3d. Five-of-Six Edge Hinge-Fold Restriction to $U_q(L(\mathfrak{sl}_2))$ (`Ito–Terwilliger` Prop. 8.3).**
Dropping the 6th collapsed spine edge `{i + 1, i + 3}` across hinge `{i, i + 2}` retains a
closed 5-edge equitable presentation of the quantum loop algebra $U_q(L(\mathfrak{sl}_2))$ on
the two butterfly faces `[i, i+1, i+2]` and `[i, i+2, i+3]`. -/
def QTetAlgebraRep.restrictToButterflyLoop {A : Type*} [Ring A] [Algebra R A] {q : Rˣ}
    (rep : QTetAlgebraRep R A q) (i : Fin 4) : UqLoopSl2EquitableRep R A q where
  x₀ := rep.x (i + 2) i
  x₁ := rep.x i (i + 2)
  y₀ := rep.x i (i + 1)
  z₀ := rep.x (i + 1) (i + 2)
  y₁ := rep.x (i + 2) (i + 3)
  z₁ := rep.x (i + 3) i
  hinge_01 := rep.inv_antipodal (i + 2) i (by decide +revert)
  hinge_10 := rep.inv_antipodal i (i + 2) (by decide +revert)
  eq_xy0 := rep.equitable_face (i + 2) i (i + 1) (by decide +revert)
  eq_yz0 := rep.equitable_face i (i + 1) (i + 2) (by decide +revert)
  eq_zx0 := rep.equitable_face (i + 1) (i + 2) i (by decide +revert)
  eq_xy1 := rep.equitable_face i (i + 2) (i + 3) (by decide +revert)
  eq_yz1 := rep.equitable_face (i + 2) (i + 3) i (by decide +revert)
  eq_zx1 := rep.equitable_face (i + 3) i (i + 2) (by decide +revert)
  eq_z0y1 := rep.equitable_face (i + 1) (i + 2) (i + 3) (by decide +revert)
  eq_z1y0 := rep.equitable_face (i + 3) i (i + 1) (by decide +revert)
  serre_y01 := rep.serre_hinge i
  serre_y10 := (rep.restrictToOppositeHingeOnsager i).serre_vu
  serre_z01 := by
    have h1 : i + 1 + 1 = i + 2 := by decide +revert
    have h2 : i + 1 + 2 = i + 3 := by decide +revert
    have h3 : i + 1 + 3 = i := by decide +revert
    have h := rep.serre_hinge (i + 1)
    rw [h1, h2, h3] at h
    exact h
  serre_z10 := by
    have h1 : i + 3 + 1 = i := by decide +revert
    have h2 : i + 3 + 2 = i + 1 := by decide +revert
    have h3 : i + 3 + 3 = i + 2 := by decide +revert
    have h := rep.serre_hinge (i + 3)
    rw [h1, h2, h3] at h
    exact h

/-- Combinatorial edge count of the butterfly restriction: the 6 loop generators
`(x₀, x₁, y₀, z₀, y₁, z₁)` touch exactly `5` undirected edges of `K₄`, omitting solely `{i+1, i+3}`. -/
theorem butterflyLoop_uses_five_of_six_edges (i : Fin 4) :
    let edges : Finset (Sym2 (Fin 4)) :=
      {s(i, i + 2), s(i, i + 1), s(i + 1, i + 2), s(i + 2, i + 3), s(i + 3, i)}
    edges.card = 5 ∧ s(i + 1, i + 3) ∉ edges := by
  decide +revert

/-! ## §4. Explicit `[CommRing R]` Spin-$1/2$ ($d = 1$) Evaluation Module $\mathbf{V}_1(t)$ & $q$-Racah Leonard Pair -/

/-- Universal Cayley–Hamilton $q$-Serre lemma: any element `U` in an `R`-algebra `A` satisfying
`U² = (q + q⁻¹) • U - 1` automatically satisfies `QSerreCubic R q U V` for **every** `V : A`. -/
theorem qSerreCubic_of_cayley_two {A : Type*} [Ring A] [Algebra R A]
    (q : Rˣ) (U V : A)
    (hU : U ^ 2 = ((q : R) + ((q⁻¹ : Rˣ) : R)) • U - 1) :
    QSerreCubic R q U V := by
  set s : R := (q : R) + ((q⁻¹ : Rˣ) : R)
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hq3 : qThree q = s ^ 2 - 1 := by
    unfold qThree; dsimp [s]; linear_combination -2 * hqq
  have hU3 : U ^ 3 = (s ^ 2 - 1) • U - s • (1 : A) := by
    calc
      U ^ 3 = U * U ^ 2 := by rw [pow_succ', sq]
      _ = U * (s • U - 1) := by rw [hU]
      _ = s • U ^ 2 - U := by simp only [mul_sub, Algebra.mul_smul_comm, mul_one, sq]
      _ = s • (s • U - 1) - U := by rw [hU]
      _ = (s ^ 2 - 1) • U - s • (1 : A) := by
            simp only [smul_sub, smul_smul, sub_smul, one_smul, sq]
            abel
  unfold QSerreCubic
  rw [hU3, hU, hq3]
  simp only [sub_mul, mul_sub, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
    one_mul, mul_one, smul_sub, smul_smul, mul_assoc]
  abel

/-- Explicit `2 × 2` matrices of the spin-$1/2$ ($d = 1$) Ito–Rosengren–Terwilliger evaluation
module $\mathbf{V}_1(t)$ in basis `[0, 1, 2, 3]` over any `[CommRing R]`, given `q, t, u : Rˣ`
with `(1 - t) * u = 1`. -/
def evalModV1Mat (q t u : Rˣ) (a b : Fin 4) : Matrix (Fin 2) (Fin 2) R :=
  let qr : R := q
  let qi : R := (q⁻¹ : Rˣ)
  let tr : R := t
  let ti : R := (t⁻¹ : Rˣ)
  let ur : R := u
  fun r c =>
    match a.val, b.val with
    | 0, 1 =>
        if r.val = 0 then (if c.val = 0 then qi - (qi - qr) * ti else (qi - qr) * ti)
        else (if c.val = 0 then (qi - qr) * (1 - ti) else qr + (qi - qr) * ti)
    | 1, 2 =>
        if r.val = 0 then (if c.val = 0 then qi else qr - qi)
        else (if c.val = 0 then 0 else qr)
    | 2, 3 =>
        if r.val = 0 then (if c.val = 0 then qr else 0)
        else (if c.val = 0 then 0 else qi)
    | 3, 0 =>
        if r.val = 0 then (if c.val = 0 then qi else 0)
        else (if c.val = 0 then (qi - qr) * (1 - tr) else qr)
    | 0, 2 =>
        if r.val = 0 then (if c.val = 0 then qi else (qr - qi) * ur)
        else (if c.val = 0 then 0 else qr)
    | 2, 0 =>
        if r.val = 0 then (if c.val = 0 then qr else -(qr - qi) * ur)
        else (if c.val = 0 then 0 else qi)
    | 1, 3 =>
        if r.val = 0 then (if c.val = 0 then qr else 0)
        else (if c.val = 0 then qr - qi else qi)
    | 3, 1 =>
        if r.val = 0 then (if c.val = 0 then qi else 0)
        else (if c.val = 0 then qi - qr else qr)
    | _, _ => 0

omit [CommRing R] in
private lemma mat2_eq_iff {M N : Matrix (Fin 2) (Fin 2) R} :
    M = N ↔ M 0 0 = N 0 0 ∧ M 0 1 = N 0 1 ∧ M 1 0 = N 1 0 ∧ M 1 1 = N 1 1 := by
  constructor
  · intro h; subst h; exact ⟨rfl, rfl, rfl, rfl⟩
  · rintro ⟨h00, h01, h10, h11⟩
    ext i j
    fin_cases i <;> fin_cases j
    · exact h00
    · exact h01
    · exact h10
    · exact h11

private lemma mat2_one_entries :
    (1 : Matrix (Fin 2) (Fin 2) R) 0 0 = 1 ∧
    (1 : Matrix (Fin 2) (Fin 2) R) 0 1 = 0 ∧
    (1 : Matrix (Fin 2) (Fin 2) R) 1 0 = 0 ∧
    (1 : Matrix (Fin 2) (Fin 2) R) 1 1 = 1 :=
  ⟨Matrix.one_apply_eq 0,
   Matrix.one_apply_ne (by decide),
   Matrix.one_apply_ne (by decide),
   Matrix.one_apply_eq 1⟩

/-- **4a. Explicit `0-sorry` `[CommRing R]` Proof that $\mathbf{V}_1(t)$ Satisfies All Defining
Relations of $\boxtimes_q$ (`Ito–Rosengren–Terwilliger` Proposition 10.2, $d = 1$).** -/
def evalModV1 (q t u : Rˣ) (hu : (1 - (t : R)) * (u : R) = 1) :
    QTetAlgebraRep R (Matrix (Fin 2) (Fin 2) R) q where
  x := evalModV1Mat q t u
  inv_antipodal i j hij := by
    have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    obtain ⟨h1_00, h1_01, h1_10, h1_11⟩ := (mat2_one_entries (R := R))
    fin_cases i <;> fin_cases j <;>
      (try exact absurd hij (by decide)) <;>
      · rw [mat2_eq_iff, h1_00, h1_01, h1_10, h1_11]
        simp only [Matrix.mul_apply, Fin.sum_univ_two]
        dsimp only [evalModV1Mat, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
        simp only [↓reduceIte, one_ne_zero]
        exact ⟨by linear_combination hqq, by ring, by ring, by linear_combination hqq⟩
  equitable_face i j k hcond := by
    set qr : R := (q : R)
    set qi : R := ((q⁻¹ : Rˣ) : R)
    set tr : R := (t : R)
    set ti : R := ((t⁻¹ : Rˣ) : R)
    set ur : R := (u : R)
    have hqq : qr * qi = 1 := Units.mul_inv q
    have htt : tr * ti = 1 := Units.mul_inv t
    have htiu : ti * ur - ti - ur = 0 := by linear_combination ur * htt + ti * hu
    obtain ⟨h1_00, h1_01, h1_10, h1_11⟩ := (mat2_one_entries (R := R))
    unfold EquitablePair
    rw [Algebra.algebraMap_eq_smul_one]
    fin_cases i <;> fin_cases j <;> fin_cases k <;>
      (try exact absurd hcond (by decide))
    -- 9 of the 12 triples use only `hqq`:
    -- (0,1,2), (0,1,3), (0,2,3), (1,2,0), (1,2,3), (1,3,0), (2,3,0), (2,3,1), (3,1,2)
    · -- (0, 1, 2)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (0, 1, 3)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (0, 2, 3)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (1, 2, 0)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (1, 2, 3)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (1, 3, 0)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (2, 0, 1)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      refine ⟨?_, ?_, by ring, ?_⟩
      · linear_combination (2 * qr * ti * ur - 2 * qr * ti - 2 * qr * ur + qr -
          qi * ti * ur + qi * ti + qi * ur - qi) * hqq + (-qr ^ 3 + 2 * qr - qi) * htiu
      · linear_combination (-qr * ti * ur + qr * ti + qr * ur -
          qi * ti * ur + qi * ti + qi * ur) * hqq + (qr ^ 3 - qr + qi ^ 3 - qi) * htiu
      · linear_combination (qr * ti * ur - qr * ti - qr * ur + qr -
          2 * qi * ti * ur + 2 * qi * ti + 2 * qi * ur - qi) * hqq + (qr + qi ^ 3 - 2 * qi) * htiu
    · -- (2, 3, 0)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (2, 3, 1)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
    · -- (3, 0, 1)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      refine ⟨?_, by ring, ?_, ?_⟩
      · linear_combination (qr * tr * ti - 2 * qi * tr * ti + qi) * hqq +
          (qr + qi ^ 3 - 2 * qi) * htt
      · linear_combination (-qr * tr * ti + qr - qi * tr * ti + qi) * hqq +
          (qr ^ 3 - qr + qi ^ 3 - qi) * htt
      · linear_combination (2 * qr * tr * ti - qr - qi * tr * ti) * hqq +
          (-qr ^ 3 + 2 * qr - qi) * htt
    · -- (3, 0, 2)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      refine ⟨?_, by ring, by ring, ?_⟩
      · linear_combination (-qr * tr * ur + qr * ur + 2 * qi * tr * ur - 2 * qi * ur + qi) * hqq +
          (qr + qi ^ 3 - 2 * qi) * hu
      · linear_combination (-2 * qr * tr * ur + 2 * qr * ur - qr + qi * tr * ur - qi * ur) * hqq +
          (-qr ^ 3 + 2 * qr - qi) * hu
    · -- (3, 1, 2)
      rw [mat2_eq_iff]; simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply,
        Fin.sum_univ_two, smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
      dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
      simp only [↓reduceIte, one_ne_zero]
      exact ⟨by linear_combination (qr - qi) * hqq, by ring, by ring, by linear_combination (qr - qi) * hqq⟩
  serre_hinge i := by
    have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    obtain ⟨h1_00, h1_01, h1_10, h1_11⟩ := (mat2_one_entries (R := R))
    have hcayley : ∀ a b : Fin 4, b - a = 1 →
        evalModV1Mat q t u a b ^ 2 =
          ((q : R) + ((q⁻¹ : Rˣ) : R)) • evalModV1Mat q t u a b - 1 := by
      intro a b hab
      fin_cases a <;> fin_cases b <;>
        (try exact absurd hab (by decide)) <;>
        · rw [sq, mat2_eq_iff]
          simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.mul_apply, Fin.sum_univ_two,
            smul_eq_mul, h1_00, h1_01, h1_10, h1_11]
          dsimp only [evalModV1Mat, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
          simp only [↓reduceIte, one_ne_zero]
          exact ⟨by linear_combination -hqq, by ring, by ring, by linear_combination -hqq⟩
    exact qSerreCubic_of_cayley_two q _ _ (hcayley i (i + 1) (by decide +revert))

/-- **4b. Evaluation-Parameter Commutator Identity on $\mathbf{V}_1(t)$ (`irt2014` Lemma 10.4).** -/
theorem evalModV1_commutator_identity (q t u : Rˣ) :
    let X := evalModV1Mat q t u
    ((t : R) * qH q) • (X 0 1 - X 2 3) = X 3 0 * X 1 2 - X 1 2 * X 3 0 ∧
    (((t⁻¹ : Rˣ) : R) * qH q) • (X 1 2 - X 3 0) = X 0 1 * X 2 3 - X 2 3 * X 0 1 := by
  dsimp only
  have htt : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := Units.mul_inv t
  refine ⟨?_, ?_⟩
  · rw [mat2_eq_iff]
    simp only [Matrix.smul_apply, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two, smul_eq_mul]
    dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
    simp only [↓reduceIte, one_ne_zero]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) * htt
    · linear_combination -(((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) * htt
    · linear_combination (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) * htt
    · linear_combination -(((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) * htt
  · rw [mat2_eq_iff]
    simp only [Matrix.smul_apply, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two, smul_eq_mul]
    dsimp only [evalModV1Mat, qH, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.coe_ofNat_eq_mod, Nat.reduceMod]
    simp only [↓reduceIte, one_ne_zero]
    refine ⟨by ring, by ring, ?_, by ring⟩
    · linear_combination -(((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) * htt

/-- **4c. Finite Rank-2 ($d = 1$) $q$-Racah Leonard Overlap Self-Duality (`p_n(θ_m) = p*_m(θ*_n)`
for `n, m ∈ {0, 1}`) Over Any `[CommRing R]`.**
Under Terwilliger's standard normalization (`u_0` has coordinates `(1, 1)` so `b_0 + a_0 = θ_0`
and `b*_0 + a*_0 = θ*_0`), `p_n(θ_m) = p*_m(θ*_n)` holds for all `n, m ∈ {0, 1}` whenever the
cleared cross-ratio identity `a*_0 * (θ_1 - b_0) = a_0 * (θ*_1 - b*_0)` holds (`irt2014` §17). -/
theorem finite_d1_leonard_overlap_duality
    (a dualA : ℕ → Rˣ) (b c dualB dualC θ θstar : ℕ → R)
    (hseed_a : θ 0 - b 0 = (a 0 : R))
    (hseed_dual : θstar 0 - dualB 0 = (dualA 0 : R))
    (hcross : (dualA 0 : R) * (θ 1 - b 0) = (a 0 : R) * (θstar 1 - dualB 0)) :
    ∀ n m : Fin 2,
      QOU.MassEndomorphism.overlapColumn a b c (θ m.val) n.val =
        QOU.MassEndomorphism.overlapColumn dualA dualB dualC (θstar n.val) m.val := by
  intro n m
  fin_cases n <;> fin_cases m
  · rfl
  · dsimp only [Fin.isValue, Fin.val_zero, Fin.val_one, QOU.MassEndomorphism.overlapColumn]
    rw [hseed_dual, Units.inv_mul]
  · dsimp only [Fin.isValue, Fin.val_zero, Fin.val_one, QOU.MassEndomorphism.overlapColumn]
    rw [hseed_a, Units.inv_mul]
  · dsimp only [Fin.isValue, Fin.val_one, QOU.MassEndomorphism.overlapColumn]
    have hmul : (a 0 : R) * ((dualA 0 : R) * ((((a 0)⁻¹ : Rˣ) : R) * (θ 1 - b 0))) =
        (a 0 : R) * ((dualA 0 : R) * ((((dualA 0)⁻¹ : Rˣ) : R) * (θstar 1 - dualB 0))) := by
      have lhs_eq : (a 0 : R) * ((dualA 0 : R) * ((((a 0)⁻¹ : Rˣ) : R) * (θ 1 - b 0))) =
          (dualA 0 : R) * (θ 1 - b 0) := by
        calc
          (a 0 : R) * ((dualA 0 : R) * ((((a 0)⁻¹ : Rˣ) : R) * (θ 1 - b 0)))
              = ((a 0 : R) * (((a 0)⁻¹ : Rˣ) : R)) * ((dualA 0 : R) * (θ 1 - b 0)) := by ring
          _ = (dualA 0 : R) * (θ 1 - b 0) := by rw [Units.mul_inv, one_mul]
      have rhs_eq : (a 0 : R) * ((dualA 0 : R) * ((((dualA 0)⁻¹ : Rˣ) : R) * (θstar 1 - dualB 0))) =
          (a 0 : R) * (θstar 1 - dualB 0) := by
        calc
          (a 0 : R) * ((dualA 0 : R) * ((((dualA 0)⁻¹ : Rˣ) : R) * (θstar 1 - dualB 0)))
              = (a 0 : R) * (((dualA 0 : R) * (((dualA 0)⁻¹ : Rˣ) : R)) * (θstar 1 - dualB 0)) := by ring
          _ = (a 0 : R) * (θstar 1 - dualB 0) := by rw [Units.mul_inv, one_mul]
      rw [lhs_eq, rhs_eq, hcross]
    exact (Units.mul_right_inj (dualA 0)).mp ((Units.mul_right_inj (a 0)).mp hmul)

end AlgebraicPresentation

end QOU.MassTheory.QTetrahedronAlgebra
