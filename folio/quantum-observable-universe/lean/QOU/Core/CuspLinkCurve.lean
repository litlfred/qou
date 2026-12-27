import QOU.Core.AngledGluing
import QOU.Core.CuspLinkCuspGroup
import QOU.Core.CuspLinkPolygon

/-!
# Simple normal curves and their lifts to the developed cusp link

A closed normal curve is simple when its segments can be drawn as straight segments in the triangles of the vertex links, so
that two segments in the same triangle are disjoint (`IsSimpleCurve`). `exists_tiles` lifts a closed normal curve to a
sequence of tiles of the developed link. The lift is moved by the element `t` of the cusp group after a period
(`tiles_add_period`). If `t` moves the plane, a simple curve gives a simple periodic curve through the tiles
(`exists_tileCurve`).

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.2, 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkCurve

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkPoint QOU.Core.CuspLinkPolygon QOU.Core.CuspLinkCuspGroup

variable {n : ℕ}

/-- **A simple closed normal curve.** The segment `i` runs straight from the point with weights `e i`, strictly inside the
side through which it enters, to the point with weights `w i`, strictly inside the side through which it leaves. It leaves at
the point where the next segment enters. Two segments in the same triangle are disjoint. -/
structure IsSimpleCurve (G : Gluing n) (s : ℕ → Seg n) (N : ℕ) (e w : ℕ → Fin 4 → ℝ) : Prop where
  enter : ∀ i < N, IsSideWeight (s i).v (s i).enter (e i)
  leave : ∀ i < N, IsSideWeight (s i).v (s i).exit (w i)
  next : ∀ i < N, ∀ a, e (i + 1) (G.perm (s i).tet (s i).exit a) = w i a
  closed : e N = e 0
  disjoint : ∀ i < N, ∀ k < N, i ≠ k → (s i).tet = (s k).tet → (s i).v = (s k).v →
    Disjoint (segment ℝ (e i) (w i)) (segment ℝ (e k) (w k))

variable {G : Gluing n} {pair : Fin n → Fin 4 → SL2C}

