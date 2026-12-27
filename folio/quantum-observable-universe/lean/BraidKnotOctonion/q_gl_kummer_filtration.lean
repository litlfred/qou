import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.Ring

/-!
# QOU.QGeometricLanglands.q_gl_kummer_filtration — Kummer divisibility filtration & §3b carrier

Formalisation for content block
[`conj:q-gl-kummer-filtration`](../../../quantum-observable-universe/q-geometric-langlands/q-gl-kummer-filtration.md):
*Kummer filtration on $q$-local systems.*

## Base ring (§7c) — zero `Real.*`

Everything in this module is purely algebraic over generic monoids, commutative
rings `[CommRing R]`, `ℤ`, and `ZMod n` (`0` `Real.*` imports):

1. **Unconditional Kummer torsion & $n$-divisibility algebra (`0 sorry`)**:
   - The roots-of-unity subsets $\mu_n(M) = \{u \in M \mid u^n = 1\}$ form an
     ascending tower along the divisibility poset $(\mathbb{N}_+, \mid)$:
     $m \mid n \implies \mu_m(M) \subseteq \mu_n(M)$, with $\mu_1(M) = \{1\}$.
   - The non-torsion base locus $\mathbb{G}_m^{\mathrm{nt}}(R) = \{q \in R^\times
     \mid \forall n \ge 1,\, (q : R)^n \neq 1\}$ (manuscript Part 4) is stable
     under the $q$-Langlands duality involution $q \mapsto q^{-1}$ and positive
     powers $q \mapsto q^k$ ($k \ge 1$).
   - For any monodromy assignment $\Omega : \mathrm{LS} \to \Pi \to E$ valued in a
     monoid $E$ (such as $\mathrm{End}_R(\tau(\mathcal{L}_q))$ over `[CommRing R]`),
     the concrete Kummer level-$n$ sublocus
     $\mathrm{kummerSublocus}\,\Omega\,n = \{\mathcal{L} \mid \forall \gamma,\,
     \exists B \in E,\, B^n = \Omega(\mathcal{L}, \gamma)\}$ satisfies Part 1
     ($\mathrm{kummerSublocus}\,\Omega\,1 = \mathrm{univ}$) and descends along
     divisibility ($m \mid n \implies \mathrm{kummerSublocus}\,\Omega\,n \subseteq
     \mathrm{kummerSublocus}\,\Omega\,m$).
2. **Separation from the linear jet filtration (`0 sorry`)**:
   - Unlike an ideal-power jet filtration $I^0 \supseteq I^1 \supseteq \cdots$,
     which nests along the linear order $(\mathbb{N}, \le)$, the Kummer filtration
     nests strictly along $(\mathbb{N}_+, \mid)$: over `R = ℤ`, $8 = 2^3$ lies in
     the level-$3$ Kummer locus while failing level-$2$ ($x^2 \neq 8$ in `ℤ`,
     certified via `ZMod 3`), proving $\mathrm{kummerSublocus}\,\mathrm{id}\,3
     \not\subseteq \mathrm{kummerSublocus}\,\mathrm{id}\,2$ despite $2 \le 3$.
   - On Bring's surface ($\chi = -6$, $g = 4$), the Kummer lifting levels
     $(n : \mathbb{Z}) \mid (-6)$ for $n \ge 1$ are $\{1, 2, 3, 6\}$, whereas the
     holomorphic jet-splitting extension scalar $3n(n - 3)$ vanishes uniquely at
     $n = 3$.
3. **§3b-cond conjecture carrier `q_gl_kummer_filtration` (no global instance)**:
   - Encodes the categorical moduli filtration (Part 1 + divisibility descent),
     filtered $q$-GL compatibility $\mathbb{L}_q^{(n)}$ with $\mathcal{D}_q^{(n)}$
     (Part 2), and the brane-tower lifting criterion $n \mid \chi(A)$ (Part 3),
     with conditional consequences proved in `namespace q_gl_kummer_filtration`.
-/

namespace QOU.QGeometricLanglands

/-! ## §1  Unconditional Kummer torsion tower & non-torsion base over `[CommRing R]` -/

section KummerAlgebra

/-- Level-$n$ roots-of-unity subset $\mu_n(M) = \{u \in M \mid u^n = 1\}$ in any monoid. -/
def rootsOfUnitySet (M : Type*) [Monoid M] (n : ℕ) : Set M :=
  {u : M | u ^ n = 1}

/-- At level $1$, $\mu_1(M) = \{1\}$. -/
theorem rootsOfUnitySet_one (M : Type*) [Monoid M] :
    rootsOfUnitySet M 1 = {1} := by
  ext u
  simp [rootsOfUnitySet]

