import Mathlib.Data.Set.Card
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith

/-!
# Graver basis, circuits, universal Gröbner basis and Gröbner fan of the cluster matrix `A₀`

Proves `prop:nuclear-chamber-graver-enumeration` (bean `qou-tduc`) for the $1s$-shell cluster matrix
`A₀ = [[1,0,1,1,2,2],[0,1,1,2,1,2]]` (columns `p, n, d, t, h, α`).  Everything is exact integer
arithmetic; no floating point and no measured value enters.

* **Graver basis** (`graver_enumeration`): the conformally minimal nonzero vectors of
  `ker_ℤ A₀` are exactly `±gU k` for $28$ listed vectors.  Completeness (`graver_complete`) is a
  finite case split on the six coordinates, each leaf closed by `omega`; minimality of the listed
  vectors follows from completeness and the decided antichain property.
* **Circuits** (`isCircuit_iff`, `circuit_ncard`): $34$ signed ($17$ unsigned) Graver elements have
  inclusion-minimal support.
* **Graver test set** (`nonOpt_iff`): for every integer cost `c`, a monomial `x^u` lies in
  `in_c(I_{A₀})` (its fiber holds a cheaper monomial) iff a signed Graver element of positive cost
  has positive part below `u`.
* **Reduced Gröbner bases** are described in fiber form (Sturmfels–Thomas): for a generic cost
  (unique fiber minima), `x^u − x^{u'}` with `x^u` a minimal generator of `in_c` and `x^{u'}` the
  minimum of its fiber.  They consist of Graver elements (`inRGB_isGraver`).
* **Universal Gröbner basis** (`ugb_iff`, `ugb_ncard`): the Graver basis minus
  `±(x_α − x_p x_n x_d)`, i.e. $54$ signed ($27$ unsigned) binomials.
* **Gröbner fan** (`groebner_fan_chambers`): the reduced Gröbner bases of costs off the $28$ Graver
  hyperplanes take exactly $73$ values (`fan_cover` is a finite sign split; `nonOpt_iff_of_cone`
  shows that a cost positive on a reduced Gröbner basis has the same initial ideal).

The bundled statement is `nuclear_chamber_graver_enumeration_statement`.

-- Ref: [graver1975] Jack E. Graver, Math. Programming 9 (1975) 207–226.
-- Ref: [sturmfels-thomas1997] Bernd Sturmfels and Rekha R. Thomas, Math. Programming 77 (1997) 357–387.
-- Ref: [conti-traverso1991] Pasqualina Conti and Carlo Traverso, LNCS 539 (1991) 130–139.
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nuclear-chamber-graver-enumeration.md
-/

namespace QOU.MathlibInfra.NuclearChamberGraver

/-- `A₀ v = 0` for the cluster matrix `A₀` (columns `p, n, d, t, h, α` = `(1,0), (0,1), (1,1),
(1,2), (2,1), (2,2)`). -/
def InKer (v : Fin 6 → ℤ) : Prop :=
  v 0 + v 2 + v 3 + 2 * v 4 + 2 * v 5 = 0 ∧ v 1 + v 2 + 2 * v 3 + v 4 + 2 * v 5 = 0

instance (v : Fin 6 → ℤ) : Decidable (InKer v) := inferInstanceAs (Decidable (_ ∧ _))

/-- The conformal order `w ⊑ v`: in every coordinate `w` has the sign of `v` and no larger absolute
value. -/
def ConfLE (w v : Fin 6 → ℤ) : Prop := ∀ i, (0 < w i → w i ≤ v i) ∧ (w i < 0 → v i ≤ w i)

instance (w v : Fin 6 → ℤ) : Decidable (ConfLE w v) :=
  inferInstanceAs (Decidable (∀ _ : Fin 6, _))

/-- A Graver element of `A₀`: a nonzero kernel vector that is conformally minimal. -/
def IsGraver (v : Fin 6 → ℤ) : Prop :=
  InKer v ∧ v ≠ 0 ∧ ∀ w, InKer w → w ≠ 0 → ConfLE w v → w = v

theorem confLE_of {w v : Fin 6 → ℤ}
    (h0 : (0 < w 0 → w 0 ≤ v 0) ∧ (w 0 < 0 → v 0 ≤ w 0))
    (h1 : (0 < w 1 → w 1 ≤ v 1) ∧ (w 1 < 0 → v 1 ≤ w 1))
    (h2 : (0 < w 2 → w 2 ≤ v 2) ∧ (w 2 < 0 → v 2 ≤ w 2))
    (h3 : (0 < w 3 → w 3 ≤ v 3) ∧ (w 3 < 0 → v 3 ≤ w 3))
    (h4 : (0 < w 4 → w 4 ≤ v 4) ∧ (w 4 < 0 → v 4 ≤ w 4))
    (h5 : (0 < w 5 → w 5 ≤ v 5) ∧ (w 5 < 0 → v 5 ≤ w 5)) : ConfLE w v := by
  intro i; fin_cases i
  exacts [h0, h1, h2, h3, h4, h5]

theorem eq_zero_of {v : Fin 6 → ℤ} (h0 : v 0 = 0) (h1 : v 1 = 0) (h2 : v 2 = 0) (h3 : v 3 = 0)
    (h4 : v 4 = 0) (h5 : v 5 = 0) : v = 0 := by
  funext i; fin_cases i
  exacts [h0, h1, h2, h3, h4, h5]

/-- The $56$ signed primitive vectors of $\ker_{\mathbb Z} A_0$: rows $0$–$27$ are one sign of each
unsigned Graver element, rows $28$–$55$ their negatives (row $k+28$ is $-$row $k$).  Coordinates are
$(u_p, u_n, u_d, u_t, u_h, u_\alpha)$. -/
def graverRows : List (List ℤ) :=
  [[0, 0, 0, 2, 2, -3],
   [0, 0, 1, -1, -1, 1],
   [0, 0, 1, 1, 1, -2],
   [0, 0, 2, 0, 0, -1],
   [0, 0, 3, -1, -1, 0],
   [0, 1, -2, 0, 1, 0],
   [0, 1, -1, -1, 0, 1],
   [0, 1, 0, -2, -1, 2],
   [0, 1, 0, 0, 1, -1],
   [0, 1, 1, -1, 0, 0],
   [0, 2, -1, -1, 1, 0],
   [0, 2, 0, -2, 0, 1],
   [0, 3, 0, -2, 1, 0],
   [1, -1, 0, 1, -1, 0],
   [1, 0, -2, 1, 0, 0],
   [1, 0, -1, 0, -1, 1],
   [1, 0, 0, -1, -2, 2],
   [1, 0, 0, 1, 0, -1],
   [1, 0, 1, 0, -1, 0],
   [1, 1, -1, 0, 0, 0],
   [1, 1, 0, -1, -1, 1],
   [1, 1, 1, 0, 0, -1],
   [1, 2, 0, -1, 0, 0],
   [2, 0, -1, 1, -1, 0],
   [2, 0, 0, 0, -2, 1],
   [2, 1, 0, 0, -1, 0],
   [2, 2, 0, 0, 0, -1],
   [3, 0, 0, 1, -2, 0],
   [0, 0, 0, -2, -2, 3],
   [0, 0, -1, 1, 1, -1],
   [0, 0, -1, -1, -1, 2],
   [0, 0, -2, 0, 0, 1],
   [0, 0, -3, 1, 1, 0],
   [0, -1, 2, 0, -1, 0],
   [0, -1, 1, 1, 0, -1],
   [0, -1, 0, 2, 1, -2],
   [0, -1, 0, 0, -1, 1],
   [0, -1, -1, 1, 0, 0],
   [0, -2, 1, 1, -1, 0],
   [0, -2, 0, 2, 0, -1],
   [0, -3, 0, 2, -1, 0],
   [-1, 1, 0, -1, 1, 0],
   [-1, 0, 2, -1, 0, 0],
   [-1, 0, 1, 0, 1, -1],
   [-1, 0, 0, 1, 2, -2],
   [-1, 0, 0, -1, 0, 1],
   [-1, 0, -1, 0, 1, 0],
   [-1, -1, 1, 0, 0, 0],
   [-1, -1, 0, 1, 1, -1],
   [-1, -1, -1, 0, 0, 1],
   [-1, -2, 0, 1, 0, 0],
   [-2, 0, 1, -1, 1, 0],
   [-2, 0, 0, 0, 2, -1],
   [-2, -1, 0, 0, 1, 0],
   [-2, -2, 0, 0, 0, 1],
   [-3, 0, 0, -1, 2, 0]]

/-- The $k$-th signed Graver vector. -/
def gS (k : Fin 56) (i : Fin 6) : ℤ := (graverRows.getD k.val []).getD i.val 0

private theorem dom_0 (u : Fin 6 → ℤ) (h3 : 2 ≤ u 3) (h4 : 2 ≤ u 4) (h5 : u 5 ≤ -3) :
    ConfLE (gS 0) u := by
  have e0 : gS 0 0 = 0 := rfl
  have e1 : gS 0 1 = 0 := rfl
  have e2 : gS 0 2 = 0 := rfl
  have e3 : gS 0 3 = 2 := rfl
  have e4 : gS 0 4 = 2 := rfl
  have e5 : gS 0 5 = -3 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_1 (u : Fin 6 → ℤ) (h2 : 1 ≤ u 2) (h3 : u 3 ≤ -1) (h4 : u 4 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 1) u := by
  have e0 : gS 1 0 = 0 := rfl
  have e1 : gS 1 1 = 0 := rfl
  have e2 : gS 1 2 = 1 := rfl
  have e3 : gS 1 3 = -1 := rfl
  have e4 : gS 1 4 = -1 := rfl
  have e5 : gS 1 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_2 (u : Fin 6 → ℤ) (h2 : 1 ≤ u 2) (h3 : 1 ≤ u 3) (h4 : 1 ≤ u 4) (h5 : u 5 ≤ -2) :
    ConfLE (gS 2) u := by
  have e0 : gS 2 0 = 0 := rfl
  have e1 : gS 2 1 = 0 := rfl
  have e2 : gS 2 2 = 1 := rfl
  have e3 : gS 2 3 = 1 := rfl
  have e4 : gS 2 4 = 1 := rfl
  have e5 : gS 2 5 = -2 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_3 (u : Fin 6 → ℤ) (h2 : 2 ≤ u 2) (h5 : u 5 ≤ -1) :
    ConfLE (gS 3) u := by
  have e0 : gS 3 0 = 0 := rfl
  have e1 : gS 3 1 = 0 := rfl
  have e2 : gS 3 2 = 2 := rfl
  have e3 : gS 3 3 = 0 := rfl
  have e4 : gS 3 4 = 0 := rfl
  have e5 : gS 3 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_4 (u : Fin 6 → ℤ) (h2 : 3 ≤ u 2) (h3 : u 3 ≤ -1) (h4 : u 4 ≤ -1) :
    ConfLE (gS 4) u := by
  have e0 : gS 4 0 = 0 := rfl
  have e1 : gS 4 1 = 0 := rfl
  have e2 : gS 4 2 = 3 := rfl
  have e3 : gS 4 3 = -1 := rfl
  have e4 : gS 4 4 = -1 := rfl
  have e5 : gS 4 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_5 (u : Fin 6 → ℤ) (h1 : 1 ≤ u 1) (h2 : u 2 ≤ -2) (h4 : 1 ≤ u 4) :
    ConfLE (gS 5) u := by
  have e0 : gS 5 0 = 0 := rfl
  have e1 : gS 5 1 = 1 := rfl
  have e2 : gS 5 2 = -2 := rfl
  have e3 : gS 5 3 = 0 := rfl
  have e4 : gS 5 4 = 1 := rfl
  have e5 : gS 5 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_6 (u : Fin 6 → ℤ) (h1 : 1 ≤ u 1) (h2 : u 2 ≤ -1) (h3 : u 3 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 6) u := by
  have e0 : gS 6 0 = 0 := rfl
  have e1 : gS 6 1 = 1 := rfl
  have e2 : gS 6 2 = -1 := rfl
  have e3 : gS 6 3 = -1 := rfl
  have e4 : gS 6 4 = 0 := rfl
  have e5 : gS 6 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_7 (u : Fin 6 → ℤ) (h1 : 1 ≤ u 1) (h3 : u 3 ≤ -2) (h4 : u 4 ≤ -1) (h5 : 2 ≤ u 5) :
    ConfLE (gS 7) u := by
  have e0 : gS 7 0 = 0 := rfl
  have e1 : gS 7 1 = 1 := rfl
  have e2 : gS 7 2 = 0 := rfl
  have e3 : gS 7 3 = -2 := rfl
  have e4 : gS 7 4 = -1 := rfl
  have e5 : gS 7 5 = 2 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_8 (u : Fin 6 → ℤ) (h1 : 1 ≤ u 1) (h4 : 1 ≤ u 4) (h5 : u 5 ≤ -1) :
    ConfLE (gS 8) u := by
  have e0 : gS 8 0 = 0 := rfl
  have e1 : gS 8 1 = 1 := rfl
  have e2 : gS 8 2 = 0 := rfl
  have e3 : gS 8 3 = 0 := rfl
  have e4 : gS 8 4 = 1 := rfl
  have e5 : gS 8 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_9 (u : Fin 6 → ℤ) (h1 : 1 ≤ u 1) (h2 : 1 ≤ u 2) (h3 : u 3 ≤ -1) :
    ConfLE (gS 9) u := by
  have e0 : gS 9 0 = 0 := rfl
  have e1 : gS 9 1 = 1 := rfl
  have e2 : gS 9 2 = 1 := rfl
  have e3 : gS 9 3 = -1 := rfl
  have e4 : gS 9 4 = 0 := rfl
  have e5 : gS 9 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_10 (u : Fin 6 → ℤ) (h1 : 2 ≤ u 1) (h2 : u 2 ≤ -1) (h3 : u 3 ≤ -1) (h4 : 1 ≤ u 4) :
    ConfLE (gS 10) u := by
  have e0 : gS 10 0 = 0 := rfl
  have e1 : gS 10 1 = 2 := rfl
  have e2 : gS 10 2 = -1 := rfl
  have e3 : gS 10 3 = -1 := rfl
  have e4 : gS 10 4 = 1 := rfl
  have e5 : gS 10 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_11 (u : Fin 6 → ℤ) (h1 : 2 ≤ u 1) (h3 : u 3 ≤ -2) (h5 : 1 ≤ u 5) :
    ConfLE (gS 11) u := by
  have e0 : gS 11 0 = 0 := rfl
  have e1 : gS 11 1 = 2 := rfl
  have e2 : gS 11 2 = 0 := rfl
  have e3 : gS 11 3 = -2 := rfl
  have e4 : gS 11 4 = 0 := rfl
  have e5 : gS 11 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_12 (u : Fin 6 → ℤ) (h1 : 3 ≤ u 1) (h3 : u 3 ≤ -2) (h4 : 1 ≤ u 4) :
    ConfLE (gS 12) u := by
  have e0 : gS 12 0 = 0 := rfl
  have e1 : gS 12 1 = 3 := rfl
  have e2 : gS 12 2 = 0 := rfl
  have e3 : gS 12 3 = -2 := rfl
  have e4 : gS 12 4 = 1 := rfl
  have e5 : gS 12 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_13 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h1 : u 1 ≤ -1) (h3 : 1 ≤ u 3) (h4 : u 4 ≤ -1) :
    ConfLE (gS 13) u := by
  have e0 : gS 13 0 = 1 := rfl
  have e1 : gS 13 1 = -1 := rfl
  have e2 : gS 13 2 = 0 := rfl
  have e3 : gS 13 3 = 1 := rfl
  have e4 : gS 13 4 = -1 := rfl
  have e5 : gS 13 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_14 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h2 : u 2 ≤ -2) (h3 : 1 ≤ u 3) :
    ConfLE (gS 14) u := by
  have e0 : gS 14 0 = 1 := rfl
  have e1 : gS 14 1 = 0 := rfl
  have e2 : gS 14 2 = -2 := rfl
  have e3 : gS 14 3 = 1 := rfl
  have e4 : gS 14 4 = 0 := rfl
  have e5 : gS 14 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_15 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h2 : u 2 ≤ -1) (h4 : u 4 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 15) u := by
  have e0 : gS 15 0 = 1 := rfl
  have e1 : gS 15 1 = 0 := rfl
  have e2 : gS 15 2 = -1 := rfl
  have e3 : gS 15 3 = 0 := rfl
  have e4 : gS 15 4 = -1 := rfl
  have e5 : gS 15 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_16 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h3 : u 3 ≤ -1) (h4 : u 4 ≤ -2) (h5 : 2 ≤ u 5) :
    ConfLE (gS 16) u := by
  have e0 : gS 16 0 = 1 := rfl
  have e1 : gS 16 1 = 0 := rfl
  have e2 : gS 16 2 = 0 := rfl
  have e3 : gS 16 3 = -1 := rfl
  have e4 : gS 16 4 = -2 := rfl
  have e5 : gS 16 5 = 2 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_17 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h3 : 1 ≤ u 3) (h5 : u 5 ≤ -1) :
    ConfLE (gS 17) u := by
  have e0 : gS 17 0 = 1 := rfl
  have e1 : gS 17 1 = 0 := rfl
  have e2 : gS 17 2 = 0 := rfl
  have e3 : gS 17 3 = 1 := rfl
  have e4 : gS 17 4 = 0 := rfl
  have e5 : gS 17 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_18 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h2 : 1 ≤ u 2) (h4 : u 4 ≤ -1) :
    ConfLE (gS 18) u := by
  have e0 : gS 18 0 = 1 := rfl
  have e1 : gS 18 1 = 0 := rfl
  have e2 : gS 18 2 = 1 := rfl
  have e3 : gS 18 3 = 0 := rfl
  have e4 : gS 18 4 = -1 := rfl
  have e5 : gS 18 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_19 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h1 : 1 ≤ u 1) (h2 : u 2 ≤ -1) :
    ConfLE (gS 19) u := by
  have e0 : gS 19 0 = 1 := rfl
  have e1 : gS 19 1 = 1 := rfl
  have e2 : gS 19 2 = -1 := rfl
  have e3 : gS 19 3 = 0 := rfl
  have e4 : gS 19 4 = 0 := rfl
  have e5 : gS 19 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_20 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h1 : 1 ≤ u 1) (h3 : u 3 ≤ -1) (h4 : u 4 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 20) u := by
  have e0 : gS 20 0 = 1 := rfl
  have e1 : gS 20 1 = 1 := rfl
  have e2 : gS 20 2 = 0 := rfl
  have e3 : gS 20 3 = -1 := rfl
  have e4 : gS 20 4 = -1 := rfl
  have e5 : gS 20 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_21 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h1 : 1 ≤ u 1) (h2 : 1 ≤ u 2) (h5 : u 5 ≤ -1) :
    ConfLE (gS 21) u := by
  have e0 : gS 21 0 = 1 := rfl
  have e1 : gS 21 1 = 1 := rfl
  have e2 : gS 21 2 = 1 := rfl
  have e3 : gS 21 3 = 0 := rfl
  have e4 : gS 21 4 = 0 := rfl
  have e5 : gS 21 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_22 (u : Fin 6 → ℤ) (h0 : 1 ≤ u 0) (h1 : 2 ≤ u 1) (h3 : u 3 ≤ -1) :
    ConfLE (gS 22) u := by
  have e0 : gS 22 0 = 1 := rfl
  have e1 : gS 22 1 = 2 := rfl
  have e2 : gS 22 2 = 0 := rfl
  have e3 : gS 22 3 = -1 := rfl
  have e4 : gS 22 4 = 0 := rfl
  have e5 : gS 22 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_23 (u : Fin 6 → ℤ) (h0 : 2 ≤ u 0) (h2 : u 2 ≤ -1) (h3 : 1 ≤ u 3) (h4 : u 4 ≤ -1) :
    ConfLE (gS 23) u := by
  have e0 : gS 23 0 = 2 := rfl
  have e1 : gS 23 1 = 0 := rfl
  have e2 : gS 23 2 = -1 := rfl
  have e3 : gS 23 3 = 1 := rfl
  have e4 : gS 23 4 = -1 := rfl
  have e5 : gS 23 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_24 (u : Fin 6 → ℤ) (h0 : 2 ≤ u 0) (h4 : u 4 ≤ -2) (h5 : 1 ≤ u 5) :
    ConfLE (gS 24) u := by
  have e0 : gS 24 0 = 2 := rfl
  have e1 : gS 24 1 = 0 := rfl
  have e2 : gS 24 2 = 0 := rfl
  have e3 : gS 24 3 = 0 := rfl
  have e4 : gS 24 4 = -2 := rfl
  have e5 : gS 24 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_25 (u : Fin 6 → ℤ) (h0 : 2 ≤ u 0) (h1 : 1 ≤ u 1) (h4 : u 4 ≤ -1) :
    ConfLE (gS 25) u := by
  have e0 : gS 25 0 = 2 := rfl
  have e1 : gS 25 1 = 1 := rfl
  have e2 : gS 25 2 = 0 := rfl
  have e3 : gS 25 3 = 0 := rfl
  have e4 : gS 25 4 = -1 := rfl
  have e5 : gS 25 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_26 (u : Fin 6 → ℤ) (h0 : 2 ≤ u 0) (h1 : 2 ≤ u 1) (h5 : u 5 ≤ -1) :
    ConfLE (gS 26) u := by
  have e0 : gS 26 0 = 2 := rfl
  have e1 : gS 26 1 = 2 := rfl
  have e2 : gS 26 2 = 0 := rfl
  have e3 : gS 26 3 = 0 := rfl
  have e4 : gS 26 4 = 0 := rfl
  have e5 : gS 26 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_27 (u : Fin 6 → ℤ) (h0 : 3 ≤ u 0) (h3 : 1 ≤ u 3) (h4 : u 4 ≤ -2) :
    ConfLE (gS 27) u := by
  have e0 : gS 27 0 = 3 := rfl
  have e1 : gS 27 1 = 0 := rfl
  have e2 : gS 27 2 = 0 := rfl
  have e3 : gS 27 3 = 1 := rfl
  have e4 : gS 27 4 = -2 := rfl
  have e5 : gS 27 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_28 (u : Fin 6 → ℤ) (h3 : u 3 ≤ -2) (h4 : u 4 ≤ -2) (h5 : 3 ≤ u 5) :
    ConfLE (gS 28) u := by
  have e0 : gS 28 0 = 0 := rfl
  have e1 : gS 28 1 = 0 := rfl
  have e2 : gS 28 2 = 0 := rfl
  have e3 : gS 28 3 = -2 := rfl
  have e4 : gS 28 4 = -2 := rfl
  have e5 : gS 28 5 = 3 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_29 (u : Fin 6 → ℤ) (h2 : u 2 ≤ -1) (h3 : 1 ≤ u 3) (h4 : 1 ≤ u 4) (h5 : u 5 ≤ -1) :
    ConfLE (gS 29) u := by
  have e0 : gS 29 0 = 0 := rfl
  have e1 : gS 29 1 = 0 := rfl
  have e2 : gS 29 2 = -1 := rfl
  have e3 : gS 29 3 = 1 := rfl
  have e4 : gS 29 4 = 1 := rfl
  have e5 : gS 29 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_30 (u : Fin 6 → ℤ) (h2 : u 2 ≤ -1) (h3 : u 3 ≤ -1) (h4 : u 4 ≤ -1) (h5 : 2 ≤ u 5) :
    ConfLE (gS 30) u := by
  have e0 : gS 30 0 = 0 := rfl
  have e1 : gS 30 1 = 0 := rfl
  have e2 : gS 30 2 = -1 := rfl
  have e3 : gS 30 3 = -1 := rfl
  have e4 : gS 30 4 = -1 := rfl
  have e5 : gS 30 5 = 2 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_31 (u : Fin 6 → ℤ) (h2 : u 2 ≤ -2) (h5 : 1 ≤ u 5) :
    ConfLE (gS 31) u := by
  have e0 : gS 31 0 = 0 := rfl
  have e1 : gS 31 1 = 0 := rfl
  have e2 : gS 31 2 = -2 := rfl
  have e3 : gS 31 3 = 0 := rfl
  have e4 : gS 31 4 = 0 := rfl
  have e5 : gS 31 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_32 (u : Fin 6 → ℤ) (h2 : u 2 ≤ -3) (h3 : 1 ≤ u 3) (h4 : 1 ≤ u 4) :
    ConfLE (gS 32) u := by
  have e0 : gS 32 0 = 0 := rfl
  have e1 : gS 32 1 = 0 := rfl
  have e2 : gS 32 2 = -3 := rfl
  have e3 : gS 32 3 = 1 := rfl
  have e4 : gS 32 4 = 1 := rfl
  have e5 : gS 32 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_33 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -1) (h2 : 2 ≤ u 2) (h4 : u 4 ≤ -1) :
    ConfLE (gS 33) u := by
  have e0 : gS 33 0 = 0 := rfl
  have e1 : gS 33 1 = -1 := rfl
  have e2 : gS 33 2 = 2 := rfl
  have e3 : gS 33 3 = 0 := rfl
  have e4 : gS 33 4 = -1 := rfl
  have e5 : gS 33 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_34 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -1) (h2 : 1 ≤ u 2) (h3 : 1 ≤ u 3) (h5 : u 5 ≤ -1) :
    ConfLE (gS 34) u := by
  have e0 : gS 34 0 = 0 := rfl
  have e1 : gS 34 1 = -1 := rfl
  have e2 : gS 34 2 = 1 := rfl
  have e3 : gS 34 3 = 1 := rfl
  have e4 : gS 34 4 = 0 := rfl
  have e5 : gS 34 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_35 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -1) (h3 : 2 ≤ u 3) (h4 : 1 ≤ u 4) (h5 : u 5 ≤ -2) :
    ConfLE (gS 35) u := by
  have e0 : gS 35 0 = 0 := rfl
  have e1 : gS 35 1 = -1 := rfl
  have e2 : gS 35 2 = 0 := rfl
  have e3 : gS 35 3 = 2 := rfl
  have e4 : gS 35 4 = 1 := rfl
  have e5 : gS 35 5 = -2 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_36 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -1) (h4 : u 4 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 36) u := by
  have e0 : gS 36 0 = 0 := rfl
  have e1 : gS 36 1 = -1 := rfl
  have e2 : gS 36 2 = 0 := rfl
  have e3 : gS 36 3 = 0 := rfl
  have e4 : gS 36 4 = -1 := rfl
  have e5 : gS 36 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_37 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -1) (h2 : u 2 ≤ -1) (h3 : 1 ≤ u 3) :
    ConfLE (gS 37) u := by
  have e0 : gS 37 0 = 0 := rfl
  have e1 : gS 37 1 = -1 := rfl
  have e2 : gS 37 2 = -1 := rfl
  have e3 : gS 37 3 = 1 := rfl
  have e4 : gS 37 4 = 0 := rfl
  have e5 : gS 37 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_38 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -2) (h2 : 1 ≤ u 2) (h3 : 1 ≤ u 3) (h4 : u 4 ≤ -1) :
    ConfLE (gS 38) u := by
  have e0 : gS 38 0 = 0 := rfl
  have e1 : gS 38 1 = -2 := rfl
  have e2 : gS 38 2 = 1 := rfl
  have e3 : gS 38 3 = 1 := rfl
  have e4 : gS 38 4 = -1 := rfl
  have e5 : gS 38 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_39 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -2) (h3 : 2 ≤ u 3) (h5 : u 5 ≤ -1) :
    ConfLE (gS 39) u := by
  have e0 : gS 39 0 = 0 := rfl
  have e1 : gS 39 1 = -2 := rfl
  have e2 : gS 39 2 = 0 := rfl
  have e3 : gS 39 3 = 2 := rfl
  have e4 : gS 39 4 = 0 := rfl
  have e5 : gS 39 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_40 (u : Fin 6 → ℤ) (h1 : u 1 ≤ -3) (h3 : 2 ≤ u 3) (h4 : u 4 ≤ -1) :
    ConfLE (gS 40) u := by
  have e0 : gS 40 0 = 0 := rfl
  have e1 : gS 40 1 = -3 := rfl
  have e2 : gS 40 2 = 0 := rfl
  have e3 : gS 40 3 = 2 := rfl
  have e4 : gS 40 4 = -1 := rfl
  have e5 : gS 40 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_41 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h1 : 1 ≤ u 1) (h3 : u 3 ≤ -1) (h4 : 1 ≤ u 4) :
    ConfLE (gS 41) u := by
  have e0 : gS 41 0 = -1 := rfl
  have e1 : gS 41 1 = 1 := rfl
  have e2 : gS 41 2 = 0 := rfl
  have e3 : gS 41 3 = -1 := rfl
  have e4 : gS 41 4 = 1 := rfl
  have e5 : gS 41 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_42 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h2 : 2 ≤ u 2) (h3 : u 3 ≤ -1) :
    ConfLE (gS 42) u := by
  have e0 : gS 42 0 = -1 := rfl
  have e1 : gS 42 1 = 0 := rfl
  have e2 : gS 42 2 = 2 := rfl
  have e3 : gS 42 3 = -1 := rfl
  have e4 : gS 42 4 = 0 := rfl
  have e5 : gS 42 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_43 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h2 : 1 ≤ u 2) (h4 : 1 ≤ u 4) (h5 : u 5 ≤ -1) :
    ConfLE (gS 43) u := by
  have e0 : gS 43 0 = -1 := rfl
  have e1 : gS 43 1 = 0 := rfl
  have e2 : gS 43 2 = 1 := rfl
  have e3 : gS 43 3 = 0 := rfl
  have e4 : gS 43 4 = 1 := rfl
  have e5 : gS 43 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_44 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h3 : 1 ≤ u 3) (h4 : 2 ≤ u 4) (h5 : u 5 ≤ -2) :
    ConfLE (gS 44) u := by
  have e0 : gS 44 0 = -1 := rfl
  have e1 : gS 44 1 = 0 := rfl
  have e2 : gS 44 2 = 0 := rfl
  have e3 : gS 44 3 = 1 := rfl
  have e4 : gS 44 4 = 2 := rfl
  have e5 : gS 44 5 = -2 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_45 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h3 : u 3 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 45) u := by
  have e0 : gS 45 0 = -1 := rfl
  have e1 : gS 45 1 = 0 := rfl
  have e2 : gS 45 2 = 0 := rfl
  have e3 : gS 45 3 = -1 := rfl
  have e4 : gS 45 4 = 0 := rfl
  have e5 : gS 45 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_46 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h2 : u 2 ≤ -1) (h4 : 1 ≤ u 4) :
    ConfLE (gS 46) u := by
  have e0 : gS 46 0 = -1 := rfl
  have e1 : gS 46 1 = 0 := rfl
  have e2 : gS 46 2 = -1 := rfl
  have e3 : gS 46 3 = 0 := rfl
  have e4 : gS 46 4 = 1 := rfl
  have e5 : gS 46 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_47 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h1 : u 1 ≤ -1) (h2 : 1 ≤ u 2) :
    ConfLE (gS 47) u := by
  have e0 : gS 47 0 = -1 := rfl
  have e1 : gS 47 1 = -1 := rfl
  have e2 : gS 47 2 = 1 := rfl
  have e3 : gS 47 3 = 0 := rfl
  have e4 : gS 47 4 = 0 := rfl
  have e5 : gS 47 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_48 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h1 : u 1 ≤ -1) (h3 : 1 ≤ u 3) (h4 : 1 ≤ u 4) (h5 : u 5 ≤ -1) :
    ConfLE (gS 48) u := by
  have e0 : gS 48 0 = -1 := rfl
  have e1 : gS 48 1 = -1 := rfl
  have e2 : gS 48 2 = 0 := rfl
  have e3 : gS 48 3 = 1 := rfl
  have e4 : gS 48 4 = 1 := rfl
  have e5 : gS 48 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_49 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h1 : u 1 ≤ -1) (h2 : u 2 ≤ -1) (h5 : 1 ≤ u 5) :
    ConfLE (gS 49) u := by
  have e0 : gS 49 0 = -1 := rfl
  have e1 : gS 49 1 = -1 := rfl
  have e2 : gS 49 2 = -1 := rfl
  have e3 : gS 49 3 = 0 := rfl
  have e4 : gS 49 4 = 0 := rfl
  have e5 : gS 49 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_50 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -1) (h1 : u 1 ≤ -2) (h3 : 1 ≤ u 3) :
    ConfLE (gS 50) u := by
  have e0 : gS 50 0 = -1 := rfl
  have e1 : gS 50 1 = -2 := rfl
  have e2 : gS 50 2 = 0 := rfl
  have e3 : gS 50 3 = 1 := rfl
  have e4 : gS 50 4 = 0 := rfl
  have e5 : gS 50 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_51 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -2) (h2 : 1 ≤ u 2) (h3 : u 3 ≤ -1) (h4 : 1 ≤ u 4) :
    ConfLE (gS 51) u := by
  have e0 : gS 51 0 = -2 := rfl
  have e1 : gS 51 1 = 0 := rfl
  have e2 : gS 51 2 = 1 := rfl
  have e3 : gS 51 3 = -1 := rfl
  have e4 : gS 51 4 = 1 := rfl
  have e5 : gS 51 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_52 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -2) (h4 : 2 ≤ u 4) (h5 : u 5 ≤ -1) :
    ConfLE (gS 52) u := by
  have e0 : gS 52 0 = -2 := rfl
  have e1 : gS 52 1 = 0 := rfl
  have e2 : gS 52 2 = 0 := rfl
  have e3 : gS 52 3 = 0 := rfl
  have e4 : gS 52 4 = 2 := rfl
  have e5 : gS 52 5 = -1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_53 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -2) (h1 : u 1 ≤ -1) (h4 : 1 ≤ u 4) :
    ConfLE (gS 53) u := by
  have e0 : gS 53 0 = -2 := rfl
  have e1 : gS 53 1 = -1 := rfl
  have e2 : gS 53 2 = 0 := rfl
  have e3 : gS 53 3 = 0 := rfl
  have e4 : gS 53 4 = 1 := rfl
  have e5 : gS 53 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_54 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -2) (h1 : u 1 ≤ -2) (h5 : 1 ≤ u 5) :
    ConfLE (gS 54) u := by
  have e0 : gS 54 0 = -2 := rfl
  have e1 : gS 54 1 = -2 := rfl
  have e2 : gS 54 2 = 0 := rfl
  have e3 : gS 54 3 = 0 := rfl
  have e4 : gS 54 4 = 0 := rfl
  have e5 : gS 54 5 = 1 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

