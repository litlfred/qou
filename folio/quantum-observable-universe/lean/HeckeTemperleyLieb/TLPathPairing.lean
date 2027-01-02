import HeckeTemperleyLieb.TLPathRepresent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The invariant pairing of closed paths is perfect

* `foldAt`: the morphism `[M] ⟶ [M+2]` that acts on functions as the cap at the vertex number `p`,
  up to a quotient of the eigenvector;
* `exists_nest`: a morphism `[1] ⟶ [n] ⊗ [n]`, the nested cups, that folds a path of length
  `2(n+1)` at its middle;
* `nest_pairing`: against the indicator function of the reversed path `g`, the pairing of a
  closed function `l` is a unit times the value `l g`.

-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, §3
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset MulOpposite
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLQuotientTensor QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))

/-- The cap at the vertex number `p`, as a morphism. -/
noncomputable def foldAt (T : MarkovTower δ ε) (hε : δ * ε = 1) (M p : ℕ) :
    (GObj.mk M : GObj T hε) ⟶ GObj.mk (M + 2) :=
  gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega) (by omega) le_rfl rfl
    (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _) ≫ glE T hε (M + 2) (zig δ (M + 2) p (M + 2 - p))

include hμ in
theorem gMap_foldAt {M p : ℕ} (hp : p ≤ M + 1) (z : IPath A → K) :
    gMap H hε (foldAt T hε M p) z = mulP (ratio μ p (M + 1)) (cap H.symm w p z) := by
  obtain ⟨k, hk⟩ : ∃ k, M + 1 = p + k := ⟨M + 1 - p, by omega⟩
  have h1 : gMap H hε (glE T hε (M + 2) (zig δ (M + 2) p (M + 2 - p))) z =
      cup K A (M + 1) (mulP (ratio μ p (M + 1)) (cap H.symm w p z)) := by
    refine (gMap_base H hε (M + 2) _ z).trans ?_
    rw [actQ_coe, show M + 2 - p = k + 1 by omega, act_zig H hμ z k (by omega), ← hk]
  unfold foldAt
  rw [gMap_comp, h1, gMap_up H hε M rfl, PQ, actQ_coe, P_two, act_smul, act_gen H (by omega),
    ring_inverse_eq hε, map_smul, cap_cup' H, cap_cup' H]
  rw [smul_smul ε δ, mul_comm ε δ, hε, one_smul, smul_smul ε δ, mul_comm ε δ, hε, one_smul]

/-- `P` runs along `g` for `n` steps and then back. -/
def Folded (n : ℕ) (g P : IPath A) : Prop :=
  (∀ t ≤ n, P.1 t = g.1 t) ∧ ∀ t ≤ n, P.1 (n + t) = g.1 (n - t)

