import BraidKnotOctonion.QuantumSl2FlypeEnd
import BraidKnotOctonion.QuantumSl2LinkDiagramRing

/-!
# The coloured state sum of a twist knot diagram is a trace

`twistCode k pos` is the standard diagram of a twist knot: a chain of `k` full twists of two
antiparallel strands, all `2k` crossings of sign `pos`, closed by a clasp with two negative crossings.
`twistKnot p` is `twistCode p false` for `p ≥ 0` and `twistCode (-p) true` for `p < 0`.

**The edges.** Strand `A` runs along the chain, `A₀ → A₁ → ⋯ → A_k`, and strand `B` runs back,
`B_k → ⋯ → B₀`. Block `i` lies between level `i` and level `i + 1`: the strands cross twice, and each
is over once. The clasp hooks the arc from `B₀` to `A₀` with the arc from `A_k` to `B_k`. The joins
carry the turns of the arcs.

**The value** (`value_twistCode`), for the coloured `U_q(sl₂)` model over a commutative ring with
`s² - s⁻²` and `[2m]!` units:

  `value = (-1)ᵐ tr((K ⊗ K) · X · Wᵏ)`,

with `X = rot(Ř²)` the clasp and `W = Ř^{∓2}` for `pos = true, false`. The crossings of the chain are
turned by crossing symmetry `rot Ř = Ř⁻¹`, and the cup and cap coefficients telescope along the chain.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, §5, Figure 5
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.TwistKnot

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing

/-! ### The diagram -/

/-- The edges: `A_i, B_i` for `i ≤ k`, four inner edges per block, five edges in the clasp. -/
abbrev Edge (k : ℕ) : Type := (Fin (k + 1) × Bool) ⊕ (Fin k × Fin 4) ⊕ Fin 5

/-- The edge `A_i`. -/
abbrev eA {k : ℕ} (i : Fin (k + 1)) : Edge k := Sum.inl (i, false)
/-- The edge `B_i`. -/
abbrev eB {k : ℕ} (i : Fin (k + 1)) : Edge k := Sum.inl (i, true)
/-- The inner edges of block `i`. -/
abbrev eI {k : ℕ} (i : Fin k) (r : Fin 4) : Edge k := Sum.inr (Sum.inl (i, r))
/-- The edges of the clasp. -/
abbrev eC {k : ℕ} (r : Fin 5) : Edge k := Sum.inr (Sum.inr r)

/-- The two crossings of one full twist of antiparallel strands. -/
def blockXs {k : ℕ} (pos : Bool) (i : Fin k) : Multiset (Crossing (Edge k)) :=
  if pos then
    {⟨eI i 1, eB i.castSucc, eA i.castSucc, eI i 0, true⟩, ⟨eI i 0, eA i.succ, eI i 3, eI i 2, true⟩}
  else
    {⟨eA i.castSucc, eI i 0, eI i 1, eB i.castSucc, false⟩, ⟨eI i 3, eI i 2, eI i 0, eA i.succ, false⟩}

/-- The two joins of one full twist: strand `B` turns once each way. -/
def blockJs {k : ℕ} (i : Fin k) : Multiset (Edge k × Edge k × ℤ) :=
  {(eB i.succ, eI i 3, -1), (eI i 2, eI i 1, 1)}

/-- The two crossings of the clasp. -/
def claspXs {k : ℕ} : Multiset (Crossing (Edge k)) :=
  {⟨eC 3, eC 4, eB 0, eC 0, false⟩, ⟨eC 0, eC 1, eA (Fin.last k), eC 2, false⟩}

/-- The three joins of the clasp. -/
def claspJs {k : ℕ} : Multiset (Edge k × Edge k × ℤ) :=
  {(eC 1, eA 0, -1), (eC 2, eC 3, -1), (eC 4, eB (Fin.last k), 1)}

/-- **The twist knot diagram** with `k` full twists of sign `pos` and a negative clasp. -/
def twistCode (k : ℕ) (pos : Bool) : Code (Edge k) where
  xs := (univ.val : Multiset (Fin k)).bind (blockXs pos) + claspXs
  js := (univ.val : Multiset (Fin k)).bind blockJs + claspJs

/-- **The twist knot `K_p`**, `p ∈ ℤ`, with `K_0` the unknot, `K_1` the left-handed trefoil, `K_{-1}`
the figure-eight knot. -/
def twistKnot : ℤ → Bundled.{0}
  | Int.ofNat k => ⟨Edge k, twistCode k false⟩
  | Int.negSucc k => ⟨Edge (k + 1), twistCode (k + 1) true⟩

