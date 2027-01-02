import QOU.FluidDynamics.AetherTLCellTower

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Markov property of Jones's trace on `TLFin`

`QOU.FluidDynamics.AetherTLCellTower` builds the cell characters `cellChar δ n x j` of
`TLFin K δ n` (`n` generators, `n + 1` strands) and proves the inclusion form of Jones's formula,
`tl_trace_incl`. Here we prove the **Markov property** of the same trace.

For `x ∈ TLFin K δ n` put

  `Tr_n(x) = Σ_{j ≤ n+1} [j+1]_q · χ_{n+1, j}(x)`   (`markovTr δ q t n x`).

`tl_markov`: if `δ = q + t` and `q t = 1`, then for every `x ∈ TLFin K δ n`

  `Tr_{n+1}(ι x · e_n) = Tr_n(x)`,

where `ι : TLFin K δ n → TLFin K δ (n+1)` is the Markov inclusion and `e_n = e (Fin.last n)` is
the new generator, the cup-cap at the last two of the `n + 2` points. With `tr_n = [2]^{-(n+1)} Tr_n`
this is `tr_{n+1}(ι x · e_n) = [2]^{-1} tr_n(x)` (`tl_markov_normalised`, stated with a
parameter `u` standing for `[2]^{-1}`; no inverse is used in any proof).

## Route

* `markovTr` is a trace: `markovTr_comm`, from `LinearMap.trace_mul_comm` on each cell module.
* Jones's lemma (`QOU.MathlibExt.TemperleyLiebMarkov.sup_eq_top`):
  `TLFin K δ (n+1) = ι(TLFin K δ n) + span{ι a · e_n · ι b}`. So the step `n → n + 1` reduces to
  two kinds of element.
* **Arc at the end** (`pairShape`): for `z ∈ TLFin K δ n`, the double inclusion `ι ι z` maps a link
  state on `n + 3` points whose last two points are joined to a combination of such states, and
  acts there as `z` acts on the remaining `n + 1` points. This is an induction over `TLFin`, like
  `inclShape`.
* `markovTr_iota_iota_e`: `Tr_{n+2}(ι ι z · e_{n+1}) = δ · Tr_n(z)`. The cup-cap at the last two
  points fixes exactly the states with those points joined, with scalar `δ` (a closed loop).
* `markovTr_iota_iota_e_e`: `Tr_{n+2}(ι ι z · e_{n+1} · e_n) = Tr_n(z)`. On a state with the last
  two points joined, `e_{n+1} e_n` acts as the identity (`e_{n+1} e_n e_{n+1} = e_{n+1}`, scalars
  `1`), and every other diagonal entry vanishes.
* `x = ι c`: `Tr_{n+2}(ι ι c · e_{n+1}) = δ Tr_n(c) = (q + t) Tr_n(c) = Tr_{n+1}(ι c)`, the last
  step by `tl_trace_incl`. This is where `δ = q + t` enters.
* `x = ι a · e_n · ι b`: by cyclicity and `Commute (ι ι a) e_{n+1}`,
  `Tr_{n+2}(ι x · e_{n+1}) = Tr_{n+2}(ι ι (b a) · e_{n+1} · e_n) = Tr_n(b a)`, and
  `Tr_{n+1}(x) = Tr_{n+1}(ι (b a) · e_n) = Tr_n(b a)` by the induction hypothesis.
* Base case `n = 0`: `TLFin K δ 0` is the scalars and `Tr_1(e_0) = δ = Tr_0(1)`.

Everything is over a commutative ring with `q t = 1`; no division, no choice of basis beyond the
link states.

-- Ref: [jones1983]; [goodman-delaharpe-jones1989]
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset QOU.MathlibExt.TemperleyLieb
open QOU.FluidDynamics.AetherFusionCited (qd qd_zero qd_one)

/-! ## Link states whose last two points are joined -/

section Pair

variable {L : ℕ}

/-- The last two points of `w` (on `L + 2` points) are joined by an arc. -/
def IsPair (w : LS (L + 1 + 1)) : Prop := w.1 (Fin.last L).castSucc = some (Fin.last (L + 1))

instance : DecidablePred (IsPair (L := L)) := fun w =>
  inferInstanceAs (Decidable (w.1 (Fin.last L).castSucc = some (Fin.last (L + 1))))

/-- Forget the last two points. -/
def rr (w : LS (L + 1 + 1)) : LS L := resLS (resLS w)

