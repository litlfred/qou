One **Planck step** is one application of the discrete Reeb flow. It turns the Reeb phase by the share $\hbar_q = 1 - q^{-1}$ of a full circuit ([steps in one circuit](#prop:reeb-operations-per-planck)). The :refterm[Planck time]{#planck-time} $t_P(q) = q/(q-1)$ is the number of steps in one circuit. It is a pure number, not a length of time: which physical duration belongs to one step is not fixed here.

**Why the circuit is the unit.**
The [$q$-Reeb flow](#meqou-foundations:ex:q-reeb-flow) rotates the affine coordinate $Z$ of a state by $\mathcal{L}_\xi Z = J\hbar_q Z$, with period $2\pi/\hbar_q$ in the flow parameter. The factor $2\pi$ has no meaning over a finite field or a $p$-adic field. Taking one full circuit as the unit removes it, and the count $t_P(q) = 1/\hbar_q$ is a rational function of $q$, defined over any field in which $q \neq 0, 1$. The whole circuit is then

$$
  \ell_P(q) \;=\; \hbar_q \cdot t_P(q) \;=\; 1,
$$

the share of one step times the number of steps. It is an angle with no length scale, and it equals $1$ over every such field.

**Regimes.**

| Regime | $q$ | Share $\hbar_q$ | Steps in a circuit $t_P$ | Reading |
|--------|-----|-----------|-------|----------------|
| Deep quantum | $q \to \infty$ | $\to 1$ | $\to 1$ | One step is the whole circuit |
| Physical | $q = q_0$ | $\approx 0.099$ | $\approx 10.1$ | About ten steps in a circuit |
| Classical | $q \to 1$ | $\to 0$ | $\to \infty$ | Steps without limit; a continuous flow |

A step has no parts: the model has no resolution below one step. The deep-quantum row is the only regime in which a step and a circuit agree, and the first step at the Big Bang is read there.

**Over other fields.**

- Over $\mathbb{F}_\pp$, for $q \in \mathbb{F}_\pp^\times \setminus \{1\}$, the count $t_P = q/(q-1)$ is an element of $\mathbb{F}_\pp$, not an integer number of steps.
- Over $\mathbb{Q}_\pp$, the valuation $v_\pp(t_P) = v_\pp(q) - v_\pp(q-1)$ measures how near $q$ is to the :refterm[classical limit]{#meqou-foundations:classical-limit-functor}.
- Over $\mathbb{C}$, $2\pi\,t_P$ is the angular period $2\pi/\hbar_q$.

**Counting circuits when $q$ changes.**
If $q$ falls from $q_1$ to $q_2$ at the rate $\dot q$ per step, the number of circuits passed is

$$
  N(q_1, q_2) \;=\; \int_{q_2}^{q_1} \frac{dq'}{t_P(q')\,\lvert\dot q(q')\rvert}.
$$

**Relation to the clock.**
The [clock](#meqou-foundations:def:categorical-time) of the category counts whole turns, the time operator $T_X$ of an object, and needs neither $q$ nor steps. The share $\hbar_q$ belongs to the circuit of the fibre, after transcription. No result here derives the number of steps in a circuit from the time operator.

't Hooft \cite{thooft2016} takes a tick at the Planck scale as the elementary step of a deterministic cellular automaton. The Planck step plays that part here, with its share of a circuit fixed by $q$.