private theorem dom_55 (u : Fin 6 → ℤ) (h0 : u 0 ≤ -3) (h3 : u 3 ≤ -1) (h4 : 2 ≤ u 4) :
    ConfLE (gS 55) u := by
  have e0 : gS 55 0 = -3 := rfl
  have e1 : gS 55 1 = 0 := rfl
  have e2 : gS 55 2 = 0 := rfl
  have e3 : gS 55 3 = -1 := rfl
  have e4 : gS 55 4 = 2 := rfl
  have e5 : gS 55 5 = 0 := rfl
  exact confLE_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

set_option maxHeartbeats 4000000 in
/-- **Completeness.**  Every nonzero vector of $\ker_{\mathbb Z} A_0$ lies conformally above one of the
$56$ listed vectors.  The proof is a finite case split on the coordinates (each one $\le k$ or $> k$ for
thresholds $k \in \{-3,\dots,2\}$); every leaf either exhibits a listed vector below `u` or is
infeasible for the two kernel equations (closed by `omega`). -/
theorem graver_complete (u : Fin 6 → ℤ) (hk : InKer u) (hne : u ≠ 0) : ∃ k, ConfLE (gS k) u := by
  obtain ⟨e1, e2⟩ := hk
  rcases le_or_gt (u 0) (-1) with h | h
  · rcases le_or_gt (u 1) (-1) with h | h
    · rcases le_or_gt (u 2) (0) with h | h
      · rcases le_or_gt (u 2) (-1) with h | h
        · rcases le_or_gt (u 3) (0) with h | h
          · rcases le_or_gt (u 4) (0) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · exfalso; omega
              · exact ⟨49, dom_49 u (by omega) (by omega) (by omega) (by omega)⟩
            · exact ⟨46, dom_46 u (by omega) (by omega) (by omega)⟩
          · exact ⟨37, dom_37 u (by omega) (by omega) (by omega)⟩
        · rcases le_or_gt (u 3) (-1) with h | h
          · rcases le_or_gt (u 5) (0) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 4) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 0) (-2) with h | h
                  · exact ⟨53, dom_53 u (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
            · exact ⟨45, dom_45 u (by omega) (by omega) (by omega)⟩
          · rcases le_or_gt (u 3) (0) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · rcases le_or_gt (u 5) (0) with h | h
                · exfalso; omega
                · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
              · rcases le_or_gt (u 4) (0) with h | h
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (0) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 0) (-2) with h | h
                      · rcases le_or_gt (u 1) (-2) with h | h
                        · exact ⟨54, dom_54 u (by omega) (by omega) (by omega)⟩
                        · exfalso; omega
                      · exfalso; omega
                · rcases le_or_gt (u 0) (-2) with h | h
                  · exact ⟨53, dom_53 u (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
            · rcases le_or_gt (u 1) (-2) with h | h
              · exact ⟨50, dom_50 u (by omega) (by omega) (by omega)⟩
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exact ⟨48, dom_48 u (by omega) (by omega) (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
      · exact ⟨47, dom_47 u (by omega) (by omega) (by omega)⟩
    · rcases le_or_gt (u 1) (0) with h | h
      · rcases le_or_gt (u 2) (-1) with h | h
        · rcases le_or_gt (u 4) (0) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · exfalso; omega
              · exact ⟨45, dom_45 u (by omega) (by omega) (by omega)⟩
            · exfalso; omega
          · exact ⟨46, dom_46 u (by omega) (by omega) (by omega)⟩
        · rcases le_or_gt (u 2) (0) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 0) (-2) with h | h
                    · rcases le_or_gt (u 4) (1) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 0) (-3) with h | h
                        · exact ⟨55, dom_55 u (by omega) (by omega) (by omega)⟩
                        · exfalso; omega
                    · exfalso; omega
              · exact ⟨45, dom_45 u (by omega) (by omega) (by omega)⟩
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 4) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · rcases le_or_gt (u 4) (1) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 0) (-2) with h | h
                      · exact ⟨52, dom_52 u (by omega) (by omega) (by omega)⟩
                      · rcases le_or_gt (u 3) (0) with h | h
                        · exfalso; omega
                        · rcases le_or_gt (u 5) (-2) with h | h
                          · exact ⟨44, dom_44 u (by omega) (by omega) (by omega) (by omega)⟩
                          · exfalso; omega
                  · exfalso; omega
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · rcases le_or_gt (u 2) (1) with h | h
                · rcases le_or_gt (u 4) (-1) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 4) (0) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 0) (-2) with h | h
                      · exact ⟨51, dom_51 u (by omega) (by omega) (by omega) (by omega)⟩
                      · exfalso; omega
                · exact ⟨42, dom_42 u (by omega) (by omega) (by omega)⟩
              · exact ⟨45, dom_45 u (by omega) (by omega) (by omega)⟩
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 4) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨43, dom_43 u (by omega) (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
      · rcases le_or_gt (u 2) (-1) with h | h
        · rcases le_or_gt (u 4) (0) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · exfalso; omega
              · exact ⟨6, dom_6 u (by omega) (by omega) (by omega) (by omega)⟩
            · exfalso; omega
          · exact ⟨46, dom_46 u (by omega) (by omega) (by omega)⟩
        · rcases le_or_gt (u 2) (0) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 4) (0) with h | h
              · rcases le_or_gt (u 5) (0) with h | h
                · exfalso; omega
                · exact ⟨45, dom_45 u (by omega) (by omega) (by omega)⟩
              · exact ⟨41, dom_41 u (by omega) (by omega) (by omega) (by omega)⟩
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 4) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
          · rcases le_or_gt (u 3) (-1) with h | h
            · exact ⟨9, dom_9 u (by omega) (by omega) (by omega)⟩
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 4) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
  · rcases le_or_gt (u 0) (0) with h | h
    · rcases le_or_gt (u 1) (-1) with h | h
      · rcases le_or_gt (u 2) (-1) with h | h
        · rcases le_or_gt (u 3) (0) with h | h
          · rcases le_or_gt (u 4) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · exfalso; omega
              · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
            · exfalso; omega
          · exact ⟨37, dom_37 u (by omega) (by omega) (by omega)⟩
        · rcases le_or_gt (u 2) (0) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · rcases le_or_gt (u 5) (0) with h | h
                · exfalso; omega
                · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
              · exfalso; omega
            · rcases le_or_gt (u 3) (0) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (0) with h | h
                  · exfalso; omega
                  · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
                · exfalso; omega
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (0) with h | h
                  · rcases le_or_gt (u 1) (-2) with h | h
                    · rcases le_or_gt (u 3) (1) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 1) (-3) with h | h
                        · exact ⟨40, dom_40 u (by omega) (by omega) (by omega)⟩
                        · exfalso; omega
                    · exfalso; omega
                  · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
                · rcases le_or_gt (u 5) (-1) with h | h
                  · rcases le_or_gt (u 3) (1) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 1) (-2) with h | h
                      · exact ⟨39, dom_39 u (by omega) (by omega) (by omega)⟩
                      · rcases le_or_gt (u 4) (0) with h | h
                        · exfalso; omega
                        · rcases le_or_gt (u 5) (-2) with h | h
                          · exact ⟨35, dom_35 u (by omega) (by omega) (by omega) (by omega)⟩
                          · exfalso; omega
                  · exfalso; omega
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · rcases le_or_gt (u 5) (0) with h | h
                · rcases le_or_gt (u 2) (1) with h | h
                  · exfalso; omega
                  · exact ⟨33, dom_33 u (by omega) (by omega) (by omega)⟩
                · exact ⟨1, dom_1 u (by omega) (by omega) (by omega) (by omega)⟩
              · exfalso; omega
            · rcases le_or_gt (u 3) (0) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (0) with h | h
                  · rcases le_or_gt (u 2) (1) with h | h
                    · exfalso; omega
                    · exact ⟨33, dom_33 u (by omega) (by omega) (by omega)⟩
                  · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
                · exfalso; omega
              · rcases le_or_gt (u 5) (-1) with h | h
                · exact ⟨34, dom_34 u (by omega) (by omega) (by omega) (by omega)⟩
                · rcases le_or_gt (u 4) (-1) with h | h
                  · rcases le_or_gt (u 1) (-2) with h | h
                    · exact ⟨38, dom_38 u (by omega) (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
                  · exfalso; omega
      · rcases le_or_gt (u 1) (0) with h | h
        · rcases le_or_gt (u 2) (-1) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · rcases le_or_gt (u 5) (1) with h | h
                · exfalso; omega
                · exact ⟨30, dom_30 u (by omega) (by omega) (by omega) (by omega)⟩
              · exfalso; omega
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 3) (0) with h | h
                · rcases le_or_gt (u 4) (0) with h | h
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 5) (0) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 2) (-2) with h | h
                        · exact ⟨31, dom_31 u (by omega) (by omega)⟩
                        · exfalso; omega
                  · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exact ⟨29, dom_29 u (by omega) (by omega) (by omega) (by omega)⟩
                    · rcases le_or_gt (u 2) (-3) with h | h
                      · exact ⟨32, dom_32 u (by omega) (by omega) (by omega)⟩
                      · exfalso; omega
          · rcases le_or_gt (u 2) (0) with h | h
            · rcases le_or_gt (u 3) (-1) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (0) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 5) (1) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 3) (-2) with h | h
                        · rcases le_or_gt (u 4) (-2) with h | h
                          · rcases le_or_gt (u 5) (2) with h | h
                            · exfalso; omega
                            · exact ⟨28, dom_28 u (by omega) (by omega) (by omega)⟩
                          · exfalso; omega
                        · exfalso; omega
                · exfalso; omega
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (0) with h | h
                  · rcases le_or_gt (u 3) (0) with h | h
                    · rcases le_or_gt (u 4) (0) with h | h
                      · rcases le_or_gt (u 5) (-1) with h | h
                        · exfalso; omega
                        · exact absurd (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)) hne
                      · exfalso; omega
                    · rcases le_or_gt (u 4) (0) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 5) (-1) with h | h
                        · rcases le_or_gt (u 5) (-2) with h | h
                          · rcases le_or_gt (u 3) (1) with h | h
                            · exfalso; omega
                            · rcases le_or_gt (u 4) (1) with h | h
                              · exfalso; omega
                              · rcases le_or_gt (u 5) (-3) with h | h
                                · exact ⟨0, dom_0 u (by omega) (by omega) (by omega)⟩
                                · exfalso; omega
                          · exfalso; omega
                        · exfalso; omega
                  · exfalso; omega
            · rcases le_or_gt (u 3) (-1) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (0) with h | h
                  · rcases le_or_gt (u 2) (2) with h | h
                    · exfalso; omega
                    · exact ⟨4, dom_4 u (by omega) (by omega) (by omega)⟩
                  · exact ⟨1, dom_1 u (by omega) (by omega) (by omega) (by omega)⟩
                · exfalso; omega
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · rcases le_or_gt (u 2) (1) with h | h
                    · rcases le_or_gt (u 3) (0) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 4) (0) with h | h
                        · exfalso; omega
                        · rcases le_or_gt (u 5) (-2) with h | h
                          · exact ⟨2, dom_2 u (by omega) (by omega) (by omega) (by omega)⟩
                          · exfalso; omega
                    · exact ⟨3, dom_3 u (by omega) (by omega)⟩
                  · exfalso; omega
        · rcases le_or_gt (u 2) (-1) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 1) (1) with h | h
                    · exfalso; omega
                    · exact ⟨10, dom_10 u (by omega) (by omega) (by omega) (by omega)⟩
              · exact ⟨6, dom_6 u (by omega) (by omega) (by omega) (by omega)⟩
            · rcases le_or_gt (u 4) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 4) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                  · rcases le_or_gt (u 2) (-2) with h | h
                    · exact ⟨5, dom_5 u (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
          · rcases le_or_gt (u 2) (0) with h | h
            · rcases le_or_gt (u 3) (-1) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (0) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 3) (-2) with h | h
                      · rcases le_or_gt (u 5) (1) with h | h
                        · exfalso; omega
                        · exact ⟨7, dom_7 u (by omega) (by omega) (by omega) (by omega)⟩
                      · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 5) (0) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 1) (1) with h | h
                        · exfalso; omega
                        · rcases le_or_gt (u 3) (-2) with h | h
                          · exact ⟨11, dom_11 u (by omega) (by omega) (by omega)⟩
                          · exfalso; omega
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                    · rcases le_or_gt (u 1) (1) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 3) (-2) with h | h
                        · rcases le_or_gt (u 1) (2) with h | h
                          · exfalso; omega
                          · exact ⟨12, dom_12 u (by omega) (by omega) (by omega)⟩
                        · exfalso; omega
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
            · rcases le_or_gt (u 3) (-1) with h | h
              · exact ⟨9, dom_9 u (by omega) (by omega) (by omega)⟩
              · rcases le_or_gt (u 4) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 4) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
    · rcases le_or_gt (u 1) (-1) with h | h
      · rcases le_or_gt (u 2) (-1) with h | h
        · rcases le_or_gt (u 3) (0) with h | h
          · rcases le_or_gt (u 4) (-1) with h | h
            · rcases le_or_gt (u 5) (0) with h | h
              · exfalso; omega
              · exact ⟨15, dom_15 u (by omega) (by omega) (by omega) (by omega)⟩
            · exfalso; omega
          · exact ⟨37, dom_37 u (by omega) (by omega) (by omega)⟩
        · rcases le_or_gt (u 2) (0) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · rcases le_or_gt (u 5) (0) with h | h
                · exfalso; omega
                · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
              · exfalso; omega
            · rcases le_or_gt (u 3) (0) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (0) with h | h
                  · exfalso; omega
                  · exact ⟨36, dom_36 u (by omega) (by omega) (by omega)⟩
                · exfalso; omega
              · rcases le_or_gt (u 4) (-1) with h | h
                · exact ⟨13, dom_13 u (by omega) (by omega) (by omega) (by omega)⟩
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨17, dom_17 u (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
          · rcases le_or_gt (u 4) (-1) with h | h
            · exact ⟨18, dom_18 u (by omega) (by omega) (by omega)⟩
            · rcases le_or_gt (u 3) (-1) with h | h
              · exfalso; omega
              · rcases le_or_gt (u 3) (0) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨17, dom_17 u (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
      · rcases le_or_gt (u 1) (0) with h | h
        · rcases le_or_gt (u 2) (-1) with h | h
          · rcases le_or_gt (u 3) (-1) with h | h
            · rcases le_or_gt (u 4) (-1) with h | h
              · rcases le_or_gt (u 5) (0) with h | h
                · exfalso; omega
                · exact ⟨15, dom_15 u (by omega) (by omega) (by omega) (by omega)⟩
              · exfalso; omega
            · rcases le_or_gt (u 3) (0) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (0) with h | h
                  · exfalso; omega
                  · exact ⟨15, dom_15 u (by omega) (by omega) (by omega) (by omega)⟩
                · exfalso; omega
              · rcases le_or_gt (u 5) (-1) with h | h
                · exact ⟨17, dom_17 u (by omega) (by omega) (by omega)⟩
                · rcases le_or_gt (u 2) (-2) with h | h
                  · exact ⟨14, dom_14 u (by omega) (by omega) (by omega)⟩
                  · rcases le_or_gt (u 4) (-1) with h | h
                    · rcases le_or_gt (u 0) (1) with h | h
                      · exfalso; omega
                      · exact ⟨23, dom_23 u (by omega) (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
          · rcases le_or_gt (u 2) (0) with h | h
            · rcases le_or_gt (u 3) (-1) with h | h
              · rcases le_or_gt (u 4) (-1) with h | h
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (0) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 4) (-2) with h | h
                      · rcases le_or_gt (u 5) (1) with h | h
                        · exfalso; omega
                        · exact ⟨16, dom_16 u (by omega) (by omega) (by omega) (by omega)⟩
                      · exfalso; omega
                · exfalso; omega
              · rcases le_or_gt (u 3) (0) with h | h
                · rcases le_or_gt (u 4) (-1) with h | h
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exfalso; omega
                    · rcases le_or_gt (u 5) (0) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 0) (1) with h | h
                        · exfalso; omega
                        · rcases le_or_gt (u 4) (-2) with h | h
                          · exact ⟨24, dom_24 u (by omega) (by omega) (by omega)⟩
                          · exfalso; omega
                  · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨17, dom_17 u (by omega) (by omega) (by omega)⟩
                  · rcases le_or_gt (u 4) (-1) with h | h
                    · rcases le_or_gt (u 0) (1) with h | h
                      · exfalso; omega
                      · rcases le_or_gt (u 4) (-2) with h | h
                        · rcases le_or_gt (u 0) (2) with h | h
                          · exfalso; omega
                          · exact ⟨27, dom_27 u (by omega) (by omega) (by omega)⟩
                        · exfalso; omega
                    · exfalso; omega
            · rcases le_or_gt (u 4) (-1) with h | h
              · exact ⟨18, dom_18 u (by omega) (by omega) (by omega)⟩
              · rcases le_or_gt (u 3) (-1) with h | h
                · exfalso; omega
                · rcases le_or_gt (u 3) (0) with h | h
                  · exfalso; omega
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · exact ⟨17, dom_17 u (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
        · rcases le_or_gt (u 2) (-1) with h | h
          · exact ⟨19, dom_19 u (by omega) (by omega) (by omega)⟩
          · rcases le_or_gt (u 2) (0) with h | h
            · rcases le_or_gt (u 3) (-1) with h | h
              · rcases le_or_gt (u 1) (1) with h | h
                · rcases le_or_gt (u 4) (-1) with h | h
                  · rcases le_or_gt (u 5) (0) with h | h
                    · exfalso; omega
                    · exact ⟨20, dom_20 u (by omega) (by omega) (by omega) (by omega) (by omega)⟩
                  · exfalso; omega
                · exact ⟨22, dom_22 u (by omega) (by omega) (by omega)⟩
              · rcases le_or_gt (u 3) (0) with h | h
                · rcases le_or_gt (u 4) (-1) with h | h
                  · rcases le_or_gt (u 0) (1) with h | h
                    · exfalso; omega
                    · exact ⟨25, dom_25 u (by omega) (by omega) (by omega)⟩
                  · rcases le_or_gt (u 5) (-1) with h | h
                    · rcases le_or_gt (u 4) (0) with h | h
                      · rcases le_or_gt (u 0) (1) with h | h
                        · exfalso; omega
                        · rcases le_or_gt (u 1) (1) with h | h
                          · exfalso; omega
                          · exact ⟨26, dom_26 u (by omega) (by omega) (by omega)⟩
                      · exact ⟨8, dom_8 u (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨17, dom_17 u (by omega) (by omega) (by omega)⟩
                  · rcases le_or_gt (u 4) (-1) with h | h
                    · rcases le_or_gt (u 0) (1) with h | h
                      · exfalso; omega
                      · exact ⟨25, dom_25 u (by omega) (by omega) (by omega)⟩
                    · exfalso; omega
            · rcases le_or_gt (u 3) (-1) with h | h
              · exact ⟨9, dom_9 u (by omega) (by omega) (by omega)⟩
              · rcases le_or_gt (u 4) (-1) with h | h
                · exact ⟨18, dom_18 u (by omega) (by omega) (by omega)⟩
                · rcases le_or_gt (u 5) (-1) with h | h
                  · exact ⟨21, dom_21 u (by omega) (by omega) (by omega) (by omega)⟩
                  · exfalso; omega

/-! ### Graver basis: the list is exactly the set of Graver elements -/

theorem gS_inKer : ∀ k, InKer (gS k) := by decide

theorem gS_ne_zero : ∀ k, gS k ≠ 0 := by decide

theorem gS_injective : Function.Injective gS := by
  unfold Function.Injective; decide

/-- No listed vector lies conformally below another one. -/
theorem gS_antichain : ∀ k l : Fin 56, ConfLE (gS k) (gS l) → k = l := by decide

/-- Rows `k + 28` are the negatives of rows `k`. -/
theorem gS_neg : ∀ k : Fin 28, gS ⟨k.val + 28, by omega⟩ = -gS ⟨k.val, by omega⟩ := by decide

theorem confLE_trans {u v w : Fin 6 → ℤ} (h1 : ConfLE u v) (h2 : ConfLE v w) : ConfLE u w := by
  intro i
  have a := h1 i
  have b := h2 i
  constructor <;> intro <;> omega

theorem confLE_antisymm {v w : Fin 6 → ℤ} (h1 : ConfLE v w) (h2 : ConfLE w v) : v = w := by
  funext i
  have a := h1 i
  have b := h2 i
  omega

theorem inKer_sub {v w : Fin 6 → ℤ} (hv : InKer v) (hw : InKer w) : InKer (v - w) := by
  obtain ⟨a, b⟩ := hv
  obtain ⟨c, d⟩ := hw
  simp only [InKer, Pi.sub_apply]
  constructor <;> omega

theorem inKer_neg {v : Fin 6 → ℤ} (hv : InKer v) : InKer (-v) := by
  obtain ⟨a, b⟩ := hv
  simp only [InKer, Pi.neg_apply]
  constructor <;> omega

theorem confLE_sub {g v : Fin 6 → ℤ} (h : ConfLE g v) : ConfLE (v - g) v := by
  intro i
  have a := h i
  simp only [Pi.sub_apply]
  constructor <;> intro <;> omega

/-- Every listed vector is a Graver element: anything conformally below it lies above a listed
vector (completeness), which by the antichain property is the vector itself. -/
theorem isGraver_gS (k : Fin 56) : IsGraver (gS k) := by
  refine ⟨gS_inKer k, gS_ne_zero k, fun w hw hw0 hwk => ?_⟩
  obtain ⟨l, hl⟩ := graver_complete w hw hw0
  have hlk : l = k := gS_antichain l k (confLE_trans hl hwk)
  subst hlk
  exact confLE_antisymm hwk hl

/-- **The Graver basis of `A₀`** is exactly the $56$ listed signed vectors. -/
theorem isGraver_iff (v : Fin 6 → ℤ) : IsGraver v ↔ ∃ k, v = gS k := by
  constructor
  · rintro ⟨hk, h0, hmin⟩
    obtain ⟨k, hkle⟩ := graver_complete v hk h0
    exact ⟨k, (hmin _ (gS_inKer k) (gS_ne_zero k) hkle).symm⟩
  · rintro ⟨k, rfl⟩
    exact isGraver_gS k

/-- The unsigned Graver elements: one sign of each. -/
def gU (k : Fin 28) : Fin 6 → ℤ := gS ⟨k.val, by omega⟩

theorem gU_injective : Function.Injective gU := by
  intro k l h
  have := gS_injective h
  exact Fin.ext (by simpa using congrArg Fin.val this)

theorem gU_ne_neg : ∀ k l : Fin 28, gU k ≠ -gU l := by
  intro k l h
  have h2 : gS ⟨k.val, by omega⟩ = gS ⟨l.val + 28, by omega⟩ := by
    rw [gS_neg l]; exact h
  have := congrArg Fin.val (gS_injective h2)
  simp at this
  omega

/-- **Graver enumeration.**  The Graver elements of `A₀` are `±gU k` for the $28$ listed unsigned
vectors, these are pairwise distinct and never negatives of each other, so there are $56$ signed and
$28$ unsigned Graver elements. -/
theorem graver_enumeration :
    (∀ v, IsGraver v ↔ ∃ k : Fin 28, v = gU k ∨ v = -gU k) ∧ Function.Injective gU ∧
      (∀ k l : Fin 28, gU k ≠ -gU l) ∧ {v | IsGraver v}.ncard = 56 ∧
      (Set.range gU).ncard = 28 := by
  refine ⟨fun v => ?_, gU_injective, gU_ne_neg, ?_, ?_⟩
  · rw [isGraver_iff]
    constructor
    · rintro ⟨k, rfl⟩
      by_cases hk : k.val < 28
      · exact ⟨⟨k.val, hk⟩, Or.inl rfl⟩
      · refine ⟨⟨k.val - 28, by omega⟩, Or.inr ?_⟩
        have := gS_neg ⟨k.val - 28, by omega⟩
        simp only [Nat.sub_add_cancel (show 28 ≤ k.val by omega)] at this
        rw [show (⟨k.val, k.isLt⟩ : Fin 56) = k from rfl] at this
        rw [this]; rfl
    · rintro ⟨k, rfl | rfl⟩
      · exact ⟨_, rfl⟩
      · exact ⟨⟨k.val + 28, by omega⟩, (gS_neg k).symm⟩
  · have : {v | IsGraver v} = Set.range gS := by
      ext v; simp only [Set.mem_setOf_eq, Set.mem_range, isGraver_iff, eq_comm]
    rw [this, Set.ncard_range_of_injective gS_injective, Nat.card_eq_fintype_card, Fintype.card_fin]
  · rw [Set.ncard_range_of_injective gU_injective, Nat.card_eq_fintype_card, Fintype.card_fin]

/-! ### Circuits -/

/-- A circuit: a Graver element of inclusion-minimal support among nonzero kernel vectors. -/
def IsCircuit (v : Fin 6 → ℤ) : Prop :=
  IsGraver v ∧ ∀ w, InKer w → w ≠ 0 → (∀ i, v i = 0 → w i = 0) → ∀ i, w i = 0 → v i = 0

theorem allFin6 {P : Fin 6 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) (h4 : P 4)
    (h5 : P 5) : ∀ i, P i := by
  intro i; fin_cases i
  exacts [h0, h1, h2, h3, h4, h5]

private theorem circ_0 : IsCircuit (gS 0) := by
  refine ⟨isGraver_gS 0, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 0 0 = 0 := rfl
  have g1 : gS 0 1 = 0 := rfl
  have g2 : gS 0 2 = 0 := rfl
  have g3 : gS 0 3 = 2 := rfl
  have g4 : gS 0 4 = 2 := rfl
  have g5 : gS 0 5 = -3 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_1 : ¬ IsCircuit (gS 1) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 2 (by decide)) (by decide)

private theorem notCirc_2 : ¬ IsCircuit (gS 2) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 2 (by decide)) (by decide)

private theorem circ_3 : IsCircuit (gS 3) := by
  refine ⟨isGraver_gS 3, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 3 0 = 0 := rfl
  have g1 : gS 3 1 = 0 := rfl
  have g2 : gS 3 2 = 2 := rfl
  have g3 : gS 3 3 = 0 := rfl
  have g4 : gS 3 4 = 0 := rfl
  have g5 : gS 3 5 = -1 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z1 : w 1 = 0 := hsub 1 g1
  have z3 : w 3 = 0 := hsub 3 g3
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_4 : IsCircuit (gS 4) := by
  refine ⟨isGraver_gS 4, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 4 0 = 0 := rfl
  have g1 : gS 4 1 = 0 := rfl
  have g2 : gS 4 2 = 3 := rfl
  have g3 : gS 4 3 = -1 := rfl
  have g4 : gS 4 4 = -1 := rfl
  have g5 : gS 4 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z1 : w 1 = 0 := hsub 1 g1
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_5 : IsCircuit (gS 5) := by
  refine ⟨isGraver_gS 5, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 5 0 = 0 := rfl
  have g1 : gS 5 1 = 1 := rfl
  have g2 : gS 5 2 = -2 := rfl
  have g3 : gS 5 3 = 0 := rfl
  have g4 : gS 5 4 = 1 := rfl
  have g5 : gS 5 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z3 : w 3 = 0 := hsub 3 g3
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_6 : ¬ IsCircuit (gS 6) := fun h =>
  absurd (h.2 (gS 3) (gS_inKer 3) (gS_ne_zero 3) (by decide) 1 (by decide)) (by decide)

private theorem notCirc_7 : ¬ IsCircuit (gS 7) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 1 (by decide)) (by decide)

