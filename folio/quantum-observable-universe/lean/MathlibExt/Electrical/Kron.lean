import MathlibExt.Electrical.Kirchhoff

/-!
# The Dirichlet problem, Kron reduction and Rayleigh monotonicity

Let `N` be a connected finite network on `V` and `S ⊆ V` a nonempty set of *kept* (boundary)
vertices. Everything below is exact over an ordered field `K`.

## Results

* `dirichlet_unique`, `dirichlet_exists`: every boundary datum `f` on `S` has exactly one
  extension `hext f` that is harmonic off `S`.
* `hext_nonneg`: the minimum principle. Nonnegative boundary data give a nonnegative extension.
* `kron`: the **Kron reduction** of `N` onto `S`, a network on `S` whose conductance between
  `a ≠ b` is `−(Δ hext 1_b)(a)` (the Schur complement `L_SS − L_SU L_UU⁻¹ L_US` of the Laplacian,
  written without inverting a matrix). `kron_symm` and `kron_nonneg` show it is a network.
* `kron_lap`: the Laplacian of the reduced network is the Dirichlet-to-Neumann (response) map:
  `Δ_S g = (Δ hext g)|_S`.
* `kron_liouville`, `kron_effRes`: the reduced network is again Liouville, and it has the same
  effective resistance between kept vertices as `N`. This is the compatibility that makes a tower
  of Kron reductions an inverse system.
* `kron_ge`: Kron reduction only adds conductance: `c_S(a,b) ≥ c(a,b)`.
* `rayleigh`: Rayleigh's monotonicity law. Raising conductances lowers effective resistances.
* `effRes_le_restrict`: the free-exhaustion step. The effective resistance in `N` between kept
  vertices is at most the one in the subnetwork induced on `S`.

## References

* A. Kennelly, *The equivalence of triangles and three-pointed stars in conducting networks*,
  Electrical World and Engineer 34 (1899) 413–414 (the star–triangle case of Kron reduction).
* G. Kron, *Tensor Analysis of Networks*, Wiley, New York, 1939.
* E. B. Curtis, D. Ingerman, J. A. Morrow, *Circular planar graphs and resistor networks*,
  Linear Algebra Appl. 283 (1998) 115–150 (the response matrix and its invariance under
  Y–Δ elimination).
* F. Dörfler, F. Bullo, *Kron reduction of graphs with applications to electrical networks*,
  IEEE Trans. Circuits Syst. I 60 (2013) 150–163 (Kron reduction preserves effective
  resistance between kept vertices).
