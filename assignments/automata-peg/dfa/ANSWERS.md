# Task 1: answers

1. **Representation**

   I represent a DFA with one struct containing its states, alphabet, start state, accepting states and transition table. The transition table is a nested table: the first key is the current state and the second key is the input byte. This keeps all information about an automaton together, so the same functions can run different automata.

2. **The empty word**

   The empty word contains no symbols, so the automaton stays in its start state. For `even-as`, the start state is `:even`, which is accepting because zero is an even number of `a` characters. For `div-by-3`, the start state is `:r0`, which represents remainder zero. The value of the empty binary string is zero, and zero is divisible by 3.

3. **The dead state and bytes outside the alphabet**

   To make `exactly-ab` complete, I can add a state called `:dead`. The transitions from `:start` on `b`, from `:seen-a` on `a`, and from `:seen-ab` on both `a` and `b` lead to `:dead`. Both `a` and `b` from `:dead` also lead to `:dead`. Rejecting a byte outside the alphabet is better than raising an error because it means the input is not a word over the DFA's alphabet. The recogniser should return `false`, rather than stop with an error.

4. **Why `div-by-3` needs three states**

   Its three states represent the possible remainders: 0, 1 and 2. They cannot be combined because a suffix can distinguish each pair. The empty suffix is accepted from `:r0` but rejected from `:r1` and `:r2`, so it distinguishes `:r0` from each of the other states. The suffix `1` is accepted from `:r1` because it moves to remainder 0, but rejected from `:r2` because it moves to remainder 2. Therefore, all three states are necessary.

Sources and help used (if any):

I discussed the task with ChatGPT and used the assignment README and the provided Janet DFA lab as references.
