import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

set_option autoImplicit false

/-!
# Furey, *Algebraic Roadmap* I–III: the operator core over a generic commutative ring

Ring-first infrastructure for `T2FureyRoadmapNetwork`, `T2FureyRoadmapCliff10` and
`T2FureySuperalgebra`.

**The algebra.** `A = ℂ ⊗ ℍ ⊗ 𝕆` (Furey, 2312.12377 §IV B) is realified: a vector is
`x : Fin 64 → R` with index `j = c·32 + μ·8 + ν`, where `c ∈ {0,1}` is the real/imaginary
slot of `ℂ = R ⊕ R ι`, `μ ∈ {0..3}` the quaternion unit `ε_μ` and `ν ∈ {0..7}` the octonion
unit `e_ν`. `R` is an arbitrary commutative ring standing in for `ℝ`; the complex unit `ι`
is the operator `Ci` (`ι(x₀ + ι x₁) = −x₁ + ι x₀`) and complex conjugation is `Kc`.
No `Matrix`, no `Field`, no division.

**Octonion table.** `otab a b = (k, s)` means `e_a e_b = (−1)^s e_k`; it is Furey's table
`e_i e_j = −δ_ij + f_ijk e_k`, `f_ijk = 1` on `{124, 235, 346, 457, 561, 672, 713}`
(checked: `otab_fano`), which is also the corpus (Baez) table `e_a e_{a+1} = e_{a+3}`.
`qtab` is `ε₁ε₂ = ε₃` cyclic.

**Operators.** Every multiplication operator by a basis unit (`L_{e_a}`, `R_{e_a}`, `L_{ε_m}`,
`R_{ε_m}`, `ι`, complex conjugation) is a *signed permutation* of the 64 coordinates; we store
one as a list `SP` of `(source index, sign)` and act by `(act m x)_j = ± x_{src j}`
(`act`). Composition `comp` is exact (`act_comp`, no hypotheses). Integer linear combinations
`LC` of signed permutations are evaluated by `evalLC`; two combinations are equal as operators
over every `R` as soon as their integer coordinate rows agree (`evalLC_eq_of_lcEq`, a
reflection lemma: the check `lcEq` is a `Bool` computed by the kernel).

**Main generic results.**
* `faithful`: a left-multiplication-type operator (commuting with `R_{ε₁}`) that kills the
  semi-spinor space `Ψ_L = {x | R_{ε₃} x = ι x}` satisfies `2X = 0`. This is why Furey's
  invariance conditions "`ℓ^* Ψ_L = ℓ Ψ_L ∀Ψ_L`" are well posed on the left multiplication
  algebra.
* `fixed_iff`: for a family `b` of operators and a conjugation `σ = U(·)U⁻¹`, the real
  combinations `ℓ = Σ r_k b_k` with `σℓ = ℓ` on `Ψ_L` are exactly the solutions of an explicit
  integer linear system, provided a kernel-checked certificate (`checkA`, `checkB`, `checkC`)
  and `2` regular in `R`.
-/

namespace QOU.PreTranscription.T2FureyRoadmapCore

/-! ## 1. Tables and signed permutations -/

/-- Furey's octonion table: `otab[a][b] = (k, s)` iff `e_a e_b = (−1)^s e_k`. -/
def otab : List (List (Nat × Bool)) :=
  [[(0, false), (1, false), (2, false), (3, false), (4, false), (5, false), (6, false), (7, false)],
   [(1, false), (0, true), (4, false), (7, false), (2, true), (6, false), (5, true), (3, true)],
   [(2, false), (4, true), (0, true), (5, false), (1, false), (3, true), (7, false), (6, true)],
   [(3, false), (7, true), (5, true), (0, true), (6, false), (2, false), (4, true), (1, false)],
   [(4, false), (2, false), (1, true), (6, true), (0, true), (7, false), (3, false), (5, true)],
   [(5, false), (6, true), (3, false), (2, true), (7, true), (0, true), (1, false), (4, false)],
   [(6, false), (5, false), (7, true), (4, false), (3, true), (1, true), (0, true), (2, false)],
   [(7, false), (3, false), (6, false), (1, true), (5, false), (4, true), (2, true), (0, true)]]

/-- Quaternion table, `ε₁ε₂ = ε₃` cyclic. -/
def qtab : List (List (Nat × Bool)) :=
  [[(0, false), (1, false), (2, false), (3, false)],
   [(1, false), (0, true), (3, false), (2, true)],
   [(2, false), (3, true), (0, true), (1, false)],
   [(3, false), (2, false), (1, true), (0, true)]]

def tget (t : List (List (Nat × Bool))) (a b : Nat) : Nat × Bool := (t.getD a []).getD b (0, false)

/-- **Furey's Fano lines** (2312.12377 §IV B): `e_i e_j = +e_k` for
`ijk ∈ {124, 235, 346, 457, 561, 672, 713}`, `e_i² = −1`, and anticommutation of distinct
imaginary units. -/
theorem otab_fano :
    [(1,2,4),(2,3,5),(3,4,6),(4,5,7),(5,6,1),(6,7,2),(7,1,3)].all
      (fun t => tget otab t.1 t.2.1 == (t.2.2, false) && tget otab t.2.1 t.1 == (t.2.2, true))
      = true ∧
    (List.range 7).all (fun a => tget otab (a+1) (a+1) == (0, true)) = true := by decide +kernel

/-- Signed permutation of the 64 coordinates, packed into one natural number: entry `j` is
the 7-bit digit `(m / 128^j) % 128 = src + 64·sign` (kernel-cheap: GMP arithmetic). -/
abbrev SP := Nat
/-- Integer linear combination of signed permutations. -/
abbrev LC := List (Int × SP)

def dec (c : Nat) : Nat × Bool := (c % 64, (c / 64) % 2 == 1)
def enc (e : Nat × Bool) : Nat := e.1 % 64 + (if e.2 then 64 else 0)
def packL : List Nat → Nat
  | [] => 0
  | e :: l => e + 128 * packL l

