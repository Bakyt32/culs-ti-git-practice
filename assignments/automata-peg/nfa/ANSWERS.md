# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer:I set up an NFA with the same kind of struct as a DFA, just tweaking the transition table so each (state, symbol) pair maps to a set of next states instead of only one (plus ε-transitions if the NFA has them). When building the DFA, each state stands for a group    of NFA states—I just sort them and combine them into one predictable name (like q0+q1) so the exact same subset always gets the exact same key. I didn't have to touch task 1 at all, since my DFA runner only treats state names as keys to look up in the table and doesn't    care what they look like.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: During subset construction, every DFA state corresponds to a subset of the NFA's n states. For each of the n states, it is either in the subset or not, giving $2^n$ possible subsets in total. It's an upper bound because many of those subsets are usually            unreachable from the start state, so you often end up with way fewer than 2n states in the actual DFA.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer:

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer:

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer:

Sources and help used (if any):
