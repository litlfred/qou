import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring

/-!
# Link states on `L` points and the action of one cup-cap

A configuration on `L` points (`Conf L`) gives each point a partner or marks it a defect. A
link state (`IsLS`) is a planar partial matching whose defects lie under no arc. These are the
basis vectors of the Temperley–Lieb cell (standard) modules.

`act x y p` is the cup-cap at the adjacent points `x, y`: join `x` and `y`, and join their
former partners to each other. `coef δ x y p` is its scalar: `δ` for a closed loop (`x, y`
already joined), `0` when two defects are capped (the result has fewer through strands and
leaves the cell module), and `1` otherwise. This file proves that `act` preserves link states
(`act_isLS`) and the identities behind the three Temperley–Lieb relations: `act_self` and
`coef_of_joined` (loop), `act_act_of_joined` and `coef_one_of_joined` (adjacency), `act_far`
and `coef_far` (far commutation). They are assembled into a representation of `TLFin` in
`QOU.FluidDynamics.AetherTLCellModule`.

Everything is a finite case analysis on partners; no ring structure is used until the scalars.
-/

namespace QOU.FluidDynamics.AetherTLCell

/-- A configuration on `L` points: each point has a partner (`some m`) or is a defect
(`none`). -/
abbrev Conf (L : ℕ) := Fin L → Option (Fin L)

variable {L : ℕ}

/-- `p` is an involution on its arcs. -/
def Inv (p : Conf L) : Prop := ∀ a b, p a = some b → p b = some a

/-- No point is its own partner. -/
def NoFix (p : Conf L) : Prop := ∀ a, p a ≠ some a

/-- Planarity: every point strictly inside an arc `(a, c)` is paired, with its partner also
strictly inside. This excludes both crossings and defects under an arc. -/
def Pl (p : Conf L) : Prop :=
  ∀ a c k, p a = some c → a < k → k < c → ∃ m, p k = some m ∧ a < m ∧ m < c

/-- `p` is a link state: a planar partial matching whose unpaired points (defects) are not
covered by any arc. -/
def IsLS (p : Conf L) : Prop := Inv p ∧ NoFix p ∧ Pl p

/-- The action of the cup-cap at the adjacent points `x, y` on a configuration: `x` and `y`
are joined, and their former partners are joined to each other (a former partner whose
companion was a defect becomes a defect). The scalar (`δ`, `1` or `0`) is `coef`. -/
def act (x y : Fin L) (p : Conf L) : Conf L := fun k =>
  if k = x then some y else if k = y then some x else
    (p k).bind fun m => if m = x then p y else if m = y then p x else some m

theorem act_x (x y : Fin L) (p : Conf L) : act x y p x = some y := by simp [act]

theorem act_y {x y : Fin L} (h : x ≠ y) (p : Conf L) : act x y p y = some x := by
  simp [act, Ne.symm h]

theorem act_other' {x y k : Fin L} {p : Conf L} (hx : k ≠ x) (hy : k ≠ y) :
    act x y p k = (p k).bind fun m => if m = x then p y else if m = y then p x else some m := by
  simp [act, hx, hy]

theorem act_of_none {x y k : Fin L} {p : Conf L} (hx : k ≠ x) (hy : k ≠ y) (h : p k = none) :
    act x y p k = none := by simp [act, hx, hy, h]

theorem act_of_some {x y k m : Fin L} {p : Conf L} (hx : k ≠ x) (hy : k ≠ y)
    (h : p k = some m) (hmx : m ≠ x) (hmy : m ≠ y) : act x y p k = some m := by
  simp [act, hx, hy, h, hmx, hmy]

theorem act_of_x {x y k : Fin L} {p : Conf L} (hx : k ≠ x) (hy : k ≠ y) (h : p k = some x) :
    act x y p k = p y := by simp [act, hx, hy, h]

theorem act_of_y {x y k : Fin L} {p : Conf L} (hxy : x ≠ y) (hx : k ≠ x) (hy : k ≠ y)
    (h : p k = some y) : act x y p k = p x := by simp [act, hx, hy, h, Ne.symm hxy]