theorem rr_val (w : LS (L + 1 + 1)) : (rr w).1 = res (res w.1) := rfl

theorem isPair_last {w : LS (L + 1 + 1)} (hw : IsPair w) :
    w.1 (Fin.last (L + 1)) = some (Fin.last L).castSucc := w.2.1 _ _ hw

theorem isPair_last_ne_none {w : LS (L + 1 + 1)} (hw : IsPair w) :
    w.1 (Fin.last (L + 1)) ≠ none := by
  rw [isPair_last hw]; exact fun h => by cases h

theorem isPair_res_last {w : LS (L + 1 + 1)} (hw : IsPair w) : res w.1 (Fin.last L) = none := by
  rw [res_apply, hw]; simp

theorem nd_rr {w : LS (L + 1 + 1)} (hw : IsPair w) : nd (rr w).1 = nd w.1 := by
  have h1 := nd_res w.2
  rw [if_neg (isPair_last_ne_none hw), if_neg (isPair_last_ne_none hw)] at h1
  have h2 := nd_res (resLS w).2
  have h3 : (resLS w).1 (Fin.last L) = none := isPair_res_last hw
  rw [if_pos h3, if_pos h3] at h2
  change nd (res (res w.1)) + 1 = nd (res w.1) + 0 at h2
  change nd (res (res w.1)) = nd w.1
  omega

theorem rr_inj {w w' : LS (L + 1 + 1)} (hw : IsPair w) (hw' : IsPair w') (h : rr w = rr w') :
    w = w' := by
  have h1 : res w.1 = res w'.1 :=
    res_inj_none (resLS w).2.1 (resLS w').2.1 (isPair_res_last hw) (isPair_res_last hw')
      (congrArg Subtype.val h)
  exact LS.ext (res_inj_some w.2 w'.2 (isPair_last_ne_none hw) (isPair_last_ne_none hw') h1)

/-- Add two points joined by an arc at the end. -/
def pairExt (u : LS L) : LS (L + 1 + 1) :=
  ⟨extP (Fin.last L) (extD u.1), extP_isLS (extD_isLS u.2) (extD_last _)
    (fun k hk => absurd hk (not_lt.mpr (Fin.le_last k)))⟩

theorem pairExt_isPair (u : LS L) : IsPair (pairExt u) := extP_self _ _

theorem rr_pairExt (u : LS L) : rr (pairExt u) = u := by
  refine LS.ext ?_
  show res (res (extP (Fin.last L) (extD u.1))) = u.1
  rw [res_extP (extD_last _), res_extD]

/-- **Reindexing.** Forgetting the last two points is a bijection from the link states on
`L + 2` points whose last two points are joined onto all link states on `L` points. -/
theorem sum_pair {M : Type*} [AddCommMonoid M] (g : LS L → M) :
    ∑ w ∈ univ.filter (fun w : LS (L + 1 + 1) => IsPair w), g (rr w) = ∑ u, g u := by
  refine Finset.sum_bij (fun w _ => rr w) (fun _ _ => mem_univ _) ?_ ?_ (fun _ _ => rfl)
  · intro w hw w' hw' h
    simp only [mem_filter, mem_univ, true_and] at hw hw'
    exact rr_inj hw hw' h
  · intro u _
    exact ⟨pairExt u, by simp only [mem_filter, mem_univ, true_and]; exact pairExt_isPair u,
      rr_pairExt u⟩

/-- The weighted version used for traces. -/
theorem sum_pair_diag {K : Type*} [CommRing K] (c : ℕ → K) (f : LS L → K) :
    ∑ w : LS (L + 1 + 1), c (nd w.1) * (if IsPair w then f (rr w) else 0)
      = ∑ u : LS L, c (nd u.1) * f u := by
  simp_rw [mul_ite, mul_zero]
  rw [← sum_filter]
  rw [sum_congr rfl (fun w hw => by rw [← nd_rr (mem_filter.mp hw).2])]
  exact sum_pair (fun u => c (nd u.1) * f u)

/-! ### A cup-cap away from the last two points -/

theorem castSucc_castSucc_ne_a (x : Fin L) :
    (x.castSucc.castSucc : Fin (L + 1 + 1)) ≠ (Fin.last L).castSucc := fun h =>
  castSucc_ne_last x (Fin.castSucc_injective _ h)

