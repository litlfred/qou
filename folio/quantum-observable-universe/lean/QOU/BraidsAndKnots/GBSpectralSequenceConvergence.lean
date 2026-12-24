import QOU.BraidsAndKnots.GBSpectralSequenceDSquared

/-!
# `QOU.BraidKnot.FirstPage` — the spectral sequence of a filtered cochain complex, and its convergence

LaTeX label: `prop:gb-spectral-sequence`, parts (1) and (3) (bean `qou-qek8`).

`GBSpectralSequenceE1` defines Weibel's `Z_r^p = {x ∈ F^p : dx ∈ F^{p+r}}` and
`B_r^p = d(F^{p−r}) ∩ F^p` and treats the first page. This file treats every page
`E_{r+1}^p = Z_{r+1}^p / (B_r^p + Z_r^{p+1})` ([weibel1994] §5.4).

**For every filtered cochain complex** of abelian groups (`d ∘ d = 0`, `d(F^p) ⊆ F^p`, `F`
decreasing):

* `inErDenom_zr` — the denominator lies in the numerator, so the page is defined;
* `zr_d`, `inErDenom_d` — `d` sends numerator to numerator and denominator to denominator, so it
  induces `d_{r+1} : E_{r+1}^p → E_{r+1}^{p+r+1}`;
* `ker_page`, `im_page`, `im_page_deg0` — `E_{r+2} = H(E_{r+1})`: a class killed by `d_{r+1}` has a
  representative in `Z_{r+2}`, and such a representative is zero on the next page iff its class
  is in the image of `d_{r+1}`.

**Convergence** ([weibel1994] Thm 5.5.1, one bidegree at a time). When `F^{p+r+1} C^{k+1} = 0` and
`F^{p−r} C^{k−1} = C^{k−1}`:

* `zr_iff_cocycle` — the numerator is the cocycles in `F^p`;
* `inErDenom_iff_gr_zero` — a cocycle in `F^p` is zero on the page iff its cohomology class lies
  in `F^{p+1} H`. So `E_{r+1}^p` is `F^p H / F^{p+1} H`, for every such `r`.

**The length filtration.** For lengths in `[0, N]` the weights of `k`-cochains lie in `[−N, kN]`
(`inFSub_eq_top`, `inFSub_eq_bot`), so for `r ≥ (k + 2) N` and every associative length-filtered
algebra the page `E_{r+1}^{p,k}` is `gr^p HH^k` (`hochschild_length_convergence`), in particular
for `H_{n+1}(R, q)` (`PermLength.perm_hecke_convergence`). In degree `0` the cocycles are the
centre (`coordDiff_zero_iff_central`).

As in `GBSpectralSequenceE1` the isomorphisms are stated without quotients. Ring-first: additive
groups, no field, no fraction, no `classical`. Pre-transcription stage `T2`.
-/

namespace QOU.BraidKnot

namespace FirstPage

section Pages

variable {C : ℕ → Type*} [∀ k, AddCommGroup (C k)]
  (d : ∀ k, C k →+ C (k + 1)) (F : ℤ → ∀ k, AddSubgroup (C k))

/-- `x ∈ B_r^{p,k+1} + Z_r^{p+1,k+1}`, the subgroup by which
`E_{r+1}^{p,k+1} = Z_{r+1}^p / (B_r^p + Z_r^{p+1})` divides ([weibel1994] §5.4). In cochain
degree `0` there are no coboundaries and the denominator is `Z_r^{p+1,0}`. -/
def InErDenom (r : ℕ) (p : ℤ) (k : ℕ) (x : C (k + 1)) : Prop :=
  ∃ y z, Br d F r p k y ∧ Zr d F r (p + 1) (k + 1) z ∧ x = y + z

variable {d F}

/-- On the first page this is the denominator of `GBSpectralSequenceE1`. -/
theorem inErDenom_zero_iff (p : ℤ) (k : ℕ) (x : C (k + 1)) :
    InErDenom d F 0 p k x ↔ InE1Denom d F p k x := Iff.rfl

/-- A decreasing filtration is decreasing over any distance. -/
theorem filtration_le (hanti : ∀ p k, F (p + 1) k ≤ F p k) {p q : ℤ} (hpq : p ≤ q) (k : ℕ) :
    F q k ≤ F p k := by
  obtain ⟨m, rfl⟩ := Int.le.dest hpq
  induction m with
  | zero => simp
  | succ m ih =>
    refine le_trans ?_ (ih (by omega))
    rw [show p + ((m + 1 : ℕ) : ℤ) = p + (m : ℤ) + 1 by push_cast; ring]
    exact hanti _ k