* Lord Rayleigh, *The Theory of Sound*, Vol. I, Macmillan, 1877; Lyons–Peres, *Probability on
  Trees and Networks*, CUP 2016, §2.4 (Rayleigh's monotonicity principle).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K) (S : Finset V)

/-- `φ` is harmonic at every vertex outside `S`. -/
def HarmonicOff (φ : V → K) : Prop := ∀ x, x ∉ S → N.lap φ x = 0

/-- The indicator `1_b`. -/
def delta (b : V) (x : V) : K := if x = b then 1 else 0

theorem lap_sum {ι : Type*} (s : Finset ι) (F : ι → V → K) :
    N.lap (∑ i ∈ s, F i) = ∑ i ∈ s, N.lap (F i) :=
  map_sum N.lapL F s

/-- **Uniqueness for the Dirichlet problem.** -/
theorem dirichlet_unique (hL : N.Liouville) {S : Finset V} (hS : S.Nonempty) {ψ : V → K}
    (h0 : ∀ x ∈ S, ψ x = 0) (hh : N.HarmonicOff S ψ) : ψ = 0 := by
  have he : ∑ x, ψ x * N.lap ψ x = 0 := by
    refine sum_eq_zero fun x _ => ?_
    by_cases hx : x ∈ S
    · rw [h0 x hx, zero_mul]
    · rw [hh x hx, mul_zero]
  have hc := hL ψ (N.lap_eq_zero_of_energy_zero ψ he)
  obtain ⟨s, hs⟩ := hS
  funext x; rw [hc x s, h0 s hs]; rfl

/-- The Dirichlet operator `φ ↦ (φ on S, Δφ off S)`. -/
def dirL : (V → K) →ₗ[K] (V → K) where
  toFun φ x := if x ∈ S then φ x else N.lap φ x
  map_add' φ ψ := by funext x; by_cases hx : x ∈ S <;> simp [hx, N.lap_add]
  map_smul' a φ := by funext x; by_cases hx : x ∈ S <;> simp [hx, N.lap_smul]

/-- **Existence for the Dirichlet problem.** -/
theorem dirichlet_exists (hL : N.Liouville) {S : Finset V} (hS : S.Nonempty) (f : V → K) :
    ∃ φ : V → K, (∀ x ∈ S, φ x = f x) ∧ N.HarmonicOff S φ := by
  have hinj : Function.Injective (N.dirL S) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro ψ hψ
    refine N.dirichlet_unique hL hS (fun x hx => ?_) (fun x hx => ?_)
    · have := congrFun hψ x; simp [dirL, hx] at this; exact this
    · have := congrFun hψ x; simp [dirL, hx] at this; exact this
  obtain ⟨φ, hφ⟩ := LinearMap.injective_iff_surjective.1 hinj (fun x => if x ∈ S then f x else 0)
  refine ⟨φ, fun x hx => ?_, fun x hx => ?_⟩
  · have := congrFun hφ x; simp [dirL, hx] at this; exact this
  · have := congrFun hφ x; simp [dirL, hx] at this; exact this

variable {S}

open Classical in
/-- The harmonic extension of boundary data `f` on `S`. -/
noncomputable def hext (hL : N.Liouville) (hS : S.Nonempty) (f : V → K) : V → K :=
  (N.dirichlet_exists hL hS f).choose

variable (hL : N.Liouville) (hS : S.Nonempty)

theorem hext_eq (f : V → K) : ∀ x ∈ S, N.hext hL hS f x = f x :=
  (N.dirichlet_exists hL hS f).choose_spec.1

theorem hext_harm (f : V → K) : N.HarmonicOff S (N.hext hL hS f) :=
  (N.dirichlet_exists hL hS f).choose_spec.2

/-- Any function harmonic off `S` with boundary values `f` is the harmonic extension of `f`. -/
theorem hext_unique {f φ : V → K} (h1 : ∀ x ∈ S, φ x = f x) (h2 : N.HarmonicOff S φ) :
    N.hext hL hS f = φ := by
  have := N.dirichlet_unique hL hS (ψ := N.hext hL hS f - φ)
    (fun x hx => by simp [N.hext_eq hL hS f x hx, h1 x hx])
    (fun x hx => by rw [N.lap_sub]; simp [N.hext_harm hL hS f x hx, h2 x hx])
  exact sub_eq_zero.1 this

/-- **The minimum principle.** -/
theorem hext_nonneg (hN : N.Connected) {f : V → K} (hf : ∀ x ∈ S, 0 ≤ f x) (x : V) :
    0 ≤ N.hext hL hS f x := by
  obtain ⟨s, hs⟩ := hS
  set φ := N.hext hL ⟨s, hs⟩ f
  obtain ⟨x0, -, hmin⟩ := exists_min_image univ φ ⟨s, mem_univ s⟩
  by_contra hneg
  have hm : φ x0 < 0 := lt_of_le_of_lt (hmin x (mem_univ x)) (not_le.1 hneg)
  have key : ∀ y, Relation.ReflTransGen N.Adj x0 y → φ y = φ x0 := by
    intro y hy
    induction hy with
    | refl => rfl
    | @tail b c _ hbc ih =>
      have hbS : b ∉ S := fun hb => by
        have := hf b hb; rw [← N.hext_eq hL ⟨s, hs⟩ f b hb] at this; linarith
      have hlap := N.hext_harm hL ⟨s, hs⟩ f b hbS
      simp only [lap] at hlap
      have hterm : ∀ y ∈ (univ : Finset V), N.c b y * (φ b - φ y) ≤ 0 := fun y _ =>
        mul_nonpos_of_nonneg_of_nonpos (N.nonneg b y)
          (by rw [ih]; linarith [hmin y (mem_univ y)])
      have := (sum_eq_zero_iff_of_nonpos hterm).1 hlap c (mem_univ c)
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h (ne_of_gt hbc)
      · linarith
  have := key s (hN x0 s)
  have h2 := hf s hs
  rw [← N.hext_eq hL ⟨s, hs⟩ f s hs] at h2
  linarith

theorem hext_le_one (hN : N.Connected) {f : V → K} (hf : ∀ x ∈ S, f x ≤ 1) (x : V) :
    N.hext hL hS f x ≤ 1 := by
  have h := N.hext_nonneg hL hS hN (f := fun y => 1 - f y) (fun y hy => by linarith [hf y hy]) x
  have hu : N.hext hL hS (fun y => 1 - f y) = fun y => 1 - N.hext hL hS f y := by
    apply N.hext_unique hL hS
    · intro y hy; simp [N.hext_eq hL hS f y hy]
    · intro y hy
      have : (fun y => 1 - N.hext hL hS f y) = (fun _ => (1 : K)) - N.hext hL hS f := rfl
      rw [this, N.lap_sub, N.lap_const]; simp [N.hext_harm hL hS f y hy]
  rw [hu] at h; linarith

theorem hext_const (a : K) : N.hext hL hS (fun _ => a) = fun _ => a :=
  N.hext_unique hL hS (fun _ _ => rfl) (fun x _ => by rw [N.lap_const]; rfl)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem sum_subtype_ite (g : S → K) {x : V} (hx : x ∈ S) :
    ∑ b : S, (if x = (b : V) then g b else 0) = g ⟨x, hx⟩ := by
  rw [sum_eq_single ⟨x, hx⟩]
  · simp
  · intro b _ hb; rw [if_neg]; intro h; exact hb (Subtype.ext h.symm)
  · simp

/-- The harmonic extension of the indicator of a kept vertex. -/
noncomputable def ebasis (b : S) : V → K := N.hext hL hS (delta (b : V))

theorem sum_ebasis : ∑ b : S, N.ebasis hL hS b = fun _ => 1 := by
  rw [← N.hext_const hL hS 1]
  symm
  apply N.hext_unique hL hS
  · intro x hx
    simp only [Finset.sum_apply, ebasis]
    rw [sum_congr rfl fun b _ => N.hext_eq hL hS _ x hx]
    simp only [delta]
    exact sum_subtype_ite (S := S) (fun _ => (1 : K)) hx
  · intro x hx
    rw [N.lap_sum]; simp only [Finset.sum_apply]
    exact sum_eq_zero fun b _ => N.hext_harm hL hS _ x hx

theorem hext_eq_sum (g : S → K) :
    N.hext hL hS (fun x => if h : x ∈ S then g ⟨x, h⟩ else 0)
      = ∑ b : S, g b • N.ebasis hL hS b := by
  apply N.hext_unique hL hS
  · intro x hx
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ebasis]
    rw [sum_congr rfl fun b _ => by rw [N.hext_eq hL hS _ x hx]]
    simp only [delta, mul_ite, mul_one, mul_zero, dif_pos hx]
    exact sum_subtype_ite (S := S) g hx
  · intro x hx
    rw [N.lap_sum]; simp only [Finset.sum_apply]
    refine sum_eq_zero fun b _ => ?_
    rw [N.lap_smul]; simp [ebasis, N.hext_harm hL hS _ x hx]