theorem castSucc_castSucc_ne_b (x : Fin L) :
    (x.castSucc.castSucc : Fin (L + 1 + 1)) ≠ Fin.last (L + 1) :=
  castSucc_ne_last x.castSucc

theorem act_isPair {x y : Fin L} {w : LS (L + 1 + 1)} (hw : IsPair w) :
    act x.castSucc.castSucc y.castSucc.castSucc w.1 (Fin.last L).castSucc
      = some (Fin.last (L + 1)) :=
  act_of_some (castSucc_castSucc_ne_a x).symm (castSucc_castSucc_ne_a y).symm hw
    (castSucc_castSucc_ne_b x).symm (castSucc_castSucc_ne_b y).symm

theorem rr_act {x y : Fin L} (hxy : x ≠ y) (p : Conf (L + 1 + 1)) :
    res (res (act x.castSucc.castSucc y.castSucc.castSucc p)) = act x y (res (res p)) := by
  have hxy' : x.castSucc ≠ y.castSucc := fun h => hxy (Fin.castSucc_injective _ h)
  rw [res_act hxy', res_act hxy]

theorem ne_some_b_of_isPair {w : LS (L + 1 + 1)} (hw : IsPair w) (x : Fin L) :
    w.1 x.castSucc.castSucc ≠ some (Fin.last (L + 1)) := by
  intro h
  have := w.2.1 _ _ h
  rw [isPair_last hw] at this
  exact castSucc_castSucc_ne_a x (Option.some.inj this).symm

theorem coef_rr {K : Type*} [CommRing K] (δ : K) {x y : Fin L} {w : LS (L + 1 + 1)}
    (hw : IsPair w) :
    coef δ x y (rr w).1 = coef δ x.castSucc.castSucc y.castSucc.castSucc w.1 := by
  rw [rr_val, coef_res_none δ (p := res w.1) (resLS w).2.1 (isPair_res_last hw),
    coef_res_of_ne δ (ne_some_b_of_isPair hw x) (ne_some_b_of_isPair hw y)]

end Pair

/-! ## Entries of a product with a generator -/

section MulGen

variable {K : Type*} [CommRing K] (δ : K) {L : ℕ}

theorem mul_gen_apply (M : Module.End K (LS L → K)) {x y : Fin L}
    (hxy : y.val = x.val + 1) (w' w : LS L) :
    ent (M * gen δ x y) w' w = ent M w' ⟨act x y w.1, act_isLS hxy w.2⟩ * coef δ x y w.1 := by
  rw [ent_mul, Finset.sum_eq_single ⟨act x y w.1, act_isLS hxy w.2⟩]
  · rw [gen_apply, if_pos rfl]
  · intro v _ hv
    rw [gen_apply, if_neg (fun h => hv (LS.ext h)), mul_zero]
  · intro h; exact absurd (mem_univ _) h

end MulGen

/-! ## The double inclusion on states with an arc at the end -/

section PairShape

variable {K : Type*} [CommRing K] (δ : K)

/-- `ι ι z` sends a link state whose last two points are joined to a combination of such states,
and acts on them as `z` acts on the first `n + 1` points. -/
def PairShape (n : ℕ) (z : TLFin K δ n) : Prop :=
  ∀ w' w : LS (n + 1 + 1 + 1), IsPair w →
    ent (rep δ (n + 1 + 1) (ι δ (n + 1) (ι δ n z))) w' w
      = if IsPair w' then ent (rep δ n z) (rr w') (rr w) else 0

theorem pairShape_algebraMap (n : ℕ) (r : K) : PairShape δ n (algebraMap K _ r) := by
  intro w' w hw
  rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, AlgHom.commutes,
    ent_algebraMap, ent_algebraMap]
  by_cases hw' : IsPair w'
  · rw [if_pos hw']
    by_cases h : w' = w
    · subst h; simp
    · have h' : rr w' ≠ rr w := fun e => h (rr_inj hw' hw e)
      rw [if_neg h, if_neg h']
  · have h : w' ≠ w := fun e => hw' (e ▸ hw)
    rw [if_neg h, if_neg hw']

theorem pairShape_e (n : ℕ) (i : Fin n) : PairShape δ n (e K δ adjFin i) := by
  have hR : rep δ (n + 1 + 1) (ι δ (n + 1) (ι δ n (e K δ adjFin i)))
      = gen δ i.castSucc.castSucc.castSucc i.succ.castSucc.castSucc := by
    rw [ι, ι, QOU.MathlibExt.TemperleyLiebMarkov.incl_e,
      QOU.MathlibExt.TemperleyLiebMarkov.incl_e, rep_e, Fin.succ_castSucc, Fin.succ_castSucc]
  have hxy : (i.castSucc : Fin (n + 1)) ≠ i.succ := fun h => by
    have := congrArg Fin.val h; simp at this
  have hval : (i.succ.castSucc.castSucc : Fin (n + 1 + 1 + 1)).val
      = (i.castSucc.castSucc.castSucc).val + 1 := by simp
  intro w' w hw
  rw [hR, gen_apply]
  have hA : IsPair (⟨act i.castSucc.castSucc.castSucc i.succ.castSucc.castSucc w.1,
      act_isLS hval w.2⟩ : LS (n + 1 + 1 + 1)) := act_isPair hw
  by_cases hw' : IsPair w'
  · rw [if_pos hw', rep_e, gen_apply, coef_rr δ hw]
    have hiff : w'.1 = act i.castSucc.castSucc.castSucc i.succ.castSucc.castSucc w.1 ↔
        (rr w').1 = act i.castSucc i.succ (rr w).1 := by
      constructor
      · intro h
        rw [rr_val, rr_val, h, rr_act hxy]
      · intro h
        have := rr_inj hw' hA (LS.ext (by rw [h, rr_val, rr_val, rr_act hxy]))
        exact congrArg Subtype.val this
    simp only [hiff]
  · rw [if_neg hw', if_neg]
    intro h
    exact hw' (by
      have : w' = ⟨act i.castSucc.castSucc.castSucc i.succ.castSucc.castSucc w.1,
        act_isLS hval w.2⟩ := LS.ext h
      rw [this]; exact hA)

theorem pairShape_add (n : ℕ) (a b : TLFin K δ n) (ha : PairShape δ n a)
    (hb : PairShape δ n b) : PairShape δ n (a + b) := by
  intro w' w hw
  rw [map_add, map_add, map_add, ent_add, ha w' w hw, hb w' w hw, map_add]
  split_ifs <;> simp

theorem pairShape_mul (n : ℕ) (a b : TLFin K δ n) (ha : PairShape δ n a)
    (hb : PairShape δ n b) : PairShape δ n (a * b) := by
  intro w' w hw
  rw [map_mul, map_mul, map_mul, ent_mul]
  have h1 : ∀ v : LS (n + 1 + 1 + 1),
      ent (rep δ (n + 1 + 1) (ι δ (n + 1) (ι δ n a))) w' v
          * ent (rep δ (n + 1 + 1) (ι δ (n + 1) (ι δ n b))) v w
        = if IsPair v then
            (if IsPair w' then ent (rep δ n a) (rr w') (rr v) else 0) * ent (rep δ n b) (rr v) (rr w)
          else 0 := by
    intro v
    rw [hb v w hw]
    by_cases hv : IsPair v
    · rw [if_pos hv, if_pos hv, ha w' v hv]
    · rw [if_neg hv, if_neg hv, mul_zero]
  rw [sum_congr rfl (fun v _ => h1 v), ← sum_filter,
    sum_pair (fun u => (if IsPair w' then ent (rep δ n a) (rr w') u else 0) * ent (rep δ n b) u (rr w))]
  by_cases hw' : IsPair w'
  · simp only [if_pos hw']
    rw [map_mul, ent_mul]
  · simp only [if_neg hw', zero_mul, sum_const_zero]

/-- **The double inclusion preserves the states with an arc at the end.** -/
theorem pairShape (n : ℕ) (z : TLFin K δ n) : PairShape δ n z :=
  tl_induction δ (P := PairShape δ n) (pairShape_algebraMap δ n) (pairShape_e δ n)
    (pairShape_add δ n) (pairShape_mul δ n) z

end PairShape

/-! ## Jones's trace -/

section Trace

variable {K : Type*} [CommRing K] (δ : K)

/-- **Jones's unnormalised trace** on `TLFin K δ n` (`n + 1` strands):
`Tr_n(x) = Σ_{j ≤ n+1} [j+1]_q · χ_{n+1, j}(x)`. -/
noncomputable def markovTr (q t : K) (n : ℕ) (x : TLFin K δ n) : K :=
  ∑ j ∈ range (n + 2), qd q t j * cellChar δ n x j

/-- The trace as a weighted sum over all link states. -/
theorem markovTr_eq_sum (q t : K) (n : ℕ) (x : TLFin K δ n) :
    markovTr δ q t n x = ∑ w : LS (n + 1), qd q t (nd w.1) * ent (rep δ n x) w w := by
  unfold markovTr
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ) (t := range (n + 2))
    (g := fun w : LS (n + 1) => nd w.1)
    (fun w _ => mem_range.mpr (Nat.lt_succ_of_le (nd_le w.1)))]
  refine sum_congr rfl fun j _ => ?_
  rw [cellChar_eq_sum, mul_sum]
  refine sum_congr rfl fun w hw => ?_
  rw [(mem_filter.mp hw).2]

theorem cellChar_mul_comm (n : ℕ) (x y : TLFin K δ n) (j : ℕ) :
    cellChar δ n (x * y) j = cellChar δ n (y * x) j := by
  unfold cellChar
  rw [map_mul (cellRep δ n j), map_mul (cellRep δ n j), LinearMap.trace_mul_comm]

/-- **The trace is a trace.** -/
theorem markovTr_comm (q t : K) (n : ℕ) (x y : TLFin K δ n) :
    markovTr δ q t n (x * y) = markovTr δ q t n (y * x) := by
  unfold markovTr
  exact sum_congr rfl fun j _ => by rw [cellChar_mul_comm]

theorem markovTr_add (q t : K) (n : ℕ) (x y : TLFin K δ n) :
    markovTr δ q t n (x + y) = markovTr δ q t n x + markovTr δ q t n y := by
  unfold markovTr cellChar
  rw [← sum_add_distrib]
  exact sum_congr rfl fun j _ => by rw [map_add, map_add, mul_add]

theorem markovTr_smul (q t : K) (n : ℕ) (r : K) (x : TLFin K δ n) :
    markovTr δ q t n (r • x) = r * markovTr δ q t n x := by
  unfold markovTr cellChar
  rw [mul_sum]
  exact sum_congr rfl fun j _ => by rw [map_smul, map_smul, smul_eq_mul]; ring

theorem markovTr_zero (q t : K) (n : ℕ) : markovTr δ q t n 0 = 0 := by
  have := markovTr_smul δ q t n 0 0
  rwa [zero_smul, zero_mul] at this

/-- **Jones's formula, inclusion form**, restated for `markovTr`: `Tr_{n+1}(ι x) = [2] Tr_n(x)`. -/
theorem markovTr_incl {q t : K} (hqt : q * t = 1) (n : ℕ) (x : TLFin K δ n) :
    markovTr δ q t (n + 1) (ι δ n x) = (q + t) * markovTr δ q t n x := by
  unfold markovTr
  simp_rw [mul_comm (qd q t _)]
  exact tl_trace_incl δ hqt n x

/-! ### The two elements of Jones's lemma -/

theorem rep_iota_iota_mul_e_diag (n : ℕ) (z : TLFin K δ n)
    (w : LS (n + 1 + 1 + 1)) :
    ent (rep δ (n + 1 + 1) (ι δ (n + 1) (ι δ n z) * e K δ adjFin (Fin.last (n + 1)))) w w
      = if IsPair w then δ * ent (rep δ n z) (rr w) (rr w) else 0 := by
  have hval : (Fin.last (n + 1 + 1)).val = ((Fin.last (n + 1)).castSucc).val + 1 := by simp
  rw [map_mul, rep_e, Fin.succ_last, mul_gen_apply δ _ hval]
  have hA : IsPair (⟨act (Fin.last (n + 1)).castSucc (Fin.last (n + 1 + 1)) w.1,
      act_isLS hval w.2⟩ : LS (n + 1 + 1 + 1)) := act_x _ _ _
  rw [pairShape δ n z w _ hA]
  by_cases hw : IsPair w
  · have he : (⟨act (Fin.last (n + 1)).castSucc (Fin.last (n + 1 + 1)) w.1, act_isLS hval w.2⟩ :
        LS (n + 1 + 1 + 1)) = w := LS.ext (act_self w.2.1 hw)
    rw [if_pos hw, if_pos hw, he, coef_of_joined δ hw, mul_comm]
  · rw [if_neg hw, if_neg hw, zero_mul]

/-- **An arc at the end.** `Tr_{n+2}(ι ι z · e_{n+1}) = δ · Tr_n(z)`. -/
theorem markovTr_iota_iota_e (q t : K) (n : ℕ) (z : TLFin K δ n) :
    markovTr δ q t (n + 1 + 1) (ι δ (n + 1) (ι δ n z) * e K δ adjFin (Fin.last (n + 1)))
      = δ * markovTr δ q t n z := by
  rw [markovTr_eq_sum, markovTr_eq_sum]
  simp_rw [rep_iota_iota_mul_e_diag δ n z]
  rw [sum_pair_diag (qd q t) (fun u => δ * ent (rep δ n z) u u), mul_sum]
  exact sum_congr rfl fun u _ => by ring

theorem rep_iota_iota_mul_e_e_diag (n : ℕ) (z : TLFin K δ n)
    (w : LS (n + 1 + 1 + 1)) :
    ent (rep δ (n + 1 + 1) (ι δ (n + 1) (ι δ n z) * e K δ adjFin (Fin.last (n + 1))
        * e K δ adjFin (Fin.last n).castSucc)) w w
      = if IsPair w then ent (rep δ n z) (rr w) (rr w) else 0 := by
  -- the three points `c < a < b`
  set c : Fin (n + 1 + 1 + 1) := (Fin.last n).castSucc.castSucc with hc
  set a : Fin (n + 1 + 1 + 1) := (Fin.last (n + 1)).castSucc with ha
  set b : Fin (n + 1 + 1 + 1) := Fin.last (n + 1 + 1) with hb
  have hca : a.val = c.val + 1 := by simp [a, c]
  have hab : b.val = a.val + 1 := by simp [a, b]
  have hca' : c ≠ a := fun h => by rw [h] at hca; omega
  have hab' : a ≠ b := fun h => by rw [h] at hab; omega
  have hcb' : c ≠ b := fun h => by rw [h] at hca; omega
  have hEF : rep δ (n + 1 + 1) (e K δ adjFin (Fin.last n).castSucc) = gen δ c a := by
    rw [rep_e, Fin.succ_castSucc, Fin.succ_last]
  have hE : rep δ (n + 1 + 1) (e K δ adjFin (Fin.last (n + 1))) = gen δ a b := by
    rw [rep_e, Fin.succ_last]
  rw [map_mul, map_mul, hEF, hE, mul_gen_apply δ _ hca, mul_gen_apply δ _ hab]
  have hV := act_isLS hab (act_isLS hca w.2)
  have hA : IsPair (⟨act a b (act c a w.1), hV⟩ : LS (n + 1 + 1 + 1)) := act_x _ _ _
  rw [pairShape δ n z w _ hA]
  by_cases hw : IsPair w
  · have hwb : w.1 b = some a := isPair_last hw
    have he : (⟨act a b (act c a w.1), hV⟩ : LS (n + 1 + 1 + 1)) = w := by
      refine LS.ext ?_
      show act a b (act c a w.1) = w.1
      rw [act_comm hab', act_comm hca']
      exact act_act_of_joined (Ne.symm hab') hcb'.symm (Ne.symm hca') w.2.1 hwb
    have h1 : coef δ a b (act c a w.1) = 1 := by
      refine coef_of_live δ ?_ (Or.inl ?_)
      · rw [act_y hca']; exact fun h => hcb' (Option.some.inj h)
      · rw [act_y hca']; exact fun h => by cases h
    have h2 : coef δ c a w.1 = 1 := by
      refine coef_of_live δ ?_ (Or.inr ?_)
      · intro h
        have := w.2.1 _ _ h
        rw [show w.1 a = some b from hw] at this
        exact hcb' (Option.some.inj this).symm
      · rw [show w.1 a = some b from hw]; exact fun h => by cases h
    rw [if_pos hw, if_pos hw, he, h1, h2, mul_one, mul_one]
  · rw [if_neg hw, if_neg hw, zero_mul, zero_mul]

/-- **Two cup-caps at the end.** `Tr_{n+2}(ι ι z · e_{n+1} · e_n) = Tr_n(z)`. -/
theorem markovTr_iota_iota_e_e (q t : K) (n : ℕ) (z : TLFin K δ n) :
    markovTr δ q t (n + 1 + 1) (ι δ (n + 1) (ι δ n z) * e K δ adjFin (Fin.last (n + 1))
        * e K δ adjFin (Fin.last n).castSucc) = markovTr δ q t n z := by
  rw [markovTr_eq_sum, markovTr_eq_sum]
  simp_rw [rep_iota_iota_mul_e_e_diag δ n z]
  exact sum_pair_diag (qd q t) (fun u => ent (rep δ n z) u u)

/-! ### The base case -/

/-- The empty link state. -/
def ls0 : LS 0 :=
  Subtype.mk (fun k => k.elim0) ⟨fun k => k.elim0, fun k => k.elim0, fun k => k.elim0⟩

theorem LS_zero_eq (u : LS 0) : u = ls0 := LS.ext (funext fun k => k.elim0)

theorem markovTr_one_e (q t : K) :
    markovTr δ q t 1 (e K δ adjFin (Fin.last 0)) = δ := by
  have hval : (Fin.last (0 + 1)).val = ((Fin.last 0).castSucc).val + 1 := by simp
  have hdiag : ∀ w : LS (0 + 1 + 1), ent (rep δ 1 (e K δ adjFin (Fin.last 0))) w w
      = if IsPair w then δ * 1 else 0 := by
    intro w
    rw [rep_e, Fin.succ_last, gen_apply]
    by_cases hw : IsPair w
    · rw [if_pos (act_self w.2.1 hw).symm, if_pos hw, coef_of_joined δ hw, mul_one]
    · rw [if_neg hw, if_neg]
      intro h
      exact hw (by unfold IsPair; rw [h]; exact act_x _ _ _)
  rw [markovTr_eq_sum]
  simp_rw [hdiag]
  rw [sum_pair_diag (qd q t) (fun _ => δ * 1),
    Fintype.sum_eq_single ls0 (fun u hu => absurd (LS_zero_eq u) hu)]
  have : nd ls0.1 = 0 := by simp [nd]
  rw [this, qd_zero, one_mul, mul_one]

theorem markovTr_zero_one (q t : K) : markovTr δ q t 0 (1 : TLFin K δ 0) = q + t := by
  rw [markovTr_eq_sum, Fintype.sum_eq_single ls1 (fun u hu => absurd (LS_one_eq u) hu),
    nd_LS_one, map_one, ent_one_self, mul_one, qd_one]

/-! ### The Markov property -/

/-- The step on the generators of `JJ`: `x = ι a · e_n · ι b`. -/
theorem markov_JJ (q t : K) (n : ℕ)
    (ih : ∀ x : TLFin K δ n,
      markovTr δ q t (n + 1) (ι δ n x * e K δ adjFin (Fin.last n)) = markovTr δ q t n x)
    (a b : TLFin K δ n) :
    markovTr δ q t (n + 1 + 1)
        (ι δ (n + 1) (ι δ n a * e K δ adjFin (Fin.last n) * ι δ n b)
          * e K δ adjFin (Fin.last (n + 1)))
      = markovTr δ q t (n + 1) (ι δ n a * e K δ adjFin (Fin.last n) * ι δ n b) := by
  have hA : Commute (ι δ (n + 1) (ι δ n a)) (e K δ adjFin (Fin.last (n + 1))) :=
    QOU.MathlibExt.TemperleyLiebMarkov.incl_incl_commute δ n a
  have hF : ι δ (n + 1) (e K δ adjFin (Fin.last n)) = e K δ adjFin (Fin.last n).castSucc :=
    QOU.MathlibExt.TemperleyLiebMarkov.incl_e δ (n + 1) (Fin.last n)
  have hBA : ι δ (n + 1) (ι δ n b) * ι δ (n + 1) (ι δ n a) = ι δ (n + 1) (ι δ n (b * a)) := by
    rw [map_mul, map_mul]
  -- left side
  have hL : markovTr δ q t (n + 1 + 1)
        (ι δ (n + 1) (ι δ n a * e K δ adjFin (Fin.last n) * ι δ n b)
          * e K δ adjFin (Fin.last (n + 1)))
      = markovTr δ q t n (b * a) := by
    rw [map_mul, map_mul, hF, markovTr_comm, ← mul_assoc, ← mul_assoc, ← hA.eq, markovTr_comm,
      ← mul_assoc, ← mul_assoc, hBA]
    exact markovTr_iota_iota_e_e δ q t n (b * a)
  -- right side
  have hR : markovTr δ q t (n + 1) (ι δ n a * e K δ adjFin (Fin.last n) * ι δ n b)
      = markovTr δ q t n (b * a) := by
    rw [markovTr_comm, ← mul_assoc, ← map_mul]
    exact ih (b * a)
  rw [hL, hR]

/-- The inductive step. -/
theorem markov_succ {q t : K} (hqt : q * t = 1) (hδ : δ = q + t) (n : ℕ)
    (ih : ∀ x : TLFin K δ n,
      markovTr δ q t (n + 1) (ι δ n x * e K δ adjFin (Fin.last n)) = markovTr δ q t n x)
    (x : TLFin K δ (n + 1)) :
    markovTr δ q t (n + 1 + 1) (ι δ (n + 1) x * e K δ adjFin (Fin.last (n + 1)))
      = markovTr δ q t (n + 1) x := by
  have hx : x ∈ LinearMap.range (QOU.MathlibExt.TemperleyLiebMarkov.incl δ n).toLinearMap
      ⊔ QOU.MathlibExt.TemperleyLiebMarkov.JJ δ n := by
    rw [QOU.MathlibExt.TemperleyLiebMarkov.sup_eq_top δ n
      (QOU.MathlibExt.TemperleyLiebMarkov.hProp δ n)]
    exact Submodule.mem_top
  obtain ⟨y, hy, z, hz, hyz⟩ := Submodule.mem_sup.mp hx
  obtain ⟨c, hc⟩ := hy
  rw [← hyz, ← hc, AlgHom.toLinearMap_apply, map_add, add_mul, markovTr_add, markovTr_add]
  refine congrArg₂ (· + ·) ?_ ?_
  · -- `x = ι c`
    have h1 := markovTr_iota_iota_e δ q t n c
    have h2 := markovTr_incl δ hqt n c
    rw [h1, h2]
    exact congrArg (fun s => s * markovTr δ q t n c) hδ
  · -- `x ∈ span{ι a · e_n · ι b}`
    clear hyz hc hx
    induction hz using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨a, b, rfl⟩ := hw
      exact markov_JJ δ q t n ih a b
    | zero => rw [map_zero, zero_mul, markovTr_zero, markovTr_zero]
    | add u v _ _ hu hv => rw [map_add, add_mul, markovTr_add, markovTr_add, hu, hv]
    | smul r u _ hu => rw [map_smul, smul_mul_assoc, markovTr_smul, markovTr_smul, hu]

/-- **The Markov property of Jones's trace on `TLFin`.** For `δ = q + t`, `q t = 1` and every
`x ∈ TLFin K δ n` (`n + 1` strands),

  `Tr_{n+1}(ι x · e_n) = Tr_n(x)`,

where `e_n = e (Fin.last n)` is the cup-cap at the last two of the `n + 2` points and
`Tr_n = Σ_{j ≤ n+1} [j+1]_q χ_{n+1, j}`. -/
theorem tl_markov {q t : K} (hqt : q * t = 1) (hδ : δ = q + t) (n : ℕ) (x : TLFin K δ n) :
    markovTr δ q t (n + 1) (ι δ n x * e K δ adjFin (Fin.last n)) = markovTr δ q t n x := by
  induction n with
  | zero =>
    have hx := QOU.MathlibExt.TemperleyLiebMarkov.mul_eq_aug_smul
      (p := (1 : TLFin K δ 0)) (fun i => i.elim0) x
    rw [one_mul] at hx
    rw [hx, map_smul, map_one, smul_mul_assoc, one_mul, markovTr_smul, markovTr_smul,
      markovTr_one_e, markovTr_zero_one]
    exact congrArg (fun s => augmentation K δ adjFin x * s) hδ
  | succ n ih => exact markov_succ δ hqt hδ n ih x

/-- **The normalised Markov property.** Put `tr_n = u^{n+1} Tr_n`. Then
`tr_{n+1}(ι x · e_n) = u · tr_n(x)`. This is an algebraic consequence of `tl_markov` for every
`u`; it is the Markov property `tr(x e) = tr(x) / [2]` when `u` is an inverse of `[2] = q + t`
(`u * (q + t) = 1`), which is the only reading in which `tr` is the normalised trace. -/
theorem tl_markov_normalised {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t) (n : ℕ)
    (x : TLFin K δ n) :
    u ^ (n + 1 + 1) * markovTr δ q t (n + 1) (ι δ n x * e K δ adjFin (Fin.last n))
      = u * (u ^ (n + 1) * markovTr δ q t n x) := by
  rw [tl_markov δ hqt hδ n x]; ring

end Trace

end QOU.FluidDynamics.AetherTLCell
