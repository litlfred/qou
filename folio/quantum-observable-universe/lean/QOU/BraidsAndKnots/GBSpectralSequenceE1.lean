import QOU.BraidsAndKnots.GBSpectralSequencePerm

/-!
# `QOU.BraidKnot.FirstPage` — `E₁ = H(E₀)` for a filtered cochain complex, and the first page of the length spectral sequence of `H_{n+1}(R, q)`

LaTeX label: `rem:gb-spectral-sequence-first-page` (interpreting `prop:gb-spectral-sequence`;
bean `qou-6ks0`). The companion files prove that the zeroth page `(gr^p C^•, d₀)` of the
length filtration of the Hochschild complex of `H_{n+1}(R, q)` is the weight-`p` Hochschild
complex of the nil-Coxeter algebra `NC_{n+1}` (`proj_coordDiff`, `perm_hecke_first_page_all`).
This file proves the remaining step, `E₁ = H(E₀)` ([weibel1994] §5.4), and combines the two.

**Weibel's pages.** For a cochain complex `(C^•, d)` with a decreasing filtration `F^p`
(`d(F^p) ⊆ F^p`), [weibel1994] §5.4 defines
`Z_r^p = {x ∈ F^p : dx ∈ F^{p+r}}`, `B_r^p = d(F^{p−r}) ∩ F^p` and
`E_r^p = Z_r^p / (B_{r−1}^p + Z_{r−1}^{p+1})`; so
`E₁^{p,k} = Z₁^{p,k} / (B₀^{p,k} + Z₀^{p+1,k})`. Here `Zr`, `Br` and `InE1Denom` are these
definitions verbatim, as predicates on cochains (`Br` in degree `k+1`, the image of
`d : C^k → C^{k+1}`; in degree `0` there is no coboundary and `B₀ = 0`).

**The graded piece.** `(gr^p C^•, d₀)` is described by what characterises it up to
isomorphism (`GrModel`): a complex `(G^•, d₀)` with subgroups `hom k ⊆ G^k` and additive maps
`π : C^k → G^k` sending `F^p` onto `hom`, with kernel `F^{p+1}` on `F^p`, and
`π ∘ d = d₀ ∘ π` on `F^p`. For the Hochschild complex of a length-filtered algebra, `G` is the
cochains of the graded algebra `B`, `hom` the weight-`p` ones, `π = proj ℓ p` and `d₀ = d_B`
(`hochschildGrModel`).

**Results.**

* `zr_zero_iff` (`Z₀^p = F^p`), `br_zero_iff` (`B₀^p = d(F^p)`), and
  `inE1Denom_zr` — `B₀^p + Z₀^{p+1} ⊆ Z₁^p` when `d ∘ d = 0`, so the quotient is defined.
* `GrModel.zr_one_cocycle`, `GrModel.zr_one_onto` — `π` maps `Z₁^p` **onto** the
  `d₀`-cocycles of `gr^p`.
* `GrModel.coboundary_iff` — for `x ∈ Z₁^{p,k+1}`, `π x` is a `d₀`-coboundary **iff**
  `x ∈ B₀^p + Z₀^{p+1}`; `GrModel.zero_iff_deg0` is degree `0`.
* `GrModel.e1_eq_h_e0` — the bundle: `π` induces a bijection
  `E₁^{p,k} → H^k(gr^p C, d₀)`, additive (and `R`-linear when `π` is: `proj_smul`).
* `hochschildGrModel` and `hochschild_e1_eq_hh` — for a length-filtered algebra `A` with
  graded algebra `B`, `E₁^{p,k}(A) ≅ HH^k(B)_p`, the weight-`p` part of the Hochschild
  cohomology of `B`; `proj_coordDiff_graded` shows the weight-`p` coboundaries of `B` are the
  coboundaries of weight-`p` cochains.
* `perm_hecke_e1_eq_hh_nilCoxeter` — **for every `n`, `E₁^{p,k}` of the length spectral
  sequence of `H_{n+1}(R, q)` is the weight-`p` part of `HH^k(NC_{n+1})`.**