theorem act_inv {x y : Fin L} {p : Conf L} (hxy : x ≠ y) (hi : Inv p) (hf : NoFix p) :
    Inv (act x y p) := by
  intro u v h
  by_cases hux : u = x
  · subst hux; rw [act_x] at h; cases h; exact act_y hxy p
  by_cases huy : u = y
  · subst huy; rw [act_y hxy] at h; cases h; exact act_x _ _ p
  rcases hpu : p u with _ | m
  · rw [act_of_none hux huy hpu] at h; cases h
  by_cases hmx : m = x
  · subst hmx
    rw [act_of_x hux huy hpu] at h
    have hvx : v ≠ m := by
      rintro rfl
      have := hi _ _ h
      have h2 := hi _ _ hpu
      rw [this] at h2; cases h2; exact huy rfl
    have hvy : v ≠ y := by rintro rfl; exact hf _ h
    rw [act_of_y hxy hvx hvy (hi _ _ h)]
    exact hi _ _ hpu
  by_cases hmy : m = y
  · subst hmy
    rw [act_of_y hxy hux huy hpu] at h
    have hvx : v ≠ x := by rintro rfl; exact hf _ h
    have hvy : v ≠ m := by
      rintro rfl
      have := hi _ _ h
      have h2 := hi _ _ hpu
      rw [this] at h2; cases h2; exact hux rfl
    rw [act_of_x hvx hvy (hi _ _ h)]
    exact hi _ _ hpu
  rw [act_of_some hux huy hpu hmx hmy] at h
  cases h
  exact act_of_some hmx hmy (hi _ _ hpu) hux huy

theorem act_noFix {x y : Fin L} {p : Conf L} (hxy : x ≠ y) (hi : Inv p) (hf : NoFix p) :
    NoFix (act x y p) := by
  intro u h
  by_cases hux : u = x
  · subst hux; rw [act_x] at h; cases h; exact hxy rfl
  by_cases huy : u = y
  · subst huy; rw [act_y hxy] at h; cases h; exact hxy rfl
  rcases hpu : p u with _ | m
  · rw [act_of_none hux huy hpu] at h; cases h
  by_cases hmx : m = x
  · subst hmx
    rw [act_of_x hux huy hpu] at h
    have := hi _ _ h
    rw [hpu] at this; cases this; exact hxy rfl
  by_cases hmy : m = y
  · subst hmy
    rw [act_of_y hxy hux huy hpu] at h
    have := hi _ _ h
    rw [hpu] at this; cases this; exact hxy rfl
  rw [act_of_some hux huy hpu hmx hmy] at h
  cases h; exact hf _ hpu

