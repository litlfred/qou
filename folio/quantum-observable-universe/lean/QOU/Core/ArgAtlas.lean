import QOU.Core.CutAtlas
import QOU.Core.OddPowerStep

/-!
# QOU.Core.ArgAtlas — the argument of `ℚ(i)ˣ` as a cut atlas with a genuine branch cut

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:00Z:
"same infra for branch cuts?"): the first genuine branch cut in the atlas form
of `QOU.Core.Atlas.CutAtlas`. The function is the imaginary part of the complex
logarithm, the **argument**, on the points `z = a + bi` of `ℚ(i)`, `z ≠ 0`,
written as pairs `(a, b) : ℚ × ℚ`. Its values are cuts over `ℚ`: every value is
one odd `X`-adic tower `m·π + s·arctan y` (`piArctan`), built from the towers
`piStep` and `arctanStep y` of `QOU.Core.OddPowerStep` (`y² < 1`).

**Sectors (the formula at a point).** `arctanStep y` only converges for
`y² < 1`, so the point `z` chooses its formula by sector:

| sector            | formula (`m·π + s·arctan y`)  | range            |
|-------------------|-------------------------------|------------------|
| `|b| < a`         | `arctan (b/a)`                | `(−π/4, π/4)`    |
| `|a| < b`         | `π/2 − arctan (a/b)`          | `(π/4, 3π/4)`    |
| `|b| < −a`        | `π + arctan (b/a)`            | `(3π/4, 5π/4)`   |
| `|a| < −b`        | `3π/2 − arctan (a/b)`         | `(5π/4, 7π/4)`   |
| diagonals         | `π/4, 3π/4, 5π/4, 7π/4`       |                  |

(`sectorM`, `sectorS`, `sectorY`; the ranges are the real-place reading; they
are checked against `Complex.arg` in the bridge for `a > 0` only.)

**Patches (the branches).** Four open half-planes `a > 0`, `b > 0`, `a < 0`,
`b < 0` (`ArgPatch`). On patch `p` the value at `z` is the sector formula
shifted by `2π · sheet p z`, an integer number of turns chosen so that the
patch carries one continuous branch: `(−π/2, π/2)` on the right, `(0, π)` on
top, `(π/2, 3π/2)` on the left, `(−π, 0)` at the bottom (`argStep`).

**Jumps and the branch cut.** Consecutive patches overlap in the four open
quadrants; on each overlap the sheets differ by a constant `winding p q`
(`sheet_overlap`), so the overlap rule holds with the jump `2π · winding p q`
as a sequence of rationals (`2 ·` the `π` stages): `0` across the first,
second and fourth quadrants, `2π` across the third (`argAtlas`). Going once
around `0` the jumps sum to the `2π` tower (`loopJump_eq`), which is a nonzero
cut because the `π` stages are eventually `≥ 2` (`two_le_piStage`). Hence the
atlas is not single-valued (`argAtlas_not_singleValued`), and the jump cocycle
is not a coboundary on this cover (`argAtlas_not_coboundary`): no choice of
one cut per patch telescopes the loop to `0`.

**What is and is not proved on towers.** The overlap rule is exact at every
stage, because on an overlap both patches use the *same* sector formula at the
point and differ only by whole turns. The continuity of the sector formulas
across sector boundaries (`arctan y + arctan (1/y) = π/2`, `arctan 1 = π/4`) is
*not* proved on towers here; it is the content of the real-place bridge
`QOU/Transcendental/Bridges/Periods/ComplexLog.lean`, where
`Complex.arg (a + bi)` is identified with the right-patch value.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ArgAtlas

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.OddPowerStep QOU.Core.Atlas
open Polynomial

/-! ## Combining adelic steps over `ℚ` -/

section Combinators

variable {R R' : Type*} [CommRing R] [CommRing R']

/-- The rate of an adelic step over `ℚ` is nonnegative (its tail at `m = n`). -/
theorem rate_nonneg (S : AdelicStep R ℚ) (n : ℕ) : 0 ≤ S.rate n :=
  (abs_nonneg _).trans (S.tail n n le_rfl)