/-- **The page is defined:** `B_r^p + Z_r^{p+1} ⊆ Z_{r+1}^p`. -/
theorem inErDenom_zr (hdd : ∀ k x, d (k + 1) (d k x) = 0) (hanti : ∀ p k, F (p + 1) k ≤ F p k)
    {r : ℕ} {p : ℤ} {k : ℕ} {x : C (k + 1)} (hx : InErDenom d F r p k x) :
    Zr d F (r + 1) p (k + 1) x := by
  obtain ⟨y, z, ⟨⟨w, _, rfl⟩, hy⟩, hz, rfl⟩ := hx
  refine ⟨add_mem hy (hanti p _ hz.1), ?_⟩
  rw [map_add, hdd, zero_add, show p + ((r + 1 : ℕ) : ℤ) = p + 1 + r by push_cast; ring]
  exact hz.2

/-- In degree `0` the denominator `Z_r^{p+1}` lies in `Z_{r+1}^p`. -/
theorem zr_succ_zr (hanti : ∀ p k, F (p + 1) k ≤ F p k) {r : ℕ} {p : ℤ} {k : ℕ} {x : C k}
    (hx : Zr d F r (p + 1) k x) : Zr d F (r + 1) p k x := by
  refine ⟨hanti p _ hx.1, ?_⟩
  rw [show p + ((r + 1 : ℕ) : ℤ) = p + 1 + r by push_cast; ring]
  exact hx.2

/-- **The page differential on numerators:** `d(Z_r^p) ⊆ Z_r^{p+r}`. -/
theorem zr_d (hdd : ∀ k x, d (k + 1) (d k x) = 0) {r : ℕ} {p : ℤ} {k : ℕ} {x : C k}
    (hx : Zr d F r p k x) : Zr d F r (p + r) (k + 1) (d k x) := by
  refine ⟨hx.2, ?_⟩
  rw [hdd]
  exact zero_mem _

/-- `d` sends `Z_r^{p+1}` into the denominator `B_r^{p+r+1} + Z_r^{p+r+2}` of the target. -/
theorem zr_succ_d {r : ℕ} {p : ℤ} {k : ℕ} {x : C k} (hx : Zr d F r (p + 1) k x) :
    InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) k (d k x) := by
  refine ⟨d k x, 0, ⟨⟨x, ?_, rfl⟩, ?_⟩, ⟨zero_mem _, ?_⟩, (add_zero _).symm⟩
  · rw [show p + ((r + 1 : ℕ) : ℤ) - r = p + 1 by push_cast; ring]
    exact hx.1
  · rw [show p + ((r + 1 : ℕ) : ℤ) = p + 1 + r by push_cast; ring]
    exact hx.2
  · rw [map_zero]
    exact zero_mem _

/-- **The page differential is well defined:** `d` sends the denominator of `E_{r+1}^p` into the
denominator of `E_{r+1}^{p+r+1}`. -/
theorem inErDenom_d (hdd : ∀ k x, d (k + 1) (d k x) = 0) {r : ℕ} {p : ℤ} {k : ℕ}
    {x : C (k + 1)} (hx : InErDenom d F r p k x) :
    InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) (k + 1) (d (k + 1) x) := by
  obtain ⟨y, z, ⟨⟨w, _, rfl⟩, _⟩, hz, rfl⟩ := hx
  rw [map_add, hdd, zero_add]
  exact zr_succ_d hz

/-- **`E_{r+2} = H(E_{r+1})`, cocycles.** If the class of `x ∈ Z_{r+1}^p` is killed by `d_{r+1}`,
then `x` differs from an element of `Z_{r+2}^p` by an element `y` of `Z_r^{p+1}`, which is zero
on page `r + 1`. -/
theorem ker_page (hanti : ∀ p k, F (p + 1) k ≤ F p k) {r : ℕ} {p : ℤ} {k : ℕ} {x : C k}
    (hx : Zr d F (r + 1) p k x) (h : InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) k (d k x)) :
    ∃ y, Zr d F r (p + 1) k y ∧ Zr d F (r + 2) p k (x - y) := by
  obtain ⟨_, z, ⟨⟨y, hy, rfl⟩, hy2⟩, hz, hxz⟩ := h
  rw [show p + ((r + 1 : ℕ) : ℤ) - r = p + 1 by push_cast; ring] at hy
  refine ⟨y, ⟨hy, ?_⟩, sub_mem hx.1 (hanti p _ hy), ?_⟩
  · rw [show p + 1 + (r : ℤ) = p + ((r + 1 : ℕ) : ℤ) by push_cast; ring]
    exact hy2
  · rw [map_sub, hxz, add_sub_cancel_left,
      show p + ((r + 2 : ℕ) : ℤ) = p + ((r + 1 : ℕ) : ℤ) + 1 by push_cast; ring]
    exact hz.1

