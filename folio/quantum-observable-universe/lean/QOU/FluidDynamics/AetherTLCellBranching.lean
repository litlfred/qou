import QOU.FluidDynamics.AetherTLCellModule

/-!
# Restriction of link states: forgetting the last point

Part of the branching rule for the Temperley–Lieb cell modules
(`QOU.FluidDynamics.AetherTLCellTower`). A link state on `L + 1` points restricts to one on
the first `L` points: a partner equal to the last point becomes a defect. This file proves
that restriction commutes with every cup-cap that avoids the last point, and that it is a
bijection

* from the link states whose last point is a defect onto all link states on `L` points, and
* from the link states whose last point is paired onto the link states on `L` points with at
  least one defect (the inverse pairs the rightmost defect with the new last point).
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset

variable {L : ℕ}

/-! ## Truncation of a point -/

/-- `trunc m`: the point `m` of `Fin (L + 1)` as a point of `Fin L`, or `none` when `m` is the
last point. -/
def trunc (m : Fin (L + 1)) : Option (Fin L) :=
  if h : m.val < L then some ⟨m.val, h⟩ else none

@[simp] theorem trunc_castSucc (k : Fin L) : trunc k.castSucc = some k := by
  simp [trunc]

@[simp] theorem trunc_last : trunc (Fin.last L) = (none : Option (Fin L)) := by
  simp [trunc]

theorem castSucc_ne_last (k : Fin L) : k.castSucc ≠ Fin.last L :=
  Fin.castSucc_lt_last k |>.ne

/-- Two options whose value is never the last point are equal once truncated. -/
theorem bind_trunc_inj {a b : Option (Fin (L + 1))} (ha : a ≠ some (Fin.last L))
    (hb : b ≠ some (Fin.last L)) (h : a.bind trunc = b.bind trunc) : a = b := by
  rcases a with _ | a <;> rcases b with _ | b
  · rfl
  · rcases Fin.eq_castSucc_or_eq_last b with ⟨b, rfl⟩ | rfl
    · simp at h
    · exact absurd rfl hb
  · rcases Fin.eq_castSucc_or_eq_last a with ⟨a, rfl⟩ | rfl
    · simp at h
    · exact absurd rfl ha
  · rcases Fin.eq_castSucc_or_eq_last a with ⟨a, rfl⟩ | rfl
    · rcases Fin.eq_castSucc_or_eq_last b with ⟨b, rfl⟩ | rfl
      · simp only [Option.bind_some, trunc_castSucc, Option.some.injEq] at h
        rw [h]
      · exact absurd rfl hb
    · exact absurd rfl ha

/-! ## Restriction -/

/-- **Restriction to the first `L` points.** A partner equal to the last point becomes a
defect. -/
def res (p : Conf (L + 1)) : Conf L := fun k => (p k.castSucc).bind trunc

theorem res_apply (p : Conf (L + 1)) (k : Fin L) : res p k = (p k.castSucc).bind trunc := rfl

