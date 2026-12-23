import CompactQuantumMetrics.FourDCalculus.Connection
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false

/-!
# Invariant contractions of a curvature two-form with two coframe legs

`R` is a commutative ring, `q` a unit, `V = E₊ ⊗ E₋` the left-invariant one-forms of the
four-dimensional calculus on `O_q(SL_2)`, `σ` Woronowicz's braiding, `Ω² = V ⊗ V / ker (σ - 1)`.
Lowering an index with the central metric, an invariant contraction of a two-form with two coframe
legs is a morphism of bicovariant bimodules `T : V ⊗ V → V ⊗ V` that vanishes on `ker (σ - 1)`.

* `contraction_iff`, `ctr_injective`: these are `ctr e a b`, with `(a, b)` arbitrary and unique.
  `ctr e 1 1` is the Ricci lift (the `ε` contraction) and `ctr e 1 (-1)` is the difference of its
  two chiral halves (the Holst contraction).
* `flip_ctr`: the symmetry of the calculus over the involution `q ↔ q⁻¹` carries `(a, b)` to
  `(bar b, bar a)`; so it leaves the pairs `(a, bar a)`.
* `two_invariant_contractions`: two of them with different ratio `a : b`.
* `ricci_chiral`, `torsionFree_ricci`: on the curvature of a connection `v ↦ θ ⊗ v - S (v ⊗ θ)`, `S = tau A B B D`, the
  two chiral contractions agree, so the contraction depends only on `a + b`. Every torsion-free bicovariant bimodule connection is of this form.
* `supertrace_kills_holst`, `trace_kills_palatini`: on a Clifford algebra with four generators a
  supertrace gives only the `ε` contraction and a trace only the `δ` contraction.
-/

namespace QOU.PreTranscription.T2CoframeSoldering

open Finset QOU.FourDCalculus QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-! ### The module of contractions -/

/-- `a` times the projection on one chiral half of `Ω²` plus `b` times the projection on the
other; `e` is the inverse of `[2]_q`. -/
abbrev ctr (e a b : R) := tau q 0 (-(a * e)) (-(b * e)) (-((a + b) * e ^ 2))

/-- `T` is an invariant contraction. -/
structure IsContraction (T : _) : Prop where
  hom : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T
  kills : ∀ t : V × V → R, sig q t = t → T t = 0

variable {q}

theorem tau_eq (A B C D : R) (t : V × V → R) :
    tau q A B C D t = mid q (q : R) (pairs q A B C D (mid q p t)) := rfl

