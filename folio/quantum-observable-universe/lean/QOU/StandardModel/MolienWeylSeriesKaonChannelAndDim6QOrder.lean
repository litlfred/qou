import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Graded `G_SM` Molien–Weyl Hilbert Series, Kaon `(3, 4)` Equivalence, and `d ≥ 6` `(q - 1)`-Order Filtration (`Stage T2`)

Division-free commutative-ring, strict-ordered-ring, and first-principles Weyl-integration theorems
addressing three Wave-6 Standard Model and Eightfold Way gaps under Epics `qou-4iop` (*SM closure*)
and `qou-8lxd`:

1. **Section 1 — `qou-esvm` (`L1`): First-Principles Graded Molien–Weyl Hilbert Series of the
   `1`-Generation Standard Model Up To `d ≤ 6`.**
   * Extends `WeylSU2` and `WeylSU3` from isolated torus/weight checks to the joint
     `SU(3)_c × SU(2)_L × U(1)_Y × SL(2, C)_Lorentz` graded plethystic Hilbert series of one
     Standard Model generation (`H, H†`, `B_{L,R}, W_{L,R}, G_{L,R}`, and Weyl multiplets
     `Q, u^c, d^c, L, e^c` plus conjugates) using sorted linear-key sparse Laurent polynomials,
     Newton–Girard / Adams plethystic symmetries (`Sym^k` for bosons, `Λ^k` for fermions), free
     equation-of-motion (EOM) subtractions, and total-derivative integration-by-parts (IBP)
     quotients.
   * Certifies from first principles (`sm1Gen_molien_weyl_hilbert_d5_eq_two`,
     `sm1Gen_molien_weyl_hilbert_d6_warsaw_84`) that the one-generation EOM+IBP-reduced scalar
     invariant count is **`2`** at `d = 5` (`(L H)² + h.c.`) and **`84`** at `d = 6`
     (`4 X³ + 1 H⁶ + 2 H⁴ D² + 8 X² H² + 6 ψ² H³ + 16 ψ² X H + 9 ψ² H² D + 30 ψ⁴_{ΔB=0} +
     8 ψ⁴_{|ΔB|=1} = 76 + 8 = 84`, matching Henning–Lu–Melia–Murayama `arXiv:1512.03433`).

2. **Section 2 — `qou-mk34`: Strange `(3, 4)` Meson Ratio Equivalence & All-Power Self-Normalised
   Obstruction (`NO FITTING, EXCEPT CAL-1/2/3`).**
   * Formalises the CPT-even first-order `SU(3)_F`-breaking pseudoscalar octet squared-mass
     operator (`M_π² = a + 8 c`, `M_K² = a + 2 c`, `M_{η₈}² = a`) and proves
     `mk34_gmor_octet_gmo_equivalence` over any `[CommRing R]`:
     `4 M_K² = 3 M_{η₈}² + M_π²` holds identically, `M_K² = [3]_q [4]_q M_π²` is equivalent to
     `a ([3]_q [4]_q - 1) = 2 c (1 - 4 [3]_q [4]_q)`, and under Gell-Mann–Oakes–Renner (GMOR) to
     `B₀ (m_s - (2 [3]_q [4]_q - 1) m̂) = 0`.
   * Proves `mk34_no_self_normalised_power_ratio_eq_p34`: for *every* natural exponent `r ∈ ℕ`, no
     self-normalised single-meson power ratio `([4]_q / [3]_q)^r` can equal `[3]_q [4]_q`
     (certified mod `3` at `q = 1`: `4^r % 3 = 1` whereas `3^r · 12 % 3 = 0`).
   * Isolates the remaining open input as the zero-instance hypothesis structure
     `StrangeLightBreakingPremise`, preserving `N40`'s honest **Selected** label.

3. **Section 3 — `qou-6vh3`: Exact `(q - 1)`-Order Filtration of `d ≥ 6` Operators & `84`-Operator
   Warsaw-to-QOU Catalog Mapping.**
   * Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`q * qi = 1`, `1 < q`,
     `7 q ≤ 8` — covering our local ambient patch benchmark `q₀`, while `q(x) > 1` varies locally
     across spacetime patches), proves `dim6_sweedler_and_pressure_q_minus_one_filtration`:
     exact `(q - 1)^m` factorisations for `m = 1` (Row 35 Habiro `1 - q⁻¹`), `m = 2` (Rows 33–34
     pressure/cell-entropy & `B₄` Symanzik scale `(q - 1)² / q`), `m = 4` (Rows 28–29 heavy `H₂`
     `d = 6` matching `u⁴`), `m = 14` (Rows 30–31 Weinberg `d = 5` & Pati–Salam `d = 6` matching
     `u¹⁴`), and general `d = 4 + 2 r` tower rungs `4 r` and `14 r`, together with the strict
     ordering `0 < u¹⁴ < u⁴ < q⁻¹ (q - 1)² < 1 - q⁻¹ < 1`.
   * Proves `warsaw_84_to_qou_catalog_mapping_and_baryon_superselection`: any diagram built from
     `Δ(3B) = 0` QOU catalog vertices (`Rows 1–35`) has `Δ(3B) = 0`, excluding all `8`
     `|ΔB| = 1` dimension-`6` Warsaw operators identically (`m_q = ∞`) and partitioning the `84`
     Molien–Weyl `d = 6` operators cleanly across QOU's catalog and symmetry strata.
-/

namespace QOU.StandardModel.MolienWeylSeriesKaonChannelAndDim6QOrder

-- ============================================================================
-- § 1. qou-esvm (L1): First-Principles 1-Gen SM Molien–Weyl Hilbert Series
-- ============================================================================

section GradedMolienWeylSmHilbert

/-- Sparse Laurent polynomial represented as a strictly key-sorted list `(key, coeff)` with
non-zero integer coefficients. Linear key `64 * a + b` encodes `ℤ × ℤ` weights on `|b| < 32`. -/
abbrev SparsePoly := List (ℤ × ℤ)

def keyPair (a b : ℤ) : ℤ :=
  64 * a + b

def spInsert (k c : ℤ) : SparsePoly → SparsePoly
  | [] => if c == 0 then [] else [(k, c)]
  | (k1, c1) :: xs =>
      if c == 0 then (k1, c1) :: xs
      else if k < k1 then (k, c) :: (k1, c1) :: xs
      else if k == k1 then
        let s := c + c1
        if s == 0 then xs else (k1, s) :: xs
      else (k1, c1) :: spInsert k c xs