/-- **`E_{r+2} = H(E_{r+1})`, coboundaries.** `x ∈ Z_{r+2}^p` is zero on page `r + 2` iff on page
`r + 1` its class is `d_{r+1}` of the class of some `w ∈ Z_{r+1}^{p−r−1}`. -/
theorem im_page (hdd : ∀ k x, d (k + 1) (d k x) = 0) (hanti : ∀ p k, F (p + 1) k ≤ F p k)
    {r : ℕ} {p : ℤ} {k : ℕ} {x : C (k + 1)} (hx : Zr d F (r + 2) p (k + 1) x) :
    InErDenom d F (r + 1) p k x ↔
      ∃ w, Zr d F (r + 1) (p - ((r + 1 : ℕ) : ℤ)) k w ∧ InErDenom d F r p k (x - d k w) := by
  constructor
  · rintro ⟨_, z, ⟨⟨w, hw, rfl⟩, hw2⟩, hz, rfl⟩
    refine ⟨w, ⟨hw, by rwa [sub_add_cancel]⟩, 0, z, ⟨⟨0, zero_mem _, map_zero _⟩, zero_mem _⟩,
      ⟨hz.1, ?_⟩, by abel⟩
    exact filtration_le hanti (by push_cast; omega) _ hz.2
  · rintro ⟨w, hw, _, z, ⟨⟨v, hv, rfl⟩, hv2⟩, hz, hxz⟩
    have hdw : d k w ∈ F p (k + 1) := by simpa using hw.2
    have hxe : x = d k (w + v) + z := by
      rw [map_add, add_assoc, ← hxz]; abel
    refine ⟨d k (w + v), z, ⟨⟨w + v, add_mem hw.1 ?_, rfl⟩, ?_⟩, ⟨hz.1, ?_⟩, hxe⟩
    · exact filtration_le hanti (by push_cast; omega) _ hv
    · rw [map_add]; exact add_mem hdw hv2
    · have hdz : d (k + 1) z = d (k + 1) x := by rw [hxe, map_add, hdd, zero_add]
      rw [hdz, show p + 1 + ((r + 1 : ℕ) : ℤ) = p + ((r + 2 : ℕ) : ℤ) by push_cast; ring]
      exact hx.2

/-- **`E_{r+2} = H(E_{r+1})` in degree `0`**, where there are no coboundaries: `x ∈ Z_{r+2}^p` is
zero on page `r + 2` iff it is zero on page `r + 1`. -/
theorem im_page_deg0 (hanti : ∀ p k, F (p + 1) k ≤ F p k) {r : ℕ} {p : ℤ} {x : C 0}
    (hx : Zr d F (r + 2) p 0 x) : Zr d F (r + 1) (p + 1) 0 x ↔ Zr d F r (p + 1) 0 x := by
  constructor
  · exact fun h => ⟨h.1, filtration_le hanti (by push_cast; omega) _ h.2⟩
  · refine fun h => ⟨h.1, ?_⟩
    rw [show p + 1 + ((r + 1 : ℕ) : ℤ) = p + ((r + 2 : ℕ) : ℤ) by push_cast; ring]
    exact hx.2

/-! ## Convergence -/

/-- When `F^{p+r}` vanishes in the next degree, `Z_r^p` is the cocycles in `F^p`. -/
theorem zr_iff_cocycle {r : ℕ} {p : ℤ} {k : ℕ} (hbot : F (p + r) (k + 1) = ⊥) (x : C k) :
    Zr d F r p k x ↔ x ∈ F p k ∧ d k x = 0 := by
  unfold Zr
  rw [hbot, AddSubgroup.mem_bot]