theorem act_pl {x y : Fin L} {p : Conf L} (hxy : y.val = x.val + 1) (hi : Inv p)
    (hf : NoFix p) (hpl : Pl p) : Pl (act x y p) := by
  have hne : x ≠ y := by intro h; rw [h] at hxy; omega
  intro a0 c0 k h ha hk
  by_cases hax : a0 = x
  · subst hax; rw [act_x] at h; cases h; omega
  by_cases hay : a0 = y
  · subst hay; rw [act_y hne] at h; cases h; omega
  rcases hpa : p a0 with _ | m0
  · rw [act_of_none hax hay hpa] at h; cases h
  by_cases hm0x : m0 = x
  · subst hm0x
    rw [act_of_x hax hay hpa] at h
    have hpx : p m0 = some a0 := hi _ _ hpa
    have hpc : p c0 = some y := hi _ _ h
    have h1 : a0 < m0 := by
      by_contra hc
      obtain ⟨n, hn, -, h2⟩ := hpl m0 a0 y hpx (by omega) (by omega)
      rw [h] at hn; cases hn; omega
    have hc0x : c0 ≠ m0 := by
      rintro rfl
      have := hi _ _ h; rw [hpx] at this; cases this; exact hay rfl
    have hc0y : c0 ≠ y := by rintro rfl; exact hf _ h
    have h2 : y < c0 := by
      by_contra hc
      obtain ⟨n, hn, h3, -⟩ := hpl c0 y m0 hpc (by omega) (by omega)
      rw [hpx] at hn; cases hn; omega
    by_cases hkx : k = m0
    · subst hkx; exact ⟨y, act_x _ _ _, by omega, by omega⟩
    by_cases hky : k = y
    · subst hky; exact ⟨m0, act_y hne _, by omega, by omega⟩
    rcases hpk : p k with _ | m
    · rcases lt_or_gt_of_ne hkx with hlt | hgt
      · obtain ⟨n, hn, -⟩ := hpl a0 m0 k hpa ha hlt; rw [hpk] at hn; cases hn
      · obtain ⟨n, hn, -⟩ := hpl y c0 k h (by omega) hk; rw [hpk] at hn; cases hn
    by_cases hmx : m = m0
    · subst hmx; have := hi _ _ hpk; rw [hpx] at this; cases this; omega
    by_cases hmy : m = y
    · subst hmy; have := hi _ _ hpk; rw [h] at this; cases this; omega
    refine ⟨m, act_of_some hkx hky hpk hmx hmy, ?_⟩
    rcases lt_or_gt_of_ne hkx with hlt | hgt
    · obtain ⟨n, hn, h3, h4⟩ := hpl a0 m0 k hpa ha hlt
      rw [hpk] at hn; cases hn; omega
    · obtain ⟨n, hn, h3, h4⟩ := hpl y c0 k h (by omega) hk
      rw [hpk] at hn; cases hn; omega
  by_cases hm0y : m0 = y
  · subst hm0y
    rw [act_of_y hne hax hay hpa] at h
    have hpy : p m0 = some a0 := hi _ _ hpa
    have hpc : p c0 = some x := hi _ _ h
    have hc0x : c0 ≠ x := by rintro rfl; exact hf _ h
    by_cases hlt : a0 < m0
    · -- arcs (a0, y) ⊃ (c0, x), new arc (a0, c0)
      obtain ⟨n, hn, h3, h4⟩ := hpl a0 m0 x hpa (by omega) (by omega)
      rw [h] at hn; cases hn
      have hkx : k ≠ x := by omega
      have hky : k ≠ m0 := by omega
      obtain ⟨m, hm, h5, h6⟩ := hpl a0 m0 k hpa ha (by omega)
      have hmx : m ≠ x := by
        rintro rfl; have := hi _ _ hm; rw [h] at this; cases this; omega
      have hmy : m ≠ m0 := by
        rintro rfl; have := hi _ _ hm; rw [hpy] at this; cases this; omega
      refine ⟨m, act_of_some hkx hky hm hmx hmy, h5, ?_⟩
      by_contra hc
      have hmc : m ≠ c0 := by
        rintro rfl; have := hi _ _ hm; rw [hpc] at this; cases this; exact hkx rfl
      obtain ⟨n, hn, h7, -⟩ := hpl c0 x m hpc (by omega) (by omega)
      rw [hi _ _ hm] at hn; cases hn; omega
    · -- arcs (x, c0) ⊃ (y, a0), new arc (a0, c0)
      have hgt : m0 < a0 := by omega
      have hkx : k ≠ x := by omega
      have hky : k ≠ m0 := by omega
      obtain ⟨m, hm, h5, h6⟩ := hpl x c0 k h (by omega) hk
      have hmx : m ≠ x := by
        rintro rfl; have := hi _ _ hm; rw [h] at this; cases this; omega
      have hmy : m ≠ m0 := by
        rintro rfl; have := hi _ _ hm; rw [hpy] at this; cases this; omega
      refine ⟨m, act_of_some hkx hky hm hmx hmy, ?_, h6⟩
      by_contra hc
      have hma : m ≠ a0 := by
        rintro rfl; have := hi _ _ hm; rw [hpa] at this; cases this; exact hky rfl
      obtain ⟨n, hn, -, h8⟩ := hpl m0 a0 m hpy (by omega) (by omega)
      rw [hi _ _ hm] at hn; cases hn; omega
  -- an old arc
  rw [act_of_some hax hay hpa hm0x hm0y] at h
  cases h
  obtain ⟨m, hm, h1, h2⟩ := hpl a0 c0 k hpa ha hk
  by_cases hkx : k = x
  · subst hkx; exact ⟨y, act_x _ _ _, by omega, by omega⟩
  by_cases hky : k = y
  · subst hky; exact ⟨x, act_y hne _, by omega, by omega⟩
  by_cases hmx : m = x
  · subst hmx
    rw [act_of_x hkx hky hm]
    exact hpl a0 c0 y hpa (by omega) (by omega)
  by_cases hmy : m = y
  · subst hmy
    rw [act_of_y hne hkx hky hm]
    exact hpl a0 c0 x hpa (by omega) (by omega)
  exact ⟨m, act_of_some hkx hky hm hmx hmy, h1, h2⟩

