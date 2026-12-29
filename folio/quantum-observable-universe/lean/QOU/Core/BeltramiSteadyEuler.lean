import Mathlib.Tactic

/-!
# Part C of `BeltramiSteadyEuler`: the metric Lie algebra `(sl₂, diag(1, 1, s²))`, over a ring

**Algebraic part, moved out of `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its
old name and namespace; the transcendental module imports this one and keeps Parts A and B
(flat calculus with `deriv`, the ABC flow).

The basis `X = H/2`, `Y = (E+F)/2`, `V = (E−F)/2` of `sl₂` has brackets `[X,Y] = V`,
`[X,V] = Y`, `[Y,V] = −X`; `L3 R` holds the coefficients `(a, b, c)` of `aX + bY + cV` and `br` is
that bracket. (The check against `2 × 2` matrices, `sl2_brackets` and `L3.toMat_br`, stays in the
transcendental module: a matrix realization is a post-transcription (`T4`) step.) Take the metric `diag(1, 1, s²)` and the Koszul
connection of the left-invariant metric. Then `V` is Killing, `∇_V V = 0`, `curl V = −s V`,
`curl² V = s² V`, `Ric V = (s²/2) V`, `∇*∇ V = (s²/2) V`, Weitzenböck holds on `V`, and the
deformation viscous operator `Δ_H − 2 Ric` annihilates `V`.

**Base ring.** Everything is stated over a commutative ring `R` with `s` and `2` units: a
quotient `a / b` is `a * Ring.inverse b` and `s ≠ 0` is `IsUnit s`. Over `ℝ` (or any field)
`Ring.inverse = (·)⁻¹` (`Ring.inverse_eq_inv'`) and `IsUnit s ↔ s ≠ 0`, which gives the earlier
real statements. `X_not_killing` needs an ordered commutative ring. That these are the
operators on left-invariant fields of a manifold with such a frame is in `QOU.Core.Sl2FrameCalculus`,
and the descent to `Γ\PSL₂(ℝ)` in `QOU.Transcendental.FluidDynamics.RightFields`.
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler

/-! ## Part C — the metric Lie algebra `(sl₂, diag(1,1,s²))` -/

/-- Coefficients `(a, b, c)` of `aX + bY + cV`. -/
@[ext] structure L3 (R : Type*) where
  a : R
  b : R
  c : R

namespace L3

variable {R : Type*} [CommRing R]

def add (u v : L3 R) : L3 R := ⟨u.a + v.a, u.b + v.b, u.c + v.c⟩
def sub (u v : L3 R) : L3 R := ⟨u.a - v.a, u.b - v.b, u.c - v.c⟩
def smul (k : R) (u : L3 R) : L3 R := ⟨k * u.a, k * u.b, k * u.c⟩

/-- Lie bracket in the basis `(X, Y, V)`. -/
def br (u v : L3 R) : L3 R :=
  ⟨-(u.b * v.c - u.c * v.b), u.a * v.c - u.c * v.a, u.a * v.b - u.b * v.a⟩

def eX : L3 R := ⟨1, 0, 0⟩
def eY : L3 R := ⟨0, 1, 0⟩
def eV : L3 R := ⟨0, 0, 1⟩

variable (s : R)

/-- Left-invariant metric: `X, Y` orthonormal, `|V| = s`, all orthogonal. -/
def g (u v : L3 R) : R := u.a * v.a + u.b * v.b + s ^ 2 * u.c * v.c

/-- Koszul expression `⟨∇_u v, w⟩` for left-invariant fields. -/
noncomputable def K (u v w : L3 R) : R :=
  (g s (br u v) w - g s (br v w) u + g s (br w u) v) * Ring.inverse 2

/-- Levi-Civita connection on left-invariant fields, solved from Koszul. -/
noncomputable def nab (u v : L3 R) : L3 R :=
  ⟨K s u v eX, K s u v eY, K s u v eV * Ring.inverse (s ^ 2)⟩

/-- Orthonormal frame `e₁ = X, e₂ = Y, e₃ = V/s`. -/
noncomputable def e3 : L3 R := ⟨0, 0, Ring.inverse s⟩

/-- Curvature `R(u,v)w = ∇_u∇_v w − ∇_v∇_u w − ∇_{[u,v]} w`. -/
noncomputable def curv (u v w : L3 R) : L3 R :=
  sub (sub (nab s u (nab s v w)) (nab s v (nab s u w))) (nab s (br u v) w)