/-- entry `j` of a signed permutation: `(source, sign)`. -/
def get (m : SP) (j : Nat) : Nat × Bool := dec ((m / 128 ^ j) % 128)
def mkSP (f : Nat → Nat × Bool) : SP := packL ((List.range 64).map fun j => enc (f j))

theorem get_fst_lt (m : SP) (j : Nat) : (get m j).1 < 64 := Nat.mod_lt _ (by norm_num)

theorem enc_lt (e : Nat × Bool) : enc e < 128 := by
  unfold enc; have := Nat.mod_lt e.1 (show 64 > 0 by norm_num); split_ifs <;> omega

theorem dec_enc (e : Nat × Bool) : dec (enc e) = (e.1 % 64, e.2) := by
  unfold dec enc
  have h := Nat.mod_lt e.1 (show 64 > 0 by norm_num)
  cases e.2 <;> simp

theorem get_packL (l : List Nat) (hl : ∀ e ∈ l, e < 128) (j : Nat) :
    get (packL l) j = dec (l.getD j 0) := by
  induction l generalizing j with
  | nil => simp [get, packL, dec]
  | cons e l ih =>
    have he := hl e List.mem_cons_self
    cases j with
    | zero =>
      simp only [get, packL, pow_zero, Nat.div_one, List.getD_cons_zero]
      rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt he]
    | succ j =>
      have := ih (fun e' he' => hl e' (List.mem_cons_of_mem _ he')) j
      rw [List.getD_cons_succ, ← this]
      have h1 : (e + 128 * packL l) / 128 = packL l := by omega
      simp only [get, packL]
      rw [pow_succ, mul_comm (128 ^ j) 128, ← Nat.div_div_eq_div_mul, h1]

theorem get_mkSP (f : Nat → Nat × Bool) {j : Nat} (h : j < 64) :
    get (mkSP f) j = ((f j).1 % 64, (f j).2) := by
  unfold mkSP
  rw [get_packL]
  · simp [List.getD_eq_getElem?_getD, List.getElem?_range h, dec_enc]
  · intro e he; simp at he; obtain ⟨a, _, rfl⟩ := he; exact enc_lt _

/-- Composition: `act (comp m n) = act m ∘ act n`. -/
def comp (m n : SP) : SP := mkSP fun j =>
  let a := get m j; let b := get n a.1; (b.1, xor a.2 b.2)

theorem get_comp (m n : SP) {j : Nat} (h : j < 64) :
    get (comp m n) j = ((get n (get m j).1).1, xor (get m j).2 (get n (get m j).1).2) := by
  unfold comp; rw [get_mkSP _ h, Nat.mod_eq_of_lt (get_fst_lt _ _)]

/-- source of output index `k` for left multiplication by unit `a` in a table of size `n`. -/
def srcL (t : List (List (Nat × Bool))) (n a k : Nat) : Nat × Bool :=
  match (List.range n).find? (fun m => (tget t a m).1 == k) with
  | some m => (m, (tget t a m).2)
  | none => (0, false)

/-- source of output index `k` for right multiplication by unit `a`. -/
def srcR (t : List (List (Nat × Bool))) (n a k : Nat) : Nat × Bool :=
  match (List.range n).find? (fun m => (tget t m a).1 == k) with
  | some m => (m, (tget t m a).2)
  | none => (0, false)

/-! ### Literal generator tables (kernel-cheap); `*_spec` below derive them from the tables -/

def loTab : List SP :=
  [360512728276077569867604343921138091315588746078401914703448545690688468281181932333655428464883658285454781626271276797586757581308032,
   337777179401992732572747267082016941993910871294059983195629972708114733141857891246149694569802365252292609279960789871069133595017281,
   357717350621604613514718430949219691564644862373353641957545034668678431738769368240066018147433651530952404298514083853108693853798978,
   689794120042999472281480363026499271462165184205473874032283450277270510692962753469126530188417873945185569953774046930819395373581251,
   351884862588036849491970473816402080821383379120905670490253060849853857003540210849838875415883158443217930694208172645837784800584004,
   709512483208545221814376840401961714917319128123387599325713881268811990081869962066131942331045617334840010940762743130737373072114501,
   695272388798827206451610134544211211837403518937231090317001339891919877327625257562449621400987031641519084432410924286241720114471622,
   320586114065583500833211446926703043633447435126127814729342253380971718285735613932730046369470863563573685542534364332313787438834119]

def roTab : List SP :=
  [360512728276077569867604343921138091315588746078401914703448545690688468281181932333655428464883658285454781626271276797586757581308032,
   704013745886459293795149812385200639217457224364817434650437740745299068295638605195467293369238896585259519865529013765796600905531457,
   718319505714565441259149784273302103308268391623714731751028419514740894401660993367508468286520157424332931891854854104294145057104450,
   329191617023226414845599143025617141775667264445100671176245786659733294522051009396549951802701123571509074542000750808626784854172611,
   712442830975844506422268759186920313819959313599728401339343041718622624147876729945247038232928615339010545346618157279114002858787140,
   343254081929166300169462922344864705864729077606104451587320508557681747535904645893166586724074595269910659089848887916162919979606853,
   331875379957084244625723068719224885976186716531580876224560556780781268465104547808094299897485712056946074874829345094642088816001734,
   323447337241243395842761466811884166268006391009493107318832939068762220904124525760459090110091461464612489531484116081491345777197511]

def lqTab : List SP :=
  [360512728276077569867604343921138091315588746078401914703448545690688468281181932333655428464883658285454781626271276797586757581308032,
   314727611785015724848379906433381294417335986050226866452118733736273977002957941699435495862363654115186700653975490452177682884109512,
   635223427222448673023549802636863089067435019053573912788320553067956499716913771219537202140139088305857247232057122017069681582844112,
   223157378802892017018839351725230132478827064839927053040177094709386361531464878017600747696332004145447920782521485331139007635434712]

