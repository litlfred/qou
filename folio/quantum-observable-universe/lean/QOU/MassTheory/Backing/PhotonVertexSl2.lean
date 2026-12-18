import QOU.Nuclear.PhotonVertexEigenphase
import QOU.MassTheory.Backing.PauliFactorWedderburn

/-!
# Backing for `prop:photon-vertex-sl2`

`h = q − q⁻¹`, written with `q * q' = 1`. The vertex of the photon is `V = σ₀σ₁⁻¹`.

* **The two-dimensional block exists.** `spechtBlock` is the integral Specht form of
  `V_{(2,1)}`: `S₀ = [[q, 1], [0, −q⁻¹]]`, `S₁ = [[−q⁻¹, 0], [1, q]]`. Both satisfy the
  Hecke quadratic, they satisfy the braid relation (`specht_braid`), so `σᵢ ↦ Sᵢ` is an
  algebra map `H₃(K, q) → Mat₂(K)` (`spechtRep`); and they carry the character data
  of the structure `HeckeBlock` (`tr S₀ = h`, `det Sᵢ = −1`, `tr S₀S₁ = −1`). So the
  hypotheses of the classification below are met by a genuine representation of `H₃`.
* **Determinant and trace.** For every `HeckeBlock`, `det V = 1` and
  `tr V = −(1 + h²) = 2 − [3]_q`, `[3]_q = q² + 1 + q⁻²`.
* **The one-dimensional blocks.** Both one-dimensional characters of `H₃(K, q)`
  (trivial `σᵢ ↦ q`, sign `σᵢ ↦ −q⁻¹`, as algebra maps) send `σ₀σ₁⁻¹` to `1`.
* **Ordered fields.** `−2 < tr V ↔ h² < 1`, `tr V = −2 ↔ h² = 1`, `tr V < −2 ↔ h² > 1`
  (`vertex_trace_trichotomy`); and for `q > 0`,
  `h < 1 ↔ q² < q + 1`.

