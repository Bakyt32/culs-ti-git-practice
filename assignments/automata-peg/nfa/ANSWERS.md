# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I represent an NFA with a table containing its states, alphabet, start state, accepting states and transitions. Each transition can lead to a set of possible next states. I name each state of the converted DFA with a sorted tuple containing the corresponding NFA states. I did not need to change task 1 because its DFA representation can use these tuples as state names.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: A DFA state in the subset construction represents a subset of the NFA states. Each of the n states can either be included in a subset or not included, so there are 2ⁿ possible subsets. This is an upper bound because some subsets may be unreachable from the start state. The construction only creates reachable subsets.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember whether each of the last three symbols is `a` or `b`. There are 2 possibilities for each position, so there are 2 × 2 × 2 = 8 different combinations. Any two different combinations can be distinguished: if they differ in the third symbol from the end, the empty suffix distinguishes them; if they differ in the second symbol from the end, appending one symbol distinguishes them; if they differ in the last symbol, appending two symbols distinguishes them. For example, `aaa` is accepted and `baa` is rejected, so the empty suffix distinguishes those two cases. Therefore, all 8 states are necessary.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: Eight of the 16 subsets are never reached. Every reachable subset contains q0 because q0 is the start state and has a transition back to q0 on both `a` and `b`. The other states q1, q2 and q3 may each be present or absent, giving 2³ = 8 reachable subsets.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a set of states is the set itself together with every state reachable from it using zero or more epsilon transitions without reading an input symbol. In `nfa-accepts?`, I apply the ε-closure to the start state before reading input and again after each input symbol. In `nfa->dfa`, I apply it to the initial subset and after each transition when calculating the next DFA subset.

Sources and help used (if any):

I discussed the task with ChatGPT and used the assignment README and the previous DFA task as references.
