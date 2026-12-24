/-
# A literal equivariant embedding of the lepton fibre into `Σ₄` exists at most for the electron

Thread "Derive generations, chirality and mixing" (S2, 2026-12-04). Owner ruling 2026-12-04:
three generations is a conditional theorem; keep attacking the premise. Bean `qou-x4qm`.

**Question.** `EvenLeptonLadderS5Equivariance` proves that `S₅` has an element of order `2k`
exactly for `k = 1, 2, 3`. That is a *necessary* condition for the Milnor fibre `F_k` of
`T(2,2k)` (the curve `z² + w^{2k} = 1`, monodromy `h(z,w) = (−z, ζw)`, `ζ` a primitive
`2k`-th root of unity) to embed in Bring's surface `Σ₄` with `h` extending to an automorphism
`g ∈ Aut(Σ₄) = S₅`. Is it sufficient? **No, for `k = 2, 3`.**

**Fixed points on the fibre (proved here, over any commutative ring in which `2` and
`ζ^j − 1` are not zero divisors).**
For `0 < j < 2k`, `h^j(z,w) = ((−1)^j z, ζ^j w)` with `ζ^j ≠ 1`:
* `j` odd: no fixed point on `F_k` (`fibre_fixed_odd`);
* `j` even: exactly the points `(z, 0)` with `z² = 1` (`fibre_fixed_even_iff_sq`), which are the two
  points `(±1, 0)` when the ring has no zero divisors (`fibre_fixed_even`).

