import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Hom.End
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import QOU.BringsSurface.TileHolonomy

/-!
# The twisted Dirac operator with tile holonomies that need not commute

`QOU.Observations.TwistedCellDirac.plaquette_curvature` is stated for phases in a commutative
ring.  Here the transports are arbitrary additive endomorphisms of the values `M`, so any ring
acting on `M` is covered.

* `face_curvature`, `face_flat_iff`, `d1_d0`: twisted coboundary, then the transported face map, is
  `H - 1` on every face, with `H` the ordered holonomy.
* `cocurvature_inner`, `cocurvature_base`: the other composite is `H⁻¹ - 1` at the base vertex.
* `weighted_trace_blind`: the diagonal of a Laplacian only counts edges, so no weighted trace of
  `D²` sees the connection.
* `trace_D_sq`: the cyclic traces of `D²` and `D⁴`, for one graded operator in a ring.
* `trace_curvature_sum`, `tile_gauge`: the curvature part of `tr D⁴` is a sum over faces of
  `τ (2 - H - H⁻¹)`, each term independent of the frame (the Wilson action).
* `unipotent_curvature_divided`, `borromean_curvature`, `crossing_curvature`: the curvature blocks
  of the three tiles of `TileHolonomy`.
* `trace_from_tile`: when `H` and `H⁻¹` have equal trace, twice the trace of `H` is twice that of
  `1` minus the tile's term.
-/

set_option autoImplicit false
namespace QOU.BringsSurface.TwistedTile
open Finset

section Face
variable {A M : Type*} [Ring A] [AddCommGroup M]

/-- Ordered transport along the first `i` edges: `T_{i+1} = T_i * u_i`. -/
def T (u : ℕ → A) : ℕ → A
  | 0 => 1
  | i + 1 => T u i * u i

/-- Reverse transport. -/
def T' (w : ℕ → A) : ℕ → A
  | 0 => 1
  | i + 1 => w i * T' w i

/-- **Curvature of a face, transports not assumed to commute.** -/
theorem face_curvature (u : ℕ → AddMonoid.End M) (φ : ℕ → M) (k : ℕ) (hφ : φ k = φ 0) :
    ∑ i ∈ range k, T u i (u i (φ (i + 1)) - φ i) = (T u k - 1) (φ 0) := by
  have h : ∀ i, T u i (u i (φ (i + 1)) - φ i) = T u (i+1) (φ (i+1)) - T u i (φ i) := by
    intro i; rw [map_sub]; rfl
  simp_rw [h]
  rw [sum_range_sub (fun i => T u i (φ i)) k, hφ]
  rfl

/-- Flat on every cochain exactly when the holonomy is `1`. -/
theorem face_flat_iff (u : ℕ → AddMonoid.End M) (k : ℕ) :
    (∀ φ : ℕ → M, φ k = φ 0 →
      ∑ i ∈ range k, T u i (u i (φ (i + 1)) - φ i) = 0) ↔ T u k = 1 := by
  constructor
  · intro h
    refine AddMonoidHom.ext fun m => ?_
    have := h (fun _ => m) rfl
    rw [face_curvature u (fun _ => m) k rfl] at this
    exact sub_eq_zero.mp this
  · intro H φ hφ
    rw [face_curvature u φ k hφ, H, sub_self]
    rfl

