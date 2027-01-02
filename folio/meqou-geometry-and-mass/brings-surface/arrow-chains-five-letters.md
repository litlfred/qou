Take five letters. An *arrow* $a \to b$ is an ordered pair of different letters. Two arrows *meet* when one ends where the other starts and they are not reverse to each other: $a \to b$ meets $b \to c$ and $c \to a$ for every letter $c$ other than $a$ and $b$. A *chain* is a list of different arrows in which neighbours meet and no other two do.

1. There are $20$ arrows, and each meets exactly $6$ others.
2. The longest chains have $8$ arrows.
3. Split the letters into two parts, $\{1, 2\}$ and $\{3, 4, 5\}$, and use only the arrows that go from one part to the other. The longest chains still have $8$ arrows, for example
$$
  1 \to 3,\quad 3 \to 2,\quad 2 \to 4,\quad 5 \to 2,\quad 1 \to 5,\quad 3 \to 1,\quad 1 \to 4,\quad 4 \to 2 .
$$
Every chain of $8$ such arrows is this one, read in one of its two directions, after the letters are permuted inside each part.