The bijection is stated without quotient types, as the three facts that make the induced map
well defined, onto and injective (the quotient-free form keeps the file at pre-transcription
stage `T2`: no `Module`, `Submodule` or quotient). The facts surjectivity and the kernel do not
use `d ∘ d = 0`; only the well-definedness `B₀^p + Z₀^{p+1} ⊆ Z₁^p` does, and here it is stated
with `d ∘ d = 0` as a hypothesis. `GBSpectralSequenceDSquared` proves `d ∘ d = 0` for the
coordinate Hochschild coboundary of every associative table and the associativity of the Hecke
and nil-Coxeter tables, and states the result with no hypothesis
(`PermLength.perm_hecke_e1_eq_hh_nilCoxeter_full`).

Ring-first: no field, no fraction, no matrix type, no `classical`.
-/

namespace QOU.BraidKnot

namespace FirstPage

/-! ## §1. Weibel's `Z_r`, `B_r` and the first page -/

section Weibel

variable {C : ℕ → Type*} [∀ k, AddCommGroup (C k)]
  (d : ∀ k, C k →+ C (k + 1)) (F : ℤ → ∀ k, AddSubgroup (C k))

/-- `Z_r^{p,k} = {x ∈ F^p C^k : dx ∈ F^{p+r}}` ([weibel1994] §5.4). -/
def Zr (r : ℕ) (p : ℤ) (k : ℕ) (x : C k) : Prop :=
  x ∈ F p k ∧ d k x ∈ F (p + r) (k + 1)

/-- `B_r^{p,k+1} = d(F^{p−r} C^k) ∩ F^p C^{k+1}` ([weibel1994] §5.4). -/
def Br (r : ℕ) (p : ℤ) (k : ℕ) (x : C (k + 1)) : Prop :=
  (∃ y, y ∈ F (p - r) k ∧ d k y = x) ∧ x ∈ F p (k + 1)

/-- `x ∈ B₀^{p,k+1} + Z₀^{p+1,k+1}`, the subgroup `E₁^{p,k+1} = Z₁^p / (B₀^p + Z₀^{p+1})`
divides by. -/
def InE1Denom (p : ℤ) (k : ℕ) (x : C (k + 1)) : Prop :=
  ∃ y z, Br d F 0 p k y ∧ Zr d F 0 (p + 1) (k + 1) z ∧ x = y + z

variable {d F}

/-- `Z₀^p = F^p` when `d(F^p) ⊆ F^p`. -/
theorem zr_zero_iff (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1)) (p : ℤ) (k : ℕ)
    (x : C k) : Zr d F 0 p k x ↔ x ∈ F p k := by
  unfold Zr
  rw [Nat.cast_zero, add_zero]
  exact ⟨fun h => h.1, fun h => ⟨h, hd p k x h⟩⟩

/-- `B₀^p = d(F^p)` when `d(F^p) ⊆ F^p`. -/
theorem br_zero_iff (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1)) (p : ℤ) (k : ℕ)
    (x : C (k + 1)) : Br d F 0 p k x ↔ ∃ y, y ∈ F p k ∧ d k y = x := by
  unfold Br
  rw [Nat.cast_zero, sub_zero]
  refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
  obtain ⟨y, hy, rfl⟩ := h
  exact hd p k y hy

/-- **The first page is defined:** `B₀^p + Z₀^{p+1} ⊆ Z₁^p` for a filtered complex
(`d ∘ d = 0`, `d(F^p) ⊆ F^p`, `F` decreasing). -/
theorem inE1Denom_zr (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1))
    (hdd : ∀ k x, d (k + 1) (d k x) = 0) (hanti : ∀ p k, F (p + 1) k ≤ F p k)
    {p : ℤ} {k : ℕ} {x : C (k + 1)} (hx : InE1Denom d F p k x) : Zr d F 1 p (k + 1) x := by
  obtain ⟨y, z, hy, hz, rfl⟩ := hx
  rw [br_zero_iff hd] at hy
  rw [zr_zero_iff hd] at hz
  obtain ⟨w, hw, rfl⟩ := hy
  refine ⟨add_mem (hd p k w hw) (hanti p _ hz), ?_⟩
  rw [map_add, hdd, zero_add, Nat.cast_one]
  exact hd (p + 1) _ z hz