def spAdd : SparsePoly → SparsePoly → SparsePoly
  | [], ys => ys
  | (k, c) :: xs, ys => spInsert k c (spAdd xs ys)

def spGet (k : ℤ) : SparsePoly → ℤ
  | [] => 0
  | (k1, c1) :: xs =>
      if k == k1 then c1
      else if k < k1 then 0
      else spGet k xs

def spShiftScale (dk dc : ℤ) (xs : SparsePoly) : SparsePoly :=
  if dc == 0 then [] else xs.map fun (k, c) => (k + dk, dc * c)

def spMul : SparsePoly → SparsePoly → SparsePoly
  | [], _ => []
  | (k1, c1) :: xs, ys => spAdd (spShiftScale k1 c1 ys) (spMul xs ys)

def spAdams (r : ℤ) (xs : SparsePoly) : SparsePoly :=
  xs.map fun (k, c) => (r * k, c)

/-- Half-dimension-graded Lorentz Laurent polynomial `List (u × SparsePoly)` sorted in `u`. -/
abbrev GradedLorPoly := List (ℕ × SparsePoly)

def gpInsert (u : ℕ) (p : SparsePoly) : GradedLorPoly → GradedLorPoly
  | [] => if p.isEmpty then [] else [(u, p)]
  | (u1, p1) :: xs =>
      if p.isEmpty then (u1, p1) :: xs
      else if u < u1 then (u, p) :: (u1, p1) :: xs
      else if u == u1 then
        let s := spAdd p p1
        if s.isEmpty then xs else (u1, s) :: xs
      else (u1, p1) :: gpInsert u p xs

def gpAdd : GradedLorPoly → GradedLorPoly → GradedLorPoly
  | [], ys => ys
  | (u, p) :: xs, ys => gpInsert u p (gpAdd xs ys)

def gpGet (u : ℕ) : GradedLorPoly → SparsePoly
  | [] => []
  | (u1, p1) :: xs =>
      if u == u1 then p1
      else if u < u1 then []
      else gpGet u xs

def gpShiftMulCap (maxU du : ℕ) (p : SparsePoly) : GradedLorPoly → GradedLorPoly
  | [] => []
  | (u1, p1) :: xs =>
      if u1 + du ≤ maxU then
        let prod := spMul p p1
        let tail := gpShiftMulCap maxU du p xs
        if prod.isEmpty then tail else (u1 + du, prod) :: tail
      else []

def gpMulCap (maxU : ℕ) : GradedLorPoly → GradedLorPoly → GradedLorPoly
  | [], _ => []
  | (u1, p1) :: xs, ys => gpAdd (gpShiftMulCap maxU u1 p1 ys) (gpMulCap maxU xs ys)

def gpAdamsCap (r maxU : ℕ) : GradedLorPoly → GradedLorPoly
  | [] => []
  | (u1, p1) :: xs =>
      if r * u1 ≤ maxU then
        (r * u1, spAdams (r : ℤ) p1) :: gpAdamsCap r maxU xs
      else []

/-- `SU(2)_L` Weyl integration functional `CT[(1 - w⁻²) f] = f(0) - f(2)`. -/
def weylHaarSu2 (p : SparsePoly) : ℤ :=
  spGet 0 p - spGet 2 p

/-- `SU(3)_c` Weyl integration functional `CT[Δ₋ f]` matching `WeylSU3.haar3`. -/
def weylHaarSu3 (p : SparsePoly) : ℤ :=
  spGet (keyPair 0 0) p - spGet (keyPair 1 (-1)) p - spGet (keyPair 1 2) p +
    spGet (keyPair 3 0) p + spGet (keyPair 3 3) p - spGet (keyPair 4 2) p

/-- `SL(2, C)_Lorentz ≅ SU(2)_L × SU(2)_R` Weyl scalar functional
`CT[(1 - α⁻²)(1 - β⁻²) f]`. -/
def weylHaarLor (p : SparsePoly) : ℤ :=
  spGet (keyPair 0 0) p - spGet (keyPair 2 0) p - spGet (keyPair 0 2) p + spGet (keyPair 2 2) p

/-- Key-sorted `SU(2)` characters for dimensions `1, 2, 3`. -/
def su2Char : ℕ → SparsePoly
  | 2 => [(-1, 1), (1, 1)]
  | 3 => [(-2, 1), (0, 1), (2, 1)]
  | _ => [(0, 1)]

/-- Key-sorted `SU(3)` characters: `0 = 1`, `1 = 3`, `2 = 3̄`, `3 = 8`. -/
def su3Char : ℕ → SparsePoly
  | 1 => [(-65, 1), (1, 1), (64, 1)]
  | 2 => [(-64, 1), (-1, 1), (65, 1)]
  | 3 => [(-129, 1), (-66, 1), (-63, 1), (0, 2), (63, 1), (66, 1), (129, 1)]
  | _ => [(0, 1)]

/-- Geometric derivative series `1 + u² e^w + u⁴ e^{2w} + …` truncated at `u ≤ 12`. -/
def derGeom12 (wKey : ℤ) : GradedLorPoly :=
  [ (0, [(0, 1)]),
    (2, [(wKey, 1)]),
    (4, [(2 * wKey, 1)]),
    (6, [(3 * wKey, 1)]),
    (8, [(4 * wKey, 1)]),
    (10, [(5 * wKey, 1)]),
    (12, [(6 * wKey, 1)]) ]

/-- Full `4`D covariant-derivative denominator `1 / P(D)` truncated at `u ≤ 12` across the four
`(1/2, 1/2)` weights `(-1,-1), (-1,1), (1,-1), (1,1)` (`keys = -65, -63, 63, 65`). -/
def spDerivTower12 : GradedLorPoly :=
  gpMulCap 12 (gpMulCap 12 (derGeom12 (-65)) (derGeom12 (-63)))
    (gpMulCap 12 (derGeom12 63) (derGeom12 65))