/-- **Transport.** An adelic step over `R` pushed along a ring map `φ : R → R'`,
realised by `real'` with `real' ∘ φ = real`: the stages, ideals (mapped) and
rate move along, and the realised stages do not change. -/
noncomputable def mapStep (S : AdelicStep R ℚ) (φ : R →+* R') (real' : R' →+* ℚ)
    (h : ∀ r, real' (φ r) = S.real r) : AdelicStep R' ℚ where
  tower :=
    { ideal := fun n => Ideal.map φ (S.tower.ideal n)
      ideal_anti := fun _ _ hnm => Ideal.map_mono (S.tower.ideal_anti hnm)
      stage := fun n => φ (S.tower.stage n)
      compat := fun n => by
        rw [← map_sub]
        exact Ideal.mem_map_of_mem φ (S.tower.compat n) }
  real := real'
  rate := S.rate
  tail n m hnm := by
    show |real' (φ _) - real' (φ _)| ≤ _
    rw [h, h]
    exact S.tail n m hnm
  rate_small := S.rate_small

/-- Transport does not change the realised stages. -/
theorem mapStep_realStage (S : AdelicStep R ℚ) (φ : R →+* R') (real' : R' →+* ℚ)
    (h : ∀ r, real' (φ r) = S.real r) (n : ℕ) :
    (mapStep S φ real' h).realStage n = S.realStage n := h _

/-- **Sum.** Two adelic steps with the same real place and antitone rates add:
stages add, ideals join, rates add. -/
noncomputable def addStep (S T : AdelicStep R ℚ) (hreal : T.real = S.real)
    (hS : Antitone S.rate) (hT : Antitone T.rate) : AdelicStep R ℚ where
  tower :=
    { ideal := fun n => S.tower.ideal n ⊔ T.tower.ideal n
      ideal_anti := fun _ _ hnm => sup_le_sup (S.tower.ideal_anti hnm) (T.tower.ideal_anti hnm)
      stage := fun n => S.tower.stage n + T.tower.stage n
      compat := fun n => by
        rw [add_sub_add_comm]
        exact add_mem (Ideal.mem_sup_left (S.tower.compat n)) (Ideal.mem_sup_right (T.tower.compat n)) }
  real := S.real
  rate := fun n => S.rate n + T.rate n
  tail n m hnm := by
    have h1 := S.tail n m hnm
    have h2 := T.tail n m hnm
    rw [hreal] at h2
    show |S.real (_ + _) - S.real (_ + _)| ≤ _
    rw [map_add, map_add, add_sub_add_comm]
    exact (abs_add_le _ _).trans (add_le_add h1 h2)
  rate_small ε hε := by
    obtain ⟨n₁, h₁⟩ := S.rate_small (ε / 2) (half_pos hε)
    obtain ⟨n₂, h₂⟩ := T.rate_small (ε / 2) (half_pos hε)
    refine ⟨max n₁ n₂, ?_⟩
    have := hS (le_max_left n₁ n₂)
    have := hT (le_max_right n₁ n₂)
    show S.rate _ + T.rate _ < ε
    linarith

/-- The stages of a sum are the sums of the stages. -/
theorem addStep_realStage (S T : AdelicStep R ℚ) (hreal : T.real = S.real)
    (hS : Antitone S.rate) (hT : Antitone T.rate) (n : ℕ) :
    (addStep S T hreal hS hT).realStage n = S.realStage n + T.realStage n := by
  show S.real (_ + _) = S.real _ + T.real _
  rw [map_add, hreal]

/-- The rate of a sum of steps with decreasing rates decreases. -/
theorem addStep_rate_antitone (S T : AdelicStep R ℚ) (hreal : T.real = S.real)
    (hS : Antitone S.rate) (hT : Antitone T.rate) :
    Antitone (addStep S T hreal hS hT).rate :=
  hS.add hT

end Combinators

/-- A ring map `ℚ[X] → ℚ` fixes the constants. -/
theorem ringHom_C (f : ℚ[X] →+* ℚ) (c : ℚ) : f (C c) = c := by
  have : f.comp C = RingHom.id ℚ := Subsingleton.elim _ _
  exact DFunLike.congr_fun this c

/-- **Rational multiple.** `c · S` over `ℚ[X]`: stages `C c · sₙ`, same ideals,
rate `(|c| + 1) · rate`. -/
noncomputable def smulStep (c : ℚ) (S : AdelicStep ℚ[X] ℚ) : AdelicStep ℚ[X] ℚ where
  tower :=
    { ideal := S.tower.ideal
      ideal_anti := S.tower.ideal_anti
      stage := fun n => C c * S.tower.stage n
      compat := fun n => by
        rw [← mul_sub]
        exact Ideal.mul_mem_left _ _ (S.tower.compat n) }
  real := S.real
  rate := fun n => (|c| + 1) * S.rate n
  tail n m hnm := by
    show |S.real (C c * _) - S.real (C c * _)| ≤ _
    rw [map_mul, map_mul, ← mul_sub, abs_mul, ringHom_C]
    have h1 := S.tail n m hnm
    have h0 := rate_nonneg S n
    have : |c| * |S.real (S.tower.stage m) - S.real (S.tower.stage n)| ≤ |c| * S.rate n :=
      mul_le_mul_of_nonneg_left h1 (abs_nonneg c)
    nlinarith [abs_nonneg c]
  rate_small ε hε := by
    have hc : 0 < |c| + 1 := by positivity
    obtain ⟨n, hn⟩ := S.rate_small (ε / (|c| + 1)) (div_pos hε hc)
    refine ⟨n, ?_⟩
    show (|c| + 1) * S.rate n < ε
    rw [lt_div_iff₀ hc] at hn
    linarith

/-- The stages of `c · S` are `c` times the stages of `S`. -/
theorem smulStep_realStage (c : ℚ) (S : AdelicStep ℚ[X] ℚ) (n : ℕ) :
    (smulStep c S).realStage n = c * S.realStage n := by
  show S.real (C c * _) = c * S.real _
  rw [map_mul, ringHom_C]

/-- `c · S` keeps a decreasing rate decreasing. -/
theorem smulStep_rate_antitone (c : ℚ) (S : AdelicStep ℚ[X] ℚ) (hS : Antitone S.rate) :
    Antitone (smulStep c S).rate :=
  fun _ _ h => mul_le_mul_of_nonneg_left (hS h) (by positivity)

/-- **Moving the real place to `X = 1`.** A step realised at `X = y` is pushed
along `p ↦ p(yX)` and realised at `X = 1`; the realised stages are unchanged. -/
noncomputable def atOne (S : AdelicStep ℚ[X] ℚ) (y : ℚ) (hS : S.real = evalRingHom y) :
    AdelicStep ℚ[X] ℚ :=
  mapStep S (compRingHom (C y * X)) (evalRingHom 1) (fun r => by
    rw [hS, coe_evalRingHom, coe_evalRingHom, coe_compRingHom_apply, eval_comp]
    simp)

/-- Moving the real place to `X = 1` keeps the realised stages. -/
theorem atOne_realStage (S : AdelicStep ℚ[X] ℚ) (y : ℚ) (hS : S.real = evalRingHom y)
    (n : ℕ) : (atOne S y hS).realStage n = S.realStage n :=
  mapStep_realStage _ _ _ _ n

/-- The odd tail rate `B|y|^{2n+1}/(1 − y²)` decreases in `n`. -/
theorem oddRate_antitone {B y : ℚ} (hB : 0 ≤ B) (hy : y ^ 2 < 1) : Antitone (oddRate B y) := by
  intro n m hnm
  have h1 : |y| ≤ 1 := (sq_lt_one_iff_abs_lt_one y |>.mp hy).le
  have hd : 0 < 1 - y ^ 2 := by linarith
  unfold oddRate
  apply div_le_div_of_nonneg_right _ hd.le
  exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one (abs_nonneg y) h1 (by omega)) hB

/-! ## The towers `m·π + s·arctan y` -/

/-- The `π` tower is realised at `X = ½`. -/
theorem piStep_real : piStep.real = evalRingHom (1 / 2) := rfl

/-- The `arctan y` tower is realised at `X = y`. -/
theorem arctanStep_real (y : ℚ) (hy : y ^ 2 < 1) : (arctanStep y hy).real = evalRingHom y :=
  rfl

/-- `π` realised at `X = 1`. -/
noncomputable def piOne : AdelicStep ℚ[X] ℚ := atOne piStep (1 / 2) piStep_real

/-- `arctan y` realised at `X = 1`. -/
noncomputable def arctanOne (y : ℚ) (hy : y ^ 2 < 1) : AdelicStep ℚ[X] ℚ :=
  atOne (arctanStep y hy) y (arctanStep_real y hy)

/-- `piOne` is realised at `X = 1`. -/
theorem piOne_real : piOne.real = evalRingHom 1 := rfl

/-- `arctanOne y` is realised at `X = 1`. -/
theorem arctanOne_real (y : ℚ) (hy : y ^ 2 < 1) : (arctanOne y hy).real = evalRingHom 1 := rfl

/-- The rate of `piOne` is the odd rate `8·(½)^{2n+1}/(1 − ¼)`. -/
theorem piOne_rate : piOne.rate = oddRate 8 (1 / 2) := rfl

/-- The rate of `arctanOne y` is the odd rate `|y|^{2n+1}/(1 − y²)`. -/
theorem arctanOne_rate (y : ℚ) (hy : y ^ 2 < 1) : (arctanOne y hy).rate = oddRate 1 y := rfl

/-- The rate of `piOne` decreases. -/
theorem piOne_rate_antitone : Antitone piOne.rate := by
  rw [piOne_rate]; exact oddRate_antitone (by norm_num) (by norm_num)

/-- The rate of `arctanOne y` decreases. -/
theorem arctanOne_rate_antitone (y : ℚ) (hy : y ^ 2 < 1) :
    Antitone (arctanOne y hy).rate := by
  rw [arctanOne_rate]; exact oddRate_antitone zero_le_one hy

/-- `c · S` has the real place of `S`. -/
theorem smulStep_real (c : ℚ) (S : AdelicStep ℚ[X] ℚ) : (smulStep c S).real = S.real := rfl

/-- `m·π` and `s·arctan y`, both moved to `X = 1`, share their real place. -/
theorem real_compat (m s y : ℚ) (hy : y ^ 2 < 1) :
    (smulStep s (arctanOne y hy)).real = (smulStep m piOne).real := by
  rw [smulStep_real, smulStep_real, piOne_real, arctanOne_real]

/-- **`m·π + s·arctan y`** as one `X`-adic tower realised at `X = 1`, for
rationals `m, s` and `y² < 1`. -/
noncomputable def piArctan (m s y : ℚ) (hy : y ^ 2 < 1) : AdelicStep ℚ[X] ℚ :=
  addStep (smulStep m piOne) (smulStep s (arctanOne y hy)) (real_compat m s y hy)
    (smulStep_rate_antitone _ _ piOne_rate_antitone)
    (smulStep_rate_antitone _ _ (arctanOne_rate_antitone y hy))

/-- The stages of `m·π + s·arctan y` are `m·πₙ + s·arctanₙ y`. -/
theorem piArctan_realStage (m s y : ℚ) (hy : y ^ 2 < 1) (n : ℕ) :
    (piArctan m s y hy).realStage n =
      m * piStep.realStage n + s * (arctanStep y hy).realStage n := by
  rw [piArctan, addStep_realStage, smulStep_realStage, smulStep_realStage, piOne,
    arctanOne, atOne_realStage, atOne_realStage]

/-! ## Sectors -/

/-- `|u| < |v|` gives `(u/v)² < 1`. -/
theorem div_sq_lt_one {u v : ℚ} (h : |u| < |v|) : (u / v) ^ 2 < 1 := by
  have hv : 0 < v ^ 2 := by
    have : v ≠ 0 := abs_pos.mp (lt_of_le_of_lt (abs_nonneg u) h)
    positivity
  rw [div_pow, div_lt_one hv]
  exact sq_lt_sq.mpr h

/-- The `π`-coefficient of the sector formula at `z = (a, b)`. -/
def sectorM (z : ℚ × ℚ) : ℚ :=
  if |z.2| < z.1 then 0
  else if |z.1| < z.2 then 1 / 2
  else if |z.2| < -z.1 then 1
  else if |z.1| < -z.2 then 3 / 2
  else if z.1 = z.2 ∧ 0 < z.1 then 1 / 4
  else if z.1 = -z.2 ∧ z.1 < 0 then 3 / 4
  else if z.1 = z.2 ∧ z.1 < 0 then 5 / 4
  else 7 / 4

/-- The `arctan`-coefficient of the sector formula at `z = (a, b)`. -/
def sectorS (z : ℚ × ℚ) : ℚ :=
  if |z.2| < z.1 then 1
  else if |z.1| < z.2 then -1
  else if |z.2| < -z.1 then 1
  else if |z.1| < -z.2 then -1
  else 0

/-- The `arctan` point of the sector formula at `z = (a, b)`: `b/a` or `a/b`
(`0` on the diagonals). -/
def sectorY (z : ℚ × ℚ) : ℚ :=
  if |z.2| < z.1 then z.2 / z.1
  else if |z.1| < z.2 then z.1 / z.2
  else if |z.2| < -z.1 then z.2 / z.1
  else if |z.1| < -z.2 then z.1 / z.2
  else 0

/-- The sector point always lies in the convergence disc: `sectorY z ² < 1`. -/
theorem sectorY_sq_lt_one (z : ℚ × ℚ) : sectorY z ^ 2 < 1 := by
  unfold sectorY
  split_ifs with h1 h2 h3 h4
  · exact div_sq_lt_one (by rw [abs_of_pos (lt_of_le_of_lt (abs_nonneg _) h1)]; exact h1)
  · exact div_sq_lt_one (by rw [abs_of_pos (lt_of_le_of_lt (abs_nonneg _) h2)]; exact h2)
  · exact div_sq_lt_one (by
      rw [abs_of_neg (neg_pos.mp (lt_of_le_of_lt (abs_nonneg _) h3))]; exact h3)
  · exact div_sq_lt_one (by
      rw [abs_of_neg (neg_pos.mp (lt_of_le_of_lt (abs_nonneg _) h4))]; exact h4)
  · norm_num

/-- **The sector formula at `z`**, one tower `sectorM z · π + sectorS z · arctan (sectorY z)`. -/
noncomputable def sectorStep (z : ℚ × ℚ) (k : ℚ) : AdelicStep ℚ[X] ℚ :=
  piArctan (sectorM z + 2 * k) (sectorS z) (sectorY z) (sectorY_sq_lt_one z)

/-! ## Patches, sheets, windings -/

/-- The four half-plane patches of `ℚ(i)ˣ`. -/
inductive ArgPatch
  | right
  | top
  | left
  | bottom
  deriving DecidableEq

namespace ArgPatch

/-- The points of a patch: `a > 0`, `b > 0`, `a < 0`, `b < 0`. -/
def dom : ArgPatch → ℚ × ℚ → Prop
  | right, z => 0 < z.1
  | top, z => 0 < z.2
  | left, z => z.1 < 0
  | bottom, z => z.2 < 0

/-- The number of whole turns added to the sector formula on a patch, so that
the patch carries one branch: `−1` on the right patch below the line `a = −b`,
`−1` on the bottom patch outside the sector `|b| < a`, else `0`. -/
def sheet : ArgPatch → ℚ × ℚ → ℚ
  | right, z => if z.2 < 0 ∧ ¬ |z.2| < z.1 then -1 else 0
  | top, _ => 0
  | left, _ => 0
  | bottom, z => if |z.2| < z.1 then 0 else -1

/-- The winding from patch `q` to patch `p`: `+1` from bottom to left, `−1`
from left to bottom, `0` otherwise. -/
def winding : ArgPatch → ArgPatch → ℚ
  | left, bottom => 1
  | bottom, left => -1
  | _, _ => 0

/-- **Sheets differ by the winding on overlaps.** -/
theorem sheet_overlap (p q : ArgPatch) (z : ℚ × ℚ) (hp : p.dom z) (hq : q.dom z) :
    p.sheet z = q.sheet z + winding p q := by
  cases p <;> cases q <;> simp only [dom, sheet, winding] at hp hq ⊢
  all_goals first
    | (exfalso; linarith)
    | (split_ifs <;> first
        | (norm_num; done)
        | (exfalso; tauto)
        | (exfalso; linarith [abs_nonneg z.2]))
    | norm_num

end ArgPatch

open ArgPatch

/-! ## The atlas -/

/-- **The value on a patch**: the sector formula at `z` plus `sheet p z` whole
turns, `(sectorM z + 2·sheet p z)·π + sectorS z · arctan (sectorY z)`. -/
noncomputable def argStep (p : ArgPatch) (z : ℚ × ℚ) : AdelicStep ℚ[X] ℚ :=
  sectorStep z (p.sheet z)

/-- The jump from patch `q` to patch `p`: `2 · winding p q` times the `π` stages. -/
noncomputable def argJump (p q : ArgPatch) (n : ℕ) : ℚ := 2 * winding p q * piStep.realStage n

/-- The stages on patch `p` at `z`:
`(sectorM z + 2·sheet p z)·πₙ + sectorS z · arctanₙ (sectorY z)`. -/
theorem argStep_realStage (p : ArgPatch) (z : ℚ × ℚ) (n : ℕ) :
    (argStep p z).realStage n =
      (sectorM z + 2 * p.sheet z) * piStep.realStage n
        + sectorS z * (arctanStep (sectorY z) (sectorY_sq_lt_one z)).realStage n :=
  piArctan_realStage _ _ _ _ n

/-- **Overlap rule, exact at every stage.** On `p ∩ q` the stages of patch `p`
are those of patch `q` plus `2 · winding p q · πₙ`. -/
theorem argStep_overlap (p q : ArgPatch) (z : ℚ × ℚ) (hp : p.dom z) (hq : q.dom z) (n : ℕ) :
    (argStep p z).realStage n = (argStep q z).realStage n + argJump p q n := by
  rw [argStep_realStage, argStep_realStage, argJump, sheet_overlap p q z hp hq]
  ring

/-- Every nonzero point of `ℚ(i)` lies in one of the four half-planes. -/
theorem argCovers (z : ℚ × ℚ) (hz : z ∉ ({0} : Set (ℚ × ℚ))) : ∃ p : ArgPatch, p.dom z := by
  have hz' : z ≠ 0 := hz
  rcases lt_trichotomy z.1 0 with h | h | h
  · exact ⟨left, h⟩
  · rcases lt_trichotomy z.2 0 with h' | h' | h'
    · exact ⟨bottom, h'⟩
    · exact absurd (Prod.ext h h') hz'
    · exact ⟨top, h'⟩
  · exact ⟨right, h⟩

/-- No half-plane contains `0`. -/
theorem argAvoids (p : ArgPatch) (z : ℚ × ℚ) (hp : p.dom z) : z ∉ ({0} : Set (ℚ × ℚ)) := by
  intro h
  have h' : z = 0 := h
  subst h'
  cases p <;> simp [dom] at hp

/-- **The argument of `ℚ(i)ˣ` as a cut atlas.** Points `(a, b) ↦ a + bi`;
patches the four open half-planes; excluded point `0`; jumps `0` except
`±2π` between the left and bottom patches (the branch cut along the third
quadrant). -/
noncomputable def argAtlas : CutAtlas ℚ[X] (ℚ × ℚ) where
  Patch := ArgPatch
  dom := ArgPatch.dom
  step p z _ := argStep p z
  excluded := {0}
  covers := argCovers
  avoids := argAvoids
  jump := argJump
  overlap p q z hp hq := by
    have : (fun n => (argStep q z).realStage n + argJump p q n) = (argStep p z).realStage :=
      funext fun n => (argStep_overlap p q z hp hq n).symm
    rw [this]
    exact Agree.refl _

/-- The excluded set of the argument atlas does not accumulate (it is `{0}`). -/
theorem argAtlas_excludedDiscrete (size : ℚ × ℚ → ℚ) : argAtlas.ExcludedDiscrete size :=
  fun _ => (Set.finite_singleton (0 : ℚ × ℚ)).subset fun _ hx => hx.1

/-! ## The branch cut is genuine -/

/-- **`π` is bounded below by a positive rational at the finite stages**: from
stage `1` on, the `π` stages are at least `2` (stage `1` is `10/3`, the tail
from stage `1` is at most `4/3`). -/
theorem two_le_piStage {n : ℕ} (hn : 1 ≤ n) : 2 ≤ piStep.realStage n := by
  have h1 : piStep.realStage 1 = 10 / 3 := by
    rw [piStep_realStage]
    norm_num [arctanCoeff]
  have ht := piStep.tail 1 n hn
  have hr : piStep.rate 1 = 4 / 3 := by
    show oddRate 8 (1 / 2) 1 = 4 / 3
    norm_num [oddRate]
  have := (abs_le.mp ht).1
  simp only [AdelicStep.realStage] at h1 ⊢
  rw [hr, h1] at *
  linarith

/-- The `2π` tower is not the zero cut. -/
theorem not_agree_twoPi_zero : ¬ Agree (fun n => 2 * piStep.realStage n) (fun _ => 0) := by
  intro h
  obtain ⟨N, hN⟩ := h 1 one_pos
  have h1 := hN (max N 1) (le_max_left _ _)
  have h2 := two_le_piStage (le_max_right N 1)
  rw [sub_zero, abs_le] at h1
  linarith [h1.2]

/-- The jump from the bottom patch to the left patch is the `2π` tower. -/
theorem argJump_left_bottom : argJump left bottom = fun n => 2 * piStep.realStage n := by
  funext n
  simp [argJump, winding]

/-- **Not single-valued.** The argument atlas has a nonzero jump. -/
theorem argAtlas_not_singleValued : ¬ argAtlas.SingleValued := fun h =>
  not_agree_twoPi_zero (argJump_left_bottom ▸ h left bottom)

/-- **Monodromy around `0`.** Going once around `0` through the patches
right → top → left → bottom → right, the jumps sum to the `2π` tower. -/
theorem loopJump_eq (n : ℕ) :
    argJump right top n + argJump top left n + argJump left bottom n + argJump bottom right n
      = 2 * piStep.realStage n := by
  simp [argJump, winding]

/-- **The jump cocycle is not a coboundary on this cover.** There is no choice
of one rational sequence `c p` per patch with `jump p q` agreeing with
`c p − c q` on the four consecutive overlaps around `0`: the loop would
telescope to `0`, but it is the `2π` tower. -/
theorem argAtlas_not_coboundary :
    ¬ ∃ c : ArgPatch → ℕ → ℚ,
      Agree (argJump right top) (fun n => c right n - c top n) ∧
      Agree (argJump top left) (fun n => c top n - c left n) ∧
      Agree (argJump left bottom) (fun n => c left n - c bottom n) ∧
      Agree (argJump bottom right) (fun n => c bottom n - c right n) := by
  rintro ⟨c, h₁, h₂, h₃, h₄⟩
  have h := ((h₁.add h₂).add h₃).add h₄
  have hl : (fun n => argJump right top n + argJump top left n + argJump left bottom n
      + argJump bottom right n) = fun n => 2 * piStep.realStage n := funext loopJump_eq
  have hr : (fun n => c right n - c top n + (c top n - c left n) + (c left n - c bottom n)
      + (c bottom n - c right n)) = fun _ => (0 : ℚ) := funext fun n => by ring
  rw [hl, hr] at h
  exact not_agree_twoPi_zero h

end QOU.Core.ArgAtlas