/-- **Convergence, `E_{r+1}^p = F^p H / F^{p+1} H`.** When `F^{p+1+r} C^{k+2} = 0` and
`F^{p−r} C^k = C^k`, a cocycle `x ∈ F^p C^{k+1}` is zero on page `r + 1` iff its cohomology class
is the class of a cocycle in `F^{p+1}`. -/
theorem inErDenom_iff_gr_zero (hanti : ∀ p k, F (p + 1) k ≤ F p k) {r : ℕ} {p : ℤ} {k : ℕ}
    (hbot : F (p + 1 + r) (k + 1 + 1) = ⊥) (htop : F (p - r) k = ⊤) {x : C (k + 1)}
    (hx : x ∈ F p (k + 1)) :
    InErDenom d F r p k x ↔
      ∃ z, z ∈ F (p + 1) (k + 1) ∧ d (k + 1) z = 0 ∧ ∃ w, x = d k w + z := by
  constructor
  · rintro ⟨_, z, ⟨⟨w, _, rfl⟩, _⟩, hz, hxz⟩
    obtain ⟨h1, h2⟩ := (zr_iff_cocycle hbot z).1 hz
    exact ⟨z, h1, h2, w, hxz⟩
  · rintro ⟨z, h1, h2, w, hxz⟩
    refine ⟨d k w, z, ⟨⟨w, htop ▸ AddSubgroup.mem_top w, rfl⟩, ?_⟩,
      (zr_iff_cocycle hbot z).2 ⟨h1, h2⟩, hxz⟩
    rw [← sub_eq_iff_eq_add.2 hxz]
    exact sub_mem hx (hanti p _ h1)

end Pages

/-! ## The length filtration of the Hochschild complex -/

section Length

variable {R : Type*} [CommRing R] {W : Type*}

/-- For lengths in `[0, N]`, every `k`-cochain has weight at least `−N`. -/
theorem inFSub_eq_top {ℓ : W → ℤ} {N : ℤ} (h0 : ∀ w, 0 ≤ ℓ w) (hN : ∀ w, ℓ w ≤ N) {p : ℤ}
    (hp : p ≤ -N) (k : ℕ) : inFSub (R := R) ℓ p k = ⊤ := by
  rw [eq_top_iff]
  intro f _ x v hw
  have h1 : 0 ≤ ∑ j, ℓ (x j) := Finset.sum_nonneg fun _ _ => h0 _
  have h2 := hN v
  unfold weight at hw
  omega

/-- For lengths in `[0, N]`, no nonzero `k`-cochain has weight above `kN`. -/
theorem inFSub_eq_bot {ℓ : W → ℤ} {N : ℤ} (h0 : ∀ w, 0 ≤ ℓ w) (hN : ∀ w, ℓ w ≤ N) {p : ℤ}
    {k : ℕ} (hp : k * N < p) : inFSub (R := R) ℓ p k = ⊥ := by
  rw [eq_bot_iff]
  intro f hf
  rw [AddSubgroup.mem_bot]
  funext x v
  refine hf x v ?_
  have h1 : ∑ j, ℓ (x j) ≤ k * N := by
    simpa using Finset.sum_le_sum fun j (_ : j ∈ Finset.univ) => hN (x j)
  have h2 := h0 v
  unfold weight
  omega

variable [Fintype W]

/-- `E_{r+1}^{p,k+1}` denominator of the Hochschild complex. -/
abbrev ErDenom (ℓ : W → ℤ) (c : W → W → W → R) (r : ℕ) (p : ℤ) (k : ℕ)
    (x : (Fin (k + 1) → W) → W → R) : Prop :=
  InErDenom (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) r p k x

/-- `Z_r^{p,k}` of the Hochschild complex. -/
abbrev ZrH (ℓ : W → ℤ) (c : W → W → W → R) (r : ℕ) (p : ℤ) (k : ℕ)
    (x : (Fin k → W) → W → R) : Prop :=
  Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) r p k x