/-- Ricci operator `Ric(z) = Σᵢ R(z, eᵢ) eᵢ`. -/
noncomputable def ric (z : L3 R) : L3 R :=
  add (add (curv s z eX eX) (curv s z eY eY)) (curv s z (e3 s) (e3 s))

/-- Rough Laplacian `∇*∇ z = −Σᵢ (∇_{eᵢ}∇_{eᵢ} z − ∇_{∇_{eᵢ}eᵢ} z)` on left-invariant `z`. -/
noncomputable def rough (z : L3 R) : L3 R :=
  smul (-1) (add (add
    (sub (nab s eX (nab s eX z)) (nab s (nab s eX eX) z))
    (sub (nab s eY (nab s eY z)) (nab s (nab s eY eY) z)))
    (sub (nab s (e3 s) (nab s (e3 s) z)) (nab s (nab s (e3 s) (e3 s)) z)))

/-- `curl z` for left-invariant `z`: `(curl z)♭ = ⋆ d z♭` with `d z♭(u,v) = −g(z,[u,v])`.
Its frame components are `(dz♭(e₂,e₃), dz♭(e₃,e₁), dz♭(e₁,e₂))`, for orientation
`(X, Y, V)`. -/
noncomputable def curl (z : L3 R) : L3 R :=
  ⟨-g s z (br eY (e3 s)), -g s z (br (e3 s) eX), -g s z (br eX eY) * Ring.inverse s⟩

variable {s}

theorem nab_torsion_free (hs : IsUnit s) (h2 : IsUnit (2 : R)) (u v : L3 R) :
    sub (nab s u v) (nab s v u) = br u v := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  ext <;> simp only [sub, nab, K, g, br, eX, eY, eV, ← Ring.inverse_pow]
  · refine (h2.pow 1).mul_left_cancel ?_
    linear_combination (-2*(u.b*v.c - u.c*v.b)) * e2
  · refine (h2.pow 1).mul_left_cancel ?_
    linear_combination (2*(u.a*v.c - u.c*v.a)) * e2
  · refine ((hs.pow 2).mul (h2.pow 1)).mul_left_cancel ?_
    linear_combination (4*Ring.inverse 2*s ^ 2*(Ring.inverse s*s + 1)*(u.a*v.b - u.b*v.a)) * es +
      (2*s ^ 2*(u.a*v.b - u.b*v.a)) * e2

theorem nab_metric (hs : IsUnit s) (h2 : IsUnit (2 : R)) (u v w : L3 R) :
    g s (nab s u v) w + g s v (nab s u w) = 0 := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  simp only [nab, K, g, br, eX, eY, eV, ← Ring.inverse_pow]
  · refine (hs.pow 2).mul_left_cancel ?_
    linear_combination (Ring.inverse 2*s ^ 4*(Ring.inverse s*s + 1)*
      (u.a*v.b*w.c + u.a*v.c*w.b - u.b*v.a*w.c - u.b*v.c*w.a)) * es

/-- `V` is Killing: `ad_V` is skew for `g`, so right translations by `exp(tV)`
are isometries. -/
theorem V_killing (u v : L3 R) : g s (br eV u) v + g s u (br eV v) = 0 := by
  simp [g, br, eV]; try ring