theorem tau_mid (A B C D : R) (s : P × P → R) :
    mid q p (tau q A B C D (mid q (q : R) s)) = pairs q A B C D s := by
  simp only [tau_eq, mid_mid']

/-- The four coefficients of a morphism are determined by it. -/
theorem tau_injective {A B C D A' B' C' D' : R} (h : tau q A B C D = tau q A' B' C' D') :
    A = A' ∧ B = B' ∧ C = C' ∧ D = D' := by
  have key : ∀ s x, pairs q A B C D s x = pairs q A' B' C' D' s x := by
    intro s x; rw [← tau_mid, ← tau_mid, h]
  have h1 := key (sg ((𝟎, 𝟎), (𝟎, 𝟎))) ((𝟎, 𝟎), (𝟎, 𝟎))
  have h2 := key (sg ((𝟏, 𝟎), (𝟎, 𝟎))) ((𝟎, 𝟏), (𝟎, 𝟎))
  have h3 := key (sg ((𝟎, 𝟎), (𝟏, 𝟎))) ((𝟎, 𝟎), (𝟎, 𝟏))
  have h4 := key (sg ((𝟏, 𝟎), (𝟏, 𝟎))) ((𝟎, 𝟏), (𝟎, 𝟏))
  simp [pairs_apply, sg, cup] at h1 h2 h3 h4
  exact ⟨h1, h2, h3, h4⟩

/-- **The invariant contractions.** If no `qⁿ - 1` is a zero divisor and `[2]_q` is a unit, they are
exactly the `ctr e a b`. -/
theorem contraction_iff (hq : Generic q) {e : R} (he : (q + p) * e = 1) (T : _) :
    IsContraction q T ↔ ∃ a b : R, T = ctr q e a b := by
  have h : (q : R) * p = 1 := q.mul_inv
  constructor
  · rintro ⟨hh, hk⟩
    obtain ⟨A, B, C, D, rfl⟩ := hom_VV hq hh
    have fk : ∀ s, pairs q 0 p (q : R) 1 s = 0 → pairs q A B C D s = 0 := by
      intro s hs0
      have := congrArg (mid q p) (hk (mid q (q : R) s) ((sig_fix_iff q _).2 (by rwa [mid_mid'])))
      simpa [tau, mid_mid'] using this
    have hA : A = 0 := by
      have := congrFun (fk (sg ((𝟎, 𝟎), (𝟎, 𝟎))) (by
        funext x; simp [pairs_apply, sg])) ((𝟎, 𝟎), (𝟎, 𝟎))
      simpa [pairs_apply, sg, cup] using this
    subst hA
    have hD := congrFun (fk (cc q) (by
      funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
      cases a <;> cases b <;> cases c <;> cases d <;> simp [pairs_apply, cc, cup] <;> grind))
      ((𝟎, 𝟏), (𝟎, 𝟏))
    simp [pairs_apply, cup, cc] at hD
    refine ⟨-((q + p) * B), -((q + p) * C), ?_⟩
    have eB : B = -(-((q + p) * B) * e) := by linear_combination (-B) * he
    have eC : C = -(-((q + p) * C) * e) := by linear_combination (-C) * he
    have eD : D = -((-((q + p) * B) + -((q + p) * C)) * e ^ 2) := by grind
    rw [ctr, ← eB, ← eC, ← eD]
  · rintro ⟨a, b, rfl⟩
    refine ⟨tau_hom q _ _ _ _, fun t ht => ?_⟩
    rw [sig_fix_iff] at ht
    have : pairs q 0 (-(a * e)) (-(b * e)) (-((a + b) * e ^ 2)) (mid q p t) = 0 := by
      have e1 := congrArg (pairs q 0 (a * e ^ 2 * q) (b * e ^ 2 * p) 0) ht
      rw [map_zero, pairs_comp] at e1
      rw [← e1]
      congr 2 <;> grind
    rw [ctr, tau_eq, this, map_zero]

/-- The two coefficients are unique: the contractions form a free module of rank two. -/
theorem ctr_injective {e a b a' b' : R} (he : (q + p) * e = 1)
    (h : ctr q e a b = ctr q e a' b') : a = a' ∧ b = b' := by
  obtain ⟨-, h2, h3, -⟩ := tau_injective h
  exact ⟨by linear_combination (-(q + p)) * h2 - (a - a') * he,
    by linear_combination (-(q + p)) * h3 - (b - b') * he⟩

/-! ### The symmetry over `q ↔ q⁻¹` -/

section Flip
variable (bar : R →+* R)

variable (q) in
/-- The additive map `V → V` over `bar`: interchange `e₀` and `e₁` on both strands and apply the
crossing `cri`. It exchanges the factors `E₊`, `E₋`. -/
def flipV (v : V → R) : V → R := fun x =>
  p * bar (v (!x.1, !x.2)) + cup q x * (bar (v (𝟎, 𝟏)) - p * bar (v (𝟏, 𝟎)))

variable (q) in
/-- `flipV ⊗ flipV`. -/
def flipVV (t : V × V → R) : V × V → R := fun x =>
  p * (p * bar (t ((!x.1.1, !x.1.2), (!x.2.1, !x.2.2))) +
      cup q x.2 * (bar (t ((!x.1.1, !x.1.2), (𝟎, 𝟏))) - p * bar (t ((!x.1.1, !x.1.2), (𝟏, 𝟎))))) +
    cup q x.1 * ((p * bar (t ((𝟎, 𝟏), (!x.2.1, !x.2.2))) +
      cup q x.2 * (bar (t ((𝟎, 𝟏), (𝟎, 𝟏))) - p * bar (t ((𝟎, 𝟏), (𝟏, 𝟎))))) -
      p * (p * bar (t ((𝟏, 𝟎), (!x.2.1, !x.2.2))) +
      cup q x.2 * (bar (t ((𝟏, 𝟎), (𝟎, 𝟏))) - p * bar (t ((𝟏, 𝟎), (𝟏, 𝟎))))))

variable (hq : bar (q : R) = ((q⁻¹ : Rˣ) : R)) (hp : bar ((q⁻¹ : Rˣ) : R) = (q : R))
include hq hp

omit hp in
/-- The map fixes the inner form `θ`. -/
theorem flip_theta : flipV q bar (cup q) = cup q := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨a, b⟩
  cases a <;> cases b <;> (simp [flipV, cup, hq]; try grind)

theorem flip_flip (hb : ∀ x, bar (bar x) = x) (v : V → R) : flipV q bar (flipV q bar v) = v := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨a, b⟩
  cases a <;> cases b <;> simp [flipV, cup, hq, hb] <;> grind

/-- It carries the action of `u i j` to that of `u (1-i) (1-j)`. -/
theorem flip_act (i j : E) (v : V → R) :
    flipV q bar (actV q i j v) = actV q (!i) (!j) (flipV q bar v) := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨a, b⟩
  cases i <;> cases j <;> cases a <;> cases b <;>
    simp [flipV, actV_apply, cup, hq, hp] <;> grind

set_option maxHeartbeats 3200000 in
/-- **The symmetry on morphisms.** It interchanges the two chiral coefficients and applies `bar`. -/
theorem flip_tau (A B C D : R) (t : V × V → R) :
    flipVV q bar (tau q A B C D t) = tau q (bar A) (bar C) (bar B) (bar D) (flipVV q bar t) := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [flipVV, tau, pairs_apply, mid_apply, cup, hq, hp] <;> grind

set_option maxHeartbeats 3200000 in
theorem flipVV_flipVV (hb : ∀ x, bar (bar x) = x) (t : V × V → R) :
    flipVV q bar (flipVV q bar t) = t := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [flipVV, cup, hq, hp, hb] <;> grind

/-- The symmetry carries the contraction `(a, b)` to `(bar b, bar a)`. -/
theorem flip_ctr {e : R} (he : (q + p) * e = 1) (a b : R) (t : V × V → R) :
    flipVV q bar (ctr q e a b t) = ctr q e (bar b) (bar a) (flipVV q bar t) := by
  have he' : bar e = e := by
    have h1 := congrArg bar he
    simp only [map_mul, map_add, map_one, hq, hp] at h1
    linear_combination e * h1 - bar e * he
  rw [flip_tau bar hq hp]
  simp only [map_zero, map_neg, map_mul, map_add, map_pow, he']
  rw [ctr, add_comm (bar b) (bar a)]

/-- **The contractions commuting with the symmetry** are the pairs `(a, bar a)`. -/
theorem flip_invariant_iff (hb : ∀ x, bar (bar x) = x) {e : R} (he : (q + p) * e = 1) (a b : R) :
    (∀ t, flipVV q bar (ctr q e a b t) = ctr q e a b (flipVV q bar t)) ↔ b = bar a := by
  constructor
  · intro H
    have : ctr q e (bar b) (bar a) = ctr q e a b := DFunLike.ext _ _ fun t => by
      have := H (flipVV q bar t)
      rwa [flip_ctr bar hq hp he, flipVV_flipVV bar hq hp hb] at this
    exact ((ctr_injective he this).2).symm
  · rintro rfl t
    rw [flip_ctr bar hq hp he, hb]

omit hp in
/-- Over `k_q = k ⊕ k q` the chiral difference of an invariant pair is `y h`, `h = q - q⁻¹`, with
`y` an arbitrary element fixed by `bar`. -/
theorem chiral_difference {x y : R} (hx : bar x = x) (hy : bar y = y) :
    (x + y * q) - bar (x + y * q) = y * (q - p) := by
  rw [map_add, map_mul, hx, hy, hq]; ring

/-- **Two invariant contractions with different ratio**: `(1, 1)` and `(q², q⁻²)`. The second is the
first preceded by `-σ⁻¹`; the coefficients differ by `(q - q⁻¹)(q + q⁻¹)`, which is not zero for
generic `q`. -/
theorem two_invariant_contractions [Nontrivial R] (hb : ∀ x, bar (bar x) = x)
    (hg : Generic q) {e : R} (he : (q + p) * e = 1) :
    (∀ t, flipVV q bar (ctr q e 1 1 t) = ctr q e 1 1 (flipVV q bar t)) ∧
    (∀ t, flipVV q bar (ctr q e (q ^ 2) (p ^ 2) t) = ctr q e (q ^ 2) (p ^ 2) (flipVV q bar t)) ∧
    ¬ ∃ c : R, ctr q e (q ^ 2) (p ^ 2) = c • ctr q e 1 1 := by
  refine ⟨(flip_invariant_iff bar hq hp hb he 1 1).2 (map_one bar).symm,
    (flip_invariant_iff bar hq hp hb he _ _).2 (by rw [map_pow, hq]), ?_⟩
  rintro ⟨c, hc⟩
  have e1 : c • ctr q e 1 1 = ctr q e c c := by
    refine DFunLike.ext _ _ fun t => funext fun x => ?_
    change c * ctr q e 1 1 t x = _
    simp only [tau_eq, mid_apply, pairs_apply]
    ring
  rw [e1] at hc
  obtain ⟨h1, h2⟩ := ctr_injective he hc
  have h3 : ((q : R) - p) * ((q + p) * 1) = 0 := by linear_combination h1 - h2
  exact one_ne_zero (hg.two (hg.sub h3))

end Flip

/-! ### The curvature of a torsion-free connection -/

section Curvature
variable (q)

/-- `(d ⊗ 1 - 1 ∧ ∇) ∇ v` before the projection of the first two legs to `Ω²`, with
`d w = θ ⊗ w + w ⊗ θ`. -/
def curv (nab : (V → R) → V × V → R) (v : V → R) : V → V → V → R := fun x y z =>
  cup q x * nab v (y, z) + nab v (x, z) * cup q y - nab (fun k => nab v (x, k)) (y, z)

/-- Contract the first two legs by `T` and the last two by the central metric. -/
def ricci (T : (V × V → R) → V × V → R) (nab : (V → R) → V × V → R) (v : V → R) : V → R :=
  fun x => capcap q fun w => T (fun u => curv q nab v u.1 u.2 w.2) (x, w.1)

/-- For an inner connection the curvature is `θ ⊗ θ ⊗ v - S₂₃ S₁₂ (v ⊗ θ ⊗ θ)`. -/
theorem curv_conn (S : _) (v : V → R) (x y z : V) :
    curv q (conn q S) v x y z =
      cup q x * cup q y * v z - S (thR q fun k => S (thR q v) (x, k)) (y, z) := by
  have e : (fun k => conn q S v (x, k)) = cup q x • v - fun k => S (thR q v) (x, k) := by
    funext k; simp [conn_apply, thL_apply]
  have e2 : conn q S (fun k => conn q S v (x, k)) (y, z) =
      cup q x * conn q S v (y, z) - conn q S (fun k => S (thR q v) (x, k)) (y, z) := by
    rw [e, map_sub, map_smul]; rfl
  rw [curv, e2]
  simp only [conn_apply, thL_apply, Pi.sub_apply]
  ring

/-- Entries of `S (v ⊗ θ)` for `S = tau A B B D`. -/
def tab (A B D : R) (v : V → R) : V × V → R
  | ((𝟎, 𝟎), (𝟎, 𝟎)) => 0
  | ((𝟎, 𝟎), (𝟎, 𝟏)) => (A - B * p) * v (𝟎, 𝟎)
  | ((𝟎, 𝟎), (𝟏, 𝟎)) => (2 * B - A * q - B * p ^ 2) * v (𝟎, 𝟎)
  | ((𝟎, 𝟎), (𝟏, 𝟏)) => (B - 2 * B * p ^ 2 + D * p ^ 3) * v (𝟎, 𝟏) + (B * p - D * p ^ 2) * v (𝟏, 𝟎)
  | ((𝟎, 𝟏), (𝟎, 𝟎)) => B * p * v (𝟎, 𝟎)
  | ((𝟎, 𝟏), (𝟎, 𝟏)) => A * v (𝟎, 𝟏)
  | ((𝟎, 𝟏), (𝟏, 𝟎)) => (2 * B - A * q - D * p) * v (𝟎, 𝟏) + D * v (𝟏, 𝟎)
  | ((𝟎, 𝟏), (𝟏, 𝟏)) => B * q * v (𝟏, 𝟏)
  | ((𝟏, 𝟎), (𝟎, 𝟎)) => -(B * q ^ 2) * v (𝟎, 𝟎)
  | ((𝟏, 𝟎), (𝟎, 𝟏)) => (A - B * q - B * p + D) * v (𝟏, 𝟎) + (B - B * q ^ 2 - D * p) * v (𝟎, 𝟏)
  | ((𝟏, 𝟎), (𝟏, 𝟎)) => (B - A * q - B * p ^ 2 - D * q + D * p) * v (𝟏, 𝟎) +
      (B * p - B * q + D - D * p ^ 2) * v (𝟎, 𝟏)
  | ((𝟏, 𝟎), (𝟏, 𝟏)) => (B - B * q ^ 2 - B * p ^ 2) * v (𝟏, 𝟏)
  | ((𝟏, 𝟏), (𝟎, 𝟎)) => (B * p - D) * v (𝟏, 𝟎) + (D * p - B) * v (𝟎, 𝟏)
  | ((𝟏, 𝟏), (𝟎, 𝟏)) => (A - B * q) * v (𝟏, 𝟏)
  | ((𝟏, 𝟏), (𝟏, 𝟎)) => (B - A * q) * v (𝟏, 𝟏)
  | ((𝟏, 𝟏), (𝟏, 𝟏)) => 0

theorem tab_eq (A B D : R) (v : V → R) : tau q A B B D (thR q v) = tab q A B D v := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [tau, pairs_apply, mid_apply, thR_apply, cup, tab] <;> grind

set_option maxHeartbeats 1600000 in
/-- **The two chiral contractions agree** on the curvature of `v ↦ θ ⊗ v - S (v ⊗ θ)` when
`S = tau A B B D`: the difference of the two projections contracts it to zero. -/
theorem ricci_chiral (A B D : R) (v : V → R) :
    ricci q (tau q 0 1 (-1) 0) (conn q (tau q A B B D)) v = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨a, b⟩
  simp only [ricci, curv_conn, tab_eq]
  cases a <;> cases b <;>
    simp [capcap_apply, tau, pairs_apply, mid_apply, cup, tab] <;> grind


theorem ctr_decomp (e a b : R) (t : V × V → R) (x : V × V) :
    ctr q e a b t x = (a + b) * ctr q e 1 0 t x + b * e * tau q 0 1 (-1) 0 t x := by
  simp only [tau_eq, mid_apply, pairs_apply]
  ring

/-- On such a curvature the contraction `(a, b)` depends only on `a + b`. -/
theorem ricci_ctr (e a b A B D : R) (v : V → R) :
    ricci q (ctr q e a b) (conn q (tau q A B B D)) v =
      (a + b) • ricci q (ctr q e 1 0) (conn q (tau q A B B D)) v := by
  funext x
  have h0 := congrFun (ricci_chiral q A B D v) x
  have h1 : ∀ (T₁ T₂ T₃ : (V × V → R) → V × V → R) (c d : R) (F : V → V → V → R),
      (∀ t y, T₁ t y = c * T₂ t y + d * T₃ t y) →
      capcap q (fun w => T₁ (fun u => F u.1 u.2 w.2) (x, w.1)) =
        c * capcap q (fun w => T₂ (fun u => F u.1 u.2 w.2) (x, w.1)) +
          d * capcap q (fun w => T₃ (fun u => F u.1 u.2 w.2) (x, w.1)) := by
    intro T₁ T₂ T₃ c d F hT
    simp only [hT, capcap_apply, mid_apply]
    ring
  have h2 := h1 (ctr q e a b) (ctr q e 1 0) (tau q 0 1 (-1) 0) (a + b) (b * e)
    (curv q (conn q (tau q A B B D)) v) (ctr_decomp q e a b)
  simp only [ricci, Pi.zero_apply] at h0
  rw [h0, mul_zero, add_zero] at h2
  exact h2

/-- **The Holst contraction is invisible without torsion.** For generic `q`, on the curvature of a
torsion-free bicovariant bimodule connection the contraction `(a, b)` is `a + b` times the
contraction `(1, 0)`; so `(1, -1)` gives zero, and only the scale `a + b` is left. -/
theorem torsionFree_ricci (hq : Generic q) (nab S : _) (hn : IsConn q nab S)
    (ht : TorsionFree q nab) (e a b : R) (v : V → R) :
    ricci q (ctr q e a b) nab v = (a + b) • ricci q (ctr q e 1 0) nab v := by
  obtain ⟨A, B, C, D, rfl, rfl⟩ := (conn_iff hq nab S).1 hn
  obtain ⟨rfl, -⟩ := (torsion_iff A B C D).1 ht
  exact ricci_ctr q e a b A B D v

end Curvature

/-! ### Trace and supertrace on a Clifford algebra -/

section Clifford
variable {R W : Type*} [CommRing R] [Ring W] [Algebra R W] (γ : Fin 4 → W) (η : Fin 4 → R)
  (hsq : ∀ a, γ a * γ a = algebraMap R W (η a)) (hac : ∀ a b, a ≠ b → γ a * γ b = -(γ b * γ a))
  (s : W → R) (hadd : ∀ x y, s (x + y) = s x + s y) (hsm : ∀ (r : R) x, s (algebraMap R W r * x) = r * s x)
include hsq hac hadd hsm

omit [Algebra R W] hsq hac hsm in
theorem map_neg_of_add (x : W) : s (-x) = -s x := by
  have h0 : s 0 = 0 := by simpa using hadd 0 0
  have := hadd x (-x)
  rw [add_neg_cancel, h0] at this
  linear_combination -this

/-- **A supertrace kills the Holst contraction.** If `s (γ a γ b) = - s (γ b γ a)` for all pairs of
generators, and no `2 η a` is a zero divisor, then `s 1 = 0` and
`s (γ a γ b γ a γ b) = 0`. -/
theorem supertrace_kills_holst
    (h1 : ∀ a b, s (γ a * γ b) = -s (γ b * γ a))
    (hη : ∀ a (r : R), 2 * η a * r = 0 → r = 0) (a b : Fin 4) (hab : a ≠ b) :
    s 1 = 0 ∧ s (γ a * γ b * (γ a * γ b)) = 0 := by
  have e1 : s 1 = 0 := by
    refine hη a _ ?_
    have := h1 a a
    rw [hsq, ← mul_one (algebraMap R W (η a)), hsm] at this
    linear_combination this
  refine ⟨e1, ?_⟩
  have e : γ a * γ b * (γ a * γ b) = -(algebraMap R W (η a) * (algebraMap R W (η b) * 1)) := by
    rw [mul_one, ← hsq a, ← hsq b, mul_assoc, ← mul_assoc (γ b), hac b a hab.symm]
    noncomm_ring
  rw [e, map_neg_of_add s hadd, hsm, hsm, e1]; ring

/-- **A trace kills the Palatini contraction.** If `s (γ a x) = s (x γ a)` for products `x` of
three generators and `2` is not a zero divisor, then `s (γ₀ γ₁ γ₂ γ₃) = 0`; and
`s (γ a γ b γ a γ b) = - η a η b s 1`. -/
theorem trace_kills_palatini
    (h3 : ∀ a b c d, s (γ a * (γ b * γ c * γ d)) = s (γ b * γ c * γ d * γ a))
    (h2 : ∀ r : R, 2 * r = 0 → r = 0) :
    s (γ 0 * (γ 1 * γ 2 * γ 3)) = 0 ∧
      ∀ a b, a ≠ b → s (γ a * γ b * (γ a * γ b)) = -(η a * η b * s 1) := by
  constructor
  · have e : γ 1 * γ 2 * γ 3 * γ 0 = -(γ 0 * (γ 1 * γ 2 * γ 3)) := by
      have a1 := hac 1 0 (by decide)
      have a2 := hac 2 0 (by decide)
      have a3 := hac 3 0 (by decide)
      calc γ 1 * γ 2 * γ 3 * γ 0 = γ 1 * γ 2 * (γ 3 * γ 0) := by noncomm_ring
        _ = -(γ 1 * (γ 2 * γ 0) * γ 3) := by rw [a3]; noncomm_ring
        _ = γ 1 * γ 0 * γ 2 * γ 3 := by rw [a2]; noncomm_ring
        _ = _ := by rw [a1]; noncomm_ring
    have := h3 0 1 2 3
    rw [e, map_neg_of_add s hadd] at this
    exact h2 _ (by linear_combination this)
  · intro a b hab
    have e : γ a * γ b * (γ a * γ b) = -(algebraMap R W (η a) * (algebraMap R W (η b) * 1)) := by
      rw [mul_one, ← hsq a, ← hsq b, mul_assoc, ← mul_assoc (γ b), hac b a hab.symm]
      noncomm_ring
    rw [e, map_neg_of_add s hadd, hsm, hsm]; ring

end Clifford

end QOU.PreTranscription.T2CoframeSoldering