end Weibel

/-! ## §2. The graded piece and `E₁ = H(E₀)` -/

section GrModel

variable {C : ℕ → Type*} [∀ k, AddCommGroup (C k)]
  (d : ∀ k, C k →+ C (k + 1)) (F : ℤ → ∀ k, AddSubgroup (C k))

/-- A model of the zeroth page `(gr^p C^•, d₀)`: a complex `(G^•, d₀)`, subgroups `hom k`
(the copy of `gr^p C^k` inside `G^k`), and additive maps `π : C^k → G^k` sending `F^p` onto
`hom k` with kernel `F^{p+1}` on `F^p`, intertwining `d` and `d₀` on `F^p`. These properties
determine `(gr^p C^•, d₀) ≅ (hom, d₀)` up to isomorphism. -/
structure GrModel (p : ℤ) (G : ℕ → Type*) [∀ k, AddCommGroup (G k)] where
  /-- The copy of `gr^p C^k` inside `G^k`. -/
  hom : ∀ k, AddSubgroup (G k)
  /-- The projection `F^p C^k → gr^p C^k`. -/
  π : ∀ k, C k →+ G k
  /-- The differential of the graded piece. -/
  d₀ : ∀ k, G k →+ G (k + 1)
  π_mem : ∀ k x, x ∈ F p k → π k x ∈ hom k
  π_onto : ∀ k g, g ∈ hom k → ∃ x, x ∈ F p k ∧ π k x = g
  π_eq_zero_iff : ∀ k x, x ∈ F p k → (π k x = 0 ↔ x ∈ F (p + 1) k)
  π_d : ∀ k x, x ∈ F p k → π (k + 1) (d k x) = d₀ k (π k x)

variable {d F} {p : ℤ} {G : ℕ → Type*} [∀ k, AddCommGroup (G k)]

/-- `π` maps `Z₁^p` into the `d₀`-cocycles of `gr^p`. -/
theorem GrModel.zr_one_cocycle (M : GrModel d F p G)
    (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1)) {k : ℕ} {x : C k}
    (hx : Zr d F 1 p k x) : M.π k x ∈ M.hom k ∧ M.d₀ k (M.π k x) = 0 := by
  refine ⟨M.π_mem k x hx.1, ?_⟩
  rw [← M.π_d k x hx.1, M.π_eq_zero_iff _ _ (hd p k x hx.1)]
  have h2 := hx.2
  rwa [Nat.cast_one] at h2

/-- **Onto.** Every `d₀`-cocycle of `gr^p` is `π x` for some `x ∈ Z₁^p`. -/
theorem GrModel.zr_one_onto (M : GrModel d F p G)
    (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1)) {k : ℕ} {g : G k}
    (hg : g ∈ M.hom k) (hg0 : M.d₀ k g = 0) : ∃ x, Zr d F 1 p k x ∧ M.π k x = g := by
  obtain ⟨x, hx, rfl⟩ := M.π_onto k g hg
  refine ⟨x, ⟨hx, ?_⟩, rfl⟩
  rw [Nat.cast_one, ← M.π_eq_zero_iff _ _ (hd p k x hx), M.π_d k x hx]
  exact hg0

/-- **Kernel.** For `x ∈ Z₁^{p,k+1}`, the class of `π x` in `H^{k+1}(gr^p C, d₀)` vanishes
(`π x = d₀ g` for some `g ∈ gr^p C^k`) iff `x ∈ B₀^p + Z₀^{p+1}`. -/
theorem GrModel.coboundary_iff (M : GrModel d F p G)
    (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1)) {k : ℕ} {x : C (k + 1)}
    (hx : Zr d F 1 p (k + 1) x) :
    (∃ g, g ∈ M.hom k ∧ M.π (k + 1) x = M.d₀ k g) ↔ InE1Denom d F p k x := by
  constructor
  · rintro ⟨g, hg, hxg⟩
    obtain ⟨w, hw, rfl⟩ := M.π_onto k g hg
    have hdw : d k w ∈ F p (k + 1) := hd p k w hw
    have hz : x - d k w ∈ F (p + 1) (k + 1) := by
      rw [← M.π_eq_zero_iff _ _ (sub_mem hx.1 hdw), map_sub, hxg, M.π_d k w hw, sub_self]
    refine ⟨d k w, x - d k w, (br_zero_iff hd p k _).2 ⟨w, hw, rfl⟩,
      (zr_zero_iff hd _ _ _).2 hz, ?_⟩
    abel
  · rintro ⟨y, z, hy, hz, rfl⟩
    rw [br_zero_iff hd] at hy
    rw [zr_zero_iff hd] at hz
    obtain ⟨w, hw, rfl⟩ := hy
    have hzF : z ∈ F p (k + 1) := by simpa using sub_mem hx.1 (hd p k w hw)
    have hz0 : M.π (k + 1) z = 0 := (M.π_eq_zero_iff _ _ hzF).2 hz
    refine ⟨M.π k w, M.π_mem k w hw, ?_⟩
    rw [map_add, hz0, add_zero, M.π_d k w hw]