theorem act_isLS {x y : Fin L} {p : Conf L} (hxy : y.val = x.val + 1) (hp : IsLS p) :
    IsLS (act x y p) := by
  have hne : x ≠ y := by intro h; rw [h] at hxy; omega
  exact ⟨act_inv hne hp.1 hp.2.1, act_noFix hne hp.1 hp.2.1, act_pl hxy hp.1 hp.2.1 hp.2.2⟩

/-! ## The scalar of the action -/

section Coef

variable {K : Type*} [CommRing K]

/-- The scalar of the cup-cap at `x, y` on `p`: `δ` if `x, y` are already joined (a closed
loop), `0` if both are defects (two through strands are capped, which leaves the cell), and
`1` otherwise. -/
def coef (δ : K) (x y : Fin L) (p : Conf L) : K :=
  if p x = some y then δ else if p x = none ∧ p y = none then 0 else 1

end Coef

/-! ## Relations between the raw actions -/

theorem act_comm {x y : Fin L} (hxy : x ≠ y) (p : Conf L) : act x y p = act y x p := by
  funext k
  by_cases hx : k = x
  · subst hx; rw [act_x, act_y (Ne.symm hxy)]
  by_cases hy : k = y
  · subst hy; rw [act_x, act_y hxy]
  rw [act_other' hx hy, act_other' hy hx]
  rcases p k with _ | m
  · rfl
  · simp only [Option.bind_some]
    by_cases h1 : m = x
    · subst h1; simp [hxy]
    · simp [h1]

theorem act_self {x y : Fin L} {q : Conf L} (hi : Inv q) (h : q x = some y) :
    act x y q = q := by
  have hy : q y = some x := hi _ _ h
  funext k
  by_cases hx : k = x
  · subst hx; rw [act_x, h]
  by_cases hky : k = y
  · subst hky
    have hxy : x ≠ k := by rintro rfl; exact hx rfl
    rw [act_y hxy, hy]
  rcases hk : q k with _ | m
  · exact act_of_none hx hky hk
  by_cases hmx : m = x
  · subst hmx; have := hi _ _ hk; rw [h] at this; cases this; exact absurd rfl hky
  by_cases hmy : m = y
  · subst hmy; have := hi _ _ hk; rw [hy] at this; cases this; exact absurd rfl hx
  exact act_of_some hx hky hk hmx hmy

