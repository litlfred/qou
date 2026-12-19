import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import QOU.Nuclear.OneSidedVertexNormalisation

/-!
# The per-vertex weak factor on the triplet channel (generic ring, division-free)

Scope: an exact reduction of the conjecture class `OneSidedVertexNormalised k` to two named
structural premises. Nothing here is numerical and no instance of the class is asserted.

Setting. `A` is an algebra over a commutative ring `R`, `q, qi : R` with `q * qi = 1`, and
`σ, σinv : A` with `σinv * σ = 1`. The Hecke relation `(σ − q)(σ + qi) = 0` makes the
unnormalised symmetriser `σ + qi` an eigenvector of `σ` for the eigenvalue `q`
(`sigma_mul_sym`); this is the symmetric (isospin-triplet, `W`) channel of `V ⊗ V`.

The averaged interface `⋈` of the corpus is `2 • ⋈ = σ + σinv`. On any element `P` with
`σ * P = q • P`, the inverse acts by `qi` (`sigmaInv_on_eigen`, from `σinv * σ = 1` alone) and
the averaged interface acts by `(q+qi)/2`. So for every linear functional `τ` (the Markov trace
included) and every surrounding words, replacing a chiral crossing `σ` by `⋈` on that channel
multiplies the value by exactly `(q+qi)/(2q) = 1/(1+o)`, with no mixing of channels
(`one_vertex_ratio`). Two such vertices give the class at `k = 2` (`twoVertexOneSided_of_triplet`).

What stays open (the premises, not derived here): that the scored cell evaluates each weak
vertex as the chiral crossing on the triplet channel, and that the physical vertex is the
averaged interface. On the singlet channel (`σ = −qi`) the same replacement gives the
left-handed twin (`one_vertex_ratio_singlet`).

-- Ref: [leitner2026] docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md
-/

namespace QOU.Nuclear.WeakVertexOnTripletChannel

open QOU.Nuclear.OneSidedVertexNormalisation

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Hecke relation `σ² = (q − qi)σ + 1` makes `σ + qi` a `q`-eigenvector of `σ`. -/
theorem sigma_mul_sym (q qi : R) (σ : A) (hqi : q * qi = 1)
    (hH : σ * σ = (q - qi) • σ + 1) :
    σ * (σ + algebraMap R A qi) = q • (σ + algebraMap R A qi) := by
  have hc : σ * algebraMap R A qi = qi • σ := by
    rw [Algebra.smul_def, Algebra.commutes]
  rw [mul_add, hH, hc, smul_add, Algebra.smul_def q (algebraMap R A qi), ← map_mul, hqi,
    map_one, sub_smul]
  abel

/-- `σ − q` is a `(−qi)`-eigenvector of `σ` (the singlet channel). -/
theorem sigma_mul_antisym (q qi : R) (σ : A) (hqi : q * qi = 1)
    (hH : σ * σ = (q - qi) • σ + 1) :
    σ * (σ - algebraMap R A q) = (-qi) • (σ - algebraMap R A q) := by
  have hc : σ * algebraMap R A q = q • σ := by
    rw [Algebra.smul_def, Algebra.commutes]
  rw [mul_sub, hH, hc, smul_sub, Algebra.smul_def (-qi) (algebraMap R A q), ← map_mul,
    neg_mul, mul_comm qi q, hqi, map_neg, map_one, sub_smul, neg_smul]
  abel

/-- On a `q`-eigenvector of `σ`, the inverse acts by `qi`. Uses only `σinv * σ = 1`. -/
theorem sigmaInv_on_eigen (q qi : R) (σ σinv P : A) (hqi : q * qi = 1)
    (hinv : σinv * σ = 1) (hP : σ * P = q • P) :
    σinv * P = qi • P := by
  have h1 : P = q • (σinv * P) := by
    calc P = (σinv * σ) * P := by rw [hinv, one_mul]
      _ = σinv * (σ * P) := by rw [mul_assoc]
      _ = q • (σinv * P) := by rw [hP, mul_smul_comm]
  calc σinv * P = (qi * q) • (σinv * P) := by rw [mul_comm qi q, hqi, one_smul]
    _ = qi • (q • (σinv * P)) := by rw [mul_smul]
    _ = qi • P := by rw [← h1]

/-- The averaged interface `2 • ⋈ = σ + σinv` acts on a `q`-eigenvector by `(q+qi)/2`. -/
theorem avg_on_eigen (q qi : R) (σ σinv avg P : A) (hqi : q * qi = 1)
    (hinv : σinv * σ = 1) (havg : (2 : R) • avg = σ + σinv) (hP : σ * P = q • P) :
    (2 : R) • (avg * P) = (q + qi) • P := by
  rw [← smul_mul_assoc, havg, add_mul, hP, sigmaInv_on_eigen q qi σ σinv P hqi hinv hP, add_smul]

