import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Data.Fin.Tuple.Basic

/-!
# QOU.Transcendental.MathlibExt.NeumannChernSimonsRogers — Neumann's Simplicial Complex Volume

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
-- hyperbolic 3-manifolds*, Topology '90 (de Gruyter 1992), §1, Theorem 1 (proof §3).

Relocated behind `QOU/Transcendental/` (`qou-dk7p`) because `dilog`, `rogers`, `logVec`, and
`ModIPiSq` use `Complex.log`, `Real.pi`, and `intervalIntegral` over `ℂ`.

Archimedean step: T2 `alpha_determined` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
-/

namespace MathlibExt.NeumannChernSimonsRogers

open Complex

noncomputable section

/-- The dilogarithm `Li₂(z) = −∫₀¹ log(1 − sz)/s ds`, the source's `−∫₀^z log(1 − t)/t dt` along
`[0, z]`; it is the principal branch for `z ∉ [1, ∞)`. -/
def dilog (z : ℂ) : ℂ := -∫ s in (0 : ℝ)..1, Complex.log (1 - (s : ℂ) * z) / (s : ℂ)

/-- The Rogers dilogarithm `R(z) = ½ log z log(1 − z) + Li₂(z)` (§1). -/
def rogers (z : ℂ) : ℂ := (1 / 2) * Complex.log z * Complex.log (1 - z) + dilog z

theorem dilog_zero : dilog 0 = 0 := by simp [dilog]

/-- `Z = (log z_1, …, log z_n, log(1 − z_1), …, log(1 − z_n))`. -/
def logVec {n : ℕ} (z : Fin n → ℂ) : Fin (n + n) → ℂ :=
  Fin.append (fun j => Complex.log (z j)) fun j => Complex.log (1 - z j)

/-- Linear evaluation of an integral gluing table `U : Fin r → Fin c → ℤ` on a complex vector `v`. -/
def evalGluing {r c : ℕ} (U : Fin r → Fin c → ℤ) (v : Fin c → ℂ) : Fin r → ℂ :=
  fun k => ∑ j : Fin c, (U k j : ℂ) * v j

/-- An ideal triangulation of an oriented complete cusped hyperbolic 3-manifold with its gluing
data and complex volume (foundation structure; Mathlib has none of these objects). -/
structure IdealTriangulatedCusped where
  /-- number of ideal tetrahedra -/
  n : ℕ
  /-- number of cusps -/
  h : ℕ
  /-- shape parameters of the complete structure -/
  z0 : Fin n → ℂ
  z0_im_pos : ∀ j, 0 < (z0 j).im
  /-- the integral consistency/cusp gluing coefficients `U` (rows: `n` edges, then `2h` cusp rows) -/
  Ugl : Fin (n + (h + h)) → Fin (n + n) → ℤ
  /-- the integral vector `d` -/
  d : Fin (n + (h + h)) → ℤ
  /-- the gluing equations `U Z⁰ = πi d` -/
  gluing : evalGluing Ugl (logVec z0) = fun k => Real.pi * I * d k
  /-- `Vol(M)` -/
  vol : ℝ
  vol_pos : 0 < vol
  /-- Meyerhoff's Chern–Simons invariant (a representative mod `π²`) -/
  cs : ℝ

/-- The complex volume `V = Vol + i·CS`. -/
def IdealTriangulatedCusped.complexVolume (M : IdealTriangulatedCusped) : ℂ := M.vol + M.cs * I

/-- A hyperbolic Dehn surgery `M′` on `M` (foundation structure). -/
structure DehnSurgery (M : IdealTriangulatedCusped) where
  /-- deformed shape parameters -/
  z : Fin M.n → ℂ
  z_im_pos : ∀ j, 0 < (z j).im
  /-- the edge-consistency rows of `U Z = πi d` still hold -/
  edge : ∀ k : Fin M.n,
    evalGluing M.Ugl (logVec z) (Fin.castAdd (M.h + M.h) k) =
      Real.pi * I * M.d (Fin.castAdd (M.h + M.h) k)
  /-- which cusps are filled -/
  filled : Fin M.h → Prop
  /-- complex length (length + i·torsion) of the added geodesic at cusp `j` -/
  lam : Fin M.h → ℂ
  lam_unfilled : ∀ j, ¬ filled j → lam j = 0
  /-- `Vol(M′)` -/
  vol : ℝ
  vol_pos : 0 < vol
  /-- `CS(M′)` (a representative mod `π²`) -/
  cs : ℝ

