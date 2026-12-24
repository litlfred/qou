/-
R-TL step (2a): the representation ρ of Temperley–Lieb diagrams on (𝕜²)^{⊗n}.

Owner (2026-12-01): *"prive R-TL as t"*. Front coordinated by F20; diagrams by F18
(`HeckeTemperleyLieb.RTL.Diagrams`, #10718), triangular injectivity by F16
(`HeckeTemperleyLieb.RTL.Triangular`, #10729); conventions: `computations/probes/mtower/
rtl_front_preregistration.md`.

For a diagram `d : TLDiagram n m` (n bottom, m top points), `rho q d` is the matrix with rows
indexed by top words `x : Fin m → Fin 2` and columns by bottom words `y : Fin n → Fin 2`:

  ρ d x y = Π_{cups (j,j')} X[x_j, x_j'] · Π_{caps (i,i')} E[y_i, y_i'] · Π_{through (i,j)} [y_i = x_j],

with cap E = antidiag(1, −q⁻¹) and cup X = E⁻¹ = antidiag(−q, 1) (loop value −[2]_q). This is
exactly the form (i) that F16's triangular argument consumes (glue C).

Checks (sorry-free): the arc lists of the small generators are computed by `decide`, and
`rho_id_two`, `rho_U_two` identify ρ of the identity and of the cup–cap diagram on 2 strands
with 1 and with U = cup·cap (`F12nTL.Umat` of #10697).
Not yet (step 2b/2c): functoriality ρ(d₂∘d₁) = δ^{loops}·ρ d₂ ρ d₁ and image ⊆ commutant.
-/
import HeckeTemperleyLieb.RTL.Diagrams
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin

namespace RTL

variable {𝕜 : Type*} [CommRing 𝕜]

/-- The cap form E = antidiag(1, −q⁻¹), with `q⁻¹` the ring inverse (`Ring.inverse`; the
representation is meant at a unit `q`). -/
noncomputable def capE (q : 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, 1; -Ring.inverse q, 0]
/-- The cup tensor X = E⁻¹ = antidiag(−q, 1). -/
def cupX (q : 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, -q; 1, 0]

/-- Read a word at a natural-number position (0 outside the range; never used for diagrams). -/
def wordAt {m : ℕ} (x : Fin m → Fin 2) (k : ℕ) : Fin 2 := if h : k < m then x ⟨k, h⟩ else 0

/-- The weight of one arc, given the top word `x` and the bottom word `y`. -/
noncomputable def arcVal {n m : ℕ} (q : 𝕜) (x : Fin m → Fin 2) (y : Fin n → Fin 2) :
    ArcType × ℕ × ℕ → 𝕜
  | (.cup, j, j') => cupX q (wordAt x j) (wordAt x j')
  | (.cap, i, i') => capE q (wordAt y i) (wordAt y i')
  | (.through, i, j) => if wordAt y i = wordAt x j then 1 else 0

/-- **ρ on a diagram**: the product of the arc weights. -/
noncomputable def rho {n m : ℕ} (q : 𝕜) (d : TLDiagram n m) : Matrix (Fin m → Fin 2) (Fin n → Fin 2) 𝕜 :=
  fun x y => (d.arcs.map (arcVal q x y)).prod

theorem rho_apply {n m : ℕ} (q : 𝕜) (d : TLDiagram n m) (x : Fin m → Fin 2)
    (y : Fin n → Fin 2) : rho q d x y = (d.arcs.map (arcVal q x y)).prod := rfl

/-! ### Small checks -/

/-- The identity on 2 strands: word `[t, t, f, f]`, two through strands. -/
theorem arcs_id_two : (TLDiagram.id 2).arcs = [(.through, 0, 0), (.through, 1, 1)] := by rfl

/-- The cup–cap diagram on 2 strands (word `[t, f, t, f]`): one cap (0,1), one cup (0,1). -/
def capcup2 : TLDiagram 2 2 := ⟨[true, false, true, false], rfl, by decide⟩

theorem arcs_capcup2 : capcup2.arcs = [(.cup, 0, 1), (.cap, 0, 1)] := by rfl

/-- ρ of the cup–cap diagram is U = cup·cap: ρ x y = X[x₀,x₁]·E[y₀,y₁]. -/
theorem rho_U_two (q : 𝕜) (x y : Fin 2 → Fin 2) :
    rho q capcup2 x y = cupX q (x 0) (x 1) * capE q (y 0) (y 1) := by
  rw [rho_apply]
  rw [arcs_capcup2]
  simp [arcVal, wordAt]

/-- ρ of the identity on 2 strands is the identity matrix. -/
theorem rho_id_two (q : 𝕜) (x y : Fin 2 → Fin 2) :
    rho q (TLDiagram.id 2) x y = if x = y then 1 else 0 := by
  rw [rho_apply]
  have hxy : (x = y) ↔ (y 0 = x 0 ∧ y 1 = x 1) := by
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h0, h1⟩; funext i; fin_cases i <;> simp [h0, h1]
  rw [arcs_id_two]
  by_cases h0 : y 0 = x 0 <;> by_cases h1 : y 1 = x 1 <;>
    simp [arcVal, wordAt, h0, h1, hxy]

end RTL