def rqTab : List SP :=
  [360512728276077569867604343921138091315588746078401914703448545690688468281181932333655428464883658285454781626271276797586757581308032,
   681008543713510525667527817152893139532709448992740731987013210954604653751749086597463244212995031801055447858437896721321449835635912,
   268942495293953867121232840565169121936141433447127697224313429342443208164477760469544125748868184661303742790209804322855637145135312,
   223157378802892022102008403077412254494747187503859403069289741216568976335109743869566075736971530104132678019906396756209285121617112]

def Ci : SP := 177372262311830164374861337209199940927269663070573742034096684479845898624053284581337347796306527693185686060015902777149545061593312

def Kc : SP := 726793660204572380853090357345014392092226912094058260042152268112414365940006888648059905289413571195105873008617676727566473118122112

def idSP : SP := 360512728276077569867604343921138091315588746078401914703448545690688468281181932333655428464883658285454781626271276797586757581308032

def negSP : SP := 726793660204572380853090357345014392092226912094058260042152268112427952054862775584649343785205455103476839758562894023934903283916992

/-- `L_{e_a}`: left multiplication by the octonion unit `e_a` (`a = 0` is the identity). -/
def Lo (a : Nat) : SP := loTab.getD a idSP
/-- `R_{e_a}`: right multiplication by the octonion unit `e_a`. -/
def Ro (a : Nat) : SP := roTab.getD a idSP
/-- `L_{ε_a}`: left multiplication by the quaternion unit `ε_a`. -/
def Lq (a : Nat) : SP := lqTab.getD a idSP
/-- `R_{ε_a}`: right multiplication by the quaternion unit `ε_a`. -/
def Rq (a : Nat) : SP := rqTab.getD a idSP

/-- **The literal tables are the multiplication tables.** Entry `j = c·32 + μ·8 + ν` of `L_{e_a}`
is the source `(c, μ, n)` with `e_a e_n = ± e_ν`, etc.; `ι(x₀ + ιx₁) = −x₁ + ιx₀`;
complex conjugation negates the imaginary slot. -/
theorem Lo_spec : (List.range 7).all (fun a => Lo (a + 1) == mkSP fun j =>
    let e := srcL otab 8 (a + 1) (j % 8); (j - j % 8 + e.1, e.2)) = true := by decide +kernel
theorem Ro_spec : (List.range 7).all (fun a => Ro (a + 1) == mkSP fun j =>
    let e := srcR otab 8 (a + 1) (j % 8); (j - j % 8 + e.1, e.2)) = true := by decide +kernel
theorem Lq_spec : (List.range 3).all (fun a => Lq (a + 1) == mkSP fun j =>
    let e := srcL qtab 4 (a + 1) ((j / 8) % 4); ((j / 32) * 32 + e.1 * 8 + j % 8, e.2)) = true := by
  decide +kernel
theorem Rq_spec : (List.range 3).all (fun a => Rq (a + 1) == mkSP fun j =>
    let e := srcR qtab 4 (a + 1) ((j / 8) % 4); ((j / 32) * 32 + e.1 * 8 + j % 8, e.2)) = true := by
  decide +kernel
theorem Ci_spec : Ci = mkSP fun j => if j < 32 then (j + 32, true) else (j - 32, false) := by
  decide +kernel
theorem Kc_spec : Kc = mkSP fun j => if j < 32 then (j, false) else (j, true) := by decide +kernel
theorem idSP_spec : idSP = mkSP fun j => (j, false) := by decide +kernel
theorem negSP_spec : negSP = mkSP fun j => (j, true) := by decide +kernel


def cprod : List SP → SP
  | [] => idSP
  | [m] => m
  | m :: ms => comp m (cprod ms)

/-! ## 2. Semantics over a commutative ring -/

section Sem
variable {R : Type*} [CommRing R]

abbrev V (R : Type*) := Fin 64 → R

def sg (b : Bool) : R := if b then -1 else 1

theorem sg_xor (a b : Bool) : (sg (xor a b) : R) = sg a * sg b := by
  cases a <;> cases b <;> simp [sg]

def fin64 (n : Nat) : Fin 64 := ⟨n % 64, Nat.mod_lt _ (by norm_num)⟩

/-- the action of a signed permutation. -/
def act (m : SP) (x : V R) : V R := fun j => sg (get m j.val).2 * x (fin64 (get m j.val).1)

theorem act_comp (m n : SP) (x : V R) : act (comp m n) x = act m (act n x) := by
  funext j
  simp only [act, get_comp m n j.isLt, fin64, Nat.mod_eq_of_lt (get_fst_lt _ _), sg_xor]
  ring

theorem act_add (m : SP) (x y : V R) : act m (x + y) = act m x + act m y := by
  funext j; simp [act, mul_add]

theorem act_smul (m : SP) (c : R) (x : V R) : act m (c • x) = c • act m x := by
  funext j; simp [act]; ring

theorem act_neg (m : SP) (x : V R) : act m (-x) = -act m x := by
  funext j; simp [act]

theorem act_sub (m : SP) (x y : V R) : act m (x - y) = act m x - act m y := by
  funext j; simp [act, mul_sub]

theorem act_zero (m : SP) : act m (0 : V R) = 0 := by
  funext j; simp [act]

theorem act_negSP (x : V R) : act negSP x = -x := by
  funext j; rw [negSP_spec]; simp [act, get_mkSP _ j.isLt, sg, fin64, Nat.mod_eq_of_lt j.isLt]

theorem act_idSP (x : V R) : act idSP x = x := by
  funext j; rw [idSP_spec]; simp [act, get_mkSP _ j.isLt, sg, fin64, Nat.mod_eq_of_lt j.isLt]

/-- if `comp m n = negSP` then `m ∘ n = −1`. -/
theorem act_act_of_comp_neg {m n : SP} (h : comp m n = negSP) (x : V R) :
    act m (act n x) = -x := by rw [← act_comp, h, act_negSP]

theorem act_act_of_comp_id {m n : SP} (h : comp m n = idSP) (x : V R) :
    act m (act n x) = x := by rw [← act_comp, h, act_idSP]