Base ring: generic `[CommRing K]` (ordered for the trichotomy). No division: `q⁻¹`
enters only as `q'` with `q * q' = 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/photon-vertex-sl2.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PhotonVertexSl2

open QOU.QBeta.PhotonVertexEigenphase
open QOU.MassTheory.Backing.PauliFactorWedderburn

section Ring

variable {K : Type*} [CommRing K] {q q' : K}

/-- `S₀` on the integral Specht basis of `V_{(2,1)}`. -/
def S0 (q q' : K) : Matrix (Fin 2) (Fin 2) K := !![q, 1; 0, -q']

/-- `S₁` on the integral Specht basis of `V_{(2,1)}`. -/
def S1 (q q' : K) : Matrix (Fin 2) (Fin 2) K := !![-q', 0; 1, q]

theorem S0_sq (hq : q * q' = 1) : S0 q q' * S0 q q' = (q - q') • S0 q q' + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S0, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

theorem S1_sq (hq : q * q' = 1) : S1 q q' * S1 q q' = (q - q') • S1 q q' + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

theorem specht_braid (hq : q * q' = 1) :
    S0 q q' * S1 q q' * S0 q q' = S1 q q' * S0 q q' * S1 q q' := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

/-- The integral Specht form is a `HeckeBlock` for `h = q − q⁻¹`. -/
def spechtBlock (hq : q * q' = 1) : HeckeBlock (q - q') where
  S0 := S0 q q'
  S1 := S1 q q'
  hecke1 := S1_sq hq
  tr0 := by simp [S0, Matrix.trace_fin_two]; ring
  det0 := by simp [S0, Matrix.det_fin_two]; linear_combination hq
  det1 := by simp [S1, Matrix.det_fin_two]; linear_combination hq
  tr01 := by
    simp [S0, S1, Matrix.trace_fin_two]
    linear_combination (-2 : K) * hq

/-- `σ₀ ↦ S₀`, `σ₁ ↦ S₁` is an algebra map `H₃(K, q) → Mat₂(K)`: `V_{(2,1)}` is a
representation of `H₃`. -/
noncomputable def spechtRep (hq : q * q' = 1) :
    QOU.SchurWeyl.Hecke K q q' 2 →ₐ[K] Matrix (Fin 2) (Fin 2) K :=
  QOU.SchurWeyl.Hecke.lift K q q' 2 (fun i => if i = 0 then S0 q q' else S1 q q')
    (fun i => by fin_cases i <;> simp [S0_sq hq, S1_sq hq, hq])
    (fun i hi => by
      fin_cases i
      · simpa using specht_braid hq
      · simp at hi)
    (fun i j h => by fin_cases i <;> fin_cases j <;> simp at h)

theorem spechtRep_gen0 (hq : q * q' = 1) : spechtRep hq (gen 0) = S0 q q' := by
  simp [spechtRep, gen]

theorem spechtRep_gen1 (hq : q * q' = 1) : spechtRep hq (gen 1) = S1 q q' := by
  simp [spechtRep, gen]

/-- `[3]_q = q² + 1 + q⁻²` and `tr V = 2 − [3]_q`. -/
theorem trace_vertex_eq_two_sub_qint (hq : q * q' = 1) (B : HeckeBlock (q - q')) :
    (vertex B).trace = 2 - (q ^ 2 + 1 + q' ^ 2) := by
  rw [trace_vertex B]
  linear_combination (2 : K) * hq

/-- Both one-dimensional characters send `σ₀σ₁⁻¹` to `1`. -/
theorem one_dim_chars_vertex (hq : q * q' = 1) :
    trivialChar hq (gen (q := q) (q' := q') (0 : Fin 2) * genInv 1) = 1 ∧
      signChar hq (gen (q := q) (q' := q') (0 : Fin 2) * genInv 1) = 1 := by
  refine ⟨?_, ?_⟩
  · rw [map_mul, trivialChar_gen, trivialChar_genInv hq]; exact hq
  · rw [map_mul, signChar_gen hq, signChar_genInv hq]; linear_combination hq

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q q' : K}

/-- For `q > 0`, `h = q − q⁻¹ < 1` exactly when `q² < q + 1`. -/
theorem h_lt_one_iff' (hq : q * q' = 1) (hq0 : 0 < q) : q - q' < 1 ↔ q ^ 2 < q + 1 := by
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

/-- Over an ordered ring, `tr V = −(1 + h²)` lies above, at or below `−2` exactly when
`h²` lies below, at or above `1`. -/
theorem vertex_trace_trichotomy {h : K} (B : HeckeBlock h) :
    (-2 < (vertex B).trace ↔ h ^ 2 < 1) ∧
     ((vertex B).trace = -2 ↔ h ^ 2 = 1) ∧
     ((vertex B).trace < -2 ↔ 1 < h ^ 2) := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [trace_vertex B]
  · constructor <;> intro hh <;> linarith
  · constructor <;> intro hh <;> linarith
  · constructor <;> intro hh <;> linarith

/-- **`prop:photon-vertex-sl2`.** On every two-dimensional Hecke block `B` with
`h = q − q⁻¹` (and such a block exists: `spechtBlock`, a representation of `H₃`):
`det V = 1`, `tr V = −(1 + h²) = 2 − [3]_q`; both one-dimensional characters send
`σ₀σ₁⁻¹` to `1`; `tr V` is above, at or below `−2` exactly when `h²` is below, at or above
`1`; and for `q > 0`, `h < 1 ↔ q² < q + 1`. -/
theorem photon_vertex_sl2 (hq : q * q' = 1) (B : HeckeBlock (q - q')) :
    Nonempty (HeckeBlock (q - q')) ∧
    (vertex B).det = 1 ∧
    (vertex B).trace = -(1 + (q - q') ^ 2) ∧
    (vertex B).trace = 2 - (q ^ 2 + 1 + q' ^ 2) ∧
    (trivialChar hq (gen (q := q) (q' := q') (0 : Fin 2) * genInv 1) = 1 ∧
      signChar hq (gen (q := q) (q' := q') (0 : Fin 2) * genInv 1) = 1) ∧
    ((-2 < (vertex B).trace ↔ (q - q') ^ 2 < 1) ∧
     ((vertex B).trace = -2 ↔ (q - q') ^ 2 = 1) ∧
     ((vertex B).trace < -2 ↔ 1 < (q - q') ^ 2)) ∧
    (0 < q → (q - q' < 1 ↔ q ^ 2 < q + 1)) :=
  ⟨⟨spechtBlock hq⟩, det_vertex B, trace_vertex B, trace_vertex_eq_two_sub_qint hq B,
    one_dim_chars_vertex hq, vertex_trace_trichotomy B, h_lt_one_iff' hq⟩

end Ordered

end QOU.MassTheory.Backing.PhotonVertexSl2