/-- **Kernel in degree `0`** (no coboundaries, `B₀ = 0`): for `x ∈ Z₁^{p,0}`, `π x = 0` iff
`x ∈ Z₀^{p+1}`. -/
theorem GrModel.zero_iff_deg0 (M : GrModel d F p G)
    (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1)) {x : C 0} (hx : Zr d F 1 p 0 x) :
    M.π 0 x = 0 ↔ Zr d F 0 (p + 1) 0 x := by
  rw [zr_zero_iff hd]
  exact M.π_eq_zero_iff 0 x hx.1

/-- **`E₁ = H(E₀)`** ([weibel1994] §5.4), quotient-free. For a filtered cochain complex and a
model `(hom, π, d₀)` of its graded piece `gr^p`, the additive map `π` induces a bijection
`E₁^{p,k} = Z₁^p / (B₀^p + Z₀^{p+1}) → H^k(gr^p C, d₀)`:

1. (defined) `B₀^p + Z₀^{p+1} ⊆ Z₁^p`, given `d ∘ d = 0` and `F` decreasing;
2. (into cocycles) `π(Z₁^p)` consists of `d₀`-cocycles;
3. (onto) every `d₀`-cocycle is `π x` with `x ∈ Z₁^p`;
4. (injective, well defined) for `x ∈ Z₁^{p,k+1}`, `π x` is a `d₀`-coboundary iff
   `x ∈ B₀^p + Z₀^{p+1}`; in degree `0`, `π x = 0` iff `x ∈ Z₀^{p+1}`. -/
theorem GrModel.e1_eq_h_e0 (M : GrModel d F p G)
    (hd : ∀ p k x, x ∈ F p k → d k x ∈ F p (k + 1))
    (hdd : ∀ k x, d (k + 1) (d k x) = 0) (hanti : ∀ p k, F (p + 1) k ≤ F p k) :
    (∀ k (x : C (k + 1)), InE1Denom d F p k x → Zr d F 1 p (k + 1) x) ∧
    (∀ k (x : C k), Zr d F 1 p k x → M.π k x ∈ M.hom k ∧ M.d₀ k (M.π k x) = 0) ∧
    (∀ k (g : G k), g ∈ M.hom k → M.d₀ k g = 0 → ∃ x, Zr d F 1 p k x ∧ M.π k x = g) ∧
    (∀ k (x : C (k + 1)), Zr d F 1 p (k + 1) x →
      ((∃ g, g ∈ M.hom k ∧ M.π (k + 1) x = M.d₀ k g) ↔ InE1Denom d F p k x)) ∧
    (∀ x : C 0, Zr d F 1 p 0 x → (M.π 0 x = 0 ↔ Zr d F 0 (p + 1) 0 x)) :=
  ⟨fun _ _ hx => inE1Denom_zr hd hdd hanti hx,
   fun _ _ hx => M.zr_one_cocycle hd hx,
   fun _ _ hg hg0 => M.zr_one_onto hd hg hg0,
   fun _ _ hx => M.coboundary_iff hd hx,
   fun _ hx => M.zero_iff_deg0 hd hx⟩

end GrModel

/-! ## §3. The Hochschild complex of a length-filtered algebra -/

section Hochschild