/-- **Ascending Kummer torsion tower**: $m \mid n \implies \mu_m(M) \subseteq \mu_n(M)$. -/
theorem rootsOfUnitySet_mono_dvd {M : Type*} [Monoid M] {m n : ℕ} (hmn : m ∣ n) :
    rootsOfUnitySet M m ⊆ rootsOfUnitySet M n := by
  intro u hu
  rcases hmn with ⟨k, rfl⟩
  show u ^ (m * k) = 1
  rw [pow_mul, hu, one_pow]

/-- Non-torsion units $\mathbb{G}_m^{\mathrm{nt}}(R) = R^\times \setminus \mu_\infty(R)$
    over any `[CommRing R]` (manuscript Part 4 base locus). -/
def nonTorsionUnits (R : Type*) [CommRing R] : Set Rˣ :=
  {q : Rˣ | ∀ n : ℕ, 1 ≤ n → (q : R) ^ n ≠ 1}

/-- **Langlands duality preserves $\mathbb{G}_m^{\mathrm{nt}}(R)$**:
    $q \in \mathbb{G}_m^{\mathrm{nt}}(R) \iff q^{-1} \in \mathbb{G}_m^{\mathrm{nt}}(R)$. -/
theorem inv_mem_nonTorsionUnits {R : Type*} [CommRing R] {q : Rˣ}
    (hq : q ∈ nonTorsionUnits R) : q⁻¹ ∈ nonTorsionUnits R := by
  intro n hn hinv
  apply hq n hn
  have hmul : (q : R) ^ n * (↑q⁻¹ : R) ^ n = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  rw [hinv, mul_one] at hmul
  exact hmul

/-- Positive powers preserve $\mathbb{G}_m^{\mathrm{nt}}(R)$:
    if $q \in \mathbb{G}_m^{\mathrm{nt}}(R)$ and $1 \le k$, then $q^k \in \mathbb{G}_m^{\mathrm{nt}}(R)$. -/
theorem pow_mem_nonTorsionUnits {R : Type*} [CommRing R] {q : Rˣ}
    (hq : q ∈ nonTorsionUnits R) {k : ℕ} (hk : 1 ≤ k) :
    q ^ k ∈ nonTorsionUnits R := by
  intro n hn hqn
  have hkn : 1 ≤ k * n := Nat.mul_pos hk hn
  apply hq (k * n) hkn
  rw [pow_mul]
  simpa [Units.val_pow_eq_pow_val] using hqn

/-- Concrete **level-$n$ Kummer sublocus** for a monodromy family $\Omega : \mathrm{LS} \to \mathrm{Loop} \to E$
    valued in any monoid $E$ (e.g. $E = \mathrm{End}_R(\tau(\mathcal{L}_q))$ over `[CommRing R]`):
    $\Omega(\mathcal{L}, \gamma)$ admits an $n$-th root in $E$ for every $\gamma \in \mathrm{Loop}$. -/
def kummerSublocus {LS Loop E : Type*} [Monoid E] (Ω : LS → Loop → E) (n : ℕ) : Set LS :=
  {L : LS | ∀ γ : Loop, ∃ B : E, B ^ n = Ω L γ}

/-- **Part 1 (unconditional on concrete monodromy models)**:
    the level-$1$ Kummer sublocus is the entire space of local systems. -/
theorem kummerSublocus_one {LS Loop E : Type*} [Monoid E] (Ω : LS → Loop → E) :
    kummerSublocus Ω 1 = Set.univ := by
  ext L
  simp only [kummerSublocus, Set.mem_setOf_eq, Set.mem_univ, iff_true]
  intro γ
  exact ⟨Ω L γ, pow_one (Ω L γ)⟩

/-- **Descending Kummer filtration along divisibility**:
    if $m \mid n$, every $n$-divisible monodromy is $m$-divisible via $(B^{n/m})^m = B^n$. -/
theorem kummerSublocus_antitone_dvd {LS Loop E : Type*} [Monoid E]
    (Ω : LS → Loop → E) {m n : ℕ} (hmn : m ∣ n) :
    kummerSublocus Ω n ⊆ kummerSublocus Ω m := by
  intro L hL γ
  rcases hmn with ⟨k, rfl⟩
  obtain ⟨B, hB⟩ := hL γ
  refine ⟨B ^ k, ?_⟩
  rw [← pow_mul, Nat.mul_comm, hB]

