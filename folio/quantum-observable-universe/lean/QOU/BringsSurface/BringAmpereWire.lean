import QOU.BringsSurface.BringDartRibbon

/-!
# Ampère and Biot–Savart on the Bring map: the wire through a pentagon

This file evaluates the discrete Ampère and Biot–Savart laws of
`QOU.Electromagnetism.DiscreteAmpere` on the Bring map `{5,4}`, built from its dart
permutations `σ₀, σ₁` in `QOU.BringsSurface.BringDartRibbon`. The 24 faces are the cycles of
`φ = σ₀ ∘ σ₁` (`faceT`), the 60 edges are the `σ₁`-orbits with representatives `edgeReps`
(a representative dart fixes the edge's orientation), and the 30 vertices are the values of
`vOf`. A wire crossing the surface crosses it through a pentagon, so the current is a
2-cochain, the field a 1-cochain on the edges, and the face Laplacian `Δ₂ = d₁ d₁ᵀ` is the
graph Laplacian of the dual map `{4,5}`.

## Results

* **The faces** (`faces_are_phi_cycles`, `faces_partition_darts`). Each row of `faceT` is a
  5-cycle of `φ`, and the 24 rows partition the 120 darts.
* **A chain complex on a closed oriented surface** (`d1_col_sum_zero`, `d1_d0_zero`). Each
  edge lies on two faces with opposite signs, and `d₁ ∘ d₀ = 0`. These are the hypotheses of
  `ampere_total_current` and `biotSavart_gauss`.
* **The Green function of the face Laplacian** (`face_laplacian_diag`, `face_green`). `Δ₂` has
  diagonal `5`, and `G = gFaceT / 1440` satisfies `Δ₂ G = 1 − J/24`. This is the hypothesis of
  `biotSavart_ampere` with `c = 1/24`.
* **The wire pair across one edge** (`wire_pair_each_edge`, `wire_pair_field`,
  `dual_foster_sum`). Put current `+1` through a pentagon and `−1` through the pentagon across
  an edge `e`. The Biot–Savart field `B = d₁ᵀ G I` has circulation `23/60` along `e`, the same
  on all 60 edges. This is the effective resistance of the dual map across `e`, and summed
  over the 60 edges it is `23 = |F| − 1` (Foster's theorem on the dual). It is the trace of the
  projector onto co-exact 1-cochains, so it is the `23` in the Hodge split
  `60 = 29 + 23 + 8` of the 1-cochains (exact, co-exact, harmonic), next to the `29/60` of
  `QOU.BringsSurface.BringFosterSunsetOperator.foster_edge`.

## Status

Exact integer computations on one finite complex, checked by `decide +kernel`. No physical
constant and no measured value enters. The flat-plane falloff `B ∝ 1/r` is not a statement
about this complex and is not asserted.
-/

namespace QOU.Brings.AmpereWire

open QOU.Brings.DartRibbon

def faceT : List (List ℕ) :=
  [[0, 33, 64, 90, 96],
   [1, 35, 70, 114, 72],
   [2, 39, 88, 66, 97],
   [3, 41, 94, 108, 48],
   [4, 45, 112, 60, 73],
   [5, 47, 118, 84, 49],
   [6, 57, 40, 91, 98],
   [7, 59, 46, 115, 74],
   [8, 63, 82, 42, 99],
   [9, 65, 92, 102, 24],
   [10, 69, 106, 36, 75],
   [11, 71, 116, 78, 25],
   [12, 81, 34, 67, 100],
   [13, 83, 44, 109, 50],
   [14, 87, 58, 43, 101],
   [15, 89, 68, 103, 26],
   [16, 93, 104, 30, 51],
   [17, 95, 110, 54, 27],
   [18, 105, 32, 61, 76],
   [19, 107, 38, 85, 52],
   [20, 111, 56, 37, 77],
   [21, 113, 62, 79, 28],
   [22, 117, 80, 31, 53],
   [23, 119, 86, 55, 29]]

def gFaceT : List (List ℤ) :=
  [[311, 35, 35, -19, -19, -37, 35, -19, -19, 35, -31, -19, -19, -31, -37, -19, -19, -37, 35, -19, -19, -37, -37, -49],
   [35, 311, -19, -37, 35, -19, -19, 35, -31, -19, -19, 35, 35, -19, -19, -37, -37, -49, -19, -31, -37, -19, -19, -37],
   [35, -19, 311, 35, -37, -19, -19, -31, -37, -19, -19, -37, 35, -19, -19, 35, -31, -19, -19, 35, -37, -49, -19, -37],
   [-19, -37, 35, 311, -19, 35, 35, -19, -19, -37, -37, -49, -19, 35, -31, -19, -19, 35, -31, -19, -19, -37, -37, -19],
   [-19, 35, -37, -19, 311, 35, -31, -19, -19, -37, -37, -19, -19, 35, -37, -49, -19, -37, 35, -19, -19, 35, -31, -19],
   [-37, -19, -19, 35, 35, 311, -19, 35, -37, -49, -19, -37, -31, -19, -19, -37, -37, -19, -19, 35, -31, -19, -19, 35],
   [35, -19, -19, 35, -31, -19, 311, 35, 35, -19, -19, -37, -37, -19, -19, -31, -37, -19, -19, -37, 35, -19, -49, -37],
   [-19, 35, -31, -19, -19, 35, 35, 311, -19, -37, 35, -19, -19, -37, 35, -19, -49, -37, -37, -19, -19, -31, -37, -19],
   [-19, -31, -37, -19, -19, -37, 35, -19, 311, 35, -37, -19, -19, 35, 35, -19, -19, -31, -37, -49, -19, 35, -37, -19],
   [35, -19, -19, -37, -37, -49, -19, -37, 35, 311, -19, 35, -31, -19, -19, 35, 35, -19, -19, -37, -31, -19, -19, -37],
   [-31, -19, -19, -37, -37, -19, -19, 35, -37, -19, 311, 35, -37, -49, -19, 35, -37, -19, -19, 35, 35, -19, -19, -31],
   [-19, 35, -37, -49, -19, -37, -37, -19, -19, 35, 35, 311, -19, -37, -31, -19, -19, -37, -31, -19, -19, 35, 35, -19],
   [-19, 35, 35, -19, -19, -31, -37, -19, -19, -31, -37, -19, 311, 35, 35, -19, -19, -37, -37, -19, -49, -37, 35, -19],
   [-31, -19, -19, 35, 35, -19, -19, -37, 35, -19, -49, -37, 35, 311, -19, -37, 35, -19, -19, -37, -37, -19, -19, -31],
   [-37, -19, -19, -31, -37, -19, -19, 35, 35, -19, -19, -31, 35, -19, 311, 35, -37, -19, -49, -37, -37, -19, -19, 35],
   [-19, -37, 35, -19, -49, -37, -31, -19, -19, 35, 35, -19, -19, -37, 35, 311, -19, 35, -37, -19, -19, -37, -31, -19],
   [-19, -37, -31, -19, -19, -37, -37, -49, -19, 35, -37, -19, -19, 35, -37, -19, 311, 35, 35, -19, -19, -31, 35, -19],
   [-37, -49, -19, 35, -37, -19, -19, -37, -31, -19, -19, -37, -37, -19, -19, 35, 35, 311, -19, -31, 35, -19, -19, 35],
   [35, -19, -19, -31, 35, -19, -19, -37, -37, -19, -19, -31, -37, -19, -49, -37, 35, -19, 311, 35, 35, -19, -19, -37],
   [-19, -31, 35, -19, -19, 35, -37, -19, -49, -37, 35, -19, -19, -37, -37, -19, -19, -31, 35, 311, -19, -37, 35, -19],
   [-19, -37, -37, -19, -19, -31, 35, -19, -19, -31, 35, -19, -49, -37, -37, -19, -19, 35, 35, -19, 311, 35, -37, -19],
   [-37, -19, -49, -37, 35, -19, -19, -31, 35, -19, -19, 35, -37, -19, -19, -37, -31, -19, -19, -37, 35, 311, -19, 35],
   [-37, -19, -19, -37, -31, -19, -49, -37, -37, -19, -19, 35, 35, -19, -19, -31, 35, -19, -19, 35, -37, -19, 311, 35],
   [-49, -37, -37, -19, -19, 35, -37, -19, -19, -37, -31, -19, -19, -31, 35, -19, -19, 35, -37, -19, -19, 35, 35, 311]]

/-! ## The complex -/

def s0 (d : ℕ) : ℕ := s0T.getD d 0
def s1 (d : ℕ) : ℕ := s1T.getD d 0
def vOf (d : ℕ) : ℕ := vOfT.getD d 0
def phi (d : ℕ) : ℕ := s0 (s1 d)

def face (f : ℕ) : List ℕ := faceT.getD f []

/-- The edge of a dart: the position of the dart, or of its `σ₁`-partner, in `edgeReps`. -/
def eIdx (d : ℕ) : ℕ := if d ∈ edgeReps then edgeReps.idxOf d else edgeReps.idxOf (s1 d)

/-- `+1` if the dart runs along its edge's orientation, `−1` otherwise. -/
def eSgn (d : ℕ) : ℤ := if d ∈ edgeReps then 1 else -1

/-- The face of a dart. -/
def fOf (d : ℕ) : ℕ := (List.range 24).findIdx fun f => d ∈ face f

/-- `d₁ : C¹ → C²`, rows indexed by the 24 faces, columns by the 60 edges. -/
def d1M : List (List ℤ) :=
  (List.range 24).map fun f => (List.range 60).map fun e =>
    ((face f).map fun d => if eIdx d = e then eSgn d else 0).sum

/-- `d₀ : C⁰ → C¹`, rows indexed by the 60 edges, columns by the 30 vertices. The edge with
representative dart `r` runs from `vOf r` to `vOf (σ₁ r)`. -/
def d0M : List (List ℤ) :=
  edgeReps.map fun r => (List.range 30).map fun v =>
    (if vOf (s1 r) = v then 1 else 0) - (if vOf r = v then 1 else 0)

def ent (M : List (List ℤ)) (i j : ℕ) : ℤ := (M.getD i []).getD j 0

def transposeM (M : List (List ℤ)) (n : ℕ) : List (List ℤ) :=
  (List.range n).map fun j => M.map fun row => row.getD j 0

def mulMat (M N : List (List ℤ)) : List (List ℤ) :=
  let Nt := transposeM N ((N.headD []).length)
  M.map fun row => Nt.map fun col => (List.zipWith (· * ·) row col).sum

/-- The face Laplacian `Δ₂ = d₁ d₁ᵀ`, the graph Laplacian of the dual map. -/
def lap2 : List (List ℤ) := mulMat d1M (transposeM d1M 60)

/-! ## The faces -/

theorem faces_are_phi_cycles :
    faceT.length = 24 ∧
    ∀ f : Fin 24, ∀ k : Fin 5, (face f).getD ((k + 1) % 5) 0 = phi ((face f).getD k 0) := by
  decide +kernel

theorem faces_partition_darts :
    faceT.all (·.length = 5) = true ∧ faceT.flatten.Nodup ∧ faceT.flatten.length = 120 := by
  decide +kernel

/-! ## The chain complex -/

theorem d1_col_sum_zero : ∀ e : Fin 60, (d1M.map fun row => row.getD e 0).sum = 0 := by
  decide +kernel

theorem d1_d0_zero : mulMat d1M d0M = (List.range 24).map fun _ => (List.range 30).map fun _ => 0 := by
  decide +kernel

/-! ## The Green function of the face Laplacian -/

theorem face_laplacian_diag : ∀ f : Fin 24, ent lap2 f f = 5 := by decide +kernel

/-- `1440 · Δ₂ G = 1440 · 1 − 60 · J`, i.e. `Δ₂ G = 1 − J/24`. -/
theorem face_green :
    mulMat lap2 gFaceT =
      (List.range 24).map fun i => (List.range 24).map fun j => (if i = j then 1440 else 0) - 60 := by
  decide +kernel

/-! ## The wire pair -/

/-- `1440 ·` the circulation along edge `e` of the field of the wire pair `+1` through the
face of `r`, `−1` through the face of `σ₁ r`: `G(a,a) + G(b,b) − 2 G(a,b)`. -/
def wireInt (r : ℕ) : ℤ :=
  let a := fOf r; let b := fOf (s1 r)
  ent gFaceT a a + ent gFaceT b b - 2 * ent gFaceT a b

theorem wire_pair_each_edge : ∀ e : Fin 60, wireInt (edgeReps.getD e 0) = 552 := by
  decide +kernel

/-- **The wire pair across an edge.** The circulation along the shared edge is `23/60`. -/
theorem wire_pair_field (e : Fin 60) : (wireInt (edgeReps.getD e 0) : ℚ) / 1440 = 23 / 60 := by
  rw [wire_pair_each_edge e]; norm_num

/-- **Foster on the dual.** Summed over the 60 edges, `23 = |F| − 1`. -/
theorem dual_foster_sum :
    (((List.range 60).map fun e => wireInt (edgeReps.getD e 0)).sum : ℚ) / 1440 = 23 := by
  have : ((List.range 60).map fun e => wireInt (edgeReps.getD e 0)).sum = 33120 := by
    decide +kernel
  rw [this]; norm_num

end QOU.Brings.AmpereWire