variable {R : Type*} [CommRing R] {W : Type*}

/-- The weight-`p` projection is additive. -/
theorem proj_add (ℓ : W → ℤ) (p : ℤ) {k : ℕ} (f g : (Fin k → W) → W → R) :
    proj ℓ p (f + g) = proj ℓ p f + proj ℓ p g := by
  funext x v
  simp only [proj, Pi.add_apply]
  split_ifs <;> simp

/-- The weight-`p` projection is `R`-linear. -/
theorem proj_smul (ℓ : W → ℤ) (p : ℤ) {k : ℕ} (r : R) (f : (Fin k → W) → W → R) :
    proj ℓ p (r • f) = r • proj ℓ p f := by
  funext x v
  simp only [proj, Pi.smul_apply, smul_eq_mul]
  split_ifs <;> simp

/-- The weight-`p` projection as an additive map. -/
def projHom (ℓ : W → ℤ) (p : ℤ) (k : ℕ) : ((Fin k → W) → W → R) →+ ((Fin k → W) → W → R) where
  toFun := proj ℓ p
  map_zero' := by
    funext x v
    unfold proj
    by_cases h : weight ℓ x v = p
    · rw [if_pos h]
    · rw [if_neg h]; rfl
  map_add' := proj_add ℓ p

/-- `F^p C^k` as a subgroup. -/
def inFSub (ℓ : W → ℤ) (p : ℤ) (k : ℕ) : AddSubgroup ((Fin k → W) → W → R) where
  carrier := {f | InF ℓ p f}
  zero_mem' := fun _ _ _ => rfl
  add_mem' := fun {f g} hf hg x v h => by
    show f x v + g x v = 0
    rw [hf x v h, hg x v h, add_zero]
  neg_mem' := fun {f} hf x v h => by
    show -f x v = 0
    rw [hf x v h, neg_zero]

/-- The weight-`p` cochains as a subgroup. -/
def homogSub (ℓ : W → ℤ) (p : ℤ) (k : ℕ) : AddSubgroup ((Fin k → W) → W → R) where
  carrier := {f | IsHomog ℓ p f}
  zero_mem' := fun _ _ _ => rfl
  add_mem' := fun {f g} hf hg x v h => by
    show f x v + g x v = 0
    rw [hf x v h, hg x v h, add_zero]
  neg_mem' := fun {f} hf x v h => by
    show -f x v = 0
    rw [hf x v h, neg_zero]

theorem inFSub_anti (ℓ : W → ℤ) (p : ℤ) (k : ℕ) :
    inFSub (R := R) ℓ (p + 1) k ≤ inFSub ℓ p k :=
  fun _ hf x v h => hf x v (by omega)

section Coord

variable [Fintype W]

/-- The Hochschild coboundary is additive. -/
theorem coordDiff_add (c : W → W → W → R) {k : ℕ} (f g : (Fin k → W) → W → R) :
    coordDiff c (f + g) = coordDiff c f + coordDiff c g := by
  funext x v
  simp only [coordDiff, Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib]
  ring

/-- The Hochschild coboundary is `R`-linear. -/
theorem coordDiff_smul (c : W → W → W → R) {k : ℕ} (r : R) (f : (Fin k → W) → W → R) :
    coordDiff c (r • f) = r • coordDiff c f := by
  funext x v
  simp only [coordDiff, Pi.smul_apply, smul_eq_mul, mul_add, Finset.mul_sum]
  congr 1
  · congr 1
    · exact Finset.sum_congr rfl (fun _ _ => by ring)
    · exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))
  · exact Finset.sum_congr rfl (fun _ _ => by ring)

/-- The Hochschild coboundary as an additive map `C^k → C^{k+1}`. -/
def coordDiffHom (c : W → W → W → R) (k : ℕ) :
    ((Fin k → W) → W → R) →+ ((Fin (k + 1) → W) → W → R) where
  toFun := coordDiff c
  map_zero' := by
    funext x v
    simp [coordDiff]
  map_add' := coordDiff_add c