theorem occurs (k : ℕ) (pos : Bool) (e : Edge k) : (twistCode k pos).Occurs e := by
  have hX : ∀ (i : Fin k) (x : Crossing (Edge k)), x ∈ blockXs pos i → x ∈ (twistCode k pos).xs :=
    fun i x hx => Multiset.mem_add.2 (Or.inl (Multiset.mem_bind.2 ⟨i, Finset.mem_univ_val i, hx⟩))
  have hJ : ∀ (i : Fin k) (x), x ∈ blockJs i → x ∈ (twistCode k pos).js :=
    fun i x hx => Multiset.mem_add.2 (Or.inl (Multiset.mem_bind.2 ⟨i, Finset.mem_univ_val i, hx⟩))
  have hCX : ∀ x ∈ claspXs, x ∈ (twistCode k pos).xs := fun x hx => Multiset.mem_add.2 (Or.inr hx)
  have hCJ : ∀ x ∈ claspJs, x ∈ (twistCode k pos).js := fun x hx => Multiset.mem_add.2 (Or.inr hx)
  rcases e with ⟨i, b⟩ | ⟨i, r⟩ | r
  · cases b
    · refine Fin.cases ?_ (fun j => ?_) i
      · exact Or.inr ⟨_, hCJ (eC 1, eA 0, -1) (by simp [claspJs]), Or.inr rfl⟩
      · cases pos
        · exact Or.inl ⟨_, hX j ⟨eI j 3, eI j 2, eI j 0, eA j.succ, false⟩ (by simp [blockXs]),
            Or.inr (Or.inr (Or.inr rfl))⟩
        · exact Or.inl ⟨_, hX j ⟨eI j 0, eA j.succ, eI j 3, eI j 2, true⟩ (by simp [blockXs]),
            Or.inr (Or.inl rfl)⟩
    · refine Fin.cases ?_ (fun j => ?_) i
      · exact Or.inl ⟨_, hCX ⟨eC 3, eC 4, eB 0, eC 0, false⟩ (by simp [claspXs]),
          Or.inr (Or.inr (Or.inl rfl))⟩
      · exact Or.inr ⟨_, hJ j (eB j.succ, eI j 3, -1) (by simp [blockJs]), Or.inl rfl⟩
  · fin_cases r
    · cases pos
      · exact Or.inl ⟨_, hX i ⟨eI i 3, eI i 2, eI i 0, eA i.succ, false⟩ (by simp [blockXs]),
          Or.inr (Or.inr (Or.inl rfl))⟩
      · exact Or.inl ⟨_, hX i ⟨eI i 0, eA i.succ, eI i 3, eI i 2, true⟩ (by simp [blockXs]), Or.inl rfl⟩
    · exact Or.inr ⟨_, hJ i (eI i 2, eI i 1, 1) (by simp [blockJs]), Or.inr rfl⟩
    · exact Or.inr ⟨_, hJ i (eI i 2, eI i 1, 1) (by simp [blockJs]), Or.inl rfl⟩
    · exact Or.inr ⟨_, hJ i (eB i.succ, eI i 3, -1) (by simp [blockJs]), Or.inr rfl⟩
  · fin_cases r
    · exact Or.inl ⟨_, hCX ⟨eC 3, eC 4, eB 0, eC 0, false⟩ (by simp [claspXs]),
        Or.inr (Or.inr (Or.inr rfl))⟩
    · exact Or.inr ⟨_, hCJ (eC 1, eA 0, -1) (by simp [claspJs]), Or.inl rfl⟩
    · exact Or.inr ⟨_, hCJ (eC 2, eC 3, -1) (by simp [claspJs]), Or.inl rfl⟩
    · exact Or.inr ⟨_, hCJ (eC 2, eC 3, -1) (by simp [claspJs]), Or.inr rfl⟩
    · exact Or.inr ⟨_, hCJ (eC 4, eB (Fin.last k), 1) (by simp [claspJs]), Or.inl rfl⟩

theorem countP_bind_univ {α : Type*} (p : α → Prop) [DecidablePred p] (k : ℕ) (f : Fin k → Multiset α) :
    ((univ.val : Multiset (Fin k)).bind f).countP p = ∑ i, (f i).countP p := by
  have h := map_multiset_sum (Multiset.countPAddMonoidHom p) (univ.val.map f)
  rw [Multiset.map_map] at h
  exact h

