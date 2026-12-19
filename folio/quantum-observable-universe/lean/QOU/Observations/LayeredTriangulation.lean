import QOU.Observations.ConnectorVol41Chain
import Mathlib.Algebra.BigOperators.Fin

/-!
# The Floyd–Hatcher layered triangulation of a monodromy word, and the `RL` word

This file computes the edge-gluing data of the **layered (monodromy) ideal triangulation** of a
once-punctured torus bundle from its word in `R` and `L`, and proves that for the word `RL` the
result is the two-tetrahedron gluing of the figure-eight complement `m004`, up to relabelling.
It is the combinatorial content of (C3) in
`QOU.Observations.ConnectorVol41Chain.PuncturedTorusBundleCitations`. Everything is integer
arithmetic; nothing is cited except the meaning of the construction (below).

## The construction (the Floyd–Hatcher, or monodromy, triangulation; Guéritaud §3)

An ideal triangulation of the punctured torus is a Farey triangle: three slopes (primitive
integer vectors up to sign) `x, y, v`, pairwise of determinant `±1`. A letter of the word flips
one edge: `R` removes `x` and keeps `y, v`, `L` removes `y` and keeps `x, v`; the added slope is
the other Farey neighbour `k₁ ± k₂` of the kept pair. Each flip is one ideal tetrahedron whose
six edges are: the two kept slopes `a, b` (each twice, as opposite edges), the removed diagonal
`a + b` and the added diagonal `b − a`. Opposite edges share a dihedral angle, so the angle types
are: `a`-sides type `0`, `b`-sides type `1`, diagonals type `2`.

Stacking the tetrahedra of the word and gluing the top triangulation to the bottom one by the
closing map `M` (which sends the initial Farey triangle to the final one) gives the layered
triangulation of the bundle with monodromy `M`. Two edges are the same edge of the 3-manifold
iff their slopes lie in the same orbit of `M`. The edges are therefore indexed by the slopes
added at each step (`n` edges for `n` tetrahedra), and the gluing exponent `exp k i j` counts the
edges of tetrahedron `i` of angle type `j` lying on edge `k`.

What is cited (and kept as a hypothesis in the volume chain) is the topological fact that this
complex is an ideal triangulation of the bundle: [gueritaud2006] §3.2, p. 1243-1244.

## Results

* `layer_RL_monodromy`, `LR_entries`: the closing map of `RL` is `[[1,1],[1,2]] = L·R`, and
  `L·R` is conjugate to the cat map `R·L` (`RL_isConj_LR`).
* `layeredExp_RL`: the edge exponents of `RL`, computed.
* `layeredExp_RL_relabel`: they equal SnapPy's `m004` exponents after relabelling the two
  edges and permuting the angle slots of each tetrahedron; `edge_sum_relabel` and
  `sum3_relabel` carry this to angle sums over any commutative semiring.

-- Ref: [gueritaud2006] F. Guéritaud, Geom. Topol. 10 (2006) 1239-1284, §2 (Farey path), §3.1-3.2
--   (diagonal exchanges, tetrahedra, the layered stack)
-- Ref: computations/probes/nz_gluing_from_braid_monodromy_probe.py (same construction, Python)
-/

namespace QOU.Observations.LayeredTriangulation

/-- A letter of a monodromy word. -/
inductive Letter | R | L
  deriving DecidableEq, Repr

/-- Integer vectors in `ℤ²`. -/
abbrev Vec := ℤ × ℤ

/-- The canonical representative of a slope `±v`. -/
def canon (v : Vec) : Vec := if v.1 < 0 ∨ (v.1 = 0 ∧ v.2 < 0) then -v else v

/-- Determinant of the pair `(a, b)`. -/
def det (a b : Vec) : ℤ := a.1 * b.2 - a.2 * b.1

/-- One flip tetrahedron, by its two kept sides `a, b` (`det(a, b) = 1`); its diagonals are
`a + b` (removed) and `b − a` (added). -/
structure FlipTet where
  a : Vec
  b : Vec
  deriving DecidableEq, Repr

/-- The six edges of a flip tetrahedron, as (slope, angle type). -/
def FlipTet.edges (t : FlipTet) : List (Vec × Fin 3) :=
  [(t.a, 0), (t.a, 0), (t.b, 1), (t.b, 1), (t.a + t.b, 2), (t.b - t.a, 2)]

