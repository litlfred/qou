import Mathlib.Algebra.Group.Commutator
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.Nuclear.PhotonVertexEigenphase

/-!
# Transfer matrices, the Lie algebra and the photon vertex

Owner ruling 2026-11-28 (thread "Relate transfer matrices to Lie algebra and photon",
card choice "Everything, plus Baxterised R(u)"). The photon is
`γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` (ruling 2026-11-18/20); write `V = σ₀σ₁⁻¹` for its
vertex and `h = q − q⁻¹`. This file proves five algebraic facts that place the QOU transfer
matrix and the photon vertex relative to a Lie algebra.

* **R1, `vertex_cube_eq_commutator`.** In any group whose two elements `a, b` satisfy the
  braid relation `aba = bab`, `(ab⁻¹)³ = a²b²a⁻²b⁻²`, the group commutator of the pure-braid
  generators `A₀₁ = a²`, `A₁₂ = b²`. So the Borromean word `V³` lies in the commutator
  subgroup of the pure braid group, and its leading term in Kohno's associated graded is the
  Lie bracket `[t₀₁, t₁₂]` (Kohno's theorem is cited, not proved here).
* **R2, `eq_of_braid_of_commutator_central`, `vertex_trivial_of_commutator_central`.** If
  `aba = bab` and the commutator `⁅a, b⁆` commutes with `b`, then `a = b`. Hence every
  map of `B₃` to a group of nilpotency class at most two sends the vertex `ab⁻¹` to `1`: the
  lower central series of `B₃` stops at step two, and the coefficient `φ₀₁` is invisible to
  every unipotent (Mal'cev) completion of the group algebra.
* **R3, `vertex_trace_classification`.** On the two-dimensional Hecke block, `det V = 1` and
  `tr V = −(1 + h²)` (`QOU.QBeta.PhotonVertexEigenphase`). Over an ordered field this puts `V`
  in the elliptic range `−2 < tr V` exactly when `h² < 1`, on the boundary `tr V = −2` exactly
  when `h² = 1`, and below `−2` exactly when `h² > 1`. For real `q > 0`, `h = 1` is the golden
  ratio. The Lie reading (an elliptic element of `SL₂(ℝ)` is `exp` of an element of `𝔰𝔩₂(ℝ)`,
  and an element of trace below `−2` is not) is standard and is not formalised here.
* **R4, `transfer_sq`, `transfer_pow_recurrence`.** The QOU transfer matrix `T = cσ + d` in an
  algebra with `σ² = hσ + 1` satisfies `T² = (ch + 2d)T − (d² + cdh − c²)`, so its powers obey a
  second-order linear difference equation.
* **E, `baxter_ybe`.** Jones's Baxterisation of a Hecke generator,
  `R(u) = (u − u⁻¹)σ + u⁻¹h`, which equals `uσ − u⁻¹σ⁻¹` because `σ⁻¹ = σ − h`
  (`baxter_eq`), satisfies the Yang–Baxter equation with spectral parameter:
  `R₀(u) R₁(uv) R₀(v) = R₁(v) R₀(uv) R₁(u)`.

No measured value enters any statement. R1 and R2 are group theory over any group; R4 and E
hold in any algebra over a commutative ring or field with the Hecke quadratic; only R3 uses an
order.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987)
Standard reference, not yet in the bibliography (bib verification pending: Crossref is
unreachable from this session): V. F. R. Jones, *Baxterization*, Int. J. Mod. Phys. B 4
(1990) 701-713.
-- Ref: [leitner2026] folio/quantum-observable-universe/mass-theory/transfer-matrix-operator.md
-/

set_option autoImplicit false

namespace QOU.TransferMatrixLie

/-! ## R1. The cube of the vertex is a commutator of pure-braid generators -/

section R1

variable {G : Type*} [Group G]

/-- **R1.** Under the braid relation `aba = bab`, `(ab⁻¹)³ = a²b²a⁻²b⁻²`. With `a = σ₀`,
`b = σ₁` this is `V³ = [A₀₁, A₁₂]`, `A₀₁ = σ₀²`, `A₁₂ = σ₁²`. -/
theorem vertex_cube_eq_commutator {a b : G} (h : a * b * a = b * a * b) :
    (a * b⁻¹) ^ 3 = a ^ 2 * b ^ 2 * a⁻¹ ^ 2 * b⁻¹ ^ 2 := by
  -- `D = aba = bab` conjugates `a` to `b` and back.
  obtain ⟨D, hD⟩ : ∃ D : G, D = a * b * a := ⟨_, rfl⟩
  have hDa : D * a = b * D := by
    rw [hD]
    calc a * b * a * a = (a * b * a) * a := rfl
      _ = (b * a * b) * a := by rw [h]
      _ = b * (a * b * a) := by group
  have hDb : D * b = a * D := by
    have : D * b = a * (b * a * b) := by rw [hD]; group
    rw [this, ← h, hD]
  have hia : ∀ w : G, D⁻¹ * (a * w) = b * (D⁻¹ * w) := by
    intro w
    calc D⁻¹ * (a * w) = D⁻¹ * (a * D) * (D⁻¹ * w) := by group
      _ = D⁻¹ * (D * b) * (D⁻¹ * w) := by rw [hDb]
      _ = b * (D⁻¹ * w) := by group
  have hib : ∀ w : G, D⁻¹ * (b * w) = a * (D⁻¹ * w) := by
    intro w
    calc D⁻¹ * (b * w) = D⁻¹ * (b * D) * (D⁻¹ * w) := by group
      _ = D⁻¹ * (D * a) * (D⁻¹ * w) := by rw [hDa]
      _ = a * (D⁻¹ * w) := by group
  have hia1 : D⁻¹ * a = b * D⁻¹ := by simpa using hia 1
  have hib1 : D⁻¹ * b = a * D⁻¹ := by simpa using hib 1
  have hbinv : b⁻¹ = a * (D⁻¹ * a) := by rw [hD]; group
  have hainv : a⁻¹ = b * (D⁻¹ * b) := by
    have hD' : D = b * a * b := by rw [hD, h]
    rw [hD']; group
  -- Both sides become a positive word times a power of `D⁻¹`.
  have lhs : (a * b⁻¹) ^ 3 = a * (a * (b * (b * (b * (a * (a * (a * (b * (D⁻¹ * (D⁻¹ * D⁻¹)))))))))) := by
    rw [pow_succ, pow_succ, pow_one, hbinv]
    simp only [mul_assoc, hia, hib, hia1]
  have rhs : a ^ 2 * b ^ 2 * a⁻¹ ^ 2 * b⁻¹ ^ 2
      = a * (a * (b * (b * (b * (a * (a * (b * (a * (b * (b * (a *
          (D⁻¹ * (D⁻¹ * (D⁻¹ * D⁻¹)))))))))))))) := by
    rw [sq, sq, sq, sq, hainv, hbinv]
    simp only [mul_assoc, hia, hib, hia1, hib1]
  rw [lhs, rhs]
  -- Cancel the common prefix `a a b b b a a`; what is left is `bab·ba = ab·D`.
  have key : b * (a * (b * (b * a))) = a * (b * D) := by
    rw [hD]
    calc b * (a * (b * (b * a))) = (b * a * b) * (b * a) := by group
      _ = (a * b * a) * (b * a) := by rw [h]
      _ = a * (b * (a * b * a)) := by group
  have key' : b * (a * (b * (b * (a * (D⁻¹ * (D⁻¹ * (D⁻¹ * D⁻¹)))))))
      = a * (b * (D⁻¹ * (D⁻¹ * D⁻¹))) := by
    calc b * (a * (b * (b * (a * (D⁻¹ * (D⁻¹ * (D⁻¹ * D⁻¹)))))))
        = (b * (a * (b * (b * a)))) * (D⁻¹ * (D⁻¹ * (D⁻¹ * D⁻¹))) := by group
      _ = (a * (b * D)) * (D⁻¹ * (D⁻¹ * (D⁻¹ * D⁻¹))) := by rw [key]
      _ = a * (b * (D⁻¹ * (D⁻¹ * D⁻¹))) := by group
  rw [key']

/-- **R1 in commutator notation.** `(ab⁻¹)³ = ⁅a², b²⁆`, with Mathlib's
`⁅x, y⁆ = x y x⁻¹ y⁻¹`. -/
theorem vertex_cube_eq_commutatorElement {a b : G} (h : a * b * a = b * a * b) :
    (a * b⁻¹) ^ 3 = ⁅a ^ 2, b ^ 2⁆ := by
  rw [vertex_cube_eq_commutator h, commutatorElement_def]
  group

end R1

/-! ## R2. The Lie algebra of `B₃` cannot see the vertex -/

section R2

variable {G : Type*} [Group G]

/-- **R2, core lemma.** If `aba = bab` and `c = ⁅a, b⁆` commutes with `b`, then
`a = b`. In particular `B₃` modulo the third term of its lower central series is abelian. -/
theorem eq_of_braid_of_commutator_central {a b : G} (h : a * b * a = b * a * b)
    (hb : Commute ⁅a, b⁆ b) : a = b := by
  set c := ⁅a, b⁆ with hc
  have hab : a * b = c * (b * a) := by rw [hc, commutatorElement_def]; group
  -- `aba = c·b·a·a` and `bab = b·c·b·a = c·b·b·a`.
  have h1 : a * b * a = c * (b * (a * a)) := by rw [hab]; group
  have h2 : b * a * b = c * (b * (b * a)) := by
    calc b * a * b = b * (a * b) := by group
      _ = b * (c * (b * a)) := by rw [hab]
      _ = (b * c) * (b * a) := by group
      _ = (c * b) * (b * a) := by rw [hb.eq]
      _ = c * (b * (b * a)) := by group
  have h3 : c * (b * (a * a)) = c * (b * (b * a)) := by rw [← h1, ← h2, h]
  have h4 : a * a = b * a := by
    have := mul_left_cancel (mul_left_cancel h3)
    exact this
  exact mul_right_cancel h4

/-- **R2.** For any map `f` of a group with two braid-related generators to a group in which
the commutator of their images is central (for instance any group of nilpotency class at most
two), the vertex `ab⁻¹` maps to `1`. -/
theorem vertex_trivial_of_commutator_central {H : Type*} [Group H] {a b : G}
    (h : a * b * a = b * a * b) (f : G →* H)
    (hb : Commute ⁅f a, f b⁆ (f b)) :
    f (a * b⁻¹) = 1 := by
  have hf : f a * f b * f a = f b * f a * f b := by
    simpa only [map_mul] using congrArg f h
  have := eq_of_braid_of_commutator_central hf hb
  rw [map_mul, map_inv, this, mul_inv_cancel]

end R2

/-! ## R3. Trace classification of the vertex on the two-dimensional block -/

section R3

open QOU.QBeta.PhotonVertexEigenphase

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **R3.** On the two-dimensional Hecke block (`det V = 1`, `tr V = −(1 + h²)`), the vertex
is elliptic, on the boundary, or beyond it according as `h² < 1`, `h² = 1`, `h² > 1`. -/
theorem vertex_trace_classification {h : K} (B : HeckeBlock h) :
    (vertex B).det = 1 ∧
    ((-2 < (vertex B).trace ↔ h ^ 2 < 1) ∧
     ((vertex B).trace = -2 ↔ h ^ 2 = 1) ∧
     ((vertex B).trace < -2 ↔ 1 < h ^ 2)) := by
  refine ⟨det_vertex B, ?_, ?_, ?_⟩ <;> rw [trace_vertex B]
  · constructor <;> intro hh <;> linarith
  · constructor <;> intro hh <;> linarith
  · constructor <;> intro hh <;> linarith

/-- **R3, upper side.** The trace of the vertex never exceeds `−1`, so it is never the trace
of a unipotent or of the identity. -/
theorem vertex_trace_le {h : K} (B : HeckeBlock h) : (vertex B).trace ≤ -1 := by
  rw [trace_vertex B]; nlinarith [sq_nonneg h]

/-- For `q > 0`, `h = q − q⁻¹ < 1` exactly when `q² < q + 1`, that is, below the golden ratio. -/
theorem h_lt_one_iff {q : K} (hq : 0 < q) : q - q⁻¹ < 1 ↔ q ^ 2 < q + 1 := by
  have hq' : q ≠ 0 := ne_of_gt hq
  have e : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
  rw [e, div_lt_one hq]
  constructor <;> intro hh <;> linarith

end R3

/-! ## R4. The transfer matrix as a second-order difference equation -/

section R4

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **R4, Cayley–Hamilton for the transfer matrix.** If `σ² = hσ + 1` then `T = cσ + d`
satisfies `T² = (ch + 2d)T − (d² + cdh − c²)`. -/
theorem transfer_sq {h c d : R} {σ : A} (H : σ * σ = h • σ + 1) :
    (c • σ + algebraMap R A d) * (c • σ + algebraMap R A d)
      = (c * h + 2 * d) • (c • σ + algebraMap R A d)
        - algebraMap R A (d ^ 2 + c * d * h - c ^ 2) := by
  simp only [Algebra.algebraMap_eq_smul_one, add_mul, mul_add, smul_mul_assoc,
    mul_smul_comm, one_mul, mul_one, H, smul_add, smul_smul]
  module

/-- **R4.** The powers `Tⁿ` of the transfer matrix obey the linear recurrence
`Tⁿ⁺² = (ch + 2d)Tⁿ⁺¹ − (d² + cdh − c²)Tⁿ`, whose characteristic roots are the Hecke
eigenvalues of `T`. -/
theorem transfer_pow_recurrence {h c d : R} {σ : A} (H : σ * σ = h • σ + 1) (n : ℕ) :
    (c • σ + algebraMap R A d) ^ (n + 2)
      = (c * h + 2 * d) • (c • σ + algebraMap R A d) ^ (n + 1)
        - (d ^ 2 + c * d * h - c ^ 2) • (c • σ + algebraMap R A d) ^ n := by
  have h2 := transfer_sq (c := c) (d := d) H
  set T := c • σ + algebraMap R A d
  calc T ^ (n + 2) = T ^ n * (T * T) := by rw [pow_add, sq]
    _ = T ^ n * ((c * h + 2 * d) • T - algebraMap R A (d ^ 2 + c * d * h - c ^ 2)) := by
        rw [h2]
    _ = (c * h + 2 * d) • T ^ (n + 1) - (d ^ 2 + c * d * h - c ^ 2) • T ^ n := by
        rw [mul_sub, mul_smul_comm, ← pow_succ, Algebra.algebraMap_eq_smul_one, mul_smul_comm,
          mul_one]

/-- **R4, the value of `T` under a character.** An `R`-algebra map `χ : A → R` sending `σ`
to `s` sends `T = cσ + d` to `cs + d`. -/
theorem transfer_char_value {c d s : R} {σ : A} (χ : A →ₐ[R] R) (hχ : χ σ = s) :
    χ (c • σ + algebraMap R A d) = c * s + d := by
  rw [map_add, map_smul, AlgHom.commutes, hχ, smul_eq_mul, Algebra.algebraMap_self,
    RingHom.id_apply]

/-- **R4, the character values are roots.** If a scalar `s` satisfies the Hecke quadratic
`s² = hs + 1` (as the value of `σ` under any character must), then `t = cs + d` is a root of
the characteristic polynomial `t² − (ch + 2d)t + (d² + cdh − c²)` of the recurrence. -/
theorem transfer_char_root {h c d s : R} (hs : s * s = h * s + 1) :
    (c * s + d) * (c * s + d)
      = (c * h + 2 * d) * (c * s + d) - (d ^ 2 + c * d * h - c ^ 2) := by
  linear_combination c ^ 2 * hs

/-- **R4, the two characteristic roots for `h = q − q⁻¹`.** For a unit `q`, the scalars `q`
and `−q⁻¹` both satisfy `s² = hs + 1`, and the two values `cq + d`, `d − cq⁻¹` have sum
`ch + 2d` and product `d² + cdh − c²`: they are the roots of the characteristic polynomial. -/
theorem transfer_char_roots (q : Rˣ) (c d : R) :
    ((q : R) * q = ((q : R) - (q⁻¹ : Rˣ)) * q + 1) ∧
    ((-((q⁻¹ : Rˣ) : R)) * (-((q⁻¹ : Rˣ) : R))
        = ((q : R) - (q⁻¹ : Rˣ)) * (-((q⁻¹ : Rˣ) : R)) + 1) ∧
    ((c * q + d) + (d - c * (q⁻¹ : Rˣ)) = c * ((q : R) - (q⁻¹ : Rˣ)) + 2 * d) ∧
    ((c * q + d) * (d - c * (q⁻¹ : Rˣ))
        = d ^ 2 + c * d * ((q : R) - (q⁻¹ : Rˣ)) - c ^ 2) := by
  have hu : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hu
  · linear_combination hu
  · ring
  · linear_combination (-c ^ 2) * hu

/-- **`prop:transfer-matrix-difference-equation`, bundled.** For `σ` with `σ² = hσ + 1` in an
`R`-algebra and `T = cσ + d`: the quadratic `T² = (ch + 2d)T − (d² + cdh − c²)`, the
second-order recurrence for every `n`, and, when `h = q − q⁻¹` for a unit `q`, the fact that
`cq + d` and `d − cq⁻¹` (the values of `T` at `σ ↦ q` and `σ ↦ −q⁻¹`) have the sum and product
of the characteristic roots. -/
theorem transfer_matrix_difference_equation {h c d : R} {σ : A} (H : σ * σ = h • σ + 1) :
    ((c • σ + algebraMap R A d) * (c • σ + algebraMap R A d)
        = (c * h + 2 * d) • (c • σ + algebraMap R A d)
          - algebraMap R A (d ^ 2 + c * d * h - c ^ 2)) ∧
    (∀ n : ℕ, (c • σ + algebraMap R A d) ^ (n + 2)
        = (c * h + 2 * d) • (c • σ + algebraMap R A d) ^ (n + 1)
          - (d ^ 2 + c * d * h - c ^ 2) • (c • σ + algebraMap R A d) ^ n) ∧
    (∀ q : Rˣ, h = (q : R) - (q⁻¹ : Rˣ) →
        (c * q + d) + (d - c * (q⁻¹ : Rˣ)) = c * h + 2 * d ∧
        (c * q + d) * (d - c * (q⁻¹ : Rˣ)) = d ^ 2 + c * d * h - c ^ 2) := by
  refine ⟨transfer_sq H, fun n => transfer_pow_recurrence H n, fun q hq => ?_⟩
  obtain ⟨-, -, h3, h4⟩ := transfer_char_roots q c d
  subst hq
  exact ⟨h3, h4⟩

end R4

/-! ## E. Jones's Baxterisation: the spectral Yang–Baxter equation -/

section Baxter

variable {K A : Type*} [Field K] [Ring A] [Algebra K A]

/-- The Baxterised Hecke generator `R(u) = (u − u⁻¹)σ + u⁻¹h`. -/
def baxter (h u : K) (σ : A) : A := (u - u⁻¹) • σ + (u⁻¹ * h) • (1 : A)

/-- `R(u) = uσ − u⁻¹σ'` where `σ' = σ − h` is the inverse of `σ` when `σ² = hσ + 1`. -/
theorem baxter_eq (h u : K) (σ : A) :
    baxter h u σ = u • σ - u⁻¹ • (σ - h • (1 : A)) := by
  unfold baxter
  module

/-- `σ − h` is a two-sided inverse of `σ` under the Hecke quadratic. -/
theorem sigma_mul_sub {h : K} {σ : A} (H : σ * σ = h • σ + 1) :
    σ * (σ - h • (1 : A)) = 1 ∧ (σ - h • (1 : A)) * σ = 1 := by
  constructor
  · rw [mul_sub, H, mul_smul_comm, mul_one]; abel
  · rw [sub_mul, H, smul_mul_assoc, one_mul]; abel

/-- **E.** The spectral Yang–Baxter equation for the Baxterised generators:
`R₀(u) R₁(uv) R₀(v) = R₁(v) R₀(uv) R₁(u)`, in any algebra over a field in which `σ₀, σ₁`
satisfy the braid relation and the Hecke quadratic, for all nonzero `u, v`. -/
theorem baxter_ybe {h u v : K} (hu : u ≠ 0) (hv : v ≠ 0) {σ₀ σ₁ : A}
    (H0 : σ₀ * σ₀ = h • σ₀ + 1) (H1 : σ₁ * σ₁ = h • σ₁ + 1)
    (Hb : σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁) :
    baxter h u σ₀ * baxter h (u * v) σ₁ * baxter h v σ₀
      = baxter h v σ₁ * baxter h (u * v) σ₀ * baxter h u σ₁ := by
  unfold baxter
  have Hb' : σ₀ * (σ₁ * σ₀) = σ₁ * (σ₀ * σ₁) := by simpa only [mul_assoc] using Hb
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
    smul_smul, mul_assoc, H0, H1, Hb']
  match_scalars <;> field_simp <;> ring

end Baxter

end QOU.TransferMatrixLie