/-- **The length spectral sequence converges to Hochschild cohomology.** Let `A` be a
length-filtered algebra with lengths in `[0, N]`, and `−N ≤ p` (below that `F^p` is everything
and `E^p = 0`). For `r ≥ (k + 2) N` the page `E_{r+1}^{p,k}` does not depend on `r`:
its numerator is the Hochschild cocycles in `F^p`, and such a cocycle is zero on the page iff it is
cohomologous to a cocycle in `F^{p+1}`. So `E_{r+1}^{p,k} = F^p HH^k / F^{p+1} HH^k`. -/
theorem hochschild_length_convergence {ℓ : W → ℤ} (c : W → W → W → R) {N : ℤ}
    (h0 : ∀ w, 0 ≤ ℓ w) (hN : ∀ w, ℓ w ≤ N) (hN0 : 0 ≤ N) {p : ℤ} (hp : -N ≤ p) (k r : ℕ)
    (hr : ((k : ℤ) + 2) * N ≤ r) :
    (∀ x, ZrH ℓ c (r + 1) p k x ↔ InF ℓ p x ∧ coordDiff c x = 0) ∧
    (∀ j, k = j + 1 → ∀ x : (Fin (j + 1) → W) → W → R, InF ℓ p x →
      (ErDenom ℓ c r p j x ↔
        ∃ z : (Fin (j + 1) → W) → W → R, InF ℓ (p + 1) z ∧ coordDiff c z = 0 ∧
          ∃ w : (Fin j → W) → W → R, x = coordDiff c w + z)) ∧
    (∀ x : (Fin k → W) → W → R, ZrH ℓ c r (p + 1) k x ↔ InF ℓ (p + 1) x ∧ coordDiff c x = 0) := by
  have hkey : ((k + 1 : ℕ) : ℤ) * N < p + 1 + r := by push_cast; nlinarith
  refine ⟨fun x => zr_iff_cocycle (d := fun k => coordDiffHom c k)
    (F := fun p k => inFSub ℓ p k) (inFSub_eq_bot h0 hN ?_) x, ?_,
    fun x => zr_iff_cocycle (d := fun k => coordDiffHom c k) (F := fun p k => inFSub ℓ p k)
      (inFSub_eq_bot h0 hN hkey) x⟩
  · push_cast at hkey ⊢; linarith
  · rintro j rfl x hx
    by_cases hpk : p ≤ ((j + 1 : ℕ) : ℤ) * N
    · refine inErDenom_iff_gr_zero (fun p k => inFSub_anti ℓ p k) (inFSub_eq_bot h0 hN hkey)
        (inFSub_eq_top h0 hN ?_ j) hx
      push_cast at hpk hr; nlinarith
    · have hx0 : x = 0 := by
        have hb := inFSub_eq_bot (R := R) (k := j + 1) h0 hN (not_le.1 hpk)
        exact (AddSubgroup.mem_bot).1 (hb ▸ (show x ∈ inFSub ℓ p (j + 1) from hx))
      subst hx0
      constructor
      · exact fun _ => ⟨0, fun _ _ _ => rfl, map_zero (coordDiffHom c (j + 1)), 0,
          by rw [add_zero]; exact (map_zero (coordDiffHom c j)).symm⟩
      · exact fun _ => ⟨0, 0, ⟨⟨0, zero_mem _, map_zero _⟩, zero_mem _⟩,
          ⟨zero_mem _, by rw [map_zero]; exact zero_mem _⟩, (add_zero _).symm⟩

/-- **`HH^0` is the centre.** A `0`-cochain is an element `a = Σ_z a_z b_z`; it is a cocycle iff
`b_u a = a b_u` for every basis element. -/
theorem coordDiff_zero_iff_central (c : W → W → W → R) (f : (Fin 0 → W) → W → R) :
    coordDiff c f = 0 ↔
      ∀ u v, ∑ z, c u z v * f Fin.elim0 z = ∑ z, f Fin.elim0 z * c z u v := by
  have h : ∀ (x : Fin 1 → W) v, coordDiff c f x v
      = ∑ z, c (x 0) z v * f Fin.elim0 z - ∑ z, f Fin.elim0 z * c z (x 0) v := by
    intro x v
    have e1 : (Fin.tail x : Fin 0 → W) = Fin.elim0 := Subsingleton.elim _ _
    have e2 : (Fin.init x : Fin 0 → W) = Fin.elim0 := Subsingleton.elim _ _
    simp only [coordDiff, e1, e2, Finset.univ_eq_empty, Finset.sum_empty, add_zero, zero_add,
      pow_one, neg_mul, one_mul, sub_eq_add_neg]
    rfl
  constructor
  · intro hf u v
    have := congrFun (congrFun hf (fun _ => u)) v
    rw [h] at this
    exact sub_eq_zero.1 this
  · intro hf
    funext x v
    rw [h, hf (x 0) v, sub_self]
    rfl

end Length

/-! ## The Hecke algebra `H_{n+1}(R, q)` -/

namespace PermLength