/-- **One vertex.** For any linear functional `τ` and any words `X, Y`, on a `q`-eigenvector
`P` of `σ`: `2q · τ(X ⋈ P Y) = (q+qi) · τ(X σ P Y)`. The ratio is `1/(1+o)`, exactly. -/
theorem one_vertex_ratio (q qi : R) (σ σinv avg P X Y : A) (τ : A →ₗ[R] R)
    (hqi : q * qi = 1) (hinv : σinv * σ = 1) (havg : (2 : R) • avg = σ + σinv)
    (hP : σ * P = q • P) :
    (2 * q) * τ (X * (avg * P) * Y) = (q + qi) * τ (X * (σ * P) * Y) := by
  have h2 := avg_on_eigen q qi σ σinv avg P hqi hinv havg hP
  have lhs : (2 * q) * τ (X * (avg * P) * Y) = q * τ (X * ((2 : R) • (avg * P)) * Y) := by
    rw [mul_smul_comm, smul_mul_assoc, map_smul, smul_eq_mul]; ring
  rw [lhs, h2, hP, mul_smul_comm, smul_mul_assoc, map_smul, smul_eq_mul, mul_smul_comm,
    smul_mul_assoc, map_smul, smul_eq_mul]
  ring

/-- The same replacement on the singlet channel (`σ P = −qi P`): `σinv` acts by `−q`, and
`2·(−qi) · τ(X ⋈ P Y) = (−(q+qi)) · τ(X σ P Y)`, i.e. the factor is `(q+qi)/(2qi)`, the
left-handed twin `1/(1−o)`. -/
theorem one_vertex_ratio_singlet (q qi : R) (σ σinv avg P X Y : A) (τ : A →ₗ[R] R)
    (hqi : q * qi = 1) (hinv : σinv * σ = 1) (havg : (2 : R) • avg = σ + σinv)
    (hP : σ * P = (-qi) • P) :
    (2 * qi) * τ (X * (avg * P) * Y) = (q + qi) * τ (X * (σ * P) * Y) := by
  have hqi' : (-qi) * (-q) = 1 := by rw [neg_mul_neg, mul_comm, hqi]
  have hinvP : σinv * P = (-q) • P := sigmaInv_on_eigen (-qi) (-q) σ σinv P hqi' hinv hP
  have h2 : (2 : R) • (avg * P) = (-(q + qi)) • P := by
    rw [← smul_mul_assoc, havg, add_mul, hP, hinvP, ← add_smul]; congr 1; ring
  have lhs : (2 * qi) * τ (X * (avg * P) * Y) = qi * τ (X * ((2 : R) • (avg * P)) * Y) := by
    rw [mul_smul_comm, smul_mul_assoc, map_smul, smul_eq_mul]; ring
  rw [lhs, h2, hP, mul_smul_comm, smul_mul_assoc, map_smul, smul_eq_mul, mul_smul_comm,
    smul_mul_assoc, map_smul, smul_eq_mul]
  ring

/-- **Two vertices give the class.** If the scored value evaluates two weak vertices as chiral
crossings on the triplet channel (`P₁, P₂` with `σ P = q P`) and the total replaces each by the
averaged interface, then `OneSidedVertexNormalised 2` holds, for any linear functional and any
surrounding words. -/
theorem twoVertexOneSided_of_triplet (q qi : R) (σ σinv avg P₁ P₂ X Y Z : A) (τ : A →ₗ[R] R)
    (hqi : q * qi = 1) (hinv : σinv * σ = 1) (havg : (2 : R) • avg = σ + σinv)
    (h1 : σ * P₁ = q • P₁) (h2 : σ * P₂ = q • P₂) :
    TwoVertexOneSided q qi (τ (X * (avg * P₁) * Y * (avg * P₂) * Z))
      (τ (X * (σ * P₁) * Y * (σ * P₂) * Z)) := by
  constructor
  have a1 := avg_on_eigen q qi σ σinv avg P₁ hqi hinv havg h1
  have a2 := avg_on_eigen q qi σ σinv avg P₂ hqi hinv havg h2
  have key : (4 : R) • (X * (avg * P₁) * Y * (avg * P₂) * Z) =
      ((q + qi) * (q + qi)) • (X * P₁ * Y * P₂ * Z) := by
    have e : (4 : R) • (X * (avg * P₁) * Y * (avg * P₂) * Z) =
        X * ((2 : R) • (avg * P₁)) * Y * ((2 : R) • (avg * P₂)) * Z := by
      simp only [mul_smul_comm, smul_mul_assoc, smul_smul]; norm_num
    rw [e, a1, a2]
    simp only [mul_smul_comm, smul_mul_assoc, smul_smul]
  have hs : X * (σ * P₁) * Y * (σ * P₂) * Z = (q * q) • (X * P₁ * Y * P₂ * Z) := by
    rw [h1, h2]; simp only [mul_smul_comm, smul_mul_assoc, smul_smul]
  have hk : (4 : R) * τ (X * (avg * P₁) * Y * (avg * P₂) * Z) =
      ((q + qi) * (q + qi)) * τ (X * P₁ * Y * P₂ * Z) := by
    rw [← smul_eq_mul, ← map_smul, key, map_smul, smul_eq_mul]
  rw [hs, map_smul, smul_eq_mul]
  linear_combination (q * q) * hk

end QOU.Nuclear.WeakVertexOnTripletChannel