/-- Non-vacuity of `V_killing`: `ad_X` is never skew (the defect is `1 + s²`),
so the left-invariant field `X` is not Killing and the property is specific
to `V`. -/
theorem X_not_killing {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {s : R} :
    g s (br eX eY) eV + g s eY (br eX eV) ≠ 0 := by
  have h : 0 < s ^ 2 + 1 := by positivity
  have hk : g s (br eX eY) eV + g s eY (br eX eV) = s ^ 2 + 1 := by
    simp only [g, br, eX, eY, eV]; ring
  rw [hk]; exact ne_of_gt h

/-- Closed form of the Koszul connection (the `s⁻²` cancels). -/
theorem nab_eq (hs : IsUnit s) (h2 : IsUnit (2 : R)) (u v : L3 R) :
    nab s u v =
      ⟨v.b * u.c * s ^ 2 * Ring.inverse 2 + v.b * u.c + v.c * u.b * s ^ 2 * Ring.inverse 2,
      -(v.a * u.c * s ^ 2 * Ring.inverse 2) - v.a * u.c - v.c * u.a * s ^ 2 * Ring.inverse 2,
      (v.b * u.a - v.a * u.b) * Ring.inverse 2⟩ := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  ext <;> simp only [nab, K, g, br, eX, eY, eV, ← Ring.inverse_pow]
  · refine (h2.pow 1).mul_left_cancel ?_
    linear_combination (2*u.c*v.b) * e2
  · refine (h2.pow 1).mul_left_cancel ?_
    linear_combination (-2*u.c*v.a) * e2
  · refine (hs.pow 2).mul_left_cancel ?_
    linear_combination (Ring.inverse 2*s ^ 2*(Ring.inverse s*s + 1)*(u.a*v.b - u.b*v.a)) * es

theorem nab_VV (hs : IsUnit s) (h2 : IsUnit (2 : R)) : nab s eV eV = (⟨0, 0, 0⟩ : L3 R) := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  ext <;> simp only [nab, K, g, br, eX, eY, eV, ← Ring.inverse_pow]
  · ring1
  · ring1
  · ring1

/-- **Beltrami.** `curl V = −s V`. -/
theorem curl_V (hs : IsUnit s) : curl s eV = smul (-s) (eV : L3 R) := by
  have es := Ring.mul_inverse_cancel s hs
  ext <;> simp only [curl, g, br, eX, eY, eV, e3, smul]
  · ring1
  · ring1
  · refine (hs.pow 1).mul_left_cancel ?_
    linear_combination (-s ^ 2) * es

theorem curl_curl_V (hs : IsUnit s) : curl s (curl s eV) = smul (s ^ 2) (eV : L3 R) := by
  have es := Ring.mul_inverse_cancel s hs
  rw [curl_V hs]; ext <;> simp only [curl, g, br, eX, eY, eV, e3, smul]
  · ring1
  · ring1
  · refine (hs.pow 1).mul_left_cancel ?_
    linear_combination (s ^ 3) * es

theorem ric_V (hs : IsUnit s) (h2 : IsUnit (2 : R)) :
    ric s eV = smul (s ^ 2 * Ring.inverse 2) (eV : L3 R) := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  ext <;> simp only [ric, curv, add, sub, nab_eq hs h2, br, eX, eY, eV, e3, smul]
  · ring1
  · ring1
  · refine (h2.pow 2).mul_left_cancel ?_
    linear_combination (4*Ring.inverse 2*s ^ 2) * e2

/-- Ricci on `X` (Milnor: `2μ₂μ₃ = −1 − s²/2`). -/
theorem ric_X (hs : IsUnit s) (h2 : IsUnit (2 : R)) :
    ric s eX = smul (-1 - s ^ 2 * Ring.inverse 2) (eX : L3 R) := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  ext <;> simp only [ric, curv, add, sub, nab_eq hs h2, br, eX, eY, eV, e3, smul]
  · refine (hs.pow 2).mul_left_cancel ?_
    linear_combination (Ring.inverse 2 ^ 2*s ^ 4*(Ring.inverse s*s + 1)) * es
  · ring1
  · ring1

theorem rough_V (hs : IsUnit s) (h2 : IsUnit (2 : R)) :
    rough s eV = smul (s ^ 2 * Ring.inverse 2) (eV : L3 R) := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  ext <;> simp only [rough, add, sub, nab_eq hs h2, br, eX, eY, eV, e3, smul]
  · ring1
  · ring1
  · refine (h2.pow 2).mul_left_cancel ?_
    linear_combination (4*Ring.inverse 2*s ^ 2) * e2

/-- **Weitzenböck check on `V`.** `∇*∇V + Ric V = curl curl V`. The Hodge
Laplacian of the divergence-free field `V` equals rough plus Ricci. -/
theorem weitzenbock_V (hs : IsUnit s) (h2 : IsUnit (2 : R)) :
    add (rough s eV) (ric s eV) = curl s (curl s (eV : L3 R)) := by
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  rw [rough_V hs h2, ric_V hs h2, curl_curl_V hs]; ext <;> simp only [add, smul, eV]
  · ring1
  · ring1
  · refine (h2.pow 1).mul_left_cancel ?_
    linear_combination (2*s ^ 2) * e2

/-- **Deformation Laplacian kills V.** `Δ_H V − 2 Ric V = 0`: under the
Ebin–Marsden / Taylor convention `ν·2 div Def u`, the viscous term on `V`
vanishes. -/
theorem deformation_V (hs : IsUnit s) (h2 : IsUnit (2 : R)) :
    sub (curl s (curl s eV)) (smul 2 (ric s eV)) = (⟨0, 0, 0⟩ : L3 R) := by
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  rw [curl_curl_V hs, ric_V hs h2]; ext <;> simp only [sub, smul, eV]
  · ring1
  · ring1
  · refine (h2.pow 1).mul_left_cancel ?_
    linear_combination (-2*s ^ 2) * e2

end L3

end QOU.FluidDynamics.BeltramiSteadyEuler
