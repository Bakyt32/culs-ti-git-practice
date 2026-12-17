# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer:I set up an NFA with the same kind of struct as a DFA, just tweaking the transition table so each (state, symbol) pair maps to a set of next states instead of only one (plus ε-transitions if the NFA has them). When building the DFA, each state stands for a group    of NFA states—I just sort them and combine them into one predictable name (like q0+q1) so the exact same subset always gets the exact same key. I didn't have to touch task 1 at all, since my DFA runner only treats state names as keys to look up in the table and doesn't    care what they look like.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: During subset construction, every DFA state corresponds to a subset of the NFA's n states. For each of the n states, it is either in the subset or not, giving $2^n$ possible subsets in total. It's an upper bound because many of those subsets are usually            unreachable from the start state, so you often end up with way fewer than 2n states in the actual DFA.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember whether each of the last three symbols is `a` or `b`. There are two possibilities for each position, so there are 2 × 2 × 2 = 8 combinations. These combinations are distinguishable: `aaa` and `baa` are separated by the empty suffix,           because one is accepted and the other is rejected. If the third-from-end symbols are the same but the second-from-end symbols differ, appending `a` distinguishes the states (for example, `baa` and `bba`). If only the last symbols differ, appending `aa` distinguishes       them (for example, `bba` and `bbb`). Therefore, all 8 states are necessary.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: Eight of the 16 subsets are never reached. Every reachable subset contains q0 because q0 is the start state and has a transition back to q0 on both `a` and `b`. The other three states, q1, q2 and q3, can each be either present or absent. This gives 2³ = 8          reachable subsets, all containing q0.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a set of states contains those states and every state reachable from them by following zero or more ε-transitions without reading an input symbol. In `nfa-accepts?`, I apply the ε-closure to the start state before reading input and again after     each input symbol. In `nfa->dfa`, I apply it to the initial subset and after each transition to form the next DFA subset.