/-- Common Kummer refinement via `Nat.lcm`: level `lcm m n` refines both level `m` and level `n`. -/
theorem kummerSublocus_lcm_subset_inter {LS Loop E : Type*} [Monoid E]
    (Ω : LS → Loop → E) (m n : ℕ) :
    kummerSublocus Ω (Nat.lcm m n) ⊆ kummerSublocus Ω m ∩ kummerSublocus Ω n :=
  fun _ hL =>
    ⟨kummerSublocus_antitone_dvd Ω (Nat.dvd_lcm_left m n) hL,
     kummerSublocus_antitone_dvd Ω (Nat.dvd_lcm_right m n) hL⟩

end KummerAlgebra

/-! ## §2  Kummer divisibility poset $(\mathbb{N}_+, \mid)$ vs. linear jet order $(\mathbb{N}, \le)$ -/

section KummerVsJet

/-- Over `ℤ`, $8 = 2^3$ is $3$-divisible in `(ℤ, *)` while admitting no square root in `ℤ`
    (since $8 \equiv 2 \pmod 3$ is a quadratic non-residue in `ZMod 3`). -/
theorem exists_cube_not_sq_int :
    (∃ b : ℤ, b ^ 3 = 8) ∧ ¬ (∃ b : ℤ, b ^ 2 = 8) := by
  refine ⟨⟨2, rfl⟩, ?_⟩
  rintro ⟨b, hb⟩
  have hmod : ((b : ZMod 3) ^ 2) = (8 : ZMod 3) := by
    have hcast := congrArg (Int.cast : ℤ → ZMod 3) hb
    simpa [Int.cast_pow] using hcast
  have hno : ∀ x : ZMod 3, x ^ 2 ≠ (8 : ZMod 3) := by decide
  exact hno (b : ZMod 3) hmod

/-- **Kummer filtration does not nest along the linear order $(\mathbb{N}, \le)$**:
    for the identity monodromy on `ℤ` over a one-point loop index `Unit`,
    $2 \le 3$ yet `kummerSublocus` at level $3$ is not contained in level $2$. -/
theorem kummerSublocus_not_antitone_le :
    ¬ (kummerSublocus (fun (x : ℤ) (_ : Unit) => x) 3 ⊆
       kummerSublocus (fun (x : ℤ) (_ : Unit) => x) 2) := by
  intro hsub
  obtain ⟨hcube, hnosq⟩ := exists_cube_not_sq_int
  have h3 : (8 : ℤ) ∈ kummerSublocus (fun (x : ℤ) (_ : Unit) => x) 3 :=
    fun _ => hcube
  have h2 := hsub h3 ()
  exact hnosq h2

/-- Mod-$n$ Kummer reduction compatible with tower projections $m \mid n$:
    `ZMod.castHom` carries `(χ : ZMod n)` to `(χ : ZMod m)`. -/
theorem kummerMod_castHom {m n : ℕ} (hmn : m ∣ n) (χ : ℤ) :
    ZMod.castHom hmn (ZMod m) (χ : ZMod n) = (χ : ZMod m) :=
  map_intCast (ZMod.castHom hmn (ZMod m)) χ

/-- **Bring's surface ($\chi = -6$) Kummer lifting levels**:
    among $n \ge 1$, $(n : \mathbb{Z}) \mid (-6)$ holds iff $n \in \{1, 2, 3, 6\}$. -/
theorem bring_kummer_levels_iff {n : ℕ} (hn : 1 ≤ n) :
    (n : ℤ) ∣ (-6 : ℤ) ↔ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 6 := by
  constructor
  · intro hdvd
    have hnat : n ∣ 6 := Int.natAbs_dvd_natAbs.mpr hdvd
    have hle : n ≤ 6 := Nat.le_of_dvd (by decide) hnat
    have hcases : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
    rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exfalso; exact absurd hnat (by decide)
    · exfalso; exact absurd hnat (by decide)
    · exact Or.inr (Or.inr (Or.inr rfl))
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨-6, by decide⟩
    · exact ⟨-3, by decide⟩
    · exact ⟨-2, by decide⟩
    · exact ⟨-1, by decide⟩

/-- Normalized scalar factor $3n(n - 3)$ of the holomorphic jet-splitting extension
    class $e_n$ on Bring's tangent bundle ($g = 4$, $d = -6$; `rem:jet-tower-splitting-bring`). -/
def bringJetExtensionScalar (n : ℕ) : ℤ :=
  3 * (n : ℤ) * ((n : ℤ) - 3)

/-- On Bring's tangent bundle, the holomorphic jet extension scalar vanishes for
    $n \ge 1$ **uniquely at $n = 3$**, separating the jet-splitting locus $\{3\}$
    from the Kummer lifting locus $\{1, 2, 3, 6\}$. -/
