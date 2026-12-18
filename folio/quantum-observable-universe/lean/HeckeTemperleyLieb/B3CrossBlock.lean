import HeckeTemperleyLieb.HeckeHOrder

/-!
# QOU.IwahoriHecke.B3CrossBlock — the vanishing products of departures in `H₃` over `ℤ[h]`

In `H₃ = HZ 2` (generators `a = σ₀`, `b = σ₁`, `σ² = hσ + 1`) put `Δ = aba` and `Z = 1 − Δ²`.
The departure of a signed word `u` from its classical section is
`D(u) = u − T_{π(u)}` (`dep`).

* `Z_mul_sub` : **`Z (a − b) = 0`.** The proof is two lines of the quadratic and braid relations:
  `(a − b) Δ = ba − ab` and `(ba − ab) Δ = a − b`.
* `Z` commutes with `a` and `b`, so `Z·w = Z·a^{e(w)}` for every signed word `w`, where
  `e(w)` is the signed letter count (`Z_mul_word`).
* `Z_mul_dep` : hence **`Z · D(u) = 0` whenever `e(u)` equals the length of `π(u)`.**
* `dep_Y₁ = Δ⁻¹ Z` and `dep_Y₂ = σ₀⁻¹ Δ⁻¹ Z` for `Y₁ = a⁻¹b⁻¹a⁻¹`, `Y₂ = a⁻¹a⁻¹b⁻¹a⁻¹`.
* `cross_block_vanish` : **all 32 vanishing products of PR 14068 are exactly zero**, for every
  value of `h` (not only at `q = 2, 3`). They are `D(X) D(Y) = 0 = D(Y) D(X)` for the eight
  words `X ∈ {aab⁻¹, bba⁻¹, aaab⁻¹, aaba⁻¹, aab⁻¹a, aab⁻¹b⁻¹, ab⁻¹b⁻¹a, ba⁻¹a⁻¹b}` and
  `Y ∈ {Y₁, Y₂}`.

On a semisimple specialisation `Z` acts as `0` on the two-dimensional block and `D(X)` acts
as `0` on the two one-dimensional blocks; this file proves the vanishing without semisimplicity.

-- Ref: [humphreys1990] §7.4 (Hecke algebras), [leitner2026] (PR 14068 probe).
-/

namespace QOU.IwahoriHecke.B3CrossBlock

open QOU.IwahoriHecke.PresTwBasis QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.HOrder
  QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset Polynomial Equiv

/-- `σ₀`. -/
noncomputable abbrev a : HZ 2 := pgen 2 (X : ℤ[X]) 1 0
/-- `σ₁`. -/
noncomputable abbrev b : HZ 2 := pgen 2 (X : ℤ[X]) 1 1
/-- `h`. -/
noncomputable abbrev h : HZ 2 := hh 2
/-- `σ₀⁻¹ = σ₀ − h`. -/
noncomputable abbrev ai : HZ 2 := a - h
/-- `σ₁⁻¹ = σ₁ − h`. -/
noncomputable abbrev bi : HZ 2 := b - h
/-- `Δ = σ₀σ₁σ₀`. -/
noncomputable abbrev Δ : HZ 2 := a * b * a
/-- `Z = 1 − Δ²`. -/
noncomputable abbrev Z : HZ 2 := 1 - Δ * Δ

theorem a_sq : a * a = 1 + h * a := pgen_sq 2 (by norm_num)
theorem b_sq : b * b = 1 + h * b := pgen_sq 2 (by norm_num)
theorem braid : a * b * a = b * a * b := (pres_heckeFamily 2 (X : ℤ[X]) 1).braid 0 (by norm_num)
theorem h_comm (x : HZ 2) : h * x = x * h := hh_central 2 x

theorem a_ai : a * ai = 1 := (pgen_mul_sub_hh 2 (i := 0) (by norm_num)).1
theorem ai_a : ai * a = 1 := (pgen_mul_sub_hh 2 (i := 0) (by norm_num)).2
theorem b_bi : b * bi = 1 := (pgen_mul_sub_hh 2 (i := 1) (by norm_num)).1
theorem bi_b : bi * b = 1 := (pgen_mul_sub_hh 2 (i := 1) (by norm_num)).2