theorem act_comm_of {m n : SP} (h : comp m n = comp n m) (x : V R) :
    act m (act n x) = act n (act m x) := by rw [← act_comp, h, act_comp]

theorem act_anti_of {m n : SP} (h : comp m n = comp negSP (comp n m)) (x : V R) :
    act m (act n x) = -act n (act m x) := by
  rw [← act_comp, h, act_comp, act_comp, act_negSP]

/-- evaluation of an integer combination of signed permutations. -/
def evalLC : LC → V R → V R
  | [], _ => 0
  | t :: l, x => (t.1 : R) • act t.2 x + evalLC l x

theorem evalLC_add (lc : LC) (x y : V R) : evalLC lc (x + y) = evalLC lc x + evalLC lc y := by
  induction lc with
  | nil => simp [evalLC]
  | cons t l ih =>
    simp only [evalLC, act_add, ih]; funext j; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

theorem evalLC_smul (lc : LC) (c : R) (x : V R) : evalLC lc (c • x) = c • evalLC lc x := by
  induction lc with
  | nil => funext j; simp [evalLC]
  | cons t l ih =>
    simp only [evalLC, act_smul, ih]; funext j; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

theorem evalLC_append (A B : LC) (x : V R) : evalLC (A ++ B) x = evalLC A x + evalLC B x := by
  induction A with
  | nil => simp [evalLC]
  | cons t l ih => simp only [List.cons_append, evalLC, ih]; abel

/-! ### Rows: the integer coordinates of an `LC` -/

def rowOf (lc : LC) (j : Nat) : List (Nat × Int) :=
  lc.map fun t => let e := get t.2 j; (e.1 % 64, if e.2 then -t.1 else t.1)

def coeffAt (row : List (Nat × Int)) (p : Nat) : Int :=
  (row.map fun e => if e.1 = p then e.2 else 0).sum

theorem evalLC_eq_sum (lc : LC) (x : V R) (j : Fin 64) :
    evalLC lc x j = ∑ p : Fin 64, (coeffAt (rowOf lc j.val) p.val : R) * x p := by
  induction lc with
  | nil => simp [evalLC, rowOf, coeffAt]
  | cons t l ih =>
    simp only [evalLC, Pi.add_apply, Pi.smul_apply, smul_eq_mul, ih, rowOf, List.map_cons,
      coeffAt, List.sum_cons, Int.cast_add, add_mul, Finset.sum_add_distrib]
    congr 1
    have key : ∀ p : Fin 64, ((if (get t.2 j.val).1 % 64 = p.val then
        (if (get t.2 j.val).2 then -t.1 else t.1) else 0 : Int) : R) * x p
        = if p = fin64 (get t.2 j.val).1 then
            ((if (get t.2 j.val).2 then -t.1 else t.1 : Int) : R) * x (fin64 (get t.2 j.val).1)
          else 0 := by
      intro p
      by_cases hp : p = fin64 (get t.2 j.val).1
      · subst hp; simp [fin64]
      · have : ¬ (get t.2 j.val).1 % 64 = p.val := by
          intro h; apply hp; ext; simp [fin64, h]
        simp [this, hp]
    rw [Finset.sum_congr rfl (fun p _ => key p), Finset.sum_ite_eq']
    simp only [Finset.mem_univ, if_true, act, sg]
    split_ifs <;> push_cast <;> ring

/-- Boolean row check: compare the coefficients at every index occurring in either row. -/
def rowEq (a b : List (Nat × Int)) : Bool := (a ++ b).all fun e => coeffAt a e.1 == coeffAt b e.1

theorem coeffAt_eq_zero_of_not_mem (row : List (Nat × Int)) (p : Nat)
    (h : ∀ e ∈ row, e.1 ≠ p) : coeffAt row p = 0 := by
  induction row with
  | nil => rfl
  | cons e l ih =>
    simp only [coeffAt, List.map_cons, List.sum_cons] at ih ⊢
    rw [if_neg (h e List.mem_cons_self), ih (fun e' he' => h e' (List.mem_cons_of_mem _ he'))]
    simp

theorem rowEq_spec {a b : List (Nat × Int)} (h : rowEq a b = true) (p : Nat) :
    coeffAt a p = coeffAt b p := by
  unfold rowEq at h
  rw [List.all_eq_true] at h
  by_cases hp : ∃ e ∈ a ++ b, e.1 = p
  · obtain ⟨e, he, rfl⟩ := hp
    exact beq_iff_eq.mp (h e he)
  · push_neg at hp
    rw [coeffAt_eq_zero_of_not_mem a p (fun e he => hp e (List.mem_append_left _ he)),
      coeffAt_eq_zero_of_not_mem b p (fun e he => hp e (List.mem_append_right _ he))]

/-- Boolean operator-equality check (all 64 rows). -/
def lcEq (A B : LC) : Bool := (List.range 64).all fun j => rowEq (rowOf A j) (rowOf B j)