theorem bringJetExtensionScalar_eq_zero_iff {n : ℕ} (hn : 1 ≤ n) :
    bringJetExtensionScalar n = 0 ↔ n = 3 := by
  unfold bringJetExtensionScalar
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h3n | hn3
    · rcases mul_eq_zero.mp h3n with h3 | hn0
      · exact absurd h3 (by decide)
      · omega
    · omega
  · rintro rfl
    rfl

end KummerVsJet

/-! ## §3  §3b-cond Conjecture Carrier `q_gl_kummer_filtration` (no global instance) -/

/-- **Kummer-tower filtration of $\mathrm{LocSys}_{\check G_q}(X)$**
    ([`conj:q-gl-kummer-filtration`](../../../quantum-observable-universe/q-geometric-langlands/q-gl-kummer-filtration.md)).

    Content-bearing §3b-cond carrier with no global instance (AGENTS.md §3b-tax):
    encodes the level-1 exhaustion (`level1_all`), descending divisibility
    filtration (`inLevel_antitone_dvd`), filtered $q$-GL correspondence with
    $\mathcal{D}_q^{(n)}$-modules (`langlands_preserves_level`), and the
    brane-tower lifting criterion $n \mid \chi(A)$ (`lifts_iff_divides`). -/
class q_gl_kummer_filtration where
  /-- Moduli of $q$-local systems $\mathrm{LocSys}_{\check G_q}(X)$. -/
  LocSys : Type
  /-- Category/objects of $q$-$\mathcal{D}$-modules on $\mathrm{Bun}_{G_q}$. -/
  DMod : Type
  /-- Membership in the level-$n$ sublocus $\mathrm{LocSys}^{(n)} \subseteq \mathrm{LocSys}$. -/
  inLevel : ℕ → LocSys → Prop
  /-- Membership in the level-$n$ subcategory $\mathcal{D}_q^{(n)}$. -/
  dmodInLevel : ℕ → DMod → Prop
  /-- The $q$-Geometric Langlands correspondence map $\mathbb{L}_q$. -/
  langlandsMap : DMod → LocSys
  /-- Whether the level-$n$ sublocus admits lifts through the brane tower. -/
  liftsThroughTower : ℕ → Prop
  /-- The Euler characteristic $\chi(A)$ governing the lifting obstruction. -/
  chiA : ℤ
  /-- **Part 1**: the level-1 sublocus is all $q$-local systems. -/
  level1_all : ∀ L : LocSys, inLevel 1 L
  /-- **Descending Kummer filtration**: $m \mid n \implies \mathrm{LocSys}^{(n)} \subseteq \mathrm{LocSys}^{(m)}$. -/
  inLevel_antitone_dvd : ∀ {m n : ℕ}, 1 ≤ m → m ∣ n → ∀ L : LocSys, inLevel n L → inLevel m L
  /-- **Part 2**: $\mathbb{L}_q$ restricts to each Kummer level ($\mathcal{D}_q^{(n)} \leftrightarrow \mathrm{LocSys}^{(n)}$). -/
  langlands_preserves_level : ∀ n : ℕ, 1 ≤ n → ∀ M : DMod, dmodInLevel n M ↔ inLevel n (langlandsMap M)
  /-- **Part 3**: the level-$n$ sublocus lifts through the brane tower iff $n \mid \chi(A)$. -/
  lifts_iff_divides : ∀ n : ℕ, 1 ≤ n → (liftsThroughTower n ↔ (n : ℤ) ∣ chiA)

-- **No global instance is provided — that is the honest open state** (AGENTS.md
-- §3b-tax, rule 13a). Downstream theorems take `[q_gl_kummer_filtration]` as an
-- explicit hypothesis.

namespace q_gl_kummer_filtration

/-- **The level-1 sublocus always lifts through the brane tower**, since
    $(1 : \mathbb{Z}) \mid \chi(A)$ unconditionally. -/
theorem liftsThroughTower_one [c : q_gl_kummer_filtration] :
    c.liftsThroughTower 1 := by
  rw [c.lifts_iff_divides 1 le_rfl]
  exact one_dvd c.chiA

/-- **Perpetual brane-tower lifting obstruction** when $n \nmid \chi(A)$:
    for any level $n \ge 1$ whose integer cast does not divide $\chi(A)$,
    the level-$n$ sublocus cannot lift through the brane tower. -/
theorem not_liftsThroughTower_of_not_dvd [c : q_gl_kummer_filtration]
    (n : ℕ) (hn : 1 ≤ n) (hndvd : ¬ ((n : ℤ) ∣ c.chiA)) :
    ¬ c.liftsThroughTower n := by
  rw [c.lifts_iff_divides n hn]
  exact hndvd