/-- A Farey triangle `(x, y, v)`: entry edge `(x, y)`, apex `v`. -/
structure State where
  x : Vec
  y : Vec
  v : Vec
  deriving DecidableEq, Repr

/-- The initial Farey triangle `(1,0), (0,1), (1,1)`. -/
def State.init : State := ⟨(1, 0), (0, 1), (1, 1)⟩

/-- Orient the square of a flip: signs `±k₁, ±k₂` with `a + b = removed`, then order so that
`det(a, b) > 0`. -/
def orient (removed k1 k2 : Vec) : FlipTet :=
  let cands : List (Vec × Vec) := [(k1, k2), (k1, -k2), (-k1, k2), (-k1, -k2)]
  let ab := (cands.find? (fun p => p.1 + p.2 = removed)).getD (k1, k2)
  if 0 < det ab.1 ab.2 then ⟨ab.1, ab.2⟩ else ⟨ab.2, ab.1⟩

/-- One step of the layering: the tetrahedron of the flip and the next Farey triangle. -/
def step (st : State) : Letter → FlipTet × State
  | .R =>
    let new := if canon (st.y + st.v) ≠ canon st.x then st.y + st.v else st.y - st.v
    (orient st.x st.y st.v, ⟨st.v, st.y, new⟩)
  | .L =>
    let new := if canon (st.x + st.v) ≠ canon st.y then st.x + st.v else st.x - st.v
    (orient st.y st.x st.v, ⟨st.x, st.v, new⟩)