private theorem circ_8 : IsCircuit (gS 8) := by
  refine ⟨isGraver_gS 8, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 8 0 = 0 := rfl
  have g1 : gS 8 1 = 1 := rfl
  have g2 : gS 8 2 = 0 := rfl
  have g3 : gS 8 3 = 0 := rfl
  have g4 : gS 8 4 = 1 := rfl
  have g5 : gS 8 5 = -1 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_9 : IsCircuit (gS 9) := by
  refine ⟨isGraver_gS 9, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 9 0 = 0 := rfl
  have g1 : gS 9 1 = 1 := rfl
  have g2 : gS 9 2 = 1 := rfl
  have g3 : gS 9 3 = -1 := rfl
  have g4 : gS 9 4 = 0 := rfl
  have g5 : gS 9 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_10 : ¬ IsCircuit (gS 10) := fun h =>
  absurd (h.2 (gS 4) (gS_inKer 4) (gS_ne_zero 4) (by decide) 1 (by decide)) (by decide)

private theorem circ_11 : IsCircuit (gS 11) := by
  refine ⟨isGraver_gS 11, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 11 0 = 0 := rfl
  have g1 : gS 11 1 = 2 := rfl
  have g2 : gS 11 2 = 0 := rfl
  have g3 : gS 11 3 = -2 := rfl
  have g4 : gS 11 4 = 0 := rfl
  have g5 : gS 11 5 = 1 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z2 : w 2 = 0 := hsub 2 g2
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_12 : IsCircuit (gS 12) := by
  refine ⟨isGraver_gS 12, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 12 0 = 0 := rfl
  have g1 : gS 12 1 = 3 := rfl
  have g2 : gS 12 2 = 0 := rfl
  have g3 : gS 12 3 = -2 := rfl
  have g4 : gS 12 4 = 1 := rfl
  have g5 : gS 12 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z2 : w 2 = 0 := hsub 2 g2
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_13 : ¬ IsCircuit (gS 13) := fun h =>
  absurd (h.2 (gS 12) (gS_inKer 12) (gS_ne_zero 12) (by decide) 0 (by decide)) (by decide)

private theorem circ_14 : IsCircuit (gS 14) := by
  refine ⟨isGraver_gS 14, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 14 0 = 1 := rfl
  have g1 : gS 14 1 = 0 := rfl
  have g2 : gS 14 2 = -2 := rfl
  have g3 : gS 14 3 = 1 := rfl
  have g4 : gS 14 4 = 0 := rfl
  have g5 : gS 14 5 = 0 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_15 : ¬ IsCircuit (gS 15) := fun h =>
  absurd (h.2 (gS 3) (gS_inKer 3) (gS_ne_zero 3) (by decide) 0 (by decide)) (by decide)

private theorem notCirc_16 : ¬ IsCircuit (gS 16) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 0 (by decide)) (by decide)

private theorem circ_17 : IsCircuit (gS 17) := by
  refine ⟨isGraver_gS 17, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 17 0 = 1 := rfl
  have g1 : gS 17 1 = 0 := rfl
  have g2 : gS 17 2 = 0 := rfl
  have g3 : gS 17 3 = 1 := rfl
  have g4 : gS 17 4 = 0 := rfl
  have g5 : gS 17 5 = -1 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_18 : IsCircuit (gS 18) := by
  refine ⟨isGraver_gS 18, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 18 0 = 1 := rfl
  have g1 : gS 18 1 = 0 := rfl
  have g2 : gS 18 2 = 1 := rfl
  have g3 : gS 18 3 = 0 := rfl
  have g4 : gS 18 4 = -1 := rfl
  have g5 : gS 18 5 = 0 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z3 : w 3 = 0 := hsub 3 g3
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_19 : IsCircuit (gS 19) := by
  refine ⟨isGraver_gS 19, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 19 0 = 1 := rfl
  have g1 : gS 19 1 = 1 := rfl
  have g2 : gS 19 2 = -1 := rfl
  have g3 : gS 19 3 = 0 := rfl
  have g4 : gS 19 4 = 0 := rfl
  have g5 : gS 19 5 = 0 := rfl
  have z3 : w 3 = 0 := hsub 3 g3
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_20 : ¬ IsCircuit (gS 20) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 0 (by decide)) (by decide)

private theorem notCirc_21 : ¬ IsCircuit (gS 21) := fun h =>
  absurd (h.2 (gS 3) (gS_inKer 3) (gS_ne_zero 3) (by decide) 0 (by decide)) (by decide)

private theorem circ_22 : IsCircuit (gS 22) := by
  refine ⟨isGraver_gS 22, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 22 0 = 1 := rfl
  have g1 : gS 22 1 = 2 := rfl
  have g2 : gS 22 2 = 0 := rfl
  have g3 : gS 22 3 = -1 := rfl
  have g4 : gS 22 4 = 0 := rfl
  have g5 : gS 22 5 = 0 := rfl
  have z2 : w 2 = 0 := hsub 2 g2
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_23 : ¬ IsCircuit (gS 23) := fun h =>
  absurd (h.2 (gS 4) (gS_inKer 4) (gS_ne_zero 4) (by decide) 0 (by decide)) (by decide)

private theorem circ_24 : IsCircuit (gS 24) := by
  refine ⟨isGraver_gS 24, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 24 0 = 2 := rfl
  have g1 : gS 24 1 = 0 := rfl
  have g2 : gS 24 2 = 0 := rfl
  have g3 : gS 24 3 = 0 := rfl
  have g4 : gS 24 4 = -2 := rfl
  have g5 : gS 24 5 = 1 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_25 : IsCircuit (gS 25) := by
  refine ⟨isGraver_gS 25, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 25 0 = 2 := rfl
  have g1 : gS 25 1 = 1 := rfl
  have g2 : gS 25 2 = 0 := rfl
  have g3 : gS 25 3 = 0 := rfl
  have g4 : gS 25 4 = -1 := rfl
  have g5 : gS 25 5 = 0 := rfl
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_26 : IsCircuit (gS 26) := by
  refine ⟨isGraver_gS 26, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 26 0 = 2 := rfl
  have g1 : gS 26 1 = 2 := rfl
  have g2 : gS 26 2 = 0 := rfl
  have g3 : gS 26 3 = 0 := rfl
  have g4 : gS 26 4 = 0 := rfl
  have g5 : gS 26 5 = -1 := rfl
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_27 : IsCircuit (gS 27) := by
  refine ⟨isGraver_gS 27, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 27 0 = 3 := rfl
  have g1 : gS 27 1 = 0 := rfl
  have g2 : gS 27 2 = 0 := rfl
  have g3 : gS 27 3 = 1 := rfl
  have g4 : gS 27 4 = -2 := rfl
  have g5 : gS 27 5 = 0 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_28 : IsCircuit (gS 28) := by
  refine ⟨isGraver_gS 28, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 28 0 = 0 := rfl
  have g1 : gS 28 1 = 0 := rfl
  have g2 : gS 28 2 = 0 := rfl
  have g3 : gS 28 3 = -2 := rfl
  have g4 : gS 28 4 = -2 := rfl
  have g5 : gS 28 5 = 3 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_29 : ¬ IsCircuit (gS 29) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 2 (by decide)) (by decide)

private theorem notCirc_30 : ¬ IsCircuit (gS 30) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 2 (by decide)) (by decide)

private theorem circ_31 : IsCircuit (gS 31) := by
  refine ⟨isGraver_gS 31, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 31 0 = 0 := rfl
  have g1 : gS 31 1 = 0 := rfl
  have g2 : gS 31 2 = -2 := rfl
  have g3 : gS 31 3 = 0 := rfl
  have g4 : gS 31 4 = 0 := rfl
  have g5 : gS 31 5 = 1 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z1 : w 1 = 0 := hsub 1 g1
  have z3 : w 3 = 0 := hsub 3 g3
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_32 : IsCircuit (gS 32) := by
  refine ⟨isGraver_gS 32, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 32 0 = 0 := rfl
  have g1 : gS 32 1 = 0 := rfl
  have g2 : gS 32 2 = -3 := rfl
  have g3 : gS 32 3 = 1 := rfl
  have g4 : gS 32 4 = 1 := rfl
  have g5 : gS 32 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z1 : w 1 = 0 := hsub 1 g1
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_33 : IsCircuit (gS 33) := by
  refine ⟨isGraver_gS 33, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 33 0 = 0 := rfl
  have g1 : gS 33 1 = -1 := rfl
  have g2 : gS 33 2 = 2 := rfl
  have g3 : gS 33 3 = 0 := rfl
  have g4 : gS 33 4 = -1 := rfl
  have g5 : gS 33 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z3 : w 3 = 0 := hsub 3 g3
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_34 : ¬ IsCircuit (gS 34) := fun h =>
  absurd (h.2 (gS 3) (gS_inKer 3) (gS_ne_zero 3) (by decide) 1 (by decide)) (by decide)

private theorem notCirc_35 : ¬ IsCircuit (gS 35) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 1 (by decide)) (by decide)

private theorem circ_36 : IsCircuit (gS 36) := by
  refine ⟨isGraver_gS 36, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 36 0 = 0 := rfl
  have g1 : gS 36 1 = -1 := rfl
  have g2 : gS 36 2 = 0 := rfl
  have g3 : gS 36 3 = 0 := rfl
  have g4 : gS 36 4 = -1 := rfl
  have g5 : gS 36 5 = 1 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_37 : IsCircuit (gS 37) := by
  refine ⟨isGraver_gS 37, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 37 0 = 0 := rfl
  have g1 : gS 37 1 = -1 := rfl
  have g2 : gS 37 2 = -1 := rfl
  have g3 : gS 37 3 = 1 := rfl
  have g4 : gS 37 4 = 0 := rfl
  have g5 : gS 37 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_38 : ¬ IsCircuit (gS 38) := fun h =>
  absurd (h.2 (gS 4) (gS_inKer 4) (gS_ne_zero 4) (by decide) 1 (by decide)) (by decide)

private theorem circ_39 : IsCircuit (gS 39) := by
  refine ⟨isGraver_gS 39, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 39 0 = 0 := rfl
  have g1 : gS 39 1 = -2 := rfl
  have g2 : gS 39 2 = 0 := rfl
  have g3 : gS 39 3 = 2 := rfl
  have g4 : gS 39 4 = 0 := rfl
  have g5 : gS 39 5 = -1 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z2 : w 2 = 0 := hsub 2 g2
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_40 : IsCircuit (gS 40) := by
  refine ⟨isGraver_gS 40, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 40 0 = 0 := rfl
  have g1 : gS 40 1 = -3 := rfl
  have g2 : gS 40 2 = 0 := rfl
  have g3 : gS 40 3 = 2 := rfl
  have g4 : gS 40 4 = -1 := rfl
  have g5 : gS 40 5 = 0 := rfl
  have z0 : w 0 = 0 := hsub 0 g0
  have z2 : w 2 = 0 := hsub 2 g2
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_41 : ¬ IsCircuit (gS 41) := fun h =>
  absurd (h.2 (gS 12) (gS_inKer 12) (gS_ne_zero 12) (by decide) 0 (by decide)) (by decide)

private theorem circ_42 : IsCircuit (gS 42) := by
  refine ⟨isGraver_gS 42, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 42 0 = -1 := rfl
  have g1 : gS 42 1 = 0 := rfl
  have g2 : gS 42 2 = 2 := rfl
  have g3 : gS 42 3 = -1 := rfl
  have g4 : gS 42 4 = 0 := rfl
  have g5 : gS 42 5 = 0 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_43 : ¬ IsCircuit (gS 43) := fun h =>
  absurd (h.2 (gS 3) (gS_inKer 3) (gS_ne_zero 3) (by decide) 0 (by decide)) (by decide)

private theorem notCirc_44 : ¬ IsCircuit (gS 44) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 0 (by decide)) (by decide)

private theorem circ_45 : IsCircuit (gS 45) := by
  refine ⟨isGraver_gS 45, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 45 0 = -1 := rfl
  have g1 : gS 45 1 = 0 := rfl
  have g2 : gS 45 2 = 0 := rfl
  have g3 : gS 45 3 = -1 := rfl
  have g4 : gS 45 4 = 0 := rfl
  have g5 : gS 45 5 = 1 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_46 : IsCircuit (gS 46) := by
  refine ⟨isGraver_gS 46, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 46 0 = -1 := rfl
  have g1 : gS 46 1 = 0 := rfl
  have g2 : gS 46 2 = -1 := rfl
  have g3 : gS 46 3 = 0 := rfl
  have g4 : gS 46 4 = 1 := rfl
  have g5 : gS 46 5 = 0 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z3 : w 3 = 0 := hsub 3 g3
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_47 : IsCircuit (gS 47) := by
  refine ⟨isGraver_gS 47, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 47 0 = -1 := rfl
  have g1 : gS 47 1 = -1 := rfl
  have g2 : gS 47 2 = 1 := rfl
  have g3 : gS 47 3 = 0 := rfl
  have g4 : gS 47 4 = 0 := rfl
  have g5 : gS 47 5 = 0 := rfl
  have z3 : w 3 = 0 := hsub 3 g3
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_48 : ¬ IsCircuit (gS 48) := fun h =>
  absurd (h.2 (gS 0) (gS_inKer 0) (gS_ne_zero 0) (by decide) 0 (by decide)) (by decide)

private theorem notCirc_49 : ¬ IsCircuit (gS 49) := fun h =>
  absurd (h.2 (gS 3) (gS_inKer 3) (gS_ne_zero 3) (by decide) 0 (by decide)) (by decide)

private theorem circ_50 : IsCircuit (gS 50) := by
  refine ⟨isGraver_gS 50, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 50 0 = -1 := rfl
  have g1 : gS 50 1 = -2 := rfl
  have g2 : gS 50 2 = 0 := rfl
  have g3 : gS 50 3 = 1 := rfl
  have g4 : gS 50 4 = 0 := rfl
  have g5 : gS 50 5 = 0 := rfl
  have z2 : w 2 = 0 := hsub 2 g2
  have z4 : w 4 = 0 := hsub 4 g4
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem notCirc_51 : ¬ IsCircuit (gS 51) := fun h =>
  absurd (h.2 (gS 4) (gS_inKer 4) (gS_ne_zero 4) (by decide) 0 (by decide)) (by decide)

private theorem circ_52 : IsCircuit (gS 52) := by
  refine ⟨isGraver_gS 52, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 52 0 = -2 := rfl
  have g1 : gS 52 1 = 0 := rfl
  have g2 : gS 52 2 = 0 := rfl
  have g3 : gS 52 3 = 0 := rfl
  have g4 : gS 52 4 = 2 := rfl
  have g5 : gS 52 5 = -1 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_53 : IsCircuit (gS 53) := by
  refine ⟨isGraver_gS 53, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 53 0 = -2 := rfl
  have g1 : gS 53 1 = -1 := rfl
  have g2 : gS 53 2 = 0 := rfl
  have g3 : gS 53 3 = 0 := rfl
  have g4 : gS 53 4 = 1 := rfl
  have g5 : gS 53 5 = 0 := rfl
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_54 : IsCircuit (gS 54) := by
  refine ⟨isGraver_gS 54, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 54 0 = -2 := rfl
  have g1 : gS 54 1 = -2 := rfl
  have g2 : gS 54 2 = 0 := rfl
  have g3 : gS 54 3 = 0 := rfl
  have g4 : gS 54 4 = 0 := rfl
  have g5 : gS 54 5 = 1 := rfl
  have z2 : w 2 = 0 := hsub 2 g2
  have z3 : w 3 = 0 := hsub 3 g3
  have z4 : w 4 = 0 := hsub 4 g4
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

private theorem circ_55 : IsCircuit (gS 55) := by
  refine ⟨isGraver_gS 55, fun w hw hw0 hsub => ?_⟩
  obtain ⟨e1, e2⟩ := hw
  have g0 : gS 55 0 = -3 := rfl
  have g1 : gS 55 1 = 0 := rfl
  have g2 : gS 55 2 = 0 := rfl
  have g3 : gS 55 3 = -1 := rfl
  have g4 : gS 55 4 = 2 := rfl
  have g5 : gS 55 5 = 0 := rfl
  have z1 : w 1 = 0 := hsub 1 g1
  have z2 : w 2 = 0 := hsub 2 g2
  have z5 : w 5 = 0 := hsub 5 g5
  refine allFin6 ?_ ?_ ?_ ?_ ?_ ?_ <;> intro hi <;> by_contra hne <;>
    exact hw0 (eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))

/-- The indices of the $34$ signed circuits. -/
def circIdx : List (Fin 56) := [0, 3, 4, 5, 8, 9, 11, 12, 14, 17, 18, 19, 22, 24, 25, 26, 27, 28, 31, 32, 33, 36, 37, 39, 40, 42, 45, 46, 47, 50, 52, 53, 54, 55]

theorem isCircuit_gS_iff (k : Fin 56) : IsCircuit (gS k) ↔ k ∈ circIdx := by
  fin_cases k
  · exact iff_of_true circ_0 (by decide)
  · exact iff_of_false notCirc_1 (by decide)
  · exact iff_of_false notCirc_2 (by decide)
  · exact iff_of_true circ_3 (by decide)
  · exact iff_of_true circ_4 (by decide)
  · exact iff_of_true circ_5 (by decide)
  · exact iff_of_false notCirc_6 (by decide)
  · exact iff_of_false notCirc_7 (by decide)
  · exact iff_of_true circ_8 (by decide)
  · exact iff_of_true circ_9 (by decide)
  · exact iff_of_false notCirc_10 (by decide)
  · exact iff_of_true circ_11 (by decide)
  · exact iff_of_true circ_12 (by decide)
  · exact iff_of_false notCirc_13 (by decide)
  · exact iff_of_true circ_14 (by decide)
  · exact iff_of_false notCirc_15 (by decide)
  · exact iff_of_false notCirc_16 (by decide)
  · exact iff_of_true circ_17 (by decide)
  · exact iff_of_true circ_18 (by decide)
  · exact iff_of_true circ_19 (by decide)
  · exact iff_of_false notCirc_20 (by decide)
  · exact iff_of_false notCirc_21 (by decide)
  · exact iff_of_true circ_22 (by decide)
  · exact iff_of_false notCirc_23 (by decide)
  · exact iff_of_true circ_24 (by decide)
  · exact iff_of_true circ_25 (by decide)
  · exact iff_of_true circ_26 (by decide)
  · exact iff_of_true circ_27 (by decide)
  · exact iff_of_true circ_28 (by decide)
  · exact iff_of_false notCirc_29 (by decide)
  · exact iff_of_false notCirc_30 (by decide)
  · exact iff_of_true circ_31 (by decide)
  · exact iff_of_true circ_32 (by decide)
  · exact iff_of_true circ_33 (by decide)
  · exact iff_of_false notCirc_34 (by decide)
  · exact iff_of_false notCirc_35 (by decide)
  · exact iff_of_true circ_36 (by decide)
  · exact iff_of_true circ_37 (by decide)
  · exact iff_of_false notCirc_38 (by decide)
  · exact iff_of_true circ_39 (by decide)
  · exact iff_of_true circ_40 (by decide)
  · exact iff_of_false notCirc_41 (by decide)
  · exact iff_of_true circ_42 (by decide)
  · exact iff_of_false notCirc_43 (by decide)
  · exact iff_of_false notCirc_44 (by decide)
  · exact iff_of_true circ_45 (by decide)
  · exact iff_of_true circ_46 (by decide)
  · exact iff_of_true circ_47 (by decide)
  · exact iff_of_false notCirc_48 (by decide)
  · exact iff_of_false notCirc_49 (by decide)
  · exact iff_of_true circ_50 (by decide)
  · exact iff_of_false notCirc_51 (by decide)
  · exact iff_of_true circ_52 (by decide)
  · exact iff_of_true circ_53 (by decide)
  · exact iff_of_true circ_54 (by decide)
  · exact iff_of_true circ_55 (by decide)