/-- A permutation of `n + 1` letters has at most `n(n+1)/2` inversions. -/
theorem invCount_le (n : ℕ) (σ : Equiv.Perm (Fin (n + 1))) : invCount σ ≤ n * (n + 1) / 2 := by
  have h1 : invCount σ ≤
      ((Finset.univ : Finset (Fin (n + 1) × Fin (n + 1))).filter fun p => p.1 < p.2).card :=
    Finset.card_le_card fun p hp => by
      rw [Finset.mem_filter]
      exact ⟨Finset.mem_univ _, (mem_invSet.1 hp).1⟩
  have h2 : ((Finset.univ : Finset (Fin (n + 1) × Fin (n + 1))).filter fun p => p.1 < p.2).card
      = ∑ j ∈ Finset.range (n + 1), j := by
    rw [Finset.card_filter, Fintype.sum_prod_type_right, Finset.sum_range]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.card_filter, show (Finset.univ.filter fun i => i < j) = Finset.Iio j by ext; simp,
      Fin.card_Iio]
  rw [h2, Finset.sum_range_id, Nat.add_sub_cancel, mul_comm] at h1
  exact h1

/-- **Part (3) for the Hecke algebra `H_{n+1}(R, q)`**, `N = n(n+1)/2`, `h = q − q⁻¹`: for
`−N ≤ p` and `r ≥ (k + 2) N` the page `E_{r+1}^{p,k}` of the length spectral sequence is
`gr^p HH^k(H_{n+1}, H_{n+1})`, in the three clauses of `hochschild_length_convergence`. -/
theorem perm_hecke_convergence {R : Type*} [CommRing R] (n : ℕ) (h : R) (p : ℤ)
    (hp : -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p) (k r : ℕ) (hr : (k + 2) * (n * (n + 1) / 2) ≤ r) :
    let ℓ := (permLengthData n).zlen
    let c := permHeckeC n h
    (∀ x, ZrH ℓ c (r + 1) p k x ↔ InF ℓ p x ∧ coordDiff c x = 0) ∧
    (∀ j, k = j + 1 → ∀ x : (Fin (j + 1) → _) → _ → R, InF ℓ p x →
      (ErDenom ℓ c r p j x ↔
        ∃ z : (Fin (j + 1) → _) → _ → R, InF ℓ (p + 1) z ∧ coordDiff c z = 0 ∧
          ∃ w : (Fin j → _) → _ → R, x = coordDiff c w + z)) ∧
    (∀ x : (Fin k → _) → _ → R,
      ZrH ℓ c r (p + 1) k x ↔ InF ℓ (p + 1) x ∧ coordDiff c x = 0) :=
  hochschild_length_convergence (permHeckeC n h) (fun _ => Int.natCast_nonneg _)
    (fun σ => Int.ofNat_le.2 (invCount_le n σ)) (Int.natCast_nonneg _) hp k r (by exact_mod_cast hr)

end PermLength

/-! ## The spectral sequence of a filtered cochain complex, in one statement -/

/-- **The spectral sequence of a filtered cochain complex** ([weibel1994] Thm 5.4.1), without
quotients. For every page `E_{r+1}^p = Z_{r+1}^p / (B_r^p + Z_r^{p+1})`:
1. the page is defined;
2. `d` maps numerators to numerators and denominators to denominators (in degree `0` the
   denominator is `Z_r^{p+1}`), so it induces `d_{r+1} : E_{r+1}^p → E_{r+1}^{p+r+1}`;
3. a class killed by `d_{r+1}` has a representative in `Z_{r+2}^p`;
4. `x ∈ Z_{r+2}^p` is zero on page `r + 2` iff its class on page `r + 1` is a value of `d_{r+1}`
   (in degree `0`: iff it is zero).
