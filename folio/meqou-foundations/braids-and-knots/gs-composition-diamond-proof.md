Two facts about reduction are used throughout. Every element has a normal form, because the leading coefficients are units, so that any word containing a leading word can be reduced, and because the order is a well-order, so that reduction ends. And one step subtracts a multiple of some $a\,s\,b$ with $s \in S$, so an element and its normal form differ by an element of $I$.

**1 implies 5** is the [normal-form basis](#prop:gs-normal-form-basis), and **5 implies 4** is clear.

**4 implies 3.** Let $x = \sum_u c_u\,u$ be a combination of normal-form words that lies in $I$. Its class is $0$, so $\sum_u c_u\,[u] = 0$ is a linear relation between the classes of these words. By independence every $c_u$ is $0$.

**3 implies 1.** A composition of two rules is a combination of two products $a\,s\,b$, so it lies in $I$. Its normal form lies in $I$ too, and is a combination of normal-form words. By 3 it is $0$. So every composition reduces to zero.

**3 implies 2.** Let $f \in I$ have greatest word $w$, with coefficient $c \neq 0$, and suppose that $w$ is a normal-form word. No step in the reduction of $f$ acts at $w$. Each step acts at a smaller word $a\,\mathrm{lm}(s)\,b$ and subtracts a multiple of $a\,s\,b$, whose words are all at most $a\,\mathrm{lm}(s)\,b$ because the order is compatible with multiplication. So the coefficient of $w$ never changes, and the normal form of $f$ has the coefficient $c \neq 0$ at $w$. But this normal form is a combination of normal-form words in $I$, which is $0$ by 3. This is a contradiction, so $w$ contains a leading word.

**2 implies 3.** A nonzero combination of normal-form words has a greatest word, which is one of them and contains no leading word. By 2 the combination is not in $I$.

**The criterion with an algebra $A$.** Since the relations of $S$ hold in $A$, replacing each $x$ by $\varphi(x)$ gives a linear map $R\langle X\rangle / I \to A$. It sends the class of a word to the product of $\varphi$ along the word. A linear relation between the classes of normal-form words would be carried to a linear relation between their images. If the images are independent, so are the classes, and 4 holds. $\square$