/-- The conductances of the Kron reduction. -/
noncomputable def kronC (a b : S) : K :=
  if a = b then 0 else - N.lap (N.ebasis hL hS b) a

/-- The pairing `⟨hext 1_a, Δ hext 1_b⟩` is the `a`-entry of the response to `1_b`. -/
theorem pairing_ebasis (a b : S) :
    ∑ x, N.ebasis hL hS a x * N.lap (N.ebasis hL hS b) x = N.lap (N.ebasis hL hS b) a := by
  rw [sum_eq_single (a : V)]
  · rw [ebasis, N.hext_eq hL hS _ _ a.2]; simp [delta]
  · intro x _ hxa
    by_cases hx : x ∈ S
    · rw [ebasis, N.hext_eq hL hS _ x hx]; simp [delta, hxa]
    · rw [show N.lap (N.ebasis hL hS b) x = 0 from N.hext_harm hL hS _ x hx, mul_zero]
  · simp

theorem kronC_symm (a b : S) : N.kronC hL hS a b = N.kronC hL hS b a := by
  unfold kronC
  by_cases h : a = b
  · subst h; rfl
  · rw [if_neg h, if_neg (Ne.symm h), ← N.pairing_ebasis, ← N.pairing_ebasis, N.green_symm]

theorem kronC_nonneg (hN : N.Connected) (a b : S) : 0 ≤ N.kronC hL hS a b := by
  unfold kronC
  split_ifs with h
  · exact le_rfl
  · have ha : N.ebasis hL hS b a = 0 := by
      rw [ebasis, N.hext_eq hL hS _ _ a.2]; simp [delta, Subtype.coe_injective.ne h]
    simp only [lap, ha, zero_sub, neg_nonneg]
    refine sum_nonpos fun y _ => mul_nonpos_of_nonneg_of_nonpos (N.nonneg _ _) ?_
    have := N.hext_nonneg hL hS hN (f := delta (b : V))
      (fun x _ => by unfold delta; split_ifs <;> norm_num) y
    rw [ebasis]; linarith