Parts 3 and 4 say `E_{r+2} = H(E_{r+1}, d_{r+1})`. -/
theorem filtered_complex_spectral_sequence {C : ℕ → Type*} [∀ k, AddCommGroup (C k)]
    (d : ∀ k, C k →+ C (k + 1)) (F : ℤ → ∀ k, AddSubgroup (C k))
    (hdd : ∀ k x, d (k + 1) (d k x) = 0) (hanti : ∀ p k, F (p + 1) k ≤ F p k) (r : ℕ) (p : ℤ) :
    ((∀ k x, InErDenom d F r p k x → Zr d F (r + 1) p (k + 1) x) ∧
      ∀ x : C 0, Zr d F r (p + 1) 0 x → Zr d F (r + 1) p 0 x) ∧
    ((∀ k (x : C k), Zr d F (r + 1) p k x →
        Zr d F (r + 1) (p + ((r + 1 : ℕ) : ℤ)) (k + 1) (d k x)) ∧
      (∀ k x, InErDenom d F r p k x →
        InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) (k + 1) (d (k + 1) x)) ∧
      ∀ x : C 0, Zr d F r (p + 1) 0 x →
        InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) 0 (d 0 x)) ∧
    (∀ k (x : C k), Zr d F (r + 1) p k x →
      InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) k (d k x) →
        ∃ y, Zr d F r (p + 1) k y ∧ Zr d F (r + 2) p k (x - y)) ∧
    ((∀ k (x : C (k + 1)), Zr d F (r + 2) p (k + 1) x →
        (InErDenom d F (r + 1) p k x ↔
          ∃ w, Zr d F (r + 1) (p - ((r + 1 : ℕ) : ℤ)) k w ∧
            InErDenom d F r p k (x - d k w))) ∧
      ∀ x : C 0, Zr d F (r + 2) p 0 x →
        (Zr d F (r + 1) (p + 1) 0 x ↔ Zr d F r (p + 1) 0 x)) :=
  ⟨⟨fun _ _ hx => inErDenom_zr hdd hanti hx, fun _ hx => zr_succ_zr hanti hx⟩,
   ⟨fun _ _ hx => zr_d hdd hx, fun _ _ hx => inErDenom_d hdd hx, fun _ hx => zr_succ_d hx⟩,
   fun _ _ hx h => ker_page hanti hx h,
   ⟨fun _ _ hx => im_page hdd hanti hx, fun _ hx => im_page_deg0 hanti hx⟩⟩

end FirstPage

/-! ## The proposition, all three parts -/

universe u v w

open LengthFiltration FirstPage FirstPage.PermLength in
/-- **`prop:gb-spectral-sequence`.** `gb_spectral_sequence_length` (the filtration statements, the
weight window and page bound, and the first page), together with
* the spectral sequence of any filtered cochain complex, every page and `E_{r+2} = H(E_{r+1})`
  (`filtered_complex_spectral_sequence`);
* `d ∘ d = 0` for the Hochschild complex of `H_{n+1}(R, q)`;
* convergence: for `r ≥ (k + 2) N`, `N = n(n+1)/2`, the page `E_{r+1}^{p,k}` is
  `F^p HH^k / F^{p+1} HH^k` (`perm_hecke_convergence`);