/-- **The lift of a curve to the tiles.** -/
theorem exists_tiles {s : ℕ → Seg n} (hs : ∀ i, (s i).Follows G (s (i + 1))) :
    ∃ J : ℕ → LinkIdx G pair ((s 0).tet, (s 0).v), (J 0).1.2 = 1 ∧ ∃ hc : ∀ i, (J i).1.1 = ((s i).tet, (s i).v),
      ∀ i, J (i + 1) = linkCross (J i) (s i).exit (by rw [hc]; exact (s i).exit_ne) := by
  let J : ∀ i, {j : LinkIdx G pair ((s 0).tet, (s 0).v) // j.1.1 = ((s i).tet, (s i).v)} := fun i =>
    Nat.rec ⟨⟨(((s 0).tet, (s 0).v), 1), CuspReach.base⟩, rfl⟩
      (fun i j => ⟨linkCross j.1 (s i).exit (by rw [j.2]; exact (s i).exit_ne), by
        change ((G.partner j.1.1.1.1 _).1, G.perm j.1.1.1.1 _ j.1.1.1.2) = _
        rw [j.2, (hs i).1, (hs i).2.2]⟩) i
  exact ⟨fun i => (J i).1, rfl, fun i => (J i).2, fun i => rfl⟩

/-- **The holonomy of the first segments of a curve** in `SL₂ ℂ`: the product of the face pairings that it crosses. -/
def segHol (pair : Fin n → Fin 4 → SL2C) (s : ℕ → Seg n) : ℕ → SL2C
  | 0 => 1
  | i + 1 => segHol pair s i * (pair (s i).tet (s i).exit)⁻¹

theorem segHol_congr {s s' : ℕ → Seg n} {N : ℕ} (h : ∀ i < N, s i = s' i) : segHol pair s N = segHol pair s' N := by
  induction N with
  | zero => rfl
  | succ N ih => rw [segHol, segHol, ih fun i hi => h i (Nat.lt_succ_of_lt hi), h N (Nat.lt_succ_self N)]

/-- The tiles of a lift, from its holonomy. -/
theorem tiles_segHol {c₀ : Fin n × Fin 4} {s : ℕ → Seg n} {J : ℕ → LinkIdx G pair c₀} (hc : ∀ i, (J i).1.1 = ((s i).tet, (s i).v))
    (hJ : ∀ i, J (i + 1) = linkCross (J i) (s i).exit (by rw [hc]; exact (s i).exit_ne)) (i : ℕ) :
    (J i).1.2 = (J 0).1.2 * segHol pair s i := by
  induction i with
  | zero => rw [segHol, mul_one]
  | succ i ih =>
    rw [hJ, segHol, ← mul_assoc, ← ih]
    change (J i).1.2 * (pair (J i).1.1.1 (s i).exit)⁻¹ = _
    rw [hc]

/-- **After a period the lift is moved by an element of the cusp group.** -/
theorem tiles_add_period {s : ℕ → Seg n} {N : ℕ} (hN : ∀ i, s (i + N) = s i)
    {J : ℕ → LinkIdx G pair ((s 0).tet, (s 0).v)} (h0 : (J 0).1.2 = 1) (hc : ∀ i, (J i).1.1 = ((s i).tet, (s i).v))
    (hJ : ∀ i, J (i + 1) = linkCross (J i) (s i).exit (by rw [hc]; exact (s i).exit_ne)) :
    ∃ ht : CuspReach G pair ((s 0).tet, (s 0).v) ((s 0).tet, (s 0).v) (J N).1.2, ∀ i, J (i + N) = linkIdxSMul ht (J i) := by
  have hcN : (J N).1.1 = ((s 0).tet, (s 0).v) := by rw [hc, ← hN 0, Nat.zero_add]
  have ht := (J N).2
  rw [hcN] at ht
  refine ⟨ht, fun i => ?_⟩
  induction i with
  | zero =>
    rw [Nat.zero_add]
    exact Subtype.ext (Prod.ext (hcN.trans (hc 0).symm) (by simp [linkIdxSMul, h0]))
  | succ i ih =>
    have hcr : ∀ {j j' : LinkIdx G pair ((s 0).tet, (s 0).v)} {k k' : Fin 4} (hk : k ≠ j.1.1.2) (hk' : k' ≠ j'.1.1.2),
        j = j' → k = k' → linkCross j k hk = linkCross j' k' hk' := by rintro j _ k _ _ _ rfl rfl; rfl
    rw [show i + 1 + N = i + N + 1 by ring, hJ, hJ]
    exact (hcr _ (by change (s i).exit ≠ (J i).1.1.2; rw [hc]; exact (s i).exit_ne) ih
      (congrArg Seg.exit (hN i))).trans (linkCross_smul ht _ _ _).symm

/-- **A simple curve gives a simple periodic curve through the tiles**, if its lift is not closed. -/
theorem exists_tileCurve {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C} {ψ : Fin n × Fin 4 → ℂ} (hψ : ∀ c, ψ c ≠ 0)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m) ∧ d ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m))
    (hdet : ∀ i a b, a ≠ b → vdet (W (i, a)) (W (i, b)) ≠ 0) {s : ℕ → Seg n} {N : ℕ} (hN0 : 0 < N)
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (W ((s 0).tet, (s 0).v)) = (μ₀, 0))
    (hs : ∀ i, (s i).Follows G (s (i + 1))) (hN : ∀ i, s (i + N) = s i) {e w : ℕ → Fin 4 → ℝ}
    (h : IsSimpleCurve G s N e w) (hback : ∀ i, (G.partner (s i).tet (s i).exit).2 = G.perm (s i).tet (s i).exit (s i).exit)
    {J : ℕ → LinkIdx G pair ((s 0).tet, (s 0).v)} (h0 : (J 0).1.2 = 1) (hc : ∀ i, (J i).1.1 = ((s i).tet, (s i).v))
    (hJ : ∀ i, J (i + 1) = linkCross (J i) (s i).exit (by rw [hc]; exact (s i).exit_ne))
    (hτ : cuspShift g₀ (J N).1.2 ≠ 0) :
    ∃ C : TileCurve (G := G) (pair := pair) (c₀ := ((s 0).tet, (s 0).v)) W g₀ N (cuspShift g₀ (J N).1.2),
      C.J = J ∧ (∀ i, C.kin i = (s i).enter) ∧ ∀ i, C.kout i = (s i).exit := by
  obtain ⟨ht, hper⟩ := tiles_add_period hN h0 hc hJ
  have hsm : ∀ i, s (i % N) = s i := fun i => by
    have : ∀ m r, s (r + m * N) = s r := fun m r => by
      induction m with
      | zero => simp
      | succ m ih => rw [show r + (m + 1) * N = r + m * N + N by ring, hN, ih]
    have h1 := this (i / N) (i % N)
    rwa [Nat.mod_add_div', eq_comm] at h1
  refine ⟨
    { J := J
      kin := fun i => (s i).enter
      kout := fun i => (s i).exit
      e := fun i => e (i % N)
      w := fun i => w (i % N)
      N_pos := hN0
      τ_ne := hτ
      kin_ne := fun i => by rw [hc]; exact (s i).enter_ne
      kout_ne := fun i => by rw [hc]; exact (s i).exit_ne
      ne := fun i => (s i).ne
      hJ := hJ
      hkin := fun i => by rw [hc, hback, (hs i).2.1]
      he := fun i => by
        rw [hc]
        have := h.enter _ (Nat.mod_lt i hN0)
        rwa [hsm] at this
      hw := fun i => by
        rw [hc]
        have := h.leave _ (Nat.mod_lt i hN0)
        rwa [hsm] at this
      hew := fun i a => by
        rw [hc]
        have h1 := h.next _ (Nat.mod_lt i hN0) a
        rw [hsm] at h1
        change e ((i + 1) % N) _ = _
        rw [← h1]
        obtain h2 | h2 := Nat.lt_or_ge (i % N + 1) N
        · rw [← Nat.mod_add_mod, Nat.mod_eq_of_lt h2]
        · have h3 : i % N + 1 = N := le_antisymm (Nat.mod_lt i hN0) h2
          rw [← Nat.mod_add_mod, h3, Nat.mod_self, h.closed]
      e_per := fun i => by rw [Nat.add_mod_right]
      w_per := fun i => by rw [Nat.add_mod_right]
      kout_per := fun i => by rw [hN]
      J_per := fun i x hx => ?_
      corner_per := fun i => by rw [hc, hc, hN]
      simple := fun i k hi hk hik hik' => by
        rw [hc, hc, Prod.mk.injEq] at hik'
        rw [Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hk]
        exact h.disjoint i hi k hk hik hik'.1 hik'.2 }, rfl, fun _ => rfl, fun _ => rfl⟩
  have hsum : ∑ k, (x k : ℂ) = 1 := by exact_mod_cast congrArg Complex.ofReal hx.sum
  rw [hper i, linkPoint, linkPoint]
  have e1 : ∀ k, (x k : ℂ) * linkVertex W g₀ (linkIdxSMul ht (J i)) k =
      (x k : ℂ) * linkVertex W g₀ (J i) k + x k * cuspShift g₀ (J N).1.2 := fun k => by
    obtain rfl | hk := eq_or_ne k (J i).1.1.2
    · rw [hx.apex]; simp
    · rw [linkVertex_smul_add W g₀ ψ hψ hpv hμ₀ hg₀ hdet ht (J i) k hk]
      ring
  rw [Finset.sum_congr rfl fun k _ => e1 k, Finset.sum_add_distrib, ← Finset.sum_mul, hsum, one_mul]

end QOU.Core.CuspLinkCurve