/-- **Kron reduction** of a connected network onto a nonempty set of kept vertices. -/
noncomputable def kron (hN : N.Connected) : Network S K where
  c := N.kronC hL hS
  symm := N.kronC_symm hL hS
  nonneg := N.kronC_nonneg hL hS hN

variable (hN : N.Connected)

/-- **The reduced Laplacian is the response map.** -/
theorem kron_lap (g : S → K) (a : S) :
    (N.kron hL hS hN).lap g a = N.lap (N.hext hL hS (fun x => if h : x ∈ S then g ⟨x, h⟩ else 0)) a := by
  rw [N.hext_eq_sum, N.lap_sum]
  simp only [Finset.sum_apply, N.lap_smul, Pi.smul_apply, smul_eq_mul]
  have h1 : ∑ b : S, N.lap (N.ebasis hL hS b) a = 0 := by
    rw [← Finset.sum_apply, ← N.lap_sum, N.sum_ebasis, N.lap_const]; rfl
  have : ∀ b : S, (if a = b then 0 else -N.lap (N.ebasis hL hS b) a) * (g a - g b)
      = -N.lap (N.ebasis hL hS b) a * g a + g b * N.lap (N.ebasis hL hS b) a := by
    intro b; split_ifs with h
    · subst h; ring
    · ring
  show ∑ b, N.kronC hL hS a b * (g a - g b) = _
  simp only [kronC]
  rw [sum_congr rfl fun b _ => this b, sum_add_distrib, ← sum_mul, sum_neg_distrib, h1]
  simp

/-- Lift a function on `S` to `V` by zero. -/
def liftS (g : S → K) (x : V) : K := if h : x ∈ S then g ⟨x, h⟩ else 0

theorem kron_liouville : (N.kron hL hS hN).Liouville := by
  intro g hg a b
  have hφ : N.lap (N.hext hL hS (liftS g)) = 0 := by
    funext x
    by_cases hx : x ∈ S
    · have := congrFun hg ⟨x, hx⟩
      rw [N.kron_lap] at this; exact this
    · exact N.hext_harm hL hS _ x hx
  have hc := hL _ hφ a b
  rw [N.hext_eq hL hS _ _ a.2, N.hext_eq hL hS _ _ b.2] at hc
  simpa [liftS] using hc

/-- **Kron reduction preserves effective resistance** between kept vertices. -/
theorem kron_effRes [Nonempty V] (a b : S) :
    (N.kron hL hS hN).effRes a b = N.effRes a b := by
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL (a : V) b
  have hharm : N.HarmonicOff S φ := by
    intro x hx
    rw [hφ]; simp [unitSrc, show x ≠ a from fun h => hx (h ▸ a.2),
      show x ≠ b from fun h => hx (h ▸ b.2)]
  have hext : N.hext hL hS (liftS (fun y : S => φ y)) = φ :=
    N.hext_unique hL hS (fun x hx => by simp [liftS, hx]) hharm
  have hlap : (N.kron hL hS hN).lap (fun y : S => φ y) = unitSrc a b := by
    funext y
    have := N.kron_lap hL hS hN (fun y : S => φ y) y
    change _ = N.lap (N.hext hL hS (liftS fun y : S => φ y)) y at this
    rw [this, hext, hφ]
    simp [unitSrc, Subtype.coe_inj]
  rw [(N.kron hL hS hN).effRes_eq (N.kron_liouville hL hS hN) hlap, N.effRes_eq hL hφ]