/-- **For a graded algebra the coboundary commutes with the weight projection** (on every
cochain, not only on `F^p`): `proj p (d_B f) = d_B (proj p f)`. So the weight-`p` part of the
coboundaries of `B` is the set of coboundaries of weight-`p` cochains, and
`HH^k(B)_p = ker(d_B on weight p) / d_B(weight p)`. -/
theorem proj_coordDiff_graded (ℓ : W → ℤ) (c : W → W → W → R) (p : ℤ) {k : ℕ}
    (f : (Fin k → W) → W → R) :
    proj ℓ p (coordDiff (topPart ℓ c) f) = coordDiff (topPart ℓ c) (proj ℓ p f) := by
  funext x v
  unfold proj
  by_cases hxv : weight ℓ x v = p
  · rw [if_pos hxv]
    refine coordDiff_congr ℓ x v (fun a b u y z hw => ?_)
    unfold topPart
    by_cases hab : ℓ u = ℓ a + ℓ b
    · rw [if_pos hab, if_pos (by omega)]
    · rw [if_neg hab, zero_mul, zero_mul]
  · rw [if_neg hxv]
    exact (coordDiff_isHomog ℓ c (proj_isHomog ℓ p f) x v hxv).symm

/-- The zeroth page of the length filtration of the Hochschild complex of a length-filtered
algebra (structure constants `c`): `gr^p C^k` is the weight-`p` cochains, `π = proj ℓ p`,
`d₀ = d_B` with `B = gr_L A` (`topPart ℓ c`). -/
def hochschildGrModel {ℓ : W → ℤ} {c : W → W → W → R} (hc : IsLengthFiltered ℓ c) (p : ℤ) :
    GrModel (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) p
      (fun k => (Fin k → W) → W → R) where
  hom := fun k => homogSub ℓ p k
  π := fun k => projHom ℓ p k
  d₀ := fun k => coordDiffHom (topPart ℓ c) k
  π_mem := fun _ x _ => proj_isHomog ℓ p x
  π_onto := fun _ g hg => ⟨g, homog_inF hg, proj_homog hg⟩
  π_eq_zero_iff := fun _ _ hx => (inF_succ_iff_proj_eq_zero hx).symm
  π_d := fun _ _ hx => proj_coordDiff hc hx

theorem inFSub_coordDiff {ℓ : W → ℤ} {c : W → W → W → R} (hc : IsLengthFiltered ℓ c) :
    ∀ p k (x : (Fin k → W) → W → R), x ∈ inFSub ℓ p k →
      coordDiffHom c k x ∈ inFSub ℓ p (k + 1) :=
  fun _ _ _ hx => coordDiff_inF hc hx

/-- The first page of the length filtration of the Hochschild complex, in coordinates. -/
abbrev Z1 (ℓ : W → ℤ) (c : W → W → W → R) (p : ℤ) (k : ℕ) (x : (Fin k → W) → W → R) : Prop :=
  Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 1 p k x

/-- `x ∈ B₀^{p,k+1} + Z₀^{p+1,k+1}` for the Hochschild complex. -/
abbrev E1Denom (ℓ : W → ℤ) (c : W → W → W → R) (p : ℤ) (k : ℕ)
    (x : (Fin (k + 1) → W) → W → R) : Prop :=
  InE1Denom (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) p k x

