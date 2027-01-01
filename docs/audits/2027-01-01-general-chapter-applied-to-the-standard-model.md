# The pieces, for V, W and L

Draft, January 1, 2027. No page has changed and there is no pull request. Part A is proposed text for Volume II. Part B says which existing text it shortens. Part C says which selected choices each piece touches. Links with no volume name point to Volume II.

## A. Proposed text

### 1. What the axioms put in

[The Standard Model](#def:standard-model) has three independent elementary strands. $V$ has degree two, $W$ has degree three, and $L$ is a line. So every section of [*One strand of any degree*](#meqou-foundations:chap:one-strand-of-any-degree) applies to $V$ with $k = 2$ and to $W$ with $k = 3$. The sections that ask for a crossing with two eigenvalues or for a volume form do not apply to $L$.

The axioms fix the degrees, and with them the [numbers of states](#meqou-foundations:prop:fundamental-strand-degree), two and three. They leave three numbers open: the parameter $q_V$ of the weak crossing, the parameter $q_W$ of the colour crossing, and the number $\lambda$ by which $L$ passes around itself. [Two Hecke strands may have different parameters](#meqou-foundations:def:hecke-strand), and nothing in S0, S1 or S2 makes $q_V$ and $q_W$ equal.

### 2. Time

**In general.** [The turn of a composite is made of single turns and pairs.](#meqou-foundations:sec:strand-time)

**Here.** An antiparticle keeps the time of its particle, and the volume form closes to the vacuum, which does not turn. Together these fix the turns of the exterior states. Let $r$ be the scale of the crossing of a strand of degree $k$. Then $\Lambda^i Y$ turns by
$$
  T_{\Lambda^i Y} = \varepsilon^i \, (q/r)^{\,i(k-i)}, \qquad \varepsilon^2 = 1,
$$
and $\varepsilon = 1$ if $k$ is odd. For $W$ the turns are $1, a, a, 1$ with $a = (q_W/r_W)^2$. For $V$ they are $1, b, 1$ with $b = \pm\, q_V/r_V$. For the line, $n$ copies turn by $\theta^{n^2}$, and $\lambda = \theta^2$.

So each matter state has a clock. Write the charge in the units of [the charges](#prop:sm-charge), $n = m\,(3j - 2i)$ at level $(i, j)$, where $m$ is the free unit. Up to a sign and a cube root of one, which come from passing $L$ around $V$ and $W$, the clocks are

| State | $(i, j)$ | Clock |
|---|---|---|
| right-handed neutrino, as $\nu^c$ | $(0, 0)$ | $1$ |
| electron, as $e^c$ | $(0, 2)$ | $\theta^{36 m^2}$ |
| quark doublet $(u, d)$ | $(1, 1)$ | $a\, b\, \theta^{m^2}$ |
| up quark, as $u^c$ | $(2, 0)$ | $a\, \theta^{16 m^2}$ |
| down quark, as $d^c$ | $(2, 2)$ | $a\, \theta^{4 m^2}$ |
| lepton doublet $(\nu, e)$ | $(3, 1)$ | $b\, \theta^{9 m^2}$ |

The factor $a$ is there exactly when the state feels the strong force, and $b$ exactly when it feels the weak force. The clock does not change under $(i, j) \mapsto (3 - i, 2 - j)$, which takes a particle to its antiparticle.

### 3. The antistrand

**In general.** [The antistrand of a strand of degree $k$ is $k - 1$ strands.](#meqou-foundations:prop:strand-dimension-duality)

**Here.** $V^* \cong V$, so the weak doublet is its own antistrand. $W^* \cong \Lambda^2 W$, so an anticolour is two colours, and $W$ [is not its own antistrand](#meqou-foundations:prop:fundamental-strand-degree). $L^*$ is $L$ with the opposite charge.

### 4. Crossing and exclusion

**In general.** [On the exterior side, exchanging two strands costs $-q^{-1}$.](#meqou-foundations:sec:strand-crossing)

**Here.** The exterior states of $V$ have $1, 2, 1$ states and those of $W$ have $1, 3, 3, 1$. These are the two sides of [the grid of one generation](#prose:sm-og-states). The ladder stops at $j = 2$ and at $i = 3$ because of the volume forms. The line has no exclusion: all its powers exist, and [none of them is the vacuum](#meqou-foundations:prop:elementary-strand-force).

### 5. The Dirac operator

**In general.** [$D = d + \partial$ exchanges symmetric and exterior states, and $D^2$ counts strands.](#meqou-foundations:prop:koszul-dirac)

**Here.** On $N$ strands, $D^2$ is $r_V^{N-1}[N]$ for $V$ and $r_W^{N-1}[N]$ for $W$, each with its own $q$. Where this number is a unit, the row of states is exact. With two strands of $V$ the three terms have $1$, $4$ and $3$ states. With three strands of $W$ the four terms have $1$, $9$, $18$ and $10$ states. Every such row has alternating sum zero. This operator acts inside one sector. It is not the Dirac operator on space, and it gives no mass.

### 6. Volume form, neutral composites and laws

**In general.** [$k$ strands close to the vacuum, and the laws are the derivatives of the volume form.](#meqou-foundations:sec:strand-volume-form)

**Here.** For $V$ the volume form is a pair, and the law is that one $q$-commutator vanishes. For $W$ it is a triple, and the laws are that three $q$-commutators vanish. This is why three quarks are neutral for colour and two quarks are not. A quark and an antiquark are neutral for a different reason, the cap of the antistrand. The volume form also ties the scale to $q$: $r_V^2\, q_V = 1$ and $r_W^3\, q_W = 1$ for the [standard crossing](#meqou-foundations:thm:volume-form-root-of-q).

### 7. Phase and force

**In general.** [A strand acts by a phase and a force, and the carrier has $k^2 - 1$ states.](#meqou-foundations:sec:strand-phase-force)

**Here.** $V$ has three carriers, $W$ has eight, and $L$ has none. [$V$ and $W$ pass around each other with no effect at all](#meqou-foundations:prop:independent-strands-meet), because their volume forms have degrees two and three. So colour and weak charge do not see each other. The line acts on a state of charge $n$ by $\lambda^{n}$ for each strand $L$ that goes around it, up to the same roots of one as in section 2.

Two facts of physics are not in this section, because they need more than strands. The $W^\pm$, $Z$ and photon are mixtures of the weak carriers with the field of the line. That field exists only if the phase may be chosen at every point of space, which is [a further assumption](#rem:sm-axioms-account). And no axiom gives the strength $\lambda$.

### 8. Several strands together: one generation

**In general.** [Exterior states multiply, and an odd number of states makes matter and antimatter differ.](#meqou-foundations:sec:strand-two-together)

**Here.** $W$ and $V$ together have $3 + 2 = 5$ states, so they have $2^5 = 32$ exterior states. Axiom S1 takes the even half as matter, and it has [sixteen states](#prop:sm-constituents-complete). Since five is odd, the other half is the antimatter and is not the same set of states. With charge $x$ for $W$ and $y$ for $V$, [the volume form of the whole is neutral exactly if $3x + 2y = 0$](#prop:sm-charge). This gives all the hypercharges up to one unit.

Axiom S2 takes three copies. The copies are equal: every value computed from $V$, $W$, $L$ and the charges is the same in each of them.

### 9. Closing up

**In general.** [The mass of a closed braid is its quantum trace.](#meqou-foundations:sec:strand-trace-mass)

**Here.** A closed loop has the value $b^{-1}[2]$ for $V$ with the plus sign in $b$, and $a^{-1}[3]$ for $W$: [the size](#meqou-foundations:prop:strand-dimension-duality) divided by the turn. Which braid belongs to which particle is not decided by the strands. It is [a separate identification](#meqou-foundations:sec:introduction-named-choices).

### 10. Hyperbolic volume

**In general.** [The factors come from the strand, and the knot and the growth do not.](#meqou-foundations:sec:strand-hyperbolic-volume)

**Here.** A colour of $V$ is one number. A colour of $W$ is two numbers, one for $W$ and one for $\Lambda^2 W$. The line has no colours and gives no hyperbolic volume, so an electric charge alone has none. The volume of the figure-eight knot is therefore not a property of $V$, $W$ or $L$. Using it in a mass is a choice.

## B. What this shortens in Volume II

1. **Carriers.** The count "pair $= 1 +$ carrier" is explained in five places: [forces](#prose:sm-fc-forces), [weak carriers](#prose:sm-wk-carriers), [colour](#prose:sm-qcd-colour), [gluon](#def:gluon) and [the octet](#prop:meson-octet-decomposition). Section 7 can hold it once. The gluon page keeps the part that is special: the vertex and its uniqueness.
2. **The octet.** Its items 1 and 3 already hold for every number of states $n$, as its own scope note says. They can be stated once for $n$, with $n = 3$ as the example. Two more pages in the same chapter are general in the same way: [the neutral combinations](#prop:singlet-criterion) and [two strands with $n$ colours](#prop:strand-pair-submodules).
3. **The grid.** [The states](#prose:sm-og-states) and [the charges](#prose:sm-og-hypercharge) of one generation follow from sections 4 and 8.
4. **Measured values.** In the three guides to light, colour and the weak force, about 1,970 of 4,840 words are comparisons with experiment or predictions. They break up the explanation. They could move to the Empirical volume unchanged.
5. **Five places that no longer agree with the axioms.**
   - [Hypercharge](#prose:sm-og-hypercharge) says that the assignment of charges "is an assumption". Since S1, [it is a result](#prop:sm-charge).
   - [Light, in this paper](#prose:sm-qed-this-paper) says that an antiparticle is the mirror word with dual weights. [The definition](#def:antiparticle) says that it is the dual word, and that the mirror word is only its picture at $q^{-1}$.
   - [Weak force, in this paper](#prose:sm-wk-this-paper) says that handedness is a property of how strands cross. [The result](#prop:sm-handedness) takes it from the even half of the exterior states.
   - The same page and [forces, in this paper](#prose:sm-fc-this-paper) derive the two states of $V$ from "observability and chirality". They now follow [from its degree](#meqou-foundations:prop:fundamental-strand-degree), and S0 assumes the degree.
   - [The octet](#prop:meson-octet-decomposition) calls the number three an open problem. For colour it is settled by S0. It is open only for flavour.

## C. Which selected choices each piece touches

The list is kept by the thread "Derive the selected choices". **No piece removes a choice.** What the pieces give is the reason why some choices cannot come from the strands.

| Choice | Piece | What the piece says |
|---|---|---|
| Undressed muon mass; lepton equipartition; the pair (3, 4); neutrino mixing; neutrino mass ratio | 8 | The three generations are equal copies. A value made only from $V$, $W$, $L$ and the charges cannot tell them apart. Each of these choices needs a rule that reads the generation, and no piece has one. |
| Undressed muon mass | 10 | It uses the volume of the figure-eight knot, which no strand supplies. |
| Light-quark electromagnetic parameter | 7 | For the line, the action depends on the charge only, so it is the same for $s$ and $d$. This supports the premise that gives the value 1. It does not prove it, because the photon is not the line itself. |
| Right-handed scale, exponent 14 | 2, 8 | The right-handed neutrino is the vacuum for all three strands, and every piece gives 1 on it. So no piece can give its scale. |
| Strong coupling | 7 | Three colours and eight gluons come from S0. The anchor and the three light flavours do not. |
| Bond share as a projector trace | 7 | The projector onto the vacuum part exists and is the only one. That a bond energy is its trace stays a choice. |

I found no link from any piece to the other choices: the nuclear length, the smoothing, the pairing, the shell, the placement, the deformation, the Coulomb cell, the charm and bottom window, the framing in the quark mixing and the ones picked as nearest to the measurement.

**One assumption that is not on the list.** Volume II uses one $q$ for the weak and the colour strand. S0 does not say this. I found it stated as a hypothesis on [one page](#meqou-foundations:thm:volume-form-root-of-q) and not among the named choices. It should be added to S0, derived, or listed.

## D. What was checked

- The turns in section 2 are new in this generality: [one page](#prop:uqsl3-colour-ribbon-twist) has the case of $W$. The argument is four lines. Put $\zeta = T_Y\,(r/q)^{k-1}$. On $\Lambda^i Y$ every crossing is $-r q^{-1}$, so the turn is $T_Y^i\,(r/q)^{i(i-1)} = \zeta^i\,(q/r)^{i(k-i)}$. Since $\Lambda^k Y$ is the vacuum, $\zeta^k = 1$. Since $\Lambda^{k-1} Y \cong Y^*$ has the turn of $Y$, $\zeta^{k-2} = 1$. So $\zeta^2 = 1$, and $\zeta = 1$ if $k$ is odd. This uses that the only endomorphisms of $Y$ are scalars, which act faithfully. There is no Lean for it.
- For $k = 2$ and $k = 3$ the turns were also checked with the standard crossing, in exact fractions at one value of $q$. With $q_W = t^3$ the value $a$ is $t^8$, as on that page.
- For the line: $L \otimes L^*$ is the vacuum, so $\theta^2 \lambda^{-1} = 1$.
- The other statements are instances of the linked pages and were not proved again.