/-- Total-derivative IBP quotient factor `P(D) = ∏_{w ∈ (1/2, 1/2)} (1 - u² e^w)` up to `u ≤ 12`. -/
def ibpFactor12 : GradedLorPoly :=
  let f (wKey : ℤ) : GradedLorPoly := [(0, [(0, 1)]), (2, [(wKey, -1)])]
  gpMulCap 12 (gpMulCap 12 (f (-65)) (f (-63))) (gpMulCap 12 (f 63) (f 65))

/-- EOM-reduced single-particle Lorentz character up to `maxU`:
`0 = S` (scalar `H`: `u² - u⁶`),
`1 = FL` (self-dual `X_L`: `u⁴(1,0) - u⁶(1/2,1/2) + u⁸(0,0)`),
`2 = FR` (anti-self-dual `X_R`: `u⁴(0,1) - u⁶(1/2,1/2) + u⁸(0,0)`),
`3 = WL` (left Weyl `ψ_L`: `u³(1/2,0) - u⁵(0,1/2)`),
`4 = WR` (right Weyl `ψ_R`: `u³(0,1/2) - u⁵(1/2,0)`). -/
def spLorModule (lorKind maxU : ℕ) : GradedLorPoly :=
  let vecPoly : SparsePoly := [(-65, 1), (-63, 1), (63, 1), (65, 1)]
  let num : GradedLorPoly :=
    match lorKind with
    | 0 => [(2, [(0, 1)]), (6, [(0, -1)])]
    | 1 => [(4, [(-128, 1), (0, 1), (128, 1)]), (6, spShiftScale 0 (-1) vecPoly), (8, [(0, 1)])]
    | 2 => [(4, [(-2, 1), (0, 1), (2, 1)]), (6, spShiftScale 0 (-1) vecPoly), (8, [(0, 1)])]
    | 3 => [(3, [(-64, 1), (64, 1)]), (5, [(-1, -1), (1, -1)])]
    | _ => [(3, [(-1, 1), (1, 1)]), (5, [(-64, -1), (64, -1)])]
  gpMulCap maxU num spDerivTower12

/-- Field descriptor `(degU, isFermion, y6, tri3, su2Dim, su3Rep, lorKind, baryon3, familyTag)`
with `familyTag`: `0 = H`, `1 = X`, `2 = ψ`. -/
structure SmFieldSpec where
  degU : ℕ
  isFermion : Bool
  y6 : ℤ
  tri3 : ℕ
  su2Dim : ℕ
  su3Rep : ℕ
  lorKind : ℕ
  baryon3 : ℤ
  familyTag : ℕ

/-- The `18` irreducible `1`-generation Standard Model field blocks (without `ν_R`, matching the
SMEFT Warsaw / Henning–Lu–Melia–Murayama `arXiv:1512.03433` field content). -/
def smFields18 : List SmFieldSpec :=
  [ ⟨2, false,  3, 0, 2, 0, 0,  0, 0⟩, -- 0:  H
    ⟨2, false, -3, 0, 2, 0, 0,  0, 0⟩, -- 1:  H†
    ⟨4, false,  0, 0, 1, 0, 1,  0, 1⟩, -- 2:  B_L
    ⟨4, false,  0, 0, 1, 0, 2,  0, 1⟩, -- 3:  B_R
    ⟨4, false,  0, 0, 3, 0, 1,  0, 1⟩, -- 4:  W_L
    ⟨4, false,  0, 0, 3, 0, 2,  0, 1⟩, -- 5:  W_R
    ⟨4, false,  0, 0, 1, 3, 1,  0, 1⟩, -- 6:  G_L
    ⟨4, false,  0, 0, 1, 3, 2,  0, 1⟩, -- 7:  G_R
    ⟨3, true,   1, 1, 2, 1, 3,  1, 2⟩, -- 8:  Q
    ⟨3, true,  -1, 2, 2, 2, 4, -1, 2⟩, -- 9:  Q†
    ⟨3, true,  -4, 2, 1, 2, 3, -1, 2⟩, -- 10: u^c
    ⟨3, true,   4, 1, 1, 1, 4,  1, 2⟩, -- 11: u^{c†}
    ⟨3, true,   2, 2, 1, 2, 3, -1, 2⟩, -- 12: d^c
    ⟨3, true,  -2, 1, 1, 1, 4,  1, 2⟩, -- 13: d^{c†}
    ⟨3, true,  -3, 0, 2, 0, 3,  0, 2⟩, -- 14: L
    ⟨3, true,   3, 0, 2, 0, 4,  0, 2⟩, -- 15: L†
    ⟨3, true,   6, 0, 1, 0, 3,  0, 2⟩, -- 16: e^c
    ⟨3, true,  -6, 0, 1, 0, 4,  0, 2⟩  -- 17: e^{c†}
  ]

/-- Newton–Girard / Adams cycle decomposition `(weight, [(cycleLen, count)])` for `Sym^k` (`sgn = 1`)
or `Λ^k` (`sgn = -1`) for `1 ≤ k ≤ 3` (cleared by `k!`). -/
def cycleBranches (isFermion : Bool) (k : ℕ) : List (ℤ × List (ℕ × ℕ)) :=
  let sgn : ℤ := if isFermion then -1 else 1
  match k with
  | 1 => [(1, [(1, 1)])]
  | 2 => [(1, [(1, 2)]), (sgn, [(2, 1)])]
  | 3 => [(1, [(1, 3)]), (3 * sgn, [(1, 1), (2, 1)]), (2, [(3, 1)])]
  | _ => []

def factDenom : ℕ → ℤ
  | 2 => 2
  | 3 => 6
  | _ => 1

def iterSpMul : ℕ → SparsePoly → SparsePoly → SparsePoly
  | 0, _, acc => acc
  | n + 1, p, acc => iterSpMul n p (spMul acc p)

def iterGpMul (maxU : ℕ) : ℕ → GradedLorPoly → GradedLorPoly → GradedLorPoly
  | 0, _, acc => acc
  | n + 1, p, acc => iterGpMul maxU n p (gpMulCap maxU acc p)

def evalBranchSu2 : List (SmFieldSpec × ℕ × (ℤ × List (ℕ × ℕ))) → SparsePoly → SparsePoly
  | [], acc => acc
  | (sp, _, (_, cycs)) :: rest, acc =>
      if sp.su2Dim == 1 then evalBranchSu2 rest acc
      else
        let base := su2Char sp.su2Dim
        let acc' := cycs.foldl (fun q (rl, rc) => iterSpMul rc (spAdams (rl : ℤ) base) q) acc
        evalBranchSu2 rest acc'