/-- `T'` inverts `T` when `w` inverts `u`. -/
theorem T_mul_T' (u w : ℕ → A) (h : ∀ i, u i * w i = 1) (k : ℕ) : T u k * T' w k = 1 := by
  induction k with
  | zero => simp [T, T']
  | succ k ih =>
    simp only [T, T']
    rw [mul_assoc, ← mul_assoc (u k), h, one_mul, ih]

/-- **Cocurvature, inner vertices**: the coboundary of the transported face value cancels at
every vertex `v_{i+1}` other than the base. -/
theorem cocurvature_inner (w : ℕ → AddMonoid.End M) (ψ : M) (i : ℕ) :
    w i (T' w i ψ) - T' w (i+1) ψ = 0 := sub_self _

/-- **Cocurvature, base vertex**: what is left is `H⁻¹ - 1`. -/
theorem cocurvature_base (w : ℕ → AddMonoid.End M) (ψ : M) (k : ℕ) :
    w k (T' w k ψ) - T' w 0 ψ = (T' w (k+1) - 1) ψ := rfl

end Face

section Complex
/-! All faces at once: vertices `V`, faces `Φ`, each face a closed walk of `k f` steps, a
transport `u a b` for each ordered pair. -/
variable {M V Φ : Type*} [AddCommGroup M]

/-- Twisted coboundary on functions. -/
def d0 (u : V → V → AddMonoid.End M) (φ : V → M) (a b : V) : M := u a b (φ b) - φ a
/-- Holonomy of a face. -/
def hol (u : V → V → AddMonoid.End M) (k : Φ → ℕ) (v : Φ → ℕ → V) (f : Φ) : AddMonoid.End M :=
  T (fun i => u (v f i) (v f (i+1))) (k f)
/-- Twisted face map. -/
def d1 (u : V → V → AddMonoid.End M) (k : Φ → ℕ) (v : Φ → ℕ → V) (χ : V → V → M) (f : Φ) : M :=
  ∑ i ∈ range (k f), T (fun i => u (v f i) (v f (i+1))) i (χ (v f i) (v f (i+1)))

/-- `d₁ d₀ = H_f − 1` on each face of any complex. -/
theorem d1_d0 (u : V → V → AddMonoid.End M) (k : Φ → ℕ) (v : Φ → ℕ → V) (hv : ∀ f, v f (k f) = v f 0)
    (φ : V → M) (f : Φ) : d1 u k v (d0 u φ) f = (hol u k v f - 1) (φ (v f 0)) := by
  have := face_curvature (fun i => u (v f i) (v f (i+1))) (fun i => φ (v f i)) (k f)
    (by simp [hv f])
  simpa [d1, d0, hol] using this
end Complex

section Trace
variable {E S : Type*} [Ring E] [AddCommGroup S]

/-- One tile's part of the trace. -/
theorem tile_block (H H' : E) (h : H * H' = 1) : (H - 1) * (H' - 1) = 2 - H - H' := by
  have : (H - 1) * (H' - 1) = H * H' - H - H' + 1 := by noncomm_ring
  rw [this, h]; rw [← one_add_one_eq_two]; abel

/-- **Additivity over faces.**  Curvature blocks `H_f − 1` from the base vertex of `f` to `f`,
cocurvature blocks `H_f⁻¹ − 1` back; the trace of their composite is a sum over faces. -/
theorem trace_curvature_sum {V Φ : Type*} [Fintype V] [Fintype Φ] [DecidableEq V]
    (τ : E →+ S) (b : Φ → V) (H H' : Φ → E) (h : ∀ f, H f * H' f = 1) :
    ∑ f, τ (∑ v, (if b f = v then H f - 1 else 0) * (if b f = v then H' f - 1 else 0))
      = ∑ f, τ (2 - H f - H' f) := by
  refine sum_congr rfl fun f _ => ?_
  congr 1
  rw [Finset.sum_eq_single (b f)]
  · simp [tile_block _ _ (h f)]
  · intro v _ hv; simp [Ne.symm hv]
  · simp

/-- Each summand is unchanged by a change of frame, for a cyclic trace. -/
theorem tile_gauge (τ : E →+ S) (hτ : ∀ x y, τ (x * y) = τ (y * x)) (g g' H H' : E)
    (hg : g' * g = 1) (hg' : g * g' = 1) :
    τ (2 - g * H * g' - g * H' * g') = τ (2 - H - H') := by
  have e : 2 - g * H * g' - g * H' * g' = g * ((2 - H - H') * g') := by
    have : g * ((2 - H - H') * g') = 2 * (g * g') - g * H * g' - g * H' * g' := by noncomm_ring
    rw [this, hg', mul_one]
  rw [e, hτ, mul_assoc, hg, mul_one]

/-- **The traces of `D²` and `D⁴`.**  `d₀ : 0→1`, `d₁ : 1→2`, `s₀ : 1→0`, `s₁ : 2→1` as
elements of one ring (products written right to left), non-composable products zero. -/
theorem trace_D_sq (τ : E →+ S) (hτ : ∀ x y, τ (x * y) = τ (y * x)) (d₀ d₁ s₀ s₁ p₀ p₁ p₂ : E)
    (h₀ : d₀ = p₁ * d₀ * p₀) (h₁ : d₁ = p₂ * d₁ * p₁) (k₀ : s₀ = p₀ * s₀ * p₁)
    (k₁ : s₁ = p₁ * s₁ * p₂)
    (o01 : p₀ * p₁ = 0) (o10 : p₁ * p₀ = 0) (o02 : p₀ * p₂ = 0) (o20 : p₂ * p₀ = 0)
    (o12 : p₁ * p₂ = 0) (o21 : p₂ * p₁ = 0) :
    τ ((d₀ + d₁ + s₀ + s₁) * (d₀ + d₁ + s₀ + s₁)) = 2 • τ (s₀ * d₀) + 2 • τ (d₁ * s₁)
    ∧ τ ((d₀ + d₁ + s₀ + s₁) * (d₀ + d₁ + s₀ + s₁) * ((d₀ + d₁ + s₀ + s₁) * (d₀ + d₁ + s₀ + s₁)))
      = 2 • τ (s₀ * d₀ * (s₀ * d₀)) + 2 • τ (d₁ * s₁ * (d₁ * s₁))
        + 4 • τ ((d₁ * d₀) * (s₀ * s₁)) := by
  have z : ∀ {a b l r m n : E}, a = l * a * m → b = n * b * r → m * n = 0 → a * b = 0 := by
    intro a b l r m n ha hb hmn
    rw [ha, hb, show l * a * m * (n * b * r) = l * a * (m * n) * b * r by noncomm_ring, hmn]
    simp
  have a1 := z h₀ h₀ o01
  have a2 := z h₀ h₁ o02
  have a3 := z h₀ k₁ o01
  have a4 := z h₁ h₁ o12
  have a5 := z h₁ k₀ o10
  have a6 := z k₀ h₁ o12
  have a7 := z k₀ k₀ o10
  have a8 := z k₁ h₀ o21
  have a9 := z k₁ k₀ o20
  have a10 := z k₁ k₁ o21
  have sq : (d₀ + d₁ + s₀ + s₁) * (d₀ + d₁ + s₀ + s₁)
      = (s₀ * d₀ + d₁ * s₁ + d₁ * d₀ + s₀ * s₁) + (d₀ * s₀ + s₁ * d₁) := by
    simp only [mul_add, add_mul, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10]
    abel
  constructor
  · rw [sq]
    -- the two off-diagonal blocks have trace zero
    have t1 : τ (d₁ * d₀) = 0 := by rw [hτ, a2, map_zero]
    have t2 : τ (s₀ * s₁) = 0 := by rw [hτ, a9, map_zero]
    simp only [map_add, t1, t2]
    rw [hτ d₀ s₀, hτ s₁ d₁]
    abel
  · rw [sq]
    have e : ((s₀ * d₀ + d₁ * s₁ + d₁ * d₀ + s₀ * s₁) + (d₀ * s₀ + s₁ * d₁))
        * ((s₀ * d₀ + d₁ * s₁ + d₁ * d₀ + s₀ * s₁) + (d₀ * s₀ + s₁ * d₁))
        = s₀ * d₀ * (s₀ * d₀) + d₁ * s₁ * (d₁ * s₁) + d₁ * d₀ * (s₀ * s₁)
          + s₀ * s₁ * (d₁ * d₀) + d₀ * s₀ * (d₀ * s₀) + s₁ * d₁ * (s₁ * d₁)
          + d₀ * s₀ * (s₁ * d₁) + s₁ * d₁ * (d₀ * s₀)
          + (s₀ * d₀ * (s₀ * s₁) + s₀ * s₁ * (d₁ * s₁) + d₁ * d₀ * (s₀ * d₀)
          + d₁ * s₁ * (d₁ * d₀)) := by
      have r : ∀ {a b : E}, a * b = 0 → ∀ c, a * (b * c) = 0 := by
        intro a b h c; rw [← mul_assoc, h, zero_mul]
      simp only [mul_add, add_mul, mul_assoc,
        r a1, r a2, r a3, r a4, r a5, r a6, r a7, r a8, r a9, r a10, mul_zero, zero_add, add_zero]
      abel
    have c1 : τ (s₀ * s₁ * (d₁ * d₀)) = τ (d₁ * d₀ * (s₀ * s₁)) := hτ _ _
    have c2 : τ (d₀ * s₀ * (d₀ * s₀)) = τ (s₀ * d₀ * (s₀ * d₀)) := by
      rw [show d₀ * s₀ * (d₀ * s₀) = d₀ * (s₀ * d₀ * s₀) by noncomm_ring, hτ]
      congr 1; noncomm_ring
    have c3 : τ (s₁ * d₁ * (s₁ * d₁)) = τ (d₁ * s₁ * (d₁ * s₁)) := by
      rw [show s₁ * d₁ * (s₁ * d₁) = s₁ * (d₁ * s₁ * d₁) by noncomm_ring, hτ]
      congr 1; noncomm_ring
    have c4 : τ (d₀ * s₀ * (s₁ * d₁)) = τ (d₁ * d₀ * (s₀ * s₁)) := by
      rw [show d₀ * s₀ * (s₁ * d₁) = (d₀ * s₀ * s₁) * d₁ by noncomm_ring, hτ]
      congr 1; noncomm_ring
    have c5 : τ (s₁ * d₁ * (d₀ * s₀)) = τ (d₁ * d₀ * (s₀ * s₁)) := by
      rw [show s₁ * d₁ * (d₀ * s₀) = s₁ * (d₁ * d₀ * s₀) by noncomm_ring, hτ]
      congr 1; noncomm_ring
    have n1 : τ (s₀ * d₀ * (s₀ * s₁)) = 0 := by
      rw [show s₀ * d₀ * (s₀ * s₁) = (s₀ * d₀ * s₀) * s₁ by noncomm_ring, hτ,
        show s₁ * (s₀ * d₀ * s₀) = (s₁ * s₀) * d₀ * s₀ by noncomm_ring, a9]; simp
    have n2 : τ (s₀ * s₁ * (d₁ * s₁)) = 0 := by
      rw [show s₀ * s₁ * (d₁ * s₁) = (s₀ * s₁ * d₁) * s₁ by noncomm_ring, hτ,
        show s₁ * (s₀ * s₁ * d₁) = (s₁ * s₀) * s₁ * d₁ by noncomm_ring, a9]; simp
    have n3 : τ (d₁ * d₀ * (s₀ * d₀)) = 0 := by
      rw [show d₁ * d₀ * (s₀ * d₀) = (d₁ * d₀ * s₀) * d₀ by noncomm_ring, hτ,
        show d₀ * (d₁ * d₀ * s₀) = (d₀ * d₁) * d₀ * s₀ by noncomm_ring, a2]; simp
    have n4 : τ (d₁ * s₁ * (d₁ * d₀)) = 0 := by
      rw [show d₁ * s₁ * (d₁ * d₀) = (d₁ * s₁ * d₁) * d₀ by noncomm_ring, hτ,
        show d₀ * (d₁ * s₁ * d₁) = (d₀ * d₁) * s₁ * d₁ by noncomm_ring, a2]; simp
    rw [e]
    simp only [map_add, c1, c2, c3, c4, c5, n1, n2, n3, n4]
    abel

end Trace

section Tiles
variable {A : Type*} [Ring A]

/-- **Full-twist (Borromean) tile in the Hecke relation** `x² = h x + 1`: the curvature block
is exactly `h²` times a commutator times units. -/
theorem borromean_curvature (h x y a b : A) (hx : h * x = x * h) (hy : h * y = y * h)
    (qx : x * x = h * x + 1) (qy : y * y = h * y + 1)
    (ha' : x * x * a = 1) (hb' : y * y * b = 1) :
    x * x * (y * y) * a * b - 1 = h^2 * (x * y - y * x) * a * b := by
  have hc := TileHolonomy.hecke_tile hx hy qx qy
  rw [← hc, sub_mul, sub_mul]
  congr 1
  rw [show y * y * (x * x) * a * b = y * y * ((x * x * a) * b) by noncomm_ring, ha', one_mul, hb']

/-- The crossing tile is not close to flat: no factor `h` appears. -/
theorem crossing_curvature (x y y' : A) (hy : y' * y = 1) : y' * x - 1 = y' * (x - y) := by
  rw [mul_sub, hy]

/-- The same curvature with the two factors `t` of the divided connection taken out: what is
left is the commutator `EF - FE` plus terms that vanish with `t`. -/
theorem unipotent_curvature_divided (t E F : A) (hE : t * E = E * t) (hF : t * F = F * t)
    (h1 : E * E = 0) (h2 : F * F = 0) (h3 : E * F * E = E) (h4 : F * E * F = F) :
    (1 + t * E) * (1 + t * F) * (1 - t * E) * (1 - t * F) - 1
      = t^2 * ((E * F - F * E) + t * (F - E) + t^2 * (E * F)) := by
  rw [TileHolonomy.tile_unipotent t hE hF h1 h2 h3 h4]; noncomm_ring

/-- If the operator is `t` times a divided operator, `t` central, its square is `t²` times
the divided square. -/
theorem divided_square (t D : A) (ht : t * D = D * t) : t * D * (t * D) = t^2 * (D * D) := by
  rw [mul_assoc, ← mul_assoc D, ← ht]; noncomm_ring
end Tiles

section Blind
variable {A V Ed : Type*} [Ring A]

/-- **Every diagonal block of a Laplacian is blind to the connection.**  At a cell `v`, if going
out along each incident edge and back is the identity, the block is the number of edges.  So a
trace with any weight on cells, cyclic or not, cannot see the twist in `D²`. -/
theorem diagonal_blind (inc : V → Finset Ed) (d s : V → Ed → A)
    (h : ∀ v, ∀ e ∈ inc v, s v e * d v e = 1) (v : V) :
    ∑ e ∈ inc v, s v e * d v e = ((inc v).card : A) := by
  rw [sum_congr rfl (h v)]; simp

theorem weighted_trace_blind [Fintype V] {S : Type*} [AddCommGroup S] (τ : V → A →+ S)
    (inc : V → Finset Ed) (d s : V → Ed → A) (h : ∀ v, ∀ e ∈ inc v, s v e * d v e = 1) :
    ∑ v, τ v (∑ e ∈ inc v, s v e * d v e) = ∑ v, (inc v).card • τ v 1 := by
  refine sum_congr rfl fun v _ => ?_
  rw [diagonal_blind inc d s h v, ← nsmul_one, map_nsmul]

/-- When `H` and `H⁻¹` have the same trace, the trace of the holonomy is the trace of `1` minus
half the tile's part of `tr D⁴`. -/
theorem trace_from_tile {S : Type*} [AddCommGroup S] (τ : A →+ S) (H H' : A)
    (h : τ H = τ H') : 2 • τ H = 2 • τ 1 - τ (2 - H - H') := by
  have : τ (2:A) = 2 • τ 1 := by rw [← one_add_one_eq_two, map_add, two_nsmul]
  rw [map_sub, map_sub, this, ← h, two_nsmul]; abel
end Blind

end QOU.BringsSurface.TwistedTile
