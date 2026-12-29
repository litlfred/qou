import MathlibExt.CrossingChainsSum
import MathlibExt.GateChains
import MathlibExt.AmalgamFirstLetter
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Data.Int.Cast.Lemmas

/-!
# The volume class of a closed braid, and its additivity

A word `w` on the strands `0, …, N` presents the group `LinkGroup N w` of its closure: one generator
for each strand, and the relations that the colours after `w` are the colours before `w` (Artin,
Wirtinger). `mer N w` is the set of conjugates of the generators, the meridians, and
`volChain R N w` is the chain of Inoue and Kabaya on simplices whose vertices are meridians. A chain
is a representative of the volume class, `IsRep`, if it differs from `volChain` by relations and
boundaries.

**Theorem** (`exists_rep_join`, `exists_rep_split`). Let `w`, `w'` be joined by one crossing of any
sign. Representatives `a`, `b` for `w`, `w'` give one for the joined word of norm at most
`l1 a + l1 b`; and each representative `c` for the joined word gives representatives `a`, `b` for `w`
and `w'` with `l1 a + l1 b ≤ l1 c`. The coefficients are in any linearly ordered commutative ring.

**Why.** In the group of the joined word the strands on both sides of the joining crossing have the
same meridian, both parts close, and the volume chain is the sum of the two chains (`vol_join`). For
the second inequality, map to the amalgamated product of the two groups over that meridian, and
project each simplex to the one piece that sees four distinct vertices (`GateChains`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolumeClass

open Finsupp MathlibExt.OrbitChains MathlibExt.CrossingChains MathlibExt.GateChains
  MathlibExt.AmalgamGates Monoid
open GromovNorm (l1 l1_add_le)

instance {G : Type} [Group G] (Y : ConjSet G) : Colours G Y.Pts where
  μ y := y.1
  μ_smul _ _ := rfl
  μ_fix y := Subtype.ext (by show y.1 * y.1 * y.1⁻¹ = y.1; group)

/-- All elements of a group. -/
def full (G : Type) [Group G] : ConjSet G := ⟨Set.univ, fun _ _ _ => trivial⟩

/-- A homomorphism that maps `Y` to `Y'`, on points. -/
def mapPts {G G' : Type} [Group G] [Group G'] {Y : ConjSet G} {Y' : ConjSet G'} (φ : G →* G')
    (h : ∀ y ∈ Y.carrier, φ y ∈ Y'.carrier) (y : Y.Pts) : Y'.Pts := ⟨φ y.1, h _ y.2⟩

theorem mapPts_smul {G G' : Type} [Group G] [Group G'] {Y : ConjSet G} {Y' : ConjSet G'}
    (φ : G →* G') (h : ∀ y ∈ Y.carrier, φ y ∈ Y'.carrier) (g : G) (y : Y.Pts) :
    mapPts φ h (g • y) = φ g • mapPts φ h y :=
  Subtype.ext (by rw [ConjSet.smul_val]; simp [mapPts, ConjSet.smul_val])

theorem actW_val {G G' : Type} [Group G] [Group G'] {Y : ConjSet G} {Y' : ConjSet G'}
    (φ : G →* G') (h : ∀ y ∈ Y.carrier, φ y ∈ Y'.carrier) (w : Word) (c : ℕ → Y.Pts) :
    mapPts φ h ∘ actW G w c = actW G' w (mapPts φ h ∘ c) :=
  comp_actW _ φ (mapPts_smul φ h) (fun _ => rfl) w c

/-! ### The group of a closed braid -/

/-- The generators, one for each strand `0, …, N`; the last one is repeated. -/
def fcol (N : ℕ) (k : ℕ) : (full (FreeGroup (Fin (N + 1)))).Pts :=
  ⟨FreeGroup.of ⟨min k N, by omega⟩, trivial⟩

/-- The colours after the word are the colours before the word. -/
def rels (N : ℕ) (w : Word) : Set (FreeGroup (Fin (N + 1))) :=
  {r | ∃ k ≤ N, r = (actW (FreeGroup (Fin (N + 1))) w (fcol N) k).1 * ((fcol N k).1)⁻¹}

/-- The group of the closure of a braid word on the strands `0, …, N`. -/
abbrev LinkGroup (N : ℕ) (w : Word) : Type := PresentedGroup (rels N w)

/-- The meridian of a strand. -/
def x (N : ℕ) (w : Word) (k : ℕ) : LinkGroup N w := PresentedGroup.mk (rels N w) (fcol N k).1

/-- The meridians: all conjugates of the generators. -/
def mer (N : ℕ) (w : Word) : ConjSet (LinkGroup N w) :=
  ⟨{y | ∃ k g, y = g * x N w k * g⁻¹}, by
    rintro g _ ⟨k, h, rfl⟩; exact ⟨k, g * h, by group⟩⟩

/-- The colouring of the strands by their meridians. -/
def col (N : ℕ) (w : Word) (k : ℕ) : (mer N w).Pts := ⟨x N w k, k, 1, by group⟩

theorem col_closed (N : ℕ) (w : Word) :
    ∀ k ≤ N, actW (LinkGroup N w) w (col N w) k = col N w k := by
  intro k hk
  have h1 := congrFun (actW_val (Y' := full (LinkGroup N w)) (MonoidHom.id _)
    (fun _ _ => trivial) w (col N w)) k
  have h2 := congrFun (actW_val (Y' := full (LinkGroup N w)) (PresentedGroup.mk (rels N w))
    (fun _ _ => trivial) w (fcol N)) k
  have h3 : mapPts (Y' := full (LinkGroup N w)) (MonoidHom.id _) (fun _ _ => trivial) ∘ col N w
      = mapPts (Y' := full (LinkGroup N w)) (PresentedGroup.mk (rels N w))
        (fun _ _ => trivial) ∘ fcol N := rfl
  rw [h3, ← h2] at h1
  have h4 : PresentedGroup.mk (rels N w) ((actW (FreeGroup (Fin (N + 1))) w (fcol N) k).1
      * ((fcol N k).1)⁻¹) = 1 :=
    (QuotientGroup.eq_one_iff _).2 (Subgroup.subset_normalClosure ⟨k, hk, rfl⟩)
  rw [map_mul, map_inv, mul_inv_eq_one] at h4
  exact Subtype.ext ((congrArg Subtype.val h1).trans h4)

/-- **The universal property**: a colouring that closes comes from the group of the link. -/
theorem exists_hom {N : ℕ} {w : Word} (hw : Valid N w) {G : Type} [Group G] {Y : ConjSet G}
    {c : ℕ → Y.Pts} (hc : ∀ k ≤ N, actW G w c k = c k) :
    ∃ φ : LinkGroup N w →* G, ∀ k ≤ N, φ (x N w k) = (c k).1 := by
  let ψ : FreeGroup (Fin (N + 1)) →* G := FreeGroup.lift fun i => (c i).1
  have hψ : ∀ k ≤ N, mapPts (Y' := full G) ψ (fun _ _ => trivial) (fcol N k)
      = mapPts (Y' := full G) (MonoidHom.id G) (fun _ _ => trivial) (c k) := by
    intro k hk
    refine Subtype.ext ?_
    simp [mapPts, fcol, ψ, min_eq_left hk]
  have hr : ∀ r ∈ rels N w, ψ r = 1 := by
    rintro _ ⟨k, hk, rfl⟩
    rw [map_mul, map_inv, mul_inv_eq_one]
    have h1 := congrFun (actW_val (Y' := full G) ψ (fun _ _ => trivial) w (fcol N)) k
    have h2 := congrFun (actW_val (Y' := full G) (MonoidHom.id G) (fun _ _ => trivial) w c) k
    rw [actW_congr hw (c := mapPts (Y' := full G) ψ (fun _ _ => trivial) ∘ fcol N)
      (c' := mapPts (Y' := full G) (MonoidHom.id G) (fun _ _ => trivial) ∘ c)
      hψ k hk, ← h2] at h1
    refine (congrArg Subtype.val h1).trans ?_
    rw [Function.comp, hc k hk, ← hψ k hk]; rfl
  refine ⟨QuotientGroup.lift _ ψ fun r h => ?_, fun k hk => congrArg Subtype.val (hψ k hk)⟩
  exact Subgroup.normalClosure_le_normal (N := ψ.ker) hr h

/-! ### The volume class -/

variable (R : Type) [CommRing R]

/-- **The volume chain** of the closure of a braid word. -/
def volChain (N : ℕ) (w : Word) : C R (mer N w).Pts 4 :=
  vol R (LinkGroup N w) (col N w 0) (col N w 0) (col N w) w

variable {R}

/-- The representatives of the volume class. -/
def IsRep (N : ℕ) (w : Word) (c : C R (mer N w).Pts 4) : Prop :=
  c - volChain R N w ∈ bd R (LinkGroup N w) (mer N w).Pts 4

/-- The volume chain of a coloured closed word is the image of the volume chain of the link. -/
theorem exists_push {N : ℕ} {w : Word} (hw : Valid N w) {G : Type} [Group G] {Y : ConjSet G}
    {c : ℕ → Y.Pts} (hc : ∀ k ≤ N, actW G w c k = c k) :
    ∃ (φ : LinkGroup N w →* G) (f : (mer N w).Pts → Y.Pts), (∀ g y, f (g • y) = φ g • f y) ∧
      (∀ y, (f y).1 = φ y.1) ∧
      push R f 4 (volChain R N w) = vol R G (c 0) (c 0) c w := by
  obtain ⟨φ, hφ⟩ := exists_hom hw hc
  have hx : ∀ k, φ (x N w k) ∈ Y.carrier := by
    intro k
    have : x N w k = x N w (min k N) := by simp [x, fcol]
    rw [this, hφ _ (min_le_right _ _)]
    exact (c _).2
  have hφ' : ∀ y ∈ (mer N w).carrier, φ y ∈ Y.carrier := by
    rintro _ ⟨k, g, rfl⟩
    rw [map_mul, map_mul, map_inv]
    exact Y.conj_mem _ _ (hx k)
  have hck : ∀ k ≤ N, (mapPts φ hφ' ∘ col N w) k = c k := fun k hk => Subtype.ext (hφ k hk)
  refine ⟨φ, mapPts φ hφ', mapPts_smul φ hφ', fun _ => rfl, ?_⟩
  rw [volChain, push_vol _ φ (mapPts_smul φ hφ') (fun _ => rfl), vol, vol, Z_congr _ hw hck]
  have := hck 0 (Nat.zero_le _)
  rw [Function.comp] at this
  rw [this]

/-- **Upper bound.** Representatives for two words give one for the joined word. -/
theorem exists_rep_join [LinearOrder R] [IsStrictOrderedRing R] {N N' : ℕ} {w w' : Word}
    (hw : Valid N w) (hw' : Valid N' w') (ε : Bool) {a : C R (mer N w).Pts 4}
    {b : C R (mer N' w').Pts 4} (ha : IsRep N w a) (hb : IsRep N' w' b) :
    ∃ c : C R (mer (N + 1 + N') (join N ε w w')).Pts 4,
      IsRep (N + 1 + N') (join N ε w w') c ∧ l1 c ≤ l1 a + l1 b := by
  set W := join N ε w w'
  set c := col (N + 1 + N') W
  obtain ⟨h0, h1, h2⟩ := join_closed (G := LinkGroup (N + 1 + N') W)
    (X := (mer (N + 1 + N') W).Pts)
    (fun _ _ h => Subtype.ext h) hw (col_closed (N + 1 + N') W)
  obtain ⟨φ, f, hf, -, hfv⟩ := exists_push (R := R) hw h1
  obtain ⟨φ', f', hf', -, hfv'⟩ := exists_push (R := R) hw' h2
  refine ⟨push R f 4 a + push R f' 4 b, ?_,
    (l1_add_le _ _).trans (add_le_add (l1_push_le _ _) (l1_push_le _ _))⟩
  have e1 := push_bd f φ hf ha
  have e2 := push_bd f' φ' hf' hb
  rw [map_sub, hfv] at e1
  rw [map_sub, hfv'] at e2
  have e3 := vol_join (R := R) (ε := ε) hw hw' h0 h1 h2 (c 0) (c 0)
  have e4 := Z_base (R := R) hw' h2 (c (N + 1 + 0)) (c (N + 1 + 0)) (c 0) (c 0)
  have := Submodule.sub_mem _ (Submodule.add_mem _ (Submodule.add_mem _ e1 e2) e4) e3
  rw [IsRep]
  convert this using 1
  simp only [volChain, c]; abel

/-! ### The amalgam -/

/-- The exponent sum: the homomorphism to `ℤ` that sends each meridian to `1`. -/
theorem exists_deg {N : ℕ} {w : Word} (hw : Valid N w) :
    ∃ δ : LinkGroup N w →* Multiplicative ℤ, ∀ y ∈ (mer N w).carrier,
      δ y = Multiplicative.ofAdd 1 := by
  let c : ℕ → (full (Multiplicative ℤ)).Pts := fun _ => ⟨Multiplicative.ofAdd 1, trivial⟩
  have hc : actW (Multiplicative ℤ) w c = c := by
    clear hw
    induction w with
    | nil => rfl
    | cons l w ih =>
      have : act (Multiplicative ℤ) l c = c := by
        have hs : ∀ g : Multiplicative ℤ, ∀ y : (full (Multiplicative ℤ)).Pts, g • y = y :=
          fun g y => Subtype.ext (by rw [ConjSet.smul_val, mul_comm g, mul_inv_cancel_right])
        funext k
        simp only [act, hs]
        split_ifs <;> rfl
      rw [actW, this, ih]
  obtain ⟨δ, hδ⟩ := exists_hom hw (c := c) fun k _ => congrFun hc k
  refine ⟨δ, ?_⟩
  rintro _ ⟨k, g, rfl⟩
  have : x N w k = x N w (min k N) := by simp [x, fcol]
  rw [map_mul, map_mul, map_inv, this, hδ _ (min_le_right _ _), mul_comm (δ g),
    mul_inv_cancel_right]

variable {ι : Type} (N : ι → ℕ) (w : ι → Word) (a : ι → ℕ)

/-- The powers of the meridian of the strand `a i`. -/
abbrev pow (i : ι) : Multiplicative ℤ →* LinkGroup (N i) (w i) :=
  zpowersHom _ (x (N i) (w i) (a i))

theorem pow_one (i : ι) : pow N w a i (Multiplicative.ofAdd 1) = x (N i) (w i) (a i) := by
  simp [pow, zpowersHom_apply]

/-- The amalgamated product of link groups over one meridian of each, as a set of pieces. -/
theorem exists_pieces [Nonempty ι] (hw : ∀ i, Valid (N i) (w i)) :
    ∃ D : Pieces (fun i => LinkGroup (N i) (w i)) (PushoutI (pow N w a)),
      (∀ i, D.Y i = (mer (N i) (w i)).carrier) ∧ ∀ i, D.m i = x (N i) (w i) (a i) := by
  choose δ hδ using fun i => exists_deg (hw i)
  have hm : ∀ i, x (N i) (w i) (a i) ∈ (mer (N i) (w i)).carrier := fun i => ⟨a i, 1, by group⟩
  have hδφ : ∀ i, (δ i).comp (pow N w a i) = MonoidHom.id _ := by
    intro i
    refine MonoidHom.ext_mint ?_
    rw [MonoidHom.comp_apply, pow_one, hδ i _ (hm i)]; rfl
  have hinj : ∀ i, Function.Injective (pow N w a i) := fun i =>
    Function.LeftInverse.injective (g := δ i) fun n => DFunLike.congr_fun (hδφ i) n
  obtain ⟨ρ, ρ1, ρ2, ρ3⟩ := AmalgamFirstLetter.exists_firstLetter (pow N w a) hinj
  let deg : PushoutI (pow N w a) →* Multiplicative ℤ :=
    PushoutI.lift δ (MonoidHom.id _) hδφ
  have base_of : ∀ i n, PushoutI.of i (pow N w a i n) = PushoutI.base (pow N w a) n :=
    fun i n => PushoutI.of_apply_eq_base _ i n
  refine ⟨{
    of := fun i => PushoutI.of (φ := pow N w a) i
    of_injective := PushoutI.of_injective hinj
    Z := fun i => (pow N w a i).range
    shared := ?_
    gen := ?_
    ρ := ρ
    ρ_one := ρ1
    ρ_mul := ρ2
    ρ_or := ρ3
    Y := fun i => (mer (N i) (w i)).carrier
    conj_mem := fun i => (mer (N i) (w i)).conj_mem
    m := fun i => x (N i) (w i) (a i)
    m_mem := hm
    m_shared := fun i => ⟨_, pow_one N w a i⟩
    of_m := fun i j => by
      simpa only [pow_one] using (base_of i (Multiplicative.ofAdd 1)).trans (base_of j _).symm
    comm := ?_
    eq_m := ?_ }, fun _ => rfl, fun _ => rfl⟩
  · rintro i j _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, by rw [base_of, base_of]⟩
  · intro Q h1 h2 y
    have : ∀ y z : PushoutI (pow N w a), Q z → Q (y * z) := by
      intro y
      induction y using PushoutI.induction_on with
      | of i g => exact h2 i g
      | base h =>
        obtain ⟨i⟩ := ‹Nonempty ι›
        rw [← base_of i]; exact h2 i _
      | mul y y' hy hy' => intro z hz; rw [mul_assoc]; exact hy _ (hy' _ hz)
    simpa using this y 1 h1
  · rintro i _ ⟨n, rfl⟩
    rw [← pow_one N w a i, ← map_mul, ← map_mul, mul_comm]
  · rintro i _ ⟨n, rfl⟩ k s hs h he
    have h1 := congrArg deg he
    rw [map_mul, map_mul, map_inv, mul_comm (deg h), mul_inv_cancel_right] at h1
    simp only [deg, PushoutI.lift_of, hδ k s hs] at h1
    rw [show δ i (pow N w a i n) = n from DFunLike.congr_fun (hδφ i) n] at h1
    rw [h1, pow_one]

/-- **Lower bound.** A representative for the joined word splits, with no loss of norm. -/
theorem exists_rep_split_fin [LinearOrder R] [IsStrictOrderedRing R] (N : Fin 2 → ℕ)
    (w : Fin 2 → Word) (hw : ∀ i, Valid (N i) (w i)) (ε : Bool)
    {c : C R (mer (N 0 + 1 + N 1) (join (N 0) ε (w 0) (w 1))).Pts 4}
    (hc : IsRep (N 0 + 1 + N 1) (join (N 0) ε (w 0) (w 1)) c) :
    ∃ b : ∀ i, C R (mer (N i) (w i)).Pts 4, (∀ i, IsRep (N i) (w i) (b i)) ∧
      ∑ i, l1 (b i) ≤ l1 c := by
  obtain ⟨D, hY, hm⟩ := exists_pieces N w ![N 0, 0] hw
  set Γ := PushoutI (pow N w ![N 0, 0])
  obtain ⟨θ, hθ⟩ := D.exists_gates
  have hYc : ∀ i, Yc D i = mer (N i) (w i) := by
    intro i; simp only [Yc, hY]
  -- the inclusions of the two sets of meridians
  let j : ∀ i, (mer (N i) (w i)).Pts → (Xc D).Pts := fun i y =>
    incl D i ⟨y.1, by rw [hYc i]; exact y.2⟩
  have hj : ∀ i g y, j i (g • y) = D.of i g • j i y := fun i g y =>
    incl_smul D i g ⟨y.1, by rw [hYc i]; exact y.2⟩
  have hjm : ∀ i y, Colours.μ (j i y) = D.of i (Colours.μ y) := fun _ _ => rfl
  -- the colouring of the joined word in the amalgam
  let e : ℕ → (Xc D).Pts := fun k =>
    if k ≤ N 0 then j 0 (col (N 0) (w 0) k) else j 1 (col (N 1) (w 1) (k - (N 0 + 1)))
  have e0 : ∀ k ≤ N 0, e k = (j 0 ∘ col (N 0) (w 0)) k := fun k hk => if_pos hk
  have e1 : (fun k => e (N 0 + 1 + k)) = j 1 ∘ col (N 1) (w 1) := by
    funext k
    show (if _ then _ else _) = _
    rw [if_neg (by omega), Nat.add_sub_cancel_left]; rfl
  have h0 : e (N 0 + 1) = e (N 0) := by
    have := congrFun e1 0
    rw [add_zero] at this
    rw [this, e0 _ le_rfl]
    have := D.of_m 1 0
    rw [hm, hm] at this
    exact Subtype.ext this
  have h1 : ∀ k ≤ N 0, actW Γ (w 0) e k = e k := by
    intro k hk
    rw [actW_congr (hw 0) e0 k hk, ← comp_actW (j 0) (D.of 0) (hj 0) (hjm 0), Function.comp,
      col_closed _ _ k hk, e0 k hk]; rfl
  have h2 : ∀ k ≤ N 1, actW Γ (w 1) (fun k => e (N 0 + 1 + k)) k = e (N 0 + 1 + k) := by
    intro k hk
    rw [show e (N 0 + 1 + k) = _ from congrFun e1 k, e1,
      ← comp_actW (j 1) (D.of 1) (hj 1) (hjm 1), Function.comp, col_closed _ _ k hk]; rfl
  obtain ⟨φ, f, hf, -, hfv⟩ := exists_push (R := R) ((hw 0).join (hw 1) ε)
    (c := e) fun k _ => congrFun (actW_join (ε := ε) (hw 0) (hw 1) h0 h1 h2) k
  -- the image of `c` represents the sum of the two classes
  have key : push R f 4 c - ∑ i, push R (j i) 4 (volChain R (N i) (w i))
      ∈ bd R Γ (Xc D).Pts 4 := by
    have k1 := push_bd f φ hf hc
    rw [map_sub, hfv] at k1
    have k2 := vol_join (R := R) (G := Γ) (ε := ε) (hw 0) (hw 1) h0 h1 h2 (e 0) (e 0)
    have k3 := Z_base (R := R) (G := Γ) (hw 1) h2 (e 0) (e 0) (e (N 0 + 1 + 0)) (e (N 0 + 1 + 0))
    have v0 : push R (j 0) 4 (volChain R (N 0) (w 0)) = vol R Γ (e 0) (e 0) e (w 0) := by
      rw [volChain, push_vol (j 0) (D.of 0) (hj 0) (hjm 0), vol, vol, Z_congr _ (hw 0) e0,
        e0 0 (Nat.zero_le _)]; rfl
    have v1 : push R (j 1) 4 (volChain R (N 1) (w 1)) = vol R Γ (e (N 0 + 1 + 0))
        (e (N 0 + 1 + 0)) (fun k => e (N 0 + 1 + k)) (w 1) := by
      rw [volChain, push_vol (j 1) (D.of 1) (hj 1) (hjm 1), e1,
        show e (N 0 + 1 + 0) = _ from congrFun e1 0]; rfl
    rw [Fin.sum_univ_two, v0, v1]
    have := Submodule.add_mem _ (Submodule.add_mem _ k1 k2) k3
    convert this using 1
    abel
  -- project to the pieces
  let u : ∀ i, (Yc D i).Pts → (mer (N i) (w i)).Pts := fun i y =>
    ⟨y.1, (Set.ext_iff.1 (hY i) _).1 y.2⟩
  have hu : ∀ i (g : LinkGroup (N i) (w i)) y, u i (g • y) = MonoidHom.id _ g • u i y := fun _ _ _ => rfl
  refine ⟨fun i => push R (u i) 4 (T hθ R i 4 (push R f 4 c)), fun i => ?_,
    (Finset.sum_le_sum fun i _ => l1_push_le _ _).trans
      ((sum_l1_T_le hθ (by norm_num) _).trans (l1_push_le _ _))⟩
  let v : ∀ i, (mer (N i) (w i)).Pts → (Yc D i).Pts := fun i y =>
    ⟨y.1, by rw [hYc i]; exact y.2⟩
  have hpush : ∀ i (z : C R (mer (N i) (w i)).Pts 4),
      push R (j i) 4 z = push R (incl D i) 4 (push R (v i) 4 z) := by
    intro i z
    simp only [push, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp]; rfl
  have huv : ∀ i (z : C R (mer (N i) (w i)).Pts 4),
      push R (u i) 4 (push R (v i) 4 z) = z := by
    intro i z
    simp only [push, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp]
    exact Finsupp.mapDomain_id
  have t1 := T_bd hθ i (by norm_num) key
  have t2 : T hθ R i 4 (∑ i, push R (j i) 4 (volChain R (N i) (w i)))
      - push R (v i) 4 (volChain R (N i) (w i)) ∈ bd R (LinkGroup (N i) (w i)) (Yc D i).Pts 4 := by
    rw [map_sum, Finset.sum_eq_single i]
    · rw [hpush]; exact (T_incl hθ i (by norm_num) _).1
    · intro k _ hk
      rw [hpush]; exact (T_incl hθ k (by norm_num) _).2 i hk.symm
    · intro h; exact absurd (Finset.mem_univ i) h
  rw [map_sub] at t1
  have t3 := Submodule.add_mem _ t1 t2
  rw [sub_add_sub_cancel] at t3
  have t4 := push_bd (u i) (MonoidHom.id _) (hu i) t3
  rwa [map_sub, huv] at t4

/-- **Lower bound.** Each representative for the joined word gives representatives for the two
words with sum of norms at most its norm. -/
theorem exists_rep_split [LinearOrder R] [IsStrictOrderedRing R] {N N' : ℕ} {w w' : Word}
    (hw : Valid N w) (hw' : Valid N' w') (ε : Bool)
    {c : C R (mer (N + 1 + N') (join N ε w w')).Pts 4}
    (hc : IsRep (N + 1 + N') (join N ε w w') c) :
    ∃ (a : C R (mer N w).Pts 4) (b : C R (mer N' w').Pts 4),
      IsRep N w a ∧ IsRep N' w' b ∧ l1 a + l1 b ≤ l1 c := by
  obtain ⟨b, hb, hl⟩ := exists_rep_split_fin (R := R) ![N, N'] ![w, w']
    (by intro i; fin_cases i; exacts [hw, hw']) ε hc
  rw [Fin.sum_univ_two] at hl
  exact ⟨b 0, b 1, hb 0, hb 1, hl⟩

end MathlibExt.LinkVolumeClass