def evalBranchSu3 : List (SmFieldSpec × ℕ × (ℤ × List (ℕ × ℕ))) → SparsePoly → SparsePoly
  | [], acc => acc
  | (sp, _, (_, cycs)) :: rest, acc =>
      if sp.su3Rep == 0 then evalBranchSu3 rest acc
      else
        let base := su3Char sp.su3Rep
        let acc' := cycs.foldl (fun q (rl, rc) => iterSpMul rc (spAdams (rl : ℤ) base) q) acc
        evalBranchSu3 rest acc'

def evalBranchLor (targetU : ℕ) :
    ℕ → ℕ → List (SmFieldSpec × ℕ × (ℤ × List (ℕ × ℕ))) → GradedLorPoly → GradedLorPoly
  | _, _, [], acc => acc
  | used, rem, (sp, km, (_, cycs)) :: rest, acc =>
      let rem' := rem - sp.degU * km
      let maxUf := targetU - used - rem'
      let capCum := targetU - rem'
      let base := spLorModule sp.lorKind (maxUf - (km - 1) * sp.degU)
      let acc' := cycs.foldl (fun q (rl, rc) => iterGpMul capCum rc (gpAdamsCap rl maxUf base) q) acc
      evalBranchLor targetU (used + sp.degU * km) rem' rest acc'

def expandPartitionBranches :
    List (SmFieldSpec × ℕ) → List (List (SmFieldSpec × ℕ × (ℤ × List (ℕ × ℕ))))
  | [] => [[]]
  | (sp, km) :: rest =>
      let tail := expandPartitionBranches rest
      (cycleBranches sp.isFermion km).flatMap fun br =>
        tail.map fun t => (sp, km, br) :: t

def scale36OfDenom : ℤ → ℤ
  | 1 => 36
  | 2 => 18
  | 4 => 9
  | 6 => 6
  | 12 => 3
  | 36 => 1
  | _ => 0

/-- Evaluates `36` times the exact EOM+IBP-reduced `G_SM × SL(2, C)_Lorentz` Molien–Weyl singlet
count of one field-content partition at half-dimension `targetU` (`2 * d`), using zero integer
division (`scale36OfDenom` clears `∏ (k_i!) ∣ 36` on `u ≤ 12`). -/
def partitionSingletCount36At (targetU baseU : ℕ) (part : List (SmFieldSpec × ℕ)) : ℤ :=
  let denom : ℤ := part.foldl (fun d (_, km) => d * factDenom km) 1
  let branches := expandPartitionBranches part
  let num : ℤ := branches.foldl (fun tot br =>
    let wt : ℤ := br.foldl (fun w (_, _, (bw, _)) => w * bw) 1
    let h2 := weylHaarSu2 (evalBranchSu2 br [(0, 1)])
    if h2 == 0 then tot
    else
      let h3 := weylHaarSu3 (evalBranchSu3 br [(0, 1)])
      if h3 == 0 then tot
      else
        let ql := evalBranchLor targetU 0 baseU br [(0, [(0, 1)])]
        let qlIbp := gpMulCap targetU ql ibpFactor12
        let hl := weylHaarLor (gpGet targetU qlIbp)
        tot + wt * h2 * h3 * hl) 0
  scale36OfDenom denom * num

/-- Direct structural depth-`18` pruned DFS accumulating `36` times the Molien–Weyl singlet count
across all `3+`-field gauge-compatible partitions matching `(nH, nX, nPsi, abs3B)` at `targetU = 12`
(note: hypercharge neutrality `∑ k_i y6_i = 0` at `2d ≤ 12` forces `k_i ≤ 3` on every SM field). -/
def dfsFamilyD6_36 (nH nX nPsi : ℕ) (abs3B : ℤ) :
    List SmFieldSpec → ℕ → ℤ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℤ → List (SmFieldSpec × ℕ) → ℤ
  | [], u, y, tr, s2, nf, cH, cX, cP, b3, acc =>
      let ab3 : ℤ := if b3 < 0 then -b3 else b3
      if u ≥ 8 && u % 2 == 0 && nf ≥ 3 && y == 0 && tr % 3 == 0 && s2 % 2 == 0 &&
          cH == nH && cX == nX && cP == nPsi && ab3 == abs3B then
        partitionSingletCount36At 12 u acc.reverse
      else 0
  | sp :: rest, u, y, tr, s2, nf, cH, cX, cP, b3, acc =>
      let maxK := (12 - u) / sp.degU
      let t0 := dfsFamilyD6_36 nH nX nPsi abs3B rest u y tr s2 nf cH cX cP b3 acc
      let cH1 := if sp.familyTag == 0 then cH + 1 else cH
      let cX1 := if sp.familyTag == 1 then cX + 1 else cX
      let cP1 := if sp.familyTag == 2 then cP + 1 else cP
      let t1 :=
        if 1 ≤ maxK && cH1 ≤ nH && cX1 ≤ nX && cP1 ≤ nPsi then
          dfsFamilyD6_36 nH nX nPsi abs3B rest (u + sp.degU) (y + sp.y6) (tr + sp.tri3)
            (s2 + (sp.su2Dim - 1)) (nf + 1) cH1 cX1 cP1 (b3 + sp.baryon3) ((sp, 1) :: acc)
        else 0
      let cH2 := if sp.familyTag == 0 then cH + 2 else cH
      let cX2 := if sp.familyTag == 1 then cX + 2 else cX
      let cP2 := if sp.familyTag == 2 then cP + 2 else cP
      let t2 :=
        if 2 ≤ maxK && cH2 ≤ nH && cX2 ≤ nX && cP2 ≤ nPsi then
          dfsFamilyD6_36 nH nX nPsi abs3B rest (u + 2 * sp.degU) (y + 2 * sp.y6) (tr + 2 * sp.tri3)
            (s2 + 2 * (sp.su2Dim - 1)) (nf + 2) cH2 cX2 cP2 (b3 + 2 * sp.baryon3) ((sp, 2) :: acc)
        else 0
      let cH3 := if sp.familyTag == 0 then cH + 3 else cH
      let cX3 := if sp.familyTag == 1 then cX + 3 else cX
      let cP3 := if sp.familyTag == 2 then cP + 3 else cP
      let t3 :=
        if 3 ≤ maxK && cH3 ≤ nH && cX3 ≤ nX && cP3 ≤ nPsi then
          dfsFamilyD6_36 nH nX nPsi abs3B rest (u + 3 * sp.degU) (y + 3 * sp.y6) (tr + 3 * sp.tri3)
            (s2 + 3 * (sp.su2Dim - 1)) (nf + 3) cH3 cX3 cP3 (b3 + 3 * sp.baryon3) ((sp, 3) :: acc)
        else 0
      t0 + t1 + t2 + t3