/-- **Restriction commutes with a cup-cap that avoids the last point.** No hypothesis on `p`. -/
theorem res_act {x y : Fin L} (hxy : x ≠ y) (p : Conf (L + 1)) :
    res (act x.castSucc y.castSucc p) = act x y (res p) := by
  have hxy' : x.castSucc ≠ y.castSucc := fun h => hxy (Fin.castSucc_injective _ h)
  funext k
  by_cases hkx : k = x
  · subst hkx; rw [res_apply, act_x, act_x]; simp
  by_cases hky : k = y
  · subst hky; rw [res_apply, act_y hxy', act_y hxy]; simp
  have hkx' : k.castSucc ≠ x.castSucc := fun h => hkx (Fin.castSucc_injective _ h)
  have hky' : k.castSucc ≠ y.castSucc := fun h => hky (Fin.castSucc_injective _ h)
  rw [res_apply, act_other' hkx' hky', act_other' hkx hky, res_apply]
  rcases p k.castSucc with _ | m
  · rfl
  rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
  · by_cases hmx : m = x
    · subst hmx; simp [res_apply]
    by_cases hmy : m = y
    · subst hmy; simp [res_apply, hmx]
    have hmx' : m.castSucc ≠ x.castSucc := fun h => hmx (Fin.castSucc_injective _ h)
    have hmy' : m.castSucc ≠ y.castSucc := fun h => hmy (Fin.castSucc_injective _ h)
    simp [hmx, hmy, hmx', hmy']
  · have h1 : Fin.last L ≠ x.castSucc := (castSucc_ne_last x).symm
    have h2 : Fin.last L ≠ y.castSucc := (castSucc_ne_last y).symm
    simp [h1, h2]

theorem res_isLS {p : Conf (L + 1)} (hp : IsLS p) : IsLS (res p) := by
  obtain ⟨hi, hf, hpl⟩ := hp
  refine ⟨?_, ?_, ?_⟩
  · intro a b h
    rw [res_apply] at h ⊢
    rcases hpa : p a.castSucc with _ | m
    · rw [hpa] at h; cases h
    rw [hpa] at h
    rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
    · simp only [Option.bind_some, trunc_castSucc, Option.some.injEq] at h
      subst h
      rw [hi _ _ hpa]; simp
    · simp at h
  · intro a h
    rw [res_apply] at h
    rcases hpa : p a.castSucc with _ | m
    · rw [hpa] at h; cases h
    rw [hpa] at h
    rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
    · simp only [Option.bind_some, trunc_castSucc, Option.some.injEq] at h
      subst h; exact hf _ hpa
    · simp at h
  · intro a c k h hak hkc
    rw [res_apply] at h
    rcases hpa : p a.castSucc with _ | m
    · rw [hpa] at h; cases h
    rw [hpa] at h
    rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
    · simp only [Option.bind_some, trunc_castSucc, Option.some.injEq] at h
      subst h
      obtain ⟨m', hm', h1, h2⟩ := hpl _ _ k.castSucc hpa (Fin.castSucc_lt_castSucc_iff.mpr hak)
        (Fin.castSucc_lt_castSucc_iff.mpr hkc)
      rcases Fin.eq_castSucc_or_eq_last m' with ⟨m'', rfl⟩ | rfl
      · refine ⟨m'', by rw [res_apply, hm']; simp, Fin.castSucc_lt_castSucc_iff.mp h1,
          Fin.castSucc_lt_castSucc_iff.mp h2⟩
      · exact absurd h2 (not_lt.mpr (Fin.le_last _))
    · simp at h

/-- The restriction of a link state, as a link state. -/
def resLS (w : LS (L + 1)) : LS L := ⟨res w.1, res_isLS w.2⟩

/-- In a link state, no point other than the last one's partner is paired with the last
point; if the last point is a defect, no point is paired with it. -/
theorem ne_some_last_of_none {p : Conf (L + 1)} (hi : Inv p) (hl : p (Fin.last L) = none)
    (k : Fin (L + 1)) : p k ≠ some (Fin.last L) := by
  intro h; rw [hi _ _ h] at hl; cases hl

/-! ## Injectivity of restriction on each block -/

/-- **Restriction is injective on states whose last point is a defect.** -/
theorem res_inj_none {p q : Conf (L + 1)} (hpi : Inv p) (hqi : Inv q)
    (hp : p (Fin.last L) = none) (hq : q (Fin.last L) = none) (h : res p = res q) : p = q := by
  funext k
  rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
  · exact bind_trunc_inj (ne_some_last_of_none hpi hp _) (ne_some_last_of_none hqi hq _)
      (congrFun h k)
  · rw [hp, hq]

/-- In a link state whose last point is paired with `a`, every point strictly between `a` and
the last point is paired with a point strictly between them. -/
theorem partner_last_rightmost {p : Conf (L + 1)} (hp : IsLS p) {a : Fin (L + 1)}
    (ha : p (Fin.last L) = some a) {k : Fin (L + 1)} (hak : a < k) (hk : k ≠ Fin.last L) :
    ∃ m, p k = some m ∧ a < m ∧ m < Fin.last L :=
  hp.2.2 a (Fin.last L) k (hp.1 _ _ ha) hak (lt_of_le_of_ne (Fin.le_last k) hk)

/-- **Restriction is injective on states whose last point is paired.** The partner of the last
point is recovered as the rightmost defect of the restriction. -/
theorem res_inj_some {p q : Conf (L + 1)} (hp : IsLS p) (hq : IsLS q)
    (hpl : p (Fin.last L) ≠ none) (hql : q (Fin.last L) ≠ none) (h : res p = res q) :
    p = q := by
  obtain ⟨a, ha⟩ := Option.ne_none_iff_exists'.mp hpl
  obtain ⟨b, hb⟩ := Option.ne_none_iff_exists'.mp hql
  have hal : a ≠ Fin.last L := fun e => hp.2.1 _ (e ▸ ha)
  have hbl : b ≠ Fin.last L := fun e => hq.2.1 _ (e ▸ hb)
  have hpa : p a = some (Fin.last L) := hp.1 _ _ ha
  have hqb : q b = some (Fin.last L) := hq.1 _ _ hb
  -- a point paired with the last one in `p` is `a`
  have keyp : ∀ k, p k = some (Fin.last L) → k = a := fun k hk => by
    have := hp.1 _ _ hk; rw [ha] at this; exact (Option.some.inj this).symm
  have keyq : ∀ k, q k = some (Fin.last L) → k = b := fun k hk => by
    have := hq.1 _ _ hk; rw [hb] at this; exact (Option.some.inj this).symm
  -- the two partners agree
  have hab : a = b := by
    rcases Fin.eq_castSucc_or_eq_last a with ⟨a0, rfl⟩ | rfl
    swap; · exact absurd rfl hal
    rcases Fin.eq_castSucc_or_eq_last b with ⟨b0, rfl⟩ | rfl
    swap; · exact absurd rfl hbl
    rcases lt_trichotomy a0 b0 with hlt | heq | hgt
    · exfalso
      obtain ⟨m, hm, -, hml⟩ := partner_last_rightmost hp ha
        (Fin.castSucc_lt_castSucc_iff.mpr hlt) hbl
      have e := congrFun h b0
      rw [res_apply, res_apply, hm, hqb] at e
      rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
      · simp at e
      · exact absurd hml (lt_irrefl _)
    · rw [heq]
    · exfalso
      obtain ⟨m, hm, -, hml⟩ := partner_last_rightmost hq hb
        (Fin.castSucc_lt_castSucc_iff.mpr hgt) hal
      have e := congrFun h a0
      rw [res_apply, res_apply, hm, hpa] at e
      rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
      · simp at e
      · exact absurd hml (lt_irrefl _)
  subst hab
  funext k
  rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
  · by_cases hka : k.castSucc = a
    · rw [hka, hpa, hqb]
    · exact bind_trunc_inj (fun e => hka (keyp _ e)) (fun e => hka (keyq _ e)) (congrFun h k)
  · rw [ha, hb]

/-! ## Extensions: the inverses of restriction -/

/-- **Add a defect at the end.** -/
def extD (u : Conf L) : Conf (L + 1) := fun k =>
  if h : k.val < L then (u ⟨k.val, h⟩).map Fin.castSucc else none

@[simp] theorem extD_castSucc (u : Conf L) (k : Fin L) :
    extD u k.castSucc = (u k).map Fin.castSucc := by
  simp [extD]

@[simp] theorem extD_last (u : Conf L) : extD u (Fin.last L) = none := by
  simp [extD]

theorem res_extD (u : Conf L) : res (extD u) = u := by
  funext k
  rw [res_apply, extD_castSucc]
  rcases u k with _ | m <;> simp

theorem extD_isLS {u : Conf L} (hu : IsLS u) : IsLS (extD u) := by
  obtain ⟨hi, hf, hpl⟩ := hu
  refine ⟨?_, ?_, ?_⟩
  · intro a b h
    rcases Fin.eq_castSucc_or_eq_last a with ⟨a, rfl⟩ | rfl
    · rw [extD_castSucc] at h
      rcases hua : u a with _ | m
      · rw [hua] at h; cases h
      rw [hua] at h; cases h
      rw [extD_castSucc, hi _ _ hua]; rfl
    · rw [extD_last] at h; cases h
  · intro a h
    rcases Fin.eq_castSucc_or_eq_last a with ⟨a, rfl⟩ | rfl
    · rw [extD_castSucc] at h
      rcases hua : u a with _ | m
      · rw [hua] at h; cases h
      rw [hua] at h
      have : m = a := Fin.castSucc_injective _ (Option.some.inj h)
      subst this; exact hf _ hua
    · rw [extD_last] at h; cases h
  · intro a c k h hak hkc
    rcases Fin.eq_castSucc_or_eq_last a with ⟨a, rfl⟩ | rfl
    · rw [extD_castSucc] at h
      rcases hua : u a with _ | m
      · rw [hua] at h; cases h
      rw [hua] at h; cases h
      rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
      · obtain ⟨m', hm', h1, h2⟩ := hpl a m k hua (Fin.castSucc_lt_castSucc_iff.mp hak)
          (Fin.castSucc_lt_castSucc_iff.mp hkc)
        exact ⟨m'.castSucc, by rw [extD_castSucc, hm']; rfl,
          Fin.castSucc_lt_castSucc_iff.mpr h1, Fin.castSucc_lt_castSucc_iff.mpr h2⟩
      · exact absurd hkc (not_lt.mpr (Fin.le_last _))
    · rw [extD_last] at h; cases h

/-- **Pair the point `a` with a new last point.** -/
def extP (a : Fin L) (u : Conf L) : Conf (L + 1) := fun k =>
  if h : k.val < L then
    (if (⟨k.val, h⟩ : Fin L) = a then some (Fin.last L) else (u ⟨k.val, h⟩).map Fin.castSucc)
  else some a.castSucc

theorem extP_castSucc (a : Fin L) (u : Conf L) (k : Fin L) :
    extP a u k.castSucc = if k = a then some (Fin.last L) else (u k).map Fin.castSucc := by
  simp [extP]

@[simp] theorem extP_last (a : Fin L) (u : Conf L) : extP a u (Fin.last L) = some a.castSucc := by
  simp [extP]

theorem extP_self (a : Fin L) (u : Conf L) : extP a u a.castSucc = some (Fin.last L) := by
  rw [extP_castSucc, if_pos rfl]

theorem extP_ne {a k : Fin L} (u : Conf L) (h : k ≠ a) :
    extP a u k.castSucc = (u k).map Fin.castSucc := by
  rw [extP_castSucc, if_neg h]

theorem res_extP {a : Fin L} {u : Conf L} (ha : u a = none) : res (extP a u) = u := by
  funext k
  rw [res_apply]
  by_cases hk : k = a
  · subst hk; rw [extP_self, ha]; simp
  · rw [extP_ne u hk]; rcases u k with _ | m <;> simp

theorem extP_isLS {a : Fin L} {u : Conf L} (hu : IsLS u) (ha : u a = none)
    (hright : ∀ k, a < k → u k ≠ none) : IsLS (extP a u) := by
  obtain ⟨hi, hf, hpl⟩ := hu
  have hpa : ∀ k, u k ≠ some a := fun k h => by rw [hi _ _ h] at ha; cases ha
  refine ⟨?_, ?_, ?_⟩
  · intro k m h
    rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
    · by_cases hka : k = a
      · subst hka; rw [extP_self] at h; cases h; exact extP_last _ _
      rw [extP_ne u hka] at h
      rcases huk : u k with _ | m0
      · rw [huk] at h; cases h
      rw [huk] at h; cases h
      have hm0a : m0 ≠ a := fun e => hpa k (e ▸ huk)
      rw [extP_ne u hm0a, hi _ _ huk]; rfl
    · rw [extP_last] at h; cases h; exact extP_self _ _
  · intro k h
    rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
    · by_cases hka : k = a
      · subst hka; rw [extP_self] at h; exact castSucc_ne_last k (Option.some.inj h).symm
      rw [extP_ne u hka] at h
      rcases huk : u k with _ | m0
      · rw [huk] at h; cases h
      rw [huk] at h
      have : m0 = k := Fin.castSucc_injective _ (Option.some.inj h)
      subst this; exact hf _ huk
    · rw [extP_last] at h; exact castSucc_ne_last a (Option.some.inj h)
  · intro a1 c k h hak hkc
    rcases Fin.eq_castSucc_or_eq_last a1 with ⟨a1, rfl⟩ | rfl
    · by_cases ha1 : a1 = a
      · -- the new arc `(a, last)`
        subst ha1
        rw [extP_self] at h; cases h
        rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
        · have hak' : a1 < k := Fin.castSucc_lt_castSucc_iff.mp hak
          have hka : k ≠ a1 := (ne_of_lt hak').symm
          obtain ⟨m0, hm0⟩ := Option.ne_none_iff_exists'.mp (hright k hak')
          refine ⟨m0.castSucc, by rw [extP_ne u hka, hm0]; rfl, ?_, Fin.castSucc_lt_last _⟩
          rw [Fin.castSucc_lt_castSucc_iff]
          rcases lt_trichotomy a1 m0 with h1 | h1 | h1
          · exact h1
          · subst h1; exact absurd hm0 (hpa k)
          · exfalso
            obtain ⟨m', hm', -, -⟩ := hpl m0 k a1 (hi _ _ hm0) h1 hak'
            rw [ha] at hm'; cases hm'
        · exact absurd hkc (lt_irrefl _)
      · rw [extP_ne u ha1] at h
        rcases hua : u a1 with _ | c0
        · rw [hua] at h; cases h
        rw [hua] at h; cases h
        rcases Fin.eq_castSucc_or_eq_last k with ⟨k, rfl⟩ | rfl
        · obtain ⟨m', hm', h1, h2⟩ := hpl a1 c0 k hua (Fin.castSucc_lt_castSucc_iff.mp hak)
            (Fin.castSucc_lt_castSucc_iff.mp hkc)
          have hka : k ≠ a := fun e => by rw [e, ha] at hm'; cases hm'
          exact ⟨m'.castSucc, by rw [extP_ne u hka, hm']; rfl,
            Fin.castSucc_lt_castSucc_iff.mpr h1, Fin.castSucc_lt_castSucc_iff.mpr h2⟩
        · exact absurd hkc (not_lt.mpr (Fin.le_last _))
    · exact absurd hak (not_lt.mpr (Fin.le_last _))