theorem Δ_a : Δ * a = b * Δ := by
  show a * b * a * a = b * (a * b * a)
  calc a * b * a * a = b * a * b * a := by rw [braid]
    _ = b * (a * b * a) := by noncomm_ring

theorem Δ_b : Δ * b = a * Δ := by
  show a * b * a * b = a * (a * b * a)
  calc a * b * a * b = a * (b * a * b) := by noncomm_ring
    _ = a * (a * b * a) := by rw [← braid]

theorem Z_a : Z * a = a * Z := by
  show (1 - Δ * Δ) * a = a * (1 - Δ * Δ)
  rw [sub_mul, mul_sub, one_mul, mul_one, mul_assoc, Δ_a, ← mul_assoc, Δ_b, mul_assoc]

theorem Z_b : Z * b = b * Z := by
  show (1 - Δ * Δ) * b = b * (1 - Δ * Δ)
  rw [sub_mul, mul_sub, one_mul, mul_one, mul_assoc, Δ_b, ← mul_assoc, Δ_a, mul_assoc]

/-- Moving the central `h` to the front. -/
theorem hm (x y : HZ 2) : x * (h * y) = h * (x * y) := by
  rw [← mul_assoc, ← h_comm x, mul_assoc]

/-- `(a − b) Δ = ba − ab`. -/
theorem sub_mul_Δ : (a - b) * Δ = b * a - a * b := by
  have e1 : a * (a * b * a) = b * a + h * (a * b * a) := by
    calc a * (a * b * a) = (a * a) * b * a := by noncomm_ring
      _ = (1 + h * a) * b * a := by rw [a_sq]
      _ = b * a + h * (a * b * a) := by noncomm_ring
  have e2 : b * (a * b * a) = a * b + h * (a * b * a) := by
    calc b * (a * b * a) = b * (b * a * b) := by rw [braid]
      _ = (b * b) * a * b := by noncomm_ring
      _ = (1 + h * b) * a * b := by rw [b_sq]
      _ = a * b + h * (b * a * b) := by noncomm_ring
      _ = a * b + h * (a * b * a) := by rw [← braid]
  show (a - b) * (a * b * a) = b * a - a * b
  rw [sub_mul, e1, e2]; abel

/-- `(ba − ab) Δ = a − b`. -/
theorem sub_mul_Δ' : (b * a - a * b) * Δ = a - b := by
  have e1 : b * a * (a * b * a) = a + h * (b * a) + h * (a * b) + h * h * (a * b * a) := by
    calc b * a * (a * b * a) = b * (a * a) * b * a := by noncomm_ring
      _ = b * (1 + h * a) * b * a := by rw [a_sq]
      _ = b * b * a + b * (h * a) * b * a := by noncomm_ring
      _ = b * b * a + h * (b * a) * b * a := by rw [hm b a]
      _ = (1 + h * b) * a + h * (b * a) * b * a := by rw [b_sq]
      _ = a + h * (b * a) + h * (b * a * b * a) := by noncomm_ring
      _ = a + h * (b * a) + h * (a * b * a * a) := by
          rw [show b * a * b * a = a * b * a * a by rw [braid]]
      _ = a + h * (b * a) + h * (a * b * (a * a)) := by noncomm_ring
      _ = a + h * (b * a) + h * (a * b * (1 + h * a)) := by rw [a_sq]
      _ = a + h * (b * a) + h * (a * b) + h * (a * b * (h * a)) := by noncomm_ring
      _ = a + h * (b * a) + h * (a * b) + h * (h * (a * b * a)) := by rw [hm (a * b) a]
      _ = _ := by noncomm_ring
  have e2 : a * b * (a * b * a) = b + h * (b * a) + h * (a * b) + h * h * (a * b * a) := by
    calc a * b * (a * b * a) = a * (b * a * b) * a := by noncomm_ring
      _ = a * (a * b * a) * a := by rw [← braid]
      _ = (a * a) * b * (a * a) := by noncomm_ring
      _ = (1 + h * a) * b * (1 + h * a) := by rw [a_sq]
      _ = b + b * (h * a) + h * (a * b) + h * a * b * (h * a) := by noncomm_ring
      _ = b + h * (b * a) + h * (a * b) + h * (h * a * b * a) := by
          rw [hm b a, hm (h * a * b) a]
      _ = _ := by noncomm_ring
  show (b * a - a * b) * (a * b * a) = a - b
  rw [sub_mul, e1, e2]; abel

