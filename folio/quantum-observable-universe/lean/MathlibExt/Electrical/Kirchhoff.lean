import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic

/-!
# Kirchhoff's laws on a finite network

A *network* on a finite vertex type `V` is a symmetric, nonnegative conductance function
`c : V → V → K`, where `K` is any ordered commutative ring (`ℤ`, `ℚ`, `ℚ(h)` ordered with `h`
infinitesimal, …). Only the existence of potentials, and what rests on it (Thomson, Foster), needs
an ordered field: over `ℤ`, one edge of conductance `2` has no potential with a unit source. Nothing here is archimedean, and no limit is taken.

For a potential `φ : V → K` the current is `I x y = c x y · (φ x − φ y)` (Ohm's law, with the
voltage law built in: the voltage `φ x − φ y` is a coboundary `dφ`). The divergence of a flow is
`(div θ) x = Σ_y θ x y`, and the Laplacian is `(Δ φ) x = Σ_y c x y (φ x − φ y)`.

## Results

* `kcl`, `kvl_closed_walk`: the current law `div (c · dφ) = Δφ`, and the voltage law: the voltage
  drops of `dφ` sum to `0` around every closed walk. So a source `J` is fed exactly when `Δφ = J`.
* `two_mul_green`, `green`: Green's identity `Σ_x ψ x (Δφ) x = ½ Σ_{x,y} c x y (ψ x − ψ y)(φ x − φ y)`.
* `liouville_of_connected`: on a connected network, `Δφ = 0` forces `φ` to be constant.
* `exists_potential`: on such a network, `Δφ = J` is solvable exactly when `Σ_x J x = 0`
  (`sum_lap` is the necessity). Existence comes from rank–nullity: `ker Δ` is the line of
  constants, and `range Δ` lies in the hyperplane `Σ = 0`, which has the same dimension.
* `effRes`: the effective resistance `R(a,b) = φ a − φ b` for any `φ` with `Δφ = 1_a − 1_b`;
  `effRes_eq` (independence of the choice), `effRes_eq_energy`, `effRes_nonneg`, `effRes_pos`.
* `thomson`: Thomson's principle. Among all flows with the same divergence as the current, the
  current has the least energy `½ Σ θ²/c`, and it is the only flow that attains it.
  `effRes_le_flowEnergy` is the variational form `R(a,b) ≤ energy of any unit flow a → b`.
* `foster`: Foster's theorem for every connected network, `Σ_{x,y} c x y R(x,y) = 2(|V| − 1)`,
  i.e. `Σ_{edges} c_e R_e = |V| − 1`.

## References

* G. Kirchhoff, *Ueber die Auflösung der Gleichungen, auf welche man bei der Untersuchung der
  linearen Vertheilung galvanischer Ströme geführt wird*, Ann. Phys. Chem. 72 (1847) 497–508.
* H. Weyl, *Repartición de corriente en una red conductora*, Rev. Mat. Hisp.-Amer. 5 (1923)
  153–164 (the laws as the chain/cochain statements used here).
* B. Eckmann, *Harmonische Funktionen und Randwertaufgaben in einem Komplex*, Comment. Math.
  Helv. 17 (1944) 240–255 (discrete Hodge theory).
* J. C. Baez, B. Fong, *A compositional framework for passive linear networks*, Theory Appl.
  Categ. 33 (2018) 1158–1222 (composition of networks; Kron reduction as composition).
* R. M. Foster, *The average impedance of an electrical network*, in Contributions to Applied
  Mechanics (Reissner Anniversary Volume), Edwards Bros., Ann Arbor, 1949, 333–340.