/-- `V(M′)`. -/
def DehnSurgery.complexVolume {M : IdealTriangulatedCusped} (S : DehnSurgery M) : ℂ :=
  S.vol + S.cs * I

/-- The set of hyperbolic Dehn surgeries on `M`, containing the trivial surgery. -/
structure SurgerySpace (M : IdealTriangulatedCusped) where
  surgeries : Set (DehnSurgery M)
  /-- the unsurgered manifold -/
  trivial : DehnSurgery M
  trivial_mem : trivial ∈ surgeries
  trivial_z : trivial.z = M.z0
  trivial_unfilled : ∀ j, ¬ trivial.filled j
  trivial_vol : trivial.vol = M.vol
  trivial_cs : trivial.cs = M.cs

/-- `x ≡ y mod iπ²ℤ`. -/
def ModIPiSq (x y : ℂ) : Prop := ∃ k : ℤ, x = y + k * (Real.pi ^ 2 * I)

/-- `c = (c′, c″)` solves `U c = d`. -/
def SolvesStar (M : IdealTriangulatedCusped) (c : Fin (M.n + M.n) → ℂ) : Prop :=
  evalGluing M.Ugl c = fun k => (M.d k : ℂ)

/-- The simplicial sum `Σ_ν (R(z_ν) − (iπ/2)(c′_ν log(1 − z_ν) − c″_ν log z_ν))`. -/
def simplicialSum {n : ℕ} (c : Fin (n + n) → ℂ) (z : Fin n → ℂ) : ℂ :=
  ∑ ν : Fin n, (rogers (z ν) - (Real.pi * I / 2) *
    (c (Fin.castAdd n ν) * Complex.log (1 - z ν) - c (Fin.natAdd n ν) * Complex.log (z ν)))

/-- The right-hand side of Theorem 1 for a surgery `S`, with constant `α`. -/
def formula {M : IdealTriangulatedCusped} (c : Fin (M.n + M.n) → ℂ) (α : ℂ) (S : DehnSurgery M) :
    ℂ :=
  α - (Real.pi / 2) * ∑ j, S.lam j - I * simplicialSum c S.z

/-- **Neumann, Theorem 1.** Cited result: cspaper#theorem:1 -/
def NeumannTheorem1 (M : IdealTriangulatedCusped) (X : SurgerySpace M) : Prop :=
  ∀ c, SolvesStar M c → ∃ α : ℂ,
    (∀ S ∈ X.surgeries, ModIPiSq S.complexVolume (formula c α S)) ∧
    ((∀ k, (c k).im = 0) → α.re = 0) ∧
    ((∃ c' : Fin (M.n + M.n) → ℚ, ∀ k, c k = c' k) →
      ∃ r : ℚ, ModIPiSq α (r * (Real.pi ^ 2 * I)))

/-- Under Theorem 1, the constant is determined by `M` itself:
`α ≡ V(M) + i Σ_ν (R(z⁰_ν) − (iπ/2)(c′_ν log(1 − z⁰_ν) − c″_ν log z⁰_ν))` mod `iπ²ℤ`. -/
theorem alpha_determined {M : IdealTriangulatedCusped} {X : SurgerySpace M} {c α : _}
    (hα : ∀ S ∈ X.surgeries, ModIPiSq S.complexVolume (formula c α S)) :
    ModIPiSq α (M.complexVolume + I * simplicialSum c M.z0) := by
  obtain ⟨k, hk⟩ := hα X.trivial X.trivial_mem
  have hlam : ∑ j, X.trivial.lam j = 0 :=
    Finset.sum_eq_zero fun j _ => X.trivial.lam_unfilled j (X.trivial_unfilled j)
  refine ⟨-k, ?_⟩
  simp only [formula, hlam, mul_zero, sub_zero, X.trivial_z, DehnSurgery.complexVolume,
    X.trivial_vol, X.trivial_cs] at hk
  simp only [IdealTriangulatedCusped.complexVolume]
  rw [hk]; push_cast; ring

end

end MathlibExt.NeumannChernSimonsRogers