theorem castSucc_eq_iff_sum {k : ℕ} (j : Fin (k + 1)) :
    (∑ i : Fin k, if i.castSucc = j then 1 else 0) + (if Fin.last k = j then 1 else 0) = 1 := by
  rw [← Fin.sum_univ_castSucc (fun i : Fin (k + 1) => if i = j then 1 else 0)]; simp

theorem succ_eq_iff_sum {k : ℕ} (j : Fin (k + 1)) :
    (∑ i : Fin k, if i.succ = j then 1 else 0) + (if 0 = j then 1 else 0) = 1 := by
  rw [add_comm, ← Fin.sum_univ_succ (fun i : Fin (k + 1) => if i = j then 1 else 0)]; simp

/-- The diagram is closed: each edge has one head and one tail. -/
theorem wellFormed_twistCode (k : ℕ) (pos : Bool) : (twistCode k pos).WellFormed := by
  intro e _
  have hc := fun j : Fin (k + 1) => castSucc_eq_iff_sum j
  have hs := fun j : Fin (k + 1) => succ_eq_iff_sum j
  simp only [twistCode, Multiset.countP_add, countP_bind_univ]
  rcases e with ⟨j, b⟩ | ⟨j, r⟩ | r
  · specialize hc j; specialize hs j
    simp only [Finset.sum_boole, Nat.cast_id] at hc hs
    cases b <;> cases pos <;>
      simp [blockXs, blockJs, claspXs, claspJs, Multiset.countP_cons, ← Multiset.cons_zero] <;> omega
  · fin_cases r <;> cases pos <;>
      simp [blockXs, blockJs, claspXs, claspJs, Multiset.countP_cons, ← Multiset.cons_zero]
  · fin_cases r <;> cases pos <;>
      simp [blockXs, blockJs, claspXs, claspJs, ← Multiset.cons_zero]
theorem writhe_twistCode (k : ℕ) (pos : Bool) :
    writhe (twistCode k pos) = (if pos then 2 * (k : ℤ) else -(2 * k)) - 2 := by
  have h : ∀ i : Fin k, ((blockXs pos i).map fun x => if x.pos then (1 : ℤ) else -1).sum = if pos then 2 else -2 := fun i => by
    cases pos <;> simp [blockXs]
  rw [writhe, twistCode, Multiset.map_add, Multiset.sum_add, Multiset.map_bind, Multiset.sum_bind,
    Multiset.map_congr rfl fun i _ => h i]
  cases pos <;> simp [claspXs] <;> ring

/-! ### Summing out the inner edges -/

section StateSum

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] (M : Model R ι)

/-- The labellings of four edges. -/
def fun4 : (Fin 4 → ι) ≃ ι × ι × ι × ι where
  toFun h := (h 0, h 1, h 2, h 3)
  invFun p := ![p.1, p.2.1, p.2.2.1, p.2.2.2]
  left_inv h := by funext i; fin_cases i <;> rfl
  right_inv _ := rfl

/-- The labellings of five edges. -/
def fun5 : (Fin 5 → ι) ≃ ι × ι × ι × ι × ι where
  toFun h := (h 0, h 1, h 2, h 3, h 4)
  invFun p := ![p.1, p.2.1, p.2.2.1, p.2.2.2.1, p.2.2.2.2]
  left_inv h := by funext i; fin_cases i <;> rfl
  right_inv _ := rfl

/-- The kernel of one full twist, from level `i` (labels `x = (A_i, B_i)`) to level `i + 1`. -/
def blockK (pos : Bool) (x y : ι × ι) : R :=
  ∑ a, ∑ b, (if pos then M.X true b x.2 x.1 a * M.X true a y.1 y.2 b
    else M.X false x.1 a b x.2 * M.X false y.2 b a y.1) * ((M.K y.2 ^ (-1 : ℤ) : Rˣ) : R) * (M.K b : R)

/-- The kernel of the clasp. -/
def claspK (x y : ι × ι) : R :=
  ∑ l, ∑ r, M.X false r y.2 x.2 l * M.X false l x.1 y.1 r
    * (((M.K x.1 ^ (-1 : ℤ) : Rˣ) : R) * ((M.K r ^ (-1 : ℤ) : Rˣ) : R) * (M.K y.2 : R))

