import QOU.BraidsAndKnots.QTetrahedron
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# Chirality on a shared face of two q-tetrahedra

Mathematics behind the owner's two-photon model (options doc
`docs/audits/2026-11-29-bring-icosahedral-volume-options.md`, §6). The physical reading is
speculative and enters nothing here.

## Results

1. **A shared face sees one tetrahedron and its mirror.** `faceOrder_sign`: for every relabelling
   `f` of `Fin 4` and every face `v`, the order sign of `f` on the face opposite `v` equals
   `sign f · (−1)^(v + f v)`. Hence `glue_cancels_iff`: two oriented tetrahedra glued by `f`
   along that face induce opposite orientations on it, which is the condition for their boundary
   terms to cancel in an oriented complex, exactly when `ε' = −sign f · ε`. For a rotation
   (`sign f = 1`) the neighbour carries the opposite orientation: it is the mirror tetrahedron.
2. **Photon selection rule.** `photon_face`: a face with two edges of colour `2` (spin 1) is
   admissible exactly when the third colour is `0`, `2` or `4`. `photon_tet_admissible`: the
   q-tetrahedron whose four edges of a 4-cycle carry colour `2` and whose opposite pair carries
   `a` and `b` is admissible iff `a, b ∈ {0, 2, 4}`: nine 2 → 2 channels.
3. **The 6j weight cannot see chirality, the twist can.** `qint_inv`: the quantum integer
   `[n] = Σ_{k<n} q^(n−1−2k)` is invariant under `q ↦ q⁻¹`, so every expression in quantum
   integers (the Kauffman–Lins `6j`-symbol among them) takes the same value on a tetrahedron and
   on its mirror. `twist_inv_mul`: the twist `θ_a = q^(a(a+2))` (in the variable `q = A`,
   up to the sign `(−1)^a`) is inverted by `q ↦ q⁻¹`. Convention: the variable of
   `twist_inv_mul` is the Kauffman variable `A`. In QOU's Hecke convention
   (`(σᵢ − q)(σᵢ + q⁻¹) = 0`, skill `qou-notation` §7a) `q = A²`, so `θ_c = q^(c(c+2)/2)`:
   `θ₀ = 1`, `θ₂ = q⁴`, `θ₄ = q¹²`. The statement holds verbatim with `A` in place of `q`.
4. **Network transfer is not invariant under the 2–3 move.** `bipyramid_current` and
   `three_tet_current`: with unit conductances, the current between the two apexes of the
   triangular bipyramid (two tetrahedra on one face) is `3/2` at unit voltage, and it is `5/2`
   once the apex edge of the three-tetrahedron (2–3 moved) complex is added. So effective
   resistance between the apexes changes from `2/3` to `2/5` under a Pachner move, while the
   Turaev–Viro state sum does not change (Biedenharn–Elliott; cited, not proved).
-/

namespace QOU.QTetrahedron.Chirality

open Equiv QOU.QTetrahedron

/-! ## 1. Orientation on a shared face -/

/-- The sign (`+1` or `−1`) of an ordered triple of distinct elements of `Fin 4` relative to its
increasing order: `(−1)^(number of inversions)`. -/
def orderSign (x y z : Fin 4) : ℤ :=
  (-1) ^ ((if y < x then 1 else 0) + (if z < x then 1 else 0) + (if z < y then 1 else 0) : ℕ)

/-- **The order sign of a relabelling on a face.** -/
theorem faceOrder_sign (f : Perm (Fin 4)) (v : Fin 4) :
    orderSign (f (v.succAbove 0)) (f (v.succAbove 1)) (f (v.succAbove 2)) =
      (Perm.sign f : ℤ) * (-1) ^ ((v : ℕ) + (f v : ℕ)) := by
  revert f v
  decide

/-- The orientation that an oriented tetrahedron (orientation `ε = ±1`) induces on its face
opposite `v`, with the face's vertices in increasing order: `∂[0123] = Σ (−1)^v [face v]`. -/
def induced (ε : ℤ) (v : Fin 4) : ℤ := (-1) ^ (v : ℕ) * ε