* `HH^0` is the centre (`coordDiff_zero_iff_central`).
The vanishing of `HH^k`, `k ≥ 1`, for a split semisimple `H_n` is cited in the block. -/
theorem gb_spectral_sequence_converges (A : Type v) [Ring A] (R : Type w) [CommRing R] :
    (((∀ (L : ℕ → AddSubgroup A) (G : Set A),
        (∀ b (x y : A), x ∈ L 0 → y ∈ L b → x * y ∈ L b) →
        (∀ a, L (a + 1) ≤ AddSubgroup.closure {z | ∃ g ∈ G, ∃ x ∈ L a, z = g * x}) →
        (∀ b (g y : A), g ∈ G → y ∈ L b → g * y ∈ L (b + 1)) →
        IsMulFiltered L) ∧
    (∀ (L : ℤ → AddSubgroup A), IsMulFiltered L →
        ∀ (k : ℕ) (p : ℤ) (f : (Fin k → A) → A),
          InFiltration L p f → InFiltration L p (hochschildDiff f)) ∧
    (∀ (N k : ℕ) (inLen : Fin k → ℕ) (outLen : ℕ),
        (∀ i, inLen i ≤ N) → outLen ≤ N →
        -(N : ℤ) ≤ (∑ i, (inLen i : ℤ)) - (outLen : ℤ) ∧
          (∑ i, (inLen i : ℤ)) - (outLen : ℤ) ≤ (k : ℤ) * (N : ℤ)) ∧
    (∀ (S : FilteredSpectralPageSystem.{u}) (N : ℕ),
        S.HasBoundedFiltrationWindow (fun _ => -(N : ℤ)) (fun k => max 0 k * (N : ℤ)) →
        ∀ (c : SSBidegreeIndex), 0 ≤ c.totDeg → (c.totDeg + 2) * (N : ℤ) < (c.r : ℤ) →
          ∀ x : S.cell c, S.diff c x = 0)) ∧
    (∀ (n : ℕ) (h : R) (p : ℤ),
      let ℓ := (permLengthData n).zlen
      let c := permHeckeC n h
      let nc : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R :=
        nilCoxeterTable (permLengthData n)
      (∀ k x, E1Denom ℓ c p k x → Z1 ℓ c p (k + 1) x) ∧
      (∀ k x, Z1 ℓ c p k x → IsHomog ℓ p (proj ℓ p x) ∧ coordDiff nc (proj ℓ p x) = 0) ∧
      (∀ k (g : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
        IsHomog ℓ p g → coordDiff nc g = 0 → ∃ x, Z1 ℓ c p k x ∧ proj ℓ p x = g) ∧
      (∀ k x, Z1 ℓ c p (k + 1) x →
        ((∃ g, proj ℓ p x = coordDiff nc g) ↔ E1Denom ℓ c p k x)) ∧
      (∀ x, Z1 ℓ c p 0 x →
        (proj ℓ p x = 0 ↔
          Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 0 (p + 1) 0 x)))) ∧
    (∀ (C : ℕ → Type w) [∀ k, AddCommGroup (C k)] (d : ∀ k, C k →+ C (k + 1))
      (F : ℤ → ∀ k, AddSubgroup (C k)) (_ : ∀ k x, d (k + 1) (d k x) = 0)
      (_ : ∀ p k, F (p + 1) k ≤ F p k) (r : ℕ) (p : ℤ),
      ((∀ k x, InErDenom d F r p k x → Zr d F (r + 1) p (k + 1) x) ∧
        ∀ x : C 0, Zr d F r (p + 1) 0 x → Zr d F (r + 1) p 0 x) ∧
      ((∀ k (x : C k), Zr d F (r + 1) p k x →
          Zr d F (r + 1) (p + ((r + 1 : ℕ) : ℤ)) (k + 1) (d k x)) ∧
        (∀ k x, InErDenom d F r p k x →
          InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) (k + 1) (d (k + 1) x)) ∧
        ∀ x : C 0, Zr d F r (p + 1) 0 x →
          InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) 0 (d 0 x)) ∧
      (∀ k (x : C k), Zr d F (r + 1) p k x →
        InErDenom d F r (p + ((r + 1 : ℕ) : ℤ)) k (d k x) →
          ∃ y, Zr d F r (p + 1) k y ∧ Zr d F (r + 2) p k (x - y)) ∧
      ((∀ k (x : C (k + 1)), Zr d F (r + 2) p (k + 1) x →
          (InErDenom d F (r + 1) p k x ↔
            ∃ w, Zr d F (r + 1) (p - ((r + 1 : ℕ) : ℤ)) k w ∧
              InErDenom d F r p k (x - d k w))) ∧
        ∀ x : C 0, Zr d F (r + 2) p 0 x →
          (Zr d F (r + 1) (p + 1) 0 x ↔ Zr d F r (p + 1) 0 x))) ∧
    (∀ (n : ℕ) (h : R) (k : ℕ)
      (f : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
      coordDiff (permHeckeC n h) (coordDiff (permHeckeC n h) f) = 0) ∧
    (∀ (n : ℕ) (h : R) (p : ℤ), -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p → ∀ k r : ℕ,
      (k + 2) * (n * (n + 1) / 2) ≤ r →
      let ℓ := (permLengthData n).zlen
      let c := permHeckeC n h
      (∀ x, ZrH ℓ c (r + 1) p k x ↔ InF ℓ p x ∧ coordDiff c x = 0) ∧
      (∀ j, k = j + 1 → ∀ x : (Fin (j + 1) → _) → _ → R, InF ℓ p x →
        (ErDenom ℓ c r p j x ↔
          ∃ z : (Fin (j + 1) → _) → _ → R, InF ℓ (p + 1) z ∧ coordDiff c z = 0 ∧
            ∃ w : (Fin j → _) → _ → R, x = coordDiff c w + z)) ∧
      (∀ x : (Fin k → _) → _ → R,
        ZrH ℓ c r (p + 1) k x ↔ InF ℓ (p + 1) x ∧ coordDiff c x = 0)) ∧
    (∀ (n : ℕ) (h : R)
      (f : (Fin 0 → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
      coordDiff (permHeckeC n h) f = 0 ↔
        ∀ u v, ∑ z, permHeckeC n h u z v * f Fin.elim0 z
          = ∑ z, f Fin.elim0 z * permHeckeC n h z u v) :=
  ⟨gb_spectral_sequence_length A R,
   fun _ _ d F hdd hanti r p => filtered_complex_spectral_sequence d F hdd hanti r p,
   fun n h _ f => (perm_hecke_coordDiff_coordDiff n h f).1,
   fun n h p hp k r hr => perm_hecke_convergence n h p hp k r hr,
   fun n h f => coordDiff_zero_iff_central (permHeckeC n h) f⟩

end QOU.BraidKnot