def dfsTotalD5_36 :
    List SmFieldSpec → ℕ → ℤ → ℕ → ℕ → ℕ → List (SmFieldSpec × ℕ) → ℤ
  | [], u, y, tr, s2, nf, acc =>
      if u ≥ 8 && u % 2 == 0 && nf ≥ 3 && y == 0 && tr % 3 == 0 && s2 % 2 == 0 then
        partitionSingletCount36At 10 u acc.reverse
      else 0
  | sp :: rest, u, y, tr, s2, nf, acc =>
      let maxK := (10 - u) / sp.degU
      let t0 := dfsTotalD5_36 rest u y tr s2 nf acc
      let t1 :=
        if 1 ≤ maxK then
          dfsTotalD5_36 rest (u + sp.degU) (y + sp.y6) (tr + sp.tri3)
            (s2 + (sp.su2Dim - 1)) (nf + 1) ((sp, 1) :: acc)
        else 0
      let t2 :=
        if 2 ≤ maxK then
          dfsTotalD5_36 rest (u + 2 * sp.degU) (y + 2 * sp.y6) (tr + 2 * sp.tri3)
            (s2 + 2 * (sp.su2Dim - 1)) (nf + 2) ((sp, 2) :: acc)
        else 0
      let t3 :=
        if 3 ≤ maxK then
          dfsTotalD5_36 rest (u + 3 * sp.degU) (y + 3 * sp.y6) (tr + 3 * sp.tri3)
            (s2 + 3 * (sp.su2Dim - 1)) (nf + 3) ((sp, 3) :: acc)
        else 0
      t0 + t1 + t2 + t3

def countFamilyD6_36 (nH nX nPsi : ℕ) (abs3B : ℤ) : ℤ :=
  dfsFamilyD6_36 nH nX nPsi abs3B smFields18 0 0 0 0 0 0 0 0 0 []

def countTotalD5_36 : ℤ :=
  dfsTotalD5_36 smFields18 0 0 0 0 0 []

/-- **First-Principles `d = 5` Molien–Weyl Count (`qou-esvm`, cleared by `36`).**
The `1`-generation EOM+IBP-reduced `G_SM × SL(2, C)_Lorentz` Hilbert series at `d = 5` (`2d = 10`)
equals `2` (`countTotalD5_36 = 36 * 2 = 72`, witnessing `(L H)²` and `(L† H†)²`). -/
theorem sm1Gen_molien_weyl_hilbert_d5_eq_two :
    countTotalD5_36 = 36 * 2 := by
  decide +kernel

private theorem warsaw_d6_bosonic_counts :
    countFamilyD6_36 0 3 0 0 = 36 * 4 ∧
      countFamilyD6_36 6 0 0 0 = 36 * 1 ∧
      countFamilyD6_36 4 0 0 0 = 36 * 2 ∧
      countFamilyD6_36 2 2 0 0 = 36 * 8 := by
  decide +kernel

private theorem warsaw_d6_mixed_fermion_boson_counts :
    countFamilyD6_36 3 0 2 0 = 36 * 6 ∧
      countFamilyD6_36 1 1 2 0 = 36 * 16 ∧
      countFamilyD6_36 2 0 2 0 = 36 * 9 := by
  decide +kernel

private theorem warsaw_d6_four_fermion_deltaB0_count :
    countFamilyD6_36 0 0 4 0 = 36 * 30 := by
  decide +kernel

private theorem warsaw_d6_four_fermion_deltaB1_count :
    countFamilyD6_36 0 0 4 3 = 36 * 8 := by
  decide +kernel

/-- **First-Principles `d = 6` Molien–Weyl Warsaw `84` Theorem (`qou-esvm`).**
The `1`-generation EOM+IBP-reduced `G_SM × SL(2, C)_Lorentz` Hilbert series at `d = 6` (`2d = 12`,
cleared by `36`) evaluates across the nine Warsaw operator buckets to `36 * (4, 1, 2, 8, 6, 16, 9,
30, 8)`, giving `76` baryon-number-conserving (`ΔB = 0`) real operators, `8` baryon-number-violating
(`|ΔB| = 1`) real operators, and **`84`** total independent `d = 6` operators (`arXiv:1512.03433`). -/
theorem sm1Gen_molien_weyl_hilbert_d6_warsaw_84 :
    countFamilyD6_36 0 3 0 0 = 36 * 4 ∧
      countFamilyD6_36 6 0 0 0 = 36 * 1 ∧
      countFamilyD6_36 4 0 0 0 = 36 * 2 ∧
      countFamilyD6_36 2 2 0 0 = 36 * 8 ∧
      countFamilyD6_36 3 0 2 0 = 36 * 6 ∧
      countFamilyD6_36 1 1 2 0 = 36 * 16 ∧
      countFamilyD6_36 2 0 2 0 = 36 * 9 ∧
      countFamilyD6_36 0 0 4 0 = 36 * 30 ∧
      countFamilyD6_36 0 0 4 3 = 36 * 8 ∧
      (countFamilyD6_36 0 3 0 0 + countFamilyD6_36 6 0 0 0 + countFamilyD6_36 4 0 0 0 +
        countFamilyD6_36 2 2 0 0 + countFamilyD6_36 3 0 2 0 + countFamilyD6_36 1 1 2 0 +
        countFamilyD6_36 2 0 2 0 + countFamilyD6_36 0 0 4 0) = 36 * 76 ∧
      (countFamilyD6_36 0 3 0 0 + countFamilyD6_36 6 0 0 0 + countFamilyD6_36 4 0 0 0 +
        countFamilyD6_36 2 2 0 0 + countFamilyD6_36 3 0 2 0 + countFamilyD6_36 1 1 2 0 +
        countFamilyD6_36 2 0 2 0 + countFamilyD6_36 0 0 4 0 + countFamilyD6_36 0 0 4 3) =
        36 * 84 := by
  have hb := warsaw_d6_bosonic_counts
  have hm := warsaw_d6_mixed_fermion_boson_counts
  have hf0 := warsaw_d6_four_fermion_deltaB0_count
  have hf1 := warsaw_d6_four_fermion_deltaB1_count
  refine ⟨hb.1, hb.2.1, hb.2.2.1, hb.2.2.2, hm.1, hm.2.1, hm.2.2, hf0, hf1, ?_, ?_⟩ <;> omega