/-- **Glued faces carry opposite orientations exactly when `ε' = −sign f · ε`.** The left side
says the face orientation induced by `T`, carried to `T'` by `f`, is the negative of the one `T'`
induces: the two boundary terms cancel. -/
theorem glue_cancels_iff (f : Perm (Fin 4)) (v : Fin 4) (ε ε' : ℤ) (hε : ε = 1 ∨ ε = -1) :
    induced ε v * orderSign (f (v.succAbove 0)) (f (v.succAbove 1)) (f (v.succAbove 2)) =
        -induced ε' (f v) ↔ ε' = -(Perm.sign f : ℤ) * ε := by
  rw [faceOrder_sign]
  unfold induced
  have hs : (Perm.sign f : ℤ) = 1 ∨ (Perm.sign f : ℤ) = -1 := by
    rcases Int.units_eq_one_or (Perm.sign f) with h | h <;> simp [h]
  have hv : ((-1 : ℤ) ^ (v : ℕ)) = 1 ∨ ((-1 : ℤ) ^ (v : ℕ)) = -1 := neg_one_pow_eq_or ℤ _
  have hw : ((-1 : ℤ) ^ (f v : ℕ)) = 1 ∨ ((-1 : ℤ) ^ (f v : ℕ)) = -1 := neg_one_pow_eq_or ℤ _
  rw [pow_add]
  rcases hs with hs | hs <;> rcases hv with hv | hv <;> rcases hw with hw | hw <;>
    rcases hε with h | h <;> simp only [hs, hv, hw, h] <;> constructor <;> intro H <;> linarith

/-- **For a rotation, the glued neighbour is the mirror.** -/
theorem rotation_glue_mirror (f : Perm (Fin 4)) (hf : Perm.sign f = 1) (v : Fin 4) (ε ε' : ℤ)
    (hε : ε = 1 ∨ ε = -1) :
    induced ε v * orderSign (f (v.succAbove 0)) (f (v.succAbove 1)) (f (v.succAbove 2)) =
        -induced ε' (f v) ↔ ε' = -ε := by
  rw [glue_cancels_iff f v ε ε' hε, hf]; simp

/-! ## 2. The photon selection rule -/

/-- **Two photon edges on a face.** -/
theorem photon_face (c : ℕ) : AdmissibleTriple 2 2 c ↔ c = 0 ∨ c = 2 ∨ c = 4 := by
  unfold AdmissibleTriple; omega

/-- The colour table of a q-tetrahedron with edge colours
`01 = a, 02 = b, 03 = c, 12 = d, 13 = e, 23 = f`. -/
def tab (a b c d e f : ℕ) : Fin 4 → Fin 4 → ℕ
  | 0, 1 => a | 1, 0 => a | 0, 2 => b | 2, 0 => b | 0, 3 => c | 3, 0 => c
  | 1, 2 => d | 2, 1 => d | 1, 3 => e | 3, 1 => e | 2, 3 => f | 3, 2 => f
  | _, _ => 0

theorem tab_symm (a b c d e f : ℕ) (i j : Fin 4) : tab a b c d e f i j = tab a b c d e f j i := by
  fin_cases i <;> fin_cases j <;> rfl

/-- The q-tetrahedron with the six given edge colours. -/
def mk6 (a b c d e f : ℕ) : QTet :=
  ⟨Sym2.lift ⟨tab a b c d e f, tab_symm a b c d e f⟩⟩

/-- The four faces of `mk6`, read off. -/
theorem mk6_admissible_iff (a b c d e f : ℕ) :
    (mk6 a b c d e f).Admissible ↔
      AdmissibleTriple d f e ∧ AdmissibleTriple b f c ∧ AdmissibleTriple a e c ∧
        AdmissibleTriple a d b := by
  unfold QTet.Admissible
  constructor
  · intro h
    exact ⟨h 0, h 1, h 2, h 3⟩
  · rintro ⟨h0, h1, h2, h3⟩ v
    fin_cases v
    · exact h0
    · exact h1
    · exact h2
    · exact h3

/-- **Nine 2 → 2 photon channels.** External edges `02, 03, 12, 13` (a 4-cycle) carry colour `2`;
the opposite pair `01 = a`, `23 = b` are the two channels. -/
theorem photon_tet_admissible (a b : ℕ) :
    (mk6 a 2 2 2 2 b).Admissible ↔ (a = 0 ∨ a = 2 ∨ a = 4) ∧ (b = 0 ∨ b = 2 ∨ b = 4) := by
  rw [mk6_admissible_iff]
  unfold AdmissibleTriple
  omega

/-! ## 3. Bar invariance -/

section Bar

variable {K : Type*} [CommRing K]

/-- The quantum integer `[n] = Σ_{k<n} q^(n−1−2k)`, for `q` a unit. -/
noncomputable def qint (q : Kˣ) (n : ℕ) : K :=
  ∑ k ∈ Finset.range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : Kˣ) : K)

/-- **`[n]` is bar-invariant.** -/
theorem qint_inv (q : Kˣ) (n : ℕ) : qint q⁻¹ n = qint q n := by
  unfold qint
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k < n := Finset.mem_range.mp hk
  rw [inv_zpow', Nat.cast_sub (by omega)]
  congr 2
  rw [Nat.cast_sub (by omega)]
  push_cast
  ring

/-- **The twist is inverted by the bar involution.** -/
theorem twist_inv_mul (q : Kˣ) (a : ℕ) :
    ((q⁻¹ ^ ((a : ℤ) * (a + 2)) : Kˣ) : K) * ((q ^ ((a : ℤ) * (a + 2)) : Kˣ) : K) = 1 := by
  rw [← Units.val_mul, inv_zpow', ← zpow_add]; simp

end Bar

/-! ## 4. Effective transfer through the shared face, and the 2–3 move -/

/-- Vertex potentials on the bipyramid `{p, q} ∗ {x, y, z}` at unit voltage from `p` to `q`:
by symmetry the face vertices sit at `1/2`. Kirchhoff's current law holds at each face vertex
(currents `1/2` in from `p`, `1/2` out to `q`, `0` along the face), and the current out of `p`
is `3 · 1/2`. -/
theorem bipyramid_current :
    let φp : ℚ := 1; let φq : ℚ := 0; let φx : ℚ := 1 / 2
    ((φp - φx) + (φq - φx) + (φx - φx) + (φx - φx) = 0) ∧ 3 * (φp - φx) = 3 / 2 := by
  norm_num

/-- After the 2–3 move the apexes are joined by an edge, which carries current `1` in parallel:
the total is `5/2`. So the apex-to-apex effective resistance changes from `2/3` to `2/5`. -/
theorem three_tet_current :
    let φp : ℚ := 1; let φq : ℚ := 0; let φx : ℚ := 1 / 2
    3 * (φp - φx) + (φp - φq) = 5 / 2 ∧ (1 : ℚ) / (3 / 2) = 2 / 3 ∧ (1 : ℚ) / (5 / 2) = 2 / 5 := by
  norm_num

/-- The faces of a tetrahedron `[a, b, c, d]` (vertices increasing), as sorted triples. -/
def faces3 (a b c d : ℕ) : List (ℕ × ℕ × ℕ) := [(a, b, c), (a, b, d), (a, c, d), (b, c, d)]

/-- Faces occurring an odd number of times: the mod-2 boundary. -/
def oddFaces (fs : List (ℕ × ℕ × ℕ)) : List (ℕ × ℕ × ℕ) := fs.filter fun f => fs.count f % 2 = 1

/-- **The 2–3 move keeps the boundary.** Two tetrahedra `pxyz, qxyz` and three tetrahedra
`pqxy, pqyz, pqxz` (`p = 0, q = 1, x = 2, y = 3, z = 4`) have the same six boundary triangles. -/
theorem pachner_two_three_same_boundary :
    let two := faces3 0 2 3 4 ++ faces3 1 2 3 4
    let three := faces3 0 1 2 3 ++ faces3 0 1 3 4 ++ faces3 0 1 2 4
    (oddFaces two).length = 6 ∧ (oddFaces three).length = 6 ∧
      (oddFaces two).all (fun f => (oddFaces three).contains f) := by
  decide

end QOU.QTetrahedron.Chirality
