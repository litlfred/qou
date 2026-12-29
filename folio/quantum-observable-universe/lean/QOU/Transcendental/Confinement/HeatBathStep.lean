import MathlibExt.InfluenceVariance
import QOU.Transcendental.Confinement.HeatBathAverage

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The heat bath at one link

For a positive weight `W`, the heat bath `Q l K` is the mean of `K` over the link `l` with weight
`W`. `Bath` lists what it is used for. It ignores the link `l`; it is a projection for the mean
with weight `W`, also when `W` is multiplied by a factor that ignores `l` (`proj`); it moves `K` by
at most the dependence of `K` on `l` (`dist`); and it changes the dependence on another link `k`
by at most `J k l` times the dependence on `l` (`infl`).

`bathOf` constructs it for a positive weight `W`, from a bound `J` for the effect of a change of `W`
on the means over one link. `bath` is the case `W = ∏ p, f (hol p U)`, with `f > 0` on a compact
group and `r f a ≤ f b`. Then `J k l = n (1 - r) / (1 + r)`, where `n` counts the plaquettes through
both links. The set of links may be infinite; the set of plaquettes is finite.

A `Coupling` is a family of plaquette weights with a heat bath for every finite set of plaquettes,
in which `J k l = n c` for one constant `c`.

This file has only definitions and no theorem.
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio InfluenceVariance
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G]

/-- The averages over one link with weight `W`, with influences `J`. -/
structure Bath (M : LinkAverage E G) (W : C(E → G, ℝ)) (J : E → E → ℝ) where
  /-- the average over one link with weight `W` -/
  Q : E → C(E → G, ℝ) → C(E → G, ℝ)
  Q_apply : ∀ l K U, Q l K U = M.m (slice l U (W * K)) / M.m (slice l U W)
  ind : ∀ l K U U', (∀ j, j ≠ l → U j = U' j) → Q l K U = Q l K U'
  proj : ∀ l (K H : C(E → G, ℝ)), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') →
    M.I.mean (W * (Q l K * H)) = M.I.mean (W * (K * H))
  dist : ∀ l (K : C(E → G, ℝ)) (d : ℝ),
    (∀ U U', (∀ j, j ≠ l → U j = U' j) → |K U - K U'| ≤ d) → ∀ U, |K U - Q l K U| ≤ d
  infl : ∀ (K : C(E → G, ℝ)) (d : E → ℝ), (∀ k, 0 ≤ d k) →
    (∀ k U U', (∀ j, j ≠ k → U j = U' j) → |K U - K U'| ≤ d k) → ∀ k l, k ≠ l →
    ∀ U U', (∀ j, j ≠ k → U j = U' j) → |Q l K U - Q l K U'| ≤ d k + J k l * d l