/-! ## Defects under restriction -/

/-- **The number of defects under restriction.** If the last point is a defect, restriction
removes it (`nd` drops by one); if it is paired, its partner becomes a defect (`nd` grows by
one). -/
theorem nd_res {p : Conf (L + 1)} (hp : IsLS p) :
    nd (res p) + (if p (Fin.last L) = none then 1 else 0)
      = nd p + (if p (Fin.last L) = none then 0 else 1) := by
  have hpt : ∀ k : Fin L, (if res p k = none then 1 else 0)
      = (if p k.castSucc = none then 1 else 0)
        + (if p k.castSucc = some (Fin.last L) then 1 else 0) := by
    intro k
    rw [res_apply]
    rcases p k.castSucc with _ | m
    · simp
    rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
    · simp
    · simp
  have hlast : (∑ k : Fin L, if p k.castSucc = some (Fin.last L) then 1 else 0)
      = if p (Fin.last L) = none then 0 else 1 := by
    rcases hl : p (Fin.last L) with _ | a
    · simp only [if_true]
      exact sum_eq_zero fun k _ => if_neg (ne_some_last_of_none hp.1 hl _)
    · have hal : a ≠ Fin.last L := fun e => hp.2.1 _ (e ▸ hl)
      rcases Fin.eq_castSucc_or_eq_last a with ⟨a, rfl⟩ | rfl
      · have hiff : ∀ k : Fin L, p k.castSucc = some (Fin.last L) ↔ k = a := fun k =>
          ⟨fun hk => by
            have := hp.1 _ _ hk
            rw [hl] at this
            exact Fin.castSucc_injective _ (Option.some.inj this).symm,
           fun hk => by rw [hk]; exact hp.1 _ _ hl⟩
        simp only [hiff, reduceCtorEq, if_false]
        rw [sum_ite_eq']; simp
      · exact absurd rfl hal
  unfold nd
  rw [Fin.sum_univ_castSucc (fun k => if p k = none then 1 else 0)]
  simp_rw [hpt]
  rw [sum_add_distrib, hlast]
  split_ifs <;> omega

/-! ## Scalars of a cup-cap under restriction -/

theorem bind_trunc_eq_some {o : Option (Fin (L + 1))} (ho : o ≠ some (Fin.last L)) (y : Fin L) :
    o.bind trunc = some y ↔ o = some y.castSucc := by
  rcases o with _ | m
  · simp
  rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
  · simp [Fin.castSucc_inj]
  · exact absurd rfl ho

theorem bind_trunc_eq_none {o : Option (Fin (L + 1))} (ho : o ≠ some (Fin.last L)) :
    o.bind trunc = none ↔ o = none := by
  rcases o with _ | m
  · simp
  rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
  · simp
  · exact absurd rfl ho

section Coef

variable {K : Type*} [CommRing K] (δ : K)

/-- If neither cupped point is paired with the last point, restriction keeps the scalar. -/
theorem coef_res_of_ne {x y : Fin L} {p : Conf (L + 1)}
    (hx : p x.castSucc ≠ some (Fin.last L)) (hy : p y.castSucc ≠ some (Fin.last L)) :
    coef δ x y (res p) = coef δ x.castSucc y.castSucc p := by
  unfold coef
  simp only [res_apply, bind_trunc_eq_some hx, bind_trunc_eq_none hx, bind_trunc_eq_none hy]

/-- Last point a defect: restriction keeps the scalar. -/
theorem coef_res_none {x y : Fin L} {p : Conf (L + 1)} (hi : Inv p)
    (hl : p (Fin.last L) = none) :
    coef δ x y (res p) = coef δ x.castSucc y.castSucc p :=
  coef_res_of_ne δ (ne_some_last_of_none hi hl _) (ne_some_last_of_none hi hl _)

/-- Last point paired, and still paired after the cup-cap: restriction keeps the scalar. -/
theorem coef_res_some {x y : Fin L} (hxy : x ≠ y) {p : Conf (L + 1)} (hp : IsLS p)
    (hl : act x.castSucc y.castSucc p (Fin.last L) ≠ none) :
    coef δ x y (res p) = coef δ x.castSucc y.castSucc p := by
  have hxy' : x.castSucc ≠ y.castSucc := fun h => hxy (Fin.castSucc_injective _ h)
  have hlx : Fin.last L ≠ x.castSucc := (castSucc_ne_last x).symm
  have hly : Fin.last L ≠ y.castSucc := (castSucc_ne_last y).symm
  by_cases hx : p x.castSucc = some (Fin.last L)
  · have hl' : p (Fin.last L) = some x.castSucc := hp.1 _ _ hx
    rw [act_of_x hlx hly hl'] at hl
    obtain ⟨m, hm⟩ := Option.ne_none_iff_exists'.mp hl
    have hml : m ≠ Fin.last L := fun e => by
      have := hp.1 _ _ (e ▸ hm); rw [hl'] at this
      exact hxy' (Option.some.inj this)
    rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
    swap; · exact absurd rfl hml
    have h1 : coef δ x.castSucc y.castSucc p = 1 :=
      coef_of_live δ (by rw [hx]; exact fun e => hly (Option.some.inj e))
        (Or.inl (by rw [hx]; exact fun e => by cases e))
    have h2 : coef δ x y (res p) = 1 :=
      coef_of_live δ (by rw [res_apply, hx]; simp) (Or.inr (by rw [res_apply, hm]; simp))
    rw [h1, h2]
  by_cases hy : p y.castSucc = some (Fin.last L)
  · have hl' : p (Fin.last L) = some y.castSucc := hp.1 _ _ hy
    rw [act_of_y hxy' hlx hly hl'] at hl
    obtain ⟨m, hm⟩ := Option.ne_none_iff_exists'.mp hl
    have hml : m ≠ Fin.last L := fun e => by
      have := hp.1 _ _ (e ▸ hm); rw [hl'] at this
      exact hxy' (Option.some.inj this).symm
    rcases Fin.eq_castSucc_or_eq_last m with ⟨m, rfl⟩ | rfl
    swap; · exact absurd rfl hml
    have hmy : m.castSucc ≠ y.castSucc := fun e => by
      rw [e] at hm
      have := hp.1 _ _ hm
      rw [hy] at this
      exact hlx (Option.some.inj this)
    have h1 : coef δ x.castSucc y.castSucc p = 1 :=
      coef_of_live δ (by rw [hm]; exact fun e => hmy (Option.some.inj e))
        (Or.inl (by rw [hm]; exact fun e => by cases e))
    have h2 : coef δ x y (res p) = 1 := by
      refine coef_of_live δ ?_ (Or.inl ?_)
      · rw [res_apply, hm]; simp only [Option.bind_some, trunc_castSucc, ne_eq,
          Option.some.injEq]
        exact fun e => hmy (by rw [e])
      · rw [res_apply, hm]; simp
    rw [h1, h2]
  exact coef_res_of_ne δ hx hy

/-- Last point paired, and a defect after the cup-cap: the restricted scalar is `0`. -/
theorem coef_res_zero {x y : Fin L} (hxy : x ≠ y) {p : Conf (L + 1)} (hp : IsLS p)
    (hl : act x.castSucc y.castSucc p (Fin.last L) = none) (hpl : p (Fin.last L) ≠ none) :
    coef δ x y (res p) = 0 := by
  have hxy' : x.castSucc ≠ y.castSucc := fun h => hxy (Fin.castSucc_injective _ h)
  have hlx : Fin.last L ≠ x.castSucc := (castSucc_ne_last x).symm
  have hly : Fin.last L ≠ y.castSucc := (castSucc_ne_last y).symm
  obtain ⟨a, ha⟩ := Option.ne_none_iff_exists'.mp hpl
  by_cases hax : a = x.castSucc
  · subst hax
    rw [act_of_x hlx hly ha] at hl
    refine coef_of_none δ ?_ ?_
    · rw [res_apply, hp.1 _ _ ha]; simp
    · rw [res_apply, hl]; rfl
  by_cases hay : a = y.castSucc
  · subst hay
    rw [act_of_y hxy' hlx hly ha] at hl
    refine coef_of_none δ ?_ ?_
    · rw [res_apply, hl]; rfl
    · rw [res_apply, hp.1 _ _ ha]; simp
  rcases Fin.eq_castSucc_or_eq_last a with ⟨a0, rfl⟩ | rfl
  · rw [act_of_some hlx hly ha hax hay] at hl; cases hl
  · exact absurd ha (hp.2.1 _)

end Coef

/-! ## Reindexing sums along restriction -/

section Sums

variable {M : Type*} [AddCommMonoid M]

/-- **Defect block.** Restriction is a bijection from the link states on `L + 1` points whose
last point is a defect onto all link states on `L` points. -/
theorem sum_resLS_none (Q : LS L → Prop) [DecidablePred Q] (g : LS L → M) :
    ∑ w ∈ univ.filter (fun w : LS (L + 1) => w.1 (Fin.last L) = none ∧ Q (resLS w)),
        g (resLS w)
      = ∑ u ∈ univ.filter Q, g u := by
  refine Finset.sum_bij (fun w _ => resLS w) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro w hw; simp only [mem_filter, mem_univ, true_and] at hw ⊢; exact hw.2
  · intro w hw w' hw' h
    simp only [mem_filter, mem_univ, true_and] at hw hw'
    exact LS.ext (res_inj_none w.2.1 w'.2.1 hw.1 hw'.1 (congrArg Subtype.val h))
  · intro u hu
    simp only [mem_filter, mem_univ, true_and] at hu
    have he : resLS ⟨extD u.1, extD_isLS u.2⟩ = u := LS.ext (res_extD u.1)
    refine ⟨⟨extD u.1, extD_isLS u.2⟩, ?_, he⟩
    simp only [mem_filter, mem_univ, true_and]
    exact ⟨extD_last _, by rw [he]; exact hu⟩

/-- `nd` counts the defects. -/
theorem nd_eq_card (u : Conf L) : nd u = (univ.filter fun k => u k = none).card := by
  rw [card_filter]; rfl

/-- **Paired block.** Restriction is a bijection from the link states on `L + 1` points whose
last point is paired onto the link states on `L` points with at least one defect. -/
theorem sum_resLS_some (Q : LS L → Prop) [DecidablePred Q] (g : LS L → M) :
    ∑ w ∈ univ.filter (fun w : LS (L + 1) => w.1 (Fin.last L) ≠ none ∧ Q (resLS w)),
        g (resLS w)
      = ∑ u ∈ univ.filter (fun u : LS L => 1 ≤ nd u.1 ∧ Q u), g u := by
  refine Finset.sum_bij (fun w _ => resLS w) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro w hw
    simp only [mem_filter, mem_univ, true_and] at hw ⊢
    refine ⟨?_, hw.2⟩
    have := nd_res w.2
    rw [if_neg hw.1, if_neg hw.1] at this
    show 1 ≤ nd (res w.1)
    omega
  · intro w hw w' hw' h
    simp only [mem_filter, mem_univ, true_and] at hw hw'
    exact LS.ext (res_inj_some w.2 w'.2 hw.1 hw'.1 (congrArg Subtype.val h))
  · intro u hu
    simp only [mem_filter, mem_univ, true_and] at hu
    have hne : (univ.filter fun k => u.1 k = none).Nonempty := by
      rw [← card_pos, ← nd_eq_card]; exact hu.1
    set a := (univ.filter fun k => u.1 k = none).max' hne with ha_def
    have ha : u.1 a = none := by
      have := (univ.filter fun k => u.1 k = none).max'_mem hne
      simpa using this
    have hright : ∀ k, a < k → u.1 k ≠ none := fun k hk hk' => by
      have : k ≤ a := (univ.filter fun k => u.1 k = none).le_max' k (by simpa using hk')
      exact absurd hk (not_lt.mpr this)
    let w : LS (L + 1) := ⟨extP a u.1, extP_isLS u.2 ha hright⟩
    have he : resLS w = u := LS.ext (res_extP ha)
    refine ⟨w, ?_, he⟩
    simp only [mem_filter, mem_univ, true_and]
    refine ⟨?_, by rw [he]; exact hu.2⟩
    show extP a u.1 (Fin.last L) ≠ none
    rw [extP_last]; exact fun e => by cases e

end Sums

end QOU.FluidDynamics.AetherTLCell