include hμ in
/-- **Nested cups fold paths.** -/
theorem exists_nest : ∀ n N : ℕ, N = n + n + 1 → ∃ c : (GObj.mk 1 : GObj T hε) ⟶ GObj.mk N,
    ∀ g q : IPath A, q.1 0 = g.1 0 → ∃ (W : Kˣ) (P : IPath A), Folded (n + 1) g P ∧
      ∀ z : IPath A → K, (∀ p, z p ≠ 0 → ∀ t ≤ n + 1, p.1 (n + 1 + t) = g.1 (n + 1 - t)) →
        cap H.symm w 0 (gMap H hε c z) q = W * z P
  | 0, N, hN => by
    subst hN
    refine ⟨𝟙 _, fun g q hq => ?_⟩
    have h : A (q.1 0) (g.1 1) := by rw [hq]; exact g.2 0
    refine ⟨μ (g.1 1) * (μ (g.1 0))⁻¹, ins H.symm 0 (g.1 1) q h, ⟨fun t ht => ?_, fun t ht => ?_⟩,
      fun z hz => ?_⟩
    · obtain rfl | rfl : t = 0 ∨ t = 1 := by omega
      · rw [ins_le H.symm h le_rfl, hq]
      · simp [ins]
    · obtain rfl | rfl : t = 0 ∨ t = 1 := by omega
      · simp [ins]
      · rw [ins_ge H.symm h (t := 0) le_rfl, hq]
    · rw [gMap_id, cap_apply, sum_eq_single (g.1 1)]
      · rw [dif_pos h, hq, hμ _ _ (g.2 0)]
      · intro x _ hx
        split_ifs with h1
        · by_cases h2 : z (ins H.symm 0 x q h1) = 0
          · rw [h2, mul_zero]
          · exact absurd (by simpa [ins] using hz _ h2 0 (by omega)) hx
        · rfl
      · simp
  | n + 1, N, hN => by
    obtain ⟨c, hc⟩ := exists_nest n (n + n + 1) rfl
    subst hN
    refine ⟨c ≫ foldAt T hε (n + n + 1) (n + 1) ≫ eqToHom (by congr 1; omega), fun g q hq => ?_⟩
    obtain ⟨W, P, ⟨h1, h2⟩, h3⟩ := hc g q hq
    have hP : P.1 (n + 1) = g.1 (n + 1) := h1 _ le_rfl
    have hP' : P.1 (n + n + 1 + 1) = g.1 0 := by
      have := h2 (n + 1) le_rfl
      rwa [Nat.sub_self, show n + 1 + (n + 1) = n + n + 1 + 1 by omega] at this
    have h : A (P.1 (n + 1)) (g.1 (n + 2)) := by rw [hP]; exact g.2 _
    refine ⟨W * (μ (g.1 (n + 1)) * (μ (g.1 0))⁻¹) * (μ (g.1 (n + 2)) * (μ (g.1 (n + 1)))⁻¹),
      ins H.symm (n + 1) (g.1 (n + 2)) P h, ⟨fun t ht => ?_, fun t ht => ?_⟩, fun z hz => ?_⟩
    · obtain ht' | rfl : t ≤ n + 1 ∨ t = n + 2 := by omega
      · rw [ins_le H.symm h ht', h1 t ht']
      · simp [ins]
    · rcases t with _ | t
      · simp [ins]
      · rw [show n + 1 + 1 + (t + 1) = n + 1 + t + 2 by omega,
          ins_ge H.symm h (t := n + 1 + t) (by omega), h2 t (by omega)]
        exact congrArg g.1 (by omega)
    · have hsup : ∀ p x (hx : A (p.1 (n + 1)) x), z (ins H.symm (n + 1) x p hx) ≠ 0 →
          x = g.1 (n + 2) ∧ ∀ t ≤ n + 1, p.1 (n + 1 + t) = g.1 (n + 1 - t) := by
        intro p x hx h0
        have h4 := hz _ h0
        refine ⟨by simpa [ins] using h4 0 (by omega), fun t ht => ?_⟩
        have h5 := h4 (t + 1) (by omega)
        rw [show n + 1 + 1 + (t + 1) = n + 1 + t + 2 by omega,
          ins_ge H.symm hx (t := n + 1 + t) (by omega)] at h5
        rw [h5]; exact congrArg g.1 (by omega)
      rw [gMap_comp, gMap_comp, gMap_eqToHom, gMap_foldAt H hε hμ (by omega), h3 _ fun p hp => ?_]
      · show W * (ratio μ (n + 1) (n + n + 1 + 1) P * cap H.symm w (n + 1) z P) = _
        rw [cap_apply, sum_eq_single (g.1 (n + 2)), dif_pos h, ratio, hP, hP', hμ _ _ (g.2 _)]
        · push_cast; ring
        · intro x _ hx
          split_ifs with h4
          · by_cases h5 : z (ins H.symm (n + 1) x P h4) = 0
            · rw [h5, mul_zero]
            · exact absurd (hsup P x h4 h5).1 hx
          · rfl
        · simp
      · have h4 : cap H.symm w (n + 1) z p ≠ 0 := fun h5 => hp (by
          show _ * cap H.symm w (n + 1) z p = 0
          rw [h5, mul_zero])
        rw [cap_apply] at h4
        obtain ⟨x, -, hx⟩ := exists_ne_zero_of_sum_ne_zero h4
        split_ifs at hx with h5
        · exact (hsup p x h5 fun h6 => hx (by rw [h6, mul_zero])).2
        · exact absurd rfl hx

/-- The indicator function of the first `n + 1` steps of `g`, reversed. -/
def revInd (K : Type*) [CommRing K] (n : ℕ) (g : IPath A) : IPath A → K :=
  fun p => if ∀ t ≤ n, p.1 t = g.1 (n - t) then 1 else 0

omit [Fintype V] [DecidableRel A] in
theorem closed_revInd {u v : V} {n : ℕ} {g : IPath A} (h0 : g.1 0 = u) (hn : g.1 n = v) :
    Seg v u n (revInd K n g) := by
  refine ⟨fun p q h => ?_, fun p hp => ?_⟩
  · have : (∀ t ≤ n, p.1 t = g.1 (n - t)) ↔ ∀ t ≤ n, q.1 t = g.1 (n - t) :=
      forall₂_congr fun t ht => by rw [h t ht]
    unfold revInd
    simp only [this]
  · unfold revInd at hp
    split_ifs at hp with h
    · exact ⟨(h 0 (Nat.zero_le _)).trans hn, (h n le_rfl).trans (by rw [Nat.sub_self]; exact h0)⟩
    · exact absurd rfl hp

/-- A function fixed by the idempotent of the unit object is a multiple of the unit function. -/
theorem gMap_vacIdem_eq {v : V} {l : IPath A → K} (hl : Closed v 2 l) (q : IPath A)
    (hq : q.1 0 = v) : gMap H hε (vacIdem (T := T) (hε := hε)) l =
      (ε * cap H.symm w 0 l q) • eta K A v := by
  have h2 := closed_cap (w := w) H.symm (i := 0) (n := 0) le_rfl hl
  refine (gMap_base H hε 1 (vacQ (T := T)) l).trans ?_
  rw [vacQ, actQ_coe, vacTL, act_smul, act_gen H (by omega), ring_inverse_eq hε, mul_smul]
  congr 1
  unfold eta
  rw [← map_smul]
  congr 1
  funext p
  show cap H.symm w 0 l p = cap H.symm w 0 l q * (if p.1 0 = v then 1 else 0)
  split_ifs with h
  · rw [mul_one]
    exact h2.1 _ _ fun t ht => by obtain rfl : t = 0 := by omega
                                  rw [hq, h]
  · rw [mul_zero]
    by_contra h3
    exact h (h2.2 p h3).1

include hμ in
/-- **The pairing of functions on paths is perfect**: against the reversed path `g` it is
a unit times the value at `g`. -/
theorem nest_pairing_seg (T : MarkovTower δ ε) (H : GraphAction T A w) (n : ℕ) :
    ∃ c : (GObj.mk 1 : GObj T hε) ⟶
      tensObj (GObj.mk n) (GObj.mk n), ∀ (u v : V) (g : IPath A), g.1 0 = u → g.1 (n + 1) = v →
    ∃ W : Kˣ, ∀ l : IPath A → K, Seg u v (n + 1) l →
      gMap H hε (vacIdem ≫ c) (prod (n + 1) l (revInd K (n + 1) g)) =
        ((W : K) * l g) • eta K A u := by
  obtain ⟨c, hc⟩ := exists_nest (T := T) H hε hμ n (n + n + 1) rfl
  refine ⟨c, fun u v g h0 hn => ?_⟩
  obtain ⟨W, P, ⟨h1, h2⟩, h3⟩ := hc g g rfl
  have hε' : IsUnit ε := IsUnit.of_mul_eq_one (a := ε) δ (by rw [mul_comm, hε])
  refine ⟨hε'.unit * W, fun l hl => ?_⟩
  have hcl := closed_prod hl (closed_revInd (K := K) h0 hn)
  rw [show n + 1 + (n + 1) = n + n + 1 + 1 by omega] at hcl
  rw [gMap_comp, gMap_vacIdem_eq H hε (closed_gMap H hε u c hcl) g h0, h3]
  · congr 1
    have e1 : revInd K (n + 1) g (shift (n + 1) P) = 1 := if_pos fun t ht => by
      show P.1 (t + (n + 1)) = _
      rw [add_comm, h2 t ht]
    show ε * (W * (l P * revInd K (n + 1) g (shift (n + 1) P))) = _
    rw [e1, hl.1 P g h1, mul_one, Units.val_mul, IsUnit.unit_spec, mul_assoc]
  · intro p hp t ht
    have h4 : revInd K (n + 1) g (shift (n + 1) p) ≠ 0 := fun h => hp (by
      show l p * _ = 0
      rw [h, mul_zero])
    unfold revInd at h4
    split_ifs at h4 with h5
    · have := h5 t ht
      change p.1 (t + (n + 1)) = _ at this
      rwa [add_comm] at this
    · exact absurd rfl h4

include hμ in
/-- The case of closed paths. -/
theorem nest_pairing (v : V) (n : ℕ) : ∃ c : (GObj.mk 1 : GObj T hε) ⟶
      tensObj (GObj.mk n) (GObj.mk n), ∀ g : IPath A, g.1 0 = v → g.1 (n + 1) = v →
    ∃ W : Kˣ, ∀ l : IPath A → K, Closed v (n + 1) l →
      gMap H hε (vacIdem ≫ c) (prod (n + 1) l (revInd K (n + 1) g)) =
        ((W : K) * l g) • eta K A v :=
  (nest_pairing_seg hε hμ T H n).imp fun _ hc => hc v v

end QOU.HeckeTemperleyLieb.TLPathPresheaf