/-! ## Fibers, costs and the Graver test set -/

/-- The difference `u − u'` of two exponent vectors. -/
def diff (u u' : Fin 6 → ℕ) : Fin 6 → ℤ := fun i => (u i : ℤ) - (u' i : ℤ)

/-- The pairing `c · v`. -/
def dot (c v : Fin 6 → ℤ) : ℤ :=
  c 0 * v 0 + c 1 * v 1 + c 2 * v 2 + c 3 * v 3 + c 4 * v 4 + c 5 * v 5

/-- The cost `c · u` of the monomial `x^u`. -/
def cost (c : Fin 6 → ℤ) (u : Fin 6 → ℕ) : ℤ := dot c (fun i => (u i : ℤ))

theorem cost_sub (c : Fin 6 → ℤ) (u u' : Fin 6 → ℕ) :
    cost c u - cost c u' = dot c (diff u u') := by
  simp only [cost, dot, diff]; ring

theorem dot_sub (c v w : Fin 6 → ℤ) : dot c (v - w) = dot c v - dot c w := by
  simp only [dot, Pi.sub_apply]; ring

theorem dot_neg (c v : Fin 6 → ℤ) : dot c (-v) = - dot c v := by
  simp only [dot, Pi.neg_apply]; ring

theorem inKer_diff_symm {u u' : Fin 6 → ℕ} (h : InKer (diff u u')) : InKer (diff u' u) := by
  obtain ⟨a, b⟩ := h
  simp only [InKer, diff] at a b ⊢
  constructor <;> omega

theorem inKer_diff_trans {u v w : Fin 6 → ℕ} (h1 : InKer (diff u v)) (h2 : InKer (diff v w)) :
    InKer (diff u w) := by
  obtain ⟨a, b⟩ := h1
  obtain ⟨c, d⟩ := h2
  simp only [InKer, diff] at a b c d ⊢
  constructor <;> omega

/-- `x^u` lies in the initial ideal `in_c(I_{A₀})`: its fiber holds a strictly cheaper monomial. -/
def NonOpt (c : Fin 6 → ℤ) (u : Fin 6 → ℕ) : Prop :=
  ∃ u' : Fin 6 → ℕ, InKer (diff u u') ∧ cost c u' < cost c u

/-- `x^u` is a minimal generator of `in_c(I_{A₀})`. -/
def MinGen (c : Fin 6 → ℤ) (u : Fin 6 → ℕ) : Prop :=
  NonOpt c u ∧ ∀ i, 0 < u i → ¬ NonOpt c (Function.update u i (u i - 1))

/-- `c` is generic: every fiber has exactly one cost minimum (so `in_c(I_{A₀})` is a monomial
ideal). -/
def Generic (c : Fin 6 → ℤ) : Prop :=
  ∀ u u' : Fin 6 → ℕ, InKer (diff u u') → ¬ NonOpt c u → ¬ NonOpt c u' → u = u'

/-- `g` is an element `x^u − x^{u'}` of the reduced Gröbner basis of `I_{A₀}` for the cost `c`: `x^u`
is a minimal generator of `in_c(I_{A₀})` and `x^{u'}` the cost minimum of its fiber. -/
def InRGB (c : Fin 6 → ℤ) (g : Fin 6 → ℤ) : Prop :=
  ∃ u u' : Fin 6 → ℕ, MinGen c u ∧ InKer (diff u u') ∧ ¬ NonOpt c u' ∧ g = diff u u'

/-- `g` lies in the universal Gröbner basis: in the reduced Gröbner basis for some generic cost. -/
def InUGB (g : Fin 6 → ℤ) : Prop := ∃ c : Fin 6 → ℤ, Generic c ∧ InRGB c g

/-- `g⁺ ≤ u` coordinatewise. -/
def Below (g u : Fin 6 → ℤ) : Prop := ∀ i, 0 < g i → g i ≤ u i

instance (g u : Fin 6 → ℤ) : Decidable (Below g u) :=
  inferInstanceAs (Decidable (∀ _ : Fin 6, _))

theorem nonOpt_of_below {c : Fin 6 → ℤ} {u : Fin 6 → ℕ} {w : Fin 6 → ℤ} (hw : InKer w)
    (hc : 0 < dot c w) (hle : Below w (fun i => (u i : ℤ))) : NonOpt c u := by
  have hd : diff u (fun i => ((u i : ℤ) - w i).toNat) = w := by
    funext i
    have := hle i
    simp only [diff] at this ⊢
    omega
  refine ⟨fun i => ((u i : ℤ) - w i).toNat, by rw [hd]; exact hw, ?_⟩
  have := cost_sub c u (fun i => ((u i : ℤ) - w i).toNat)
  rw [hd] at this
  linarith