/-- **The braid-type relation, raw form.** If `u, v` are joined in `q`, then cupping at `v, w`
and then at `u, v` returns `q`. -/
theorem act_act_of_joined {u v w : Fin L} (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    {q : Conf L} (hi : Inv q) (h : q u = some v) : act u v (act v w q) = q := by
  have hv : q v = some u := hi _ _ h
  set r := act v w q with hr
  have hru : r u = q w := act_of_x huv huw h
  have hrv : r v = some w := act_x _ _ _
  have hrw : r w = some v := act_y hvw _
  funext k
  by_cases hku : k = u
  · subst hku; rw [act_x, h]
  by_cases hkv : k = v
  · subst hkv; rw [act_y huv, hv]
  by_cases hkw : k = w
  · subst hkw; rw [act_of_y huv hku hkv hrw, hru]
  rcases hk : q k with _ | m
  · exact act_of_none hku hkv (act_of_none hkv hkw hk)
  by_cases hmv : m = v
  · subst hmv; have := hi _ _ hk; rw [hv] at this; cases this; exact absurd rfl hku
  by_cases hmu : m = u
  · subst hmu; have := hi _ _ hk; rw [h] at this; cases this; exact absurd rfl hkv
  by_cases hmw : m = w
  · subst hmw
    have h1 : r k = some u := by rw [hr, act_of_y hvw hkv hkw hk, hv]
    rw [act_of_x hku hkv h1, hrv]
  have h1 : r k = some m := act_of_some hkv hkw hk hmv hmw
  exact act_of_some hku hkv h1 hmu hmv

theorem coef_one_of_joined {K : Type*} [CommRing K] (δ : K) {u v w : Fin L} (huw : u ≠ w)
    {q : Conf L} (hi : Inv q) (h : q u = some v) : coef δ v w q = 1 := by
  have hv : q v = some u := hi _ _ h
  simp [coef, hv, huw]

theorem coef_one_of_joined' {K : Type*} [CommRing K] (δ : K) {u v w : Fin L} (huv : u ≠ v)
    (huw : u ≠ w) (hvw : v ≠ w) {q : Conf L} (hi : Inv q) (_hf : NoFix q)
    (h : q u = some v) : coef δ u v (act v w q) = 1 := by
  have hv : q v = some u := hi _ _ h
  have hru : act v w q u = q w := act_of_x huv huw h
  have hrv : act v w q v = some w := act_x _ _ _
  have hqw : q w ≠ some v := by
    intro h'; have := hi _ _ h'; rw [hv] at this; cases this; exact huw rfl
  simp [coef, hru, hrv, hqw]

/-- Far commutation, the case of a point `k` joined to `x`. -/
theorem act_far_of_x {x y u v k : Fin L} (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v) {p : Conf L} (hi : Inv p)
    (hkx : k ≠ x) (hky : k ≠ y) (hku : k ≠ u) (hkv : k ≠ v) (hk : p k = some x) :
    act x y (act u v p) k = act u v (act x y p) k := by
  have hpx : p x = some k := hi _ _ hk
  have h1 : act u v p k = some x := act_of_some hku hkv hk hxu hxv
  rw [act_of_x hkx hky h1]
  have h2 : act x y p k = p y := act_of_x hkx hky hk
  rcases hpy : p y with _ | b
  · rw [act_of_none hyu hyv hpy, act_of_none hku hkv (by rw [h2, hpy])]
  by_cases hbu : b = u
  · subst hbu
    rw [act_of_x hyu hyv hpy, act_of_x hku hkv (by rw [act_of_x hkx hky hk, hpy])]
    rcases hpv : p v with _ | d
    · exact (act_of_none (Ne.symm hxv) (Ne.symm hyv) hpv).symm
    by_cases hdx : d = x
    · subst hdx; have := hi _ _ hpv; rw [hpx] at this; cases this; exact absurd rfl hkv
    by_cases hdy : d = y
    · subst hdy; have := hi _ _ hpv; rw [hpy] at this; cases this; exact absurd rfl huv
    exact (act_of_some (Ne.symm hxv) (Ne.symm hyv) hpv hdx hdy).symm
  by_cases hbv : b = v
  · subst hbv
    rw [act_of_y huv hyu hyv hpy, act_of_y huv hku hkv (by rw [act_of_x hkx hky hk, hpy])]
    rcases hpu : p u with _ | d
    · exact (act_of_none (Ne.symm hxu) (Ne.symm hyu) hpu).symm
    by_cases hdx : d = x
    · subst hdx; have := hi _ _ hpu; rw [hpx] at this; cases this; exact absurd rfl hku
    by_cases hdy : d = y
    · subst hdy; have := hi _ _ hpu; rw [hpy] at this; cases this; exact absurd rfl huv
    exact (act_of_some (Ne.symm hxu) (Ne.symm hyu) hpu hdx hdy).symm
  rw [act_of_some hyu hyv hpy hbu hbv]
  exact (act_of_some hku hkv (by rw [act_of_x hkx hky hk, hpy]) hbu hbv).symm

/-- **Far commutation, raw form.** Cup-caps at disjoint pairs of points commute. -/
theorem act_far {x y u v : Fin L} (hxy : x ≠ y) (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v) {p : Conf L} (hi : Inv p) (_hf : NoFix p) :
    act x y (act u v p) = act u v (act x y p) := by
  funext k
  by_cases hkx : k = x
  · subst hkx; rw [act_x, act_of_some hxu hxv (act_x _ _ _) hyu hyv]
  by_cases hky : k = y
  · subst hky; rw [act_y hxy, act_of_some hyu hyv (act_y hxy _) hxu hxv]
  by_cases hku : k = u
  · subst hku
    rw [act_x, act_of_some (Ne.symm hxu) (Ne.symm hyu) (act_x _ _ _) (Ne.symm hxv)
      (Ne.symm hyv)]
  by_cases hkv : k = v
  · subst hkv
    rw [act_y huv, act_of_some (Ne.symm hxv) (Ne.symm hyv) (act_y huv _) (Ne.symm hxu)
      (Ne.symm hyu)]
  rcases hk : p k with _ | m
  · rw [act_of_none hkx hky (act_of_none hku hkv hk),
      act_of_none hku hkv (act_of_none hkx hky hk)]
  by_cases hmx : m = x
  · subst hmx; exact act_far_of_x hxu hxv hyu hyv huv hi hkx hky hku hkv hk
  by_cases hmy : m = y
  · subst hmy
    rw [act_comm hxy, act_comm hxy]
    exact act_far_of_x hyu hyv hxu hxv huv hi hky hkx hku hkv hk
  by_cases hmu : m = u
  · subst hmu
    exact (act_far_of_x (Ne.symm hxu) (Ne.symm hyu) (Ne.symm hxv) (Ne.symm hyv) hxy
      hi hku hkv hkx hky hk).symm
  by_cases hmv : m = v
  · subst hmv
    rw [act_comm huv, act_comm huv]
    exact (act_far_of_x (Ne.symm hxv) (Ne.symm hyv) (Ne.symm hxu)
      (Ne.symm hyu) hxy hi hkv hku hkx hky hk).symm
  rw [act_of_some hkx hky (act_of_some hku hkv hk hmu hmv) hmx hmy,
    act_of_some hku hkv (act_of_some hkx hky hk hmx hmy) hmu hmv]

/-! ## Far commutation of the scalars -/

section CoefFar

variable {K : Type*} [CommRing K] (δ : K)

theorem coef_of_joined {x y : Fin L} {q : Conf L} (h : q x = some y) : coef δ x y q = δ := by
  simp [coef, h]

theorem coef_of_none {x y : Fin L} {q : Conf L} (hx : q x = none) (hy : q y = none) :
    coef δ x y q = 0 := by
  simp [coef, hx, hy]

theorem coef_of_live {x y : Fin L} {q : Conf L} (hj : q x ≠ some y)
    (hl : q x ≠ none ∨ q y ≠ none) : coef δ x y q = 1 := by
  unfold coef
  rw [if_neg hj, if_neg]
  rintro ⟨h1, h2⟩
  rcases hl with h | h <;> contradiction

theorem coef_congr {x y : Fin L} {p q : Conf L} (hx : q x = p x) (hy : q y = p y) :
    coef δ x y q = coef δ x y p := by
  simp only [coef, hx, hy]

theorem coef_comm {x y : Fin L} {p : Conf L} (hi : Inv p) : coef δ x y p = coef δ y x p := by
  unfold coef
  by_cases h : p x = some y
  · rw [if_pos h, if_pos (hi _ _ h)]
  · have h' : p y ≠ some x := fun h' => h (hi _ _ h')
    rw [if_neg h, if_neg h']
    simp only [and_comm]

theorem act_eq_self_at {x y k : Fin L} {p : Conf L} (hx : k ≠ x) (hy : k ≠ y)
    (h1 : p k ≠ some x) (h2 : p k ≠ some y) : act x y p k = p k := by
  rcases hk : p k with _ | m
  · exact act_of_none hx hy hk
  · rw [hk] at h1 h2
    exact act_of_some hx hy hk (fun h => h1 (by rw [h])) (fun h => h2 (by rw [h]))

/-- Far commutation of the scalars when `x` is joined to `u`. -/
theorem coef_far_of_xu {x y u v : Fin L} (hxy : x ≠ y) (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v) {p : Conf L} (hi : Inv p) (_hf : NoFix p)
    (hpx : p x = some u) :
    coef δ x y (act u v p) * coef δ u v p = coef δ u v (act x y p) * coef δ x y p := by
  have hpu : p u = some x := hi _ _ hpx
  have hqx : act u v p x = p v := act_of_x hxu hxv hpx
  have hru : act x y p u = p y := act_of_x (Ne.symm hxu) (Ne.symm hyu) hpu
  have cuv : coef δ u v p = 1 :=
    coef_of_live δ (by rw [hpu]; simpa using hxv) (Or.inl (by simp [hpu]))
  have cxy : coef δ x y p = 1 :=
    coef_of_live δ (by rw [hpx]; simp [Ne.symm hyu]) (Or.inl (by simp [hpx]))
  rw [cuv, cxy]
  rcases hpy : p y with _ | b
  · have hqy : act u v p y = none := act_of_none hyu hyv hpy
    rcases hpv : p v with _ | d
    · rw [coef_of_none δ (by rw [hqx, hpv]) hqy,
        coef_of_none δ (by rw [hru, hpy]) (act_of_none (Ne.symm hxv) (Ne.symm hyv) hpv)]
    · have hdx : d ≠ x := by
        rintro rfl; have := hi _ _ hpv; rw [hpx] at this; cases this; exact huv rfl
      have hdy : d ≠ y := by rintro rfl; have := hi _ _ hpv; rw [hpy] at this; cases this
      rw [coef_of_live δ (by rw [hqx, hpv]; simpa using hdy) (Or.inl (by rw [hqx, hpv]; simp)),
        coef_of_live δ (by rw [hru, hpy]; simp)
          (Or.inr (by rw [act_of_some (Ne.symm hxv) (Ne.symm hyv) hpv hdx hdy]; simp))]
  · have hbx : b ≠ x := by
      rintro rfl; have := hi _ _ hpy; rw [hpx] at this; cases this; exact hyu rfl
    have hbu : b ≠ u := by
      rintro rfl; have := hi _ _ hpy; rw [hpu] at this; cases this; exact hxy rfl
    by_cases hbv : b = v
    · subst hbv
      have hpv : p b = some y := hi _ _ hpy
      rw [coef_of_joined δ (by rw [hqx, hpv]), coef_of_joined δ (by rw [hru, hpy])]
    · have hqy : act u v p y = some b := act_of_some hyu hyv hpy hbu hbv
      have hpv : p v ≠ some y := by
        intro h; have := hi _ _ h; rw [hpy] at this; cases this; exact hbv rfl
      rw [coef_of_live δ (by rw [hqx]; exact hpv) (Or.inr (by rw [hqy]; simp)),
        coef_of_live δ (by rw [hru, hpy]; simpa using hbv) (Or.inl (by rw [hru, hpy]; simp))]

/-- **Far commutation of the scalars.** -/
theorem coef_far {x y u v : Fin L} (hxy : x ≠ y) (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v) {p : Conf L} (hi : Inv p) (hf : NoFix p) :
    coef δ x y (act u v p) * coef δ u v p = coef δ u v (act x y p) * coef δ x y p := by
  have iuv : Inv (act u v p) := act_inv huv hi hf
  have ixy : Inv (act x y p) := act_inv hxy hi hf
  by_cases h1 : p x = some u
  · exact coef_far_of_xu δ hxy hxu hxv hyu hyv huv hi hf h1
  by_cases h2 : p x = some v
  · have := coef_far_of_xu δ hxy hxv hxu hyv hyu (Ne.symm huv) hi hf h2
    rwa [act_comm (Ne.symm huv), coef_comm δ hi (x := v), coef_comm δ ixy (x := v)] at this
  by_cases h3 : p y = some u
  · have := coef_far_of_xu δ (Ne.symm hxy) hyu hyv hxu hxv huv hi hf h3
    rwa [act_comm (Ne.symm hxy), coef_comm δ hi (x := y), coef_comm δ iuv (x := y)] at this
  by_cases h4 : p y = some v
  · have := coef_far_of_xu δ (Ne.symm hxy) hyv hyu hxv hxu (Ne.symm huv) hi hf h4
    rwa [act_comm (Ne.symm hxy), act_comm (Ne.symm huv), coef_comm δ hi (x := y),
      coef_comm δ hi (x := v), coef_comm δ (act_inv huv hi hf) (x := y),
      coef_comm δ (act_inv hxy hi hf) (x := v)] at this
  have e1 : coef δ x y (act u v p) = coef δ x y p :=
    coef_congr δ (act_eq_self_at hxu hxv h1 h2) (act_eq_self_at hyu hyv h3 h4)
  have e2 : coef δ u v (act x y p) = coef δ u v p := by
    refine coef_congr δ (act_eq_self_at (Ne.symm hxu) (Ne.symm hyu) ?_ ?_)
      (act_eq_self_at (Ne.symm hxv) (Ne.symm hyv) ?_ ?_)
    · exact fun h => h1 (hi _ _ h)
    · exact fun h => h3 (hi _ _ h)
    · exact fun h => h2 (hi _ _ h)
    · exact fun h => h4 (hi _ _ h)
  rw [e1, e2, mul_comm]

end CoefFar

end QOU.FluidDynamics.AetherTLCell