/-- **`(a − b) Z = 0`.** -/
theorem sub_mul_Z : (a - b) * Z = 0 := by
  show (a - b) * (1 - Δ * Δ) = 0
  rw [mul_sub, mul_one, ← mul_assoc, sub_mul_Δ, sub_mul_Δ', sub_self]

/-- **`Z (a − b) = 0`.** -/
theorem Z_mul_sub : Z * (a - b) = 0 := by
  rw [mul_sub, Z_a, Z_b, ← sub_mul]; exact sub_mul_Z

theorem Z_mul_a_eq : Z * a = Z * b := sub_eq_zero.mp (by rw [← mul_sub]; exact Z_mul_sub)

/-! ## Words -/

/-- The letter `(i, s)`: `σᵢ` for `s = true`, `σᵢ⁻¹` for `s = false`. -/
noncomputable abbrev L : Fin 2 × Bool → HZ 2 := letter 2

/-- A signed word. -/
noncomputable def word (u : List (Fin 2 × Bool)) : HZ 2 := (u.map L).prod

/-- Signed letter count. -/
def e (u : List (Fin 2 × Bool)) : ℤ := (u.map fun l => if l.2 then (1 : ℤ) else -1).sum

theorem Z_comm_pgen (i : Fin 2) : Commute Z (pgen 2 (X : ℤ[X]) 1 i) := by
  fin_cases i
  · exact Z_a
  · exact Z_b

theorem Z_comm_L (l : Fin 2 × Bool) : Commute Z (L l) := by
  obtain ⟨i, s⟩ := l
  cases s
  · exact (Z_comm_pgen i).sub_right (Commute.symm (h_comm Z))
  · exact Z_comm_pgen i

theorem Z_comm_word (u : List (Fin 2 × Bool)) : Commute Z (word u) :=
  Commute.list_prod_right _ _ fun y hy => by
    obtain ⟨l, -, rfl⟩ := List.mem_map.mp hy
    exact Z_comm_L l

/-- `σ₀` as a unit. -/
noncomputable def A : (HZ 2)ˣ := ⟨a, ai, a_ai, ai_a⟩

theorem Z_mul_L (l : Fin 2 × Bool) :
    Z * L l = Z * ((A ^ (if l.2 then (1 : ℤ) else -1) : (HZ 2)ˣ) : HZ 2) := by
  obtain ⟨i, s⟩ := l
  have hpos : Z * pgen 2 (X : ℤ[X]) 1 i = Z * a := by
    fin_cases i
    · rfl
    · exact Z_mul_a_eq.symm
  cases s
  · show Z * (pgen 2 (X : ℤ[X]) 1 i - h) = Z * ((A ^ (-1 : ℤ) : (HZ 2)ˣ) : HZ 2)
    rw [zpow_neg, zpow_one, mul_sub, hpos]
    show Z * a - Z * h = Z * (a - h)
    rw [mul_sub]
  · show Z * pgen 2 (X : ℤ[X]) 1 i = Z * ((A ^ (1 : ℤ) : (HZ 2)ˣ) : HZ 2)
    rw [zpow_one, hpos]; rfl

theorem Z_comm_A (n : ℤ) : Commute Z ((A ^ n : (HZ 2)ˣ) : HZ 2) := by
  have hA : Commute Z ((A : (HZ 2)ˣ) : HZ 2) := Z_a
  exact hA.units_zpow_right n

/-- **`Z · w = Z · σ₀^{e(w)}`** for every signed word `w`. -/
theorem Z_mul_word (u : List (Fin 2 × Bool)) :
    Z * word u = Z * ((A ^ e u : (HZ 2)ˣ) : HZ 2) := by
  induction u with
  | nil => simp [word, e]
  | cons l u ih =>
      simp only [word, e, List.map_cons, List.prod_cons, List.sum_cons] at ih ⊢
      set s : ℤ := if l.2 then 1 else -1
      set t : ℤ := (u.map fun l => if l.2 then (1 : ℤ) else -1).sum
      calc Z * (L l * (u.map L).prod) = Z * L l * (u.map L).prod := by rw [mul_assoc]
        _ = ((A ^ s : (HZ 2)ˣ) : HZ 2) * (Z * (u.map L).prod) := by
          rw [Z_mul_L, (Z_comm_A s).eq, mul_assoc]
        _ = ((A ^ s : (HZ 2)ˣ) : HZ 2) * (Z * ((A ^ t : (HZ 2)ˣ) : HZ 2)) := by rw [ih]
        _ = Z * ((A ^ (s + t) : (HZ 2)ˣ) : HZ 2) := by
          rw [← mul_assoc, ← (Z_comm_A s).eq, mul_assoc, zpow_add, Units.val_mul]

/-! ## Departures -/

/-- The permutation of a signed word. -/
def perm (u : List (Fin 2 × Bool)) : Perm (Fin 3) := (u.map fun l => adjT l.1).prod

/-- **The departure** `D(u) = u − T_{π(u)}`. -/
noncomputable def dep (u : List (Fin 2 × Bool)) : HZ 2 := word u - Tw 2 (X : ℤ[X]) 1 (perm u)

/-- A positive word is the word of its letters with sign `true`. -/
theorem word_pos (p : List (Fin 2)) :
    word (p.map fun i => (i, true)) = (p.map fun i : Fin 2 => pgen 2 (X : ℤ[X]) 1 i).prod := by
  simp [word, List.map_map, Function.comp_def, L, letter]

theorem e_pos (p : List (Fin 2)) : e (p.map fun i => (i, true)) = p.length := by
  induction p with
  | nil => simp [e]
  | cons i p ih =>
      simp only [e, List.map_cons, List.sum_cons, if_true, List.length_cons] at ih ⊢
      rw [ih]; push_cast; ring

/-- **`Z · D(u) = 0` when the signed length of `u` equals the length of `π(u)`**, witnessed by a
reduced positive word `p` for `π(u)`. -/
theorem Z_mul_dep (u : List (Fin 2 × Bool)) (p : List (Fin 2))
    (hp : p.length = ninv ((p.map adjT).prod)) (hπ : perm u = (p.map adjT).prod)
    (he : e u = p.length) : Z * dep u = 0 := by
  rw [dep, hπ, ← prod_pgen_of_reduced 2 (X : ℤ[X]) 1 p hp, ← word_pos, mul_sub, Z_mul_word,
    Z_mul_word, e_pos, he, sub_self]

theorem Z_comm_Tw (w : Perm (Fin 3)) : Commute Z (Tw 2 (X : ℤ[X]) 1 w) :=
  Commute.list_prod_right _ _ fun y hy => by
    obtain ⟨i, -, rfl⟩ := List.mem_map.mp hy
    exact Z_comm_pgen i

theorem Z_comm_dep (u : List (Fin 2 × Bool)) : Commute Z (dep u) :=
  (Z_comm_word u).sub_right (Z_comm_Tw _)

/-! ## The two `Y` words -/

/-- `Y₁ = σ₀⁻¹σ₁⁻¹σ₀⁻¹`. -/
def Y₁ : List (Fin 2 × Bool) := [(0, false), (1, false), (0, false)]
/-- `Y₂ = σ₀⁻¹σ₀⁻¹σ₁⁻¹σ₀⁻¹`. -/
def Y₂ : List (Fin 2 × Bool) := [(0, false), (0, false), (1, false), (0, false)]

theorem inv_Δ : ai * (bi * ai) * (a * b * a) = 1 := by
  calc ai * (bi * ai) * (a * b * a) = ai * bi * (ai * a) * b * a := by noncomm_ring
    _ = ai * (bi * b) * a := by rw [ai_a]; noncomm_ring
    _ = 1 := by rw [bi_b, mul_one, ai_a]

/-- **`D(Y₁) = Y₁ Z`**, i.e. `Δ⁻¹ − Δ = Δ⁻¹ (1 − Δ²)`. -/
theorem dep_Y₁ : dep Y₁ = word Y₁ * Z := by
  have hT : Tw 2 (X : ℤ[X]) 1 (perm Y₁) = a * (b * a) := by
    rw [show perm Y₁ = ([0, 1, 0].map adjT).prod by decide,
      ← prod_pgen_of_reduced 2 (X : ℤ[X]) 1 [0, 1, 0] (by decide)]
    simp
  have hW : word Y₁ = ai * (bi * ai) := by simp [word, Y₁, L, letter]
  rw [dep, hT, hW]
  show ai * (bi * ai) - a * (b * a) = ai * (bi * ai) * (1 - a * b * a * (a * b * a))
  calc ai * (bi * ai) - a * (b * a)
      = ai * (bi * ai) - ai * (bi * ai) * (a * b * a) * (a * b * a) := by
        rw [inv_Δ, one_mul]; simp only [mul_assoc]
    _ = _ := by rw [mul_sub (ai * (bi * ai)) 1, mul_one]; simp only [mul_assoc]

/-- **`D(Y₂) = Y₂ Z`**. -/
theorem dep_Y₂ : dep Y₂ = word Y₂ * Z := by
  have hT : Tw 2 (X : ℤ[X]) 1 (perm Y₂) = b * a := by
    rw [show perm Y₂ = ([1, 0].map adjT).prod by decide,
      ← prod_pgen_of_reduced 2 (X : ℤ[X]) 1 [1, 0] (by decide)]
    simp
  have hW : word Y₂ = ai * (ai * (bi * ai)) := by simp [word, Y₂, L, letter]
  have hba : ai * (a * b * a) = b * a := by
    calc ai * (a * b * a) = (ai * a) * b * a := by noncomm_ring
      _ = b * a := by rw [ai_a, one_mul]
  rw [dep, hT, hW]
  show ai * (ai * (bi * ai)) - b * a = ai * (ai * (bi * ai)) * (1 - a * b * a * (a * b * a))
  calc ai * (ai * (bi * ai)) - b * a
      = ai * (ai * (bi * ai)) - ai * (ai * (bi * ai) * (a * b * a)) * (a * b * a) := by
        rw [inv_Δ, mul_one, hba]
    _ = _ := by rw [mul_sub (ai * (ai * (bi * ai))) 1, mul_one]; simp only [mul_assoc]

/-- A departure that `Z` kills is killed by `D(Y)` on both sides when `D(Y) = Y Z`. -/
theorem vanish_of (u y : List (Fin 2 × Bool)) (hu : Z * dep u = 0) (hy : dep y = word y * Z) :
    dep u * dep y = 0 ∧ dep y * dep u = 0 := by
  constructor
  · rw [hy, (Z_comm_word y).eq.symm, ← mul_assoc, ← (Z_comm_dep u).eq, hu, zero_mul]
  · rw [hy, mul_assoc, hu, mul_zero]

/-! ## The eight `X` words -/

/-- The eight words `X` of the 32 vanishing pairs, each with a reduced positive word for `π(X)`. -/
def Xs : List (List (Fin 2 × Bool) × List (Fin 2)) :=
  [ ([(0, true), (0, true), (1, false)], [1]),
    ([(1, true), (1, true), (0, false)], [0]),
    ([(0, true), (0, true), (0, true), (1, false)], [0, 1]),
    ([(0, true), (0, true), (1, true), (0, false)], [1, 0]),
    ([(0, true), (0, true), (1, false), (0, true)], [1, 0]),
    ([(0, true), (0, true), (1, false), (1, false)], []),
    ([(0, true), (1, false), (1, false), (0, true)], []),
    ([(1, true), (0, false), (0, false), (1, true)], []) ]

theorem Xs_data : ∀ x ∈ Xs, x.2.length = ninv ((x.2.map adjT).prod) ∧
    perm x.1 = (x.2.map adjT).prod ∧ e x.1 = x.2.length := by
  decide

theorem Z_mul_dep_X : ∀ x ∈ Xs, Z * dep x.1 = 0 := fun x hx =>
  let ⟨h1, h2, h3⟩ := Xs_data x hx
  Z_mul_dep x.1 x.2 h1 h2 h3

/-- **The 32 vanishing products of PR 14068 are exactly zero over `ℤ[h]`**: for each of the
eight words `X` and each `Y ∈ {Y₁, Y₂}`, `D(X) D(Y) = 0` and `D(Y) D(X) = 0`. -/
theorem cross_block_vanish : ∀ x ∈ Xs, ∀ y ∈ [Y₁, Y₂],
    dep x.1 * dep y = 0 ∧ dep y * dep x.1 = 0 := by
  intro x hx y hy
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
  rcases hy with rfl | rfl
  · exact vanish_of _ _ (Z_mul_dep_X x hx) dep_Y₁
  · exact vanish_of _ _ (Z_mul_dep_X x hx) dep_Y₂

theorem Xs_length : Xs.length = 8 := rfl

end QOU.IwahoriHecke.B3CrossBlock