theorem nonOpt_mono {c : Fin 6 → ℤ} {w u : Fin 6 → ℕ} (hle : ∀ i, w i ≤ u i)
    (h : NonOpt c w) : NonOpt c u := by
  obtain ⟨w', hk, hc⟩ := h
  have hd : diff u (fun i => u i - w i + w' i) = diff w w' := by
    funext i
    have := hle i
    simp only [diff]
    omega
  refine ⟨fun i => u i - w i + w' i, by rw [hd]; exact hk, ?_⟩
  have h1 := cost_sub c u (fun i => u i - w i + w' i)
  have h2 := cost_sub c w w'
  rw [hd] at h1
  linarith

/-- The `ℓ¹` size of an integer vector. -/
def nrm (v : Fin 6 → ℤ) : ℕ :=
  (v 0).natAbs + (v 1).natAbs + (v 2).natAbs + (v 3).natAbs + (v 4).natAbs + (v 5).natAbs

theorem natAbs_conf (a b : ℤ) (h : (0 < b → b ≤ a) ∧ (b < 0 → a ≤ b)) :
    (a - b).natAbs + b.natAbs = a.natAbs := by
  omega

theorem nrm_sub_lt {g v : Fin 6 → ℤ} (h : ConfLE g v) (hg : g ≠ 0) : nrm (v - g) < nrm v := by
  have hpos : 0 < (g 0).natAbs + (g 1).natAbs + (g 2).natAbs + (g 3).natAbs + (g 4).natAbs +
      (g 5).natAbs := by
    by_contra hz
    simp only [not_lt, Nat.le_zero, Nat.add_eq_zero_iff, Int.natAbs_eq_zero] at hz
    obtain ⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩ := hz
    exact hg (eq_zero_of h0 h1 h2 h3 h4 h5)
  have c0 := natAbs_conf _ _ (h 0)
  have c1 := natAbs_conf _ _ (h 1)
  have c2 := natAbs_conf _ _ (h 2)
  have c3 := natAbs_conf _ _ (h 3)
  have c4 := natAbs_conf _ _ (h 4)
  have c5 := natAbs_conf _ _ (h 5)
  simp only [nrm, Pi.sub_apply]
  linarith

/-- **Conformal descent.**  A kernel vector of positive cost lies conformally above a Graver element
of positive cost (peel off Graver elements of non-positive cost; the size drops each time). -/
theorem exists_graver_pos (c : Fin 6 → ℤ) :
    ∀ (n : ℕ) (v : Fin 6 → ℤ), nrm v ≤ n → InKer v → 0 < dot c v →
      ∃ k, ConfLE (gS k) v ∧ 0 < dot c (gS k) := by
  intro n
  induction n with
  | zero =>
    intro v hn _ hc
    have hv : v = 0 := by
      simp only [nrm] at hn
      exact eq_zero_of (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    subst hv
    simp [dot] at hc
  | succ n ih =>
    intro v hn hv hc
    have hne : v ≠ 0 := by rintro rfl; simp [dot] at hc
    obtain ⟨k, hk⟩ := graver_complete v hv hne
    by_cases hpos : 0 < dot c (gS k)
    · exact ⟨k, hk, hpos⟩
    · have hlt := nrm_sub_lt hk (gS_ne_zero k)
      obtain ⟨l, hl, hlp⟩ := ih (v - gS k) (by omega) (inKer_sub hv (gS_inKer k))
        (by rw [dot_sub]; linarith)
      exact ⟨l, confLE_trans hl (confLE_sub hk), hlp⟩

/-- **Graver test set.**  `x^u ∈ in_c(I_{A₀})` iff some signed Graver element of positive cost has
its positive part below `u`; this holds for every integer cost `c`. -/
theorem nonOpt_iff (c : Fin 6 → ℤ) (u : Fin 6 → ℕ) :
    NonOpt c u ↔ ∃ k, 0 < dot c (gS k) ∧ Below (gS k) (fun i => (u i : ℤ)) := by
  constructor
  · rintro ⟨u', hk, hc⟩
    have hd : 0 < dot c (diff u u') := by rw [← cost_sub]; linarith
    obtain ⟨k, hkle, hkp⟩ := exists_graver_pos c _ _ le_rfl hk hd
    refine ⟨k, hkp, fun i hi => ?_⟩
    have := (hkle i).1 hi
    simp only [diff] at this
    beta_reduce
    omega
  · rintro ⟨k, hkp, hb⟩
    exact nonOpt_of_below (gS_inKer k) hkp hb

/-- A cost off the $28$ Graver hyperplanes is generic. -/
theorem generic_of_offArr {c : Fin 6 → ℤ} (hoff : ∀ k, dot c (gS k) ≠ 0) : Generic c := by
  intro u u' hk hu hu'
  by_contra hne
  have hv : diff u u' ≠ 0 := by
    intro h; apply hne; funext i
    have := congrFun h i
    simp only [diff, Pi.zero_apply] at this
    omega
  have h1 : ¬ cost c u' < cost c u := fun h => hu ⟨u', hk, h⟩
  have h2 : ¬ cost c u < cost c u' := fun h => hu' ⟨u, inKer_diff_symm hk, h⟩
  have h0 : dot c (diff u u') = 0 := by rw [← cost_sub]; omega
  obtain ⟨k, hkle⟩ := graver_complete _ hk hv
  have : ∃ l, ConfLE (gS l) (diff u u') ∧ 0 < dot c (gS l) := by
    rcases lt_or_gt_of_ne (hoff k) with hneg | hpos
    · obtain ⟨l, hl, hlp⟩ := exists_graver_pos c _ _ le_rfl (inKer_sub hk (gS_inKer k))
        (by rw [dot_sub]; linarith)
      exact ⟨l, confLE_trans hl (confLE_sub hkle), hlp⟩
    · exact ⟨k, hkle, hpos⟩
  obtain ⟨l, hl, hlp⟩ := this
  exact hu (nonOpt_of_below (gS_inKer l) hlp (fun i hi => by
    have := (hl i).1 hi; simp only [diff] at this; beta_reduce; omega))

/-- **Reduced Gröbner bases consist of Graver elements** (for a generic cost). -/
theorem inRGB_isGraver {c : Fin 6 → ℤ} (hgen : Generic c) {g : Fin 6 → ℤ} (h : InRGB c g) :
    IsGraver g := by
  obtain ⟨u, u', ⟨hnu, hmin⟩, hk, hu', rfl⟩ := h
  refine ⟨hk, ?_, ?_⟩
  · intro h0
    apply hu'
    have : u = u' := funext fun i => by
      have := congrFun h0 i; simp only [diff, Pi.zero_apply] at this; omega
    rw [← this]; exact hnu
  · intro w hw hw0 hwle
    by_contra hne
    rcases lt_trichotomy (dot c w) 0 with hneg | hz | hpos
    · apply hu'
      refine nonOpt_of_below (inKer_neg hw) (by rw [dot_neg]; linarith) (fun i hi => ?_)
      have := hwle i
      simp only [diff, Pi.neg_apply] at this hi ⊢
      omega
    · apply hw0
      have hu''eq : ∀ i, ((((u' i : ℤ) + w i).toNat : ℕ) : ℤ) = u' i + w i := fun i => by
        have := hwle i; simp only [diff] at this; omega
      have hd : diff (fun i => ((u' i : ℤ) + w i).toNat) u' = w := funext fun i => by
        simp only [diff, hu''eq]; ring
      have hc := cost_sub c (fun i => ((u' i : ℤ) + w i).toNat) u'
      rw [hd, hz] at hc
      have hopt : ¬ NonOpt c (fun i => ((u' i : ℤ) + w i).toNat) := by
        rintro ⟨x, hx, hxc⟩
        exact hu' ⟨x, inKer_diff_trans (inKer_diff_symm (by rw [hd]; exact hw)) hx, by linarith⟩
      have heq := hgen _ _ (by rw [hd]; exact hw) hopt hu'
      funext i
      have := congrFun heq i
      have h2 := hu''eq i
      rw [this] at h2
      simp only [Pi.zero_apply]
      omega
    · by_cases hall : ∀ i, (u i : ℤ) = max (w i) 0
      · apply hne
        have hk' := inKer_sub hk hw
        obtain ⟨a, b⟩ := hk'
        simp only [Pi.sub_apply, diff] at a b
        have y0 : (u 0 : ℤ) - u' 0 - w 0 ≤ 0 := by
          have l := hwle 0; have m := hall 0; simp only [diff] at l; omega
        have y1 : (u 1 : ℤ) - u' 1 - w 1 ≤ 0 := by
          have l := hwle 1; have m := hall 1; simp only [diff] at l; omega
        have y2 : (u 2 : ℤ) - u' 2 - w 2 ≤ 0 := by
          have l := hwle 2; have m := hall 2; simp only [diff] at l; omega
        have y3 : (u 3 : ℤ) - u' 3 - w 3 ≤ 0 := by
          have l := hwle 3; have m := hall 3; simp only [diff] at l; omega
        have y4 : (u 4 : ℤ) - u' 4 - w 4 ≤ 0 := by
          have l := hwle 4; have m := hall 4; simp only [diff] at l; omega
        have y5 : (u 5 : ℤ) - u' 5 - w 5 ≤ 0 := by
          have l := hwle 5; have m := hall 5; simp only [diff] at l; omega
        have hz : w - diff u u' = 0 := eq_zero_of
          (by simp only [Pi.sub_apply, diff]; omega) (by simp only [Pi.sub_apply, diff]; omega)
          (by simp only [Pi.sub_apply, diff]; omega) (by simp only [Pi.sub_apply, diff]; omega)
          (by simp only [Pi.sub_apply, diff]; omega) (by simp only [Pi.sub_apply, diff]; omega)
        exact sub_eq_zero.mp hz
      · push_neg at hall
        obtain ⟨i, hi⟩ := hall
        have hwi : max (w i) 0 < (u i : ℤ) := by
          have := hwle i; simp only [diff] at this; omega
        refine hmin i (by omega) (nonOpt_of_below hw hpos (fun j hj => ?_))
        by_cases hji : j = i
        · subst hji
          simp only [Function.update_self]
          omega
        · simp only [Function.update_of_ne hji]
          have := (hwle j).1 hj
          simp only [diff] at this
          omega

/-- The positive part `g⁺` and negative part `g⁻` of an integer vector, as exponent vectors. -/
def posN (g : Fin 6 → ℤ) : Fin 6 → ℕ := fun i => (g i).toNat

/-- See `posN`. -/
def negN (g : Fin 6 → ℤ) : Fin 6 → ℕ := fun i => (-g i).toNat

theorem diff_pos_neg (g : Fin 6 → ℤ) : diff (posN g) (negN g) = g := by
  funext i; simp only [diff, posN, negN]; omega

/-- An element of a reduced Gröbner basis is `x^{g⁺} − x^{g⁻}`: the two monomials share no
variable. -/
theorem inRGB_iff {c g : Fin 6 → ℤ} :
    InRGB c g ↔ InKer g ∧ MinGen c (posN g) ∧ ¬ NonOpt c (negN g) := by
  constructor
  · rintro ⟨u, u', hm, hk, hu', rfl⟩
    have hlt : cost c u' < cost c u := by
      obtain ⟨y, hy, hyc⟩ := hm.1
      by_contra hle
      exact hu' ⟨y, inKer_diff_trans (inKer_diff_symm hk) hy, by linarith⟩
    have hdisj : ∀ i, u i = 0 ∨ u' i = 0 := by
      intro i
      by_contra hb
      push_neg at hb
      apply hm.2 i (Nat.pos_of_ne_zero hb.1)
      refine ⟨Function.update u' i (u' i - 1), ?_, ?_⟩
      · have : diff (Function.update u i (u i - 1)) (Function.update u' i (u' i - 1)) =
            diff u u' := by
          funext j
          by_cases hj : j = i
          · subst hj; simp only [diff, Function.update_self]; omega
          · simp only [diff, Function.update_of_ne hj]
        rw [this]; exact hk
      · have h1 := cost_sub c (Function.update u i (u i - 1)) (Function.update u' i (u' i - 1))
        have h2 := cost_sub c u u'
        have : diff (Function.update u i (u i - 1)) (Function.update u' i (u' i - 1)) =
            diff u u' := by
          funext j
          by_cases hj : j = i
          · subst hj; simp only [diff, Function.update_self]; omega
          · simp only [diff, Function.update_of_ne hj]
        rw [this] at h1
        linarith
    have hpu : posN (diff u u') = u := funext fun i => by
      have := hdisj i; simp only [posN, diff]; omega
    have hnu : negN (diff u u') = u' := funext fun i => by
      have := hdisj i; simp only [negN, diff]; omega
    rw [hpu, hnu]
    exact ⟨hk, hm, hu'⟩
  · rintro ⟨hk, hm, hn⟩
    exact ⟨posN g, negN g, hm, by rw [diff_pos_neg]; exact hk, hn, (diff_pos_neg g).symm⟩

/-! ## Finite fibers and the walls of the Gröbner fan -/

/-- Every fiber has a cost minimum (fibers are finite: `A₀` has positive columns). -/
theorem exists_opt (c : Fin 6 → ℤ) (u : Fin 6 → ℕ) : ∃ v, InKer (diff u v) ∧ ¬ NonOpt c v := by
  set M := u 0 + u 1 + 2 * u 2 + 3 * u 3 + 3 * u 4 + 4 * u 5
  have hbound : ∀ x : Fin 6 → ℕ, InKer (diff u x) → ∀ i, x i ≤ M := by
    intro x hx i
    obtain ⟨a, b⟩ := hx
    simp only [diff] at a b
    revert i
    exact allFin6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  let F : Finset (Fin 6 → ℕ) :=
    (Fintype.piFinset fun _ => Finset.range (M + 1)).filter fun x => InKer (diff u x)
  have hmem : ∀ x, x ∈ F ↔ InKer (diff u x) := by
    intro x
    simp only [F, Finset.mem_filter, Fintype.mem_piFinset, Finset.mem_range]
    constructor
    · exact fun h => h.2
    · exact fun h => ⟨fun i => Nat.lt_succ_of_le (hbound x h i), h⟩
  have hne : F.Nonempty := ⟨u, (hmem u).2 (by simp [InKer, diff])⟩
  obtain ⟨v, hv, hmin⟩ := F.exists_min_image (cost c) hne
  refine ⟨v, (hmem v).1 hv, ?_⟩
  rintro ⟨x, hx, hxc⟩
  have := hmin x ((hmem x).2 (inKer_diff_trans ((hmem v).1 hv) hx))
  linarith

theorem exists_minGen_below (c : Fin 6 → ℤ) :
    ∀ (n : ℕ) (w : Fin 6 → ℕ), (w 0 + w 1 + w 2 + w 3 + w 4 + w 5 ≤ n) → NonOpt c w →
      ∃ u, (∀ i, u i ≤ w i) ∧ MinGen c u := by
  intro n
  induction n with
  | zero =>
    intro w hn hw
    refine ⟨w, fun _ => le_rfl, hw, fun i hi => ?_⟩
    have hz : ∀ j, w j = 0 :=
      allFin6 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    rw [hz i] at hi
    exact absurd hi (lt_irrefl 0)
  | succ n ih =>
    intro w hn hw
    by_cases hmin : ∀ i, 0 < w i → ¬ NonOpt c (Function.update w i (w i - 1))
    · exact ⟨w, fun _ => le_rfl, hw, hmin⟩
    · push_neg at hmin
      obtain ⟨i, hi, hno⟩ := hmin
      have hsum : ∀ j, Function.update w i (w i - 1) j ≤ w j := by
        intro j; by_cases hj : j = i
        · subst hj; simp
        · simp [Function.update_of_ne hj]
      have hsz : (Function.update w i (w i - 1)) 0 + (Function.update w i (w i - 1)) 1 +
          (Function.update w i (w i - 1)) 2 + (Function.update w i (w i - 1)) 3 +
          (Function.update w i (w i - 1)) 4 + (Function.update w i (w i - 1)) 5 ≤ n := by
        fin_cases i <;> simp [Function.update] at hi ⊢ <;> omega
      obtain ⟨u, hu, hm⟩ := ih _ hsz hno
      exact ⟨u, fun j => (hu j).trans (hsum j), hm⟩

/-- **Same chamber, same initial ideal.**  If `c'` is generic and `c` is positive on every element of
the reduced Gröbner basis of `c'`, then `c` and `c'` have the same initial monomials. -/
theorem nonOpt_iff_of_cone {c c' : Fin 6 → ℤ} (hgen : Generic c')
    (hcone : ∀ g, InRGB c' g → 0 < dot c g) (w : Fin 6 → ℕ) : NonOpt c w ↔ NonOpt c' w := by
  have back : ∀ w, NonOpt c' w → NonOpt c w := by
    intro w hw
    obtain ⟨u, hle, hm⟩ := exists_minGen_below c' _ w le_rfl hw
    obtain ⟨u', hk, hu'⟩ := exists_opt c' u
    have hpos := hcone _ ⟨u, u', hm, hk, hu', rfl⟩
    refine nonOpt_mono hle ⟨u', hk, ?_⟩
    have := cost_sub c u u'
    linarith
  refine ⟨fun hw => ?_, back w⟩
  by_contra hw'
  obtain ⟨w', hk, hw'opt⟩ := exists_opt c w
  have h2 : ¬ NonOpt c' w' := fun h => hw'opt (back w' h)
  have := hgen w w' hk hw' h2
  subst this
  exact hw'opt hw

theorem inRGB_congr {c c' : Fin 6 → ℤ} (h : ∀ w, NonOpt c w ↔ NonOpt c' w) (g : Fin 6 → ℤ) :
    InRGB c g ↔ InRGB c' g := by
  simp only [InRGB, MinGen, h]

/-! ## Deciding reduced-Gröbner-basis membership by the Graver test set -/

/-- The Graver test for `x^u ∈ in_c(I_{A₀})` on an integer vector `u`. -/
def TestNO (c u : Fin 6 → ℤ) : Prop := ∃ l : Fin 56, 0 < dot c (gS l) ∧ Below (gS l) u

instance (c u : Fin 6 → ℤ) : Decidable (TestNO c u) :=
  inferInstanceAs (Decidable (∃ _ : Fin 56, _))

/-- `g⁺` as an integer vector. -/
def posZ (g : Fin 6 → ℤ) : Fin 6 → ℤ := fun i => max (g i) 0

/-- `g⁻` as an integer vector. -/
def negZ (g : Fin 6 → ℤ) : Fin 6 → ℤ := fun i => max (-g i) 0

/-- The decidable form of `InRGB c (gS k)`. -/
def RGBProp (c : Fin 6 → ℤ) (k : Fin 56) : Prop :=
  TestNO c (posZ (gS k)) ∧
    (∀ i : Fin 6, 0 < gS k i → ¬ TestNO c (Function.update (posZ (gS k)) i (gS k i - 1))) ∧
    ¬ TestNO c (negZ (gS k))

instance (c : Fin 6 → ℤ) (k : Fin 56) : Decidable (RGBProp c k) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem nonOpt_iff_test (c : Fin 6 → ℤ) (u : Fin 6 → ℕ) (z : Fin 6 → ℤ)
    (hz : ∀ i, (u i : ℤ) = z i) : NonOpt c u ↔ TestNO c z := by
  rw [nonOpt_iff]
  have : (fun i => (u i : ℤ)) = z := funext hz
  rw [this]; rfl

theorem inRGB_gS_iff (c : Fin 6 → ℤ) (k : Fin 56) : InRGB c (gS k) ↔ RGBProp c k := by
  rw [inRGB_iff]
  simp only [MinGen, RGBProp]
  rw [nonOpt_iff_test c (posN (gS k)) (posZ (gS k)) (fun i => by simp [posN, posZ]),
    nonOpt_iff_test c (negN (gS k)) (negZ (gS k)) (fun i => by simp [negN, negZ])]
  have hp : ∀ i, 0 < posN (gS k) i ↔ 0 < gS k i := fun i => by simp [posN]
  have hu : ∀ i, 0 < gS k i → (NonOpt c (Function.update (posN (gS k)) i (posN (gS k) i - 1)) ↔
      TestNO c (Function.update (posZ (gS k)) i (gS k i - 1))) := by
    intro i hi
    apply nonOpt_iff_test
    intro j
    by_cases hj : j = i
    · subst hj; simp only [Function.update_self, posN]; omega
    · simp only [Function.update_of_ne hj, posN, posZ]; omega
  constructor
  · rintro ⟨_, ⟨h1, h2⟩, h3⟩
    exact ⟨h1, fun i hi => (hu i hi).not.mp (h2 i ((hp i).2 hi)), h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨gS_inKer k, ⟨h1, fun i hi => (hu i ((hp i).1 hi)).not.mpr (h2 i ((hp i).1 hi))⟩, h3⟩

theorem inRGB_dot_pos {c g : Fin 6 → ℤ} (h : InRGB c g) : 0 < dot c g := by
  obtain ⟨u, u', hm, hk, hu', rfl⟩ := h
  obtain ⟨y, hy, hyc⟩ := hm.1
  have : ¬ cost c y < cost c u' := fun hlt =>
    hu' ⟨y, inKer_diff_trans (inKer_diff_symm hk) hy, hlt⟩
  have := cost_sub c u u'
  linarith

theorem inRGB_gS_iff' (c : Fin 6 → ℤ) (k : Fin 56) :
    InRGB c (gS k) ↔ (0 < dot c (gS k) ∧ RGBProp c k) := by
  constructor
  · intro h; exact ⟨inRGB_dot_pos h, (inRGB_gS_iff c k).1 h⟩
  · intro h; exact (inRGB_gS_iff c k).2 h.2

/-- Integer witness costs, one inside each of the $73$ open Gröbner cones. -/
def chamberCosts : List (List ℤ) :=
  [[0, 0, -7, -13, -12, -17],
   [0, 0, -3, -9, -7, -11],
   [0, 0, -3, -11, -7, -13],
   [0, 0, -3, -11, -5, -12],
   [0, 0, -2, -7, -3, -1],
   [0, 0, -1, -3, 1, 3],
   [0, 0, 3, -3, 1, -1],
   [0, 0, 4, 2, 5, 1],
   [0, 0, 1, -3, -1, 3],
   [0, 0, -3, -7, -9, -11],
   [0, 0, -1, -9, -7, -11],
   [0, 0, 2, -7, -6, -9],
   [0, 0, -1, -7, -5, -9],
   [0, 0, -1, -9, -5, -11],
   [0, 0, 1, -7, -5, -9],
   [0, 0, 1, -7, -3, -8],
   [0, 0, -3, -7, -11, -13],
   [0, 0, -1, -5, -7, -9],
   [0, 0, -2, -8, -7, -12],
   [0, 0, -1, -8, -5, -11],
   [0, 0, 2, -6, -5, -9],
   [0, 0, 1, -5, -3, -7],
   [0, 0, 3, -3, -1, -5],
   [0, 0, 1, -2, 3, -3],
   [0, 0, 1, -5, -7, -9],
   [0, 0, -3, -5, -11, -12],
   [0, 0, -1, -5, -9, -11],
   [0, 0, 1, -3, -7, -8],
   [0, 0, -1, -5, -8, -11],
   [0, 0, 1, -3, -5, -7],
   [0, 0, 3, -1, -3, -5],
   [0, 0, 1, -3, -1, -7],
   [0, 0, 1, -1, 3, -3],
   [0, 0, 4, 1, 3, -4],
   [0, 0, 1, 3, -2, -3],
   [0, 0, 1, 3, -1, -3],
   [0, 0, -2, -3, -7, -1],
   [0, 0, 1, -1, -3, 3],
   [0, 0, 3, 1, -3, -1],
   [0, 0, -1, 1, -3, 3],
   [0, 0, -7, -11, -9, -15],
   [0, 0, -5, -9, -7, -13],
   [0, 0, -4, -11, -5, -13],
   [0, 0, -2, -5, 1, -6],
   [0, 0, -5, -7, -9, -13],
   [0, 0, -3, -8, -7, -13],
   [0, 0, -1, -5, -3, -9],
   [0, 0, -1, -3, 1, -5],
   [0, 0, -4, -5, -11, -13],
   [0, 0, -1, -3, -5, -9],
   [0, 0, -1, -5, -3, -11],
   [0, 0, -2, -3, 1, -7],
   [0, 0, -2, 1, -5, -6],
   [0, 0, -1, 1, -3, -5],
   [0, 0, -2, 1, -3, -7],
   [0, 0, -1, 1, 3, -3],
   [0, 0, -4, -6, -5, -3],
   [0, 0, -2, -3, 1, 3],
   [0, 0, -2, 1, -3, 3],
   [0, 0, -3, -1, 3, 1],
   [0, 0, -4, -10, -9, -12],
   [0, 0, -2, -10, -7, -11],
   [0, 0, -1, -5, -3, 1],
   [0, 0, 2, -3, -2, 1],
   [0, 0, -2, -7, -10, -11],
   [0, 0, -1, -11, -9, -13],
   [0, 0, 2, -6, -5, -7],
   [0, 0, -1, -3, -5, 1],
   [0, 0, 2, -2, -3, 1],
   [0, 0, -4, -10, -9, -11],
   [0, 0, -2, -6, -5, -3],
   [0, 0, -2, -5, -6, -3],
   [0, 0, -4, -7, -6, -5]]

/-- The `j`-th witness cost. -/
def cc (j : Fin 73) (i : Fin 6) : ℤ := (chamberCosts.getD j.val []).getD i.val 0

/-- The indices (into `gS`) of the reduced Gröbner basis of the `j`-th chamber. -/
def chamberIdx : List (List (Fin 56)) :=
  [[0, 1, 2, 3, 6, 8, 9, 15, 17, 18, 19],
   [0, 1, 3, 6, 8, 9, 16, 17, 18, 19, 24, 43],
   [1, 3, 6, 8, 9, 17, 18, 19, 24, 43, 44],
   [1, 3, 6, 8, 9, 17, 18, 19, 43, 52],
   [9, 18, 19, 41, 42, 45, 51, 55],
   [9, 19, 42, 45, 46],
   [22, 45, 47, 53],
   [47, 50, 53, 54],
   [22, 25, 41, 45, 47, 55],
   [0, 1, 3, 7, 8, 9, 11, 15, 17, 18, 19, 34],
   [0, 1, 3, 7, 8, 9, 11, 16, 17, 18, 19, 24, 34, 43],
   [0, 7, 8, 11, 16, 17, 20, 22, 24, 25, 47],
   [1, 3, 7, 8, 9, 11, 17, 18, 19, 24, 34, 43, 44],
   [1, 3, 7, 8, 9, 11, 17, 18, 19, 34, 43, 52],
   [7, 8, 11, 17, 20, 22, 24, 25, 44, 47],
   [7, 8, 11, 17, 20, 22, 25, 47, 52],
   [1, 3, 8, 9, 11, 15, 17, 18, 19, 34, 35],
   [1, 3, 8, 9, 11, 16, 17, 18, 19, 24, 34, 35, 43],
   [1, 3, 8, 9, 11, 17, 18, 19, 24, 34, 35, 43, 44],
   [1, 3, 8, 9, 11, 17, 18, 19, 34, 35, 43, 52],
   [8, 11, 17, 20, 22, 24, 25, 35, 44, 47],
   [8, 11, 17, 20, 22, 25, 35, 47, 52],
   [8, 11, 17, 22, 25, 47, 48, 52],
   [11, 17, 22, 47, 53],
   [8, 11, 16, 17, 20, 22, 24, 25, 35, 47],
   [1, 3, 8, 9, 15, 17, 18, 19, 34, 39],
   [1, 3, 8, 9, 16, 17, 18, 19, 24, 34, 39, 43],
   [8, 16, 17, 20, 22, 24, 25, 39, 47],
   [1, 3, 8, 9, 17, 18, 19, 24, 34, 39, 43, 44],
   [8, 17, 20, 22, 24, 25, 39, 44, 47],
   [8, 17, 22, 24, 25, 39, 47, 48],
   [8, 17, 22, 25, 39, 47, 48, 52],
   [17, 22, 39, 47, 53],
   [26, 47, 50, 53],
   [8, 24, 25, 47, 50],
   [8, 25, 47, 50, 52],
   [9, 13, 18, 19, 33, 36, 38, 40],
   [13, 22, 25, 36, 40, 47],
   [25, 36, 47, 50],
   [18, 19, 33, 36, 37],
   [3, 6, 8, 9, 15, 17, 18, 19, 29],
   [3, 6, 8, 9, 17, 18, 19, 24, 29, 43],
   [3, 6, 8, 9, 17, 18, 19, 29, 43, 52],
   [3, 6, 9, 17, 19, 46],
   [3, 8, 9, 11, 15, 17, 18, 19, 29, 34],
   [3, 8, 9, 11, 17, 18, 19, 24, 29, 34, 43],
   [3, 8, 9, 11, 17, 18, 19, 29, 34, 43, 52],
   [3, 9, 11, 17, 19, 34, 46],
   [3, 8, 9, 15, 17, 18, 19, 29, 34, 39],
   [3, 8, 9, 17, 18, 19, 24, 29, 34, 39, 43],
   [3, 8, 9, 17, 18, 19, 29, 34, 39, 43, 52],
   [3, 9, 17, 19, 34, 39, 46],
   [3, 8, 15, 18, 19, 37],
   [3, 8, 18, 19, 24, 37, 43],
   [3, 8, 18, 19, 37, 43, 52],
   [3, 19, 37, 46],
   [5, 9, 14, 18, 19, 31, 32],
   [9, 14, 19, 31, 46],
   [5, 18, 19, 31, 37],
   [19, 31, 37, 46],
   [1, 2, 3, 6, 8, 9, 15, 17, 18, 19, 28],
   [1, 3, 6, 8, 9, 16, 17, 18, 19, 24, 28, 43],
   [9, 18, 19, 27, 41, 42, 45, 51],
   [22, 25, 27, 41, 45, 47],
   [1, 3, 7, 8, 9, 11, 15, 17, 18, 19, 28, 34],
   [1, 3, 7, 8, 9, 11, 16, 17, 18, 19, 24, 28, 34, 43],
   [7, 8, 11, 16, 17, 20, 22, 24, 25, 28, 47],
   [9, 12, 13, 18, 19, 33, 36, 38],
   [12, 13, 22, 25, 36, 47],
   [1, 3, 6, 8, 9, 15, 17, 18, 19, 30],
   [9, 18, 19, 23, 41, 42, 45],
   [9, 10, 13, 18, 19, 33, 36],
   [4, 5, 9, 14, 18, 19, 31]]

/-- The reduced Gröbner basis indices of chamber `j`. -/
def cIdx (j : Fin 73) : List (Fin 56) := chamberIdx.getD j.val []


/-! ## The $73$ chambers of the Gröbner fan -/

/-- `c` lies off the $28$ Graver hyperplanes `c · g = 0`. -/
def OffArr (c : Fin 6 → ℤ) : Prop := ∀ k, dot c (gS k) ≠ 0

instance (c : Fin 6 → ℤ) : Decidable (OffArr c) :=
  inferInstanceAs (Decidable (∀ k : Fin 56, dot c (gS k) ≠ 0))

theorem cc_offArr : ∀ j, OffArr (cc j) := by decide +kernel

private theorem rgb_0 : ∀ k : Fin 56, (0 < dot (cc 0) (gS k) ∧ RGBProp (cc 0) k) ↔ k ∈ cIdx 0 := by
  decide +kernel

private theorem rgb_1 : ∀ k : Fin 56, (0 < dot (cc 1) (gS k) ∧ RGBProp (cc 1) k) ↔ k ∈ cIdx 1 := by
  decide +kernel

private theorem rgb_2 : ∀ k : Fin 56, (0 < dot (cc 2) (gS k) ∧ RGBProp (cc 2) k) ↔ k ∈ cIdx 2 := by
  decide +kernel

private theorem rgb_3 : ∀ k : Fin 56, (0 < dot (cc 3) (gS k) ∧ RGBProp (cc 3) k) ↔ k ∈ cIdx 3 := by
  decide +kernel

private theorem rgb_4 : ∀ k : Fin 56, (0 < dot (cc 4) (gS k) ∧ RGBProp (cc 4) k) ↔ k ∈ cIdx 4 := by
  decide +kernel

private theorem rgb_5 : ∀ k : Fin 56, (0 < dot (cc 5) (gS k) ∧ RGBProp (cc 5) k) ↔ k ∈ cIdx 5 := by
  decide +kernel

private theorem rgb_6 : ∀ k : Fin 56, (0 < dot (cc 6) (gS k) ∧ RGBProp (cc 6) k) ↔ k ∈ cIdx 6 := by
  decide +kernel

private theorem rgb_7 : ∀ k : Fin 56, (0 < dot (cc 7) (gS k) ∧ RGBProp (cc 7) k) ↔ k ∈ cIdx 7 := by
  decide +kernel

private theorem rgb_8 : ∀ k : Fin 56, (0 < dot (cc 8) (gS k) ∧ RGBProp (cc 8) k) ↔ k ∈ cIdx 8 := by
  decide +kernel

private theorem rgb_9 : ∀ k : Fin 56, (0 < dot (cc 9) (gS k) ∧ RGBProp (cc 9) k) ↔ k ∈ cIdx 9 := by
  decide +kernel

private theorem rgb_10 : ∀ k : Fin 56, (0 < dot (cc 10) (gS k) ∧ RGBProp (cc 10) k) ↔ k ∈ cIdx 10 := by
  decide +kernel

private theorem rgb_11 : ∀ k : Fin 56, (0 < dot (cc 11) (gS k) ∧ RGBProp (cc 11) k) ↔ k ∈ cIdx 11 := by
  decide +kernel

private theorem rgb_12 : ∀ k : Fin 56, (0 < dot (cc 12) (gS k) ∧ RGBProp (cc 12) k) ↔ k ∈ cIdx 12 := by
  decide +kernel

private theorem rgb_13 : ∀ k : Fin 56, (0 < dot (cc 13) (gS k) ∧ RGBProp (cc 13) k) ↔ k ∈ cIdx 13 := by
  decide +kernel

private theorem rgb_14 : ∀ k : Fin 56, (0 < dot (cc 14) (gS k) ∧ RGBProp (cc 14) k) ↔ k ∈ cIdx 14 := by
  decide +kernel

private theorem rgb_15 : ∀ k : Fin 56, (0 < dot (cc 15) (gS k) ∧ RGBProp (cc 15) k) ↔ k ∈ cIdx 15 := by
  decide +kernel

private theorem rgb_16 : ∀ k : Fin 56, (0 < dot (cc 16) (gS k) ∧ RGBProp (cc 16) k) ↔ k ∈ cIdx 16 := by
  decide +kernel

private theorem rgb_17 : ∀ k : Fin 56, (0 < dot (cc 17) (gS k) ∧ RGBProp (cc 17) k) ↔ k ∈ cIdx 17 := by
  decide +kernel

private theorem rgb_18 : ∀ k : Fin 56, (0 < dot (cc 18) (gS k) ∧ RGBProp (cc 18) k) ↔ k ∈ cIdx 18 := by
  decide +kernel

private theorem rgb_19 : ∀ k : Fin 56, (0 < dot (cc 19) (gS k) ∧ RGBProp (cc 19) k) ↔ k ∈ cIdx 19 := by
  decide +kernel

private theorem rgb_20 : ∀ k : Fin 56, (0 < dot (cc 20) (gS k) ∧ RGBProp (cc 20) k) ↔ k ∈ cIdx 20 := by
  decide +kernel

private theorem rgb_21 : ∀ k : Fin 56, (0 < dot (cc 21) (gS k) ∧ RGBProp (cc 21) k) ↔ k ∈ cIdx 21 := by
  decide +kernel

private theorem rgb_22 : ∀ k : Fin 56, (0 < dot (cc 22) (gS k) ∧ RGBProp (cc 22) k) ↔ k ∈ cIdx 22 := by
  decide +kernel

private theorem rgb_23 : ∀ k : Fin 56, (0 < dot (cc 23) (gS k) ∧ RGBProp (cc 23) k) ↔ k ∈ cIdx 23 := by
  decide +kernel

private theorem rgb_24 : ∀ k : Fin 56, (0 < dot (cc 24) (gS k) ∧ RGBProp (cc 24) k) ↔ k ∈ cIdx 24 := by
  decide +kernel

private theorem rgb_25 : ∀ k : Fin 56, (0 < dot (cc 25) (gS k) ∧ RGBProp (cc 25) k) ↔ k ∈ cIdx 25 := by
  decide +kernel

private theorem rgb_26 : ∀ k : Fin 56, (0 < dot (cc 26) (gS k) ∧ RGBProp (cc 26) k) ↔ k ∈ cIdx 26 := by
  decide +kernel

private theorem rgb_27 : ∀ k : Fin 56, (0 < dot (cc 27) (gS k) ∧ RGBProp (cc 27) k) ↔ k ∈ cIdx 27 := by
  decide +kernel

private theorem rgb_28 : ∀ k : Fin 56, (0 < dot (cc 28) (gS k) ∧ RGBProp (cc 28) k) ↔ k ∈ cIdx 28 := by
  decide +kernel

private theorem rgb_29 : ∀ k : Fin 56, (0 < dot (cc 29) (gS k) ∧ RGBProp (cc 29) k) ↔ k ∈ cIdx 29 := by
  decide +kernel

private theorem rgb_30 : ∀ k : Fin 56, (0 < dot (cc 30) (gS k) ∧ RGBProp (cc 30) k) ↔ k ∈ cIdx 30 := by
  decide +kernel

private theorem rgb_31 : ∀ k : Fin 56, (0 < dot (cc 31) (gS k) ∧ RGBProp (cc 31) k) ↔ k ∈ cIdx 31 := by
  decide +kernel

private theorem rgb_32 : ∀ k : Fin 56, (0 < dot (cc 32) (gS k) ∧ RGBProp (cc 32) k) ↔ k ∈ cIdx 32 := by
  decide +kernel

private theorem rgb_33 : ∀ k : Fin 56, (0 < dot (cc 33) (gS k) ∧ RGBProp (cc 33) k) ↔ k ∈ cIdx 33 := by
  decide +kernel

private theorem rgb_34 : ∀ k : Fin 56, (0 < dot (cc 34) (gS k) ∧ RGBProp (cc 34) k) ↔ k ∈ cIdx 34 := by
  decide +kernel

private theorem rgb_35 : ∀ k : Fin 56, (0 < dot (cc 35) (gS k) ∧ RGBProp (cc 35) k) ↔ k ∈ cIdx 35 := by
  decide +kernel

private theorem rgb_36 : ∀ k : Fin 56, (0 < dot (cc 36) (gS k) ∧ RGBProp (cc 36) k) ↔ k ∈ cIdx 36 := by
  decide +kernel

private theorem rgb_37 : ∀ k : Fin 56, (0 < dot (cc 37) (gS k) ∧ RGBProp (cc 37) k) ↔ k ∈ cIdx 37 := by
  decide +kernel

private theorem rgb_38 : ∀ k : Fin 56, (0 < dot (cc 38) (gS k) ∧ RGBProp (cc 38) k) ↔ k ∈ cIdx 38 := by
  decide +kernel

private theorem rgb_39 : ∀ k : Fin 56, (0 < dot (cc 39) (gS k) ∧ RGBProp (cc 39) k) ↔ k ∈ cIdx 39 := by
  decide +kernel

private theorem rgb_40 : ∀ k : Fin 56, (0 < dot (cc 40) (gS k) ∧ RGBProp (cc 40) k) ↔ k ∈ cIdx 40 := by
  decide +kernel

private theorem rgb_41 : ∀ k : Fin 56, (0 < dot (cc 41) (gS k) ∧ RGBProp (cc 41) k) ↔ k ∈ cIdx 41 := by
  decide +kernel

private theorem rgb_42 : ∀ k : Fin 56, (0 < dot (cc 42) (gS k) ∧ RGBProp (cc 42) k) ↔ k ∈ cIdx 42 := by
  decide +kernel

private theorem rgb_43 : ∀ k : Fin 56, (0 < dot (cc 43) (gS k) ∧ RGBProp (cc 43) k) ↔ k ∈ cIdx 43 := by
  decide +kernel

private theorem rgb_44 : ∀ k : Fin 56, (0 < dot (cc 44) (gS k) ∧ RGBProp (cc 44) k) ↔ k ∈ cIdx 44 := by
  decide +kernel

private theorem rgb_45 : ∀ k : Fin 56, (0 < dot (cc 45) (gS k) ∧ RGBProp (cc 45) k) ↔ k ∈ cIdx 45 := by
  decide +kernel

private theorem rgb_46 : ∀ k : Fin 56, (0 < dot (cc 46) (gS k) ∧ RGBProp (cc 46) k) ↔ k ∈ cIdx 46 := by
  decide +kernel

private theorem rgb_47 : ∀ k : Fin 56, (0 < dot (cc 47) (gS k) ∧ RGBProp (cc 47) k) ↔ k ∈ cIdx 47 := by
  decide +kernel

private theorem rgb_48 : ∀ k : Fin 56, (0 < dot (cc 48) (gS k) ∧ RGBProp (cc 48) k) ↔ k ∈ cIdx 48 := by
  decide +kernel

private theorem rgb_49 : ∀ k : Fin 56, (0 < dot (cc 49) (gS k) ∧ RGBProp (cc 49) k) ↔ k ∈ cIdx 49 := by
  decide +kernel

private theorem rgb_50 : ∀ k : Fin 56, (0 < dot (cc 50) (gS k) ∧ RGBProp (cc 50) k) ↔ k ∈ cIdx 50 := by
  decide +kernel

private theorem rgb_51 : ∀ k : Fin 56, (0 < dot (cc 51) (gS k) ∧ RGBProp (cc 51) k) ↔ k ∈ cIdx 51 := by
  decide +kernel

private theorem rgb_52 : ∀ k : Fin 56, (0 < dot (cc 52) (gS k) ∧ RGBProp (cc 52) k) ↔ k ∈ cIdx 52 := by
  decide +kernel

private theorem rgb_53 : ∀ k : Fin 56, (0 < dot (cc 53) (gS k) ∧ RGBProp (cc 53) k) ↔ k ∈ cIdx 53 := by
  decide +kernel

private theorem rgb_54 : ∀ k : Fin 56, (0 < dot (cc 54) (gS k) ∧ RGBProp (cc 54) k) ↔ k ∈ cIdx 54 := by
  decide +kernel

private theorem rgb_55 : ∀ k : Fin 56, (0 < dot (cc 55) (gS k) ∧ RGBProp (cc 55) k) ↔ k ∈ cIdx 55 := by
  decide +kernel

private theorem rgb_56 : ∀ k : Fin 56, (0 < dot (cc 56) (gS k) ∧ RGBProp (cc 56) k) ↔ k ∈ cIdx 56 := by
  decide +kernel

private theorem rgb_57 : ∀ k : Fin 56, (0 < dot (cc 57) (gS k) ∧ RGBProp (cc 57) k) ↔ k ∈ cIdx 57 := by
  decide +kernel

private theorem rgb_58 : ∀ k : Fin 56, (0 < dot (cc 58) (gS k) ∧ RGBProp (cc 58) k) ↔ k ∈ cIdx 58 := by
  decide +kernel

private theorem rgb_59 : ∀ k : Fin 56, (0 < dot (cc 59) (gS k) ∧ RGBProp (cc 59) k) ↔ k ∈ cIdx 59 := by
  decide +kernel

private theorem rgb_60 : ∀ k : Fin 56, (0 < dot (cc 60) (gS k) ∧ RGBProp (cc 60) k) ↔ k ∈ cIdx 60 := by
  decide +kernel

private theorem rgb_61 : ∀ k : Fin 56, (0 < dot (cc 61) (gS k) ∧ RGBProp (cc 61) k) ↔ k ∈ cIdx 61 := by
  decide +kernel

private theorem rgb_62 : ∀ k : Fin 56, (0 < dot (cc 62) (gS k) ∧ RGBProp (cc 62) k) ↔ k ∈ cIdx 62 := by
  decide +kernel

private theorem rgb_63 : ∀ k : Fin 56, (0 < dot (cc 63) (gS k) ∧ RGBProp (cc 63) k) ↔ k ∈ cIdx 63 := by
  decide +kernel

private theorem rgb_64 : ∀ k : Fin 56, (0 < dot (cc 64) (gS k) ∧ RGBProp (cc 64) k) ↔ k ∈ cIdx 64 := by
  decide +kernel

private theorem rgb_65 : ∀ k : Fin 56, (0 < dot (cc 65) (gS k) ∧ RGBProp (cc 65) k) ↔ k ∈ cIdx 65 := by
  decide +kernel

private theorem rgb_66 : ∀ k : Fin 56, (0 < dot (cc 66) (gS k) ∧ RGBProp (cc 66) k) ↔ k ∈ cIdx 66 := by
  decide +kernel

private theorem rgb_67 : ∀ k : Fin 56, (0 < dot (cc 67) (gS k) ∧ RGBProp (cc 67) k) ↔ k ∈ cIdx 67 := by
  decide +kernel

private theorem rgb_68 : ∀ k : Fin 56, (0 < dot (cc 68) (gS k) ∧ RGBProp (cc 68) k) ↔ k ∈ cIdx 68 := by
  decide +kernel

private theorem rgb_69 : ∀ k : Fin 56, (0 < dot (cc 69) (gS k) ∧ RGBProp (cc 69) k) ↔ k ∈ cIdx 69 := by
  decide +kernel

private theorem rgb_70 : ∀ k : Fin 56, (0 < dot (cc 70) (gS k) ∧ RGBProp (cc 70) k) ↔ k ∈ cIdx 70 := by
  decide +kernel

private theorem rgb_71 : ∀ k : Fin 56, (0 < dot (cc 71) (gS k) ∧ RGBProp (cc 71) k) ↔ k ∈ cIdx 71 := by
  decide +kernel

private theorem rgb_72 : ∀ k : Fin 56, (0 < dot (cc 72) (gS k) ∧ RGBProp (cc 72) k) ↔ k ∈ cIdx 72 := by
  decide +kernel

theorem rgb_spec (j : Fin 73) (k : Fin 56) :
    (0 < dot (cc j) (gS k) ∧ RGBProp (cc j) k) ↔ k ∈ cIdx j := by
  fin_cases j
  exacts [rgb_0 k, rgb_1 k, rgb_2 k, rgb_3 k, rgb_4 k, rgb_5 k, rgb_6 k, rgb_7 k, rgb_8 k, rgb_9 k, rgb_10 k, rgb_11 k, rgb_12 k, rgb_13 k, rgb_14 k, rgb_15 k, rgb_16 k, rgb_17 k, rgb_18 k, rgb_19 k, rgb_20 k, rgb_21 k, rgb_22 k, rgb_23 k, rgb_24 k, rgb_25 k, rgb_26 k, rgb_27 k, rgb_28 k, rgb_29 k, rgb_30 k, rgb_31 k, rgb_32 k, rgb_33 k, rgb_34 k, rgb_35 k, rgb_36 k, rgb_37 k, rgb_38 k, rgb_39 k, rgb_40 k, rgb_41 k, rgb_42 k, rgb_43 k, rgb_44 k, rgb_45 k, rgb_46 k, rgb_47 k, rgb_48 k, rgb_49 k, rgb_50 k, rgb_51 k, rgb_52 k, rgb_53 k, rgb_54 k, rgb_55 k, rgb_56 k, rgb_57 k, rgb_58 k, rgb_59 k, rgb_60 k, rgb_61 k, rgb_62 k, rgb_63 k, rgb_64 k, rgb_65 k, rgb_66 k, rgb_67 k, rgb_68 k, rgb_69 k, rgb_70 k, rgb_71 k, rgb_72 k]

private theorem dform_0 (c : Fin 6 → ℤ) : dot c (gS 0) = c 0 * (0) + c 1 * (0) + c 2 * (0) + c 3 * (2) + c 4 * (2) + c 5 * (-3) := rfl
private theorem dform_1 (c : Fin 6 → ℤ) : dot c (gS 1) = c 0 * (0) + c 1 * (0) + c 2 * (1) + c 3 * (-1) + c 4 * (-1) + c 5 * (1) := rfl
private theorem dform_2 (c : Fin 6 → ℤ) : dot c (gS 2) = c 0 * (0) + c 1 * (0) + c 2 * (1) + c 3 * (1) + c 4 * (1) + c 5 * (-2) := rfl
private theorem dform_3 (c : Fin 6 → ℤ) : dot c (gS 3) = c 0 * (0) + c 1 * (0) + c 2 * (2) + c 3 * (0) + c 4 * (0) + c 5 * (-1) := rfl
private theorem dform_4 (c : Fin 6 → ℤ) : dot c (gS 4) = c 0 * (0) + c 1 * (0) + c 2 * (3) + c 3 * (-1) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_5 (c : Fin 6 → ℤ) : dot c (gS 5) = c 0 * (0) + c 1 * (1) + c 2 * (-2) + c 3 * (0) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_6 (c : Fin 6 → ℤ) : dot c (gS 6) = c 0 * (0) + c 1 * (1) + c 2 * (-1) + c 3 * (-1) + c 4 * (0) + c 5 * (1) := rfl
private theorem dform_7 (c : Fin 6 → ℤ) : dot c (gS 7) = c 0 * (0) + c 1 * (1) + c 2 * (0) + c 3 * (-2) + c 4 * (-1) + c 5 * (2) := rfl
private theorem dform_8 (c : Fin 6 → ℤ) : dot c (gS 8) = c 0 * (0) + c 1 * (1) + c 2 * (0) + c 3 * (0) + c 4 * (1) + c 5 * (-1) := rfl
private theorem dform_9 (c : Fin 6 → ℤ) : dot c (gS 9) = c 0 * (0) + c 1 * (1) + c 2 * (1) + c 3 * (-1) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_10 (c : Fin 6 → ℤ) : dot c (gS 10) = c 0 * (0) + c 1 * (2) + c 2 * (-1) + c 3 * (-1) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_11 (c : Fin 6 → ℤ) : dot c (gS 11) = c 0 * (0) + c 1 * (2) + c 2 * (0) + c 3 * (-2) + c 4 * (0) + c 5 * (1) := rfl
private theorem dform_12 (c : Fin 6 → ℤ) : dot c (gS 12) = c 0 * (0) + c 1 * (3) + c 2 * (0) + c 3 * (-2) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_13 (c : Fin 6 → ℤ) : dot c (gS 13) = c 0 * (1) + c 1 * (-1) + c 2 * (0) + c 3 * (1) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_14 (c : Fin 6 → ℤ) : dot c (gS 14) = c 0 * (1) + c 1 * (0) + c 2 * (-2) + c 3 * (1) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_15 (c : Fin 6 → ℤ) : dot c (gS 15) = c 0 * (1) + c 1 * (0) + c 2 * (-1) + c 3 * (0) + c 4 * (-1) + c 5 * (1) := rfl
private theorem dform_16 (c : Fin 6 → ℤ) : dot c (gS 16) = c 0 * (1) + c 1 * (0) + c 2 * (0) + c 3 * (-1) + c 4 * (-2) + c 5 * (2) := rfl
private theorem dform_17 (c : Fin 6 → ℤ) : dot c (gS 17) = c 0 * (1) + c 1 * (0) + c 2 * (0) + c 3 * (1) + c 4 * (0) + c 5 * (-1) := rfl
private theorem dform_18 (c : Fin 6 → ℤ) : dot c (gS 18) = c 0 * (1) + c 1 * (0) + c 2 * (1) + c 3 * (0) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_19 (c : Fin 6 → ℤ) : dot c (gS 19) = c 0 * (1) + c 1 * (1) + c 2 * (-1) + c 3 * (0) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_20 (c : Fin 6 → ℤ) : dot c (gS 20) = c 0 * (1) + c 1 * (1) + c 2 * (0) + c 3 * (-1) + c 4 * (-1) + c 5 * (1) := rfl
private theorem dform_21 (c : Fin 6 → ℤ) : dot c (gS 21) = c 0 * (1) + c 1 * (1) + c 2 * (1) + c 3 * (0) + c 4 * (0) + c 5 * (-1) := rfl
private theorem dform_22 (c : Fin 6 → ℤ) : dot c (gS 22) = c 0 * (1) + c 1 * (2) + c 2 * (0) + c 3 * (-1) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_23 (c : Fin 6 → ℤ) : dot c (gS 23) = c 0 * (2) + c 1 * (0) + c 2 * (-1) + c 3 * (1) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_24 (c : Fin 6 → ℤ) : dot c (gS 24) = c 0 * (2) + c 1 * (0) + c 2 * (0) + c 3 * (0) + c 4 * (-2) + c 5 * (1) := rfl
private theorem dform_25 (c : Fin 6 → ℤ) : dot c (gS 25) = c 0 * (2) + c 1 * (1) + c 2 * (0) + c 3 * (0) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_26 (c : Fin 6 → ℤ) : dot c (gS 26) = c 0 * (2) + c 1 * (2) + c 2 * (0) + c 3 * (0) + c 4 * (0) + c 5 * (-1) := rfl
private theorem dform_27 (c : Fin 6 → ℤ) : dot c (gS 27) = c 0 * (3) + c 1 * (0) + c 2 * (0) + c 3 * (1) + c 4 * (-2) + c 5 * (0) := rfl
private theorem dform_28 (c : Fin 6 → ℤ) : dot c (gS 28) = c 0 * (0) + c 1 * (0) + c 2 * (0) + c 3 * (-2) + c 4 * (-2) + c 5 * (3) := rfl
private theorem dform_29 (c : Fin 6 → ℤ) : dot c (gS 29) = c 0 * (0) + c 1 * (0) + c 2 * (-1) + c 3 * (1) + c 4 * (1) + c 5 * (-1) := rfl
private theorem dform_30 (c : Fin 6 → ℤ) : dot c (gS 30) = c 0 * (0) + c 1 * (0) + c 2 * (-1) + c 3 * (-1) + c 4 * (-1) + c 5 * (2) := rfl
private theorem dform_31 (c : Fin 6 → ℤ) : dot c (gS 31) = c 0 * (0) + c 1 * (0) + c 2 * (-2) + c 3 * (0) + c 4 * (0) + c 5 * (1) := rfl
private theorem dform_32 (c : Fin 6 → ℤ) : dot c (gS 32) = c 0 * (0) + c 1 * (0) + c 2 * (-3) + c 3 * (1) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_33 (c : Fin 6 → ℤ) : dot c (gS 33) = c 0 * (0) + c 1 * (-1) + c 2 * (2) + c 3 * (0) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_34 (c : Fin 6 → ℤ) : dot c (gS 34) = c 0 * (0) + c 1 * (-1) + c 2 * (1) + c 3 * (1) + c 4 * (0) + c 5 * (-1) := rfl
private theorem dform_35 (c : Fin 6 → ℤ) : dot c (gS 35) = c 0 * (0) + c 1 * (-1) + c 2 * (0) + c 3 * (2) + c 4 * (1) + c 5 * (-2) := rfl
private theorem dform_36 (c : Fin 6 → ℤ) : dot c (gS 36) = c 0 * (0) + c 1 * (-1) + c 2 * (0) + c 3 * (0) + c 4 * (-1) + c 5 * (1) := rfl
private theorem dform_37 (c : Fin 6 → ℤ) : dot c (gS 37) = c 0 * (0) + c 1 * (-1) + c 2 * (-1) + c 3 * (1) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_38 (c : Fin 6 → ℤ) : dot c (gS 38) = c 0 * (0) + c 1 * (-2) + c 2 * (1) + c 3 * (1) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_39 (c : Fin 6 → ℤ) : dot c (gS 39) = c 0 * (0) + c 1 * (-2) + c 2 * (0) + c 3 * (2) + c 4 * (0) + c 5 * (-1) := rfl
private theorem dform_40 (c : Fin 6 → ℤ) : dot c (gS 40) = c 0 * (0) + c 1 * (-3) + c 2 * (0) + c 3 * (2) + c 4 * (-1) + c 5 * (0) := rfl
private theorem dform_41 (c : Fin 6 → ℤ) : dot c (gS 41) = c 0 * (-1) + c 1 * (1) + c 2 * (0) + c 3 * (-1) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_42 (c : Fin 6 → ℤ) : dot c (gS 42) = c 0 * (-1) + c 1 * (0) + c 2 * (2) + c 3 * (-1) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_43 (c : Fin 6 → ℤ) : dot c (gS 43) = c 0 * (-1) + c 1 * (0) + c 2 * (1) + c 3 * (0) + c 4 * (1) + c 5 * (-1) := rfl
private theorem dform_44 (c : Fin 6 → ℤ) : dot c (gS 44) = c 0 * (-1) + c 1 * (0) + c 2 * (0) + c 3 * (1) + c 4 * (2) + c 5 * (-2) := rfl
private theorem dform_45 (c : Fin 6 → ℤ) : dot c (gS 45) = c 0 * (-1) + c 1 * (0) + c 2 * (0) + c 3 * (-1) + c 4 * (0) + c 5 * (1) := rfl
private theorem dform_46 (c : Fin 6 → ℤ) : dot c (gS 46) = c 0 * (-1) + c 1 * (0) + c 2 * (-1) + c 3 * (0) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_47 (c : Fin 6 → ℤ) : dot c (gS 47) = c 0 * (-1) + c 1 * (-1) + c 2 * (1) + c 3 * (0) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_48 (c : Fin 6 → ℤ) : dot c (gS 48) = c 0 * (-1) + c 1 * (-1) + c 2 * (0) + c 3 * (1) + c 4 * (1) + c 5 * (-1) := rfl
private theorem dform_49 (c : Fin 6 → ℤ) : dot c (gS 49) = c 0 * (-1) + c 1 * (-1) + c 2 * (-1) + c 3 * (0) + c 4 * (0) + c 5 * (1) := rfl
private theorem dform_50 (c : Fin 6 → ℤ) : dot c (gS 50) = c 0 * (-1) + c 1 * (-2) + c 2 * (0) + c 3 * (1) + c 4 * (0) + c 5 * (0) := rfl
private theorem dform_51 (c : Fin 6 → ℤ) : dot c (gS 51) = c 0 * (-2) + c 1 * (0) + c 2 * (1) + c 3 * (-1) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_52 (c : Fin 6 → ℤ) : dot c (gS 52) = c 0 * (-2) + c 1 * (0) + c 2 * (0) + c 3 * (0) + c 4 * (2) + c 5 * (-1) := rfl
private theorem dform_53 (c : Fin 6 → ℤ) : dot c (gS 53) = c 0 * (-2) + c 1 * (-1) + c 2 * (0) + c 3 * (0) + c 4 * (1) + c 5 * (0) := rfl
private theorem dform_54 (c : Fin 6 → ℤ) : dot c (gS 54) = c 0 * (-2) + c 1 * (-2) + c 2 * (0) + c 3 * (0) + c 4 * (0) + c 5 * (1) := rfl
private theorem dform_55 (c : Fin 6 → ℤ) : dot c (gS 55) = c 0 * (-3) + c 1 * (0) + c 2 * (0) + c 3 * (-1) + c 4 * (2) + c 5 * (0) := rfl

private theorem cone_0 (c : Fin 6 → ℤ) (h0 : 0 < dot c (gS 0)) (h1 : 0 < dot c (gS 1)) (h2 : 0 < dot c (gS 2)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) :
    ∀ k ∈ cIdx 0, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([0, 1, 2, 3, 6, 8, 9, 15, 17, 18, 19] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_1 (c : Fin 6 → ℤ) (h0 : 0 < dot c (gS 0)) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 1, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([0, 1, 3, 6, 8, 9, 16, 17, 18, 19, 24, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_2 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h43 : 0 < dot c (gS 43)) (h44 : 0 < dot c (gS 44)) :
    ∀ k ∈ cIdx 2, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 6, 8, 9, 17, 18, 19, 24, 43, 44] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_3 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 3, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 6, 8, 9, 17, 18, 19, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_4 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h41 : 0 < dot c (gS 41)) (h42 : 0 < dot c (gS 42)) (h45 : 0 < dot c (gS 45)) (h51 : 0 < dot c (gS 51)) (h55 : 0 < dot c (gS 55)) :
    ∀ k ∈ cIdx 4, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 18, 19, 41, 42, 45, 51, 55] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_5 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h19 : 0 < dot c (gS 19)) (h42 : 0 < dot c (gS 42)) (h45 : 0 < dot c (gS 45)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 5, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 19, 42, 45, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_6 (c : Fin 6 → ℤ) (h22 : 0 < dot c (gS 22)) (h45 : 0 < dot c (gS 45)) (h47 : 0 < dot c (gS 47)) (h53 : 0 < dot c (gS 53)) :
    ∀ k ∈ cIdx 6, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([22, 45, 47, 53] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl <;> assumption

private theorem cone_7 (c : Fin 6 → ℤ) (h47 : 0 < dot c (gS 47)) (h50 : 0 < dot c (gS 50)) (h53 : 0 < dot c (gS 53)) (h54 : 0 < dot c (gS 54)) :
    ∀ k ∈ cIdx 7, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([47, 50, 53, 54] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl <;> assumption

private theorem cone_8 (c : Fin 6 → ℤ) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h41 : 0 < dot c (gS 41)) (h45 : 0 < dot c (gS 45)) (h47 : 0 < dot c (gS 47)) (h55 : 0 < dot c (gS 55)) :
    ∀ k ∈ cIdx 8, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([22, 25, 41, 45, 47, 55] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_9 (c : Fin 6 → ℤ) (h0 : 0 < dot c (gS 0)) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) :
    ∀ k ∈ cIdx 9, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([0, 1, 3, 7, 8, 9, 11, 15, 17, 18, 19, 34] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_10 (c : Fin 6 → ℤ) (h0 : 0 < dot c (gS 0)) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h34 : 0 < dot c (gS 34)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 10, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([0, 1, 3, 7, 8, 9, 11, 16, 17, 18, 19, 24, 34, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_11 (c : Fin 6 → ℤ) (h0 : 0 < dot c (gS 0)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 11, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([0, 7, 8, 11, 16, 17, 20, 22, 24, 25, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_12 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h34 : 0 < dot c (gS 34)) (h43 : 0 < dot c (gS 43)) (h44 : 0 < dot c (gS 44)) :
    ∀ k ∈ cIdx 12, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 7, 8, 9, 11, 17, 18, 19, 24, 34, 43, 44] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_13 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 13, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 7, 8, 9, 11, 17, 18, 19, 34, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_14 (c : Fin 6 → ℤ) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h44 : 0 < dot c (gS 44)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 14, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([7, 8, 11, 17, 20, 22, 24, 25, 44, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_15 (c : Fin 6 → ℤ) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h47 : 0 < dot c (gS 47)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 15, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([7, 8, 11, 17, 20, 22, 25, 47, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_16 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) (h35 : 0 < dot c (gS 35)) :
    ∀ k ∈ cIdx 16, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 11, 15, 17, 18, 19, 34, 35] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_17 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h34 : 0 < dot c (gS 34)) (h35 : 0 < dot c (gS 35)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 17, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 11, 16, 17, 18, 19, 24, 34, 35, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_18 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h34 : 0 < dot c (gS 34)) (h35 : 0 < dot c (gS 35)) (h43 : 0 < dot c (gS 43)) (h44 : 0 < dot c (gS 44)) :
    ∀ k ∈ cIdx 18, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 11, 17, 18, 19, 24, 34, 35, 43, 44] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_19 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) (h35 : 0 < dot c (gS 35)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 19, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 11, 17, 18, 19, 34, 35, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_20 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h35 : 0 < dot c (gS 35)) (h44 : 0 < dot c (gS 44)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 20, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 11, 17, 20, 22, 24, 25, 35, 44, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_21 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h35 : 0 < dot c (gS 35)) (h47 : 0 < dot c (gS 47)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 21, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 11, 17, 20, 22, 25, 35, 47, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_22 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h47 : 0 < dot c (gS 47)) (h48 : 0 < dot c (gS 48)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 22, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 11, 17, 22, 25, 47, 48, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_23 (c : Fin 6 → ℤ) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h22 : 0 < dot c (gS 22)) (h47 : 0 < dot c (gS 47)) (h53 : 0 < dot c (gS 53)) :
    ∀ k ∈ cIdx 23, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([11, 17, 22, 47, 53] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_24 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h35 : 0 < dot c (gS 35)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 24, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 11, 16, 17, 20, 22, 24, 25, 35, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_25 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) :
    ∀ k ∈ cIdx 25, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 15, 17, 18, 19, 34, 39] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_26 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 26, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 16, 17, 18, 19, 24, 34, 39, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_27 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h39 : 0 < dot c (gS 39)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 27, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 16, 17, 20, 22, 24, 25, 39, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_28 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) (h43 : 0 < dot c (gS 43)) (h44 : 0 < dot c (gS 44)) :
    ∀ k ∈ cIdx 28, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 8, 9, 17, 18, 19, 24, 34, 39, 43, 44] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_29 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h39 : 0 < dot c (gS 39)) (h44 : 0 < dot c (gS 44)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 29, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 17, 20, 22, 24, 25, 39, 44, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_30 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h17 : 0 < dot c (gS 17)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h39 : 0 < dot c (gS 39)) (h47 : 0 < dot c (gS 47)) (h48 : 0 < dot c (gS 48)) :
    ∀ k ∈ cIdx 30, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 17, 22, 24, 25, 39, 47, 48] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_31 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h17 : 0 < dot c (gS 17)) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h39 : 0 < dot c (gS 39)) (h47 : 0 < dot c (gS 47)) (h48 : 0 < dot c (gS 48)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 31, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 17, 22, 25, 39, 47, 48, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_32 (c : Fin 6 → ℤ) (h17 : 0 < dot c (gS 17)) (h22 : 0 < dot c (gS 22)) (h39 : 0 < dot c (gS 39)) (h47 : 0 < dot c (gS 47)) (h53 : 0 < dot c (gS 53)) :
    ∀ k ∈ cIdx 32, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([17, 22, 39, 47, 53] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_33 (c : Fin 6 → ℤ) (h26 : 0 < dot c (gS 26)) (h47 : 0 < dot c (gS 47)) (h50 : 0 < dot c (gS 50)) (h53 : 0 < dot c (gS 53)) :
    ∀ k ∈ cIdx 33, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([26, 47, 50, 53] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl <;> assumption

private theorem cone_34 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h47 : 0 < dot c (gS 47)) (h50 : 0 < dot c (gS 50)) :
    ∀ k ∈ cIdx 34, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 24, 25, 47, 50] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_35 (c : Fin 6 → ℤ) (h8 : 0 < dot c (gS 8)) (h25 : 0 < dot c (gS 25)) (h47 : 0 < dot c (gS 47)) (h50 : 0 < dot c (gS 50)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 35, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([8, 25, 47, 50, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_36 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h13 : 0 < dot c (gS 13)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h33 : 0 < dot c (gS 33)) (h36 : 0 < dot c (gS 36)) (h38 : 0 < dot c (gS 38)) (h40 : 0 < dot c (gS 40)) :
    ∀ k ∈ cIdx 36, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 13, 18, 19, 33, 36, 38, 40] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_37 (c : Fin 6 → ℤ) (h13 : 0 < dot c (gS 13)) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h36 : 0 < dot c (gS 36)) (h40 : 0 < dot c (gS 40)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 37, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([13, 22, 25, 36, 40, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_38 (c : Fin 6 → ℤ) (h25 : 0 < dot c (gS 25)) (h36 : 0 < dot c (gS 36)) (h47 : 0 < dot c (gS 47)) (h50 : 0 < dot c (gS 50)) :
    ∀ k ∈ cIdx 38, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([25, 36, 47, 50] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl <;> assumption

private theorem cone_39 (c : Fin 6 → ℤ) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h33 : 0 < dot c (gS 33)) (h36 : 0 < dot c (gS 36)) (h37 : 0 < dot c (gS 37)) :
    ∀ k ∈ cIdx 39, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([18, 19, 33, 36, 37] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_40 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h29 : 0 < dot c (gS 29)) :
    ∀ k ∈ cIdx 40, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 6, 8, 9, 15, 17, 18, 19, 29] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_41 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h29 : 0 < dot c (gS 29)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 41, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 6, 8, 9, 17, 18, 19, 24, 29, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_42 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h29 : 0 < dot c (gS 29)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 42, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 6, 8, 9, 17, 18, 19, 29, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_43 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h19 : 0 < dot c (gS 19)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 43, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 6, 9, 17, 19, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_44 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h29 : 0 < dot c (gS 29)) (h34 : 0 < dot c (gS 34)) :
    ∀ k ∈ cIdx 44, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 9, 11, 15, 17, 18, 19, 29, 34] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_45 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h29 : 0 < dot c (gS 29)) (h34 : 0 < dot c (gS 34)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 45, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 9, 11, 17, 18, 19, 24, 29, 34, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_46 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h29 : 0 < dot c (gS 29)) (h34 : 0 < dot c (gS 34)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 46, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 9, 11, 17, 18, 19, 29, 34, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_47 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h17 : 0 < dot c (gS 17)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 47, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 9, 11, 17, 19, 34, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_48 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h29 : 0 < dot c (gS 29)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) :
    ∀ k ∈ cIdx 48, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 9, 15, 17, 18, 19, 29, 34, 39] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_49 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h29 : 0 < dot c (gS 29)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 49, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 9, 17, 18, 19, 24, 29, 34, 39, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_50 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h29 : 0 < dot c (gS 29)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 50, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 9, 17, 18, 19, 29, 34, 39, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_51 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h9 : 0 < dot c (gS 9)) (h17 : 0 < dot c (gS 17)) (h19 : 0 < dot c (gS 19)) (h34 : 0 < dot c (gS 34)) (h39 : 0 < dot c (gS 39)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 51, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 9, 17, 19, 34, 39, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_52 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h15 : 0 < dot c (gS 15)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h37 : 0 < dot c (gS 37)) :
    ∀ k ∈ cIdx 52, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 15, 18, 19, 37] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_53 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h37 : 0 < dot c (gS 37)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 53, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 18, 19, 24, 37, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_54 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h8 : 0 < dot c (gS 8)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h37 : 0 < dot c (gS 37)) (h43 : 0 < dot c (gS 43)) (h52 : 0 < dot c (gS 52)) :
    ∀ k ∈ cIdx 54, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 8, 18, 19, 37, 43, 52] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_55 (c : Fin 6 → ℤ) (h3 : 0 < dot c (gS 3)) (h19 : 0 < dot c (gS 19)) (h37 : 0 < dot c (gS 37)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 55, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([3, 19, 37, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl <;> assumption

private theorem cone_56 (c : Fin 6 → ℤ) (h5 : 0 < dot c (gS 5)) (h9 : 0 < dot c (gS 9)) (h14 : 0 < dot c (gS 14)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h31 : 0 < dot c (gS 31)) (h32 : 0 < dot c (gS 32)) :
    ∀ k ∈ cIdx 56, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([5, 9, 14, 18, 19, 31, 32] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_57 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h14 : 0 < dot c (gS 14)) (h19 : 0 < dot c (gS 19)) (h31 : 0 < dot c (gS 31)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 57, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 14, 19, 31, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_58 (c : Fin 6 → ℤ) (h5 : 0 < dot c (gS 5)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h31 : 0 < dot c (gS 31)) (h37 : 0 < dot c (gS 37)) :
    ∀ k ∈ cIdx 58, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([5, 18, 19, 31, 37] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_59 (c : Fin 6 → ℤ) (h19 : 0 < dot c (gS 19)) (h31 : 0 < dot c (gS 31)) (h37 : 0 < dot c (gS 37)) (h46 : 0 < dot c (gS 46)) :
    ∀ k ∈ cIdx 59, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([19, 31, 37, 46] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl <;> assumption

private theorem cone_60 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h2 : 0 < dot c (gS 2)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h28 : 0 < dot c (gS 28)) :
    ∀ k ∈ cIdx 60, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 2, 3, 6, 8, 9, 15, 17, 18, 19, 28] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_61 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h28 : 0 < dot c (gS 28)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 61, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 6, 8, 9, 16, 17, 18, 19, 24, 28, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_62 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h27 : 0 < dot c (gS 27)) (h41 : 0 < dot c (gS 41)) (h42 : 0 < dot c (gS 42)) (h45 : 0 < dot c (gS 45)) (h51 : 0 < dot c (gS 51)) :
    ∀ k ∈ cIdx 62, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 18, 19, 27, 41, 42, 45, 51] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_63 (c : Fin 6 → ℤ) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h27 : 0 < dot c (gS 27)) (h41 : 0 < dot c (gS 41)) (h45 : 0 < dot c (gS 45)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 63, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([22, 25, 27, 41, 45, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_64 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h28 : 0 < dot c (gS 28)) (h34 : 0 < dot c (gS 34)) :
    ∀ k ∈ cIdx 64, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 7, 8, 9, 11, 15, 17, 18, 19, 28, 34] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_65 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h11 : 0 < dot c (gS 11)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h24 : 0 < dot c (gS 24)) (h28 : 0 < dot c (gS 28)) (h34 : 0 < dot c (gS 34)) (h43 : 0 < dot c (gS 43)) :
    ∀ k ∈ cIdx 65, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 7, 8, 9, 11, 16, 17, 18, 19, 24, 28, 34, 43] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_66 (c : Fin 6 → ℤ) (h7 : 0 < dot c (gS 7)) (h8 : 0 < dot c (gS 8)) (h11 : 0 < dot c (gS 11)) (h16 : 0 < dot c (gS 16)) (h17 : 0 < dot c (gS 17)) (h20 : 0 < dot c (gS 20)) (h22 : 0 < dot c (gS 22)) (h24 : 0 < dot c (gS 24)) (h25 : 0 < dot c (gS 25)) (h28 : 0 < dot c (gS 28)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 66, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([7, 8, 11, 16, 17, 20, 22, 24, 25, 28, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_67 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h12 : 0 < dot c (gS 12)) (h13 : 0 < dot c (gS 13)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h33 : 0 < dot c (gS 33)) (h36 : 0 < dot c (gS 36)) (h38 : 0 < dot c (gS 38)) :
    ∀ k ∈ cIdx 67, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 12, 13, 18, 19, 33, 36, 38] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_68 (c : Fin 6 → ℤ) (h12 : 0 < dot c (gS 12)) (h13 : 0 < dot c (gS 13)) (h22 : 0 < dot c (gS 22)) (h25 : 0 < dot c (gS 25)) (h36 : 0 < dot c (gS 36)) (h47 : 0 < dot c (gS 47)) :
    ∀ k ∈ cIdx 68, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([12, 13, 22, 25, 36, 47] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_69 (c : Fin 6 → ℤ) (h1 : 0 < dot c (gS 1)) (h3 : 0 < dot c (gS 3)) (h6 : 0 < dot c (gS 6)) (h8 : 0 < dot c (gS 8)) (h9 : 0 < dot c (gS 9)) (h15 : 0 < dot c (gS 15)) (h17 : 0 < dot c (gS 17)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h30 : 0 < dot c (gS 30)) :
    ∀ k ∈ cIdx 69, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([1, 3, 6, 8, 9, 15, 17, 18, 19, 30] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_70 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h23 : 0 < dot c (gS 23)) (h41 : 0 < dot c (gS 41)) (h42 : 0 < dot c (gS 42)) (h45 : 0 < dot c (gS 45)) :
    ∀ k ∈ cIdx 70, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 18, 19, 23, 41, 42, 45] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_71 (c : Fin 6 → ℤ) (h9 : 0 < dot c (gS 9)) (h10 : 0 < dot c (gS 10)) (h13 : 0 < dot c (gS 13)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h33 : 0 < dot c (gS 33)) (h36 : 0 < dot c (gS 36)) :
    ∀ k ∈ cIdx 71, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([9, 10, 13, 18, 19, 33, 36] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

private theorem cone_72 (c : Fin 6 → ℤ) (h4 : 0 < dot c (gS 4)) (h5 : 0 < dot c (gS 5)) (h9 : 0 < dot c (gS 9)) (h14 : 0 < dot c (gS 14)) (h18 : 0 < dot c (gS 18)) (h19 : 0 < dot c (gS 19)) (h31 : 0 < dot c (gS 31)) :
    ∀ k ∈ cIdx 72, 0 < dot c (gS k) := by
  intro k hk
  have hk' : k ∈ ([4, 5, 9, 14, 18, 19, 31] : List (Fin 56)) := hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk'
  rcases hk' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

set_option maxHeartbeats 4000000 in
/-- **The $73$ open Gröbner cones cover every cost off the Graver arrangement.**  A finite case split on
the signs of the $28$ Graver forms; each leaf is either inside one of the $73$ witness cones or
infeasible (closed by `omega`). -/
theorem fan_cover (c : Fin 6 → ℤ) (hoff : OffArr c) : ∃ j, ∀ k ∈ cIdx j, 0 < dot c (gS k) := by
  rcases lt_or_gt_of_ne (hoff 19) with h19 | h19
  · have he19 := dform_19 c
    have he47 := dform_47 c
    have hp47 : 0 < dot c (gS 47) := by omega
    rcases lt_or_gt_of_ne (hoff 22) with h22 | h22
    · have he22 := dform_22 c
      have he50 := dform_50 c
      have hp50 : 0 < dot c (gS 50) := by omega
      rcases lt_or_gt_of_ne (hoff 25) with h25 | h25
      · have he25 := dform_25 c
        have he53 := dform_53 c
        have hp53 : 0 < dot c (gS 53) := by omega
        rcases lt_or_gt_of_ne (hoff 26) with h26 | h26
        · have he26 := dform_26 c
          have he54 := dform_54 c
          have hp54 : 0 < dot c (gS 54) := by omega
          exact ⟨7, cone_7 c hp47 hp50 hp53 hp54⟩
        · have he26 := dform_26 c
          have hp26 : 0 < dot c (gS 26) := h26
          exact ⟨33, cone_33 c hp26 hp47 hp50 hp53⟩
      · have he25 := dform_25 c
        have hp25 : 0 < dot c (gS 25) := h25
        rcases lt_or_gt_of_ne (hoff 8) with h8 | h8
        · have he8 := dform_8 c
          have he36 := dform_36 c
          have hp36 : 0 < dot c (gS 36) := by omega
          exact ⟨38, cone_38 c hp25 hp36 hp47 hp50⟩
        · have he8 := dform_8 c
          have hp8 : 0 < dot c (gS 8) := h8
          rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
          · have he24 := dform_24 c
            have he52 := dform_52 c
            have hp52 : 0 < dot c (gS 52) := by omega
            exact ⟨35, cone_35 c hp8 hp25 hp47 hp50 hp52⟩
          · have he24 := dform_24 c
            have hp24 : 0 < dot c (gS 24) := h24
            exact ⟨34, cone_34 c hp8 hp24 hp25 hp47 hp50⟩
    · have he22 := dform_22 c
      have hp22 : 0 < dot c (gS 22) := h22
      rcases lt_or_gt_of_ne (hoff 25) with h25 | h25
      · have he25 := dform_25 c
        have he53 := dform_53 c
        have hp53 : 0 < dot c (gS 53) := by omega
        rcases lt_or_gt_of_ne (hoff 17) with h17 | h17
        · have he17 := dform_17 c
          have he45 := dform_45 c
          have hp45 : 0 < dot c (gS 45) := by omega
          exact ⟨6, cone_6 c hp22 hp45 hp47 hp53⟩
        · have he17 := dform_17 c
          have hp17 : 0 < dot c (gS 17) := h17
          rcases lt_or_gt_of_ne (hoff 11) with h11 | h11
          · have he11 := dform_11 c
            have he39 := dform_39 c
            have hp39 : 0 < dot c (gS 39) := by omega
            exact ⟨32, cone_32 c hp17 hp22 hp39 hp47 hp53⟩
          · have he11 := dform_11 c
            have hp11 : 0 < dot c (gS 11) := h11
            exact ⟨23, cone_23 c hp11 hp17 hp22 hp47 hp53⟩
      · have he25 := dform_25 c
        have hp25 : 0 < dot c (gS 25) := h25
        rcases lt_or_gt_of_ne (hoff 17) with h17 | h17
        · have he17 := dform_17 c
          have he45 := dform_45 c
          have hp45 : 0 < dot c (gS 45) := by omega
          rcases lt_or_gt_of_ne (hoff 13) with h13 | h13
          · have he13 := dform_13 c
            have he41 := dform_41 c
            have hp41 : 0 < dot c (gS 41) := by omega
            rcases lt_or_gt_of_ne (hoff 27) with h27 | h27
            · have he27 := dform_27 c
              have he55 := dform_55 c
              have hp55 : 0 < dot c (gS 55) := by omega
              exact ⟨8, cone_8 c hp22 hp25 hp41 hp45 hp47 hp55⟩
            · have he27 := dform_27 c
              have hp27 : 0 < dot c (gS 27) := h27
              exact ⟨63, cone_63 c hp22 hp25 hp27 hp41 hp45 hp47⟩
          · have he13 := dform_13 c
            have hp13 : 0 < dot c (gS 13) := h13
            rcases lt_or_gt_of_ne (hoff 8) with h8 | h8
            · have he8 := dform_8 c
              have he36 := dform_36 c
              have hp36 : 0 < dot c (gS 36) := by omega
              rcases lt_or_gt_of_ne (hoff 12) with h12 | h12
              · have he12 := dform_12 c
                have he40 := dform_40 c
                have hp40 : 0 < dot c (gS 40) := by omega
                exact ⟨37, cone_37 c hp13 hp22 hp25 hp36 hp40 hp47⟩
              · have he12 := dform_12 c
                have hp12 : 0 < dot c (gS 12) := h12
                exact ⟨68, cone_68 c hp12 hp13 hp22 hp25 hp36 hp47⟩
            · have he8 := dform_8 c
              have hp8 : 0 < dot c (gS 8) := h8
              exfalso; omega
        · have he17 := dform_17 c
          have hp17 : 0 < dot c (gS 17) := h17
          rcases lt_or_gt_of_ne (hoff 8) with h8 | h8
          · have he8 := dform_8 c
            have he36 := dform_36 c
            have hp36 : 0 < dot c (gS 36) := by omega
            rcases lt_or_gt_of_ne (hoff 13) with h13 | h13
            · have he13 := dform_13 c
              have he41 := dform_41 c
              have hp41 : 0 < dot c (gS 41) := by omega
              exfalso; omega
            · have he13 := dform_13 c
              have hp13 : 0 < dot c (gS 13) := h13
              rcases lt_or_gt_of_ne (hoff 12) with h12 | h12
              · have he12 := dform_12 c
                have he40 := dform_40 c
                have hp40 : 0 < dot c (gS 40) := by omega
                exact ⟨37, cone_37 c hp13 hp22 hp25 hp36 hp40 hp47⟩
              · have he12 := dform_12 c
                have hp12 : 0 < dot c (gS 12) := h12
                exact ⟨68, cone_68 c hp12 hp13 hp22 hp25 hp36 hp47⟩
          · have he8 := dform_8 c
            have hp8 : 0 < dot c (gS 8) := h8
            rcases lt_or_gt_of_ne (hoff 11) with h11 | h11
            · have he11 := dform_11 c
              have he39 := dform_39 c
              have hp39 : 0 < dot c (gS 39) := by omega
              rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
              · have he24 := dform_24 c
                have he52 := dform_52 c
                have hp52 : 0 < dot c (gS 52) := by omega
                rcases lt_or_gt_of_ne (hoff 20) with h20 | h20
                · have he20 := dform_20 c
                  have he48 := dform_48 c
                  have hp48 : 0 < dot c (gS 48) := by omega
                  exact ⟨31, cone_31 c hp8 hp17 hp22 hp25 hp39 hp47 hp48 hp52⟩
                · have he20 := dform_20 c
                  have hp20 : 0 < dot c (gS 20) := h20
                  exfalso; omega
              · have he24 := dform_24 c
                have hp24 : 0 < dot c (gS 24) := h24
                rcases lt_or_gt_of_ne (hoff 20) with h20 | h20
                · have he20 := dform_20 c
                  have he48 := dform_48 c
                  have hp48 : 0 < dot c (gS 48) := by omega
                  exact ⟨30, cone_30 c hp8 hp17 hp22 hp24 hp25 hp39 hp47 hp48⟩
                · have he20 := dform_20 c
                  have hp20 : 0 < dot c (gS 20) := h20
                  rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                  · have he16 := dform_16 c
                    have he44 := dform_44 c
                    have hp44 : 0 < dot c (gS 44) := by omega
                    exact ⟨29, cone_29 c hp8 hp17 hp20 hp22 hp24 hp25 hp39 hp44 hp47⟩
                  · have he16 := dform_16 c
                    have hp16 : 0 < dot c (gS 16) := h16
                    exact ⟨27, cone_27 c hp8 hp16 hp17 hp20 hp22 hp24 hp25 hp39 hp47⟩
            · have he11 := dform_11 c
              have hp11 : 0 < dot c (gS 11) := h11
              rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
              · have he24 := dform_24 c
                have he52 := dform_52 c
                have hp52 : 0 < dot c (gS 52) := by omega
                rcases lt_or_gt_of_ne (hoff 20) with h20 | h20
                · have he20 := dform_20 c
                  have he48 := dform_48 c
                  have hp48 : 0 < dot c (gS 48) := by omega
                  exact ⟨22, cone_22 c hp8 hp11 hp17 hp22 hp25 hp47 hp48 hp52⟩
                · have he20 := dform_20 c
                  have hp20 : 0 < dot c (gS 20) := h20
                  rcases lt_or_gt_of_ne (hoff 7) with h7 | h7
                  · have he7 := dform_7 c
                    have he35 := dform_35 c
                    have hp35 : 0 < dot c (gS 35) := by omega
                    exact ⟨21, cone_21 c hp8 hp11 hp17 hp20 hp22 hp25 hp35 hp47 hp52⟩
                  · have he7 := dform_7 c
                    have hp7 : 0 < dot c (gS 7) := h7
                    exact ⟨15, cone_15 c hp7 hp8 hp11 hp17 hp20 hp22 hp25 hp47 hp52⟩
              · have he24 := dform_24 c
                have hp24 : 0 < dot c (gS 24) := h24
                rcases lt_or_gt_of_ne (hoff 7) with h7 | h7
                · have he7 := dform_7 c
                  have he35 := dform_35 c
                  have hp35 : 0 < dot c (gS 35) := by omega
                  rcases lt_or_gt_of_ne (hoff 20) with h20 | h20
                  · have he20 := dform_20 c
                    have he48 := dform_48 c
                    have hp48 : 0 < dot c (gS 48) := by omega
                    exfalso; omega
                  · have he20 := dform_20 c
                    have hp20 : 0 < dot c (gS 20) := h20
                    rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                    · have he16 := dform_16 c
                      have he44 := dform_44 c
                      have hp44 : 0 < dot c (gS 44) := by omega
                      exact ⟨20, cone_20 c hp8 hp11 hp17 hp20 hp22 hp24 hp25 hp35 hp44 hp47⟩
                    · have he16 := dform_16 c
                      have hp16 : 0 < dot c (gS 16) := h16
                      exact ⟨24, cone_24 c hp8 hp11 hp16 hp17 hp20 hp22 hp24 hp25 hp35 hp47⟩
                · have he7 := dform_7 c
                  have hp7 : 0 < dot c (gS 7) := h7
                  rcases lt_or_gt_of_ne (hoff 20) with h20 | h20
                  · have he20 := dform_20 c
                    have he48 := dform_48 c
                    have hp48 : 0 < dot c (gS 48) := by omega
                    exfalso; omega
                  · have he20 := dform_20 c
                    have hp20 : 0 < dot c (gS 20) := h20
                    rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                    · have he16 := dform_16 c
                      have he44 := dform_44 c
                      have hp44 : 0 < dot c (gS 44) := by omega
                      exact ⟨14, cone_14 c hp7 hp8 hp11 hp17 hp20 hp22 hp24 hp25 hp44 hp47⟩
                    · have he16 := dform_16 c
                      have hp16 : 0 < dot c (gS 16) := h16
                      rcases lt_or_gt_of_ne (hoff 0) with h0 | h0
                      · have he0 := dform_0 c
                        have he28 := dform_28 c
                        have hp28 : 0 < dot c (gS 28) := by omega
                        exact ⟨66, cone_66 c hp7 hp8 hp11 hp16 hp17 hp20 hp22 hp24 hp25 hp28 hp47⟩
                      · have he0 := dform_0 c
                        have hp0 : 0 < dot c (gS 0) := h0
                        exact ⟨11, cone_11 c hp0 hp7 hp8 hp11 hp16 hp17 hp20 hp22 hp24 hp25 hp47⟩
  · have he19 := dform_19 c
    have hp19 : 0 < dot c (gS 19) := h19
    rcases lt_or_gt_of_ne (hoff 18) with h18 | h18
    · have he18 := dform_18 c
      have he46 := dform_46 c
      have hp46 : 0 < dot c (gS 46) := by omega
      rcases lt_or_gt_of_ne (hoff 9) with h9 | h9
      · have he9 := dform_9 c
        have he37 := dform_37 c
        have hp37 : 0 < dot c (gS 37) := by omega
        rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
        · have he3 := dform_3 c
          have he31 := dform_31 c
          have hp31 : 0 < dot c (gS 31) := by omega
          exact ⟨59, cone_59 c hp19 hp31 hp37 hp46⟩
        · have he3 := dform_3 c
          have hp3 : 0 < dot c (gS 3) := h3
          exact ⟨55, cone_55 c hp3 hp19 hp37 hp46⟩
      · have he9 := dform_9 c
        have hp9 : 0 < dot c (gS 9) := h9
        rcases lt_or_gt_of_ne (hoff 17) with h17 | h17
        · have he17 := dform_17 c
          have he45 := dform_45 c
          have hp45 : 0 < dot c (gS 45) := by omega
          rcases lt_or_gt_of_ne (hoff 14) with h14 | h14
          · have he14 := dform_14 c
            have he42 := dform_42 c
            have hp42 : 0 < dot c (gS 42) := by omega
            exact ⟨5, cone_5 c hp9 hp19 hp42 hp45 hp46⟩
          · have he14 := dform_14 c
            have hp14 : 0 < dot c (gS 14) := h14
            rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
            · have he3 := dform_3 c
              have he31 := dform_31 c
              have hp31 : 0 < dot c (gS 31) := by omega
              exact ⟨57, cone_57 c hp9 hp14 hp19 hp31 hp46⟩
            · have he3 := dform_3 c
              have hp3 : 0 < dot c (gS 3) := h3
              exfalso; omega
        · have he17 := dform_17 c
          have hp17 : 0 < dot c (gS 17) := h17
          rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
          · have he3 := dform_3 c
            have he31 := dform_31 c
            have hp31 : 0 < dot c (gS 31) := by omega
            rcases lt_or_gt_of_ne (hoff 14) with h14 | h14
            · have he14 := dform_14 c
              have he42 := dform_42 c
              have hp42 : 0 < dot c (gS 42) := by omega
              exfalso; omega
            · have he14 := dform_14 c
              have hp14 : 0 < dot c (gS 14) := h14
              exact ⟨57, cone_57 c hp9 hp14 hp19 hp31 hp46⟩
          · have he3 := dform_3 c
            have hp3 : 0 < dot c (gS 3) := h3
            rcases lt_or_gt_of_ne (hoff 6) with h6 | h6
            · have he6 := dform_6 c
              have he34 := dform_34 c
              have hp34 : 0 < dot c (gS 34) := by omega
              rcases lt_or_gt_of_ne (hoff 11) with h11 | h11
              · have he11 := dform_11 c
                have he39 := dform_39 c
                have hp39 : 0 < dot c (gS 39) := by omega
                exact ⟨51, cone_51 c hp3 hp9 hp17 hp19 hp34 hp39 hp46⟩
              · have he11 := dform_11 c
                have hp11 : 0 < dot c (gS 11) := h11
                exact ⟨47, cone_47 c hp3 hp9 hp11 hp17 hp19 hp34 hp46⟩
            · have he6 := dform_6 c
              have hp6 : 0 < dot c (gS 6) := h6
              exact ⟨43, cone_43 c hp3 hp6 hp9 hp17 hp19 hp46⟩
    · have he18 := dform_18 c
      have hp18 : 0 < dot c (gS 18) := h18
      rcases lt_or_gt_of_ne (hoff 9) with h9 | h9
      · have he9 := dform_9 c
        have he37 := dform_37 c
        have hp37 : 0 < dot c (gS 37) := by omega
        rcases lt_or_gt_of_ne (hoff 8) with h8 | h8
        · have he8 := dform_8 c
          have he36 := dform_36 c
          have hp36 : 0 < dot c (gS 36) := by omega
          rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
          · have he5 := dform_5 c
            have he33 := dform_33 c
            have hp33 : 0 < dot c (gS 33) := by omega
            exact ⟨39, cone_39 c hp18 hp19 hp33 hp36 hp37⟩
          · have he5 := dform_5 c
            have hp5 : 0 < dot c (gS 5) := h5
            rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
            · have he3 := dform_3 c
              have he31 := dform_31 c
              have hp31 : 0 < dot c (gS 31) := by omega
              exact ⟨58, cone_58 c hp5 hp18 hp19 hp31 hp37⟩
            · have he3 := dform_3 c
              have hp3 : 0 < dot c (gS 3) := h3
              exfalso; omega
        · have he8 := dform_8 c
          have hp8 : 0 < dot c (gS 8) := h8
          rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
          · have he3 := dform_3 c
            have he31 := dform_31 c
            have hp31 : 0 < dot c (gS 31) := by omega
            rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
            · have he5 := dform_5 c
              have he33 := dform_33 c
              have hp33 : 0 < dot c (gS 33) := by omega
              exfalso; omega
            · have he5 := dform_5 c
              have hp5 : 0 < dot c (gS 5) := h5
              exact ⟨58, cone_58 c hp5 hp18 hp19 hp31 hp37⟩
          · have he3 := dform_3 c
            have hp3 : 0 < dot c (gS 3) := h3
            rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
            · have he15 := dform_15 c
              have he43 := dform_43 c
              have hp43 : 0 < dot c (gS 43) := by omega
              rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
              · have he24 := dform_24 c
                have he52 := dform_52 c
                have hp52 : 0 < dot c (gS 52) := by omega
                exact ⟨54, cone_54 c hp3 hp8 hp18 hp19 hp37 hp43 hp52⟩
              · have he24 := dform_24 c
                have hp24 : 0 < dot c (gS 24) := h24
                exact ⟨53, cone_53 c hp3 hp8 hp18 hp19 hp24 hp37 hp43⟩
            · have he15 := dform_15 c
              have hp15 : 0 < dot c (gS 15) := h15
              exact ⟨52, cone_52 c hp3 hp8 hp15 hp18 hp19 hp37⟩
      · have he9 := dform_9 c
        have hp9 : 0 < dot c (gS 9) := h9
        rcases lt_or_gt_of_ne (hoff 17) with h17 | h17
        · have he17 := dform_17 c
          have he45 := dform_45 c
          have hp45 : 0 < dot c (gS 45) := by omega
          rcases lt_or_gt_of_ne (hoff 13) with h13 | h13
          · have he13 := dform_13 c
            have he41 := dform_41 c
            have hp41 : 0 < dot c (gS 41) := by omega
            rcases lt_or_gt_of_ne (hoff 14) with h14 | h14
            · have he14 := dform_14 c
              have he42 := dform_42 c
              have hp42 : 0 < dot c (gS 42) := by omega
              rcases lt_or_gt_of_ne (hoff 23) with h23 | h23
              · have he23 := dform_23 c
                have he51 := dform_51 c
                have hp51 : 0 < dot c (gS 51) := by omega
                rcases lt_or_gt_of_ne (hoff 27) with h27 | h27
                · have he27 := dform_27 c
                  have he55 := dform_55 c
                  have hp55 : 0 < dot c (gS 55) := by omega
                  exact ⟨4, cone_4 c hp9 hp18 hp19 hp41 hp42 hp45 hp51 hp55⟩
                · have he27 := dform_27 c
                  have hp27 : 0 < dot c (gS 27) := h27
                  exact ⟨62, cone_62 c hp9 hp18 hp19 hp27 hp41 hp42 hp45 hp51⟩
              · have he23 := dform_23 c
                have hp23 : 0 < dot c (gS 23) := h23
                exact ⟨70, cone_70 c hp9 hp18 hp19 hp23 hp41 hp42 hp45⟩
            · have he14 := dform_14 c
              have hp14 : 0 < dot c (gS 14) := h14
              rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
              · have he3 := dform_3 c
                have he31 := dform_31 c
                have hp31 : 0 < dot c (gS 31) := by omega
                rcases lt_or_gt_of_ne (hoff 4) with h4 | h4
                · have he4 := dform_4 c
                  have he32 := dform_32 c
                  have hp32 : 0 < dot c (gS 32) := by omega
                  rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
                  · have he5 := dform_5 c
                    have he33 := dform_33 c
                    have hp33 : 0 < dot c (gS 33) := by omega
                    exfalso; omega
                  · have he5 := dform_5 c
                    have hp5 : 0 < dot c (gS 5) := h5
                    exact ⟨56, cone_56 c hp5 hp9 hp14 hp18 hp19 hp31 hp32⟩
                · have he4 := dform_4 c
                  have hp4 : 0 < dot c (gS 4) := h4
                  rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
                  · have he5 := dform_5 c
                    have he33 := dform_33 c
                    have hp33 : 0 < dot c (gS 33) := by omega
                    exfalso; omega
                  · have he5 := dform_5 c
                    have hp5 : 0 < dot c (gS 5) := h5
                    exact ⟨72, cone_72 c hp4 hp5 hp9 hp14 hp18 hp19 hp31⟩
              · have he3 := dform_3 c
                have hp3 : 0 < dot c (gS 3) := h3
                exfalso; omega
          · have he13 := dform_13 c
            have hp13 : 0 < dot c (gS 13) := h13
            rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
            · have he5 := dform_5 c
              have he33 := dform_33 c
              have hp33 : 0 < dot c (gS 33) := by omega
              rcases lt_or_gt_of_ne (hoff 8) with h8 | h8
              · have he8 := dform_8 c
                have he36 := dform_36 c
                have hp36 : 0 < dot c (gS 36) := by omega
                rcases lt_or_gt_of_ne (hoff 10) with h10 | h10
                · have he10 := dform_10 c
                  have he38 := dform_38 c
                  have hp38 : 0 < dot c (gS 38) := by omega
                  rcases lt_or_gt_of_ne (hoff 12) with h12 | h12
                  · have he12 := dform_12 c
                    have he40 := dform_40 c
                    have hp40 : 0 < dot c (gS 40) := by omega
                    exact ⟨36, cone_36 c hp9 hp13 hp18 hp19 hp33 hp36 hp38 hp40⟩
                  · have he12 := dform_12 c
                    have hp12 : 0 < dot c (gS 12) := h12
                    exact ⟨67, cone_67 c hp9 hp12 hp13 hp18 hp19 hp33 hp36 hp38⟩
                · have he10 := dform_10 c
                  have hp10 : 0 < dot c (gS 10) := h10
                  exact ⟨71, cone_71 c hp9 hp10 hp13 hp18 hp19 hp33 hp36⟩
              · have he8 := dform_8 c
                have hp8 : 0 < dot c (gS 8) := h8
                exfalso; omega
            · have he5 := dform_5 c
              have hp5 : 0 < dot c (gS 5) := h5
              rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
              · have he3 := dform_3 c
                have he31 := dform_31 c
                have hp31 : 0 < dot c (gS 31) := by omega
                rcases lt_or_gt_of_ne (hoff 14) with h14 | h14
                · have he14 := dform_14 c
                  have he42 := dform_42 c
                  have hp42 : 0 < dot c (gS 42) := by omega
                  exfalso; omega
                · have he14 := dform_14 c
                  have hp14 : 0 < dot c (gS 14) := h14
                  rcases lt_or_gt_of_ne (hoff 4) with h4 | h4
                  · have he4 := dform_4 c
                    have he32 := dform_32 c
                    have hp32 : 0 < dot c (gS 32) := by omega
                    exact ⟨56, cone_56 c hp5 hp9 hp14 hp18 hp19 hp31 hp32⟩
                  · have he4 := dform_4 c
                    have hp4 : 0 < dot c (gS 4) := h4
                    exact ⟨72, cone_72 c hp4 hp5 hp9 hp14 hp18 hp19 hp31⟩
              · have he3 := dform_3 c
                have hp3 : 0 < dot c (gS 3) := h3
                exfalso; omega
        · have he17 := dform_17 c
          have hp17 : 0 < dot c (gS 17) := h17
          rcases lt_or_gt_of_ne (hoff 8) with h8 | h8
          · have he8 := dform_8 c
            have he36 := dform_36 c
            have hp36 : 0 < dot c (gS 36) := by omega
            rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
            · have he5 := dform_5 c
              have he33 := dform_33 c
              have hp33 : 0 < dot c (gS 33) := by omega
              rcases lt_or_gt_of_ne (hoff 13) with h13 | h13
              · have he13 := dform_13 c
                have he41 := dform_41 c
                have hp41 : 0 < dot c (gS 41) := by omega
                exfalso; omega
              · have he13 := dform_13 c
                have hp13 : 0 < dot c (gS 13) := h13
                rcases lt_or_gt_of_ne (hoff 10) with h10 | h10
                · have he10 := dform_10 c
                  have he38 := dform_38 c
                  have hp38 : 0 < dot c (gS 38) := by omega
                  rcases lt_or_gt_of_ne (hoff 12) with h12 | h12
                  · have he12 := dform_12 c
                    have he40 := dform_40 c
                    have hp40 : 0 < dot c (gS 40) := by omega
                    exact ⟨36, cone_36 c hp9 hp13 hp18 hp19 hp33 hp36 hp38 hp40⟩
                  · have he12 := dform_12 c
                    have hp12 : 0 < dot c (gS 12) := h12
                    exact ⟨67, cone_67 c hp9 hp12 hp13 hp18 hp19 hp33 hp36 hp38⟩
                · have he10 := dform_10 c
                  have hp10 : 0 < dot c (gS 10) := h10
                  exact ⟨71, cone_71 c hp9 hp10 hp13 hp18 hp19 hp33 hp36⟩
            · have he5 := dform_5 c
              have hp5 : 0 < dot c (gS 5) := h5
              rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
              · have he3 := dform_3 c
                have he31 := dform_31 c
                have hp31 : 0 < dot c (gS 31) := by omega
                rcases lt_or_gt_of_ne (hoff 14) with h14 | h14
                · have he14 := dform_14 c
                  have he42 := dform_42 c
                  have hp42 : 0 < dot c (gS 42) := by omega
                  exfalso; omega
                · have he14 := dform_14 c
                  have hp14 : 0 < dot c (gS 14) := h14
                  rcases lt_or_gt_of_ne (hoff 4) with h4 | h4
                  · have he4 := dform_4 c
                    have he32 := dform_32 c
                    have hp32 : 0 < dot c (gS 32) := by omega
                    exact ⟨56, cone_56 c hp5 hp9 hp14 hp18 hp19 hp31 hp32⟩
                  · have he4 := dform_4 c
                    have hp4 : 0 < dot c (gS 4) := h4
                    exact ⟨72, cone_72 c hp4 hp5 hp9 hp14 hp18 hp19 hp31⟩
              · have he3 := dform_3 c
                have hp3 : 0 < dot c (gS 3) := h3
                exfalso; omega
          · have he8 := dform_8 c
            have hp8 : 0 < dot c (gS 8) := h8
            rcases lt_or_gt_of_ne (hoff 3) with h3 | h3
            · have he3 := dform_3 c
              have he31 := dform_31 c
              have hp31 : 0 < dot c (gS 31) := by omega
              rcases lt_or_gt_of_ne (hoff 14) with h14 | h14
              · have he14 := dform_14 c
                have he42 := dform_42 c
                have hp42 : 0 < dot c (gS 42) := by omega
                exfalso; omega
              · have he14 := dform_14 c
                have hp14 : 0 < dot c (gS 14) := h14
                rcases lt_or_gt_of_ne (hoff 4) with h4 | h4
                · have he4 := dform_4 c
                  have he32 := dform_32 c
                  have hp32 : 0 < dot c (gS 32) := by omega
                  rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
                  · have he5 := dform_5 c
                    have he33 := dform_33 c
                    have hp33 : 0 < dot c (gS 33) := by omega
                    exfalso; omega
                  · have he5 := dform_5 c
                    have hp5 : 0 < dot c (gS 5) := h5
                    exact ⟨56, cone_56 c hp5 hp9 hp14 hp18 hp19 hp31 hp32⟩
                · have he4 := dform_4 c
                  have hp4 : 0 < dot c (gS 4) := h4
                  rcases lt_or_gt_of_ne (hoff 5) with h5 | h5
                  · have he5 := dform_5 c
                    have he33 := dform_33 c
                    have hp33 : 0 < dot c (gS 33) := by omega
                    exfalso; omega
                  · have he5 := dform_5 c
                    have hp5 : 0 < dot c (gS 5) := h5
                    exact ⟨72, cone_72 c hp4 hp5 hp9 hp14 hp18 hp19 hp31⟩
            · have he3 := dform_3 c
              have hp3 : 0 < dot c (gS 3) := h3
              rcases lt_or_gt_of_ne (hoff 6) with h6 | h6
              · have he6 := dform_6 c
                have he34 := dform_34 c
                have hp34 : 0 < dot c (gS 34) := by omega
                rcases lt_or_gt_of_ne (hoff 11) with h11 | h11
                · have he11 := dform_11 c
                  have he39 := dform_39 c
                  have hp39 : 0 < dot c (gS 39) := by omega
                  rcases lt_or_gt_of_ne (hoff 1) with h1 | h1
                  · have he1 := dform_1 c
                    have he29 := dform_29 c
                    have hp29 : 0 < dot c (gS 29) := by omega
                    rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                    · have he15 := dform_15 c
                      have he43 := dform_43 c
                      have hp43 : 0 < dot c (gS 43) := by omega
                      rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                      · have he24 := dform_24 c
                        have he52 := dform_52 c
                        have hp52 : 0 < dot c (gS 52) := by omega
                        exact ⟨50, cone_50 c hp3 hp8 hp9 hp17 hp18 hp19 hp29 hp34 hp39 hp43 hp52⟩
                      · have he24 := dform_24 c
                        have hp24 : 0 < dot c (gS 24) := h24
                        exact ⟨49, cone_49 c hp3 hp8 hp9 hp17 hp18 hp19 hp24 hp29 hp34 hp39 hp43⟩
                    · have he15 := dform_15 c
                      have hp15 : 0 < dot c (gS 15) := h15
                      exact ⟨48, cone_48 c hp3 hp8 hp9 hp15 hp17 hp18 hp19 hp29 hp34 hp39⟩
                  · have he1 := dform_1 c
                    have hp1 : 0 < dot c (gS 1) := h1
                    rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                    · have he15 := dform_15 c
                      have he43 := dform_43 c
                      have hp43 : 0 < dot c (gS 43) := by omega
                      rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                      · have he24 := dform_24 c
                        have he52 := dform_52 c
                        have hp52 : 0 < dot c (gS 52) := by omega
                        exfalso; omega
                      · have he24 := dform_24 c
                        have hp24 : 0 < dot c (gS 24) := h24
                        rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                        · have he16 := dform_16 c
                          have he44 := dform_44 c
                          have hp44 : 0 < dot c (gS 44) := by omega
                          exact ⟨28, cone_28 c hp1 hp3 hp8 hp9 hp17 hp18 hp19 hp24 hp34 hp39 hp43 hp44⟩
                        · have he16 := dform_16 c
                          have hp16 : 0 < dot c (gS 16) := h16
                          exact ⟨26, cone_26 c hp1 hp3 hp8 hp9 hp16 hp17 hp18 hp19 hp24 hp34 hp39 hp43⟩
                    · have he15 := dform_15 c
                      have hp15 : 0 < dot c (gS 15) := h15
                      exact ⟨25, cone_25 c hp1 hp3 hp8 hp9 hp15 hp17 hp18 hp19 hp34 hp39⟩
                · have he11 := dform_11 c
                  have hp11 : 0 < dot c (gS 11) := h11
                  rcases lt_or_gt_of_ne (hoff 1) with h1 | h1
                  · have he1 := dform_1 c
                    have he29 := dform_29 c
                    have hp29 : 0 < dot c (gS 29) := by omega
                    rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                    · have he15 := dform_15 c
                      have he43 := dform_43 c
                      have hp43 : 0 < dot c (gS 43) := by omega
                      rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                      · have he24 := dform_24 c
                        have he52 := dform_52 c
                        have hp52 : 0 < dot c (gS 52) := by omega
                        exact ⟨46, cone_46 c hp3 hp8 hp9 hp11 hp17 hp18 hp19 hp29 hp34 hp43 hp52⟩
                      · have he24 := dform_24 c
                        have hp24 : 0 < dot c (gS 24) := h24
                        exact ⟨45, cone_45 c hp3 hp8 hp9 hp11 hp17 hp18 hp19 hp24 hp29 hp34 hp43⟩
                    · have he15 := dform_15 c
                      have hp15 : 0 < dot c (gS 15) := h15
                      exact ⟨44, cone_44 c hp3 hp8 hp9 hp11 hp15 hp17 hp18 hp19 hp29 hp34⟩
                  · have he1 := dform_1 c
                    have hp1 : 0 < dot c (gS 1) := h1
                    rcases lt_or_gt_of_ne (hoff 7) with h7 | h7
                    · have he7 := dform_7 c
                      have he35 := dform_35 c
                      have hp35 : 0 < dot c (gS 35) := by omega
                      rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                      · have he15 := dform_15 c
                        have he43 := dform_43 c
                        have hp43 : 0 < dot c (gS 43) := by omega
                        rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                        · have he24 := dform_24 c
                          have he52 := dform_52 c
                          have hp52 : 0 < dot c (gS 52) := by omega
                          exact ⟨19, cone_19 c hp1 hp3 hp8 hp9 hp11 hp17 hp18 hp19 hp34 hp35 hp43 hp52⟩
                        · have he24 := dform_24 c
                          have hp24 : 0 < dot c (gS 24) := h24
                          rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                          · have he16 := dform_16 c
                            have he44 := dform_44 c
                            have hp44 : 0 < dot c (gS 44) := by omega
                            exact ⟨18, cone_18 c hp1 hp3 hp8 hp9 hp11 hp17 hp18 hp19 hp24 hp34 hp35 hp43 hp44⟩
                          · have he16 := dform_16 c
                            have hp16 : 0 < dot c (gS 16) := h16
                            exact ⟨17, cone_17 c hp1 hp3 hp8 hp9 hp11 hp16 hp17 hp18 hp19 hp24 hp34 hp35 hp43⟩
                      · have he15 := dform_15 c
                        have hp15 : 0 < dot c (gS 15) := h15
                        exact ⟨16, cone_16 c hp1 hp3 hp8 hp9 hp11 hp15 hp17 hp18 hp19 hp34 hp35⟩
                    · have he7 := dform_7 c
                      have hp7 : 0 < dot c (gS 7) := h7
                      rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                      · have he15 := dform_15 c
                        have he43 := dform_43 c
                        have hp43 : 0 < dot c (gS 43) := by omega
                        rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                        · have he24 := dform_24 c
                          have he52 := dform_52 c
                          have hp52 : 0 < dot c (gS 52) := by omega
                          exact ⟨13, cone_13 c hp1 hp3 hp7 hp8 hp9 hp11 hp17 hp18 hp19 hp34 hp43 hp52⟩
                        · have he24 := dform_24 c
                          have hp24 : 0 < dot c (gS 24) := h24
                          rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                          · have he16 := dform_16 c
                            have he44 := dform_44 c
                            have hp44 : 0 < dot c (gS 44) := by omega
                            exact ⟨12, cone_12 c hp1 hp3 hp7 hp8 hp9 hp11 hp17 hp18 hp19 hp24 hp34 hp43 hp44⟩
                          · have he16 := dform_16 c
                            have hp16 : 0 < dot c (gS 16) := h16
                            rcases lt_or_gt_of_ne (hoff 0) with h0 | h0
                            · have he0 := dform_0 c
                              have he28 := dform_28 c
                              have hp28 : 0 < dot c (gS 28) := by omega
                              exact ⟨65, cone_65 c hp1 hp3 hp7 hp8 hp9 hp11 hp16 hp17 hp18 hp19 hp24 hp28 hp34 hp43⟩
                            · have he0 := dform_0 c
                              have hp0 : 0 < dot c (gS 0) := h0
                              exact ⟨10, cone_10 c hp0 hp1 hp3 hp7 hp8 hp9 hp11 hp16 hp17 hp18 hp19 hp24 hp34 hp43⟩
                      · have he15 := dform_15 c
                        have hp15 : 0 < dot c (gS 15) := h15
                        rcases lt_or_gt_of_ne (hoff 0) with h0 | h0
                        · have he0 := dform_0 c
                          have he28 := dform_28 c
                          have hp28 : 0 < dot c (gS 28) := by omega
                          exact ⟨64, cone_64 c hp1 hp3 hp7 hp8 hp9 hp11 hp15 hp17 hp18 hp19 hp28 hp34⟩
                        · have he0 := dform_0 c
                          have hp0 : 0 < dot c (gS 0) := h0
                          exact ⟨9, cone_9 c hp0 hp1 hp3 hp7 hp8 hp9 hp11 hp15 hp17 hp18 hp19 hp34⟩
              · have he6 := dform_6 c
                have hp6 : 0 < dot c (gS 6) := h6
                rcases lt_or_gt_of_ne (hoff 1) with h1 | h1
                · have he1 := dform_1 c
                  have he29 := dform_29 c
                  have hp29 : 0 < dot c (gS 29) := by omega
                  rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                  · have he15 := dform_15 c
                    have he43 := dform_43 c
                    have hp43 : 0 < dot c (gS 43) := by omega
                    rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                    · have he24 := dform_24 c
                      have he52 := dform_52 c
                      have hp52 : 0 < dot c (gS 52) := by omega
                      exact ⟨42, cone_42 c hp3 hp6 hp8 hp9 hp17 hp18 hp19 hp29 hp43 hp52⟩
                    · have he24 := dform_24 c
                      have hp24 : 0 < dot c (gS 24) := h24
                      exact ⟨41, cone_41 c hp3 hp6 hp8 hp9 hp17 hp18 hp19 hp24 hp29 hp43⟩
                  · have he15 := dform_15 c
                    have hp15 : 0 < dot c (gS 15) := h15
                    exact ⟨40, cone_40 c hp3 hp6 hp8 hp9 hp15 hp17 hp18 hp19 hp29⟩
                · have he1 := dform_1 c
                  have hp1 : 0 < dot c (gS 1) := h1
                  rcases lt_or_gt_of_ne (hoff 15) with h15 | h15
                  · have he15 := dform_15 c
                    have he43 := dform_43 c
                    have hp43 : 0 < dot c (gS 43) := by omega
                    rcases lt_or_gt_of_ne (hoff 24) with h24 | h24
                    · have he24 := dform_24 c
                      have he52 := dform_52 c
                      have hp52 : 0 < dot c (gS 52) := by omega
                      exact ⟨3, cone_3 c hp1 hp3 hp6 hp8 hp9 hp17 hp18 hp19 hp43 hp52⟩
                    · have he24 := dform_24 c
                      have hp24 : 0 < dot c (gS 24) := h24
                      rcases lt_or_gt_of_ne (hoff 16) with h16 | h16
                      · have he16 := dform_16 c
                        have he44 := dform_44 c
                        have hp44 : 0 < dot c (gS 44) := by omega
                        exact ⟨2, cone_2 c hp1 hp3 hp6 hp8 hp9 hp17 hp18 hp19 hp24 hp43 hp44⟩
                      · have he16 := dform_16 c
                        have hp16 : 0 < dot c (gS 16) := h16
                        rcases lt_or_gt_of_ne (hoff 0) with h0 | h0
                        · have he0 := dform_0 c
                          have he28 := dform_28 c
                          have hp28 : 0 < dot c (gS 28) := by omega
                          exact ⟨61, cone_61 c hp1 hp3 hp6 hp8 hp9 hp16 hp17 hp18 hp19 hp24 hp28 hp43⟩
                        · have he0 := dform_0 c
                          have hp0 : 0 < dot c (gS 0) := h0
                          exact ⟨1, cone_1 c hp0 hp1 hp3 hp6 hp8 hp9 hp16 hp17 hp18 hp19 hp24 hp43⟩
                  · have he15 := dform_15 c
                    have hp15 : 0 < dot c (gS 15) := h15
                    rcases lt_or_gt_of_ne (hoff 2) with h2 | h2
                    · have he2 := dform_2 c
                      have he30 := dform_30 c
                      have hp30 : 0 < dot c (gS 30) := by omega
                      exact ⟨69, cone_69 c hp1 hp3 hp6 hp8 hp9 hp15 hp17 hp18 hp19 hp30⟩
                    · have he2 := dform_2 c
                      have hp2 : 0 < dot c (gS 2) := h2
                      rcases lt_or_gt_of_ne (hoff 0) with h0 | h0
                      · have he0 := dform_0 c
                        have he28 := dform_28 c
                        have hp28 : 0 < dot c (gS 28) := by omega
                        exact ⟨60, cone_60 c hp1 hp2 hp3 hp6 hp8 hp9 hp15 hp17 hp18 hp19 hp28⟩
                      · have he0 := dform_0 c
                        have hp0 : 0 < dot c (gS 0) := h0
                        exact ⟨0, cone_0 c hp0 hp1 hp2 hp3 hp6 hp8 hp9 hp15 hp17 hp18 hp19⟩

/-- The reduced Gröbner basis of `I_{A₀}` for the cost `c`, as a set of exponent vectors. -/
def rgbSet (c : Fin 6 → ℤ) : Set (Fin 6 → ℤ) := {g | InRGB c g}

theorem rgbSet_cc (j : Fin 73) : rgbSet (cc j) = {g | ∃ k ∈ cIdx j, g = gS k} := by
  ext g
  constructor
  · intro h
    have hG := inRGB_isGraver (generic_of_offArr (cc_offArr j)) h
    obtain ⟨k, rfl⟩ := (isGraver_iff _).1 hG
    exact ⟨k, (rgb_spec j k).1 ((inRGB_gS_iff' _ _).1 h), rfl⟩
  · rintro ⟨k, hk, rfl⟩
    exact (inRGB_gS_iff' _ _).2 ((rgb_spec j k).2 hk)

theorem cIdx_distinct : ∀ j j' : Fin 73, (∀ k : Fin 56, k ∈ cIdx j ↔ k ∈ cIdx j') → j = j' := by
  decide +kernel

theorem rgbSet_cc_injective : Function.Injective fun j => rgbSet (cc j) := by
  intro j j' h
  apply cIdx_distinct
  intro k
  have hm : gS k ∈ rgbSet (cc j) ↔ gS k ∈ rgbSet (cc j') := by
    simp only at h; rw [h]
  rw [rgbSet_cc, rgbSet_cc] at hm
  simp only [Set.mem_setOf_eq] at hm
  constructor
  · intro hk
    obtain ⟨k', hk', he⟩ := hm.1 ⟨k, hk, rfl⟩
    rwa [gS_injective he]
  · intro hk
    obtain ⟨k', hk', he⟩ := hm.2 ⟨k, hk, rfl⟩
    rwa [gS_injective he]

/-- Every cost off the Graver arrangement has the reduced Gröbner basis of one of the $73$ witness
costs. -/
theorem rgbSet_of_offArr (c : Fin 6 → ℤ) (hoff : OffArr c) : ∃ j, rgbSet c = rgbSet (cc j) := by
  obtain ⟨j, hj⟩ := fan_cover c hoff
  refine ⟨j, Set.ext fun g =>
    inRGB_congr (nonOpt_iff_of_cone (generic_of_offArr (cc_offArr j)) ?_) g⟩
  intro g hg
  have : g ∈ rgbSet (cc j) := hg
  rw [rgbSet_cc] at this
  obtain ⟨k, hk, rfl⟩ := this
  exact hj k hk

/-- The full-dimensional chambers of the Gröbner fan of `I_{A₀}`, each recorded by its reduced
Gröbner basis; a cost off the Graver arrangement lies in the interior of exactly one of them. -/
def fanChambers : Set (Set (Fin 6 → ℤ)) := {R | ∃ c, OffArr c ∧ R = rgbSet c}

/-- **The Gröbner fan of `I_{A₀}` has $73$ full-dimensional chambers.** -/
theorem groebner_fan_chambers : fanChambers.ncard = 73 := by
  have : fanChambers = Set.range fun j => rgbSet (cc j) := by
    ext R
    constructor
    · rintro ⟨c, hoff, rfl⟩
      obtain ⟨j, hj⟩ := rgbSet_of_offArr c hoff
      exact ⟨j, hj.symm⟩
    · rintro ⟨j, rfl⟩
      exact ⟨cc j, cc_offArr j, rfl⟩
  rw [this, Set.ncard_range_of_injective rgbSet_cc_injective, Nat.card_eq_fintype_card,
    Fintype.card_fin]

/-! ## The universal Gröbner basis -/

/-- The exponent vector with the listed entries. -/
def mon (l : List ℕ) : Fin 6 → ℕ := fun i => l.getD i.val 0

/-- `x_p x_n x_d` is never a cost minimum for a generic cost: it is the midpoint of `x_d²` and
`x_p² x_n²` in its fiber. -/
theorem nonOpt_pnd {c : Fin 6 → ℤ} (hgen : Generic c) : NonOpt c (mon [1, 1, 1, 0, 0, 0]) := by
  by_contra hp
  have h1 : ¬ cost c (mon [0, 0, 2, 0, 0, 0]) < cost c (mon [1, 1, 1, 0, 0, 0]) :=
    fun h => hp ⟨_, by decide, h⟩
  have h2 : ¬ cost c (mon [2, 2, 0, 0, 0, 0]) < cost c (mon [1, 1, 1, 0, 0, 0]) :=
    fun h => hp ⟨_, by decide, h⟩
  have hsum : cost c (mon [0, 0, 2, 0, 0, 0]) + cost c (mon [2, 2, 0, 0, 0, 0]) =
      2 * cost c (mon [1, 1, 1, 0, 0, 0]) := by
    have e1 : cost c (mon [0, 0, 2, 0, 0, 0]) =
        c 0 * 0 + c 1 * 0 + c 2 * 2 + c 3 * 0 + c 4 * 0 + c 5 * 0 := rfl
    have e2 : cost c (mon [2, 2, 0, 0, 0, 0]) =
        c 0 * 2 + c 1 * 2 + c 2 * 0 + c 3 * 0 + c 4 * 0 + c 5 * 0 := rfl
    have e3 : cost c (mon [1, 1, 1, 0, 0, 0]) =
        c 0 * 1 + c 1 * 1 + c 2 * 1 + c 3 * 0 + c 4 * 0 + c 5 * 0 := rfl
    rw [e1, e2, e3]; ring
  have hd2 : ¬ NonOpt c (mon [0, 0, 2, 0, 0, 0]) := by
    rintro ⟨x, hx, hxc⟩
    exact hp ⟨x, inKer_diff_trans (by decide) hx, by omega⟩
  exact absurd (hgen _ _ (by decide) hd2 hp) (by decide)

/-- `x_p x_n x_d − x_α` (row $21$) is in no reduced Gröbner basis: `x_p x_n x_d` is never a minimal
generator, since one of `x_d`, `x_p x_n` always lies in the initial ideal. -/
theorem not_inRGB_21 {c : Fin 6 → ℤ} (hgen : Generic c) : ¬ InRGB c (gS 21) := by
  rw [inRGB_iff]
  rintro ⟨_, ⟨_, hmin⟩, _⟩
  have hp : posN (gS 21) = (mon [1, 1, 1, 0, 0, 0]) := by decide
  rw [hp] at hmin
  by_cases hd : NonOpt c (mon [0, 0, 1, 0, 0, 0])
  · exact hmin 0 (by decide) (nonOpt_mono (by decide) hd)
  · by_cases hpn : NonOpt c (mon [1, 1, 0, 0, 0, 0])
    · exact hmin 2 (by decide) (nonOpt_mono (by decide) hpn)
    · exact absurd (hgen _ _ (by decide) hd hpn) (by decide)

/-- `x_α − x_p x_n x_d` (row $49$) is in no reduced Gröbner basis: its trailing monomial would have
to be a cost minimum. -/
theorem not_inRGB_49 {c : Fin 6 → ℤ} (hgen : Generic c) : ¬ InRGB c (gS 49) := by
  rw [inRGB_iff]
  rintro ⟨_, _, hn⟩
  have hq : negN (gS 49) = (mon [1, 1, 1, 0, 0, 0]) := by decide
  rw [hq] at hn
  exact hn (nonOpt_pnd hgen)

theorem ugb_cover : ∀ k : Fin 56, k ≠ 21 → k ≠ 49 → ∃ j : Fin 73, k ∈ cIdx j := by
  decide +kernel

/-- **The universal Gröbner basis of `I_{A₀}`** is the Graver basis minus `±(x_α − x_p x_n x_d)`:
$54$ signed, $27$ unsigned binomials. -/
theorem ugb_iff (g : Fin 6 → ℤ) : InUGB g ↔ ∃ k : Fin 56, k ≠ 21 ∧ k ≠ 49 ∧ g = gS k := by
  constructor
  · rintro ⟨c, hgen, h⟩
    obtain ⟨k, rfl⟩ := (isGraver_iff _).1 (inRGB_isGraver hgen h)
    refine ⟨k, ?_, ?_, rfl⟩
    · rintro rfl; exact not_inRGB_21 hgen h
    · rintro rfl; exact not_inRGB_49 hgen h
  · rintro ⟨k, h21, h49, rfl⟩
    obtain ⟨j, hj⟩ := ugb_cover k h21 h49
    refine ⟨cc j, generic_of_offArr (cc_offArr j), ?_⟩
    have : gS k ∈ rgbSet (cc j) := by rw [rgbSet_cc]; exact ⟨k, hj, rfl⟩
    exact this

theorem ugb_ncard : {g | InUGB g}.ncard = 54 := by
  have : {g | InUGB g} = gS '' {k | k ≠ 21 ∧ k ≠ 49} := by
    ext g
    simp only [Set.mem_setOf_eq, ugb_iff, Set.mem_image]
    constructor
    · rintro ⟨k, h1, h2, rfl⟩; exact ⟨k, ⟨h1, h2⟩, rfl⟩
    · rintro ⟨k, ⟨h1, h2⟩, rfl⟩; exact ⟨k, h1, h2, rfl⟩
  rw [this, Set.ncard_image_of_injective _ gS_injective]
  rw [Set.ncard_eq_toFinset_card']
  rfl

/-! ## Circuits -/

theorem isCircuit_iff (v : Fin 6 → ℤ) : IsCircuit v ↔ ∃ k ∈ circIdx, v = gS k := by
  constructor
  · intro h
    obtain ⟨k, rfl⟩ := (isGraver_iff _).1 h.1
    exact ⟨k, (isCircuit_gS_iff k).1 h, rfl⟩
  · rintro ⟨k, hk, rfl⟩
    exact (isCircuit_gS_iff k).2 hk

theorem circuit_ncard : {v | IsCircuit v}.ncard = 34 := by
  have : {v | IsCircuit v} = gS '' {k | k ∈ circIdx} := by
    ext v
    simp only [Set.mem_setOf_eq, isCircuit_iff, Set.mem_image]
    constructor
    · rintro ⟨k, hk, rfl⟩; exact ⟨k, hk, rfl⟩
    · rintro ⟨k, hk, rfl⟩; exact ⟨k, hk, rfl⟩
  rw [this, Set.ncard_image_of_injective _ gS_injective, Set.ncard_eq_toFinset_card']
  rfl

/-- **Graver and Gröbner-fan enumeration of the cluster matrix `A₀`** (`prop:nuclear-chamber-graver-
enumeration`): the Graver basis has $56$ signed ($28$ unsigned) elements, $34$ ($17$) of them
circuits; the universal Gröbner basis is the Graver basis minus `±(x_α − x_p x_n x_d)`, $54$ ($27$)
elements; and the Gröbner fan has $73$ full-dimensional chambers. -/
theorem nuclear_chamber_graver_enumeration_statement :
    (∀ v, IsGraver v ↔ ∃ k : Fin 28, v = gU k ∨ v = -gU k) ∧ Function.Injective gU ∧
      (∀ k l : Fin 28, gU k ≠ -gU l) ∧ {v | IsGraver v}.ncard = 56 ∧
      (Set.range gU).ncard = 28 ∧
      (∀ v, IsCircuit v ↔ ∃ k ∈ circIdx, v = gS k) ∧ {v | IsCircuit v}.ncard = 34 ∧
      (∀ g, InUGB g ↔ ∃ k : Fin 56, k ≠ 21 ∧ k ≠ 49 ∧ g = gS k) ∧ {g | InUGB g}.ncard = 54 ∧
      fanChambers.ncard = 73 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := graver_enumeration
  exact ⟨h1, h2, h3, h4, h5, isCircuit_iff, circuit_ncard, ugb_iff, ugb_ncard,
    groebner_fan_chambers⟩

end QOU.MathlibInfra.NuclearChamberGraver