/-- The tetrahedra of a word, the slopes added at each step, and the final Farey triangle. -/
def layer : List Letter → State → List FlipTet × List Vec × State
  | [], st => ([], [], st)
  | l :: w, st =>
    let (t, st') := step st l
    let (ts, ns, fin) := layer w st'
    (t :: ts, st'.v :: ns, fin)

/-- The closing map of a word, by its entries `M i j`: it sends `(1,0) ↦ x`, `(0,1) ↦ y` of the
final Farey triangle (slopes are taken up to sign, so the sign of each column is immaterial). -/
def monodromy (w : List Letter) : Fin 2 → Fin 2 → ℤ :=
  let fin := (layer w State.init).2.2
  ![![fin.x.1, fin.y.1], ![fin.x.2, fin.y.2]]

/-- The action of a `2 × 2` integer array on a vector. -/
def act (M : Fin 2 → Fin 2 → ℤ) (s : Vec) : Vec :=
  (M 0 0 * s.1 + M 0 1 * s.2, M 1 0 * s.1 + M 1 1 * s.2)

/-- The adjugate (the inverse up to sign, which is immaterial on slopes). -/
def adj (M : Fin 2 → Fin 2 → ℤ) : Fin 2 → Fin 2 → ℤ :=
  ![![M 1 1, -M 0 1], ![-M 1 0, M 0 0]]

/-- The slopes `M^j s` for `j = -2, …, 2`, in canonical form. -/
def orbitWindow (M : Fin 2 → Fin 2 → ℤ) (s : Vec) : List Vec :=
  [canon (act (adj M) (act (adj M) s)), canon (act (adj M) s), canon s, canon (act M s),
    canon (act M (act M s))]

/-- The edge of the layered triangulation carrying slope `s`: the first added slope whose
`M`-orbit window contains `s`. -/
def edgeOf (w : List Letter) (s : Vec) : Option ℕ :=
  let added := (layer w State.init).2.1
  added.findIdx? (fun n => canon s ∈ orbitWindow (monodromy w) n)

/-- **The edge-gluing exponents of the layered triangulation of `w`**: the number of edges of
tetrahedron `i` of angle type `j` lying on edge `k`. -/
def layeredExp (w : List Letter) (k i : ℕ) (j : Fin 3) : ℕ :=
  match (layer w State.init).1[i]? with
  | none => 0
  | some t => (t.edges.filter (fun e => e.2 = j ∧ edgeOf w e.1 = some k)).length

/-- Every edge of every tetrahedron of `w` is assigned to an edge (the orbit window suffices). -/
def allEdgesAssigned (w : List Letter) : Bool :=
  (layer w State.init).1.all (fun t => t.edges.all (fun e => (edgeOf w e.1).isSome))

/-! ### Face pairings

The two bottom faces of a flip tetrahedron are the two triangles of the punctured-torus
triangulation `{a, b, a + b}`, and its two top faces are the triangles of `{a, b, b − a}`. In a
punctured torus both triangles of a triangulation carry all three of its slopes, so the face
pairing of the layered complex (the top of `Δᵢ` onto the bottom of `Δᵢ₊₁`, and the top of the last
onto the image under the closing map `M` of the bottom of the first) identifies edges of equal
slope, and the edges of the complex are the slope classes modulo `M`. -/

/-- The slopes of the bottom triangulation of a flip tetrahedron, `{a, b, a + b}`. -/
def FlipTet.bottom (t : FlipTet) : List Vec := [canon t.a, canon t.b, canon (t.a + t.b)]

/-- The slopes of the top triangulation of a flip tetrahedron, `{a, b, b − a}`. -/
def FlipTet.top (t : FlipTet) : List Vec := [canon t.a, canon t.b, canon (t.b - t.a)]

/-- The face pairings of the layering of `w` match: the top triangulation of each tetrahedron is
the bottom triangulation of the next, and the top of the last is `M` applied to the bottom of the
first. -/
def facesMatch (w : List Letter) : Bool :=
  let ts := (layer w State.init).1
  let M := monodromy w
  match ts.head?, ts.getLast? with
  | some t0, some tl =>
    (List.zip ts ts.tail).all (fun p => p.1.top.isPerm p.2.bottom) &&
      tl.top.isPerm (t0.bottom.map (fun v => canon (act M v)))
  | _, _ => false

/-! ### The word `RL` -/

/-- The word `RL`. -/
def wRL : List Letter := [.R, .L]

theorem layer_RL_tets :
    (layer wRL State.init).1 = [⟨(0, -1), (1, 1)⟩, ⟨(1, 2), (-1, -1)⟩] := by decide

theorem layer_RL_added : (layer wRL State.init).2.1 = [(1, 2), (2, 3)] := by decide

/-- The closing map of `RL` is `[[1,1],[1,2]]`. -/
theorem layer_RL_monodromy : monodromy wRL = ![![1, 1], ![1, 2]] := by decide

open QOU.Observations.ConnectorVol41Chain in
/-- The closing map of the layering of `RL`, as the element `L·R` of `SL(2, ℤ)`. -/
def LR := L * R

open QOU.Observations.ConnectorVol41Chain in
/-- `L·R` has the entries of the closing map computed by the layering of `RL`. -/
theorem LR_entries (i j : Fin 2) : LR.1 i j = monodromy wRL i j := by
  rw [layer_RL_monodromy]; fin_cases i <;> fin_cases j <;> decide

open QOU.Observations.ConnectorVol41Chain in
/-- `L·R = R⁻¹ (R·L) R`, so the layering monodromy is conjugate to the cat map. -/
theorem RL_isConj_LR : IsConj RL LR :=
  isConj_iff.mpr ⟨R⁻¹, by simp only [LR, RL, inv_inv]; group⟩

theorem layer_RL_allEdgesAssigned : allEdgesAssigned wRL = true := by decide

/-- **The face pairings of the `RL` layering match** (the top of `Δ₀` is the bottom of `Δ₁`, and
the top of `Δ₁` is `M` applied to the bottom of `Δ₀`), so its edges are the slope classes used by
`edgeOf`. -/
theorem layer_RL_facesMatch : facesMatch wRL = true := by decide

/-- The edge exponents of `RL`: edge `0` (slope orbit of `(1,2)`) has `(2, 0, 1)` in both
tetrahedra, edge `1` (orbit of `(2,3)`) has `(0, 2, 1)` in both. -/
theorem layeredExp_RL :
    (fun (k i : Fin 2) (j : Fin 3) => layeredExp wRL k i j) =
      ![![![2, 0, 1], ![2, 0, 1]], ![![0, 2, 1], ![0, 2, 1]]] := by
  funext k i j; fin_cases k <;> fin_cases i <;> fin_cases j <;> decide

/-- The angle-slot permutation of each tetrahedron: swap slots `1, 2` in tetrahedron `0`,
swap slots `0, 2` in tetrahedron `1`. -/
def slotPerm : Fin 2 → Equiv.Perm (Fin 3)
  | 0 => Equiv.swap 1 2
  | 1 => Equiv.swap 0 2

/-- **The layered triangulation of `RL` is the `m004` gluing**, up to relabelling: with the two
edges in the same order and the angle slots of tetrahedron `i` permuted by `slotPerm i`,
`m004Exp k i j = layeredExp RL k i (slotPerm i j)`. -/
theorem layeredExp_RL_relabel (k i : Fin 2) (j : Fin 3) :
    QOU.Observations.ConnectorVol41Chain.m004Exp k i j = layeredExp wRL k i (slotPerm i j) := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;> decide

/-- Relabelling the angle slots of each tetrahedron by `slotPerm`. -/
def slotRelabel {α : Type*} (θ : Fin 2 → Fin 3 → α) : Fin 2 → Fin 3 → α :=
  fun i j => θ i (slotPerm i j)

/-- Edge `k` of `m004` at the relabelled angles is edge `k` of the layered `RL` triangulation,
over any commutative semiring. -/
theorem edge_sum_relabel {S : Type*} [CommSemiring S] (θ : Fin 2 → Fin 3 → S) (k : Fin 2) :
    ∑ i : Fin 2, ∑ j : Fin 3,
        (QOU.Observations.ConnectorVol41Chain.m004Exp k i j : S) * slotRelabel θ i j =
      ∑ i : Fin 2, ∑ j : Fin 3, (layeredExp wRL k i j : S) * θ i j := by
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [slotRelabel, layeredExp_RL_relabel]
  exact Equiv.sum_comp (slotPerm i) (fun j => (layeredExp wRL k i j : S) * θ i j)

/-- The three angle slots of a tetrahedron, after relabelling and applying any `F`, have the same
sum, in any additive commutative monoid. -/
theorem sum3_relabel {α M : Type*} [AddCommMonoid M] (F : α → M) (θ : Fin 2 → Fin 3 → α)
    (i : Fin 2) :
    F (slotRelabel θ i 0) + F (slotRelabel θ i 1) + F (slotRelabel θ i 2) =
      F (θ i 0) + F (θ i 1) + F (θ i 2) := by
  fin_cases i <;> simp [slotRelabel, slotPerm, Equiv.swap_apply_of_ne_of_ne] <;> abel

/-! ### The completeness equations of the `RL` layering pin the shapes

The probe `computations/probes/nz_gluing_from_braid_monodromy_probe.py` reads the cusp
triangulation of the `RL` layering and gives, for shapes `a = z₀`, `b = z₁` on the type-`0`
edges, the meridian equation `a (1 − b) = 1` and the longitude equation
`a (1 − a) = b (1 − b)`. Over any integral domain they force `a = b` and `b² − b + 1 = 0`. -/

/-- **The completeness equations of the `RL` layering pin the shapes.** Over an integral domain,
shapes `a, b` with `b ≠ 0`, `b ≠ 2` that solve the meridian equation `a (1 − b) = 1` and the
longitude equation `a (1 − a) = b (1 − b)` are equal, and are roots of `x² − x + 1`. -/
theorem rl_cusp_shapes {K : Type*} [CommRing K] [IsDomain K] {a b : K} (hb0 : b ≠ 0)
    (hb2 : b ≠ 2) (hm : a * (1 - b) = 1) (hl : a * (1 - a) = b * (1 - b)) :
    a = b ∧ b ^ 2 - b + 1 = 0 := by
  have h1 : -b * ((2 - b) * (b ^ 2 - b + 1)) = 0 := by
    linear_combination (1 - b) ^ 2 * hl - ((1 - b) - a * (1 - b) - 1) * hm
  have hq : b ^ 2 - b + 1 = 0 := by
    rcases mul_eq_zero.mp h1 with h | h
    · exact absurd (neg_eq_zero.mp h) hb0
    · rcases mul_eq_zero.mp h with h | h
      · exact absurd (sub_eq_zero.mp h).symm hb2
      · exact h
  have hc : (1 : K) - b ≠ 0 := by
    intro h; rw [h, mul_zero] at hm; exact zero_ne_one hm
  refine ⟨?_, hq⟩
  have h2 : (a - b) * (1 - b) = 0 := by linear_combination hm + hq
  rcases mul_eq_zero.mp h2 with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hc

end QOU.Observations.LayeredTriangulation
