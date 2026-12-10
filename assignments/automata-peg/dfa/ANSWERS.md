# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I represent a DFA with one struct containing its states (Q), alphabet (Σ), start state (q₀), accepting states (F) and transition table (δ). The transition table is a nested table: the first key is the current state and the second key is the input byte. I chose this representation because all information about an automaton is stored together, so the same functions can run different automata.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word contains no symbols, so the automaton stays in its start state. For `even-as`, the start state is `:even`, which is accepting because zero is an even number of `a` characters. For `div-by-3`, the start state is `:r0`, which represents remainder zero. The value of the empty binary string is zero, and zero is divisible by 3.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: To make `exactly-ab` complete, I can add a state called `:dead`. The transitions from `:start` on `b`, from `:seen-a` on `a`, and from `:seen-ab` on both `a` and `b` lead to `:dead`. Both `a` and `b` from `:dead` also lead to `:dead`. Rejecting a byte outside the alphabet is better than raising an error because it means the input is not a word over the DFA's alphabet. The recogniser should return `false`, rather than stop with an error.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: Its three states represent the possible remainders: 0, 1 and 2. They cannot be combined because a suffix can distinguish each pair. The empty suffix is accepted from `:r0` but rejected from `:r1` and `:r2`, so it distinguishes `:r0` from each of the other states. The suffix `1` is accepted from `:r1` because it moves to remainder 0, but rejected from `:r2` because it moves to remainder 2. Therefore, all three states are necessary.

Sources and help used (if any):

I discussed the task with ChatGPT and used the assignment README and the provided Janet DFA lab as references.
