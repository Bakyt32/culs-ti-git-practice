# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

Answer: In the DFA representation, Q is :states (a list of state keywords), Σ is :alphabet (a byte string), δ is :transitions (nested maps from state and byte to the next state), q₀ is :start (a keyword), and F is :accepting (a map from accepting states to true). This layout fits the task because literal structs and nested maps keep the example automata self-contained, make accepts? and complete? straightforward get lookups, and let

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

Answer: Empty word (ε) in even-as and div-by-3: Reading "" performs zero transitions, so evaluation stays at q₀ and checks whether q₀ is accepting. even-as ends in :even (0 is even), and div-by-3 ends in :r0 (the empty binary word represents 0, which is divisible by 3), so both accept it.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

Answer: To make `exactly-ab` complete, I can add a state called `:dead`. The transitions from `:start` on `b`, from `:seen-a` on `a`, and from `:seen-ab` on both `a` and `b` lead to `:dead`. Both `a` and `b` from `:dead` also lead to `:dead`. Rejecting a byte outside      the alphabet is better than raising an error because it means the input is not a word over the DFA's alphabet. The recogniser should return `false`, rather than stop with an error.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

Answer: Its three states represent the possible remainders modulo 3 (0, 1, and 2), and no two can be merged because each pair has a distinguishing suffix. The empty word "" is accepted from :r0 and rejected from both :r1 and :r2, distinguishing (:r0, :r1) and (:r0, :r2). The suffix "1" is accepted from :r1 (moving to :r0, remainder 0) and rejected from :r2 (moving to :r2, remainder 2), distinguishing (:r1, :r2). Thus, fewer than three states cannot preserve the language.

Sources and help used (if any):