* R. Lyons, Y. Peres, *Probability on Trees and Networks*, Cambridge Univ. Press, 2016,
  Ch. 2 (§2.2 Kirchhoff's laws, §2.4 Thomson's principle, Exercise 2.65 Foster's theorem).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

/-- A finite resistor network: symmetric nonnegative conductances on `V`. -/
structure Network (V K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The conductance between two vertices (`0` means no edge). -/
  c : V → V → K
  symm : ∀ x y, c x y = c y x
  nonneg : ∀ x y, 0 ≤ c x y

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The divergence of a flow: the net amount leaving each vertex. -/
def divergence (θ : V → V → K) (x : V) : K := ∑ y, θ x y

/-- The unit source `1_a − 1_b`. -/
def unitSrc (a b : V) (x : V) : K := (if x = a then 1 else 0) - (if x = b then 1 else 0)

theorem sum_unitSrc (a b : V) : ∑ x, (unitSrc a b x : K) = 0 := by
  simp [unitSrc, sum_sub_distrib]

/-- **The voltage law.** The voltage drops of a potential sum to zero around a closed walk. -/
theorem kvl_closed_walk (φ : V → K) (p : ℕ → V) (n : ℕ) (hp : p n = p 0) :
    ∑ i ∈ range n, (φ (p i) - φ (p (i + 1))) = 0 := by
  rw [sum_range_sub' (fun i => φ (p i)), hp, sub_self]

namespace Network

section OrderedRing

variable (N : Network V K)

/-- The weighted graph Laplacian `(Δ φ) x = Σ_y c x y (φ x − φ y)`. -/
def lap (φ : V → K) (x : V) : K := ∑ y, N.c x y * (φ x - φ y)

/-- The current of a potential (Ohm's law): `I x y = c x y (φ x − φ y)`. -/
def current (φ : V → K) (x y : V) : K := N.c x y * (φ x - φ y)

/-- **The current law.** The divergence of the current is the Laplacian of the potential, so the
current of `φ` realises the source `J` exactly when `Δ φ = J`. -/
theorem kcl (φ : V → K) : divergence (N.current φ) = N.lap φ := rfl

theorem current_antisymm (φ : V → K) (x y : V) : N.current φ y x = - N.current φ x y := by
  simp only [current, N.symm y x]; ring

theorem lap_add (φ ψ : V → K) : N.lap (φ + ψ) = N.lap φ + N.lap ψ := by
  funext x; simp only [lap, Pi.add_apply, ← sum_add_distrib]; congr 1; funext y; ring

theorem lap_sub (φ ψ : V → K) : N.lap (φ - ψ) = N.lap φ - N.lap ψ := by
  funext x; simp only [lap, Pi.sub_apply, ← sum_sub_distrib]; congr 1; funext y; ring

theorem lap_smul (a : K) (φ : V → K) : N.lap (a • φ) = a • N.lap φ := by
  funext x; simp only [lap, Pi.smul_apply, smul_eq_mul, mul_sum]; congr 1; funext y; ring

theorem lap_const (a : K) : N.lap (fun _ => a) = 0 := by
  funext x; simp [lap]

/-- The Laplacian as a `K`-linear endomorphism of `V → K`. -/
def lapL : (V → K) →ₗ[K] (V → K) where
  toFun := N.lap
  map_add' := N.lap_add
  map_smul' := N.lap_smul

/-- **Green's identity**, with both orientations of every edge counted: no `½`. -/
theorem two_mul_green (ψ φ : V → K) :
    2 * ∑ x, ψ x * N.lap φ x = ∑ x, ∑ y, N.c x y * (ψ x - ψ y) * (φ x - φ y) := by
  have h1 : ∑ x, ψ x * N.lap φ x = ∑ x, ∑ y, N.c x y * ψ x * (φ x - φ y) := by
    simp only [lap, mul_sum]; congr 1; funext x; congr 1; funext y; ring
  have h2 : ∑ x, ∑ y, N.c x y * ψ x * (φ x - φ y)
      = ∑ x, ∑ y, N.c x y * ψ y * (φ y - φ x) := by
    rw [sum_comm]; congr 1; funext x; congr 1; funext y; rw [N.symm]
  have h3 : ∑ x, ∑ y, N.c x y * (ψ x - ψ y) * (φ x - φ y)
      = ∑ x, ∑ y, N.c x y * ψ x * (φ x - φ y) + ∑ x, ∑ y, N.c x y * ψ y * (φ y - φ x) := by
    rw [← sum_add_distrib]; congr 1; funext x; rw [← sum_add_distrib]; congr 1; funext y; ring
  rw [h1, h3, ← h2, two_mul]

theorem two_mul_green_self (φ : V → K) :
    2 * ∑ x, φ x * N.lap φ x = ∑ x, ∑ y, N.c x y * (φ x - φ y) ^ 2 := by
  rw [N.two_mul_green]; congr 1; funext x; congr 1; funext y; ring

theorem green_self_nonneg (φ : V → K) : 0 ≤ ∑ x, φ x * N.lap φ x := by
  refine nonneg_of_mul_nonneg_right ?_ (two_pos : (0 : K) < 2)
  rw [N.two_mul_green_self]
  exact sum_nonneg fun x _ => sum_nonneg fun y _ => mul_nonneg (N.nonneg x y) (sq_nonneg _)

/-- Green's identity is symmetric: `⟨ψ, Δφ⟩ = ⟨φ, Δψ⟩`. -/
theorem green_symm (ψ φ : V → K) : ∑ x, ψ x * N.lap φ x = ∑ x, φ x * N.lap ψ x := by
  refine mul_left_cancel₀ (two_ne_zero (α := K)) ?_
  rw [N.two_mul_green, N.two_mul_green]; congr 1; funext x; congr 1; funext y; ring

/-- The total source of any potential is zero. -/
theorem sum_lap (φ : V → K) : ∑ x, N.lap φ x = 0 := by
  have h := N.green_symm (fun _ => 1) φ
  simpa [N.lap_const 1] using h

/-- If the energy of `φ` vanishes, `φ` is constant across every edge. -/
theorem edge_const_of_energy_zero (φ : V → K) (h : ∑ x, φ x * N.lap φ x = 0) (x y : V)
    (hxy : 0 < N.c x y) : φ x = φ y := by
  have hs : ∑ x, ∑ y, N.c x y * (φ x - φ y) ^ 2 = 0 := by
    rw [← N.two_mul_green_self, h, mul_zero]
  have hnn : ∀ x ∈ (univ : Finset V), 0 ≤ ∑ y, N.c x y * (φ x - φ y) ^ 2 :=
    fun x _ => sum_nonneg fun y _ => mul_nonneg (N.nonneg x y) (sq_nonneg _)
  have hx := (sum_eq_zero_iff_of_nonneg hnn).1 hs x (mem_univ x)
  have hy := (sum_eq_zero_iff_of_nonneg
    (fun y _ => mul_nonneg (N.nonneg x y) (sq_nonneg (φ x - φ y)))).1 hx y (mem_univ y)
  have : (φ x - φ y) ^ 2 = 0 := by
    rcases mul_eq_zero.1 hy with h | h
    · exact absurd h (ne_of_gt hxy)
    · exact h
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  exact sub_eq_zero.1 this

/-- Zero energy forces zero Laplacian. -/
theorem lap_eq_zero_of_energy_zero (φ : V → K) (h : ∑ x, φ x * N.lap φ x = 0) :
    N.lap φ = 0 := by
  funext x
  refine sum_eq_zero fun y _ => ?_
  rcases (N.nonneg x y).lt_or_eq with hc | hc
  · rw [N.edge_const_of_energy_zero φ h x y hc, sub_self, mul_zero]
  · rw [← hc, zero_mul]

/-- Two vertices are adjacent when the conductance between them is positive. -/
def Adj (x y : V) : Prop := 0 < N.c x y

/-- A network is connected when any two vertices are joined by a path of positive conductances. -/
def Connected : Prop := ∀ x y : V, Relation.ReflTransGen N.Adj x y

/-- The Liouville property: harmonic functions are constant. For a finite network this is what
"connected" is used for. -/
def Liouville : Prop := ∀ φ : V → K, N.lap φ = 0 → ∀ x y, φ x = φ y

/-- **Uniqueness of potentials.** A connected network has the Liouville property. -/
theorem liouville_of_connected (hN : N.Connected) : N.Liouville := by
  intro φ hφ x y
  have h0 : ∑ x, φ x * N.lap φ x = 0 := by simp [hφ]
  induction hN x y with
  | refl => rfl
  | tail _ hbc ih => exact ih.trans (N.edge_const_of_energy_zero φ h0 _ _ hbc)

theorem ker_lapL_eq_span [Nonempty V] (hL : N.Liouville) :
    LinearMap.ker N.lapL = Submodule.span K {(fun _ => (1 : K))} := by
  apply le_antisymm
  · intro φ hφ
    have hφ' : N.lap φ = 0 := hφ
    obtain ⟨x0⟩ := ‹Nonempty V›
    refine Submodule.mem_span_singleton.2 ⟨φ x0, ?_⟩
    funext x; simp [hL φ hφ' x0 x]
  · rw [Submodule.span_le]
    intro φ hφ
    rw [Set.mem_singleton_iff] at hφ
    subst hφ
    exact N.lap_const 1

/-- The summation functional `J ↦ Σ_x J x`. -/
def sumL : (V → K) →ₗ[K] K where
  toFun J := ∑ x, J x
  map_add' J J' := by simp [sum_add_distrib]
  map_smul' a J := by simp [mul_sum]

/-! ## Effective resistance -/

open Classical in
/-- The effective resistance between `a` and `b`: `φ a − φ b` for a potential with
`Δ φ = 1_a − 1_b` (and `0` if there is none, which does not happen on a connected network). -/
noncomputable def effRes (a b : V) : K :=
  if h : ∃ φ, N.lap φ = unitSrc a b then h.choose a - h.choose b else 0

/-- The effective resistance does not depend on the potential chosen. -/
theorem effRes_eq (hL : N.Liouville) {a b : V} {φ : V → K} (hφ : N.lap φ = unitSrc a b) :
    N.effRes a b = φ a - φ b := by
  have h : ∃ φ, N.lap φ = unitSrc a b := ⟨φ, hφ⟩
  rw [effRes, dif_pos h]
  have hd : N.lap (h.choose - φ) = 0 := by rw [N.lap_sub, h.choose_spec, hφ, sub_self]
  have := hL _ hd a b
  simp only [Pi.sub_apply] at this
  linear_combination this

theorem pairing_unitSrc (φ : V → K) (a b : V) : ∑ x, φ x * unitSrc a b x = φ a - φ b := by
  simp [unitSrc, mul_sub, sum_sub_distrib]

/-- The effective resistance is the energy of the unit potential. -/
theorem effRes_eq_energy (hL : N.Liouville) {a b : V} {φ : V → K}
    (hφ : N.lap φ = unitSrc a b) : N.effRes a b = ∑ x, φ x * N.lap φ x := by
  rw [N.effRes_eq hL hφ, hφ, pairing_unitSrc]

theorem effRes_nonneg (hL : N.Liouville) (a b : V) : 0 ≤ N.effRes a b := by
  by_cases h : ∃ φ, N.lap φ = unitSrc a b
  · obtain ⟨φ, hφ⟩ := h
    rw [N.effRes_eq_energy hL hφ]; exact N.green_self_nonneg φ
  · rw [effRes, dif_neg h]

theorem effRes_self (hL : N.Liouville) (a : V) : N.effRes a a = 0 := by
  have h : N.lap (fun _ => (0 : K)) = unitSrc a a := by
    rw [N.lap_const]; funext x; simp [unitSrc]
  rw [N.effRes_eq hL h, sub_self]

theorem effRes_symm (hL : N.Liouville) (a b : V) :
    N.effRes a b = N.effRes b a := by
  have key : ∀ {a b : V} {φ : V → K}, N.lap φ = unitSrc a b → N.lap (-φ) = unitSrc b a := by
    intro a b φ hφ
    have := N.lap_smul (-1) φ
    rw [neg_one_smul, neg_one_smul] at this
    rw [this, hφ]; funext x; simp [unitSrc]
  by_cases h : ∃ φ, N.lap φ = unitSrc a b
  · obtain ⟨φ, hφ⟩ := h
    rw [N.effRes_eq hL hφ, N.effRes_eq hL (key hφ)]; simp only [Pi.neg_apply]; ring
  · have h' : ¬ ∃ φ, N.lap φ = unitSrc b a := fun ⟨φ, hφ⟩ => h ⟨-φ, key hφ⟩
    rw [effRes, effRes, dif_neg h, dif_neg h']

/-! ## Flows -/

/-- A flow is antisymmetric. -/
def Antisymm (θ : V → V → K) : Prop := ∀ x y, θ y x = - θ x y

/-- A flow on the network uses only edges of positive conductance. -/
def Supported (θ : V → V → K) : Prop := ∀ x y, N.c x y = 0 → θ x y = 0

theorem current_supported (φ : V → K) : N.Supported (N.current φ) := by
  intro x y h; simp [current, h]

theorem current_antisymm' (φ : V → K) : Antisymm (N.current φ) := fun x y =>
  N.current_antisymm φ x y

/-- A divergence-free antisymmetric flow is orthogonal to every potential difference. -/
theorem cross_term_zero (φ : V → K) {η : V → V → K} (ha : Antisymm η)
    (hd : divergence η = 0) : ∑ x, ∑ y, (φ x - φ y) * η x y = 0 := by
  have hdx : ∀ x, ∑ y, η x y = 0 := fun x => congrFun hd x
  have e1 : ∑ x, ∑ y, φ x * η x y = 0 := by
    simp [← mul_sum, hdx]
  have e2 : ∑ x, ∑ y, φ y * η x y = 0 := by
    rw [sum_comm]
    have : ∀ y, ∑ x, φ y * η x y = - (φ y * ∑ x, η y x) := by
      intro y; rw [mul_sum, ← sum_neg_distrib]; congr 1; funext x; rw [ha]; ring
    simp [this, hdx]
  simp only [sub_mul, sum_sub_distrib, e1, e2, sub_zero]

end OrderedRing

/-! ## Existence of potentials, over an ordered field -/

section OrderedField

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable (N : Network V K)

/-- **Green's identity.** -/
theorem green (ψ φ : V → K) :
    ∑ x, ψ x * N.lap φ x = (1 / 2) * ∑ x, ∑ y, N.c x y * (ψ x - ψ y) * (φ x - φ y) := by
  rw [← N.two_mul_green]; ring

theorem green_self (φ : V → K) :
    ∑ x, φ x * N.lap φ x = (1 / 2) * ∑ x, ∑ y, N.c x y * (φ x - φ y) ^ 2 := by
  rw [← N.two_mul_green_self]; ring

/-- **Existence of potentials.** On a network with the Liouville property, `Δ φ = J` has a
solution exactly when the total source vanishes. -/
theorem exists_potential [Nonempty V] (hL : N.Liouville) (J : V → K) (hJ : ∑ x, J x = 0) :
    ∃ φ, N.lap φ = J := by
  have hle : LinearMap.range N.lapL ≤ LinearMap.ker (sumL (V := V) (K := K)) := by
    rintro _ ⟨φ, rfl⟩
    exact N.sum_lap φ
  have hker : Module.finrank K (LinearMap.ker N.lapL) = 1 := by
    rw [N.ker_lapL_eq_span hL]
    apply finrank_span_singleton
    obtain ⟨x0⟩ := ‹Nonempty V›
    intro h
    have := congrFun h x0
    simp at this
  have hsurj : LinearMap.range (sumL (V := V) (K := K)) = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro a
    obtain ⟨x0⟩ := ‹Nonempty V›
    exact ⟨Pi.single x0 a, by simp [sumL]⟩
  have h1 := LinearMap.finrank_range_add_finrank_ker N.lapL
  have h2 := LinearMap.finrank_range_add_finrank_ker (sumL (V := V) (K := K))
  rw [hsurj, finrank_top, Module.finrank_self] at h2
  rw [hker] at h1
  have heq := Submodule.eq_of_le_of_finrank_eq hle (by omega)
  have : J ∈ LinearMap.range N.lapL := by rw [heq]; exact hJ
  obtain ⟨φ, hφ⟩ := this
  exact ⟨φ, hφ⟩

theorem exists_unit_potential [Nonempty V] (hL : N.Liouville) (a b : V) :
    ∃ φ, N.lap φ = unitSrc a b :=
  N.exists_potential hL _ (sum_unitSrc a b)

theorem effRes_pos [Nonempty V] (hL : N.Liouville) {a b : V} (hab : a ≠ b) :
    0 < N.effRes a b := by
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL a b
  refine (N.effRes_nonneg hL a b).lt_of_ne fun h0 => ?_
  rw [N.effRes_eq_energy hL hφ] at h0
  have := congrFun (N.lap_eq_zero_of_energy_zero φ h0.symm) a
  rw [hφ] at this
  simp [unitSrc, hab] at this

/-! ## Thomson's principle -/

/-- The energy `½ Σ_{x,y} θ(x,y)² / c(x,y)` of a flow (Lean's `t / 0 = 0` handles non-edges). -/
noncomputable def flowEnergy (θ : V → V → K) : K := (1 / 2) * ∑ x, ∑ y, θ x y ^ 2 / N.c x y

theorem flowEnergy_nonneg (θ : V → V → K) : 0 ≤ N.flowEnergy θ :=
  mul_nonneg (by norm_num) (sum_nonneg fun x _ => sum_nonneg fun y _ =>
    div_nonneg (sq_nonneg _) (N.nonneg x y))

theorem flowEnergy_current (φ : V → K) :
    N.flowEnergy (N.current φ) = ∑ x, φ x * N.lap φ x := by
  rw [N.green_self, flowEnergy]; congr 1; congr 1; funext x; congr 1; funext y
  simp only [current]
  rcases eq_or_ne (N.c x y) 0 with h | h
  · simp [h]
  · try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((N.c x y)*((φ x) - (φ y))^2) * (mul_inv_cancel₀ h)

/-- **Thomson's principle.** Let `θ` be any antisymmetric flow on the network whose divergence is
the source `Δ φ`. Then the current of `φ` has no more energy than `θ`, and equal energy only if
`θ` is the current. -/
theorem thomson (φ : V → K) {θ : V → V → K} (ha : Antisymm θ) (hs : N.Supported θ)
    (hd : divergence θ = N.lap φ) :
    N.flowEnergy (N.current φ) ≤ N.flowEnergy θ ∧
      (N.flowEnergy θ = N.flowEnergy (N.current φ) → θ = N.current φ) := by
  set I := N.current φ
  set η : V → V → K := fun x y => θ x y - I x y with hη
  have hηa : Antisymm η := fun x y => by
    simp only [hη, ha x y, N.current_antisymm φ x y, I]; ring
  have hηd : divergence η = 0 := by
    funext x; simp only [divergence, hη, sum_sub_distrib, Pi.zero_apply]
    have := congrFun hd x; simp only [divergence] at this
    rw [this]; exact sub_eq_zero.2 (N.kcl φ ▸ rfl)
  have hpt : ∀ x y, θ x y ^ 2 / N.c x y
      = I x y ^ 2 / N.c x y + 2 * ((φ x - φ y) * η x y) + η x y ^ 2 / N.c x y := by
    intro x y
    rcases eq_or_ne (N.c x y) 0 with h | h
    · have hθ := hs x y h
      have hI : I x y = 0 := by simp [I, current, h]
      simp [hη, hθ, hI, h]
    · have : θ x y = N.c x y * (φ x - φ y) + η x y := by simp [hη, I, current]
      rw [this]; simp only [hη, I, current]
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · linear_combination (2*(η x y)*(-(φ y) + (φ x))) * (mul_inv_cancel₀ h) + (2*(-(φ y)
          + (φ x))*((N.c x y)*(N.c x y)⁻¹ - 1)) * this
  have hsplit : N.flowEnergy θ = N.flowEnergy I + N.flowEnergy η := by
    have hc := cross_term_zero φ hηa hηd
    simp only [flowEnergy, hpt, sum_add_distrib, ← mul_sum, hc]
    ring
  refine ⟨by rw [hsplit]; linarith [N.flowEnergy_nonneg η], fun heq => ?_⟩
  have hz : N.flowEnergy η = 0 := by linarith
  have hz' : ∑ x, ∑ y, η x y ^ 2 / N.c x y = 0 := by
    simp only [flowEnergy] at hz; linarith
  have hnn : ∀ x ∈ (univ : Finset V), 0 ≤ ∑ y, η x y ^ 2 / N.c x y :=
    fun x _ => sum_nonneg fun y _ => div_nonneg (sq_nonneg _) (N.nonneg x y)
  funext x y
  have hx := (sum_eq_zero_iff_of_nonneg hnn).1 hz' x (mem_univ x)
  have hxy := (sum_eq_zero_iff_of_nonneg
    (fun y _ => div_nonneg (sq_nonneg (η x y)) (N.nonneg x y))).1 hx y (mem_univ y)
  rcases eq_or_ne (N.c x y) 0 with h | h
  · have hI : I x y = 0 := by simp [I, current, h]
    rw [hs x y h]; exact hI.symm
  · rw [div_eq_zero_iff] at hxy
    rcases hxy with h' | h'
    · have : η x y = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h'
      simp only [hη] at this; linarith
    · exact absurd h' h

/-- **Thomson's principle, variational form.** The effective resistance is at most the energy of
any unit flow from `a` to `b`, with equality for the current. -/
theorem effRes_le_flowEnergy [Nonempty V] (hL : N.Liouville) {a b : V} {θ : V → V → K}
    (ha : Antisymm θ) (hs : N.Supported θ) (hd : divergence θ = unitSrc a b) :
    N.effRes a b ≤ N.flowEnergy θ := by
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL a b
  rw [N.effRes_eq_energy hL hφ, ← N.flowEnergy_current]
  exact (N.thomson φ ha hs (hd.trans hφ.symm)).1

theorem effRes_eq_flowEnergy_current [Nonempty V] (hL : N.Liouville) {a b : V} {φ : V → K}
    (hφ : N.lap φ = unitSrc a b) : N.effRes a b = N.flowEnergy (N.current φ) := by
  rw [N.effRes_eq_energy hL hφ, N.flowEnergy_current]

/-! ## Foster's theorem -/

/-- **Foster's theorem.** On a network with the Liouville property,
`Σ_{x,y} c x y R(x,y) = 2 (|V| − 1)`; each edge is counted twice, so `Σ_e c_e R_e = |V| − 1`. -/
theorem foster [Nonempty V] (hL : N.Liouville) :
    ∑ x, ∑ y, N.c x y * N.effRes x y = 2 * ((Fintype.card V : K) - 1) := by
  set n : K := (Fintype.card V : K)
  have hn : n ≠ 0 := by simp [n, Fintype.card_ne_zero]
  -- Green's columns: `Δ (g z) = 1_z − 1/n`.
  have hg : ∀ z : V, ∃ g : V → K, N.lap g = fun w => (if w = z then 1 else 0) - 1 / n := by
    intro z
    refine N.exists_potential hL _ ?_
    simp [sum_sub_distrib, n]
  choose g hgz using hg
  have hR : ∀ x y, N.effRes x y = g x x - g y x - (g x y - g y y) := by
    intro x y
    have : N.lap (g x - g y) = unitSrc x y := by
      rw [N.lap_sub, hgz, hgz]; funext w; simp [unitSrc]
    rw [N.effRes_eq hL this]; simp
  have hdiag : ∀ x, ∑ y, N.c x y * (g x x - g x y) = 1 - 1 / n := by
    intro x; have := congrFun (hgz x) x; simp only [lap] at this; simpa using this
  have hswap : ∑ x, ∑ y, N.c x y * (g y y - g y x) = ∑ x, ∑ y, N.c x y * (g x x - g x y) := by
    rw [sum_comm]; congr 1; funext x; congr 1; funext y; rw [N.symm]
  calc ∑ x, ∑ y, N.c x y * N.effRes x y
      = ∑ x, ∑ y, N.c x y * (g x x - g x y) + ∑ x, ∑ y, N.c x y * (g y y - g y x) := by
        rw [← sum_add_distrib]; congr 1; funext x; rw [← sum_add_distrib]; congr 1; funext y
        rw [hR]; ring
    _ = 2 * ((Fintype.card V : K) - 1) := by
        rw [hswap, sum_congr rfl fun x _ => hdiag x]
        simp only [sum_const, card_univ, nsmul_eq_mul]
        field_simp; ring

end OrderedField

end Network

end MathlibExt.Electrical