/-- A labelling of the edges: the levels, the inner edges of the blocks, the edges of the clasp. -/
def labelEquiv (k : ℕ) (ι : Type*) :
    (Edge k → ι) ≃ (Fin (k + 1) → ι × ι) × (Fin k → Fin 4 → ι) × (Fin 5 → ι) where
  toFun L := (fun i => (L (eA i), L (eB i)), fun i r => L (eI i r), fun r => L (eC r))
  invFun p := Sum.elim (fun q => if q.2 then (p.1 q.1).2 else (p.1 q.1).1)
    (Sum.elim (fun q => p.2.1 q.1 q.2) p.2.2)
  left_inv L := by
    funext e
    rcases e with ⟨i, b⟩ | ⟨i, r⟩ | r
    · cases b <;> rfl
    · rfl
    · rfl
  right_inv _ := rfl

/-- The weight of block `i`. -/
def blockW (pos : Bool) (x y : ι × ι) (h : Fin 4 → ι) : R :=
  (if pos then M.X true (h 1) x.2 x.1 (h 0) * M.X true (h 0) y.1 (h 3) (h 2)
    else M.X false x.1 (h 0) (h 1) x.2 * M.X false (h 3) (h 2) (h 0) y.1)
  * ((if y.2 = h 3 then ((M.K y.2 ^ (-1 : ℤ) : Rˣ) : R) else 0)
    * (if h 2 = h 1 then ((M.K (h 2) ^ (1 : ℤ) : Rˣ) : R) else 0))

/-- The weight of the clasp. -/
def claspW (x y : ι × ι) (c : Fin 5 → ι) : R :=
  (M.X false (c 3) (c 4) x.2 (c 0) * M.X false (c 0) (c 1) y.1 (c 2))
  * ((if c 1 = x.1 then ((M.K (c 1) ^ (-1 : ℤ) : Rˣ) : R) else 0)
    * ((if c 2 = c 3 then ((M.K (c 2) ^ (-1 : ℤ) : Rˣ) : R) else 0)
      * (if c 4 = y.2 then ((M.K (c 4) ^ (1 : ℤ) : Rˣ) : R) else 0)))

theorem sum_blockW (pos : Bool) (x y : ι × ι) : ∑ h, blockW M pos x y h = blockK M pos x y := by
  rw [← (fun4 (ι := ι)).symm.sum_comp]
  simp only [Fintype.sum_prod_type]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  change ∑ b', ∑ c, (if pos then M.X true b x.2 x.1 a * M.X true a y.1 c b'
      else M.X false x.1 a b x.2 * M.X false c b' a y.1)
    * ((if y.2 = c then ((M.K y.2 ^ (-1 : ℤ) : Rˣ) : R) else 0)
      * (if b' = b then ((M.K b' ^ (1 : ℤ) : Rˣ) : R) else 0)) = _
  simp only [mul_ite, ite_mul, mul_zero, zero_mul, sum_ite_eq, sum_ite_eq', sum_ite_irrel, sum_const_zero,
    mem_univ, if_true, zpow_one, mul_assoc]