theorem evalLC_eq_of_lcEq {A B : LC} (h : lcEq A B = true) : (evalLC A : V R → V R) = evalLC B := by
  funext x j
  rw [evalLC_eq_sum, evalLC_eq_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  unfold lcEq at h
  rw [List.all_eq_true] at h
  have hj := h j.val (List.mem_range.2 j.isLt)
  rw [rowEq_spec hj p.val]

/-! ### Conjugation -/

def conjLC (U Ui : SP) (lc : LC) : LC := lc.map fun t => (t.1, comp U (comp t.2 Ui))

theorem evalLC_conj (U Ui : SP) (lc : LC) (x : V R) :
    evalLC (conjLC U Ui lc) x = act U (evalLC lc (act Ui x)) := by
  induction lc with
  | nil => simp [evalLC, conjLC, act_zero]
  | cons t l ih =>
    simp only [conjLC, List.map_cons, evalLC] at ih ⊢
    rw [ih, act_add, act_smul, act_comp, act_comp]

def negLC (lc : LC) : LC := lc.map fun t => (-t.1, t.2)

theorem evalLC_negLC (lc : LC) (x : V R) : evalLC (negLC lc) x = -evalLC lc x := by
  induction lc with
  | nil => simp [evalLC, negLC]
  | cons t l ih =>
    simp only [negLC, List.map_cons, evalLC] at ih ⊢
    rw [ih]; funext j; simp only [Pi.add_apply, Pi.smul_apply, Pi.neg_apply, smul_eq_mul, Int.cast_neg]; ring

/-! ### The trace pairing -/

def delta (p : Fin 64) : V R := fun q => if q = p then 1 else 0

theorem evalLC_delta (lc : LC) (p j : Fin 64) :
    evalLC lc (delta p) j = (coeffAt (rowOf lc j.val) p.val : R) := by
  rw [evalLC_eq_sum]; simp [delta]

/-- `pairT M X = tr(Mᵀ X)`. -/
def pairT (M : SP) (X : V R → V R) : R :=
  ∑ j : Fin 64, sg (get M j.val).2 * X (delta (fin64 (get M j.val).1)) j

def gramZ (M : SP) (lc : LC) : Int :=
  ((List.range 64).map fun j =>
    (if (get M j).2 then -1 else 1) * coeffAt (rowOf lc j) ((get M j).1 % 64)).sum

theorem pairT_evalLC (M : SP) (lc : LC) : pairT M (evalLC (R := R) lc) = (gramZ M lc : R) := by
  unfold pairT gramZ
  simp only [evalLC_delta, fin64]
  rw [Fin.sum_univ_eq_sum_range (fun j => (sg (get M j).2 : R) *
    (coeffAt (rowOf lc j) ((get M j).1 % 64) : R)) 64]
  rw [show (∑ i ∈ Finset.range 64, (sg (get M i).2 : R) *
      (coeffAt (rowOf lc i) ((get M i).1 % 64) : R)) =
      ((List.range 64).map fun i => (sg (get M i).2 : R) *
      (coeffAt (rowOf lc i) ((get M i).1 % 64) : R)).sum from rfl]
  rw [Int.cast_list_sum, List.map_map]
  congr 1
  apply List.map_congr_left
  intro j _
  simp only [Function.comp, sg]
  split_ifs <;> push_cast <;> ring

theorem pairT_add (M : SP) (X Y : V R → V R) :
    pairT M (fun x => X x + Y x) = pairT M X + pairT M Y := by
  simp [pairT, mul_add, Finset.sum_add_distrib]

theorem pairT_smul (M : SP) (c : R) (X : V R → V R) :
    pairT M (fun x => c • X x) = c * pairT M X := by
  simp [pairT, Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => ?_; ring

theorem pairT_zero (M : SP) : pairT M (fun _ => (0 : V R)) = 0 := by simp [pairT]

end Sem

/-! ## 3. Fixed facts about `ι`, `R_{ε₁}`, `R_{ε₃}` -/

theorem Ci_sq : comp Ci Ci = negSP := by decide +kernel
theorem Rq3_sq : comp (Rq 3) (Rq 3) = negSP := by decide +kernel
theorem Rq1_sq : comp (Rq 1) (Rq 1) = negSP := by decide +kernel
theorem Rq3_Ci : comp (Rq 3) Ci = comp Ci (Rq 3) := by decide +kernel
theorem Rq1_Ci : comp (Rq 1) Ci = comp Ci (Rq 1) := by decide +kernel
theorem Rq3_Rq1 : comp (Rq 3) (Rq 1) = comp negSP (comp (Rq 1) (Rq 3)) := by decide +kernel


section Faith
variable {R : Type*} [CommRing R]

/-- Furey's left-handed semi-spinor space `Ψ_L = ½(1 + iΓ₁₁)Ψ` with `Γ₁₁ = −R_{ε₃}`
(2312.12377 eqs. (27), (31)): the `x` with `R_{ε₃} x = ι x`. -/
def InAL (x : V R) : Prop := act (Rq 3) x = act Ci x

/-- **Faithfulness on `Ψ_L`.** An additive operator commuting with `R_{ε₁}` that vanishes on
`Ψ_L` satisfies `X x + X x = 0` for all `x`. (`R_{ε₁}` swaps `Ψ_L` and `Ψ_R` and commutes with
the whole left multiplication algebra.) -/
theorem faithful (X : V R → V R) (hadd : ∀ x y, X (x + y) = X x + X y)
    (hR1 : ∀ x, X (act (Rq 1) x) = act (Rq 1) (X x)) (hL : ∀ x, InAL x → X x = 0) (x : V R) :
    X x + X x = 0 := by
  have h33 := act_act_of_comp_neg (R := R) Rq3_sq
  have hcc := act_act_of_comp_neg (R := R) Ci_sq
  have h11 := act_act_of_comp_neg (R := R) Rq1_sq
  have h3c := act_comm_of (R := R) Rq3_Ci
  have h1c := act_comm_of (R := R) Rq1_Ci
  have h31 := act_anti_of (R := R) Rq3_Rq1
  set y := act Ci (act (Rq 3) x) with hy
  have hy1 : InAL (x - y) := by
    unfold InAL
    rw [act_sub, act_sub, hy, h3c, h33, hcc, act_neg]; abel
  have hz : act (Rq 3) (x + y) = -act Ci (x + y) := by
    rw [act_add, act_add, hy, h3c, h33, hcc, act_neg]; abel
  have hy2 : InAL (act (Rq 1) (x + y)) := by
    unfold InAL
    rw [h31, ← h1c, hz, act_neg, neg_neg]
  have e1 := hL _ hy1
  have e2 := hL _ hy2
  rw [hR1] at e2
  have e3 : X (x + y) = 0 := by
    have := congrArg (act (Rq 1)) e2
    rw [h11, act_zero] at this
    exact neg_eq_zero.mp this
  have : X ((x - y) + (x + y)) = X x + X x := by
    rw [show (x - y) + (x + y) = x + x by abel, hadd]
  rw [← this, hadd, e1, e3, add_zero]

end Faith
/-! ## 4. The generic fixed-subspace theorem -/

section Fixed
variable {R : Type*} [CommRing R]

theorem list_mul_sum {α : Type*} (a : R) (l : List α) (f : α → R) :
    a * (l.map f).sum = (l.map fun w => a * f w).sum := by
  induction l with
  | nil => simp
  | cons w l ih => simp only [List.map_cons, List.sum_cons, mul_add, ih]

theorem evalLC_nil_apply (x : V R) (j : Fin 64) : evalLC [] x j = 0 := rfl

theorem evalLC_cons_apply (t : Int × SP) (l : LC) (x : V R) (j : Fin 64) :
    evalLC (t :: l) x j = (t.1 : R) * act t.2 x j + evalLC l x j := rfl

/-- `ℓ(r) = Σ_{k < |b|} r_k b_k` (pointwise). -/
def ell (b : List LC) (r : ℕ → R) (x : V R) : V R :=
  fun j => ∑ k ∈ Finset.range b.length, r k * evalLC (b.getD k []) x j

/-- `Σ_{(k,c) ∈ col} c r_k`. -/
def colSum (col : List (Nat × Int)) (r : ℕ → R) : R := (col.map fun e => (e.2 : R) * r e.1).sum

def coefOf (col : List (Nat × Int)) (k : Nat) : Int := (col.map fun e => if e.1 = k then e.2 else 0).sum

/-- the operator `Σ_m C_{km} M_m` for basis index `k`. -/
def wLC (W : List (SP × List (Nat × Int))) (k : Nat) : LC :=
  W.filterMap fun w => if coefOf w.2 k = 0 then none else some (coefOf w.2 k, w.1)

/-- certificate (A) at basis index `k`: `σ(b_k) − b_k = Σ_m C_{km} M_m`. -/
def checkAk (U Ui : SP) (b : List LC) (W : List (SP × List (Nat × Int))) (k : Nat) : Bool :=
  lcEq (conjLC U Ui (b.getD k []) ++ negLC (b.getD k [])) (wLC W k)

/-- trace pairing of two signed permutations, `tr(Mᵀ N)`. -/
def gram1 (M N : SP) : Int :=
  ((List.range 64).map fun j =>
    if (get M j).1 = (get N j).1 then (if xor (get M j).2 (get N j).2 then -1 else 1) else 0).sum

/-- certificate (B) at witness `m`: orthonormality row (norm 64). -/
def checkBm (W : List (SP × List (Nat × Int))) (m : Nat) : Bool :=
  (List.range W.length).all fun m' =>
    gram1 (W.getD m (0, [])).1 (W.getD m' (0, [])).1 == if m = m' then 64 else 0

/-- certificate (C): the witnesses commute with `R_{ε₁}`; column indices are in range. -/
def checkC (b : List LC) (W : List (SP × List (Nat × Int))) : Bool :=
  W.all fun w => comp w.1 (Rq 1) == comp (Rq 1) w.1 && w.2.all fun e => decide (e.1 < b.length)

theorem colSum_eq (col : List (Nat × Int)) (r : ℕ → R) (n : ℕ) (h : ∀ e ∈ col, e.1 < n) :
    ∑ k ∈ Finset.range n, r k * (coefOf col k : R) = colSum col r := by
  induction col with
  | nil => simp [coefOf, colSum]
  | cons e l ih =>
    simp only [coefOf, colSum, List.map_cons, List.sum_cons, Int.cast_add, mul_add,
      Finset.sum_add_distrib] at ih ⊢
    rw [ih (fun e' he' => h e' (List.mem_cons_of_mem _ he'))]
    congr 1
    have he := h e List.mem_cons_self
    rw [Finset.sum_eq_single e.1]
    · simp; ring
    · intro k _ hk; simp [Ne.symm hk]
    · intro hk; exact absurd (Finset.mem_range.2 he) hk

/-- the witness operator `T(r) = Σ_m (colSum_m r) M_m` (pointwise). -/
def Top (W : List (SP × List (Nat × Int))) (r : ℕ → R) (x : V R) : V R :=
  fun j => (W.map fun w => colSum w.2 r * act w.1 x j).sum

theorem evalLC_wLC (W : List (SP × List (Nat × Int))) (k : Nat) (x : V R) (j : Fin 64) :
    evalLC (wLC W k) x j = (W.map fun w => (coefOf w.2 k : R) * act w.1 x j).sum := by
  induction W with
  | nil => rfl
  | cons w l ih =>
    simp only [wLC, List.filterMap_cons, List.map_cons, List.sum_cons] at ih ⊢
    split_ifs with h
    · rw [ih, h]; simp
    · rw [evalLC_cons_apply, ih]

theorem ell_diff (U Ui : SP) (b : List LC) (W : List (SP × List (Nat × Int)))
    (hA : ∀ k < b.length, checkAk U Ui b W k = true) (hC : checkC b W = true) (r : ℕ → R) (x : V R) :
    ell (b.map (conjLC U Ui)) r x - ell b r x = Top W r x := by
  funext j
  simp only [ell, Top, Pi.sub_apply]
  rw [List.length_map, ← Finset.sum_sub_distrib]
  have hk : ∀ k ∈ Finset.range b.length,
      r k * evalLC ((b.map (conjLC U Ui)).getD k []) x j - r k * evalLC (b.getD k []) x j
      = (W.map fun w => r k * (coefOf w.2 k : R) * act w.1 x j).sum := by
    intro k hk
    have hgd : (b.map (conjLC U Ui)).getD k [] = conjLC U Ui (b.getD k []) := by
      simp [List.getD_eq_getElem?_getD]
      cases b[k]? <;> rfl
    rw [hgd, ← mul_sub]
    have := evalLC_eq_of_lcEq (R := R) (hA k (Finset.mem_range.1 hk))
    have h2 := congrFun (congrFun this x) j
    rw [evalLC_append, Pi.add_apply, evalLC_negLC, Pi.neg_apply, evalLC_wLC,
      ← sub_eq_add_neg] at h2
    rw [h2, list_mul_sum]
    congr 1; apply List.map_congr_left; intro w _; ring
  rw [Finset.sum_congr rfl hk]
  have hswap : ∀ (l : List (SP × List (Nat × Int))),
      ∑ k ∈ Finset.range b.length, (l.map fun w => r k * (coefOf w.2 k : R) * act w.1 x j).sum
      = (l.map fun w => (∑ k ∈ Finset.range b.length, r k * (coefOf w.2 k : R)) * act w.1 x j).sum := by
    intro l
    induction l with
    | nil => simp
    | cons w l ih =>
      simp only [List.map_cons, List.sum_cons, Finset.sum_add_distrib, ih, Finset.sum_mul]
  rw [hswap]
  congr 1
  apply List.map_congr_left
  intro w hw
  unfold checkC at hC
  rw [List.all_eq_true] at hC
  have := hC w hw
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at this
  rw [colSum_eq w.2 r b.length this.2]

theorem Top_add (W : List (SP × List (Nat × Int))) (r : ℕ → R) (x y : V R) :
    Top W r (x + y) = Top W r x + Top W r y := by
  funext j
  simp only [Top, Pi.add_apply]
  induction W with
  | nil => simp
  | cons w l ih =>
    simp only [List.map_cons, List.sum_cons, act_add, Pi.add_apply] at ih ⊢; rw [ih]; ring

theorem act_Top (M : SP) (W : List (SP × List (Nat × Int))) (r : ℕ → R) (x : V R) (j : Fin 64) :
    act M (Top W r x) j = (W.map fun w => colSum w.2 r * act M (act w.1 x) j).sum := by
  simp only [act, Top]
  rw [list_mul_sum]
  congr 1; apply List.map_congr_left; intro w _; ring

theorem Top_R1 (W : List (SP × List (Nat × Int)))
    (hC : W.all (fun w => comp w.1 (Rq 1) == comp (Rq 1) w.1) = true)
    (r : ℕ → R) (x : V R) : Top W r (act (Rq 1) x) = act (Rq 1) (Top W r x) := by
  funext j
  rw [act_Top]
  simp only [Top]
  congr 1
  apply List.map_congr_left
  intro w hw
  rw [List.all_eq_true] at hC
  have := hC w hw
  rw [beq_iff_eq] at this
  rw [act_comm_of this]

theorem pairT_Top (W : List (SP × List (Nat × Int))) (M : SP) (r : ℕ → R) :
    pairT M (Top W r) = (W.map fun w => colSum w.2 r * (gramZ M [(1, w.1)] : R)).sum := by
  induction W with
  | nil => simp [pairT, Top]
  | cons w l ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [← ih, ← pairT_evalLC]
    simp only [pairT, Top, List.map_cons, List.sum_cons, evalLC_cons_apply, evalLC_nil_apply]
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    push_cast; ring

/-- `2` regular ⇒ `2^n` regular. -/
theorem cancel_two_pow (h2 : ∀ y : R, 2 * y = 0 → y = 0) (n : ℕ) (y : R) (h : 2 ^ n * y = 0) :
    y = 0 := by
  induction n with
  | zero => simpa using h
  | succ n ih => exact ih (h2 _ (by rw [← mul_assoc, ← pow_succ']; exact h))

theorem gram1_eq (M N : SP) : gram1 M N = gramZ M [(1, N)] := by
  unfold gram1 gramZ
  congr 1
  apply List.map_congr_left
  intro j _
  simp only [rowOf, List.map_cons, List.map_nil, coeffAt, List.sum_cons, List.sum_nil,
    Nat.mod_eq_of_lt (get_fst_lt _ _)]
  by_cases h : (get M j).1 = (get N j).1
  · rw [if_pos h, if_pos h.symm]
    cases (get M j).2 <;> cases (get N j).2 <;> simp
  · rw [if_neg h, if_neg (Ne.symm h)]; simp

theorem sum_gram (W : List (SP × List (Nat × Int)))
    (hB : ∀ m < W.length, checkBm W m = true) (r : ℕ → R)
    (m : ℕ) (hm : m < W.length) :
    (W.map fun w => colSum w.2 r * (gramZ (W.getD m (0, [])).1 [(1, w.1)] : R)).sum
      = colSum (W.getD m (0, [])).2 r * 64 := by
  have hBm := hB m hm
  unfold checkBm at hBm
  rw [List.all_eq_true] at hBm
  have key : ∀ (off : ℕ), off ≤ W.length →
      ((W.drop off).map fun w => colSum w.2 r * (gramZ (W.getD m (0, [])).1 [(1, w.1)] : R)).sum
      = if off ≤ m then colSum (W.getD m (0, [])).2 r * 64 else 0 := by
    intro off
    induction h : W.length - off generalizing off with
    | zero =>
      intro hoff
      have : W.length ≤ off := by omega
      rw [List.drop_eq_nil_of_le this]
      simp; omega
    | succ d ih =>
      intro hoff
      have hlt : off < W.length := by omega
      rw [List.drop_eq_getElem_cons hlt, List.map_cons, List.sum_cons,
        ih (off + 1) (by omega) (by omega)]
      have hg := hBm off (List.mem_range.2 hlt)
      have hw : W.getD off (0, []) = W[off] := by
        simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt]
      rw [beq_iff_eq, hw, gram1_eq] at hg
      rw [hg]
      by_cases hmo : m = off
      · subst hmo; rw [hw]; simp
      · by_cases h1 : off ≤ m
        · have : off + 1 ≤ m := by omega
          simp [hmo, h1, this]
        · have : ¬ off + 1 ≤ m := by omega
          simp [hmo, h1, this]
  simpa using key 0 (Nat.zero_le _)

/-- **Generic fixed-subspace theorem.** If the certificate checks and `2` is regular in `R`,
then `σℓ(r) = ℓ(r)` on `Ψ_L` iff every witness column sum vanishes. -/
theorem fixed_iff (h2 : ∀ y : R, 2 * y = 0 → y = 0) (U Ui : SP) (b : List LC)
    (W : List (SP × List (Nat × Int)))
    (hA : ∀ k < b.length, checkAk U Ui b W k = true) (hB : ∀ m < W.length, checkBm W m = true)
    (hC : checkC b W = true) (r : ℕ → R) :
    (∀ x, InAL x → ell (b.map (conjLC U Ui)) r x = ell b r x) ↔ ∀ w ∈ W, colSum w.2 r = 0 := by
  have hdiff := ell_diff U Ui b W hA hC r
  have hC1 : W.all (fun w => comp w.1 (Rq 1) == comp (Rq 1) w.1) = true := by
    unfold checkC at hC; rw [List.all_eq_true] at hC ⊢
    intro w hw; have := hC w hw; simp only [Bool.and_eq_true] at this; exact this.1
  constructor
  · intro hinv
    have hT : ∀ x, InAL x → Top W r x = 0 := by
      intro x hx; rw [← hdiff, hinv x hx, sub_self]
    have hT2 := faithful (Top W r) (Top_add W r) (Top_R1 W hC1 r) hT
    intro w hw
    obtain ⟨m, hm, rfl⟩ := List.getElem_of_mem hw
    have h0 : pairT (W.getD m (0, [])).1 (fun x => Top W r x + Top W r x) = 0 := by
      simp only [hT2]; exact pairT_zero _
    rw [pairT_add, pairT_Top, sum_gram W hB r m hm] at h0
    have hW : W.getD m (0, []) = W[m] := by
      simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hm]
    rw [hW] at h0
    apply cancel_two_pow h2 7
    linear_combination h0
  · intro hcol x _
    have hT0 : Top W r x = 0 := by
      funext j
      simp only [Top, Pi.zero_apply]
      have : ∀ l : List (SP × List (Nat × Int)), (∀ w ∈ l, colSum w.2 r = 0) →
          (l.map fun w => colSum w.2 r * act w.1 x j).sum = 0 := by
        intro l hl
        induction l with
        | nil => simp
        | cons w l ih =>
          simp only [List.map_cons, List.sum_cons]
          rw [hl w List.mem_cons_self, zero_mul, zero_add,
            ih (fun w' hw' => hl w' (List.mem_cons_of_mem _ hw'))]
      exact this W hcol
    have := hdiff x
    rw [hT0] at this
    exact sub_eq_zero.mp this

def negCol (e : List (Nat × Int)) : List (Nat × Int) := e.map fun t => (t.1, -t.2)

theorem colSum_negCol (e : List (Nat × Int)) (r : ℕ → R) : colSum (negCol e) r = -colSum e r := by
  induction e with
  | nil => simp [colSum, negCol]
  | cons t l ih =>
    simp only [negCol, colSum, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]; push_cast; ring

/-- every witness column is `±` a listed equation and conversely. -/
def colsEquiv (W : List (SP × List (Nat × Int))) (E : List (List (Nat × Int))) : Bool :=
  W.all (fun w => E.any fun e => w.2 == e || w.2 == negCol e) &&
  E.all (fun e => W.any fun w => w.2 == e || w.2 == negCol e)

theorem cols_equiv (W : List (SP × List (Nat × Int))) (E : List (List (Nat × Int)))
    (h : colsEquiv W E = true) (r : ℕ → R) :
    (∀ w ∈ W, colSum w.2 r = 0) ↔ ∀ e ∈ E, colSum e r = 0 := by
  unfold colsEquiv at h
  simp only [Bool.and_eq_true, List.all_eq_true, List.any_eq_true, Bool.or_eq_true,
    beq_iff_eq] at h
  constructor
  · intro hW e he
    obtain ⟨w, hw, hwe⟩ := h.2 e he
    rcases hwe with hwe | hwe
    · rw [← hwe]; exact hW w hw
    · have := hW w hw; rw [hwe, colSum_negCol] at this; exact neg_eq_zero.mp this
  · intro hE w hw
    obtain ⟨e, he, hwe⟩ := h.1 w hw
    rcases hwe with hwe | hwe
    · rw [hwe]; exact hE e he
    · rw [hwe, colSum_negCol, hE e he, neg_zero]

/-- singleton equations `c · r_k = 0` with `c ∈ {±1, ±2}`. -/
def singles (E : List (List (Nat × Int))) : Bool :=
  E.all fun e => e.length == 1 && [1, -1, 2, -2].contains (e.headD (0, 0)).2

theorem singles_iff (h2 : ∀ y : R, 2 * y = 0 → y = 0) (E : List (List (Nat × Int)))
    (h : singles E = true) (r : ℕ → R) :
    (∀ e ∈ E, colSum e r = 0) ↔ ∀ k ∈ E.map (fun e => (e.headD (0, 0)).1), r k = 0 := by
  rw [List.forall_mem_map]
  unfold singles at h
  rw [List.all_eq_true] at h
  refine forall₂_congr fun e he => ?_
  have := h e he
  simp only [Bool.and_eq_true, beq_iff_eq] at this
  obtain ⟨hl, hc⟩ := this
  match e, hl with
  | [t], _ =>
    simp only [colSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
      List.headD_cons]
    simp only [List.headD_cons] at hc
    have : t.2 = 1 ∨ t.2 = -1 ∨ t.2 = 2 ∨ t.2 = -2 := by
      simp only [List.contains_cons, List.contains_nil, Bool.or_eq_true, beq_iff_eq,
        Bool.or_false] at hc
      omega
    constructor
    · intro h0
      rcases this with h1 | h1 | h1 | h1 <;> rw [h1] at h0 <;> push_cast at h0
      · simpa using h0
      · simpa using h0
      · exact h2 _ h0
      · exact h2 _ (by linear_combination -h0)
    · intro h0; rw [h0, mul_zero]

end Fixed

end QOU.PreTranscription.T2FureyRoadmapCore