**Fixed points on `Σ₄` (cited, not formalised).** `S₅` acts on `Σ₄` with signature
`(0; 2, 4, 5)` (Bring's surface; Riemann–Hurwitz `6 = 120(−2 + 1/2 + 3/4 + 4/5)`). By the
standard fixed-point formula for such an action (Macbeath 1973), checked by exact enumeration in
`computations/probes/s2_even_ladder_fixed_points.py`:
* an element of order 3 (`g²` for `g = (ab)(cde)` of order 6) acts **freely**, since no period
  is divisible by 3;
* a 4-cycle `g` and its square `g²` each fix exactly 2 points, so `Fix(g²) = Fix(g)`.

**Exclusion.**
* `k = 3`: `g²` has order 3, acts freely on `Σ₄`, but `h²` fixes `(1,0) ∈ F_3`.
  Contradiction (`no_equivariant_k3`).
* `k = 2`: `g` is a 4-cycle. `h²` fixes `(1,0)`, so `g²` does, so `g` does (`Fix(g²) = Fix(g)`),
  but `h` fixes no point of `F_2`. Contradiction (`no_equivariant_k2`).
* `k = 1`: `h = −id` has no fixed point on the annulus `F_1`; no constraint arises.

**Consequence.** Read literally (the fibre embeds and its periodic monodromy extends to `Σ₄`),
the equivariance premise keeps only the electron. So the order test of
`EquivariantGenerationBridge` cannot be justified by a literal equivariant embedding; the
generation count three rests on the topological (null-homologous) premise of
`EvenLadderEssentialCurves`, which is the conditional form the owner ruled. Periodic maps
isotopic to `h` are conjugate to `h` (Nielsen), so isotopy does not rescue `k = 2, 3`.

Tier: standard (algebraic curves, group actions). No measured value enters.
-/
import Mathlib.Tactic

namespace QOU.BringsSurface.EvenLadderMonodromyFixedPoints

variable {K : Type*} [CommRing K]

/-- Odd powers of the monodromy fix no point of the fibre `z² + w^{2k} = 1`. -/
theorem fibre_fixed_odd [Nontrivial K] (h2 : (2 : K) ∈ nonZeroDivisors K) (k : ℕ) (c z w : K)
    (hc : c - 1 ∈ nonZeroDivisors K)
    (hF : z ^ 2 + w ^ (2 * k) = 1) (hk : 1 ≤ k) (hz : -z = z) (hw : c * w = w) : False := by
  have hz0 : z = 0 := by
    have : 2 * z = 0 := by linear_combination -hz
    exact (mul_left_mem_nonZeroDivisors_eq_zero_iff h2).mp this
  have hw0 : w = 0 := by
    have : (c - 1) * w = 0 := by linear_combination hw
    exact (mul_left_mem_nonZeroDivisors_eq_zero_iff hc).mp this
  subst hz0; subst hw0
  have : (0 : K) ^ (2 * k) = 0 := zero_pow (by omega)
  rw [this] at hF; norm_num at hF

/-- Even powers fix exactly the points `(z, 0)` with `z² = 1`. -/
theorem fibre_fixed_even_iff_sq (k : ℕ) (hk : 1 ≤ k) (c z w : K)
    (hc : c - 1 ∈ nonZeroDivisors K) (hF : z ^ 2 + w ^ (2 * k) = 1) :
    c * w = w ↔ (w = 0 ∧ z ^ 2 = 1) := by
  constructor
  · intro hw
    have h0 : (c - 1) * w = 0 := by linear_combination hw
    have hw0 : w = 0 := (mul_left_mem_nonZeroDivisors_eq_zero_iff hc).mp h0
    subst hw0
    rw [zero_pow (by omega), add_zero] at hF
    exact ⟨rfl, hF⟩
  · rintro ⟨rfl, -⟩; simp

/-- Without zero divisors, even powers fix exactly the two points `(±1, 0)`. (In `ℤ/8` the points
`(±3, 0)` are fixed as well, so the hypothesis is needed.) -/
theorem fibre_fixed_even [NoZeroDivisors K] (k : ℕ) (hk : 1 ≤ k) (c z w : K) (hc : c ≠ 1)
    (hF : z ^ 2 + w ^ (2 * k) = 1) :
    c * w = w ↔ (w = 0 ∧ (z = 1 ∨ z = -1)) := by
  rw [fibre_fixed_even_iff_sq k hk c z w
    (mem_nonZeroDivisors_of_ne_zero (sub_ne_zero.mpr hc)) hF, sq_eq_one_iff]

/-- The point `(1, 0)` lies on every fibre. -/
theorem one_zero_on_fibre (k : ℕ) (hk : 1 ≤ k) : (1 : K) ^ 2 + (0 : K) ^ (2 * k) = 1 := by
  rw [zero_pow (by omega)]; norm_num

/-- Abstract equivariant embedding: a map `ι : P → X` from fibre points into the surface with
`ι ∘ h = g ∘ ι`, injective. -/
structure EquivariantEmbedding (P X : Type*) (h : P → P) (g : X → X) where
  ι : P → X
  inj : Function.Injective ι
  comm : ∀ p, ι (h p) = g (ι p)

/-- **`k = 3` excluded.** If `g²` acts freely on `X` (order-3 elements of `S₅` on `Σ₄`) and
`h²` fixes a point of the fibre, no equivariant embedding exists. -/
theorem no_equivariant_k3 {P X : Type*} {h : P → P} {g : X → X}
    (e : EquivariantEmbedding P X h g)
    (hfree : ∀ x, g (g x) ≠ x) (p : P) (hp : h (h p) = p) : False := by
  apply hfree (e.ι p)
  rw [← e.comm, ← e.comm, hp]

/-- **`k = 2` excluded.** If every fixed point of `g²` is fixed by `g` (4-cycles on `Σ₄`),
`h²` fixes `p`, and `h` fixes no point, no equivariant embedding exists. -/
theorem no_equivariant_k2 {P X : Type*} {h : P → P} {g : X → X}
    (e : EquivariantEmbedding P X h g)
    (hsq : ∀ x, g (g x) = x → g x = x) (p : P) (hp : h (h p) = p)
    (hnofix : ∀ q, h q ≠ q) : False := by
  have h1 : g (g (e.ι p)) = e.ι p := by rw [← e.comm, ← e.comm, hp]
  have h2 : g (e.ι p) = e.ι p := hsq _ h1
  apply hnofix p
  apply e.inj
  rw [e.comm, h2]

end QOU.BringsSurface.EvenLadderMonodromyFixedPoints