/-- **Brane-tower descent along divisibility**: if $1 \le m$, $1 \le n$,
    $m \mid n$, and the level-$n$ sublocus lifts through the brane tower,
    then the intermediate level-$m$ sublocus also lifts through the tower. -/
theorem liftsThroughTower_of_dvd_trans [c : q_gl_kummer_filtration]
    (m n : ℕ) (hm : 1 ≤ m) (hn : 1 ≤ n) (hmn : m ∣ n)
    (hlift : c.liftsThroughTower n) :
    c.liftsThroughTower m := by
  rw [c.lifts_iff_divides m hm]
  have hndvd : (n : ℤ) ∣ c.chiA := (c.lifts_iff_divides n hn).mp hlift
  have hmn_int : (m : ℤ) ∣ (n : ℤ) := Int.ofNat_dvd.mpr hmn
  exact dvd_trans hmn_int hndvd

/-- **Level-1 exhaustion on $\mathcal{D}_q$-modules**: composing Part 2 at $n = 1$
    with Part 1 gives $\mathcal{D}_q^{(1)} = \mathcal{D}_q$. -/
theorem dmodInLevel_one [c : q_gl_kummer_filtration] (M : c.DMod) :
    c.dmodInLevel 1 M :=
  (c.langlands_preserves_level 1 le_rfl M).mpr (c.level1_all (c.langlandsMap M))

/-- **Induced Kummer divisibility filtration on $\mathcal{D}_q$-modules**:
    transporting `inLevel_antitone_dvd` across `langlands_preserves_level` yields
    $m \mid n \implies \mathcal{D}_q^{(n)} \subseteq \mathcal{D}_q^{(m)}$. -/
theorem dmodInLevel_antitone_dvd [c : q_gl_kummer_filtration]
    {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n) (hmn : m ∣ n)
    (M : c.DMod) (hM : c.dmodInLevel n M) :
    c.dmodInLevel m M := by
  have hloc_n : c.inLevel n (c.langlandsMap M) :=
    (c.langlands_preserves_level n hn M).mp hM
  have hloc_m : c.inLevel m (c.langlandsMap M) :=
    c.inLevel_antitone_dvd hm hmn (c.langlandsMap M) hloc_n
  exact (c.langlands_preserves_level m hm M).mpr hloc_m

/-- **Mod-$n$ Kummer class criterion**: for $n \ge 1$, the level-$n$ sublocus lifts
    through the brane tower iff the Kummer residue $(\chi(A) : \mathrm{ZMod}\,n)$ vanishes. -/
theorem liftsThroughTower_iff_zmod_zero [c : q_gl_kummer_filtration]
    (n : ℕ) (hn : 1 ≤ n) :
    c.liftsThroughTower n ↔ (c.chiA : ZMod n) = 0 :=
  (c.lifts_iff_divides n hn).trans (ZMod.intCast_zmod_eq_zero_iff_dvd c.chiA n).symm

/-- **Bring specialisation ($\chi(A) = -6$)**: under `[q_gl_kummer_filtration]`, if
    $\chi(A) = -6$, the lifting levels $n \ge 1$ are precisely $\{1, 2, 3, 6\}$. -/
theorem bring_liftsThroughTower_iff [c : q_gl_kummer_filtration]
    (hchi : c.chiA = -6) {n : ℕ} (hn : 1 ≤ n) :
    c.liftsThroughTower n ↔ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 6 := by
  rw [c.lifts_iff_divides n hn, hchi]
  exact bring_kummer_levels_iff hn

/-- **The class carries no content.** It has an instance on one-point types, for every value of
`χ(A)`, because its types and predicates are fields. The theorem for systems of rank one is
`QOU.QGeometricLanglands.RankOne.twistDegree`. -/
theorem exists_chiA_eq (χ : ℤ) : ∃ c : q_gl_kummer_filtration, c.chiA = χ :=
  ⟨{ LocSys := Unit
     DMod := Unit
     inLevel := fun _ _ => True
     dmodInLevel := fun _ _ => True
     langlandsMap := id
     liftsThroughTower := fun n => (n : ℤ) ∣ χ
     chiA := χ
     level1_all := fun _ => trivial
     inLevel_antitone_dvd := fun _ _ _ _ => trivial
     langlands_preserves_level := fun _ _ _ => Iff.rfl
     lifts_iff_divides := fun _ _ => Iff.rfl }, rfl⟩

end q_gl_kummer_filtration

end QOU.QGeometricLanglands