theorem sum_claspW (x y : ι × ι) : ∑ c, claspW M x y c = claspK M x y := by
  rw [← (fun5 (ι := ι)).symm.sum_comp]
  simp only [Fintype.sum_prod_type]
  refine sum_congr rfl fun l _ => ?_
  change ∑ u, ∑ r, ∑ r', ∑ w, (M.X false r' w x.2 l * M.X false l u y.1 r)
    * ((if u = x.1 then ((M.K u ^ (-1 : ℤ) : Rˣ) : R) else 0)
      * ((if r = r' then ((M.K r ^ (-1 : ℤ) : Rˣ) : R) else 0)
        * (if w = y.2 then ((M.K w ^ (1 : ℤ) : Rˣ) : R) else 0))) = _
  simp only [mul_ite, ite_mul, mul_zero, zero_mul, sum_ite_eq, sum_ite_eq', sum_ite_irrel, sum_const_zero,
    mem_univ, if_true, zpow_one, mul_assoc]

omit [Fintype ι] in
theorem weight_twistCode (k : ℕ) (pos : Bool) (L : Edge k → ι) :
    weight M (twistCode k pos) L
      = claspW M (L (eA 0), L (eB 0)) (L (eA (Fin.last k)), L (eB (Fin.last k))) (fun r => L (eC r))
        * ∏ i : Fin k, blockW M pos (L (eA i.castSucc), L (eB i.castSucc)) (L (eA i.succ), L (eB i.succ))
          (fun r => L (eI i r)) := by
  have hu : ∏ e, uf M (twistCode k pos) e L = 1 := prod_eq_one fun e _ => if_pos (occurs k pos e)
  rw [weight, hu, mul_one, twistCode]
  simp only [xw_add, jw_add]
  have h1 : xw M ((univ.val : Multiset (Fin k)).bind (blockXs pos)) L = ∏ i : Fin k, xw M (blockXs pos i) L := by
    rw [xw, Multiset.map_bind, Multiset.prod_bind]; rfl
  have h2 : jw M ((univ.val : Multiset (Fin k)).bind blockJs) L = ∏ i : Fin k, jw M (blockJs i) L := by
    rw [jw, Multiset.map_bind, Multiset.prod_bind]; rfl
  have h3 : ∀ i : Fin k, blockW M pos (L (eA i.castSucc), L (eB i.castSucc)) (L (eA i.succ), L (eB i.succ))
      (fun r => L (eI i r)) = xw M (blockXs pos i) L * jw M (blockJs i) L := fun i => by
    cases pos <;> simp [blockW, blockXs, blockJs, xw, jw]
  have h4 : claspW M (L (eA 0), L (eB 0)) (L (eA (Fin.last k)), L (eB (Fin.last k))) (fun r => L (eC r))
      = xw M claspXs L * jw M claspJs L := by
    simp [claspW, claspXs, claspJs, xw, jw]
  rw [h1, h2, h4, prod_congr rfl fun i _ => h3 i, prod_mul_distrib]
  ring

/-- **The state sum of the twist knot diagram**, with the inner edges summed out. -/
theorem value_eq_path (k : ℕ) (pos : Bool) :
    value M (twistCode k pos) = ∑ x : Fin (k + 1) → ι × ι,
      claspK M (x 0) (x (Fin.last k)) * ∏ i : Fin k, blockK M pos (x i.castSucc) (x i.succ) := by
  rw [value, ← (labelEquiv k ι).symm.sum_comp, Fintype.sum_prod_type]
  refine sum_congr rfl fun x _ => ?_
  rw [Fintype.sum_prod_type, sum_comm]
  simp only [weight_twistCode]
  have hp : ∏ i : Fin k, blockK M pos (x i.castSucc) (x i.succ)
      = ∑ H : Fin k → Fin 4 → ι, ∏ i, blockW M pos (x i.castSucc) (x i.succ) (H i) := by
    simp only [← sum_blockW]
    rw [prod_univ_sum, Fintype.piFinset_univ]
  rw [hp, ← sum_claspW, sum_mul_sum]
  rfl

end StateSum

/-! ### The value as a trace -/

section Trace

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

/-- Reverse the label of strand `A`: `(a, b) ↦ (m - a, b)`. -/
def hat (x : Fin (m + 1) × Fin (m + 1)) : Fin (m + 1) × Fin (m + 1) := (x.1.rev, x.2)

/-- `Σ_x F(x₀, x_k) ∏ T(x_i, x_{i+1})` for a kernel `T(x, y) = α(x) β(y) W(ŷ, x̂)` with `α β = 1`. -/
theorem path_sum (W : Module.End R (V R m ⊗[R] V R m)) (α β : Fin (m + 1) × Fin (m + 1) → R)
    (hαβ : ∀ x, β x * α x = 1) (T : Fin (m + 1) × Fin (m + 1) → Fin (m + 1) × Fin (m + 1) → R)
    (hT : ∀ x y, T x y = α x * β y * ent W (hat m y) (hat m x)) :
    ∀ (k : ℕ) (F : Fin (m + 1) × Fin (m + 1) → Fin (m + 1) × Fin (m + 1) → R),
      ∑ x : Fin (k + 1) → Fin (m + 1) × Fin (m + 1),
          F (x 0) (x (Fin.last k)) * ∏ i : Fin k, T (x i.castSucc) (x i.succ)
        = ∑ x, ∑ y, F x y * (α x * β y * ent (W ^ k) (hat m y) (hat m x))
  | 0, F => by
    have hinj : Function.Injective (hat m) := fun x y h => by
      simp only [hat, Prod.mk.injEq] at h
      exact Prod.ext (Fin.rev_injective h.1) h.2
    rw [← (Equiv.funUnique (Fin 1) (Fin (m + 1) × Fin (m + 1))).symm.sum_comp]
    refine sum_congr rfl fun x _ => ?_
    simp only [pow_zero, ent_one, hinj.eq_iff, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true,
      univ_eq_empty, prod_empty]
    rw [mul_comm (α x), hαβ, mul_one]
    rfl
  | k + 1, F => by
    rw [← (Fin.consEquiv fun _ : Fin (k + 2) => Fin (m + 1) × Fin (m + 1)).sum_comp, Fintype.sum_prod_type,
      sum_comm]
    have h := path_sum W α β hαβ T hT k fun y z => ∑ x, F x z * T x y
    have hl : ∀ (x' : Fin (k + 1) → Fin (m + 1) × Fin (m + 1)),
        ∑ x, F ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) 0)
            ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) (Fin.last (k + 1)))
          * ∏ i : Fin (k + 1), T ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) i.castSucc)
            ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) i.succ)
        = (∑ x, F x (x' (Fin.last k)) * T x (x' 0)) * ∏ i : Fin k, T (x' i.castSucc) (x' i.succ) := fun x' => by
      rw [sum_mul]
      refine sum_congr rfl fun x _ => ?_
      rw [Fin.prod_univ_succ, ← Fin.succ_last]
      simp only [Fin.cons_zero, Fin.cons_succ, Fin.castSucc_zero, Fin.castSucc_succ]
      ring
    refine (sum_congr rfl fun x' _ => hl x').trans (h.trans ?_)
    simp only [sum_mul]
    rw [sum_congr rfl fun y _ => sum_comm, sum_comm]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun z _ => ?_
    have e : ∀ f : Fin (m + 1) × Fin (m + 1) → R, ∑ y, f (hat m y) = ∑ y, f y := fun f =>
      ((Fin.revPerm.prodCongr (Equiv.refl (Fin (m + 1)))).sum_comp f)
    have hW : ent (W ^ (k + 1)) (hat m z) (hat m x)
        = ∑ y, ent (W ^ k) (hat m z) (hat m y) * ent W (hat m y) (hat m x) := by
      rw [pow_succ, ent_mul]; exact (e fun y => ent (W ^ k) (hat m z) y * ent W y (hat m x)).symm
    rw [hW, mul_sum, mul_sum]
    refine sum_congr rfl fun y _ => ?_
    rw [hT]
    linear_combination (F x z * α x * ent W (hat m y) (hat m x) * β z * ent (W ^ k) (hat m z) (hat m y)) * hαβ y

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- One full twist of antiparallel strands is `Z'²` up to factors that telescope, when `Z' = rot Z` and
`Z = rot Z'`. -/
theorem block_kernel {Z Z' : Module.End R (V R m ⊗[R] V R m)} (h : rotL hsi m Z = Z')
    (h' : rotL hsi m Z' = Z) (hg : GradeP m Z') (x y : Fin (m + 1) × Fin (m + 1)) :
    ∑ a, ∑ b, ent Z (x.1, b) (x.2, a) * ent Z (y.2, a) (y.1, b) * (Kw y.2.rev) * (Kw b)
      = (cupA hsi m x.1.rev * Kw x.2) * (capB hsi m y.1 * Kw y.2.rev) * ent (Z' * Z') (hat m y) (hat m x) := by
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  simp only [hat]
  rw [ent_mul, Fintype.sum_prod_type, mul_sum, sum_comm]
  refine sum_congr rfl fun b _ => ?_
  rw [mul_sum, ← Equiv.sum_comp Fin.revPerm]
  refine sum_congr rfl fun a _ => ?_
  rw [Fin.revPerm_apply]
  have e1 := ent_rotL hsi m Z b a x1.rev x2
  have e2 := ent_rotL hsi m Z' y2 a.rev y1 b
  rw [h, Fin.rev_rev] at e1
  rw [h', Fin.rev_rev] at e2
  by_cases hgr : (b : ℕ) + a = x1.rev + x2
  · have hK := Kw_mul_eq hsi m hgr
    have c1 := cupA_capB_rev hsi m hu hfact x1
    have c2 := cupA_mul_capB hsi m hu hfact a
    have c3 := cupA_rev' hsi m x1.rev
    have c4 := cupA_capB_rev hsi m hu hfact a.rev
    rw [Fin.rev_rev] at c3 c4
    have e3 : ent Z (x1, b) (x2, a.rev) = cupA hsi m x1 * capB hsi m a * ent Z' (b, a) (x1.rev, x2) := by
      rw [e1]
      linear_combination (-(cupA hsi m a.rev * capB hsi m a * ent Z (x1, b) (x2, a.rev))) * c1
        - ent Z (x1, b) (x2, a.rev) * c4
    rw [e2, e3, c3]
    linear_combination (cupA hsi m x1 * ent Z' (b, a) (x1.rev, x2) * capB hsi m y1
        * ent Z' (y1.rev, y2) (b, a) * (Kw y2.rev) * (Kw b)) * c2
      + ((-1) ^ m * cupA hsi m x1 * ent Z' (b, a) (x1.rev, x2) * capB hsi m y1
        * ent Z' (y1.rev, y2) (b, a) * (Kw y2.rev)) * hK
  · have e4 : ent Z' (b, a) (x1.rev, x2) = 0 := hg.ent_eq_zero m _ _ hgr
    have c1 := cupA_capB_rev hsi m hu hfact x1
    have c4 := cupA_capB_rev hsi m hu hfact a.rev
    rw [Fin.rev_rev] at c4
    have e3 : ent Z (x1, b) (x2, a.rev) = 0 := by
      rw [e4] at e1
      linear_combination (-(cupA hsi m a.rev * capB hsi m a * ent Z (x1, b) (x2, a.rev))) * c1
        - ent Z (x1, b) (x2, a.rev) * c4 - cupA hsi m x1 * capB hsi m a * e1
    rw [e3, e4]; ring

/-- The clasp kernel is the operator `X = rot(Ř²)`, up to factors that close the trace. -/
theorem clasp_kernel (x y : Fin (m + 1) × Fin (m + 1)) :
    ∑ l, ∑ r, ent (Ring.inverse Ř) (r, x.2) (l, y.2) * ent (Ring.inverse Ř) (l, y.1) (r, x.1)
        * ((Kw x.1.rev) * (Kw r.rev) * Kw y.2)
      = (-1) ^ m * (capB hsi m x.1 * Kw x.1.rev) * (cupA hsi m y.1.rev * Kw y.2)
        * ent (claspX hsi m) (hat m x) (hat m y) := by
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  simp only [hat]
  have hZ := rotL_rCheck_eq_inv hsi m hu hfact
  have hZi := rotL_rCheckInv hsi m hu hfact
  have hgZ : GradeP m Ř := gradeP_rCheck hsi m
  rw [claspX, ent_rotL, ent_mul, Fintype.sum_prod_type, Fin.rev_rev]
  simp only [mul_sum]
  rw [← Equiv.sum_comp Fin.revPerm]
  refine sum_congr rfl fun l _ => sum_congr rfl fun r _ => ?_
  rw [Fin.revPerm_apply]
  have e1 := ent_rotL hsi m Ř r x2 l.rev y2
  have e2 := ent_rotL hsi m (Ring.inverse Ř) y1 x1.rev l r
  rw [hZ, Fin.rev_rev] at e1
  rw [hZi, Fin.rev_rev] at e2
  rw [e1, e2]
  by_cases h1 : (l : ℕ) + r = y2 + x2.rev
  swap
  · rw [hgZ.ent_eq_zero m (l, r) (y2, x2.rev) h1]; ring
  by_cases h2 : (y1 : ℕ) + x1.rev = l + r
  swap
  · have h0 : ent Ř (y1, x1.rev) (l, r) = 0 := hgZ.ent_eq_zero m _ _ h2
    have c1 := cupA_capB_rev hsi m hu hfact x1
    have c2 := cupA_rev_capB hsi m hu hfact l
    have e3 : ent (Ring.inverse Ř) (l.rev, y1) (r, x1) = 0 := by
      rw [e2] at h0
      linear_combination (-(cupA hsi m l.rev * capB hsi m l * ent (Ring.inverse Ř) (l.rev, y1) (r, x1))) * c1
        - ent (Ring.inverse Ř) (l.rev, y1) (r, x1) * c2 + cupA hsi m l.rev * capB hsi m x1.rev * h0
    rw [e3]; ring
  have h3 : ((l.rev : Fin (m + 1)) : ℕ) + r.rev = x1 + y1.rev := by
    simp only [Fin.val_rev] at h2 ⊢; omega
  have k := Kw_mul_eq hsi m h3
  have c3 := cupA_mul_capB hsi m hu hfact y1.rev
  have c4 := cupA_mul_capB hsi m hu hfact x1
  have c5 := capB_rev hsi m hu hfact l
  have hs := neg_one_pow_sq (R := R) m
  have key : capB hsi m l.rev * (Kw r.rev)
      = (-1) ^ m * (cupA hsi m x1 * capB hsi m x1) * (cupA hsi m y1.rev * capB hsi m y1.rev) * capB hsi m l := by
    rw [c3, c4, c5]
    linear_combination ((-1) ^ m * capB hsi m l) * k
      - ((-1) ^ m * (Kw x1) * (Kw y1.rev) * capB hsi m l) * hs
  linear_combination (cupA hsi m x2.rev * ent Ř (l, r) (y2, x2.rev) * ent (Ring.inverse Ř) (l.rev, y1) (r, x1)
    * (Kw x1.rev) * (Kw y2)) * key

/-- The state sum of the twist knot diagram as a trace, for a chain operator `Z` with `Z' = rot Z`. -/
theorem value_twistCode (k : ℕ) (pos : Bool) :
    value (rModelOf s si hsi m) (twistCode k pos)
      = (-1) ^ m * LinearMap.trace R _ (kk s si m
        * (claspX hsi m * (if pos then Ring.inverse Ř * Ring.inverse Ř else Ř * Ř) ^ k)) := by
  set W : Module.End R (V R m ⊗[R] V R m) := if pos then Ring.inverse Ř * Ring.inverse Ř else Ř * Ř with hW
  rw [value_eq_path]
  have hT : ∀ x y, blockK (rModelOf s si hsi m) pos x y
      = (cupA hsi m x.1.rev * Kw x.2) * (capB hsi m y.1 * Kw y.2.rev) * ent W (hat m y) (hat m x) := fun x y => by
    have hK : ∀ i : Fin (m + 1), (((rModelOf s si hsi m).K i ^ (-1 : ℤ) : Rˣ) : R) = Kw i.rev := fun i => by
      rw [zpowOf_wt_rev]; exact (coe_qWtUOf_zpow s si hsi m i (-1)).trans (by rw [mul_neg_one])
    have hK1 : ∀ i : Fin (m + 1), ((rModelOf s si hsi m).K i : R) = Kw i := fun i => rfl
    simp only [blockK, hK, hK1]
    cases pos
    · rw [hW, if_neg Bool.false_ne_true, ← block_kernel hsi m hu hfact (rotL_rCheckInv hsi m hu hfact)
        (rotL_rCheck_eq_inv hsi m hu hfact) (gradeP_rCheck hsi m)]
      rfl
    · rw [hW, if_pos rfl, ← block_kernel hsi m hu hfact (rotL_rCheck_eq_inv hsi m hu hfact)
        (rotL_rCheckInv hsi m hu hfact) (gradeP_rCheckInv hsi m hu hfact)]
      rfl
  have hC : ∀ x y, claspK (rModelOf s si hsi m) x y
      = (-1) ^ m * (capB hsi m x.1 * Kw x.1.rev) * (cupA hsi m y.1.rev * Kw y.2)
        * ent (claspX hsi m) (hat m x) (hat m y) := fun x y => by
    have hK : ∀ i : Fin (m + 1), (((rModelOf s si hsi m).K i ^ (-1 : ℤ) : Rˣ) : R) = Kw i.rev := fun i => by
      rw [zpowOf_wt_rev]; exact (coe_qWtUOf_zpow s si hsi m i (-1)).trans (by rw [mul_neg_one])
    have hK1 : ∀ i : Fin (m + 1), ((rModelOf s si hsi m).K i : R) = Kw i := fun i => rfl
    simp only [claspK, hK, hK1]
    rw [← clasp_kernel hsi m hu hfact]
    rfl
  have hαβ : ∀ x : Fin (m + 1) × Fin (m + 1),
      (capB hsi m x.1 * Kw x.2.rev) * (cupA hsi m x.1.rev * Kw x.2) = 1 := fun x => by
    linear_combination (Kw x.2.rev) * (Kw x.2) * cupA_rev_capB hsi m hu hfact x.1 + Kw_rev_mul hsi m x.2
  rw [path_sum m W _ _ hαβ _ hT k (claspK (rModelOf s si hsi m)), trace_eq_sum_ent, mul_sum]
  have e : ∀ f : Fin (m + 1) × Fin (m + 1) → R, ∑ y, f (hat m y) = ∑ y, f y := fun f =>
    ((Fin.revPerm.prodCongr (Equiv.refl (Fin (m + 1)))).sum_comp f)
  rw [← e]
  refine sum_congr rfl fun x _ => ?_
  rw [ent_kk_mul hsi m, ent_mul, ← e, mul_sum, mul_sum]
  refine sum_congr rfl fun y _ => ?_
  rw [hC]
  have h1 := hαβ (hat m y)
  have h2 := cupA_rev_capB hsi m hu hfact x.1.rev
  simp only [hat, Fin.rev_rev, Prod.mk.eta] at h1 h2 ⊢
  linear_combination ((-1) ^ m * (capB hsi m x.1.rev * Kw x.1) * (cupA hsi m x.1 * Kw x.2)
      * ent (claspX hsi m) x y * ent (W ^ k) y x) * h1
    + ((-1) ^ m * (Kw x.1) * (Kw x.2) * ent (claspX hsi m) x y * ent (W ^ k) y x) * h2

end Trace

end QOU.Mass.QuantumSl2.TwistKnot