/-- **`E₁^{p,k}(A) ≅ HH^k(B)_p`** for a length-filtered algebra `A` with graded algebra
`B = gr_L A`: the weight-`p` projection maps `Z₁^p` onto the weight-`p` Hochschild cocycles of
`B`, and `x ∈ Z₁^{p,k+1}` maps to a coboundary of `B` iff `x ∈ B₀^p + Z₀^{p+1}` (in degree `0`:
to zero iff `x ∈ Z₀^{p+1}`). The map is `R`-linear (`proj_add`, `proj_smul`). -/
theorem hochschild_e1_eq_hh {ℓ : W → ℤ} {c : W → W → W → R} (hc : IsLengthFiltered ℓ c)
    (p : ℤ) :
    (∀ k (x : (Fin k → W) → W → R), Z1 ℓ c p k x →
      IsHomog ℓ p (proj ℓ p x) ∧ coordDiff (topPart ℓ c) (proj ℓ p x) = 0) ∧
    (∀ k (g : (Fin k → W) → W → R), IsHomog ℓ p g → coordDiff (topPart ℓ c) g = 0 →
      ∃ x, Z1 ℓ c p k x ∧ proj ℓ p x = g) ∧
    (∀ k (x : (Fin (k + 1) → W) → W → R), Z1 ℓ c p (k + 1) x →
      ((∃ g, proj ℓ p x = coordDiff (topPart ℓ c) g) ↔ E1Denom ℓ c p k x)) ∧
    (∀ x : (Fin 0 → W) → W → R, Z1 ℓ c p 0 x →
      (proj ℓ p x = 0 ↔ Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 0 (p + 1) 0 x)) := by
  have hd := inFSub_coordDiff (R := R) hc
  let M := hochschildGrModel hc p
  refine ⟨fun k x hx => M.zr_one_cocycle hd hx, fun k g hg hg0 => M.zr_one_onto hd hg hg0,
    fun k x hx => ?_, fun x hx => M.zero_iff_deg0 hd hx⟩
  refine Iff.trans ?_ (M.coboundary_iff hd hx)
  constructor
  · rintro ⟨g, hg⟩
    refine ⟨proj ℓ p g, proj_isHomog ℓ p g, ?_⟩
    show proj ℓ p x = coordDiff (topPart ℓ c) (proj ℓ p g)
    rw [← proj_coordDiff_graded, ← hg, proj_homog (proj_isHomog ℓ p x)]
  · rintro ⟨g, _, hg⟩
    exact ⟨g, hg⟩

end Coord

end Hochschild

/-! ## §4. The length spectral sequence of `H_{n+1}(R, q)` -/

namespace PermLength

/-- **`E₁` of the length spectral sequence of `H_{n+1}(R, q)` is the weight-`p` Hochschild
cohomology of the nil-Coxeter algebra, for every `n`.** For the Hecke structure constants
`permHeckeC n h` of `H_{n+1}(R, q)` (`h = q − q⁻¹`) in the basis `{T_w : w ∈ S_{n+1}}`, with the
length (inversion count) filtration, Weibel's first page
`E₁^{p,k} = Z₁^{p,k} / (B₀^{p,k} + Z₀^{p+1,k})` is identified, through the weight-`p`
projection, with `HH^k(NC_{n+1})_p = ker(d_{NC}) / im(d_{NC})` on weight-`p` cochains:

1. `π = proj p` maps `Z₁^{p,k}` into the weight-`p` `d_{NC}`-cocycles;
2. onto: every weight-`p` `d_{NC}`-cocycle is `proj p x` with `x ∈ Z₁^{p,k}`;
3. for `x ∈ Z₁^{p,k+1}`, `proj p x` is a nil-Coxeter coboundary iff `x ∈ B₀^p + Z₀^{p+1}`;
4. in degree `0`, `proj p x = 0` iff `x ∈ Z₀^{p+1}`. -/
theorem perm_hecke_e1_eq_hh_nilCoxeter {R : Type*} [CommRing R] (n : ℕ) (h : R) (p : ℤ) :
    let ℓ := (permLengthData n).zlen
    let c := permHeckeC n h
    let nc : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R :=
      nilCoxeterTable (permLengthData n)
    (∀ k x, Z1 ℓ c p k x → IsHomog ℓ p (proj ℓ p x) ∧ coordDiff nc (proj ℓ p x) = 0) ∧
    (∀ k (g : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
      IsHomog ℓ p g → coordDiff nc g = 0 → ∃ x, Z1 ℓ c p k x ∧ proj ℓ p x = g) ∧
    (∀ k x, Z1 ℓ c p (k + 1) x →
      ((∃ g, proj ℓ p x = coordDiff nc g) ↔ E1Denom ℓ c p k x)) ∧
    (∀ x, Z1 ℓ c p 0 x →
      (proj ℓ p x = 0 ↔
        Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 0 (p + 1) 0 x)) := by
  intro ℓ c nc
  obtain ⟨hc, htop, _⟩ := perm_hecke_first_page_all n h
  have H := hochschild_e1_eq_hh hc p
  rw [htop] at H
  exact H

end PermLength

end FirstPage

end QOU.BraidKnot