/-- The heat bath of a positive weight. The influence `J k l` has to bound how much the mean over
the link `l` of a function of that link moves when the weight changes through the link `k`. -/
noncomputable def bathOf (M : LinkAverage E G) {J : E → E → ℝ} (W : C(E → G, ℝ))
    (hWpos : ∀ U, 0 < W U)
    (hJ : ∀ k l, k ≠ l → ∀ U U', (∀ j, j ≠ k → U j = U' j) → ∀ (u : C(G, ℝ)) (D : ℝ),
      (∀ g g', u g - u g' ≤ D) → |M.m (slice l U W * u) / M.m (slice l U W) -
        M.m (slice l U' W * u) / M.m (slice l U' W)| ≤ J k l * D) :
    Bath M W J :=
  -- monotonicity of the one-link mean
  have monom : ∀ a b : C(G, ℝ), (∀ g, a g ≤ b g) → M.m a ≤ M.m b := fun a b h => by
    have := M.m_nonneg (b - a) fun U => sub_nonneg.2 (h U)
    rw [map_sub] at this; linarith
  have Apos : ∀ l U, 0 < M.A l W U := fun l U => by
    rw [M.A_apply]; exact M.m_pos _ fun g => hWpos _
  -- a factor that ignores the link comes out of the one-link mean
  have pull : ∀ l (H K : C(E → G, ℝ)), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') →
      M.A l (H * K) = H * M.A l K := fun l H K h => by
    ext U
    have e : slice l U (H * K) = algebraMap ℝ C(G, ℝ) (H U) * slice l U K := by
      ext g
      change H (upd l g U) * K (upd l g U) = H U * K (upd l g U)
      rw [h _ U fun j hj => upd_ne hj g U]
    change M.A l (H * K) U = H U * M.A l K U
    rw [M.A_apply, M.A_apply, e, M.m_smul]
  -- the heat bath
  let Q : E → C(E → G, ℝ) → C(E → G, ℝ) := fun l K =>
    ⟨fun U => M.A l (W * K) U / M.A l W U,
      (M.A l (W * K)).continuous.div (M.A l W).continuous fun U => (Apos l U).ne'⟩
  have Qind : ∀ l K U U', (∀ j, j ≠ l → U j = U' j) → Q l K U = Q l K U' := fun l K U U' h => by
    change M.A l (W * K) U / M.A l W U = M.A l (W * K) U' / M.A l W U'
    rw [M.indep l _ U U' h, M.indep l _ U U' h]
  have proj : ∀ l (K H : C(E → G, ℝ)), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') →
      M.I.mean (W * (Q l K * H)) = M.I.mean (W * (K * H)) := fun l K H h => by
    rw [← M.I_A l (W * (Q l K * H)), ← M.I_A l (W * (K * H)), mul_comm W (Q l K * H),
      pull l (Q l K * H) W fun U U' hU => by
        change Q l K U * H U = Q l K U' * H U'; rw [Qind l K U U' hU, h U U' hU],
      show W * (K * H) = H * (W * K) by ring, pull l H (W * K) h]
    congr 1
    ext U
    change M.A l (W * K) U / M.A l W U * H U * M.A l W U = H U * M.A l (W * K) U
    have := (Apos l U).ne'
    field_simp
  have dist : ∀ l (K : C(E → G, ℝ)) (d : ℝ),
      (∀ U U', (∀ j, j ≠ l → U j = U' j) → |K U - K U'| ≤ d) → ∀ U, |K U - Q l K U| ≤ d := by
    intro l K d h U
    have hw := Apos l U
    have hs' : ∀ g, |K (upd l g U) - K U| ≤ d := fun g => h _ _ fun j hj => upd_ne hj g U
    have h1 : M.A l (W * K) U ≤ (K U + d) * M.A l W U := by
      rw [M.A_apply, M.A_apply, ← M.m_smul]
      refine monom _ _ fun g => ?_
      change W (upd l g U) * K (upd l g U) ≤ (K U + d) * W (upd l g U)
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_right (by linarith [(abs_le.1 (hs' g)).2]) (hWpos _).le
    have h2 : (K U - d) * M.A l W U ≤ M.A l (W * K) U := by
      rw [M.A_apply, M.A_apply, ← M.m_smul]
      refine monom _ _ fun g => ?_
      change (K U - d) * W (upd l g U) ≤ W (upd l g U) * K (upd l g U)
      rw [mul_comm (W _)]
      exact mul_le_mul_of_nonneg_right (by linarith [(abs_le.1 (hs' g)).1]) (hWpos _).le
    have h3 : Q l K U ≤ K U + d := (div_le_iff₀ hw).2 h1
    have h4 : K U - d ≤ Q l K U := (le_div_iff₀ hw).2 h2
    exact abs_le.2 ⟨by linarith, by linarith⟩
  -- the influence of the link `k` on the average over the link `l`
  have infl : ∀ (K : C(E → G, ℝ)) (d : E → ℝ), (∀ k, 0 ≤ d k) →
      (∀ k U U', (∀ j, j ≠ k → U j = U' j) → |K U - K U'| ≤ d k) → ∀ k l, k ≠ l →
      ∀ U U', (∀ j, j ≠ k → U j = U' j) → |Q l K U - Q l K U'| ≤ d k + J k l * d l := by
    intro K d hd h k l hkl U U' hU
    let w := slice l U W
    let w' := slice l U' W
    let u := slice l U K
    let u' := slice l U' K
    have wpos : ∀ g, 0 < w g := fun g => hWpos _
    have z0 : 0 < M.m w := M.m_pos _ wpos
    have eQ : Q l K U = M.m (w * u) / M.m w := by
      change M.A l (W * K) U / M.A l W U = _; rw [M.A_apply, M.A_apply]; rfl
    have eQ' : Q l K U' = M.m (w' * u') / M.m w' := by
      change M.A l (W * K) U' / M.A l W U' = _; rw [M.A_apply, M.A_apply]; rfl
    -- first change the function
    have a1 : |M.m (w * u) / M.m w - M.m (w * u') / M.m w| ≤ d k := by
      have huu : ∀ g, |u g - u' g| ≤ d k := fun g =>
        h k _ _ fun j hj => by rw [upd, upd, hU j hj]
      have b1 : M.m (w * u) - M.m (w * u') ≤ d k * M.m w := by
        rw [← map_sub, ← M.m_smul]
        refine monom _ _ fun g => ?_
        change w g * u g - w g * u' g ≤ d k * w g
        nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (huu g)).2 (wpos g).le]
      have b2 : M.m (w * u') - M.m (w * u) ≤ d k * M.m w := by
        rw [← map_sub, ← M.m_smul]
        refine monom _ _ fun g => ?_
        change w g * u' g - w g * u g ≤ d k * w g
        nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (huu g)).1 (wpos g).le]
      rw [← sub_div, abs_div, abs_of_pos z0, div_le_iff₀ z0]
      exact abs_le.2 ⟨by linarith, b1⟩
    -- then change the weight
    have a2 := hJ k l hkl U U' hU u' (d l) fun g g' =>
      (abs_le.1 (h l (upd l g U') (upd l g' U') fun j hj => by rw [upd_ne hj, upd_ne hj])).2
    rw [eQ, eQ']
    exact (abs_sub_le _ (M.m (w * u') / M.m w) _).trans (add_le_add a1 a2)
  { Q := Q
    Q_apply := fun l K U => by
      change M.A l (W * K) U / M.A l W U = _
      rw [M.A_apply, M.A_apply]
    ind := Qind
    proj := proj
    dist := dist
    infl := infl }

/-- The heat bath of a product weight whose factors vary little. -/
noncomputable def bath [CompactSpace G] (M : LinkAverage E G) {N : E → P → ℕ}
    {hol : P → (E → G) → G} (hN : Uses N hol) {f : G → ℝ} {r : ℝ} (hf : ∀ a, 0 < f a) (hr0 : 0 < r)
    (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b) (W : C(E → G, ℝ))
    (hW : ∀ U, W U = ∏ p, f (hol p U)) :
    Bath M W fun k l => common N k l * ((1 - r) / (1 + r)) :=
  have hWpos : ∀ U, 0 < W U := fun U => by rw [hW]; exact prod_pos fun p _ => hf _
  bathOf M W hWpos fun k l _ U U' hU u' d hu => by
    have monom : ∀ a b : C(G, ℝ), (∀ g, a g ≤ b g) → M.m a ≤ M.m b := fun a b h => by
      have := M.m_nonneg (b - a) fun U => sub_nonneg.2 (h U)
      rw [map_sub] at this; linarith
    have hd : 0 ≤ d := by have := hu 1 1; rwa [sub_self] at this
    obtain ⟨κ, hκ, hw⟩ := weight_ratio (N := N) (hol := hol) hN hf hr0 hr1 hr (l := l) hU
    set R := r ^ common N k l with hR
    have hR0 : 0 < R := pow_pos hr0 _
    have hR1 : R ≤ 1 := pow_le_one₀ hr0.le hr1
    let w := slice l U W
    let w' := slice l U' W
    have hw1 : ∀ g, R * (κ * w g) ≤ w' g := fun g => by
      change R * (κ * W (upd l g U)) ≤ W (upd l g U')
      rw [hW, hW]; exact (hw g).1
    have hw2 : ∀ g, R * w' g ≤ κ * w g := fun g => by
      change R * W (upd l g U') ≤ κ * W (upd l g U)
      rw [hW, hW]; exact (hw g).2
    have wpos : ∀ g, 0 < w g := fun g => hWpos _
    have wpos' : ∀ g, 0 < w' g := fun g => hWpos _
    have z0 : 0 < M.m w := M.m_pos _ wpos
    have z0' : 0 < M.m w' := M.m_pos _ wpos'
    -- then change the weight
    have a2 : |M.m (w * u') / M.m w - M.m (w' * u') / M.m w'| ≤ (1 - R) / (1 + R) * d := by
      obtain ⟨g₀, -, h₀⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty u'.continuous.continuousOn
      have c1 : ∀ g, 0 ≤ u' g - u' g₀ := fun g => sub_nonneg.2 (h₀ (Set.mem_univ g))
      have c2 : ∀ g, 0 ≤ u' g₀ + d - u' g := fun g => by
        have := hu g g₀
        linarith
      -- integrals against the distances to the two ends
      let up : C(G, ℝ) := u' - algebraMap ℝ C(G, ℝ) (u' g₀)
      let dn : C(G, ℝ) := algebraMap ℝ C(G, ℝ) (u' g₀ + d) - u'
      have eup : ∀ v : C(G, ℝ), M.m (v * up) = M.m (v * u') - u' g₀ * M.m v := fun v => by
        rw [← M.m_smul, ← map_sub]; congr 1; ring
      have edn : ∀ v : C(G, ℝ), M.m (v * dn) = (u' g₀ + d) * M.m v - M.m (v * u') := fun v => by
        rw [← M.m_smul, ← map_sub]; congr 1; ring
      have low : ∀ x : C(G, ℝ), (∀ g, 0 ≤ x g) → R * (κ * M.m (w * x)) ≤ M.m (w' * x) :=
        fun x hx => by
          rw [← M.m_smul, ← M.m_smul]
          refine monom _ _ fun g => ?_
          change R * (κ * (w g * x g)) ≤ w' g * x g
          have := mul_le_mul_of_nonneg_right (hw1 g) (hx g)
          linarith
      have high : ∀ x : C(G, ℝ), (∀ g, 0 ≤ x g) → R * M.m (w' * x) ≤ κ * M.m (w * x) :=
        fun x hx => by
          rw [← M.m_smul, ← M.m_smul]
          refine monom _ _ fun g => ?_
          change R * (w' g * x g) ≤ κ * (w g * x g)
          have := mul_le_mul_of_nonneg_right (hw2 g) (hx g)
          linarith
      exact abs_avg_sub_avg hR0 hR1 hκ hd z0 z0'
        (M.m_nonneg (w * up) fun g => mul_nonneg (wpos g).le (c1 g))
        (M.m_nonneg (w * dn) fun g => mul_nonneg (wpos g).le (c2 g))
        (M.m_nonneg (w' * up) fun g => mul_nonneg (wpos' g).le (c1 g))
        (M.m_nonneg (w' * dn) fun g => mul_nonneg (wpos' g).le (c2 g))
        (eup w) (edn w) (eup w') (edn w') (low up c1) (high up c1) (low dn c2) (high dn c2)
    exact a2.trans (mul_le_mul_of_nonneg_right (influence_pow hr0 hr1 _) hd)

/-- The number of plaquettes of `Λ` through both links. -/
def shared {P : Type*} (edges : P → Finset E) (Λ : Finset P) (k l : E) : ℕ :=
  common (fun k (p : Λ) => if k ∈ edges p.1 then 1 else 0) k l

/-- A family of plaquette weights in which each common plaquette carries an influence of at most `c`
from one link to another. The weight `w p` is positive and depends only on the links in `edges p`. -/
structure Coupling {P : Type*} (M : LinkAverage E G) (edges : P → Finset E) (w : P → C(E → G, ℝ))
    (c : ℝ) where
  pos : ∀ p U, 0 < w p U
  loc : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → w p U = w p U'
  nonneg : 0 ≤ c
  bath : ∀ Λ : Finset P, Bath M (∏ p ∈ Λ, w p) fun k l => shared edges Λ k l * c

/-- Plaquette weights `f (hol p U)` on any compact group, with `r f a ≤ f b`, form a coupling with
constant `(1 - r) / (1 + r)`. -/
noncomputable def Coupling.ofRatio [CompactSpace G] {P : Type*} (M : LinkAverage E G)
    {edges : P → Finset E} {hol : P → (E → G) → G}
    (hhol : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → hol p U = hol p U') {f : G → ℝ} {r : ℝ}
    (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    {w : P → C(E → G, ℝ)} (hw : ∀ p U, w p U = f (hol p U)) :
    Coupling M edges w ((1 - r) / (1 + r)) where
  pos p U := by rw [hw]; exact hf _
  loc p U U' h := by rw [hw, hw, hhol p U U' h]
  nonneg := div_nonneg (by linarith) (by linarith)
  bath Λ := HeatBath.bath M (hol := fun p : Λ => hol p.1) (fun k p h U U' hU =>
      hhol _ _ _ fun j hj => hU j fun e => by subst e; simp [hj] at h) hf hr0 hr1 hr _ fun U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply, ← prod_coe_sort Λ fun p => w p U]
    exact prod_congr rfl fun p _ => hw _ _

end QOU.Transcendental.Confinement.HeatBath