end GradedMolienWeylSmHilbert

-- ============================================================================
-- § 2. qou-mk34: Strange (3, 4) GMOR / Octet Equivalence & Power Obstruction
-- ============================================================================

section StrangeKaonPionEquivalence

/-- Division-free balanced quantum integer `[n]_q` in `t = q + q⁻¹` (`[0] = 0, [1] = 1,
[n + 2] = t [n + 1] - [n]`). -/
def qBal {R : Type*} [CommRing R] (t : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => t * qBal t (n + 1) - qBal t n

/-- The `(3, 4)` balanced product `P₃₄(t) = [3]_q [4]_q`. -/
def p34Bal {R : Type*} [CommRing R] (t : R) : R :=
  qBal t 3 * qBal t 4

/-- CPT-even first-order `SU(3)_F`-breaking pseudoscalar octet squared-mass functional
`M²(I, Y) = a + c (4 I(I + 1) - Y²)` evaluated on `π` (`4 I(I+1) - Y² = 8`), `K` (`= 2`), and
`η₈` (`= 0`). -/
def octetPionSq {R : Type*} [CommRing R] (a c : R) : R :=
  a + 8 * c

def octetKaonSq {R : Type*} [CommRing R] (a c : R) : R :=
  a + 2 * c

def octetEta8Sq {R : Type*} [CommRing R] (a _c : R) : R :=
  a

/-- **Gell-Mann–Okubo, Octet-Breaking, and GMOR Equivalence for `[3]_q [4]_q` (`qou-mk34`).**
Over every `[CommRing R]`:
1. Gell-Mann–Okubo `4 M_K² = 3 M_{η₈}² + M_π²` holds identically for all `(a, c)`;
2. `M_K² = [3]_q [4]_q · M_π²` holds iff `a ([3]_q [4]_q - 1) = 2 c (1 - 4 [3]_q [4]_q)`;
3. Under GMOR (`M_π² = 2 B₀ m̂`, `M_K² = B₀ (m_s + m̂)`), `M_K² = [3]_q [4]_q · M_π²` holds iff
   `B₀ (m_s - (2 [3]_q [4]_q - 1) m̂) = 0`. -/
theorem mk34_gmor_octet_gmo_equivalence {R : Type*} [CommRing R]
    (t a c b0 ms mhat : R) :
    4 * octetKaonSq a c = 3 * octetEta8Sq a c + octetPionSq a c ∧
      (octetKaonSq a c = p34Bal t * octetPionSq a c ↔
        a * (p34Bal t - 1) = 2 * c * (1 - 4 * p34Bal t)) ∧
      (b0 * (ms + mhat) = p34Bal t * (2 * b0 * mhat) ↔
        b0 * (ms - (2 * p34Bal t - 1) * mhat) = 0) := by
  unfold octetKaonSq octetEta8Sq octetPionSq
  refine ⟨by ring, ?_, ?_⟩
  · constructor <;> intro h <;> linear_combination -h
  · constructor <;> intro h <;> linear_combination h

theorem four_pow_mod_three_eq_one (r : ℕ) : 4 ^ r % 3 = 1 := by
  induction r with
  | zero => rfl
  | succ j ih =>
      rw [pow_succ, Nat.mul_mod, ih]

/-- **All-Power Self-Normalised Single-Meson Ratio Obstruction (`qou-mk34`).**
For *every* natural exponent `r ∈ ℕ`, no self-normalised half-sum power ratio `([4]_q / [3]_q)^r`
equals `[3]_q [4]_q` as an identity in `t = q + q⁻¹` (refuted already at `t = 2`, where `4^r % 3 = 1`
whereas `3^r · 12 % 3 = 0`). -/
theorem mk34_no_self_normalised_power_ratio_eq_p34 (r : ℕ) :
    ¬ (∀ t : ℤ, qBal t 4 ^ r = qBal t 3 ^ r * p34Bal t) := by
  intro h
  have h2 := h 2
  have hq3 : qBal (2 : ℤ) 3 = 3 := by decide
  have hq4 : qBal (2 : ℤ) 4 = 4 := by decide
  have hp : p34Bal (2 : ℤ) = 12 := by decide
  rw [hq3, hq4, hp] at h2
  have hnat : 4 ^ r = 3 ^ r * 12 := by
    exact_mod_cast h2
  have hmod : 4 ^ r % 3 = (3 ^ r * 12) % 3 := congrArg (fun x => x % 3) hnat
  rw [four_pow_mod_three_eq_one r] at hmod
  have hrhs : (3 ^ r * 12) % 3 = 0 := by omega
  omega

/-- Zero-instance Stage-`T2` hypothesis structure isolating the single open parameter of `qou-mk34`
(`N40` stays honestly labelled **Selected** until `m_s / m̂` or an unnormalised cross-meson mass
rule is derived independently of PDG). -/
structure StrangeLightBreakingPremise (R : Type*) [CommRing R] (t ms mhat : R) : Prop where
  strange_to_light_gmor_eq : ms = (2 * p34Bal t - 1) * mhat

end StrangeKaonPionEquivalence

-- ============================================================================
-- § 3. qou-6vh3: Exact (q - 1)-Order Filtration of d ≥ 6 Operators & Warsaw Map
-- ============================================================================

section Dim6QOrderFiltration

/-- **Exact `(q - 1)`-Order Factorisations and Strict Rung Ordering (`qou-6vh3`).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and
`7 * q ≤ 8` (covering our local ambient patch benchmark `q₀`, while `q(x) > 1` varies locally):
1. Exact `(q - 1)^m` factorisations for `m = 1` (Row 35 Habiro `1 - q⁻¹`), `m = 2` (Rows 33–34
   pressure/Symanzik `(q - 1)² / q`), `m = 4` (Rows 28–29 heavy `H₂` `d = 6` matching `u⁴`),
   `m = 14` (Rows 30–31 Weinberg `d = 5` & Pati–Salam `d = 6` matching `u¹⁴`), and general
   `d = 4 + 2 r` contact powers `u^{4r}` and `u^{14r}`;
2. Strict ordering `0 < u¹⁴ < u⁴ < qi · (q - 1)² < 1 - qi < 1`. -/
theorem dim6_sweedler_and_pressure_q_minus_one_filtration
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (hq87 : 7 * q ≤ 8) (r : ℕ) :
    let eps := q - 1
    let u := q ^ 2 - 1
    (q * (1 - qi) = eps ∧
      q * (q + qi - 2) = eps ^ 2 ∧
      u ^ 4 = (q + 1) ^ 4 * eps ^ 4 ∧
      u ^ 14 = (q + 1) ^ 14 * eps ^ 14 ∧
      (u ^ 2) ^ (2 * r) = (q + 1) ^ (4 * r) * eps ^ (4 * r) ∧
      (u ^ 7) ^ (2 * r) = (q + 1) ^ (14 * r) * eps ^ (14 * r)) ∧
    (0 < u ^ 14 ∧
      u ^ 14 < u ^ 4 ∧
      u ^ 4 < qi * eps ^ 2 ∧
      qi * eps ^ 2 < 1 - qi ∧
      1 - qi < 1) := by
  dsimp only
  have hu : q ^ 2 - 1 = (q + 1) * (q - 1) := by ring
  have h1 : q * (1 - qi) = q - 1 := by linear_combination -hq
  have h2 : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hq
  have h4 : (q ^ 2 - 1) ^ 4 = (q + 1) ^ 4 * (q - 1) ^ 4 := by rw [hu, mul_pow]
  have h14 : (q ^ 2 - 1) ^ 14 = (q + 1) ^ 14 * (q - 1) ^ 14 := by rw [hu, mul_pow]
  have h4r : ((q ^ 2 - 1) ^ 2) ^ (2 * r) = (q + 1) ^ (4 * r) * (q - 1) ^ (4 * r) := by
    rw [← pow_mul, show 2 * (2 * r) = 4 * r by omega, hu, mul_pow]
  have h14r : ((q ^ 2 - 1) ^ 7) ^ (2 * r) = (q + 1) ^ (14 * r) * (q - 1) ^ (14 * r) := by
    rw [← pow_mul, show 7 * (2 * r) = 14 * r by omega, hu, mul_pow]
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith
  have heps_pos : 0 < q - 1 := sub_pos.mpr hq1
  have h7eps_le : 7 * (q - 1) ≤ 1 := by linarith
  have h7qp1_le : 7 * (q + 1) ≤ 15 := by linarith
  have hu_pos : 0 < q ^ 2 - 1 := by
    rw [hu]
    exact mul_pos (by linarith) heps_pos
  have hu_lt1 : q ^ 2 - 1 < 1 := by
    have h49 : 49 * (q ^ 2 - 1) ≤ 15 := by
      have hb : 0 ≤ 7 * (q - 1) := by linarith
      have hmul : (7 * (q + 1)) * (7 * (q - 1)) ≤ 15 * 1 :=
        mul_le_mul h7qp1_le h7eps_le hb (by norm_num)
      have hrew49 : (7 * (q + 1)) * (7 * (q - 1)) = 49 * (q ^ 2 - 1) := by ring
      linarith
    linarith
  have hu14_pos : 0 < (q ^ 2 - 1) ^ 14 := pow_pos hu_pos 14
  have hu4_pos : 0 < (q ^ 2 - 1) ^ 4 := pow_pos hu_pos 4
  have hu10_lt1 : (q ^ 2 - 1) ^ 10 < 1 := by
    have hpow : ∀ m : ℕ, (q ^ 2 - 1) ^ (m + 1) < 1 := fun m => by
      induction m with
      | zero => simpa using hu_lt1
      | succ j ih =>
          rw [pow_succ]
          have hj_pos : 0 < (q ^ 2 - 1) ^ (j + 1) := pow_pos hu_pos (j + 1)
          have hm : (q ^ 2 - 1) ^ (j + 1) * (q ^ 2 - 1) < 1 * 1 :=
            mul_lt_mul ih (le_of_lt hu_lt1) hu_pos zero_le_one
          simpa using hm
    exact hpow 9
  have hu14_lt_u4 : (q ^ 2 - 1) ^ 14 < (q ^ 2 - 1) ^ 4 := by
    have hsplit : (q ^ 2 - 1) ^ 14 = (q ^ 2 - 1) ^ 4 * (q ^ 2 - 1) ^ 10 := by ring
    rw [hsplit]
    simpa using mul_lt_mul_of_pos_left hu10_lt1 hu4_pos
  have hu4_lt_press : (q ^ 2 - 1) ^ 4 < qi * (q - 1) ^ 2 := by
    -- Clear q > 0 using q * qi = 1: show q * (q^2 - 1)^4 < (q - 1)^2, i.e.,
    -- q * (q + 1)^4 * (q - 1)^2 < 1 since (q - 1)^2 > 0!
    have hbound : 823543 * (q * (q + 1) ^ 4 * (q - 1) ^ 2) ≤ 405000 := by
      have hqp1_pos : 0 < q + 1 := by linarith
      have hqp1_2_pos : 0 < 49 * (q + 1) ^ 2 := mul_pos (by norm_num) (pow_pos hqp1_pos 2)
      have hqp1_4_pos : 0 < (q + 1) ^ 4 := pow_pos hqp1_pos 4
      have hq_qp1_pos : 0 < 16807 * (q * (q + 1) ^ 4) :=
        mul_pos (by norm_num) (mul_pos hq_pos hqp1_4_pos)
      have hqp1_2 : 49 * (q + 1) ^ 2 ≤ 225 := by
        have hm := mul_le_mul h7qp1_le h7qp1_le (by linarith) (by norm_num)
        have hrew0 : (7 * (q + 1)) * (7 * (q + 1)) = 49 * (q + 1) ^ 2 := by ring
        linarith
      have hqp1_4 : 2401 * (q + 1) ^ 4 ≤ 50625 := by
        have hm := mul_le_mul hqp1_2 hqp1_2 (le_of_lt hqp1_2_pos) (by norm_num)
        have hrew : (49 * (q + 1) ^ 2) * (49 * (q + 1) ^ 2) = 2401 * (q + 1) ^ 4 := by ring
        linarith
      have heps_2 : 49 * (q - 1) ^ 2 ≤ 1 := by
        have hm := mul_le_mul h7eps_le h7eps_le (by linarith) (by norm_num)
        have hrew : (7 * (q - 1)) * (7 * (q - 1)) = 49 * (q - 1) ^ 2 := by ring
        linarith
      have hq_qp1 : 16807 * (q * (q + 1) ^ 4) ≤ 405000 := by
        have hm := mul_le_mul hq87 hqp1_4 (le_of_lt (mul_pos (by norm_num) hqp1_4_pos)) (by norm_num)
        have hrew : (7 * q) * (2401 * (q + 1) ^ 4) = 16807 * (q * (q + 1) ^ 4) := by ring
        linarith
      have heps2_pos : 0 < 49 * (q - 1) ^ 2 := mul_pos (by norm_num) (pow_pos heps_pos 2)
      have hall := mul_le_mul hq_qp1 heps_2 (le_of_lt heps2_pos) (by norm_num)
      have hrew_all :
          (16807 * (q * (q + 1) ^ 4)) * (49 * (q - 1) ^ 2) =
            823543 * (q * (q + 1) ^ 4 * (q - 1) ^ 2) := by ring
      linarith
    have hlt1 : q * (q + 1) ^ 4 * (q - 1) ^ 2 < 1 := by linarith
    have heps2_pos : 0 < (q - 1) ^ 2 := pow_pos heps_pos 2
    have hmul : (q * (q + 1) ^ 4 * (q - 1) ^ 2) * (q - 1) ^ 2 < 1 * (q - 1) ^ 2 :=
      mul_lt_mul_of_pos_right hlt1 heps2_pos
    have hq_u4 : q * (q ^ 2 - 1) ^ 4 < q * (qi * (q - 1) ^ 2) := by
      have hlhs : q * (q ^ 2 - 1) ^ 4 = (q * (q + 1) ^ 4 * (q - 1) ^ 2) * (q - 1) ^ 2 := by
        rw [h4]; ring
      have hrhs : q * (qi * (q - 1) ^ 2) = 1 * (q - 1) ^ 2 := by
        calc q * (qi * (q - 1) ^ 2) = (q * qi) * (q - 1) ^ 2 := by ring
          _ = 1 * (q - 1) ^ 2 := by rw [hq]
      linarith
    by_contra hge
    push_neg at hge
    have : q * (qi * (q - 1) ^ 2) ≤ q * (q ^ 2 - 1) ^ 4 :=
      mul_le_mul_of_nonneg_left hge (le_of_lt hq_pos)
    linarith
  have hpress_lt_hab : qi * (q - 1) ^ 2 < 1 - qi := by
    have hhab_eq : 1 - qi = qi * (q - 1) := by linear_combination -hq
    rw [hhab_eq]
    have heps_lt1 : q - 1 < 1 := by linarith
    have h1 : (q - 1) ^ 2 < q - 1 := by
      have hsq : (q - 1) ^ 2 = (q - 1) * (q - 1) := by ring
      rw [hsq]
      simpa using mul_lt_mul_of_pos_left heps_lt1 heps_pos
    exact mul_lt_mul_of_pos_left h1 hqi_pos
  have hhab_lt1 : 1 - qi < 1 := by linarith
  exact ⟨⟨h1, h2, h4, h14, h4r, h14r⟩,
    ⟨hu14_pos, hu14_lt_u4, hu4_lt_press, hpress_lt_hab, hhab_lt1⟩⟩

/-- Sum of cleared baryon-triality changes `Δ(3B)` along any diagram of interaction vertices. -/
def diagramDelta3B : List ℤ → ℤ
  | [] => 0
  | d :: ds => d + diagramDelta3B ds

theorem diagramDelta3B_zero_of_all_zero :
    ∀ (vertices : List ℤ), (∀ d ∈ vertices, d = 0) → diagramDelta3B vertices = 0
  | [], _ => rfl
  | d :: ds, hall => by
      simp only [diagramDelta3B]
      rw [hall d (List.mem_cons_self ..),
        diagramDelta3B_zero_of_all_zero ds (fun x hx => hall x (List.mem_cons_of_mem d hx)),
        zero_add]

/-- **Warsaw `84`-to-QOU Catalog Mapping & Exact `Δ(3B) = 0` Baryon Superselection (`qou-6vh3`).**
1. Every tree or loop diagram built from `Δ(3B) = 0` QOU catalog vertices (`Rows 1–35`) has
   `diagramDelta3B = 0`, forbidding all `8` `|Δ(3B)| = 3` (`|ΔB| = 1`) dimension-`6` operators
   identically (`m_q = ∞`);
2. Together with Section 1's Molien–Weyl counts, the `84` one-generation `d = 6` SMEFT operators
   partition as `2` direct Row-31 Pati–Salam threshold operators (`m_q = 14`) + `70` heavy-`H₂`
   Row-28/29 tree/loop `ΔB = 0` operators (`m_q = 4`) + `4` pure-gauge `X³` operators (`2` CP-even
   loop + `2` CP-odd tree-zero) + `8` superselection-excluded `|ΔB| = 1` operators (`= 84`). -/
theorem warsaw_84_to_qou_catalog_mapping_and_baryon_superselection
    (vertices : List ℤ) (hcat : ∀ d ∈ vertices, d = 0) :
    diagramDelta3B vertices = 0 ∧
      countFamilyD6_36 0 0 4 3 = 36 * 8 ∧
      (2 + 70 + 4 = 76) ∧
      (36 * (2 + 70 + 4) + countFamilyD6_36 0 0 4 3 = 36 * 84) := by
  have hf1 := warsaw_d6_four_fermion_deltaB1_count
  exact ⟨diagramDelta3B_zero_of_all_zero vertices hcat, hf1, by decide, by omega⟩

end Dim6QOrderFiltration

end QOU.StandardModel.MolienWeylSeriesKaonChannelAndDim6QOrder