/-- Kron reduction only adds conductance between kept vertices. -/
theorem kron_ge {a b : S} (hab : a ≠ b) : N.c a b ≤ (N.kron hL hS hN).c a b := by
  change N.c a b ≤ N.kronC hL hS a b
  have ha : N.ebasis hL hS b a = 0 := by
    rw [ebasis, N.hext_eq hL hS _ _ a.2]; simp [delta, Subtype.coe_injective.ne hab]
  have hb : N.ebasis hL hS b b = 1 := by
    rw [ebasis, N.hext_eq hL hS _ _ b.2]; simp [delta]
  rw [kronC, if_neg hab]
  simp only [lap, ha, zero_sub, mul_neg, sum_neg_distrib, neg_neg]
  have hnn : ∀ y ∈ (univ : Finset V), 0 ≤ N.c a y * N.ebasis hL hS b y := fun y _ =>
    mul_nonneg (N.nonneg _ _) (N.hext_nonneg hL hS hN
      (fun x _ => by unfold delta; split_ifs <;> norm_num) y)
  have := single_le_sum hnn (mem_univ (b : V))
  rwa [hb, mul_one] at this

end Network

/-! ## Rayleigh monotonicity -/

namespace Network

/-- **Rayleigh's monotonicity law.** If every conductance of `N'` is at least that of `N`, every
effective resistance of `N'` is at most that of `N`. -/
theorem rayleigh [Nonempty V] {N N' : Network V K} (hc : ∀ x y, N.c x y ≤ N'.c x y)
    (hL : N.Liouville) (hL' : N'.Liouville) (a b : V) : N'.effRes a b ≤ N.effRes a b := by
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL a b
  have hs : N'.Supported (N.current φ) := by
    intro x y h
    have : N.c x y = 0 := le_antisymm (h ▸ hc x y) (N.nonneg x y)
    simp [current, this]
  have h1 := N'.effRes_le_flowEnergy hL' (N.current_antisymm' φ) hs ((N.kcl φ).trans hφ)
  have h2 : N'.flowEnergy (N.current φ) ≤ N.flowEnergy (N.current φ) := by
    unfold flowEnergy
    refine mul_le_mul_of_nonneg_left (sum_le_sum fun x _ => sum_le_sum fun y _ => ?_)
      (by norm_num)
    rcases (N.nonneg x y).lt_or_eq with hpos | hzero
    · exact div_le_div_of_nonneg_left (sq_nonneg _) hpos (hc x y)
    · simp [current, ← hzero]
  rw [N.effRes_eq_flowEnergy_current hL hφ]
  linarith

/-- The subnetwork induced on `S` (no self-loops). -/
def restrict (N : Network V K) (S : Finset V) : Network S K where
  c a b := if a = b then 0 else N.c a b
  symm a b := by
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h), N.symm]
  nonneg a b := by split_ifs <;> simp [N.nonneg]

/-- **The free-exhaustion step.** Effective resistance between kept vertices in the whole network
is at most that in the subnetwork induced on the kept vertices. -/
theorem effRes_le_restrict [Nonempty V] (N : Network V K) {S : Finset V} (hS : S.Nonempty)
    (hN : N.Connected) (hR : (N.restrict S).Liouville) (a b : S) :
    N.effRes a b ≤ (N.restrict S).effRes a b := by
  have hL := N.liouville_of_connected hN
  haveI : Nonempty S := ⟨⟨hS.choose, hS.choose_spec⟩⟩
  rw [← N.kron_effRes hL hS hN a b]
  refine rayleigh (fun x y => ?_) hR (N.kron_liouville hL hS hN) a b
  change (if x = y then 0 else N.c x y) ≤ _
  split_ifs with h
  · exact (N.kron hL hS hN).nonneg x y
  · exact N.kron_ge hL hS hN h

end Network

end MathlibExt.Electrical
